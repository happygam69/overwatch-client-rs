import csv,collections
rs=[r for r in csv.DictReader(open(r'dev/data/mapscan/headers9f.csv')) if r['present']=='true']
print('present',len(rs))
print('all local',collections.Counter(r['all_chunks_local'] for r in rs))
print('map local',collections.Counter(r['map_local'] for r in rs))
print('loader manifest',collections.Counter(r['chunks_in_manifest'] for r in rs))
