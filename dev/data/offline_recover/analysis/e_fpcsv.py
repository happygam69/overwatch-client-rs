import sys,re,csv
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A={r.rva:r.text for r in e_lib.runs('ascii') if r.nul}
U={r.rva:r.text for r in e_lib.runs('utf16') if r.nul}
ALL={**A}
# (library, verdict, [ (rva, expect_substring) ... ])
T=[
("Wwise (Audiokinetic)", "HIT", [(0x3510a40,"Wwise2022"),(0x3510bd0,"AkCompressorFX.cpp"),(0x3526ed0,"CAkAudioMgr"),(0x3525de8,"AkAcousticRoom"),(0x3549290,"DolbyAtmosPlugin_v114")]),
("Domino physics (dm* / bc*)", "HIT", [(0x35ec580,"dmBody"),(0x35eca58,"dmWorld"),(0x35ed510,"Domino Warning"),(0x35ec570,"characterMover"),(0x35ec530,"isBullet")]),
("Oodle 2 (Kraken/Mermaid/Selkie/Leviathan)", "HIT", [(0x34b502c,"Kraken"),(0x34b5120,"oodlelzcompressors.cpp"),(0x34b74c8,"leviathan_chunk_optimal"),(0x34b50f0,"OODLE ERROR")]),
("Enlighten / Geomerics", "HIT", [(0x35bc008,"Geomerics.Enlighten"),(0x331d020,"teEnlightenUpdateManager.cpp"),(0x35c1a20,"enlightensdk-3.10.r.0_blizzard"),(0x35bc020,"SolveIrradiance")]),
("zlib (inflate/deflate)", "HIT", [(0x3477750,"inflate 1.3 Copyright"),(0x3476110,"deflate 1.3 Copyright")]),
("protobuf (google)", "HIT", [(0x3142a20,"google::protobuf"),(0x3464010,"CodedInputStream::SetTotalBytesLimit")]),
("SQLite", "HIT", [(0x3478cb0,"sqlite_master"),(0x3480008,"INSERT OR REPLACE INTO")]),
("PCRE", "HIT", [(0x344c7cb,"this version of PCRE is compiled without UTF support")]),
("libcurl", "HIT", [(0x35e5018,"libcurl/7.52.1"),(0x35e44a0,"libcurl")]),
("OpenSSL", "HIT", [(0x343ab88,"ERROR_NETWORK_MODULE_OPENSSL_X509_OK")]),
("Steam (Steamworks)", "HIT", [(0x2f7d168,"STEAMAPPS_INTERFACE_VERSION008"),(0x2f7d188,"SteamClient020"),(0x2f80e08,"SteamUser022"),(0x2f8b0c8,"STEAMINVENTORY_INTERFACE_V003"),(0x2f8c4b8,"STEAMSCREENSHOTS_INTERFACE_VERSION003")]),
("Battle.net client (BGS)", "HIT", [(0x343c360,"Battle.net.client"),(0x3440c38,"bgs/low/pb/client/connection_service.proto"),(0x30a2820,"identity.battle.net"),(0x30a4078,"us.actual.battle.net:1119")]),
("Blizzard telemetry (ProTelemetry/PCL)", "HIT", [(0x3142af0,"Blizzard.Telemetry.Pro.Client.World.HotfixEvent"),(0x364789a,"PCLStatsTraceLoggingProvider"),(0x3460798,"telemetry-in.battle.net")]),
("BattleTag", "HIT", [(0x3054530,"battleTag"),(0x3439f48,"ERROR_NO_BATTLETAG")]),
("Vivox (voice)", "HIT", [(0x2f80ec0,"VivoxSDK")]),
("Dear ImGui", "HIT", [(0x3290500,"imgui.ini"),(0x331d3e0,"ImGui Platform"),(0x32905a8,"##Background")]),
("D3D11", "HIT", [(0x3497b98,"d3d11.dll"),(0x3493288,"pm_dx12::Device::CreateShader")]),
("D3D12", "HIT", [(0x34987e8,"d3d12.dll"),(0x3498860,"D3D12SerializeVersionedRootSignature")]),
("DXGI", "HIT", [(0x348c178,"dxgi.dll"),(0x348c1a0,"pm_dxgi::Instance::Init")]),
("Vulkan", "HIT", [(0x3498f94,"Vulkan"),(0x350fd10,"SOFTWARE\Khronos\Vulkan\Drivers"),(0x348d328,"vkVersion: %u")]),
("NVAPI / nvngx", "HIT", [(0x35e38a8,"nvapi_QueryInterface"),(0x35e38f0,"nvapi64.dll"),(0x35102f0,"nvngx.dll")]),
("NVIDIA DLSS (NGX)", "HIT", [(0x350f608,"NVSDK_NGX_D3D11_GetCapabilityParameters"),(0x3356560,"DLSS.Get.Dynamic.Max.Render.Width")]),
("Intel XeSS", "HIT", [(0x335ebd0,"xessGetVersion"),(0x335ec78,"xessD3D12Init"),(0x335ec10,"xessSetVelocityScale")]),
("AMD FidelityFX / AGS / ADL", "HIT", [(0x335f280,"ffxCreateContext"),(0x3840e1b,"agsDriverExtensionsDX11_BeginUAVOverlap"),(0x35e2458,"atiadlxy.dll"),(0x35e25e8,"amdxc64.dll")]),
("NVIDIA Streamline (sl*)", "HIT", [(0x348c1b8,"Streamline Init failed"),(0x335ea08,"slIsFeatureLoaded")]),
("HLSL compiler (FXC 9.29.952.3111)", "HIT", [(0x3341e08,"Microsoft (R) HLSL Shader Compiler 9.29.952.3111")]),
("Media Foundation", "HIT", [(0x33a74e8,"mfplat.dll"),(0x33a74f8,"mfreadwrite.dll"),(0x33a7508,"MFStartup"),(0x33a7690,"H264 Encoder MFT")]),
("WebM libvpx (VP9)", "HIT", [(0x35c6950,"WebM Project VP9 Decoder v1.6.1"),(0x35c7d20,"WebM Project VP9 Encoder v1.6.1")]),
("HarfBuzz + FreeType", "HIT", [(0x34e5110,"harfbuzz-1.3.1")]),
("XInput", "HIT", [(0x3295db8,"xinput9_1_0.dll"),(0x3295dc8,"XInputGetState")]),
("Razer Chroma SDK", "HIT", [(0x3295f00,"RzChromaSDK64.dll"),(0x32b8d10,"Razer Chroma SDK")]),
("AWS SigV4", "HIT", [(0x32b95a8,"AWS4-HMAC-SHA256"),(0x32b9618,"aws4_request")]),
("FNV-1a 32", "HIT", [(0x2f7d228,"0x811C9DC5")]),
("Microsoft .NET hosting (mscoree)", "HIT", [(0x34a8a98,"mscoree.dll")]),
("Statescript (Tank scripting)", "HIT", [(0x3234a58,"Unknown Statescript Event")]),
("CASC / .build.info (Blizzard storage)", "HIT", [(0x3471600,".build.info"),(0x3474c40,"data.%03d"),(0x3472d00,"CASCRepair.mrk"),(0x3471630,"CDN Key")]),
("PhysX (NVIDIA)", "MISS", []),
("NvCloth", "MISS", []),
("APEX (NVIDIA)", "MISS", []),
("Havok", "MISS", []),
("Bink / Bink2 video", "MISS", []),
("FMOD", "MISS", []),
("CriWare (ADX/ACB)", "MISS", []),
("Scaleform GFx", "MISS", []),
("Umbra / Simplygon / Recast / Detour", "MISS", []),
("DirectXTex / D3DCompiler / DXBC", "MISS", []),
("Eigen / Bullet / Jolt", "MISS", []),
("flatbuffers / msgpack", "MISS", []),
("libpng / libjpeg (codecs)", "MISS", []),
("mbedTLS / BoringSSL / libsodium", "MISS", []),
("WinHTTP", "MISS", []),
("Lua", "MISS", []),
("Mono / .NET runtime (mono)", "MISS", []),
("Wren / SpiderMonkey / V8", "MISS", []),
("xxHash / CityHash / MurmurHash / CRC32", "MISS", []),
("EasyAntiCheat", "MISS", []),
("BattlEye", "MISS", []),
("Warden", "MISS", []),
("BlizzCon", "MISS", []),
("Denuvo / VMProtect / Themida / ASProtect / Sentinel", "MISS", []),
("Nuitka / Electron / Chromium", "MISS", []),
("AutoIt", "MISS", []),
("Qt", "MISS", []),
("MFC / ATL", "MISS", []),
("RenderDoc", "MISS", []),
("PIX (Microsoft)", "MISS", []),
("SDL / GLFW / GLEW / bgfx", "MISS", []),
]
rows=[]; bad=[]
for lib,ver,ev in T:
    if not ev: rows.append([lib,ver,"",""]); continue
    checks=[]
    for rva,sub in ev:
        src = A.get(rva) or U.get(rva)
        if src is None or sub.lower() not in src.lower():
            bad.append((lib,hex(rva),sub,src))
            continue
        checks.append("0x%x: %s"%(rva, src[:150]))
    rows.append([lib,ver,"0x%x"%ev[0][0], " | ".join(checks)])
with open("E-fingerprints.csv","w",newline='',encoding='utf-8') as f:
    w=csv.writer(f); w.writerow(["library","hit","rva","evidence"]); w.writerows(rows)
print("rows:",len(rows))
print("VALIDATION FAILURES:", len(bad))
for b in bad: print("   ",b)
print("HIT:",sum(1 for r in rows if r[1]=="HIT"),"MISS:",sum(1 for r in rows if r[1]=="MISS"))
