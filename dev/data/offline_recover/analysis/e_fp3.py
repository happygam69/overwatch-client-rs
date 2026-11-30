import re, json, sys
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
TERMS=["PhysX","NvCloth","APEX","APEX_","Bink","BINK","Havok","HavokScript","DirectXTex","D3DCompiler","d3dcompiler","Eigen","eigen","flatbuffers","msgpack","zlib","inflate","deflate","libpng","png_","libjpeg","jpeg","Wren","SpiderMonkey","xxHash","XXH","CityHash","murmur","MurmurHash","CRC32","mbedTLS","WinHTTP","WinHttp","EasyAntiCheat","EasyAnti","BattlEye","Denuvo","VMProtect","Themida","ASProtect","Sentinel","Nuitka","Chromium","Electron","AutoIt","RenderDoc","Warden","BlizzCon","Scaleform","GFx","CriWare","ACB","Granny","Umbra","Simplygon","Recast","Detour","Jolt","libsodium","BoringSSL","VCRUNTIME","MSVCP","Qt5","Qt6","QObject","QtCore","PhysX3","SteamAPI","Crashpad","Breakpad","hz","Oodle","Kraken","Mermaid","Selkie","Leviathan","BitKnit","LZ4","LZMA","Zstd","Snappy","TACT","CASC","BLTE","blte","Kraken","HarfBuzz","harfbuzz","FreeType","freetype","ICU","icu_","DWrite","dwrite","mfplat","mfreadwrite","MFStartup","MFCreate","MediaFoundation","H264","H.264","h264","hevc","HEVC","av1","AV1","nvEncode","amf","AMF","XeSS","xess","DLSS","dlss","FSR","ffx","reflex","Reflex","LatencyMark","Streamline","Aftermath","NvAftermath","Nsight","NsightAftermath","VulkanSDK","vulkan-1","CrashReporting","Telemetry","BattleTag","Bluetooth","XInput","RawInput","hidapi","SDL","SDL2","glfw","GLFW","glew","GLEW","bgfx","OpenGL","opengl","glsl","hlsl","HLSL","spirv","SPIRV","Slang","DXC","dxcapi","fxc","AMD","Intel","IntelGPU","RAD","BinkVideo","Smacker","vpx","VP9","dav1d","libvpx","fdk","aac","AAC","mp3","MP3","flac","FLAC","Dolby","Atmos","Wwise","AKSOUNDENGINE","AkSoundEngine","AkBank","AkMem","GUID","CoCreate","Wbem","ShellExecute","CreateProcess","WinInet","winsock","WS2_32","ws2_32","Pdh","PerfCounter","DirectInput","dinput","XAudio","xaudio","winmm","dsound","DSOUND","WASAPI","MMDevice","IMMDevice"]
res={}
for t in TERMS:
    pat=re.compile(re.escape(t), re.I if len(t)>4 else 0)
    ha=[r for r in A if pat.search(r.text)]
    hu=[r for r in U if pat.search(r.text)]
    res[t]={"na":len(ha),"nu":len(hu),"a":[[hex(r.rva),r.text[:220]] for r in ha[:5]],"u":[[hex(r.rva),r.text[:120]] for r in hu[:3]]}
json.dump(res,open('e_fp_strings2.json','w'),indent=1)
print("### HITS")
for t,v in res.items():
    if v["na"] or v["nu"]:
        print("== %s A=%d U=%d"%(t,v["na"],v["nu"]))
        for rva,x in v["a"][:3]: print("   A %s %r"%(rva,x[:150]))
        for rva,x in v["u"][:2]: print("   U %s %r"%(rva,x[:100]))
print("### MISSES:", ", ".join(t for t,v in res.items() if not v["na"] and not v["nu"]))
