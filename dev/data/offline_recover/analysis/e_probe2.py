import sys,re,collections
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
ident=re.compile(r'^[A-Za-z_][A-Za-z0-9_]*(?:::[A-Za-z_][A-Za-z0-9_]*)*$')
idents=[r for r in A if ident.match(r.text)]
for kw in ['Camera','camera','Viewmodel','viewmodel','FirstPerson','firstPerson','pitch','yaw','Fov','fov','Zoom','zoom','Sway','sway','Bob','bob','Recoil','recoil','Spread','spread','Weapon','weapon','Ammo','Proj','Damage','Hero','Ultimate','Ability','Buff','Cooldown','Replication','replication','Net','Snapshot','Interp','Predict','Lobby','Match','Score','Player','Track','Signal']:
    m=[r for r in idents if kw in r.text]
    if m:
        print("\n-- %-14s n=%d :: %s"%(kw,len(m), "; ".join("%s@0x%x"%(r.text[:40],r.rva) for r in m[:10])))
