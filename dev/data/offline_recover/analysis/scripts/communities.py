"""Community structure of the call graph, at 64 KiB region granularity.

Louvain on the region graph (weights = direct-call counts), then each community is
labelled from the subsystem literals its functions reference (X-hits.tsv).

Writes graph/meta.json (community graph) and graph/full.json (region graph with
community ids) and prints a summary.
"""
import collections
import csv
import json
import pathlib
import re

import networkx as nx

OUT = pathlib.Path('graph')
OUT.mkdir(exist_ok=True)
TEXT_HI = 0x2F2B3D3

FAM = [
    ('D3D/DXGI', r'(?i)(d3d1[12]|dxgi|pm_dx|SwapChain|FeatureLevel|CreatePipelineState)'),
    ('NGX/DLSS', r'(?i)(nvapi|nvngx|NVSDK_NGX|DLSS|NGX_)'),
    ('AMD (AGS/ADL)', r'(?i)(\bags[A-Z]|AmdPowerXpress|ADLX?_|FidelityFX)'),
    ('XeSS', r'(?i)(xess)'),
    ('Wwise', r'(?i)(AK::|Wwise|Ak[A-Z][a-z]|CAk[A-Z]|DolbyWwise)'),
    ('Domino physics', r'(?i)(dmBody|dmWorld|Domino|characterMover|dm[A-Z][a-z]+)'),
    ('Enlighten', r'(?i)Enlighten|teEnlighten'),
    ('Oodle', r'(?i)(oodle|Kraken|leviathan|newlz)'),
    ('protobuf/Jam', r'(?i)(protobuf|\.proto|Field does not match|JamMessage|bgs/low)'),
    ('SQLite', r'(?i)(sqlite|%Q\b|SQLITE_)'),
    ('curl/OpenSSL', r'(?i)(curl_|SSL_|X509|CRYPT_E_|BIO_)'),
    ('Steam', r'(?i)Steam'),
    ('Battle.net', r'(?i)(bnet|BNL_|BattleNet|battle\.net)'),
    ('ImGui', r'(?i)imgui'),
    ('telemetry/crash', r'(?i)(Telemetry|PCLStats|MiniDump|WER_)'),
    ('CASC/content', r'(?i)(\.blte|CASC|data\.%03d|\.build\.info)'),
    ('Statescript', r'(?i)(Statescript)'),
    ('replay', r'(?i)replay'),
]
FAM_RX = [(n, re.compile(p)) for n, p in FAM]

fn_fam = collections.defaultdict(collections.Counter)
with open('X-hits.tsv', encoding='utf-8', errors='replace') as fh:
    next(fh)
    for line in fh:
        p = line.rstrip('\n').split(' ', 4)
        if len(p) < 5 or p[3] == 'none':
            continue
        fn = int(p[3], 16)
        for name, rx in FAM_RX:
            if rx.search(p[4]):
                fn_fam[fn][name] += 1

region_family = collections.defaultdict(collections.Counter)
region_funcs = collections.Counter()
with open('graph_nodes.csv') as fh:
    for row in csv.DictReader(fh):
        rva = int(row['root'], 16)
        region_funcs[rva >> 16] += 1
        for name, c in fn_fam.get(rva, {}).items():
            region_family[rva >> 16][name] += c

G = nx.Graph()
with open('graph_call_edges.csv') as fh:
    for row in csv.DictReader(fh):
        a, b, n = row['caller'], row['callee'], int(row['count'])
        ra = int(a, 16) >> 16 if not a.startswith('gap:') else None
        rb = int(b, 16) >> 16 if not b.startswith('gap:') else None
        if ra is None or rb is None or ra == rb:
            continue
        G.add_edge(ra, rb, weight=G.get_edge_data(ra, rb, {'weight': 0})['weight'] + n)

print('region graph: %d nodes, %d edges, total inter-region calls %d'
      % (G.number_of_nodes(), G.number_of_edges(), sum(d['weight'] for _, _, d in G.edges(data=True))))

comms = nx.community.louvain_communities(G, weight='weight', seed=11, resolution=1.0)
comms = sorted(comms, key=len, reverse=True)
print('communities:', len(comms))

region_comm = {}
for i, c in enumerate(comms):
    for r in c:
        region_comm[r] = i

# ---- label each community --------------------------------------------------
meta_nodes = []
for i, c in enumerate(comms):
    fam = collections.Counter()
    funcs = 0
    for r in c:
        fam.update(region_family.get(r, {}))
        funcs += region_funcs.get(r, 0)
    lo = min(c) << 16
    hi = min(TEXT_HI, (max(c) << 16) + 0x10000)
    top = fam.most_common(3)
    label = top[0][0] if top else 'engine/CRT (no literals)'
    meta_nodes.append({
        'id': i, 'label': label, 'families': top, 'regions': len(c),
        'functions': funcs, 'lo': '%08x' % lo, 'hi': '%08x' % hi,
        'span': len(c),
    })

meta_edges = collections.Counter()
for u, v, d in G.edges(data=True):
    cu, cv = region_comm[u], region_comm[v]
    if cu == cv:
        continue
    meta_edges[(min(cu, cv), max(cu, cv))] += d['weight']

print('\n%-3s %-20s %-6s %-6s %-10s %s' % ('#', 'label', 'regs', 'funcs', 'rva span', 'top families'))
for m in meta_nodes[:24]:
    print('%-3d %-20s %-6d %-6d %s-%s  %s' % (m['id'], m['label'][:20], m['regions'], m['functions'],
                                              m['lo'], m['hi'], m['families'][:3]))

json.dump({'nodes': meta_nodes,
           'edges': [{'s': a, 't': b, 'w': w} for (a, b), w in sorted(meta_edges.items(), key=lambda kv: -kv[1])]},
          open(OUT / 'meta.json', 'w'), indent=0)

json.dump({'nodes': [{
    'id': r, 'region': '%08x-%08x' % (r << 16, min(TEXT_HI, (r << 16) + 0x10000)),
    'comm': region_comm[r],
    'functions': region_funcs.get(r, 0),
    'families': region_family.get(r, collections.Counter()).most_common(4),
    'weight': sum(d['weight'] for _, _, d in G.edges(r, data=True)),
    'deg': G.degree(r)} for r in G.nodes],
    'edges': [{'s': u, 't': v, 'w': d['weight']} for u, v, d in G.edges(data=True)]},
    open(OUT / 'full.json', 'w'), indent=0)
print('\nwrote graph/meta.json, graph/full.json')
