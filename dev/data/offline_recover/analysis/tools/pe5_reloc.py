import struct, json, collections
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read()
REL=0x478a000; SIZE=0xad18c
secs=[('.text',0x1000,0x02f2b3d3),('.rdata',0x2f2d000,0x918f58),('.data',0x3846000,0xcc43bc),
      ('.pdata',0x450b000,0x24d968),('_RDATA',0x4759000,0x202e0),('.rodata',0x477a000,0x1260),
      ('.rsrc',0x477c000,0xd0b0),('.reloc',0x478a000,0xad18c)]
def sec_of(rva):
    if rva<0x1000: return 'Headers'
    for n,va,vs in secs:
        if va<=rva<va+vs: return n
    return 'outside'
BSS=(0x3b79600,0x450a3bc)
blocks=[]; types=collections.Counter(); persec=collections.Counter(); pagecnt=collections.Counter()
bss=0; entries_total=0; pages=set(); off=0; truncated=0
while off+8<=SIZE:
    pageRVA,blockSize=struct.unpack_from('<II',d,REL+off)
    if blockSize<8: break
    if off+blockSize>SIZE: truncated+=1
    n=(blockSize-8)//2
    blocks.append((REL+off,pageRVA,blockSize,n))
    for i in range(n):
        e=struct.unpack_from('<H',d,REL+off+8+2*i)[0]
        t=e>>12; o=e&0xfff
        types[t]+=1
        entries_total+=1
        if t!=0:
            rva=pageRVA+o; pages.add(pageRVA)
            persec[sec_of(rva)]+=1
            pagecnt[pageRVA]+=1
            if BSS[0]<=rva<BSS[1]: bss+=1
    off+=blockSize
print("blocks:",len(blocks),"entries total:",entries_total)
print("types:",dict(types))
print("sections:",dict(persec))
print("pages touched:",len(pages),"bss-tail targets:",bss)
print("bytes covered by fixups:",entries_total*8)
print("top 8 pages by density:",[(hex(p),c) for p,c in pagecnt.most_common(8)])
print("first blocks:",[(hex(a),hex(p),hex(s),n) for a,p,s,n in blocks[:5]])
print("last block:",[(hex(a),hex(p),hex(s),n) for a,p,s,n in blocks[-3:]])
print("unused space after blocks:",hex(SIZE-off))
json.dump({'dir_rva':hex(REL),'dir_size':hex(SIZE),'block_count':len(blocks),'entry_count':entries_total,
 'types':{str(k):v for k,v in types.items()},'by_section':dict(persec),'bss_tail_targets':bss,
 'pages_touched':len(pages),'blocks':[[hex(a),hex(p),hex(s),n] for a,p,s,n in blocks],
 'top_pages':[[hex(p),c] for p,c in pagecnt.most_common(40)]}, open('A-reloc.json','w'), indent=1)
