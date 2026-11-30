import struct, hashlib, json, os, sys

P = 'module_offline.bin'
d = open(P, 'rb').read()
RSRC = 0x477c000
RSRC_SIZE = 0xd0b0

TYPE_NAMES = {
 1:'RT_CURSOR',2:'RT_BITMAP',3:'RT_ICON',4:'RT_MENU',5:'RT_DIALOG',6:'RT_STRING',
 7:'RT_FONTDIR',8:'RT_FONT',9:'RT_ACCELERATOR',10:'RT_RCDATA',11:'RT_MESSAGETABLE',
 12:'RT_GROUP_CURSOR',14:'RT_GROUP_ICON',16:'RT_VERSION',17:'RT_DLGINCLUDE',
 19:'RT_PLUGPLAY',20:'RT_VXD',21:'RT_ANICURSOR',22:'RT_ANIICON',23:'RT_HTML',
 24:'RT_MANIFEST'}

def rd_dir(base):
    """base = absolute file offset of an IMAGE_RESOURCE_DIRECTORY"""
    ch,ts,mj,mn,nnamed,nid = struct.unpack_from('<IIHHHH', d, base)
    ents = []
    off = base + 16
    for i in range(nnamed + nid):
        name, off2 = struct.unpack_from('<II', d, off + i*8)
        ents.append((name, off2))
    return dict(char=ch, ts=ts, mj=mj, mn=mn, nnamed=nnamed, nid=nid, ents=ents)

def name_of(base, name_field):
    # name_field: high bit => offset relative to RSRC base to a IMAGE_RESOURCE_DIR_STRING_U
    if name_field & 0x80000000:
        o = RSRC + (name_field & 0x7fffffff)
        ln = struct.unpack_from('<H', d, o)[0]
        s = d[o+2:o+2+ln*2].decode('utf-16-le', 'replace')
        return s, True
    return name_field, False

def walk():
    root = rd_dir(RSRC)
    out = []
    for tname_raw, toff in root['ents']:
        isdir_t = bool(toff & 0x80000000)
        tval, tnamed = name_of(RSRC, tname_raw)
        if not isdir_t:
            print('!! type entry not a directory', tval); continue
        tdir = rd_dir(RSRC + (toff & 0x7fffffff))
        t_label = tval if tnamed else TYPE_NAMES.get(tval, 'CUSTOM_%d'%tval)
        for nname_raw, noff in tdir['ents']:
            nval, nnamed = name_of(RSRC, nname_raw)
            if not (noff & 0x80000000):
                print('!! name entry not a directory', t_label, nval); continue
            ndir = rd_dir(RSRC + (noff & 0x7fffffff))
            for lname_raw, loff in ndir['ents']:
                lval, lnamed = name_of(RSRC, lname_raw)
                if loff & 0x80000000:
                    print('!! lang entry is dir', t_label, nval, lval); continue
                dent = RSRC + loff
                rva, size, cp, res = struct.unpack_from('<IIII', d, dent)
                payload = d[rva:rva+size]
                out.append(dict(
                    type_id=None if tnamed else tval, type_name=t_label,
                    type_named=tnamed,
                    name_id=None if nnamed else nval, name_str=nval if nnamed else None,
                    name_named=nnamed,
                    lang=lval, lang_named=lnamed,
                    data_rva=rva, size=size, codepage=cp, reserved=res,
                    sha256=hashlib.sha256(payload).hexdigest(),
                ))
    return root, out

root, entries = walk()
print('=== root dir: char=%d ts=%d ver=%d.%d nnamed=%d nid=%d entries=%d' %
      (root['char'],root['ts'],root['mj'],root['mn'],root['nnamed'],root['nid'],len(root['ents'])))
print('%-22s %-16s %-6s %-10s %-10s %s' % ('type','name/id','lang','rva','size','sha256'))
for e in entries:
    nm = e['name_str'] if e['name_named'] else str(e['name_id'])
    print('%-22s %-16s %-6d 0x%-8x %-10d %s' % (e['type_name'], nm, e['lang'], e['data_rva'], e['size'], e['sha256']))
print('total entries:', len(entries))
json.dump(dict(root=dict(char=root['char'],ts=root['ts'],version='%d.%d'%(root['mj'],root['mn']),
                       named=root['nnamed'],ids=root['nid']), entries=entries),
          open('analysis/B-resource-tree.json','w'), indent=1)
