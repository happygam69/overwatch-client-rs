import sys, hashlib, json
sys.stdout.reconfigure(encoding='utf-8')
import os
DATA = open(os.environ.get('AUTHDER','analysis/B-payloads/authenticode.der'),'rb').read()

class N:
    def __init__(s, tag, cls, cons, hdr, start, end, buf):
        s.tag, s.cls, s.cons, s.hdr, s.start, s.end = tag, cls, cons, hdr, start, end
        s.buf = buf
    @property
    def cstart(s): return s.start + s.hdr
    @property
    def val(s): return s.buf[s.cstart:s.end]
    @property
    def children(s):
        if not s.cons: return []
        out=[]; o=s.cstart
        while o < s.end:
            c=parse(s.buf,o)
            if c is None: break
            out.append(c); o=c.end
        return out
    def name(s):
        names={0:'EOC',1:'BOOLEAN',2:'INTEGER',3:'BIT STRING',4:'OCTET STRING',5:'NULL',6:'OID',
               12:'UTF8String',16:'SEQUENCE',17:'SET',19:'PrintableString',20:'T61String',
               22:'IA5String',23:'UTCTime',24:'GeneralizedTime',30:'BMPString'}
        if s.cls=='ctx': return '[%d]'%s.tag + (' cons' if s.cons else '')
        return names.get(s.tag, 'TAG%d'%s.tag)
    def __repr__(s): return '<%s len=%d @%d>'%(s.name(), s.end-s.cstart, s.start)

def parse(buf, o):
    if o+2 > len(buf): return None
    b=buf[o]; cls = 'ctx' if (b&0xc0)==0x80 else ('app' if (b&0xc0)==0x40 else 'univ')
    cons = bool(b&0x20); tag = b&0x1f; hdr=2
    if tag==0x1f:
        tag=0; 
        while True:
            b2=buf[o+hdr]; hdr+=1; tag=(tag<<7)|(b2&0x7f)
            if not b2&0x80: break
    l=buf[o+hdr-1] if hdr==2 else buf[o+hdr-1]
    # careful: length byte follows tag bytes
    lb=buf[o+hdr-1]
    if lb & 0x80:
        n=lb&0x7f
        if n==0: return None
        ln=int.from_bytes(buf[o+hdr:o+hdr+n],'big'); hdr+=n
    else:
        ln=lb
    return N(tag,cls,cons,hdr,o,o+hdr+ln,buf)

def oidstr(b):
    if not b: return ''
    v=[b[0]//40, b[0]%40]; n=0
    for c in b[1:]:
        n=(n<<7)|(c&0x7f)
        if not c&0x80: v.append(n); n=0
    return '.'.join(map(str,v))

def dump(n, d=0, maxd=99):
    pad='  '*d
    extra=''
    if n.cls=='univ' and n.tag==6: extra=' OID '+oidstr(n.val)
    elif n.cls=='univ' and n.tag==2: extra=' INT 0x'+n.val.hex()
    elif n.cls=='univ' and n.tag in (19,20,12): extra=' "'+n.val.decode('latin1')+'"'
    elif n.cls=='univ' and n.tag==22: extra=' "'+n.val.decode('latin1')+'"'
    elif n.cls=='univ' and n.tag==30: extra=' "'+n.val.decode('utf-16-be','replace')+'"'
    elif n.cls=='univ' and n.tag in (23,24): extra=' "'+n.val.decode('latin1')+'"'
    elif n.cls=='univ' and n.tag==4 and len(n.val)<=40: extra=' '+n.val.hex()
    print('%s%s%s'%(pad,n.name(),extra))
    if n.cons and d<maxd:
        for c in n.children: dump(c,d+1,maxd)

root = parse(DATA,0)
sys.stdout.flush()
if __name__=='__main__':
    dump(root, 0, int(sys.argv[1]) if len(sys.argv)>1 else 6)
