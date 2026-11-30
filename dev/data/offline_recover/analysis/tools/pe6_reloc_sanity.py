import struct, json, collections
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read(); base=0x140000000
REL=0x478a000; SIZE=0xad18c
targets=[]
off=0
while off+8<=SIZE:
    pageRVA,blockSize=struct.unpack_from('<II',d,REL+off)
    if blockSize<8: break
    for i in range((blockSize-8)//2):
        e=struct.unpack_from('<H',d,REL+off+8+2*i)[0]
        t=e>>12; o=e&0xfff
        if t==10: targets.append(pageRVA+o)
        elif t!=0: print("unexpected type",t,"at",hex(REL+off+8+2*i))
    off+=blockSize
print("DIR64 targets:",len(targets))
bad=0; zero=0; inimg=0; low32=0; samples=[]
for r in targets:
    v=struct.unpack_from('<Q',d,r)[0]
    if v==0: zero+=1; continue
    if 0x140000000<=v<0x144838000: inimg+=1
    else:
        bad+=1
        if len(samples)<12: samples.append((hex(r),hex(v)))
print(f"  current value in image VA range: {inimg}  zero: {zero}  out-of-range: {bad}")
print("  samples out of range:",samples)
# per-page histogram
pc=collections.Counter(r&~0xfff for r in targets)
print("pages:",len(pc),"pages with 512:",sum(1 for c in pc.values() if c==512),
      "min",min(pc.values()),"max",max(pc.values()))
print("pages sorted by count desc (first 12):",[(hex(p),c) for p,c in pc.most_common(12)])
# does any fixup land inside the IAT table region 0x2f2d000..0x2f2e548?
hit=[r for r in targets if 0x2f2d000<=r<0x2f2e548]
print("fixups inside IAT dir region:",len(hit))
# does any fixup land on the TLS callback array or the load-config pointers?
for a,b,name in [(0x2f7a948,0x2f7a968,'TLS cb array'),(0x2f2e548,0x2f2e580,'guard ptr slots'),(0x3ac5f40,0x3ac5f48,'security cookie'),(0x3b79480,0x3b79490,'delay IAT')]:
    hs=[r for r in targets if a<=r<b]
    print(f"  {name}: {len(hs)} fixups {[hex(x) for x in hs[:8]]}")
json.dump({'dir64_targets':len(targets),'pages':len(pc),'pages_full_512':sum(1 for c in pc.values() if c==512),
  'value_in_image':inimg,'value_zero':zero,'value_out_of_range':bad,'fixups_in_iat_region':len(hit)},
  open('A-reloc-sanity.json','w'),indent=1)
