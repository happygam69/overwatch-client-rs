"""Classify the string->code references into subsystem families, and census the
build paths (Blizzard TU names that survived into asserts)."""
import collections
import re

rows = []
for line in open('X-hits.tsv', encoding='utf-8', errors='replace'):
    line = line.rstrip('\n')
    if not line.strip() or line.startswith('insn'):
        continue
    p = line.split(' ', 4)
    if len(p) < 5:
        continue
    fn = None if p[3] == 'none' else int(p[3], 16)
    rows.append((int(p[0], 16), int(p[1], 16), fn, p[4]))

FAM = [
    ('d3d11/d3d12/dxgi/pm_dx', r'(?i)(d3d1[12]|dxgi|pm_dx|SwapChain|FeatureLevel|CreatePipelineState)'),
    ('nvapi/ngx/dlss', r'(?i)(nvapi|nvngx|NVSDK_NGX|DLSS|NGX_)'),
    ('amd (ags/adl/ffx)', r'(?i)(\bags[A-Z]|AmdPowerXpress|ADLX?_|FidelityFX|fsr)'),
    ('intel xess', r'(?i)(xess|XeSS)'),
    ('vulkan', r'(?i)(vk[A-Z][A-Za-z]+|vulkan)'),
    ('wwise', r'(?i)(AK::|Wwise|Ak[A-Z][a-z]|CAk[A-Z]|DolbyWwise)'),
    ('domino physics', r'(?i)(dmBody|dmWorld|Domino|characterMover|dm[A-Z][a-z]+)'),
    ('enlighten', r'(?i)Enlighten|teEnlighten'),
    ('oodle', r'(?i)(oodle|Kraken|leviathan|newlz)'),
    ('protobuf', r'(?i)(protobuf|\.proto|Field does not match|JamMessage|bgs/low)'),
    ('sqlite', r'(?i)(sqlite|%Q\b|SQLITE_)'),
    ('libcurl/openssl', r'(?i)(curl_|SSL_|X509|CRYPT_E_|BIO_)'),
    ('steam', r'(?i)Steam'),
    ('battlenet', r'(?i)(bnet|BNL_|BattleNet|battle\.net)'),
    ('vivox', r'(?i)vivox'),
    ('imgui', r'(?i)imgui'),
    ('telemetry/crash', r'(?i)(Telemetry|PCLStats|MiniDump|WER_)'),
    ('shader/hlsl', r'(?i)(SV_Position|SV_Target|HLSL|Shader Model|ps_5_0|vs_5_0)'),
    ('casc/vfs', r'(?i)(\.blte|\.idx\b|CASC|\.casc)'),
    ('lua/script', r'(?i)(lua_|Lua 5|StateScript)'),
    ('replay', r'(?i)replay'),
]

print('%-24s %6s %6s  %s' % ('family', 'refs', 'funcs', 'example functions'))
for name, rx in FAM:
    r = re.compile(rx)
    sel = [x for x in rows if r.search(x[3])]
    fns = {x[2] for x in sel if x[2]}
    top = sorted(fns)[:3]
    print('%-24s %6d %6d  %s' % (name, len(sel), len(fns), ' '.join('0x%08x' % f for f in top)))

print()
print('=== build paths referenced by code ===')
paths = collections.Counter()
BS = chr(92)
for p, t, fn, s in rows:
    if re.search(r'(?i)\.(cpp|inl|cxx|hpp|h)$', s) and (BS in s or '/' in s):
        paths[s] += 1
print('distinct build paths referenced by code:', len(paths))
pref = collections.Counter()
for s in paths:
    m = re.match(r'(?i)^(.*[\\/])', s)
    pref[m.group(1) if m else s] += 1
print('--- distinct build directories:')
for k, v in pref.most_common(45):
    print('  %4d  %s' % (v, k[:115]))
print()
print('--- 45 sample paths (reference count first):')
for s, n in paths.most_common(45):
    print('  %3d  %s' % (n, s[:135]))
