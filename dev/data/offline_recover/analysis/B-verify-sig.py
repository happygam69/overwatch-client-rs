import sys, hashlib, subprocess, os
sys.stdout.reconfigure(encoding='utf-8')
from importlib.machinery import SourceFileLoader
B=SourceFileLoader('B','analysis/B-der.py').load_module()
P='analysis/B-payloads/'

def signedattrs_der(node):
    b=bytearray(node.buf[node.start:node.end])
    assert b[0]==0xa0, b[0]
    b[0]=0x31
    return bytes(b)

def dump_signer(sd, tag):
    si=sd.children[4].children[0]
    sk=si.children
    attrs=[c for c in sk if c.cls=='ctx' and c.tag==0][0]
    sig=sk[5].val
    sa=signedattrs_der(attrs)
    open(P+'signedattrs_%s.der'%tag,'wb').write(sa)
    open(P+'signature_%s.bin'%tag,'wb').write(sig)
    print(tag,'signedAttrs der len',len(sa),'sha256',hashlib.sha256(sa).hexdigest())
    print(tag,'signature',len(sig),'bytes')
    return sa

root=B.parse(B.DATA,0)
sd=root.children[1].children[0]
dump_signer(sd,'outer')
ts=B.parse(open(P+'timestamp_token.der','rb').read(),0)
tsd=ts.children[1].children[0]
dump_signer(tsd,'ts')
