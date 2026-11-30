import sys,re,collections
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
d=e_lib.data()
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
print("== raw byte scan for locale tokens (ASCII + UTF-16LE)")
for t in ["enUS","enGB","koKR","zhCN","zhTW","jaJP","ruRU","deDE","frFR","esES","esMX","ptBR","itIT","plPL","trTR","thTH","viVN","idID","enSG","zhSG","Locale","locale","language","Language"]:
    na=len(re.findall(re.escape(t.encode()),d)); nu=len(re.findall(re.escape(t.encode('utf-16-le')),d))
    hs=[hex(m.start()) for m in list(re.finditer(re.escape(t.encode()),d))[:3]]
    print("  %-10s ascii=%-5d utf16=%-4d %s"%(t,na,nu,hs))
print()
gpu=re.compile(r'(?i)(?<![A-Za-z0-9])(DirectX|D3D11|D3D12|D3D9|DXGI|Vulkan|OpenGL|NvAPI|nvidia|NVIDIA|Geforce|GeForce|Radeon|AMD|Intel|shader model|SM5|SM6|D3DCompiler|d3dcompiler_47|DXIL|dxil|glslang|SPIR-V|Spirv|DXC|Agility|ags|nvngx|dlss|xess|FidelityFX)(?![A-Za-z0-9])')
gp=[r for r in ALL if gpu.search(r.text)]
print("== (f) GPU/driver strings count=%d"%len(gp))
for r in gp[:45]: print("   0x%-8x %r"%(r.rva,r.text[:110]))
