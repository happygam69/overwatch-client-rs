import struct, json, datetime, sys, os

P = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d = open(P,'rb').read()
out = {}

# ---- DOS header
e_magic, = struct.unpack_from('<H', d, 0)
e_lfanew, = struct.unpack_from('<I', d, 0x3c)
dos = dict(e_magic=hex(e_magic), e_lfanew=hex(e_lfanew))
# full DOS header fields
dos_offsets = [(0,'e_magic'),(2,'e_cblp'),(4,'e_cp'),(6,'e_crlc'),(8,'e_cparhdr'),(10,'e_minalloc'),
 (12,'e_maxalloc'),(14,'e_ss'),(16,'e_sp'),(18,'e_csum'),(20,'e_ip'),(22,'e_cs'),(24,'e_lfarlc'),(26,'e_ovno'),
 (28,'e_res[4]'),(36,'e_oemid'),(38,'e_oeminfo'),(40,'e_res2[10]'),(0x3c,'e_lfanew')]
for off,name in dos_offsets:
    if name.startswith('e_res2'): v = d[off:off+20].hex()
    elif name.startswith('e_res['): v = d[off:off+8].hex()
    elif name=='e_lfanew': v = hex(struct.unpack_from('<I',d,off)[0])
    else: v = struct.unpack_from('<H',d,off)[0]
    dos[name]=v
out['dos_header']=dos
out['dos_stub']=dict(rva=hex(0x40), len=hex(e_lfanew-0x40),
                     ascii_preview=''.join(chr(c) if 32<=c<127 else '.' for c in d[0x40:0x40+0x40]))
# stub text
stub = d[0x40:e_lfanew]
print("DOS stub ascii:", ''.join(chr(c) if 32<=c<127 else '.' for c in stub)[:120])

# ---- NT headers
nt = e_lfanew
sig, = struct.unpack_from('<I', d, nt)
f = struct.unpack_from('<HHIIIHH', d, nt+4)
coff = dict(Signature=hex(sig), Machine=hex(f[0]), NumberOfSections=f[1], TimeDateStamp=hex(f[2]),
            TimeDateStamp_utc=datetime.datetime.utcfromtimestamp(f[2]).strftime('%Y-%m-%d %H:%M:%S UTC'),
            PointerToSymbolTable=hex(f[3]), NumberOfSymbols=f[4], SizeOfOptionalHeader=hex(f[5]),
            Characteristics=hex(f[6]))
coff['Characteristics_decoded']={
 'RELOCS_STRIPPED':bool(f[6]&1),'EXECUTABLE_IMAGE':bool(f[6]&2),'LINE_NUMS_STRIPPED':bool(f[6]&4),
 'LOCAL_SYMS_STRIPPED':bool(f[6]&8),'AGGRESSIVE_WS_TRIM':bool(f[6]&0x10),'LARGE_ADDRESS_AWARE':bool(f[6]&0x20),
 'BYTES_REVERSED_LO':bool(f[6]&0x80),'32BIT_MACHINE':bool(f[6]&0x100),'DEBUG_STRIPPED':bool(f[6]&0x200),
 'REMOVABLE_RUN_FROM_SWAP':bool(f[6]&0x400),'NET_RUN_FROM_SWAP':bool(f[6]&0x800),'SYSTEM':bool(f[6]&0x1000),
 'DLL':bool(f[6]&0x2000),'UP_SYSTEM_ONLY':bool(f[6]&0x4000),'BYTES_REVERSED_HI':bool(f[6]&0x8000)}
out['coff_header']=coff

