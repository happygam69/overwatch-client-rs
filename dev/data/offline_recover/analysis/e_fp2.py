import re, json, sys, collections
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A = [r for r in e_lib.runs('ascii') if r.nul]
U = [r for r in e_lib.runs('utf16') if r.nul]
A.sort(key=lambda r:r.rva); U.sort(key=lambda r:r.rva)

TERMS = ["PhysX","NvCloth","APEX","Wwise","FMOD","FMOD_","Bink","Bink2","Havok","DirectXTex","D3DCompiler",
"DXBC","Eigen","protobuf","flatbuffers","msgpack","zlib","libpng","libjpeg","ogg","opus","vorbis","Lua","lua_",
"Mono","Wren","SpiderMonkey","xxHash","CityHash","murmur","CRC32","crc32","OpenSSL","mbedTLS","libcurl","WinHTTP",
"Steam","Battle.net","bnet","Blizzard","BattleTag","EasyAntiCheat","BattlEye","Denuvo","VMProtect","Themida",
"ASProtect","Sentinel","Nuitka","Chromium","Electron","AutoIt","MFC","ATL","IMGUI","ImGui","RenderDoc","PIX","ETW",
"TraceLogging","Warden","warden","BlizzCon","EAC","sqlite","SQLite","Enlighten","Geomerics","Scaleform","CriWare",
"ACB","Granny","Umbra","Simplygon","Oodle","Recast","Detour","Bullet","Jolt","D3D11","D3D12","DXGI","Vulkan","nvapi",
"NVAPI","shader model","libsodium","BoringSSL","Symbol","dbghelp","VCRUNTIME","MSVCP","Qt5","Qt6","QObject",
"PhysX3","Nv", "ACE", "SteamAPI", "galaxy", "Galaxy", "sentry", "Sentry", "Crashpad", "Breakpad", "minidump", "MiniDump",
"MiniDumpWriteDump", "DbgHelp", "DbgCore", "WwiseUnity", "AkAudio", "SoundBank", "SoundEngine"]
res={}
for t in TERMS:
    pat = re.compile(re.escape(t), re.I)
    ha=[r for r in A if pat.search(r.text)]
    hu=[r for r in U if pat.search(r.text)]
    res[t]={"n_ascii":len(ha),"n_utf16":len(hu),
            "ascii":[[hex(r.rva), r.text[:200]] for r in ha[:6]],
            "utf16":[[hex(r.rva), r.text[:200]] for r in hu[:4]]}
json.dump(res, open('e_fp_strings.json','w'), indent=1)
for t,v in res.items():
    if v["n_ascii"] or v["n_utf16"]:
        print("== %s  A=%d U=%d" % (t, v["n_ascii"], v["n_utf16"]))
        for rva,txt in v["ascii"][:3]: print("   A %s %r" % (rva, txt[:130]))
        for rva,txt in v["utf16"][:2]: print("   U %s %r" % (rva, txt[:100]))
