import struct, sys, glob, os

files = sys.argv[1:]
if not files:
    files = sorted(glob.glob("dev/data/asset_0a00000000000050.bin") +
                   glob.glob("dev/data/asset_0a0000000000005e.bin") +
                   glob.glob("dev/data/asset_0a0000000000c15a.bin") +
                   glob.glob("dev/data/asset_0a0000000000c15b.bin") +
                   glob.glob("dev/data/asset_0a0000000000c15c.bin"))

for f in files:
    if not os.path.exists(f):
        continue
    d = open(f, "rb").read()
    if len(d) < 0x30:
        continue
    def u16(o): return struct.unpack_from("<H", d, o)[0]
    def u32(o): return struct.unpack_from("<I", d, o)[0]
    def f32(o): return struct.unpack_from("<f", d, o)[0]
    print(f"== {f} len={len(d)}")
    print(f"  family=0x{u32(0):08x} u32@4=0x{u32(4):08x} u32@8=0x{u32(8):08x}")
    print(f"  frames={u16(0x0c)} fps={u16(0x0e)} u32@10=0x{u32(0x10):08x}")
    print(f"  dur={f32(0x14):.6f} rate={f32(0x18):.6f} fps_f={f32(0x1c):.6f} period={f32(0x20):.6f}")
    print(f"  id=0x{u32(0x24):08x} slot=0x{u32(0x28):08x}")
    print(f"  sections: {[hex(u32(0x30+8*i)) for i in range(10)]}")
