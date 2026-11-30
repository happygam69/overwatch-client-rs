import struct, json
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read()
PD=0x450b000;n=0x24d968//12
E=[struct.unpack_from('<III',d,PD+12*i) for i in range(n)]
holes=[]
prev=None
for b,e,u in E:
    if prev is not None:
        g=b-prev
        if g>0: holes.append((prev,g))
    prev=e
big=[(a,g) for a,g in holes if g>=0x40]
print("holes between .pdata entries: total",len(holes),"sum",sum(g for _,g in holes))
print("holes >= 0x40 bytes:",len(big),"sum",sum(g for _,g in big))
big.sort(key=lambda x:-x[1])
print("largest 15:")
for a,g in big[:15]:
    print(f"  rva {hex(a)} len {hex(g)} ({g})  first bytes {d[a:a+12].hex(' ')}")
print("holes containing 0x2c09520:",[ (hex(a),hex(g)) for a,g in big if a<=0x2c09520<a+g])

secs=[('.text',0x1000,0x02f2b3d3),('.rdata',0x2f2d000,0x918f58),('.data',0x3846000,0xcc43bc),
      ('.pdata',0x450b000,0x24d968),('_RDATA',0x4759000,0x202e0),('.rodata',0x477a000,0x1260),
      ('.rsrc',0x477c000,0xd0b0),('.reloc',0x478a000,0xad18c)]
dd_names=['Export','Import','Resource','Exception','Certificate','BaseReloc','Debug','Architecture','GlobalPtr',
 'TLS','LoadConfig','BoundImport','IAT','DelayImport','CLRRuntime','Reserved']
oh=0x1b8+24
rows=[]
for i in range(16):
    rva,size=struct.unpack_from('<II',d,oh+112+8*i)
    if rva==0: continue
    mem='headers' if rva<0x1000 else 'outside'
    for nm,va,vs in secs:
        if va<=rva<va+vs: mem=nm; break
    fits = mem not in ('headers','outside') and rva+size<=dict((s[0],s[1]+s[2]) for s in secs)[mem]
    rows.append((dd_names[i],hex(rva),hex(size),mem,fits))
print("\n%-14s %-10s %-9s %-8s %s"%('dir','rva','size','section','entirely_inside'))
for r in rows: print("%-14s %-10s %-9s %-8s %s"%r)
json.dump({'dirs':[{'name':a,'rva':b,'size':c,'section':e,'inside':f} for a,b,c,e,f in rows]},open('A-dd-sections.json','w'),indent=1)

# SizeOfImage consistency
szimage=struct.unpack_from('<I',d,oh+56)[0]
maxend=max(va+((vs+0xfff)&~0xfff) for _,va,vs in secs)
print("\nSizeOfImage:",hex(szimage),"max section end aligned:",hex(maxend),"equal:",szimage==maxend)
print("file size:",hex(len(d)),"== SizeOfImage:",len(d)==szimage)
print("SizeOfHeaders:",hex(struct.unpack_from('<I',d,oh+60)[0]),"first section RVA:",hex(secs[0][1]))
