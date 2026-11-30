"""Build a relationship map of module_offline.bin for visualisation.

Nodes   : 64 KiB code regions (.text is 755 regions).
Edges   : direct-call weights between regions (graph_call_edges.csv).
Labels  : which subsystem's literals the region's functions reference
          (X-hits.tsv -> family_census.py's patterns), plus the region's
          hottest called/calling functions.

Writes graph/graph.json, graph/architecture.dot, graph/architecture.graphml.
"""
import collections
import csv
import json
import pathlib
import re

import networkx as nx

OUT = pathlib.Path('graph')
OUT.mkdir(exist_ok=True)
TEXT_LO, TEXT_HI = 0x1000, 0x2F2B3D3

FAM = [
    ('D3D/DXGI', r'(?i)(d3d1[12]|dxgi|pm_dx|SwapChain|FeatureLevel|CreatePipelineState)'),
    ('NGX/DLSS', r'(?i)(nvapi|nvngx|NVSDK_NGX|DLSS|NGX_)'),
    ('AMD (AGS/ADL)', r'(?i)(\bags[A-Z]|AmdPowerXpress|ADLX?_|FidelityFX|fsr)'),
    ('XeSS', r'(?i)(xess|XeSS)'),
    ('Vulkan', r'(?i)(vk[A-Z][A-Za-z]+|vulkan)'),
    ('Wwise', r'(?i)(AK::|Wwise|Ak[A-Z][a-z]|CAk[A-Z]|DolbyWwise)'),
    ('Domino physics', r'(?i)(dmBody|dmWorld|Domino|characterMover|dm[A-Z][a-z]+)'),
    ('Enlighten', r'(?i)Enlighten|teEnlighten'),
    ('Oodle', r'(?i)(oodle|Kraken|leviathan|newlz)'),
    ('protobuf/Jam', r'(?i)(protobuf|\.proto|Field does not match|JamMessage|bgs/low)'),
    ('SQLite', r'(?i)(sqlite|%Q\b|SQLITE_)'),
    ('curl/OpenSSL', r'(?i)(curl_|SSL_|X509|CRYPT_E_|BIO_)'),
    ('Steam', r'(?i)Steam'),
    ('Battle.net', r'(?i)(bnet|BNL_|BattleNet|battle\.net)'),
    ('Vivox', r'(?i)vivox'),
    ('ImGui', r'(?i)imgui'),
    ('telemetry/crash', r'(?i)(Telemetry|PCLStats|MiniDump|WER_)'),
    ('CASC/content', r'(?i)(\.blte|\.idx\b|CASC|\.casc|data\.%03d|\.build\.info)'),
    ('Statescript', r'(?i)(Statescript|statescript)'),
    ('replay', r'(?i)replay'),
]
FAM_RX = [(n, re.compile(p)) for n, p in FAM]

# ---- function -> families --------------------------------------------------
fn_fam = collections.defaultdict(collections.Counter)
with open('X-hits.tsv', encoding='utf-8', errors='replace') as fh:
    next(fh)
    for line in fh:
        p = line.rstrip('\n').split(' ', 4)
        if len(p) < 5 or p[3] == 'none':
            continue
        fn = int(p[3], 16)
        s = p[4]
        for name, rx in FAM_RX:
            if rx.search(s):
                fn_fam[fn][name] += 1

# ---- region graph ----------------------------------------------------------
G = nx.Graph()
region_family = collections.defaultdict(collections.Counter)
region_calls_in = collections.Counter()
region_calls_out = collections.Counter()
region_funcs = collections.Counter()
hot_in = collections.defaultdict(list)
hot_out = collections.defaultdict(list)

with open('graph_nodes.csv') as fh:
    for row in csv.DictReader(fh):
        rva = int(row['root'], 16)
        region_funcs[rva >> 16] += 1
        for name, c in fn_fam.get(rva, {}).items():
            region_family[rva >> 16][name] += c

pair = collections.Counter()
with open('graph_call_edges.csv') as fh:
    for row in csv.DictReader(fh):
        a = row['caller']
        b = row['callee']
        n = int(row['count'])
        ra = (int(a, 16) >> 16) if not a.startswith('gap:') else ('gap', int(a[4:], 16))
        rb = (int(b, 16) >> 16) if not b.startswith('gap:') else ('gap', int(b[4:], 16))
        pair[(ra, rb)] += n
        if ra != rb:
            region_calls_out[ra] += n
            region_calls_in[rb] += n
        if not b.startswith('gap:'):
            hot_in[rb].append((n, b))
        if not a.startswith('gap:'):
            hot_out[ra].append((n, a))

