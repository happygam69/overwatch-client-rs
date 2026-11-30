import sys,re
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
def q(label, pat, n=6, flags=re.I):
    p=re.compile(pat, flags)
    h=[r for r in ALL if p.search(r.text)]
    print("%-28s n=%-4d %s"%(label,len(h), "; ".join("0x%x:%s"%(r.rva,r.text[:70]) for r in h[:n])))
for lbl,pat in [
 ("Warden",r'warden'),("EasyAntiCheat",r'easyanti|easy anti'),("BattlEye",r'battleye'),
 ("CEF/Chromium browser",r'\bcef\b|libcef|CefBrowser|chromium|CefString'),
 ("EventRegister/ETW",r'EventRegister|EtwEvent|EventWrite|TraceLoggingWrite'),
 ("PIX/RenderDoc",r'\bpix\b|renderdoc'),
 ("d3dcompiler",r'd3dcompiler|D3DCompile\b'),
 ("DXBC",r'\bDXBC\b'),
 ("Eigen",r'eigen'),
 ("V8",r'\bV8\b'),
 ("Lua",r'\bLua[A-Z_]|luaL_|lua_State|LUA_'),
 ("Mono/.NET",r'mscoree|mono_runtime|\bMono\b'),
 ("FNV",r'0x811C9DC5|fnv'),
 ("PCRE",r'pcre'),
 ("AWS",r'AWS4|amazonaws|aws-sdk'),
 ("Vivox",r'vivox'),
 ("Statescript",r'statescript'),
 ("Domino",r'domino|dmWorld|dmBody'),
 ("CRT/memcpy",r'\bcrc\b|crc32|murmur|xxhash|cityhash'),
 ("BattleTag",r'battletag'),
 ("BlizzCon",r'blizzcon'),
 ("Denuvo/VMProtect/etc",r'denuvo|vmprotect|themida|asprotect|sentinel|obsidium|enigma'),
 ("SpiderMonkey/Wren",r'spider_monkey|SpiderMonkey|\bwren'),
 ("msgpack/flatbuffers",r'msgpack|flatbuffer'),
 ("Steam",r'\bSteam[A-Z]'),
 ("Bink/Havok/PhysX",r'bink|havok|physx|apex|nvcloth'),
 ("SDL/glfw",r'\bSDL|glfw'),
 ("Telemetry PCL",r'PCLStats|ProTelemetry|telemetry'),
 ("Deadlock/anti-debug",r'IsDebuggerPresent|NtQuery|ThreadHideFromDebugger|PEB'),
 ("lua/js script",r'javascript|Javascript|JavaScript|ECMAScript|scripting'),
]:
    q(lbl,pat)
