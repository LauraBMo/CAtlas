// Graph tab of the browser: Cytoscape.js, dagre for the layered layout, cose for the force one.
// Read and inlined by render.jl after the page script, which defines N, E, C, COL, DEG, kinds,
// statuses, esc, colour, show, showTab, cardHtml and wireCard.
//
// Mouse: left click a node selects it and shows its card in the side panel; clicking the
// selected node again, or double-clicking, highlights its neighbours; dragging a node moves it;
// dragging the background pans; the wheel zooms at the cursor in small steps; right click on a
// node opens a menu; the middle button does nothing.

const gpane = document.getElementById('graphpane');
const gcard = document.getElementById('gcard'), gcardbody = document.getElementById('gcardbody');
const gmenu = document.getElementById('gmenu'), tip = document.getElementById('tip');
const gk = document.getElementById('gk'), gs = document.getElementById('gs'), glay = document.getElementById('glay');
gk.innerHTML = '<option value="">all kinds</option>' + kinds.map(k => '<option>' + k + '</option>').join('');
gs.innerHTML = '<option value="">all statuses</option>' + statuses.map(s => '<option>' + s + '</option>').join('');

const WHEEL_STEP = 1.1;     // zoom factor per wheel notch
const RELCOLOUR = {settled_by: '#1a7f37', part_of: '#9aa6b2'};

// part_of edges are stored parent → child so that dagre ranks stratum → family → result;
// the arrow is drawn at the source end, so it still points from the child to its parent.
const elements = N.map(([id, title, kind, status]) => ({group: 'nodes', data: {
  id, kind, status, label: id.split('/')[1].slice(0, 30), colour: colour(kind),
  size: 2 * (3 + Math.min(6, Math.sqrt(DEG[id] || 1) * 1.4))}}));
E.forEach(([s, t, rel], i) => {
  if (!C[s] || !C[t]) return;
  const up = rel === 'part_of';
  elements.push({group: 'edges', data: {id: 'e' + i, rel, source: up ? t : s, target: up ? s : t,
    colour: RELCOLOUR[rel] || '#d0d7de'}, classes: up ? 'up' : ''});
});

const cy = cytoscape({
  container: document.getElementById('gcy'),
  elements,
  minZoom: 0.1, maxZoom: 6,
  userZoomingEnabled: false,          // the wheel is handled below, at a fixed step
  boxSelectionEnabled: false,
  autounselectify: true,              // selection is ours (the .sel class), not Cytoscape's
  style: [
    {selector: 'node', style: {'background-color': 'data(colour)', width: 'data(size)', height: 'data(size)',
      label: 'data(label)', 'font-size': 10, color: '#1f2328', 'text-valign': 'top', 'text-margin-y': -3,
      'min-zoomed-font-size': 7, 'font-family': '-apple-system,Helvetica,Arial,sans-serif'}},
    {selector: 'edge', style: {width: 1, 'line-color': 'data(colour)', 'curve-style': 'bezier',
      'target-arrow-shape': 'triangle', 'target-arrow-color': 'data(colour)', 'arrow-scale': 0.6}},
    {selector: 'edge.up', style: {'target-arrow-shape': 'none', 'source-arrow-shape': 'triangle',
      'source-arrow-color': 'data(colour)'}},
    {selector: 'edge[rel = "settled_by"]', style: {width: 1.4}},
    {selector: 'node.hover', style: {'background-color': '#1f6feb'}},
    {selector: 'node.sel', style: {'background-color': '#cf222e', 'font-weight': 'bold'}},
    {selector: '.faded', style: {opacity: 0.12}},
    {selector: '.off', style: {display: 'none'}},
  ],
  layout: {name: 'preset'},
});

let gsel = null, laidOut = false;

function runLayout(){
  const eles = cy.elements().not('.off');
  const opts = glay.value === 'force'
    ? {name: 'cose', animate: false, randomize: true, nodeRepulsion: () => 8000, idealEdgeLength: () => 60, padding: 30}
    : {name: 'dagre', rankDir: 'LR', nodeSep: 6, rankSep: 90, padding: 30, animate: false};
  eles.layout(opts).run();
  cy.fit(eles, 30);
  laidOut = true;
}

// kind/status filters; nodes hidden from the menu stay hidden until "reset view"
function applyFilters(){
  cy.batch(() => {
    cy.nodes().forEach(n => {
      const ok = (!gk.value || n.data('kind') === gk.value) && (!gs.value || n.data('status') === gs.value);
      n.toggleClass('off', !ok || n.hasClass('hidden'));
    });
    cy.edges().forEach(e => e.toggleClass('off', e.source().hasClass('off') || e.target().hasClass('off')));
  });
}

