import csv,collections
rs=list(csv.DictReader(open(r'dev/data/mapscan/recovered_headers.csv')))
print('recovered',len(rs))
print('map_local',collections.Counter(r['map_local'] for r in rs))
print('actual chunk count',collections.Counter(r['chunks_in_manifest'] for r in rs))
print('actual local',collections.Counter(r['chunks_local'] for r in rs))
print('loader manifest',collections.Counter(r['loader_chunks_in_manifest'] for r in rs))
print('loader local',collections.Counter(r['loader_chunks_local'] for r in rs))
print('practice names',[r['name'] for r in rs if any(w in r['name'].lower() for w in ['practice','training','tutorial','range'])])
# map assets unique
print('unique map assets',len(set(r['map_asset'] for r in rs)))
