import struct, hashlib, json, sys
sys.stdout.reconfigure(encoding='utf-8')
d=open('module_offline.bin','rb').read()
R=0x477c000; RSIZE=0xd0b0
TN={3:'RT_ICON',14:'RT_GROUP_ICON',16:'RT_VERSION',24:'RT_MANIFEST'}
def dirn(base):
    ch,ts,mj,mn,nn,ni=struct.unpack_from('<IIHHHH',d,base)
    ents=[]
    for i in range(nn+ni):
        nm,off=struct.unpack_from('<II',d,base+16+i*8)
        ents.append((nm,off))
    return dict(off=base,char=ch,ts=ts,mj=mj,mn=mn,nnamed=nn,nid=ni,ents=ents)
root=dirn(R)
table=[]; tree={'root':{'off':R,'char':root['char'],'ts':root['ts'],'named':root['nnamed'],'ids':root['nid']},'types':[]}
for tn,toff in root['ents']:
    td=dirn(R+(toff&0x7fffffff))
    t={'type_id':tn,'type_name':TN.get(tn,'T_%d'%tn),'dir_off':td['off'],'char':td['char'],'names':[]}
    for nname,noff in td['ents']:
        nd=dirn(R+(noff&0x7fffffff))
        n={'name_id':nname,'dir_off':nd['off'],'char':nd['char'],'langs':[]}
        for lname,loff in nd['ents']:
            rva,size,cp,res=struct.unpack_from('<IIII',d,R+loff)
            b=d[rva:rva+size]
            e=dict(lang=lname,lang_dir_off=R+loff,data_entry=R+loff+0,data_rva=rva,size=size,
                   codepage=cp,reserved=res,sha256=hashlib.sha256(b).hexdigest(),
                   payload_file='rsrc/%s_%d_%d.bin'%(TN.get(tn,'T%d'%tn),nname,lname))
            n['langs'].append(e); table.append((TN.get(tn,'T_%d'%tn),nname,e))
        t['names'].append(n)
    tree['types'].append(t)
print('| # | type | id/name | lang | dir entry RVA | data RVA | size | codepage | sha256 |')
print('|---|---|---|---|---|---|---|---|---|')
for i,(tn,nname,e) in enumerate(table,1):
    print('| %d | %s (%s) | %d | %d | 0x%x | 0x%x | %d | %d | `%s` |'%(i,tn,tn,nname,e['lang'],e['lang_dir_off'],e['data_rva'],e['size'],e['codepage'],e['sha256']))
first=min(e['data_rva'] for _,_,e in table); last=max(e['data_rva']+e['size'] for _,_,e in table)
print('\nfirst payload RVA 0x%x, last payload end RVA 0x%x, .rsrc end 0x%x (padding %d bytes)'%(first,last,R+RSIZE,R+RSIZE-last))
prev=None
for tn,nname,e in sorted(table,key=lambda x:x[2]['data_rva']):
    if prev is not None and e['data_rva']>prev: print('  gap %d bytes before %s/%d'%(e['data_rva']-prev, tn, nname))
    prev=e['data_rva']+e['size']
tree['entries']=[dict(type_name=tn,name_id=nname,**e) for tn,nname,e in table]
json.dump(tree, open('analysis/B-resource-tree.json','w'), indent=1)
print('\ntypes:', [(t['type_id'],t['type_name'],len(t['names'])) for t in tree['types']])
