import csv,collections
rs=list(csv.DictReader(open(r'dev/data/mapscan/headers9f.csv')))
missing=[r for r in rs if r['present']=='false']
print('records',len(rs),'present',len(rs)-len(missing),'missing',len(missing))
print('map_local missing',collections.Counter(r['map_local'] for r in missing))
print('all_chunks',collections.Counter(int(r['all_chunks']) for r in missing))
print('all_chunks_local',collections.Counter(int(r['all_chunks_local']) for r in missing))
print('all_chunk_bytes min/max',min(int(r['all_chunk_bytes']) for r in missing),max(int(r['all_chunk_bytes']) for r in missing))
print('smallest 15:')
for r in sorted(missing,key=lambda x:int(x['all_chunk_bytes']))[:15]:
    print(r['guid'],r['size'],r['map_asset'],r['all_chunks_local'],r['all_chunks'],r['all_chunk_bytes'])
print('practice-like names in present:')
for r in rs:
    if any(w in r['name'].lower() for w in ['practice','training','tutorial','range']):
        print(r['guid'],r['name'],r['present'])