opt = nt+4+20
oh_base = opt
g = lambda fmt,off: struct.unpack_from(fmt, d, oh_base+off)[0]
oh = dict(
 Magic=hex(g('<H',0)),
 MajorLinkerVersion=g('<B',2), MinorLinkerVersion=g('<B',3),
 SizeOfCode=g('<I',4), SizeOfInitializedData=g('<I',8), SizeOfUninitializedData=g('<I',12),
 AddressOfEntryPoint=hex(g('<I',16)), BaseOfCode=hex(g('<I',20)),
 ImageBase=hex(g('<Q',24)), SectionAlignment=hex(g('<I',32)), FileAlignment=hex(g('<I',36)),
 MajorOperatingSystemVersion=g('<H',40), MinorOperatingSystemVersion=g('<H',42),
 MajorImageVersion=g('<H',44), MinorImageVersion=g('<H',46),
 MajorSubsystemVersion=g('<H',48), MinorSubsystemVersion=g('<H',50),
 Win32VersionValue=hex(g('<I',52)), SizeOfImage=hex(g('<I',56)), SizeOfHeaders=hex(g('<I',60)),
 CheckSum=hex(g('<I',64)), Subsystem=g('<H',68), DllCharacteristics=hex(g('<H',70)),
 SizeOfStackReserve=hex(g('<Q',72)), SizeOfStackCommit=hex(g('<Q',80)),
 SizeOfHeapReserve=hex(g('<Q',88)), SizeOfHeapCommit=hex(g('<Q',96)),
 LoaderFlags=hex(g('<I',104)), NumberOfRvaAndSizes=g('<I',108))
dc = struct.unpack_from('<H',d,oh_base+70)[0]
oh['Subsystem_name']={1:'NATIVE',2:'WINDOWS_GUI',3:'WINDOWS_CUI',7:'POSIX_CUI',9:'WINDOWS_CE_GUI',10:'EFI_APPLICATION',11:'EFI_BOOT_SERVICE_DRIVER',13:'XBOX',16:'WINDOWS_BOOT_APPLICATION'}.get(oh['Subsystem'])
oh['DllCharacteristics_decoded']={
 'HIGH_ENTROPY_VA':bool(dc&0x20),'DYNAMIC_BASE':bool(dc&0x40),'FORCE_INTEGRITY':bool(dc&0x80),
 'NX_COMPAT':bool(dc&0x100),'NO_ISOLATION':bool(dc&0x200),'NO_SEH':bool(dc&0x400),
 'NO_BIND':bool(dc&0x800),'APPCONTAINER':bool(dc&0x1000),'WDM_DRIVER':bool(dc&0x2000),
 'GUARD_CF':bool(dc&0x4000),'TERMINAL_SERVER_AWARE':bool(dc&0x8000)}
out['optional_header']=oh

# data directories
dd_names = ['Export','Import','Resource','Exception','Certificate','BaseReloc','Debug','Architecture',
 'GlobalPtr','TLS','LoadConfig','BoundImport','IAT','DelayImport','CLRRuntime','Reserved']
dds=[]
for i in range(g('<I',108)):
    rva,size = struct.unpack_from('<II', d, oh_base+112+i*8)
    dds.append(dict(idx=i,name=dd_names[i] if i<16 else f'idx{i}',rva=hex(rva),size=hex(size),rva_int=rva,size_int=size))
out['data_directories']=dds

# sections
sec_off = oh_base + g('<H', 20*4+16+0) if False else oh_base+struct.unpack_from('<H',d,nt+4+16)[0]
so = nt+4+20+struct.unpack_from('<H',d,nt+4+16)[0]
secs=[]
for i in range(f[1]):
    b = so+i*40
    name = d[b:b+8].rstrip(b'\0').decode('latin1')
    vs,va,rs,pr = struct.unpack_from('<IIII', d, b+8)
    secs.append(dict(name=name, VirtualSize=hex(vs), VirtualAddress=hex(va), SizeOfRawData=hex(rs),
                     PointerToRawData=hex(pr),
                     Characteristics=hex(struct.unpack_from('<I',d,b+36)[0]),
                     inside_image=va+vs<=0x4838000))
out['sections']=secs
out['sections_addr']=hex(so)

json.dump(out, open(r"E:\overwatch-client-rs\dev\data\offline_recover\analysis\A-headers.json",'w'), indent=1)
print(json.dumps(out, indent=1)[:6000])
