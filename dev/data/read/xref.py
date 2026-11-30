import struct, sys
data=open('dev/data/offline_recover/module_offline.bin','rb').read()
base=0x140000000
def find(targets):
    for t in targets:
        hits=[]
        # E8 rel32
        for i in range(len(data)-5):
            pass
        # faster: use bytes.find on the rel32 pattern is not possible; iterate
        i=0
        pat=struct.pack('<i', 0)
        # scan for E8/E9
        j=0
        while True:
            j=data.find(b'\xe8', j)
            if j<0: break
            if j+5<=len(data):
                rel=struct.unpack_from('<i',data,j+1)[0]
                if base+j+5+rel==t:
                    hits.append(('call',base+j))
            j+=1
        j=0
        while True:
            j=data.find(b'\xe9', j)
            if j<0: break
            if j+5<=len(data):
                rel=struct.unpack_from('<i',data,j+1)[0]
                if base+j+5+rel==t:
                    hits.append(('jmp',base+j))
            j+=1
        print('0x%x ->'%t, ' '.join('%s@0x%x'%(k,a) for k,a in hits) or 'none')
for a in sys.argv[1:]:
    find([int(a,16)])
