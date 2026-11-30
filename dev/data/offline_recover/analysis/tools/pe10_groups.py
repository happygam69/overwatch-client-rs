import struct, json
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read()
# --- unwind-less hole content accounting
PD=0x450b000;n=0x24d968//12
E=[struct.unpack_from('<III',d,PD+12*i) for i in range(n)]
prev=None; holes=[]
for b,e,u in E:
    if prev is not None and b>prev: holes.append((prev,b-prev))
    prev=e
int3=0; other=0; nz=0
for a,g in holes:
    seg=d[a:a+g]
    int3+=seg.count(0xcc)
    nz+=sum(1 for x in seg if x!=0)
    other+=sum(1 for x in seg if x not in (0xcc,0))
print(f"unwind-less hole bytes: {sum(g for _,g in holes)} total, {int3} == 0xCC, {other} other nonzero, {nz} nonzero total")
# --- ILT groups in the IAT-directory table
tbl=0x2f2d000; cnt=0x1548//8
slots=[struct.unpack_from('<Q',d,tbl+8*i)[0] for i in range(cnt)]
groups=[]; cur=[]
for i,v in enumerate(slots):
    if v==0:
        if cur: groups.append(cur); cur=[]
        continue
    cur.append((i,v))
if cur: groups.append(cur)
named=sum(1 for g in groups for _,v in g if not (v>>63))
ordn=sum(1 for g in groups for _,v in g if v>>63)
print(f"ILT groups: {len(groups)}  slots used: {named+ordn}  named: {named}  by-ordinal: {ordn}")
gl=[]
for k,g in enumerate(groups):
    nm=[hex(v) for _,v in g if not v>>63]
    od=[v&0xffff for _,v in g if v>>63]
    gl.append({'group':k,'first_slot_idx':g[0][0],'first_slot_rva':hex(tbl+8*g[0][0]),'count':len(g),
               'named':len(nm),'ordinals':od,'name_rvas':nm})
    print(f"  g{k:>2} @slot{g[0][0]:>3} rva {hex(tbl+8*g[0][0]):<10} n={len(g):>3} named={len(nm):>3} ordinals={od}")
json.dump({'table_rva':hex(tbl),'table_size':hex(0x1548),'slots':cnt,'named':named,'ordinals':ordn,
           'groups':gl}, open('A-iat-groups.json','w'), indent=1)
