# A single-file HTML browser: no build tooling, no server, no dependencies.
# Open build/html/index.html in any browser, or keep db/ as an Obsidian vault.

_esc(s::AbstractString) = replace(s, '&' => "&amp;", '<' => "&lt;", '>' => "&gt;", '"' => "&quot;")

function _wikilinks(s::AbstractString)
    io = IOBuffer(); pos = 1
    for m in eachmatch(r"\[\[([^\]\|]+)(?:\|([^\]]*))?\]\]", s)
        write(io, s[pos:prevind(s, m.offset)])
        id = m.captures[1]
        label = m.captures[2] === nothing ? id : m.captures[2]
        print(io, "<a class=\"wl\" href=\"#", id, "\">", label, "</a>")
        pos = m.offset + ncodeunits(m.match)
    end
    write(io, s[pos:end])
    return String(take!(io))
end

# Math must survive the markdown pass: `*` and `_` inside TeX would otherwise be eaten as
# emphasis markers. Split the string on math spans, render the prose parts with markdown,
# and copy the TeX through with only the HTML-hostile characters escaped.
const _MATH_RE = r"(\$\$[^\$]+\$\$|\$[^\$\n]+\$)"

function _math_html(m::AbstractString)
    display = startswith(m, "\$\$") ? "1" : "0"
    tex = display == "1" ? m[3:prevind(m, lastindex(m))-1] : m[2:prevind(m, lastindex(m))]
    "<span class=\"math\" data-display=\"$display\">" *
        replace(tex, '&' => "&amp;", '<' => "&lt;", '>' => "&gt;") * "</span>"
end

function _prose_html(s::AbstractString)
    t = _wikilinks(_esc(s))
    t = replace(t, r"\[([^\]]+)\]\(([^)]+)\)" => s"<a href=\"\2\">\1</a>")
    t = replace(t, r"\*\*([^*]+)\*\*" => s"<strong>\1</strong>")
    t = replace(t, r"(?<![*\w])\*([^*\n]+)\*(?![*\w])" => s"<em>\1</em>")
    t = replace(t, r"`([^`]+)`" => s"<code>\1</code>")
    return t
end

function _inline2(s::AbstractString)
    io = IOBuffer(); pos = 1
    for m in eachmatch(_MATH_RE, s)
        write(io, _prose_html(s[pos:prevind(s, m.offset)]))
        write(io, _math_html(m.match))
        pos = m.offset + ncodeunits(m.match)
    end
    write(io, _prose_html(s[pos:end]))
    return String(take!(io))
end

function md_to_html(md::AbstractString)
    out = IOBuffer()
    lines = split(md, '\n')
    i = 1
    inlist = false
    while i <= length(lines)
        line = lines[i]
        if startswith(line, "```")
            inlist && (println(out, "</ul>"); inlist = false)
            println(out, "<pre><code>")
            i += 1
            while i <= length(lines) && !startswith(lines[i], "```")
                println(out, _esc(lines[i])); i += 1
            end
            i += 1
            println(out, "</code></pre>")
            continue
        end
        m = match(r"^(#{1,6})\s+(.*)$", line)
        if m !== nothing
            inlist && (println(out, "</ul>"); inlist = false)
            n = length(m[1])
            println(out, "<h$n>", _inline2(m[2]), "</h$n>")
            i += 1; continue
        end
        if occursin(r"^(-{3,}|\*{3,})\s*$", line)
            inlist && (println(out, "</ul>"); inlist = false)
            println(out, "<hr/>"); i += 1; continue
        end
        if occursin(r"^\s*[-*]\s+", line)
            inlist || (println(out, "<ul>"); inlist = true)
            println(out, "<li>", _inline2(replace(line, r"^\s*[-*]\s+" => "")), "</li>")
            i += 1; continue
        end
        if startswith(line, "|") && i + 1 <= length(lines) && occursin(r"^\|[\s:|-]+\|?\s*$", lines[i+1])
            inlist && (println(out, "</ul>"); inlist = false)
            j = i
            block = String[]
            while j <= length(lines) && startswith(lines[j], "|")
                push!(block, lines[j]); j += 1
            end
            println(out, _table_html(block))
            i = j
            continue
        end
        if isempty(strip(line))
            inlist && (println(out, "</ul>"); inlist = false)
            i += 1; continue
        end
        inlist && (println(out, "</ul>"); inlist = false)
        # paragraph: gather until blank line or block start
        buf = String[]
        while i <= length(lines) && !isempty(strip(lines[i])) &&
              !startswith(lines[i], "```") && match(r"^(#{1,6})\s", lines[i]) === nothing &&
              !occursin(r"^\s*[-*]\s+", lines[i])
            push!(buf, strip(lines[i])); i += 1
        end
        println(out, "<p>", _inline2(join(buf, " ")), "</p>")
    end
    inlist && println(out, "</ul>")
    return String(take!(out))
