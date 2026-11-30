import struct, json
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read()
base=0x140000000
def cstr(rva):
    e=d.index(b'\0',rva); return d[rva:e].decode('latin1')
def hexs(x): return hex(x)
exp=0x3840330
chars,tstamp,maj,min_,nameRVA,OrdinalBase,nfunc,nname,addrFuncs,addrNames,addrOrds=struct.unpack_from('<IIHHIIIIIII',d,exp)
out=dict(dir_rva=hex(0x3840330),size=hex(0x1088),
 Characteristics=hex(chars), TimeDateStamp=hex(tstamp), MajorVersion=maj, MinorVersion=min_,
 NameRVA=hex(nameRVA), Name=cstr(nameRVA), Base=OrdinalBase,
 NumberOfFunctions=nfunc, NumberOfNames=nname,
 AddressOfFunctions=hex(addrFuncs), AddressOfNames=hex(addrNames), AddressOfNameOrdinals=hex(addrOrds),
 funcs=[],named=[],forwarders=[])
funcs=list(struct.unpack_from('<%dI'%nfunc,d,addrFuncs))
out['functions_raw']=[hex(x) for x in funcs]
names=[struct.unpack_from('<I',d,addrNames+4*i)[0] for i in range(nname)]
ords=[struct.unpack_from('<H',d,addrOrds+2*i)[0] for i in range(nname)]
named=[]
for i in range(nname):
    nm=cstr(names[i]); o=ords[i]
    tgt=funcs[o]
    fwd=cstr(tgt) if 0x2f2d000<=tgt<0x3846000 and tgt>0x3840000 else None
    rec=dict(name=nm, ordinal=o+OrdinalBase, name_rva=hex(names[i]), ord_index=o, target_rva=hex(tgt), target_va=hex(base+tgt))
    if tgt and 0x3840330<=tgt<0x3840330+0x1088:
        rec['forwarder']=cstr(tgt)
    out['named'].append(rec)
print("Export dir:",out['Name'],"Base",out['Base'],"funcs",nfunc,"names",nname)
for r in out['named']:
    print(f"  ord {r['ordinal']:>4} (idx {r['ord_index']:>4}) {r['name']:<45} -> {r['target_rva']} {r.get('forwarder','')}")
unk=[i for i,f in enumerate(funcs) if f==0]
print("zero (unused) function slots:",len(unk))
out['unnamed_slots']=[i+OrdinalBase for i in unk]
json.dump(out,open('A-exports.json','w'),indent=1)
