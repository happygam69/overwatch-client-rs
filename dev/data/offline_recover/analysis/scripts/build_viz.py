"""Two relationship maps for visualisation, both from direct-call evidence.

view "families": node = a subsystem family identified by its own literals
                 (anchor regions = regions whose functions reference them);
                 edge = direct call sites from one family's anchors into another's.
view "bins"    : node = a 768 KiB slice of .text (64 bins); edge = calls between
                 slices; colour = the dominant family inside the slice.

Writes graph/families.json and graph/bins.json.
"""
import collections
import csv
import json
import pathlib
import re

OUT = pathlib.Path('analysis/graph')
OUT.mkdir(exist_ok=True)
TEXT_HI = 0x2F2B3D3
BIN = 0x10000 * 12  # 768 KiB

FAM = [
    ('D3D/DXGI', r'(?i)(d3d1[12]|dxgi|pm_dx|SwapChain|FeatureLevel|CreatePipelineState)'),
    ('NGX/DLSS', r'(?i)(nvapi|nvngx|NVSDK_NGX|DLSS|NGX_)'),
    ('AMD AGS', r'(?i)(\bags[A-Z]|AmdPowerXpress|ADLX?_|FidelityFX)'),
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

# ---- function -> family ----------------------------------------------------
fn_fam = collections.defaultdict(collections.Counter)
with open('analysis/X-hits.tsv', encoding='utf-8', errors='replace') as fh:
    next(fh)
    for line in fh:
        p = line.rstrip('\n').split(' ', 4)
        if len(p) < 5 or p[3] == 'none':
            continue
        fn = int(p[3], 16)
        for name, rx in FAM_RX:
            if rx.search(p[4]):
                fn_fam[fn][name] += 1

# ---- nodes: functions, sizes, regions -------------------------------------
fn_size = {}
region_funcs = collections.Counter()
with open('analysis/graph_nodes.csv') as fh:
    for row in csv.DictReader(fh):
        rva = int(row['root'], 16)
        fn_size[rva] = int(row['size'])
        region_funcs[rva >> 16] += 1

# ---- call edges ------------------------------------------------------------
fam_edges = collections.Counter()
bin_edges = collections.Counter()
bin_family = collections.defaultdict(collections.Counter)
fam_calls = collections.Counter()
nbins = (TEXT_HI + BIN - 1) // BIN

def fam_of(rva):
    c = fn_fam.get(rva)
    if not c:
        return None
    return c.most_common(1)[0][0]

with open('analysis/graph_call_edges.csv') as fh:
    for row in csv.DictReader(fh):
        n = int(row['count'])
        a, b = row['caller'], row['callee']
        if a.startswith('gap:') or b.startswith('gap:'):
            continue
        arva, brva = int(a, 16), int(b, 16)
        fa, fb = fam_of(arva), fam_of(brva)
        if fa and fb:
            fam_calls[fa] += n
            fam_calls[fb] += n
            if fa != fb:
                fam_edges[(fa, fb)] += n
        ba, bb = arva // BIN, brva // BIN
        if ba != bb:
            bin_edges[(ba, bb)] += n

bin_fam_funcs = collections.defaultdict(collections.Counter)   # functions per family per slice
for rva, c in fn_fam.items():
    bin_family[rva // BIN].update(c)
    for name in c:
        bin_fam_funcs[rva // BIN][name] += 1

# ---- families view --------------------------------------------------------
fa_nodes = []
anchor = collections.Counter()
for rva in fn_fam:
    for name in fn_fam[rva]:
        anchor[name] += 1
for name, _ in FAM:
    if anchor[name] == 0:
        continue
    fa_nodes.append({'id': name, 'functions': anchor[name], 'calls': fam_calls[name],
                     'x': 0, 'y': 0})
name_set = {n['id'] for n in fa_nodes}
fa_edges = [{'s': a, 't': b, 'w': w} for (a, b), w in fam_edges.items() if a in name_set and b in name_set]
json.dump({'nodes': fa_nodes, 'edges': fa_edges}, open(OUT / 'families.json', 'w'), indent=0)
print('family graph: %d nodes, %d edges' % (len(fa_nodes), len(fa_edges)))
print('\n%-17s %6s %9s   strongest partners' % ('family', 'funcs', 'calls'))
for n in sorted(fa_nodes, key=lambda n: -n['calls']):
    part = sorted([(w, b if a == n['id'] else a) for (a, b), w in fam_edges.items() if n['id'] in (a, b)], reverse=True)[:3]
    print('%-17s %6d %9d   %s' % (n['id'], n['functions'], n['calls'],
                                  ', '.join('%s(%d)' % (p, w) for w, p in part)))

# ---- bins view ------------------------------------------------------------
bin_top_in = collections.defaultdict(collections.Counter)
bin_top_out = collections.defaultdict(collections.Counter)
with open('analysis/graph_call_edges.csv') as fh:
    for row in csv.DictReader(fh):
        n = int(row['count'])
        if not row['callee'].startswith('gap:'):
            bin_top_in[int(row['callee'], 16) // BIN][row['callee']] += n
        if not row['caller'].startswith('gap:'):
            bin_top_out[int(row['caller'], 16) // BIN][row['caller']] += n

bn_nodes = []
for i in range(nbins):
    f = bin_family.get(i, collections.Counter())
    tot = sum(f.values())
    if not f:
        top = 'engine/CRT (no literals)'
    else:
        fns = bin_fam_funcs.get(i, collections.Counter())
        # name a slice after a subsystem only when that subsystem dominates the
        # slice's literals AND at least 3 of its functions reference it: one
        # stray string table must not rename a CRT slice.
        cand = [(name, c) for name, c in f.most_common() if fns.get(name, 0) >= 3]
        if cand and cand[0][1] / tot >= 0.40 and tot >= 3:
            top = cand[0][0]
        else:
            top = 'engine (mixed literals)'
    deg = sum(w for (a, b), w in bin_edges.items() if a == i or b == i)
    bn_nodes.append({'id': i, 'lo': '%08x' % (i * BIN), 'hi': '%08x' % min(TEXT_HI, (i + 1) * BIN),
                     'family': top, 'families': f.most_common(4),
                     'functions': region_funcs.get((i * BIN) >> 16, 0),
                     'degree': deg,
                     'top_called': [{'fn': '0x' + f, 'n': c} for f, c in bin_top_in.get(i, collections.Counter()).most_common(3)],
                     'top_calling': [{'fn': '0x' + f, 'n': c} for f, c in bin_top_out.get(i, collections.Counter()).most_common(3)]})
bn_edges = [{'s': a, 't': b, 'w': w} for (a, b), w in bin_edges.items() if w >= 20]
json.dump({'nodes': bn_nodes, 'edges': bn_edges}, open(OUT / 'bins.json', 'w'), indent=0)
print('\nbin graph: %d nodes, %d edges (weight >= 20)' % (len(bn_nodes), len(bn_edges)))
for n in bn_nodes:
    print('  bin %2d  %s-%s  %-22s funcs=%-6d calls_out=%d' % (
        n['id'], n['lo'], n['hi'], n['family'][:22], n['functions'], n['degree']))