for (a, b), w in pair.items():
    if a == b or w < 2:
        continue
    def nid(r):
        return ('gap-%04x' % r[1]) if isinstance(r, tuple) else ('r%04x' % r)
    G.add_edge(nid(a), nid(b), weight=w)

print('regions with edges:', G.number_of_nodes(), 'edges:', G.number_of_edges())

# prune to the strongest structure for drawing
strong = [(u, v, d['weight']) for u, v, d in G.edges(data=True)]
strong.sort(key=lambda t: -t[2])
keep = set()
for u, v, w in strong[:1800]:
    keep.add((u, v))
H = G.edge_subgraph(keep).copy()
H.remove_nodes_from([n for n in list(H.nodes) if H.degree(n) == 0])
print('drawing graph:', H.number_of_nodes(), 'nodes', H.number_of_edges(), 'edges')

# ---- layout ---------------------------------------------------------------
pos = nx.spring_layout(H, seed=7, k=1.9 / (H.number_of_nodes() ** 0.5), iterations=350, weight='weight')

# ---- nodes ----------------------------------------------------------------
def region_of(nid):
    if nid.startswith('gap-'):
        return ('gap', int(nid[4:], 16))
    return int(nid[1:], 16)

nodes = []
for nid in H.nodes:
    r = region_of(nid)
    is_gap = isinstance(r, tuple)
    reg = r[1] if is_gap else r
    fam = region_family.get(reg, collections.Counter())
    top_fam = fam.most_common(1)[0][0] if fam else 'engine/CRT (no literals)'
    fin = region_calls_in.get(r, 0) if not is_gap else 0
    fout = region_calls_out.get(r, 0) if not is_gap else 0
    hi = sorted(hot_in.get(r, []), reverse=True)[:3] if not is_gap else []
    ho = sorted(hot_out.get(r, []), reverse=True)[:3] if not is_gap else []
    nodes.append({
        'id': nid,
        'region': ('gap:%04x' % reg) if is_gap else ('%08x-%08x' % (reg << 16, min((reg << 16) + 0x10000, TEXT_HI))),
        'rva': ('%x' % (reg << 16)),
        'kind': 'gap' if is_gap else 'code',
        'family': top_fam,
        'families': dict(fam.most_common(6)),
        'functions': region_funcs.get(reg, 0),
        'calls_in': fin,
        'calls_out': fout,
        'called_by': [{'fn': '0x%x' % int(a, 16), 'n': c} for c, a in hi],
        'calls': [{'fn': '0x%x' % int(a, 16), 'n': c} for c, a in ho],
        'x': round(float(pos[nid][0]) * 1000, 2),
        'y': round(float(pos[nid][1]) * 1000, 2),
        'size': round(4 + 26 * (H.degree(nid, weight='weight') / max(1, max(H.degree(n, weight='weight') for n in H.nodes))) ** 0.5, 2),
    })
edges = [{'s': u, 't': v, 'w': d['weight']} for u, v, d in H.edges(data=True)]

data = {'nodes': nodes, 'edges': edges, 'source': 'module_offline.bin (sha256 12ACFD11...EB6300)'}
json.dump(data, open(OUT / 'graph.json', 'w'), indent=0)
print('wrote graph/graph.json  nodes=%d edges=%d' % (len(nodes), len(edges)))
print('family spread:', collections.Counter(n['family'] for n in nodes).most_common(12))

# ---- DOT / GraphML for external tools -------------------------------------
with open(OUT / 'architecture.dot', 'w') as fh:
    fh.write('graph architecture {\n  layout=sfdp; overlap=false; splines=true;\n')
    fh.write('  node [shape=box, style=filled, fontsize=9, fillcolor="#dddddd"];\n')
    for n in nodes:
        fh.write('  "%s" [label="%s\\n%s", width=%.2f];\n' % (
            n['id'], n['region'], n['family'], max(0.3, n['size'] / 40)))
    for e in edges:
        fh.write('  "%s" -- "%s" [penwidth=%.2f];\n' % (e['s'], e['t'], 0.3 + (e['w'] ** 0.5) / 30))
    fh.write('}\n')
nx.write_graphml(H, OUT / 'architecture.graphml')
print('wrote graph/architecture.dot and graph/architecture.graphml')
