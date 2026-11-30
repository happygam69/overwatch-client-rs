"""Render graph/bins.json + graph/families.json into one self-contained
interactive page (`graph/architecture.html`), plus GraphML/DOT exports.

Two views:
  MAP   - nodes laid out on a circle in address order (RVA), chords = call bundles
  FORCE - nodes laid out by call weight (spring), i.e. who talks to whom
No external dependencies: the JSON is embedded, drawing is plain canvas 2D.
"""
import json
import math
import pathlib

import networkx as nx

OUT = pathlib.Path('analysis/graph')
bins_data = json.load(open(OUT / 'bins.json'))
fam_data = json.load(open(OUT / 'families.json'))

PALETTE = {
    'engine/CRT (no literals)': '#8a8f98',
    'Wwise': '#e4572e',
    'Enlighten': '#f4a259',
    'Oodle': '#8cb369',
    'protobuf/Jam': '#5b8e7d',
    'Battle.net': '#3f88c5',
    'SQLite': '#7b6cf6',
    'D3D/DXGI': '#d1495b',
    'NGX/DLSS': '#76b041',
    'AMD AGS': '#af3800',
    'XeSS': '#2a9d8f',
    'Domino physics': '#c46b02',
    'telemetry/crash': '#9d4edd',
    'ImGui': '#00a8e8',
    'CASC/content': '#ffd166',
    'curl/OpenSSL': '#6d9dc5',
    'Steam': '#4f5d75',
    'Statescript': '#ef476f',
    'replay': '#118ab2',
}

nodes = bins_data['nodes']
edges = bins_data['edges']
idx = {n['id']: i for i, n in enumerate(nodes)}
n = len(nodes)

# ---- view 1: circle in address order --------------------------------------
R = 1.0
for i, nd in enumerate(nodes):
    a = 2 * math.pi * i / n - math.pi / 2
    nd['mx'] = R * math.cos(a)
    nd['my'] = R * math.sin(a)
    nd['ma'] = a

# ---- view 2: spring by call weight ----------------------------------------
G = nx.Graph()
for nd in nodes:
    G.add_node(nd['id'])
for e in edges:
    G.add_edge(e['s'], e['t'], weight=e['w'])
pos = nx.spring_layout(G, seed=5, weight='weight', iterations=400, k=1.6 / math.sqrt(n))
for nd in nodes:
    nd['fx'], nd['fy'] = float(pos[nd['id']][0]), float(pos[nd['id']][1])

# ---- family graph ----------------------------------------------------------
fam_nodes = fam_data['nodes']
for f in fam_nodes:
    f['color'] = PALETTE.get(f['id'], '#8a8f98')

data = {
    'nodes': nodes,
    'edges': edges,
    'families': fam_nodes,
    'familyEdges': fam_data['edges'],
    'palette': PALETTE,
    'stats': {
        'bins': n,
        'edges': len(edges),
        'calls': sum(e['w'] for e in edges),
        'artifact': 'module_offline.bin  sha256 12ACFD11...EB6300',
    },
}