end

"""Where the repository lives, for "open this card / this check" links."""
const REPO_URL = "https://github.com/LauraBMo/CAtlas/blob/main"

function _table_html(lines::Vector{String})
    io = IOBuffer()
    println(io, "<table>")
    rows = [[strip(c) for c in strip(l, '|') |> x -> split(x, '|')] for l in lines]
    println(io, "<thead><tr>", join(["<th>" * _inline2(c) * "</th>" for c in rows[1]], ""), "</tr></thead><tbody>")
    for r in rows[3:end]
        println(io, "<tr>", join(["<td>" * _inline2(c) * "</td>" for c in r], ""), "</tr>")
    end
    println(io, "</tbody></table>")
    return String(take!(io))
end

function write_html(d::Db, path::AbstractString)
    g = build_graph(d)
    nodes = [[c.id, c.title, c.kind, c.status] for c in sort(d.cards; by = c -> c.id)]
    edges = Any[]
    for c in d.cards, (r, t, _) in c.rel
        push!(edges, [c.id, t, r])
    end
    deg = Dict{String,Int}(c.id => length(c.rel) + length(get(g.inn, c.id, [])) for c in d.cards)
    cards = Dict{String,Any}()
    for c in d.cards
        refs = [[r, d.byid[r].title, d.byid[r].url] for r in c.refs if haskey(d.byid, r)]
        cards[c.id] = Dict{String,Any}(
            "title" => c.title, "titleHtml" => _inline2(c.title),
            "kind" => c.kind, "status" => c.status,
            "tags" => c.tags, "path" => c.relpath,
            "html" => md_to_html(c.body),
            "ev" => [[e["path"], string(get(e, "cmd", "")), string(get(e, "status", ""))] for e in c.evidence],
            "support" => c.support, "url" => c.url,
            "links" => [[t, u] for (t, u) in c.links],
            "refs" => refs,
        )
    end
    payload = "{\"nodes\":" * json(nodes) * ",\"edges\":" * json(edges) * ",\"cards\":" * json(cards) *
              ",\"deg\":" * json(deg) * ",\"colours\":" * json(KIND_COLOUR) *
              ",\"repo\":\"" * REPO_URL * "\"}"
    html = """
<!doctype html><meta charset="utf-8"><title>Casas–Alvero family database</title>
<!-- Maths rendering. Optional: offline (file://) the page falls back to the raw TeX,
     which is exactly what it did before. Nothing else on the page needs the network. -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.css" crossorigin="anonymous">
<script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.js" crossorigin="anonymous"></script>

<style>
 body{margin:0;font:14px/1.5 -apple-system,Segoe UI,Helvetica,Arial,sans-serif;color:#1f2328;background:#fff}
 #wrap{display:flex;height:100vh}
 #side{width:320px;min-width:320px;border-right:1px solid #d0d7de;display:flex;flex-direction:column}
 #side input,#side select{margin:4px 8px;padding:5px 7px;border:1px solid #d0d7de;border-radius:6px;font:inherit}
 #list{overflow:auto;flex:1}
 #list div{padding:5px 10px;cursor:pointer;border-bottom:1px solid #f0f2f4;font-size:13px}
 #list div:hover{background:#f6f8fa}
 #list div.sel{background:#eef4ff}
 .k{display:inline-block;width:9px;height:9px;border-radius:2px;margin-right:6px}
 .st{color:#57606a;font-size:11px;margin-left:6px}
 #main{flex:1;display:flex;flex-direction:column;overflow:hidden}
 #tabs{display:flex;gap:2px;border-bottom:1px solid #d0d7de;padding:6px 10px 0}
 #tabs button{border:1px solid transparent;border-bottom:none;background:none;padding:6px 14px;cursor:pointer;font:inherit;border-radius:6px 6px 0 0;color:#57606a}
 #tabs button.on{background:#fff;border-color:#d0d7de;color:#1f2328;font-weight:600}
 #tabs .sp{flex:1}
 #tabs .hint{color:#8c959f;font-size:12px;align-self:center;padding-right:8px}
 #card{overflow:auto;padding:18px 26px;flex:1}
 #card h1{font-size:20px;margin:.2em 0 .5em}
 #card pre{background:#f6f8fa;padding:10px;overflow:auto;border-radius:6px}
 #card code{background:#f6f8fa;padding:1px 4px;border-radius:4px}
 #card .wl{color:#1f6feb;text-decoration:none;border-bottom:1px dotted #1f6feb}
 #card table{border-collapse:collapse;margin:8px 0}
 #card th,#card td{border:1px solid #d0d7de;padding:4px 8px;text-align:left;font-size:13px}
 #card th{background:#f6f8fa}
 #meta{font-size:12px;color:#57606a;border-bottom:1px solid #d0d7de;padding-bottom:8px;margin-bottom:10px}
 #meta a{color:#1f6feb;text-decoration:none}
 .badge{display:inline-block;padding:1px 6px;border-radius:10px;font-size:11px;margin-left:4px}
 .b-code{background:#e8f5ec;color:#1a7f37}
 .b-none{background:#f6f8fa;color:#57606a;border:1px solid #d0d7de}
 .links{margin:6px 0 2px}
 .links a{display:inline-block;margin:2px 10px 2px 0}
 #graphpane{flex:1;position:relative;display:none}
 #gcv{display:block;width:100%;height:100%;cursor:grab}
 #gcv.drag{cursor:grabbing}
 #gbar{position:absolute;top:8px;left:8px;background:#fffffff0;border:1px solid #d0d7de;border-radius:8px;padding:6px 8px;font-size:12px;display:flex;gap:10px;flex-wrap:wrap;align-items:center;max-width:calc(100% - 32px)}
 #gbar select,#gbar button{font:inherit;font-size:12px;padding:2px 6px;border:1px solid #d0d7de;border-radius:5px;background:#fff}
 #legend{position:absolute;bottom:8px;left:8px;background:#fffffff0;border:1px solid #d0d7de;border-radius:8px;padding:6px 8px;font-size:11px}
 #legend span{margin-right:10px;white-space:nowrap}
 #tip{position:absolute;pointer-events:none;background:#1f2328;color:#fff;font-size:12px;padding:3px 7px;border-radius:5px;display:none;max-width:280px}
</style>
<div id="wrap">
 <div id="side">
  <input id="q" placeholder="search id, title, status…"/>
  <select id="fk"><option value="">all kinds</option></select>
  <div id="list"></div>
 </div>
 <div id="main">
  <div id="tabs">
    <button id="tabcard" class="on">Card</button>
    <button id="tabgraph">Graph</button>
    <span class="sp"></span><span class="hint" id="cnt"></span>
  </div>
  <div id="card"><p>Select a card, or open the <b>Graph</b> tab to see the whole database.</p></div>
  <div id="graphpane">
    <canvas id="gcv"></canvas>
    <div id="gbar">
      <label>kind <select id="gk"></select></label>
      <label>status <select id="gs"></select></label>
      <label>layout <select id="glay"><option value="layered">layered</option><option value="force">force</option></select></label>
      <label><input type="checkbox" id="gnb" checked/> neighbours of selection</label>
      <button id="greset">reset view</button>
    </div>
    <div id="legend"></div>
    <div id="tip"></div>
  </div>
 </div>
</div>
<script>
const D = $payload;
const N = D.nodes, E = D.edges, C = D.cards, COL = D.colours, DEG = D.deg, REPO = D.repo;
const byId = Object.fromEntries(N.map(n => [n[0], n]));
const list = document.getElementById('list'), card = document.getElementById('card');
const q = document.getElementById('q'), fk = document.getElementById('fk');
document.getElementById('cnt').textContent = N.length + ' cards · ' + E.length + ' edges';
function esc(s){return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;')}
function colour(k){return COL[k]||'#666'}

// ---------- sidebar ----------
const kinds = [...new Set(N.map(n=>n[2]))].sort();
const statuses = [...new Set(N.map(n=>n[3]))].sort();
for (const k of kinds){ const o=document.createElement('option'); o.value=o.textContent=k; fk.appendChild(o); }
function renderList(){
  const f=q.value.toLowerCase(), k=fk.value;
  list.innerHTML='';
  let n=0;
  for (const [id,title,kind,status] of N){
    if (k && kind!==k) continue;
    if (f && !(id+' '+title+' '+kind+' '+status).toLowerCase().includes(f)) continue;
    n++;
    const dv=document.createElement('div');
    dv.innerHTML='<span class="k" style="background:'+colour(kind)+'"></span>'+
      esc(title)+'<span class="st">'+status+'</span>';
    dv.title=id; dv.dataset.id=id; dv.onclick=()=>{showTab('card'); show(id);};
    list.appendChild(dv);
  }
  document.getElementById('cnt').textContent = n + ' shown · ' + N.length + ' cards · ' + E.length + ' edges';
}
q.oninput=renderList; fk.onchange=renderList;

// ---------- card ----------
function linkList(c){
  const parts=[];
  for (const [t,u] of c.links) parts.push('<a href="'+esc(u)+'" target="_blank" rel="noopener">'+esc(t)+' ↗</a>');
  if (c.url) parts.push('<a href="'+esc(c.url)+'" target="_blank" rel="noopener">source ↗</a>');
  for (const [id,title,url] of c.refs){
    const u = url || ('#'+id);
    parts.push('<a href="'+esc(u)+'"'+(url?' target="_blank" rel="noopener"':'')+'>ref: '+esc(id.split('/')[1])+(url?' ↗':'')+'</a>');
  }
  return parts.length? '<div class="links">'+parts.join('')+'</div>' : '';
}
function show(id){
  const c=C[id]; if(!c) return;
  for (const el of list.children) el.classList.toggle('sel', el.dataset.id===id);
  let meta='<b>'+esc(id)+'</b> · '+c.kind+' · '+c.status+
           '<span class="badge '+(c.support==='code'?'b-code':'b-none')+'">'+
           (c.support==='code'?'check bundled':'no bundled check')+'</span>';
  meta += ' · tags: '+(c.tags.map(esc).join(', ')||'—')+' · <a href="'+REPO+'/'+c.path+'" target="_blank" rel="noopener">'+esc(c.path)+' ↗</a>';
  if (c.ev.length) meta += '<br/>code: '+c.ev.map(e=>'<a href="'+REPO+'/'+e[0]+'" target="_blank" rel="noopener">'+esc(e[0])+'</a>'+(e[1]?' <code>'+esc(e[1])+'</code>':'')).join(' · ');
  const rel=[];
  for (const e of E.filter(e=>e[0]===id)) rel.push('→ '+e[2]+' <a class="wl" href="#'+e[1]+'">'+esc(e[1])+'</a>');
  for (const e of E.filter(e=>e[1]===id)) rel.push('← '+e[2]+' <a class="wl" href="#'+e[0]+'">'+esc(e[0])+'</a>');
  card.innerHTML='<h1>'+(c.titleHtml||esc(c.title))+'</h1><div id="meta">'+meta+linkList(c)+
    (rel.length?'<div>'+rel.join('<br/>')+'</div>':'')+'</div>'+c.html;
  card.querySelectorAll('a.wl').forEach(a=>{a.onclick=(ev)=>{ev.preventDefault();show(a.getAttribute('href').slice(1))}});
  renderMath();
  location.hash=id; sel=id; draw();
}

function renderMath(){
  if (!window.katex) return;                    // offline: the TeX stays as written
  for (const el of card.querySelectorAll('span.math')){
    if (el.dataset.done) continue;
    const tex = el.textContent;
    try {
      katex.render(tex, el, {displayMode: el.dataset.display==='1', throwOnError:false, strict:false});
      el.dataset.done='1';
    } catch(e) { /* leave this formula as text */ }
  }
}

// ---------- tabs ----------
let tab='card';
function showTab(t){
  tab=t;
  document.getElementById('tabcard').classList.toggle('on',t==='card');
  document.getElementById('tabgraph').classList.toggle('on',t==='graph');
  card.style.display = t==='card'?'block':'none';
  document.getElementById('graphpane').style.display = t==='graph'?'block':'none';
  if (t==='graph'){ resize(); fitView(); draw(); }   // the pane has no size while hidden
}
document.getElementById('tabcard').onclick=()=>showTab('card');
document.getElementById('tabgraph').onclick=()=>showTab('graph');

// ---------- graph ----------
const cv=document.getElementById('gcv'), ctx=cv.getContext('2d');
const tip=document.getElementById('tip');
let W=800,H=600;
const gk=document.getElementById('gk'), gs=document.getElementById('gs');
gk.innerHTML='<option value="">all kinds</option>'+kinds.map(k=>'<option>'+k+'</option>').join('');
gs.innerHTML='<option value="">all statuses</option>'+statuses.map(s=>'<option>'+s+'</option>').join('');
gk.onchange=()=>{layout();draw()}; gs.onchange=()=>{layout();draw()};
document.getElementById('glay').onchange=()=>{layout();draw()};
document.getElementById('gnb').onchange=draw;
document.getElementById('greset').onclick=()=>{layout();draw();};

function visible(){
  return N.filter(n=>(!gk.value||n[2]===gk.value)&&(!gs.value||n[3]===gs.value)).map(n=>n[0]);
}
let vis=visible(), pos={}, tx=0, ty=0, zoom=1, sel=null, hover=null;

function resize(){
  const r=document.getElementById('graphpane').getBoundingClientRect();
  W=Math.max(320,r.width); H=Math.max(320,r.height);
  cv.width=W*devicePixelRatio; cv.height=H*devicePixelRatio;
  cv.style.width=W+'px'; cv.style.height=H+'px';
  ctx.setTransform(devicePixelRatio,0,0,devicePixelRatio,0,0);
}
let sd=987654321; function rnd(){sd=(sd*1103515245+12345)&0x7fffffff; return sd/0x7fffffff;}

// Layered layout: one column per kind, ordered by the introduction order of the schema.
// The database is a hierarchy (stratum → family → result → method/reference), so columns read
// better than a spring embedding: containment goes left to right.
const COLUMNS = ['stratum','question','family','result','method','reference','plan'];
const PERCOL = 26;          // more than this and a kind is split into sub-columns

function layoutLayered(){
  vis=visible();
  const set=new Set(vis);
  const groups=[];                          // [{kind, ids:[[...],[...]]}]
  for (const k of COLUMNS){
    const ids=vis.filter(id=>byId[id][2]===k);
    if(!ids.length) continue;
    const subs=[]; for(let i=0;i<ids.length;i+=PERCOL) subs.push(ids.slice(i,i+PERCOL));
    groups.push({kind:k, subs});
  }
  const extra=vis.filter(id=>!COLUMNS.includes(byId[id][2]));
  if(extra.length){ const subs=[]; for(let i=0;i<extra.length;i+=PERCOL) subs.push(extra.slice(i,i+PERCOL));
                    groups.push({kind:'other', subs}); }

  // barycentre sweeps: sort within each sub-column by the mean y of neighbours
  let y={}; for (const g of groups) for (const s of g.subs) s.forEach((id,i)=>y[id]=i);
  const nbOf = id => { const out=[];
    for (const e of E){ if(!set.has(e[0])||!set.has(e[1])) continue;
      if(e[0]===id) out.push(e[1]); else if(e[1]===id) out.push(e[0]); }
    return out; };
  for (let sweep=0; sweep<6; sweep++){
    for (const g of groups) for (const s of g.subs){
      const score={};
      for (const id of s){ const ys=nbOf(id).map(x=>y[x]).filter(v=>v!==undefined);
        score[id] = ys.length? ys.reduce((a,b)=>a+b,0)/ys.length : y[id]; }
      s.sort((a,b)=>score[a]-score[b]); s.forEach((id,i)=>y[id]=i);
    }
  }

  const gapX=170, gapY=24;
  pos={}; headX=[];
  let ci=0;
  for (const g of groups){
    const x0=ci;
    for (const s of g.subs){
      const n=s.length||1;
      s.forEach((id,i)=>{ pos[id]=[(ci-(0))*gapX, (i-(n-1)/2)*gapY]; });
      ci++;
    }
    headX.push({kind:g.kind, x:((x0+ci-1)/2)*gapX});
  }
  const mid=(ci-1)/2*gapX;
  for (const id in pos) pos[id][0]-=mid;
  for (const h of headX) h.x-=mid;
  fitView();
}

// Fruchterman–Reingold, for when you want to see the clusters rather than the hierarchy.
function layoutForce(){
  vis=visible(); pos={};
  const n=vis.length||1;
  const k=Math.sqrt((W*H)/n)*0.55;
  const side=Math.min(W,H)*0.45;
  vis.forEach((id,i)=>{ const a=2*Math.PI*i/n, r=side*Math.sqrt((i+0.5)/n);
    pos[id]=[Math.cos(a)*r+rnd()*2, Math.sin(a)*r+rnd()*2]; });
  const set=new Set(vis);
  const adj=vis.map(()=>[]);
  const idx={}; vis.forEach((id,i)=>idx[id]=i);
  for (const e of E){ if(set.has(e[0])&&set.has(e[1])){ adj[idx[e[0]]].push(idx[e[1]]); adj[idx[e[1]]].push(idx[e[0]]); } }
  let t = side*0.35;
  const iters = 320;
  for (let it=0; it<iters; it++){
    const disp = vis.map(()=>[0,0]);
    for (let i=0;i<n;i++){
      const a=pos[vis[i]];
      for (let j=i+1;j<n;j++){
        const b=pos[vis[j]];
        let dx=a[0]-b[0], dy=a[1]-b[1];
        let d2=dx*dx+dy*dy;
        if (d2<1e-4){ dx=(rnd()-0.5); dy=(rnd()-0.5); d2=dx*dx+dy*dy+1e-4; }
        const d=Math.sqrt(d2), f=(k*k)/d;
        const ux=dx/d, uy=dy/d;
        disp[i][0]+=ux*f; disp[i][1]+=uy*f;
        disp[j][0]-=ux*f; disp[j][1]-=uy*f;
      }
    }
    for (let i=0;i<n;i++){
      for (const j of adj[i]){
        const a=pos[vis[i]], b=pos[vis[j]];
        const dx=a[0]-b[0], dy=a[1]-b[1];
        const d=Math.hypot(dx,dy)||1e-3, f=(d*d)/k;
        const ux=dx/d, uy=dy/d;
        disp[i][0]-=ux*f; disp[i][1]-=uy*f;
      }
    }
    for (let i=0;i<n;i++){
      const p=pos[vis[i]], d=disp[i];
      const len=Math.hypot(d[0],d[1])||1;
      const m=Math.min(len,t);
      p[0]+=d[0]/len*m; p[1]+=d[1]/len*m;
      p[0]=Math.max(-side*1.6,Math.min(side*1.6,p[0]));
      p[1]=Math.max(-side*1.6,Math.min(side*1.6,p[1]));
    }
    t = Math.max(0.5, t*0.985);
  }
  fitView();
}

function layout(){ (document.getElementById('glay').value==='force') ? layoutForce() : layoutLayered(); }

// Choose tx, ty, zoom so the layout fills the pane with a margin.
function fitView(){
  if(!vis.length){ tx=0; ty=0; zoom=1; return; }
  let x0=1e9,y0=1e9,x1=-1e9,y1=-1e9;
  for (const id of vis){ const p=pos[id]; if(!p) continue;
    x0=Math.min(x0,p[0]);x1=Math.max(x1,p[0]);y0=Math.min(y0,p[1]);y1=Math.max(y1,p[1]); }
  const w=Math.max(1,x1-x0), h=Math.max(1,y1-y0);
  zoom = Math.min(6, Math.max(0.25, Math.min((W-90)/w, (H-110)/h)));
  tx = -((x0+x1)/2)*zoom; ty = -((y0+y1)/2)*zoom;
}

function rgb(h){ if(!h) return '#888'; const n=parseInt(h.slice(1),16); return 'rgb('+((n>>16)&255)+','+((n>>8)&255)+','+(n&255)+')'; }

function draw(){
  if(tab!=='graph') return;
  ctx.clearRect(0,0,W,H);
  ctx.save(); ctx.translate(W/2+tx,H/2+ty); ctx.scale(zoom,zoom);
  const set=new Set(vis);
  const near=new Set();
  const focusId = hover || sel;
  if (document.getElementById('gnb').checked && focusId){ near.add(focusId);
    for(const e of E){ if(e[0]===focusId) near.add(e[1]); if(e[1]===focusId) near.add(e[0]); } }
  const dim = near.size>0;
  if (document.getElementById('glay').value!=='force'){
    ctx.fillStyle='#8c959f'; ctx.textAlign='center'; ctx.font = (11/zoom)+'px -apple-system,Helvetica,Arial';
    let top=1e9; for (const id of vis){ const p=pos[id]; if(p) top=Math.min(top,p[1]); }
    for (const h of headX) ctx.fillText(h.kind, h.x, top-14/zoom);
  }
  for (const e of E){
    if(!set.has(e[0])||!set.has(e[1])) continue;
    const a=pos[e[0]], b=pos[e[1]]; if(!a||!b) continue;
    const hi = !dim || (near.has(e[0])&&near.has(e[1]));
    ctx.strokeStyle = hi ? (e[2]==='settled_by' ? '#1a7f3755' : e[2]==='part_of' ? '#b9c4cf' : '#e3e8ee') : '#f4f6f8';
    ctx.lineWidth = (hi ? (e[2]==='settled_by'?1.3:e[2]==='part_of'?1.1:0.8) : 0.5)/zoom;
    ctx.beginPath(); ctx.moveTo(a[0],a[1]); ctx.lineTo(b[0],b[1]); ctx.stroke();
  }
  for (const [id,title,kind,status] of N){
    if(!set.has(id)) continue;
    const p=pos[id]; if(!p) continue;
    const d=DEG[id]||1, r=(3+Math.min(6,Math.sqrt(d)*1.4));
    const on = !dim || near.has(id);
    ctx.globalAlpha = on?1:0.15;
    ctx.fillStyle = id===sel ? '#cf222e' : (id===hover ? '#1f6feb' : rgb(colour(kind)));
    ctx.beginPath(); ctx.arc(p[0],p[1], r/Math.sqrt(zoom), 0, 6.283); ctx.fill();
    const showLabel = id===sel || id===hover || (zoom>1.6 && on && d>=3);
    if (showLabel){
      ctx.globalAlpha = 1;
      ctx.fillStyle='#1f2328';
      ctx.font = (10/zoom)+'px -apple-system,Helvetica,Arial';
      ctx.textAlign='center';
      ctx.fillText(id.split('/')[1].slice(0,30), p[0], p[1] - (r+5)/Math.sqrt(zoom));
    }
  }
  ctx.globalAlpha=1; ctx.restore();
}

function hit(x,y){
  const wx=(x-W/2-tx)/zoom, wy=(y-H/2-ty)/zoom;
  let best=null, bd=1e9;
  for(const id of vis){ const p=pos[id]; if(!p) continue;
    const d=Math.hypot(p[0]-wx,p[1]-wy); if(d<bd){bd=d;best=id;} }
  return bd<16? best : null;
}
let dragging=false, moved=false, lx=0, ly=0;
cv.addEventListener('mousedown',e=>{dragging=true;moved=false;lx=e.offsetX;ly=e.offsetY;cv.classList.add('drag')});
cv.addEventListener('mousemove',e=>{
  if(dragging){ tx+=e.offsetX-lx; ty+=e.offsetY-ly; lx=e.offsetX; ly=e.offsetY; moved=true; draw(); return; }
  const id=hit(e.offsetX,e.offsetY);
  if(id){ const c=C[id]; tip.style.display='block'; tip.style.left=(e.offsetX+12)+'px'; tip.style.top=(e.offsetY+12)+'px';
          tip.textContent=id+' — '+c.title+' ['+c.status+']'; }
  else tip.style.display='none';
});
window.addEventListener('mouseup',e=>{
  if(dragging && !moved){ const id=hit(lx,ly); if(id){ showTab('card'); show(id); } }
  dragging=false; cv.classList.remove('drag');
});
cv.addEventListener('wheel',e=>{
  e.preventDefault();
  const f = e.deltaY<0 ? 1.12 : 1/1.12;
  const nz = Math.min(6, Math.max(0.35, zoom*f));
  const wx=(e.offsetX-W/2-tx)/zoom, wy=(e.offsetY-H/2-ty)/zoom;
  tx -= wx*(nz-zoom); ty -= wy*(nz-zoom); zoom=nz; draw();
},{passive:false});
window.addEventListener('resize',()=>{ if(tab==='graph'){ resize(); layout(); draw(); } });

// legend
document.getElementById('legend').innerHTML =
  kinds.map(k=>'<span><span class="k" style="background:'+colour(k)+'"></span>'+k+'</span>').join('');

resize(); layout(); renderList(); window.addEventListener('load', ()=>setTimeout(renderMath,0));
if (location.hash) show(location.hash.slice(1)); else show(N[0][0]);
</script>
"""
    mkpath(dirname(path))
    write(path, html)
    return path
end
