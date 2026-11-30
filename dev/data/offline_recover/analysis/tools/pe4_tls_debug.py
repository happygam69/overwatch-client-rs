import struct, json
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read(); base=0x140000000
def cstr(rva):
    e=d.index(b'\0',rva); return d[rva:e].decode('latin1')
out={}
TLS=0x3619600
(StartAddressOfRawData,EndAddressOfRawData,AddressOfIndex,AddressOfCallBacks,SizeOfZeroFill,Characteristics)=struct.unpack_from('<QQQQII',d,TLS)
tls=dict(dir_rva=hex(TLS), dir_size=hex(0x28),
 StartAddressOfRawData=hex(StartAddressOfRawData), Start_raw_is_rva=hex(StartAddressOfRawData-base) if StartAddressOfRawData>base else None,
 EndAddressOfRawData=hex(EndAddressOfRawData), End_raw_is_rva=hex(EndAddressOfRawData-base) if EndAddressOfRawData>base else None,
 AddressOfIndex=hex(AddressOfIndex), Index_rva=hex(AddressOfIndex-base) if AddressOfIndex>base else None,
 AddressOfCallBacks=hex(AddressOfCallBacks), CallBacks_rva=hex(AddressOfCallBacks-base) if AddressOfCallBacks>base else None,
 SizeOfZeroFill=SizeOfZeroFill, Characteristics=hex(Characteristics),
 Alignment=Characteristics&0x00f00000, Reserved=Characteristics&0xfff0ffff)
tls['cbs']=[]
if AddressOfCallBacks>base:
    r=AddressOfCallBacks-base
    i=0
    while True:
        v=struct.unpack_from('<Q',d,r+8*i)[0]
        if v==0: tls['cbs'].append({'idx':i,'slot':hex(r+8*i),'value':0,'note':'terminator'}); break
        tls['cbs'].append({'idx':i,'slot':hex(r+8*i),'slot_va':hex(base+r+8*i),'callback_va':hex(v),'callback_rva':hex(v-base)})
        i+=1
        if i>32: break
for e in tls['cbs']: print(e)
print("TLS raw data range:", hex(StartAddressOfRawData), hex(EndAddressOfRawData), "len", EndAddressOfRawData-StartAddressOfRawData)
if StartAddressOfRawData>base:
    r0=StartAddressOfRawData-base; r1=EndAddressOfRawData-base
    print("raw tls bytes:", d[r0:r1].hex())
    tls['raw_rva']=hex(r0); tls['raw_len']=r1-r0; tls['raw_hex']=d[r0:r1].hex()
out['tls']=tls

DBG=0x361942c
dbg={'dir_rva':hex(DBG),'dir_size':hex(0x54),'entries':[]}
n=0x54//28
for i in range(n):
    b=DBG+i*28
    ch,ts,majv,minv,typ,sz,addrRaw,ptrRaw=struct.unpack_from('<IIHHIIII',d,b)
    e=dict(index=i,entry_rva=hex(b),Characteristics=hex(ch),TimeDateStamp=hex(ts),MajorVersion=majv,MinorVersion=minv,
           Type=typ,TypeName={0:'UNKNOWN',1:'COFF',2:'CODEVIEW',3:'FPO',4:'MISC',5:'EXCEPTION',6:'FIXUP',
                              7:'OMAP_TO_SRC',8:'OMAP_FROM_SRC',9:'BORLAND',10:'RESERVED10',11:'CLSID',
                              12:'VC_FEATURE',13:'POGO',14:'ILTCG',15:'MPX',16:'REPRO',17:'EMBEDDED_PORTABLE_PDB',
                              19:'PDBCHECKSUM',20:'EX_DLLCHARACTERISTICS'}.get(typ,str(typ)),
           SizeOfData=hex(sz),AddressOfRawData=hex(addrRaw),PointerToRawData=hex(ptrRaw))
    if typ==2:
        g=struct.unpack_from('<4s16sI',d,addrRaw)
        e['codeview']=dict(sig=g[0].decode('latin1'),guid_raw=g[1].hex(),
            guid='%08X-%04X-%04X-%s-%s'%(struct.unpack('<I',g[1][0:4])[0],struct.unpack('<H',g[1][4:6])[0],
                 struct.unpack('<H',g[1][6:8])[0],g[1][8:10].hex().upper(),g[1][10:16].hex().upper()),
            age=g[2], pdb_path=cstr(addrRaw+24), entry_len=sz)
    if typ==13:
        # POGO: dwords: signature, then records (rva, size, name offset)
        sig=struct.unpack_from('<I',d,addrRaw)[0]
        e['pogo']={'signature':hex(sig),'note':'LCTG' if sig==0x4C544347 else hex(sig)}
    dbg['entries'].append(e)
out['debug']=dbg
for e in dbg['entries']: print({k:v for k,v in e.items()})
json.dump(out,open('A-tls-debug.json','w'),indent=1)
