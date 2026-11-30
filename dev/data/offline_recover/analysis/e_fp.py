import re, json, sys
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
d=e_lib.data()
TERMS = ["PhysX","NvCloth","APEX","Wwise","FMOD","Bink","Havok","DirectXTex","D3DCompiler","DXBC",
"Eigen","protobuf","flatbuffers","msgpack","zlib","libpng","libjpeg","ogg","opus","vorbis","Lua",
"Mono","Wren","SpiderMonkey","V8","xxHash","CityHash","murmur","CRC32","OpenSSL","mbedTLS","libcurl",
"WinHTTP","Steam","Battle.net","bnet","Blizzard","BattleTag","EasyAntiCheat","BattlEye","Denuvo",
"VMProtect","Themida","ASProtect","Sentinel","Nuitka","Chromium","Electron","AutoIt","Qt","MFC","ATL",
"IMGUI","Dear ImGui","RenderDoc","PIX","ETW","TraceLogging","Warden","warden","BattlEye","EAC",
"sqlite","SQLite","Enlighten","Geomerics","scaleform","Scaleform","CriWare","Cri","Granny","Umbra",
"Simplygon","Oodle","oodle","Recast","Detour","Bullet","Box2D","Jolt","DirectX","D3D11","D3D12","DXGI",
"Vulkan","nvapi","NVAPI","shader model","SM5.0","SM6","libsodium","BoringSSL","curl","asio","websocket",
"WebSocket","fmod","AK::","AkSoundEngine","wem","bnk","bik"]
res={}
for t in TERMS:
    a=t.encode('ascii')
    u=t.encode('utf-16-le')
    hitsA=[]; hitsU=[]
    start=0
    for m in re.finditer(re.escape(a), d, re.I):
        hitsA.append(m.start())
        if len(hitsA)>=5000: break
    for m in re.finditer(re.escape(u), d, re.I):
        hitsU.append(m.start())
        if len(hitsU)>=5000: break
    res[t]={"ascii":len(hitsA),"ascii_first":[hex(x) for x in hitsA[:6]],
            "utf16":len(hitsU),"utf16_first":[hex(x) for x in hitsU[:6]]}
json.dump(res, open('e_fp_raw.json','w'), indent=1)
for t,v in res.items():
    if v["ascii"] or v["utf16"]:
        print("%-16s A=%-5d U=%-4d %s %s" % (t, v["ascii"], v["utf16"], v["ascii_first"][:4], v["utf16_first"][:2]))
