import sys, hashlib, os, subprocess, json
sys.stdout.reconfigure(encoding='utf-8')

from importlib.machinery import SourceFileLoader
B = SourceFileLoader('B', 'analysis/B-der.py').load_module()
DATA = B.DATA
def oid(n): return B.oidstr(n.val)
def kids(n): return n.children

root = B.parse(DATA,0)
sd = kids(kids(root)[1])[0]
print('SignedData version:', kids(sd)[0].val.hex())
dalg = kids(kids(sd)[1])[0]
print('digestAlgorithm[0]:', oid(kids(dalg)[0]))
eci = kids(sd)[2]
print('encapContentInfo contentType:', oid(kids(eci)[0]))
spc = kids(kids(eci)[1])[0]          # SpcIndirectDataContent
sat = kids(spc)[0]                    # SpcAttributeTypeAndOptionalValue
print('  SpcAttributeType:', oid(kids(sat)[0]))
print('  SpcAttribute value :', kids(sat)[1].name(), kids(sat)[1].val[:4].hex() if not kids(sat)[1].cons else '[has children]')
def deep(n,d=0):
    for c in kids(n):
        print('  '*d, c.name(), (B.oidstr(c.val) if (c.cls=='univ' and c.tag==6) else (c.val.hex() if len(c.val)<=8 and not c.cons else '')))
        if c.cons: deep(c,d+1)
deep(kids(sat)[1])
di = kids(spc)[1]
print('  DigestInfo alg:', oid(kids(kids(di)[0])[0]), 'digest:', kids(di)[1].val.hex())
print()

certs = kids(sd)[3]
print('certificates [0] count:', len(kids(certs)))
for i,c in enumerate(kids(certs)):
    open('analysis/B-payloads/cert_outer_%d.der'%i,'wb').write(c.buf[c.start:c.end])
print()
si = kids(kids(sd)[4])[0]
sk = kids(si)
print('SignerInfo:')
print('  version:', sk[0].val.hex())
sid = sk[1]
print('  sid issuer:', ' | '.join(x.val.decode('latin1') for x in kids(kids(sid)[0]) for _ in [0]) if not kids(sid)[0].cons else '')
print('  sid serial:', kids(sid)[1].val.hex())
print('  digestAlgorithm:', oid(kids(sk[2])[0]))
attrs = kids(sk[3])
print('  signedAttrs:', len(attrs))
for a in attrs:
    ak = kids(a)
    print('    attr', oid(ak[0]), '->', [ (x.name(), x.end-x.cstart) for x in kids(ak[1]) ])
print('  signatureAlgorithm:', oid(kids(sk[4])[0]), 'siglen', len(sk[5].val))
unauth = kids(sk[6]) if len(sk)>6 else None
print('  unsignedAttrs present:', unauth is not None)
if unauth:
    print('   attr', oid(kids(unauth[0])[0]))
    tsci = kids(kids(unauth[0])[1])[0]
    open('analysis/B-payloads/timestamp_token.der','wb').write(tsci.buf[tsci.start:tsci.end])
    print('   timestamp token written, len', tsci.end-tsci.start)