HTML = """<!doctype html>
<meta charset="utf-8">
<title>Overwatch client - call relationship map</title>
<style>
  :root { color-scheme: dark; }
  html,body { margin:0; height:100%; background:#11141a; color:#dfe3ea;
              font:13px/1.4 ui-sans-serif,system-ui,Segoe UI,Roboto,sans-serif; }
  #app { position:fixed; inset:0; }
  canvas { display:block; width:100%; height:100%; cursor:grab; }
  canvas.drag { cursor:grabbing; }
  .panel { position:fixed; background:#171b23ee; border:1px solid #2b3240;
           border-radius:10px; padding:10px 12px; backdrop-filter:blur(6px); }
  #hud { left:12px; top:12px; max-width:330px; }
  #hud h1 { font-size:14px; margin:0 0 6px; font-weight:600; letter-spacing:.2px; }
  #hud p { margin:4px 0; color:#9aa4b2; }
  #hud .row { display:flex; gap:6px; flex-wrap:wrap; margin-top:8px; }
  button { background:#222936; color:#dfe3ea; border:1px solid #333c4d;
           border-radius:7px; padding:5px 9px; font:inherit; cursor:pointer; }
  button.on { background:#2f6feb; border-color:#2f6feb; }
  input { background:#0e1116; border:1px solid #2b3240; color:#dfe3ea;
          border-radius:7px; padding:5px 8px; font:inherit; width:150px; }
  #tip { position:fixed; pointer-events:none; max-width:330px; display:none;
         z-index:9; font-size:12px; line-height:1.45; }
  #tip b { color:#fff; }
  #tip .muted { color:#98a2b3; }
  .chip { display:inline-block; width:9px; height:9px; border-radius:2px;
          margin-right:5px; vertical-align:middle; }
  #legend { right:12px; top:12px; font-size:12px; }
  #legend div { white-space:nowrap; }
  #legend .c { display:flex; align-items:center; gap:6px; }
</style>
<div id="app"><canvas id="cv"></canvas></div>
<div class="panel" id="hud">
  <h1>Overwatch client &mdash; call relationship map</h1>
  <p id="sub"></p>
  <div class="row">
    <button id="bMap" class="on">address map</button>
    <button id="bForce">force (by calls)</button>
    <button id="bFam">subsystems</button>
    <input id="q" placeholder="filter family or RVA">
  </div>
  <div class="row" style="align-items:center;gap:8px">
    <span style="color:#9aa4b2">min edge</span>
    <input id="mw" type="range" min="20" max="2000" step="20" value="250" style="width:150px">
    <span id="mwv" style="color:#dfe3ea;min-width:38px">250</span>
  </div>
  <p style="margin-top:8px;color:#6f7a8a">drag to pan &middot; wheel to zoom &middot; hover for detail &middot; click to isolate</p>
</div>
<div class="panel" id="legend"></div>
<div class="panel" id="tip"></div>
<script>
const DATA = __DATA__;
const cv = document.getElementById('cv'), ctx = cv.getContext('2d');
const tip = document.getElementById('tip');
let W = 0, H = 0, dpr = Math.min(2, devicePixelRatio || 1);
let view = 'force', sel = null, hover = null, q = '', minW = 250;
let cam = { x: 0, y: 0, k: 1 };

function resize() {
  W = innerWidth; H = innerHeight;
  cv.width = W * dpr; cv.height = H * dpr;
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  draw();
}
addEventListener('resize', resize);

const N = DATA.nodes, E = DATA.edges, PAL = DATA.palette;
const byId = new Map(N.map(n => [n.id, n]));

function famColor(f) { return PAL[f] || '#8a8f98'; }

function place() {
  // world coords -> screen
  const S = Math.min(W, H) * 0.42 * cam.k;
  return {
    cx: W / 2 + cam.x, cy: H / 2 + cam.y, S,
    p(n) {
      if (view === 'map') return [this.cx + n.mx * S, this.cy + n.my * S];
      if (view === 'force') return [this.cx + n.fx * S, this.cy + n.fy * S];
      return [this.cx + n.mx * S, this.cy + n.my * S];
    }
  };
}

function nodeR(n) {
  const d = view === 'map' || view === 'force' ? n.degree : 10;
  return Math.max(3.2, 2.2 + 9 * Math.sqrt(d / 90000));
}

function matches(n) {
  if (!q) return true;
  const s = (n.family + ' ' + n.lo + ' ' + n.hi + ' ' + (n.families || []).map(f => f[0]).join(' ')).toLowerCase();
  return s.includes(q.toLowerCase());
}

function draw() {
  ctx.clearRect(0, 0, W, H);
  const P = place();

  // background grid hint
  ctx.save();
  ctx.globalAlpha = 0.05;
  ctx.strokeStyle = '#9aa4b2'; ctx.lineWidth = 1;
  for (let i = -6; i <= 6; i++) {
    ctx.beginPath(); ctx.moveTo(W / 2 + i * 90 * cam.k, 0); ctx.lineTo(W / 2 + i * 90 * cam.k, H); ctx.stroke();
    ctx.beginPath(); ctx.moveTo(0, H / 2 + i * 90 * cam.k); ctx.lineTo(W, H / 2 + i * 90 * cam.k); ctx.stroke();
  }
  ctx.restore();

  // edges
  const neigh = new Set();
  if (sel) { neigh.add(sel); E.forEach(e => { if (e.s === sel) neigh.add(e.t); if (e.t === sel) neigh.add(e.s); }); }
  const maxW = Math.max(...E.map(e => e.w));
  E.forEach(e => {
    const a = byId.get(e.s), b = byId.get(e.t);
    if (!a || !b) return;
    if (q && !(matches(a) || matches(b))) return;
    if (e.w < minW) return;
    const [x1, y1] = P.p(a), [x2, y2] = P.p(b);
    const t = Math.log1p(e.w) / Math.log1p(maxW);
    let alpha = 0.10 + 0.55 * t;
    if (sel) alpha = (e.s === sel || e.t === sel) ? 0.85 : 0.05;
    ctx.strokeStyle = `rgba(190,205,225,${alpha})`;
    ctx.lineWidth = 0.4 + 3.4 * t * Math.min(1.6, cam.k);
    ctx.beginPath();
    if (view === 'map') {
      const mx = (x1 + x2) / 2, my = (y1 + y2) / 2;
      ctx.moveTo(x1, y1);
      ctx.quadraticCurveTo(mx * 0.35 + W / 2 * 0.65, my * 0.35 + H / 2 * 0.65, x2, y2);
    } else {
      ctx.moveTo(x1, y1); ctx.lineTo(x2, y2);
    }
    ctx.stroke();
  });

  // hub labels (force view only) so the map is readable without hovering
  if (view === 'force') {
    ctx.font = '11px ui-sans-serif';
    N.forEach(n => {
      if (n.degree < 6000) return;
      const [x, y] = P.p(n);
      ctx.fillStyle = 'rgba(223,227,234,.85)';
      ctx.fillText(n.lo + '  ' + n.family, x + nodeR(n) + 5, y + 3);
    });
  }

  // nodes
  N.forEach(n => {
    const [x, y] = P.p(n);
    const r = nodeR(n);
    const dim = (q && !matches(n)) || (sel && !neigh.has(n.id));
    ctx.globalAlpha = dim ? 0.22 : 1;
    ctx.beginPath(); ctx.arc(x, y, r, 0, 7);
    ctx.fillStyle = famColor(n.family); ctx.fill();
    ctx.lineWidth = n.id === sel ? 2 : 0.6;
    ctx.strokeStyle = n.id === sel ? '#fff' : 'rgba(0,0,0,.45)';
    ctx.stroke();
    ctx.globalAlpha = 1;
  });
  ctx.globalAlpha = 1;
}

function nearest(mx, my) {
  const P = place();
  let best = null, bd = 18 * 18;
  N.forEach(n => {
    const [x, y] = P.p(n);
    const d = (x - mx) ** 2 + (y - my) ** 2;
    if (d < bd) { bd = d; best = n; }
  });
  return best;
}

cv.addEventListener('mousedown', e => { cv.classList.add('drag'); cam.dragging = { x: e.clientX - cam.x, y: e.clientY - cam.y }; });
addEventListener('mouseup', () => { cv.classList.remove('drag'); cam.dragging = null; });
cv.addEventListener('mousemove', e => {
  if (cam.dragging) {
    cam.x = e.clientX - cam.dragging.x; cam.y = e.clientY - cam.dragging.y; draw(); return;
  }
  const n = nearest(e.clientX, e.clientY);
  if (n !== hover) { hover = n; }
  if (n) {
    const fams = (n.families || []).map(f => f[0] + ' (' + f[1] + ')').join(', ') || '&mdash;';
    tip.style.display = 'block';
    tip.style.left = Math.min(e.clientX + 14, W - 350) + 'px';
    tip.style.top = Math.min(e.clientY + 14, H - 160) + 'px';
    const tc = (n.top_called || []).map(x => `0x${x.fn.slice(2)} (${x.n})`).join(', ') || '&mdash;';
    const tg = (n.top_calling || []).map(x => `0x${x.fn.slice(2)} (${x.n})`).join(', ') || '&mdash;';
    tip.innerHTML = `<b>0x${n.lo} &ndash; 0x${n.hi}</b><br>
      <span class="chip" style="background:${famColor(n.family)}"></span>${n.family}<br>
      <span class="muted">${n.functions} function starts &middot; ${n.degree} call sites involving this slice</span><br>
      <span class="muted">families inside: ${fams}</span><br>
      <span class="muted">busiest callees: ${tc}</span><br>
      <span class="muted">busiest callers: ${tg}</span>`;
  } else tip.style.display = 'none';
});
cv.addEventListener('mouseleave', () => { tip.style.display = 'none'; hover = null; });
cv.addEventListener('wheel', e => {
  e.preventDefault();
  const k = Math.exp(-e.deltaY * 0.0016);
  cam.k = Math.max(0.35, Math.min(6, cam.k * k));
  draw();
}, { passive: false });
cv.addEventListener('click', e => {
  const n = nearest(e.clientX, e.clientY);
  sel = (sel && n && sel === n.id) ? null : (n ? n.id : null);
  draw();
});

document.getElementById('mw').oninput = e => {
  minW = +e.target.value;
  document.getElementById('mwv').textContent = minW;
  draw();
};
const bMap = document.getElementById('bMap'), bForce = document.getElementById('bForce'), bFam = document.getElementById('bFam');
bForce.classList.add('on'); bMap.classList.remove('on');
function setView(v) {
  view = v;
  bMap.classList.toggle('on', v === 'map');
  bForce.classList.toggle('on', v === 'force');
  bFam.classList.toggle('on', v === 'fam');
  document.getElementById('legend').style.display = v === 'fam' ? 'none' : 'block';
  cam.k = 1; cam.x = 0; cam.y = 0; sel = null;
  if (v === 'fam') drawFamilies(); else draw();
}
bMap.onclick = () => setView('map');
bForce.onclick = () => setView('force');
bFam.onclick = () => setView('fam');
document.getElementById('q').oninput = e => { q = e.target.value.trim(); (view === 'fam' ? drawFamilies() : draw()); };

// ---- subsystem view (18 nodes) --------------------------------------------
function drawFamilies() {
  ctx.clearRect(0, 0, W, H);
  const F = DATA.families, FE = DATA.familyEdges;
  if (!F.length) return;
  const cx = W / 2, cy = H / 2, Rr = Math.min(W, H) * 0.33;
  const pos = new Map();
  F.forEach((f, i) => {
    const a = 2 * Math.PI * i / F.length - Math.PI / 2;
    const r = Rr * (0.62 + 0.38 * Math.min(1, Math.log1p(f.functions) / 6.2));
    const x = cx + r * Math.cos(a), y = cy + r * Math.sin(a);
    pos.set(f.id, [x, y, a]);
  });
  const maxW = Math.max(1, ...FE.map(e => e.w));
  FE.forEach(e => {
    const a = pos.get(e.s), b = pos.get(e.t);
    if (!a || !b) return;
    const t = Math.log1p(e.w) / Math.log1p(maxW);
    ctx.strokeStyle = `rgba(190,205,225,${0.15 + 0.6 * t})`;
    ctx.lineWidth = 0.6 + 5 * t;
    const mx = (a[0] + b[0]) / 2, my = (a[1] + b[1]) / 2;
    ctx.beginPath(); ctx.moveTo(cx, cy);
    ctx.quadraticCurveTo(mx, my, (a[0] + b[0]) / 2, (a[1] + b[1]) / 2);
    ctx.stroke();
  });
  F.forEach(f => {
    const p = pos.get(f.id); if (!p) return;
    const r = 6 + 10 * Math.sqrt(f.functions / 500);
    ctx.beginPath(); ctx.arc(p[0], p[1], r, 0, 7);
    ctx.fillStyle = famColor(f.id); ctx.fill();
    ctx.strokeStyle = 'rgba(0,0,0,.5)'; ctx.stroke();
    ctx.fillStyle = '#dfe3ea'; ctx.font = '12px ui-sans-serif';
    const lx = p[0] + (Math.cos(p[2]) * (r + 8)), ly = p[1] + (Math.sin(p[2]) * (r + 8));
    ctx.textAlign = Math.cos(p[2]) < -0.2 ? 'right' : 'left';
    ctx.fillText(`${f.id}`, lx, ly);
  });
  ctx.textAlign = 'left';
  ctx.fillStyle = '#6f7a8a'; ctx.font = '12px ui-sans-serif';
  ctx.fillText('node = subsystem (its own literals), size = functions, width = direct calls between those functions', 16, H - 16);
}

// legend
const lg = document.getElementById('legend');
const counts = {};
N.forEach(n => counts[n.family] = (counts[n.family] || 0) + 1);
lg.innerHTML = Object.entries(counts).sort((a, b) => b[1] - a[1]).map(([f, c]) =>
  `<div class="c"><span class="chip" style="background:${famColor(f)}"></span>${f} <span style="color:#6f7a8a">(${c})</span></div>`).join('');
document.getElementById('sub').textContent =
  `${DATA.stats.bins} address slices, ${DATA.stats.edges} call bundles, ${DATA.stats.calls.toLocaleString()} direct calls - ${DATA.stats.artifact}`;

resize();
</script>
"""

