exec(open('dev/data/tmp/parse_table.py').read().split('b=bytes.fromhex')[0])
b=bytes.fromhex(h)
import struct
for i in range(36):
    o=i*32
    p,kind,x,y,z,w,v=struct.unpack_from('<QIIIIII',b,o)
    print(f"{i:2} ptr {p:x} kind {kind:2} {x} {y} {z} {w} {v}")
