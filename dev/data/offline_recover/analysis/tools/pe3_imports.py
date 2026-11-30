import struct, json
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read(); base=0x140000000
def cstr(rva):
    e=d.index(b'\0',rva); return d[rva:e].decode('latin1')
IMPRVA=0x38413b8
out={'import_dir_rva':hex(IMPRVA),'import_dir_size':hex(0x1e0),'dlls':[],'total_functions':0,'by_ordinal':0}
i=0
desc_count=0
while True:
    oft,ts,fc,nameRVA,ft=struct.unpack_from('<IIIII',d,IMPRVA+i*20)
    if nameRVA==0 and oft==0 and ft==0: break
    desc_count+=1
    dll=dict(index=desc_count-1, desc_rva=hex(IMPRVA+i*20), OriginalFirstThunk=hex(oft), TimeDateStamp=hex(ts),
             ForwarderChain=hex(fc), NameRVA=hex(nameRVA), Name=cstr(nameRVA), FirstThunk=hex(ft), functions=[])
    ilt = oft if oft else ft
    j=0
    while True:
        v=struct.unpack_from('<Q',d,ilt+8*j)[0]
        if v==0: break
        iat_rva = ft+8*j
        if v & (1<<63):
            rec=dict(kind='ordinal', ordinal=v & 0xffff, ilt_rva=hex(ilt+8*j), iat_rva=hex(iat_rva), iat_va=hex(base+iat_rva))
        else:
            hint=struct.unpack_from('<H',d,v)[0]
            rec=dict(kind='name', name=cstr(v+2), hint=hint, hintname_rva=hex(v), ilt_rva=hex(ilt+8*j), iat_rva=hex(iat_rva), iat_va=hex(base+iat_rva))
        dll['functions'].append(rec); j+=1
    dll['count']=j
    out['dlls'].append(dll); out['total_functions']+=j
    i+=1
out['descriptor_count']=desc_count
out['terminator_rva']=hex(IMPRVA+desc_count*20)
for dll in out['dlls']:
    print(f"{dll['Name']:<28} desc@{dll['desc_rva']} ILT@{dll['OriginalFirstThunk']} IAT@{dll['FirstThunk']} n={dll['count']}")
    print("     ", ", ".join(f["name"] if f['kind']=='name' else f"#{f['ordinal']}" for f in dll['functions']))
json.dump(out,open('A-imports.json','w'),indent=1)
print("TOTAL funcs", out['total_functions'], "DLLs", len(out['dlls']))

# Delay import
DI=0x3840180
print("\n--- Delay import (dir size 0x40) ---")
for k in range(4):
    b=DI+k*32
    attrs,nameRVA,hmod,iat,int_,bound,unload,ts = struct.unpack_from('<IIIIIIII',d,b)
    if nameRVA==0 and iat==0: 
        print(f"[{k}] null terminator at {hex(b)}")
        break
    print(f"[{k}] attrs={hex(attrs)} name={cstr(nameRVA)} (@{hex(nameRVA)}) hmod={hex(hmod)} IAT={hex(iat)} INT={hex(int_)} bound={hex(bound)} unload={hex(unload)} ts={hex(ts)}")
    tbl = int_ if int_ else iat
    j=0
    while True:
        v=struct.unpack_from('<Q',d,tbl+8*j)[0]
        if v==0: break
        if v&(1<<63): print(f"      #{v&0xffff}  iat {hex(iat+8*j)}")
        else: print(f"      {cstr(v+2)} (hint {struct.unpack_from('<H',d,v)[0]}) iat {hex(iat+8*j)}")
        j+=1
