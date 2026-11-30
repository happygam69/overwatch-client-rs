import sys,struct
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
d=e_lib.data()
RS=0x477c000
def walk(off, depth, path):
    n=struct.unpack_from('<I',d,RS+off+12)[0]
    m=struct.unpack_from('<I',d,RS+off+14)[0]
    for i in range(n+m):
        e=RS+off+16+8*i
        name, tgt = struct.unpack_from('<II',d,e)
        if name & 0x80000000: nm = d[RS+(name&0x7fffffff):RS+(name&0x7fffffff)+struct.unpack_from('<H',d,RS+(name&0x7fffffff))[0]*2].decode('utf-16-le')
        else: nm = name
        sub = RS+(tgt&0x7fffffff) if tgt & 0x80000000 else None
        if sub: walk(tgt&0x7fffffff, depth+1, path+[str(nm)])
        else:
            rva,size,cp,res = struct.unpack_from('<IIII',d,RS+tgt)
            print("  ".join(path+[str(nm)]), "-> off=0x%x size=%d cp=%d"%(rva,size,cp))
            if str(nm)==str(1033) and path and str(path[-1])=='16':
                blob=d[rva:rva+size]
                # crude: extract wchar strings
                import re
                s=blob.decode('utf-16-le', 'ignore')
                for k,v in re.findall(r'([A-Za-z][A-Za-z ]{2,20})\x00([^\x00]{0,80})', s):
                    print("        %-20s %r"%(k.strip(), v))
walk(0,0,[])
