"""Scratch helpers (gitignored): pdata function map + byte scans over the offline image."""
import struct, sys, bisect
IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000
DATA = open(IMAGE,"rb").read()

def pdata():
    off = 0x450b000
    n = 0x24d968//12
    out=[]
    for i in range(n):
        b,e,u = struct.unpack_from("<III", DATA, off+i*12)
        out.append((BASE+b, BASE+e, BASE+u))
    out.sort()
    return out

PD = pdata()
STARTS = [p[0] for p in PD]

def func_of(va):
    i = bisect.bisect_right(STARTS, va)-1
    if i>=0 and PD[i][0] <= va < PD[i][1]:
        return PD[i]
    return None

def funcs_in(lo,hi):
    return [p for p in PD if lo<=p[0]<hi]

def read(va,n):
    return DATA[va-BASE:va-BASE+n]

def u32(va): return struct.unpack_from("<I",DATA,va-BASE)[0]
def u64(va): return struct.unpack_from("<Q",DATA,va-BASE)[0]

def find_imm(imm, lo=0, hi=None):
    """absolute 8-byte LE occurrences of a 32/64-bit value (as imm in constant pools/table)"""
    pat = struct.pack("<I", imm) if imm < 2**32 else struct.pack("<Q", imm)
    res=[]; i=DATA.find(pat, lo-BASE)
    while i!=-1:
        va=BASE+i
        if hi is None or va<hi: res.append(va)
        i=DATA.find(pat, i+1)
    return res
