"""Middleware / library evidence: keyword census over printable strings."""
import sys, os, re, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image()
pat = re.compile(rb"[\x20-\x7e]{6,200}")
strs = []
for name in (".rdata", "_RDATA", ".rodata", ".text"):
    lo, hi = img.SEC[name]
    for m in pat.finditer(d, lo, min(hi, len(d))):
        strs.append((m.start(), m.group().decode("ascii", "replace")))
print("printable strings >=6:", len(strs))
KW = ["Enlighten", "Geomerics", "Wwise", "Audiokinetic", "Ak::", "Scaleform", "GFx",
      "PhysX", "NvCloth", "Blast", "Havok", "FMOD", "OpenSSL", "zlib", "LZ4", "lz4",
      "zstd", "ZSTD", "snappy", "libcurl", "LuaJIT", "Lua ", "lua_", "Unreal",
      "CryEngine", "Dolby", "DTS", "NGX", "DLSS", "FSR", "XeSS", "ags", "D3D12",
      "Vulkan", "vulkan", "DXR", "Recast", "Detour", "Bullet", "Eigen", "protobuf",
      "flatbuffers", "rapidjson", "boost", "tbb", "Intel", "AVX2", "SSE4",
      "Overwatch", "Blizzard", "Bnet", "bnet", "Battle.net", "Sentry", "Crashpad",
      "breakpad", "jemalloc", "mimalloc", "tcmalloc", "SPIRV", "spirv", "shaderc",
      "glslang", "dxc", "meshopt", "convex", "PhysX3", "apex", "Apex",
      "Steam", "steam", "Epic", "EOS", "Vivox", "Discord", "curl", "mbedtls",
      "libsodium", "openssl", "Bink", "CriWare", "Cri ", "speex", "opus", "Ogg"]
res = collections.Counter(); samples = collections.defaultdict(list)
for off, s in strs:
    for k in KW:
        if k in s:
            res[k] += 1
            if len(samples[k]) < 3: samples[k].append((hex(off), s[:110]))
print("\nkeyword census:")
for k, c in res.most_common():
    print(f"  {k:12s} {c:5d}  e.g. {samples[k][0][0]} {samples[k][0][1]!r}")
json.dump({k: [c, samples[k]] for k, c in res.items()}, open("out_strings.json", "w"), indent=1)
