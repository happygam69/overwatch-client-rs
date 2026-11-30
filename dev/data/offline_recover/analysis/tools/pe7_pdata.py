import struct, json, bisect, collections
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read()
PD=0x450b000; PSZ=0x24d968
n=PSZ//12
E=[struct.unpack_from('<III',d,PD+12*i) for i in range(n)]   # Begin, End, UnwindInfo
starts=[e[0] for e in E]
print("entries:",n,"dir bytes:",hex(PSZ),"stride 12 leftover:",PSZ%12)
print("first:",[hex(x) for x in E[0]],"last:",[hex(x) for x in E[-1]])
print("sorted by Begin:",starts==sorted(starts),"duplicate begins:",n-len(set(starts)))
bad=[e for e in E if not (e[0]<e[1])]
print("entries with Begin>=End:",len(bad))
ov=sum(1 for i in range(n-1) if E[i][1]>E[i+1][0])
print("overlaps (End > next Begin):",ov)
print("max End:",hex(max(e[1] for e in E)),"min Begin:",hex(min(starts)))
cov=sum(e[1]-e[0] for e in E)
print("sum of function extents:",cov,"(",hex(cov),")","text size",hex(0x2f2b3d3),f"{100*cov/0x2f2b3d3:.1f}%")
uw=[e[2] for e in E]
print("unwind RVA range:",hex(min(uw)),hex(max(uw)),"in .rdata$r(0x361bd04..0x3647728):",
      sum(1 for u in uw if 0x361bd04<=u<0x3647728),"/",len(uw))
print("unwind with low bit set (chained/pdata):",sum(1 for u in uw if u&1))
def find(rva):
    i=bisect.bisect_right(starts,rva)-1
    if i>=0 and starts[i]<=rva<E[i][1]: return i,E[i]
    return None,None
tests=[('AddressOfEntryPoint',0x540fd0),('TLS "callback" 0x53a420',0x53a420),
       ('export D3D12SDKVersion',0x348f4f0),('export agsGetGPUInfo',0x2c09520),
       ('export NVSDK_NGX_D3D11_CreateFeature',0x283b590)]
res={}
for name,rva in tests:
    i,e=find(rva)
    if e: print(f"  {name} {hex(rva)} -> entry #{i} begin={hex(e[0])} end={hex(e[1])} unwind={hex(e[2])} offset_into_func={rva-e[0]}")
    else: print(f"  {name} {hex(rva)} -> NOT covered")
    res[name]={'rva':hex(rva),'entry':i,'begin':hex(e[0]) if e else None,'end':hex(e[1]) if e else None,
               'unwind':hex(e[2]) if e else None,'is_start':(e[0]==rva) if e else None}
# gap analysis: alignment padding between functions
gaps=collections.Counter()
for i in range(n-1):
    g=E[i+1][0]-E[i][1]
    if g>0: gaps[g]+=1
print("gap sizes (bytes) top8:",gaps.most_common(8),"functions with preceding gap:",sum(gaps.values()))
print("\n16 unknown bytes 0x540ff0..0x540fff ->")
i,e=find(0x540ff0)
print("  covered by pdata:", i is not None, "nearest prev entry:",[hex(x) for x in E[i]] if i is not None else None)
j=bisect.bisect_right(starts,0x540ff0)
print("  entry after that:",[hex(x) for x in E[j]] if j<n else None)
json.dump({'dir_rva':hex(PD),'dir_size':hex(PSZ),'entry_count':n,'sorted':starts==sorted(starts),
 'overlaps':ov,'duplicate_begins':n-len(set(starts)),'sum_extents':cov,'max_end':hex(max(e[1] for e in E)),
 'unwind_in_rdata_r':sum(1 for u in uw if 0x361bd04<=u<0x3647728),'unwind_min':hex(min(uw)),'unwind_max':hex(max(uw)),
 'checks':res}, open('A-pdata.json','w'), indent=1)
