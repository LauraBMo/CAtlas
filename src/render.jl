# A single-file HTML browser: no build tooling, no server; the graph library is inlined.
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

# The graph tab: Cytoscape.js and its dagre layout (vendored, see assets/vendor/README.md), then our
# assets/graph.js. All are inlined so the page stays one file that works offline.
const ASSETS_DIR = joinpath(@__DIR__, "assets")
const VENDOR_JS = ("cytoscape.min.js", "cytoscape-dagre.min.js")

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
    vendor_js = join((read(joinpath(ASSETS_DIR, "vendor", f), String) for f in VENDOR_JS), "\n</script>\n<script>")
    graph_js = read(joinpath(ASSETS_DIR, "graph.js"), String)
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
 .cardview h1{font-size:20px;margin:.2em 0 .5em}
 .cardview pre{background:#f6f8fa;padding:10px;overflow:auto;border-radius:6px}
 .cardview code{background:#f6f8fa;padding:1px 4px;border-radius:4px}
 .cardview .wl{color:#1f6feb;text-decoration:none;border-bottom:1px dotted #1f6feb}
 .cardview table{border-collapse:collapse;margin:8px 0}
 .cardview th,.cardview td{border:1px solid #d0d7de;padding:4px 8px;text-align:left;font-size:13px}
 .cardview th{background:#f6f8fa}
 .meta{font-size:12px;color:#57606a;border-bottom:1px solid #d0d7de;padding-bottom:8px;margin-bottom:10px}
 .meta a{color:#1f6feb;text-decoration:none}
 .badge{display:inline-block;padding:1px 6px;border-radius:10px;font-size:11px;margin-left:4px}
 .b-code{background:#e8f5ec;color:#1a7f37}
 .b-none{background:#f6f8fa;color:#57606a;border:1px solid #d0d7de}
 .links{margin:6px 0 2px}
 .links a{display:inline-block;margin:2px 10px 2px 0}
 #graphpane{flex:1;position:relative;display:none;min-height:0}
 #gcy{flex:1;min-width:0;position:relative}
 #gcard{width:380px;min-width:380px;border-left:1px solid #d0d7de;overflow:auto;display:none;position:relative}
 #gcardbody{padding:14px 18px}
 #gclose{position:sticky;top:0;float:right;margin:6px;border:1px solid #d0d7de;border-radius:5px;background:#fff;cursor:pointer;font:inherit}
 #gbar{position:absolute;top:8px;left:8px;z-index:2;background:#fffffff0;border:1px solid #d0d7de;border-radius:8px;padding:6px 8px;font-size:12px;display:flex;gap:10px;flex-wrap:wrap;align-items:center;max-width:calc(100% - 420px)}
 #gbar select,#gbar button{font:inherit;font-size:12px;padding:2px 6px;border:1px solid #d0d7de;border-radius:5px;background:#fff}
 #legend{position:absolute;bottom:8px;left:8px;z-index:2;background:#fffffff0;border:1px solid #d0d7de;border-radius:8px;padding:6px 8px;font-size:11px}
 #legend span{margin-right:10px;white-space:nowrap}
 #gmenu{position:absolute;z-index:3;display:none;background:#fff;border:1px solid #d0d7de;border-radius:8px;box-shadow:0 4px 14px #0002;padding:4px 0;font-size:13px}
 #gmenu div{padding:4px 14px;cursor:pointer;white-space:nowrap}
 #gmenu div:hover{background:#f6f8fa}
 #tip{position:absolute;z-index:3;pointer-events:none;background:#1f2328;color:#fff;font-size:12px;padding:3px 7px;border-radius:5px;display:none;max-width:280px}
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
  <div id="card" class="cardview"><p>Select a card, or open the <b>Graph</b> tab to see the whole database.</p></div>
  <div id="graphpane">
    <div id="gcy"></div>
    <div id="gcard"><button id="gclose" title="close">×</button><div id="gcardbody" class="cardview"></div></div>
    <div id="gbar">
      <label>kind <select id="gk"></select></label>
      <label>status <select id="gs"></select></label>
      <label>layout <select id="glay"><option value="layered">layered</option><option value="force">force</option></select></label>
      <button id="greset">reset view</button>
    </div>
    <div id="legend"></div>
    <div id="tip"></div>
    <div id="gmenu">
      <div data-act="open">Open full card</div>
      <div data-act="hide">Hide</div>
      <div data-act="settled_by">Expand: settled_by only</div>
      <div data-act="part_of">Expand: part_of only</div>
      <div data-act="centre">Centre</div>
    </div>
  </div>
 </div>
</div>
<script>
const D = $payload;
const N = D.nodes, E = D.edges, C = D.cards, COL = D.colours, DEG = D.deg, REPO = D.repo;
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
function cardHtml(id){
  const c=C[id];
  let meta='<b>'+esc(id)+'</b> · '+c.kind+' · '+c.status+
           '<span class="badge '+(c.support==='code'?'b-code':'b-none')+'">'+
           (c.support==='code'?'check bundled':'no bundled check')+'</span>';
  meta += ' · tags: '+(c.tags.map(esc).join(', ')||'—')+' · <a href="'+REPO+'/'+c.path+'" target="_blank" rel="noopener">'+esc(c.path)+' ↗</a>';
  if (c.ev.length) meta += '<br/>code: '+c.ev.map(e=>'<a href="'+REPO+'/'+e[0]+'" target="_blank" rel="noopener">'+esc(e[0])+'</a>'+(e[1]?' <code>'+esc(e[1])+'</code>':'')).join(' · ');
  const rel=[];
  for (const e of E.filter(e=>e[0]===id)) rel.push('→ '+e[2]+' <a class="wl" href="#'+e[1]+'">'+esc(e[1])+'</a>');
  for (const e of E.filter(e=>e[1]===id)) rel.push('← '+e[2]+' <a class="wl" href="#'+e[0]+'">'+esc(e[0])+'</a>');
  return '<h1>'+(c.titleHtml||esc(c.title))+'</h1><div class="meta">'+meta+linkList(c)+
    (rel.length?'<div>'+rel.join('<br/>')+'</div>':'')+'</div>'+c.html;
}
// card links open `follow(id)` in place; maths is rendered once the HTML is in the page
function wireCard(root, follow){
  root.querySelectorAll('a.wl').forEach(a=>{a.onclick=(ev)=>{ev.preventDefault();follow(a.getAttribute('href').slice(1))}});
  renderMath(root);
}
function show(id){
  if(!C[id]) return;
  for (const el of list.children) el.classList.toggle('sel', el.dataset.id===id);
  card.innerHTML=cardHtml(id);
  wireCard(card, show);
  location.hash=id; graphMark(id);
}

function renderMath(root){
  if (!window.katex) return;                    // offline: the TeX stays as written
  for (const el of root.querySelectorAll('span.math')){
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
  document.getElementById('graphpane').style.display = t==='graph'?'flex':'none';
  if (t==='graph') graphShown();
}
document.getElementById('tabcard').onclick=()=>showTab('card');
document.getElementById('tabgraph').onclick=()=>showTab('graph');
</script>
<script>$(vendor_js)</script>
<script>$(graph_js)</script>
<script>
renderList(); window.addEventListener('load', ()=>setTimeout(()=>{renderMath(card); renderMath(gcardbody)},0));
if (location.hash) show(location.hash.slice(1)); else show(N[0][0]);
</script>
"""
    mkpath(dirname(path))
    write(path, html)
    return path
end