html = HTML.replace('__DATA__', json.dumps(data, separators=(',', ':')))
(OUT / 'architecture.html').write_text(html, encoding='utf-8')
print('wrote analysis/graph/architecture.html  %.1f KB' % ((OUT / 'architecture.html').stat().st_size / 1024))

# ---- exports for external tools -------------------------------------------
from xml.sax.saxutils import escape  # noqa: E402

with open(OUT / 'architecture.dot', 'w', encoding='utf-8') as fh:
    fh.write('graph architecture {\n  layout=sfdp; overlap=false; splines=true;\n')
    fh.write('  node [shape=circle, style=filled, fontsize=9];\n')
    for nd in nodes:
        fh.write('  "b%d" [label="%s\\n%s\\n%d fns", fillcolor="%s", width=%.2f];\n' % (
            nd['id'], nd['lo'], nd['family'].replace('"', ''), nd['functions'],
            PALETTE.get(nd['family'], '#8a8f98'), 0.2 + 0.9 * min(1, math.sqrt(nd['degree'] / 90000))))
    for e in edges:
        fh.write('  "b%d" -- "b%d" [penwidth=%.2f];\n' % (e['s'], e['t'], 0.3 + 3 * (e['w'] / 5000) ** 0.5))
    fh.write('}\n')

G2 = nx.Graph()
for nd in nodes:
    G2.add_node('b%d' % nd['id'], label='%s..%s' % (nd['lo'], nd['hi']), family=nd['family'],
                functions=nd['functions'], degree=nd['degree'])
for e in edges:
    G2.add_edge('b%d' % e['s'], 'b%d' % e['t'], weight=e['w'])
nx.write_graphml(G2, OUT / 'architecture-bin.graphml')
print('wrote analysis/graph/architecture.dot, graph/architecture-bin.graphml')