// ---------- selection, card panel, neighbourhood ----------
// Called by show() so that a card opened from the list is also the selected node.
function graphMark(id){
  gsel = id;
  cy.batch(() => { cy.nodes('.sel').removeClass('sel'); const n = cy.getElementById(id); if (n.nonempty()) n.addClass('sel'); });
}

function graphSelect(id){
  if (!C[id]) return;
  show(id);                                       // the Card tab, the list and the hash follow along
  gcardbody.innerHTML = cardHtml(id);
  wireCard(gcardbody, graphSelect);
  if (gcard.style.display !== 'block'){ gcard.style.display = 'block'; cy.resize(); }
}

// rel: only edges of that relation; otherwise every edge
function highlight(id, rel){
  const n = cy.getElementById(id);
  const edges = rel ? n.connectedEdges('[rel = "' + rel + '"]') : n.connectedEdges();
  const keep = n.union(edges).union(edges.connectedNodes());
  cy.batch(() => { cy.elements().addClass('faded'); keep.removeClass('faded'); });
}
function clearHighlight(){ cy.elements().removeClass('faded'); }

cy.on('tap', 'node', ev => {
  const id = ev.target.id();
  if (id === gsel && gcard.style.display === 'block') highlight(id); else graphSelect(id);
});
cy.on('dbltap', 'node', ev => highlight(ev.target.id()));
cy.on('tap', ev => { if (ev.target === cy){ clearHighlight(); hideMenu(); } });

document.getElementById('gclose').onclick = () => { gcard.style.display = 'none'; cy.resize(); };

// ---------- hover tooltip ----------
cy.on('mouseover', 'node', ev => {
  const id = ev.target.id(), c = C[id], p = ev.renderedPosition;
  ev.target.addClass('hover');
  tip.style.display = 'block'; tip.style.left = (p.x + 12) + 'px'; tip.style.top = (p.y + 12) + 'px';
  tip.textContent = id + ' — ' + c.title + ' [' + c.status + ']';
});
cy.on('mouseout', 'node', ev => { ev.target.removeClass('hover'); tip.style.display = 'none'; });
cy.on('grab pan zoom', () => { tip.style.display = 'none'; });

// ---------- wheel: zoom at the cursor, one fixed step per event ----------
document.getElementById('gcy').addEventListener('wheel', e => {
  e.preventDefault();
  hideMenu();
  const r = e.currentTarget.getBoundingClientRect();
  const level = cy.zoom() * (e.deltaY < 0 ? WHEEL_STEP : 1 / WHEEL_STEP);
  cy.zoom({level, renderedPosition: {x: e.clientX - r.left, y: e.clientY - r.top}});
}, {passive: false});

// ---------- middle button: nothing ----------
// Captured on the pane, before Cytoscape's own listener on its container sees it.
for (const t of ['mousedown', 'mouseup', 'auxclick'])
  gpane.addEventListener(t, e => { if (e.button === 1){ e.preventDefault(); e.stopPropagation(); } }, true);

// ---------- right-click menu ----------
let menuFor = null;
gpane.addEventListener('contextmenu', e => e.preventDefault());
cy.on('cxttap', 'node', ev => {
  menuFor = ev.target.id();
  const p = ev.renderedPosition;
  gmenu.style.left = p.x + 'px'; gmenu.style.top = p.y + 'px'; gmenu.style.display = 'block';
});
cy.on('cxttap', ev => { if (ev.target === cy) hideMenu(); });
function hideMenu(){ gmenu.style.display = 'none'; menuFor = null; }
document.addEventListener('keydown', e => { if (e.key === 'Escape') hideMenu(); });
document.addEventListener('mousedown', e => { if (!gmenu.contains(e.target)) hideMenu(); });

gmenu.addEventListener('click', e => {
  const act = e.target.dataset.act, id = menuFor;
  if (!act || !id) return;
  hideMenu();
  const n = cy.getElementById(id);
  if (act === 'open'){ showTab('card'); show(id); }
  else if (act === 'hide'){ n.addClass('hidden'); applyFilters(); }
  else if (act === 'settled_by' || act === 'part_of') highlight(id, act);
  else if (act === 'centre') cy.animate({center: {eles: n}}, {duration: 250});
});

// ---------- toolbar ----------
gk.onchange = gs.onchange = () => { applyFilters(); runLayout(); };
glay.onchange = runLayout;
document.getElementById('greset').onclick = () => {
  cy.nodes().removeClass('hidden'); clearHighlight(); applyFilters(); runLayout();
};

// The pane has no size while hidden: lay out on first display, resize on every display.
function graphShown(){ cy.resize(); if (!laidOut) runLayout(); }
window.addEventListener('resize', () => { if (tab === 'graph') cy.resize(); });

document.getElementById('legend').innerHTML =
  kinds.map(k => '<span><span class="k" style="background:' + colour(k) + '"></span>' + k + '</span>').join('') +
  '<span>→ settled_by in green, part_of in grey</span>';
