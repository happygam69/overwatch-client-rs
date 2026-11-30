import sys,re,collections
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
ident=re.compile(r'^[A-Za-z_][A-Za-z0-9_]*(?:::[A-Za-z_][A-Za-z0-9_]*)*$')
idents=[r for r in A if ident.match(r.text)]
print("pure-identifier strings:", len(idents))
for kw in ['gravity','jump','crouch','slide','dash','walk','velocity','vel_','speed','accel','friction','strafe','bhop','aircontrol','movement','Move','Camera','cam_','collision','Collide','trace','shape','capsule','sphere','raycast','weapon','Weapon','projectile','damage','Damage','ability','Ability','cooldown','reload','ammo','spread','recoil','hitbox','Hitbox','replicat','Replicat','snapshot','tick','Tick','netcode','prediction','entity','Entity','Component','component','streaming','Stream','budget','Budget','LOD','lod','skeleton','bone','anim','Anim','audio','sound','Sound','mixer','bus','reverb','shader','Shader','material','texture','Texture','pass','framebuffer','descriptor','command','queue','swapchain','hud','HUD','widget','Widget','panel','menu','console','cvar','CVar','convar','config','Config','log','Log','assert','Assert','debug','Debug','profile','Profile','perf']:
    m=[r for r in idents if kw in r.text]
    if m:
        print("\n-- kw %-12s n=%d"%(kw,len(m)))
        for r in m[:8]: print("     0x%-8x %s"%(r.rva,r.text[:110]))
