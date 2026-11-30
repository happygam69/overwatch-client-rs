import re, os
BIN = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
OUT = os.path.dirname(os.path.abspath(__file__))
_sections = [
 ("Headers", 0x0, 0x1000),
 (".text",   0x1000, 0x2f2b3d3),
 (".rdata",  0x2f2d000, 0x918f58),
 (".data",   0x3846000, 0xcc43bc),
 (".pdata",  0x450b000, 0x24d968),
 ("_RDATA",  0x4759000, 0x202e0),
 (".rodata", 0x477a000, 0x1260),
 (".rsrc",   0x477c000, 0xd0b0),
 (".reloc",  0x478a000, 0xad18c),
]
BSS_START = 0x3b79600
def sect(rva):
    for n,a,l in _sections:
        if a <= rva < a+l: return n
    return "?"
_data = None
def data():
    global _data
    if _data is None:
        _data = open(BIN,'rb').read()
    return _data

class Run:
    __slots__=("rva","text","enc","nul","sect","tail")
    def __init__(self, rva, text, enc, nul, tail):
        self.rva=rva; self.text=text; self.enc=enc; self.nul=nul; self.sect=sect(rva); self.tail=tail
    def __len__(self): return len(self.text)

_ascii_re = re.compile(rb'[\x20-\x7e]{6,}')
_u16_re   = re.compile(rb'(?:[\x20-\x7e]\x00){6,}')

def runs(kind="ascii"):
    d = data()
    rx = _ascii_re if kind=="ascii" else _u16_re
    st = 1 if kind=="ascii" else 2
    out=[]
    for m in rx.finditer(d):
        rva=m.start(); raw=m.group()
        end=rva+len(raw)
        text = raw.decode('latin-1') if kind=="ascii" else raw.decode('utf-16-le')
        nul = (end < len(d) and d[end]==0) or (kind=="utf16" and end+1 < len(d) and d[end]==0 and d[end+1]==0)
        nxt = d[end:end+2]
        out.append(Run(rva,text,kind,nul,nxt))
    return out
