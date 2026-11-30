import struct, hashlib, sys
sys.stdout.reconfigure(encoding='utf-8')

def pe_info(d):
    e=struct.unpack_from('<I',d,0x3c)[0]
    fh=e+4
    machine,nsec,ts,psym,nopt,chars=struct.unpack_from('<HHIIIH',d,fh)
    opt=fh+20
    sizehdrs=struct.unpack_from('<I',d,opt+60)[0]
    cksum_off=opt+64
    dd=opt+112
    nsec=struct.unpack_from('<H',d,fh+2)[0]
    secs=[]
    so=opt+struct.unpack_from('<H',d,fh+16)[0]
    for i in range(nsec):
        name=d[so+i*40:so+i*40+8].rstrip(b'\0').decode('latin1')
        vs,va,rs,rp=struct.unpack_from('<IIII',d,so+i*40+8)
        secs.append((name,va,vs,rp,rs))
    cert_off,cert_sz=struct.unpack_from('<II',d,dd+4*8)
    return dict(sizehdrs=sizehdrs,cksum_off=cksum_off,secs=secs,cert=(cert_off,cert_sz),opt=opt)

def authhash(d, label):
    i=pe_info(d)
    h=hashlib.sha256()
    h.update(d[0:i['cksum_off']])
    h.update(d[i['cksum_off']+4:i['sizehdrs']])
    print(' %s headers: 0..0x%x + 0x%x..0x%x'%(label,i['cksum_off'],i['cksum_off']+4,i['sizehdrs']))
    total=i['sizehdrs']
    for (name,va,vs,rp,rs) in sorted(i['secs'], key=lambda s:s[3]):
        chunk=d[rp:rp+rs]
        h.update(chunk); total+=rs
        print('   %-10s file 0x%08x..0x%08x (0x%x bytes) sha-so-far %s'%(name,rp,rp+rs,rs,h.hexdigest()[:16]))
    coff,csz=i['cert']
    if len(d) > total:
        end = coff if (csz and coff>=total) else len(d)
        h.update(d[total:end])
        print('   tail file 0x%x..0x%x (0x%x bytes)'%(total,end,end-total))
    return h.hexdigest()

for path in ('Overwatch_clean.exe','module_offline.bin'):
    d=open(path,'rb').read()
    print(path, 'len 0x%x'%len(d))
    try:
        print(' AUTHENTICODE SHA256 =', authhash(d, path))
    except Exception as e:
        print(' failed:', e)
    print()
# verify messageImprint of timestamp
sig=bytes.fromhex('4C79DB7F63BDF45F29B3912B1DE5BA2654DFDEAE05D23F474540B3FFC5CDC9CE7AB1964E6D9BCA205BD0A7F8B2F7006DF85E368F6C08B6DB81CB68F39D713EDADE998FE60A59EC04912337A9688D32D0B7D689DD2808865E6B358624D402B0630563EBE93EEC637D73C0C015E5F45326C8531AACD4913116ED940605C57BC7478E164B00403469C15B7F2CF2A53B82BEC8E73A5927FC862AE4D97168AEDA46E0A3539954FE0A64FDEC1932C03EA4E30CB6862EA0A4A685B683CDFC3A537821C4C94472F463603C43FA947D3EFE83197DB68194414616E19AA143DF1A3A2382F3FA16BAC3B965D8E738947CD5C82F8D43D643215AC4D27F9B09D73E3452BE3FABD283B8014FD835460EBDA9BCCB55D204119C011D0AE858E5E7D4A23FB5A4C3A5C4B4092F77F6D8F9D5AF4F5612D53E4F630E47347B4B4D7938FE7A033D67862FCA6B5C40DAC0B56076BBA2C157CA5684E4F4C74D49D020772E557F625DD8C23BE533440E550F0D1C3C7651AC23662D13837B51F94653D005A31FACC857BB7A02')
print('len(sig)', len(sig))
print('sha256(signature) =', hashlib.sha256(sig).hexdigest())
print('TSTInfo messageImprint = 23ed5effdb9f1c5e91231a30d05bb7052cd08887d07d04c34c06b3377b07ab9c')
print('match:', hashlib.sha256(sig).hexdigest()=='23ed5effdb9f1c5e91231a30d05bb7052cd08887d07d04c34c06b3377b07ab9c')
