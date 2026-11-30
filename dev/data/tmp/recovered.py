import csv,re
raw=open(r'dev/data/scan9f_support.txt','rb').read(); text=raw.decode('utf-16' if raw[:2]==b'\xff\xfe' else 'utf-8',errors='ignore')
ms=set(re.findall(r'^MATCH .*?guid (0x[0-9a-f]{16})',text,re.M))
rows={r['guid']:r for r in csv.DictReader(open(r'dev/data/mapscan/found_headers.csv'))}
rec=[rows[g] for g in sorted(ms) if g in rows and rows[g]['indexed']=='false']
print('recovered unindexed',len(rec))
out=open(r'dev/data/mapscan/recovered_headers.csv','w',newline='')
w=csv.writer(out); w.writerow(['guid','name','map_asset','map_local','display_name','chunks_in_manifest','chunks_local','chunk_bytes','chunk_guids','loader_chunks_in_manifest','loader_chunks_local'])
for r in rec:
    w.writerow([r['guid'],r['name'].replace('\\\\','\\'),r['map_asset'],r['map_local'],r['display_name'],r['map_all_chunks'],r['map_all_chunks_local'],r['map_all_chunk_bytes'],r['map_chunk_guids'],r['loader_chunks_in_manifest'],r['loader_chunks_local']])
out.close()
for r in rec:
    print(r['guid'], r['map_asset'], r['map_all_chunks_local']+'/'+r['map_all_chunks'], r['map_all_chunk_bytes'], r['name'].replace('\\\\','\\'))
