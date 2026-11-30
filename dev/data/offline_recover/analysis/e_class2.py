import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
def show(name, rs, n=15):
    print("\n#### %s  count=%d"%(name,len(rs)))
    for r in rs[:n]: print("   0x%-8x [%s] %r"%(r.rva,r.sect,r.text[:120]))
# (d) error/assert
errp=re.compile(r'(?i)(assert|failed|failure|invalid|cannot|can\'t|unknown|fatal|error:|\berror\b|unable to|not supported|out of range|mismatch|overflow|corrupt)')
err=[r for r in ALL if errp.search(r.text)]
show("(d) error/assert/exception text", err, 20)
# (e) locale codes
loc=re.compile(r'(?i)\b(enUS|enGB|koKR|zhCN|zhTW|jaJP|ruRU|deDE|frFR|esES|esMX|ptBR|itIT|plPL|trTR|thTH|viVN|idID|zhSG|enSG|enPH|enAU|frCA|nlNL|svSE|daDK|fiFI|noNO|csCZ|huHU|roRO|elGR|arAE|heIL|ukUA)\b')
locs=[r for r in ALL if loc.search(r.text)]
show("(e) locale codes", locs, 20)
cur=re.compile(r'\b(USD|EUR|KRW|CNY|JPY|BRL|MXN|RUB|GBP|TWD|AUD|CAD|TRY|PLN|SGD|HKD|INR|THB|VND|IDR|PHP|MYR|ARS|CLP|COP|PEN)\b')
curs=[r for r in ALL if cur.search(r.text)]
show("(e) currency codes", curs, 20)
# (f) GPU
gpu=re.compile(r'(?i)(directx|d3d1[12]|d3d9|dxgi|vulkan|nvapi|amd|intel|nvidia|radeon|geforce|shader model|sm[456]|ati|adrenalin|gpu|adapter)')
gp=[r for r in ALL if gpu.search(r.text)]
print("\n#### (f) GPU/driver strings count=%d"%len(gp))
for r in gp[:25]: print("   0x%-8x %r"%(r.rva,r.text[:110]))
# (g) network
net=re.compile(r'(?i)(https?://|wss?://|ftp://|\b\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}\b|socket|tcp|udp|ipv[46]|dns|http/1|content-length|user-agent)')
nt=[r for r in ALL if net.search(r.text)]
print("\n#### (g) network/url strings count=%d"%len(nt))
for r in nt[:20]: print("   0x%-8x %r"%(r.rva,r.text[:110]))
# (h) Title Case UI text
tt=[r for r in A if re.match(r'^[A-Z][a-z]+(?: [A-Za-z0-9\'\-\.%]+){1,12}$', r.text) and len(r.text)>=10 and '%' not in r.text]
print("\n#### (h) Title Case UI text count=%d"%len(tt))
for r in tt[:30]: print("   0x%-8x %r"%(r.rva,r.text[:100]))
# (b) engine/console identifiers
ident=re.compile(r'^[A-Za-z_][A-Za-z0-9_]*(?:::[A-Za-z_][A-Za-z0-9_]*)*$')
def words(t):
    w=re.sub(r'([a-z0-9])([A-Z])',r'\1 \2',t).replace('_',' ').split()
    return [x for x in w if x]
ids=[r for r in A if ident.match(r.text) and len(words(r.text))>=2 and len(r.text)>=8]
print("\n#### (b) multi-word identifiers count=%d"%len(ids))
for r in ids[:15]: print("   0x%-8x %r"%(r.rva,r.text[:90]))
json.dump({"err":len(err),"loc":len(locs),"cur":len(curs),"gpu":len(gp),"net":len(nt),"title":len(tt),"ident2":len(ids),
           "ids":[[hex(r.rva),r.text] for r in ids]}, open('e_class2.json','w'), indent=0)
