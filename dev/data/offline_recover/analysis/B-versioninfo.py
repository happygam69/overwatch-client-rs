import struct, json, sys
sys.stdout.reconfigure(encoding='utf-8')
d = open('module_offline.bin','rb').read()
BASE = 0x4788b68; SIZE = 684

def a4(x): return (x + 3) & ~3

def read_key(b, off):
    s = []
    while True:
        c = struct.unpack_from('<H', b, off)[0]
        off += 2
        if c == 0: break
        s.append(chr(c))
    return ''.join(s), off

nodes = []
def parse(b, off, limit, depth, path):
    while off + 6 <= limit:
        if struct.unpack_from('<H', b, off)[0] == 0:  # padding / end
            off = a4(off + 2); continue
        wLength, wValueLength, wType = struct.unpack_from('<HHH', b, off)
        if wLength == 0: break
        key, p = read_key(b, off + 6)
        val = None; raw = None
        if depth == 0:
            p = a4(p)
            vsig, sv, fvms, fvls, pvms, pvls, ffmask, fflags, fos, ftype, fsub, fdms, fdls = \
                struct.unpack_from('<IIIIIIIIIIIII', b, p)
            raw = dict(dwSignature=vsig, dwStrucVersion=sv,
                       dwFileVersionMS=fvms, dwFileVersionLS=fvls,
                       dwProductVersionMS=pvms, dwProductVersionLS=pvls,
                       dwFileFlagsMask=ffmask, dwFileFlags=fflags, dwFileOS=fos,
                       dwFileType=ftype, dwFileSubtype=fsub,
                       dwFileDateMS=fdms, dwFileDateLS=fdls)
            p += 52
        elif wType == 1:
            p = a4(p)
            val = b[p:p+wValueLength*2].decode('utf-16-le', 'replace')
            if val.endswith('\x00'): val = val[:-1]
            p += wValueLength * 2
        else:
            p = a4(p)
            val = b[p:p+wValueLength]
            raw = val.hex()
            p += wValueLength
        nodes.append(dict(depth=depth, path=path+'/'+key, key=key, offset=BASE+off,
                          wLength=wLength, wValueLength=wValueLength, wType=wType,
                          value=val, fixed=raw))
        child_start = a4(p)
        parse(b, child_start, off + wLength, depth+1, path+'/'+key)
        off = a4(off + wLength)
    return

b = d[BASE:BASE+SIZE]
parse(b, 0, SIZE, 0, '')
for n in nodes:
    print('%s%s  @0x%x len=%d vlen=%d type=%d' % ('  '*n['depth'], n['key'], n['offset'], n['wLength'], n['wValueLength'], n['wType']))
    if n['value'] not in (None,''): print('%s   = %r' % ('  '*n['depth'], n['value']))
    if isinstance(n['fixed'], dict):
        f = n['fixed']
        def dot(ms, ls): return '%d.%d.%d.%d' % (ms>>16, ms&0xffff, ls>>16, ls&0xffff)
        print('   dwSignature        = 0x%08x %s' % (f['dwSignature'], 'FEEF04BD OK' if f['dwSignature']==0xFEEF04BD else 'BAD'))
        print('   dwStrucVersion     = 0x%08x -> %d.%d' % (f['dwStrucVersion'], f['dwStrucVersion']>>16, f['dwStrucVersion']&0xffff))
        print('   dwFileVersionMS/LS = 0x%08x/0x%08x -> %s' % (f['dwFileVersionMS'], f['dwFileVersionLS'], dot(f['dwFileVersionMS'], f['dwFileVersionLS'])))
        print('   dwProductVersionMS/LS = 0x%08x/0x%08x -> %s' % (f['dwProductVersionMS'], f['dwProductVersionLS'], dot(f['dwProductVersionMS'], f['dwProductVersionLS'])))
        print('   dwFileFlagsMask    = 0x%08x  dwFileFlags = 0x%08x' % (f['dwFileFlagsMask'], f['dwFileFlags']))
        print('   dwFileOS           = 0x%08x  dwFileType = 0x%08x  dwFileSubtype = 0x%08x' % (f['dwFileOS'], f['dwFileType'], f['dwFileSubtype']))
        print('   dwFileDateMS/LS    = 0x%08x/0x%08x' % (f['dwFileDateMS'], f['dwFileDateLS']))
json.dump(nodes, open('analysis/B-versioninfo.json','w'), indent=1, default=lambda o: o.hex() if isinstance(o,bytes) else str(o))
