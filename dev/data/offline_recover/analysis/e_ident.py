import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
ident=re.compile(r'^[A-Za-z_][A-Za-z0-9_]*(?:::[A-Za-z_][A-Za-z0-9_]*)*$')
def camelwords(t):
    parts=re.split(r'::|_',t)
    w=[]
    for p in parts:
        w+=re.findall(r'[A-Z]+(?![a-z])|[A-Z][a-z0-9]*|[a-z0-9]+', p)
    return w
cand=[r for r in A if ident.match(r.text)]
def score(r):
    ws=camelwords(r.text)
    s=0
    if len(ws)>=2: s+=2
    if len(ws)>=3: s+=2
    if len(r.text)>=12: s+=1
    if len(r.text)>=20: s+=2
    if '::' in r.text: s+=1
    # penalise known third-party prefixes
    if re.match(r'(oo2|Ak|hb_|sqlite|dm[A-Z])', r.text): s-=1
    return s
THEMES={
 'movement': r'(?i)(move|mover|motion|walk|run|sprint|jump|gravity|crouch|slide|dash|velocity|vel_|accel|decel|friction|damping|air|ground|floor|step|slope|land|fall|strafe|boost|speed|impulse|momentum|knockback)',
 'camera': r'(?i)(camera|cam[A-Z_]|viewtarget|view_target|viewmodel|firstperson|thirdperson|fov|pitch|yaw|roll|zoom|screen|projection|perspective|ortho|aspect|nearclip|farclip|shake|sway|recoil|bob|crosshair|viewport)',
 'collision': r'(?i)(collid|collision|contact|sweep|raycast|ray_|convex|hull|polytope|capsule|sphere|aabb|broadphase|narrowphase|manifold|gjk|sat|simplex|fixture|trigger|overlap|penetrat|toi|solver|island|body|rigid|physics|physic)',
 'weapon': r'(?i)(weapon|gun|rifle|pistol|shotgun|melee|projectile|bullet|ammo|magazine|reload|fire|muzzle|hitscan|spread|recoil|damage|dmg|crit|headshot|armor|health|heal|shield|beam|grenade|rocket|splash)',
 'ability': r'(?i)(abilit|cooldown|charges|ultimate|ult_|buff|debuff|status_effect|casting|cast_|aura|passive|talent|perk|aura|empower|stun|slow|root|silence)',
 'replication': r'(?i)(replicat|network|net_|snapshot|delta|interp|predict|authorit|server|client|packet|message|rpc|session|lobby|matchmaking|match|bandwidth|latency|ping|tick|frame_?count|sequence|rollback|resim|commandframe|gamestate|gamestatesync)',
 'sound': r'(?i)(sound|audio|ak[a-z]|mix|bus|reverb|spatial|attenuat|voice|music|wav|wem|bank|emitter|listener|dsp|sample_rate|doppler|ambien|fade)',
 'render': r'(?i)(render|shader|draw|pipeline|texture|sampler|buffer|descriptor|heap|swapchain|present|viewport|scissor|blend|depth|stencil|raster|tile|mesh|vertex|pixel|command|queue|fence|barrier|binding|constant_buffer|shadow|deferred|forward|lighting|postprocess|tonemap|bloom|ssao|gi_|reflection|msaa|hdr|format|surface|encode|decode|upload|readback)',
 'ui': r'(?i)(ui_|gui|widget|panel|menu|button|slider|window|dialog|hud|layout|anchor|font|glyph|text|string_|localiz|tooltip|scroll|cursor|input|keybind|gamepad|mouse|keyboard|imgui|tween|anim)',
 'entity_component': r'(?i)(entit|component|object|actor|pawn|character|player|hero|team|spawn|prefab|archetype|scene|node|hierarch|attach|parent|child|proxy|handle|id_|_id$|index|slot|container|manager|system|registry|factory|pool)',
 'asset_streaming': r'(?i)(asset|stream|load|unload|package|package_|archive|casc|tact|bundle|resource|resourc|budget|resident|prefetch|async|io_|file|path|hash|guid|catalog|manifest|chunk|pak|mount)',
 'debug_console': r'(?i)(debug|draw|log|assert|verify|check|trace|profile|perf|stat_|stats|metric|telemetry|error|warn|dump|console|cvar|config|setting|option|dev_|cheat|test_|benchmark|timing|timer|histogram)',
}
groups={k:[] for k in THEMES}
for r in cand:
    for k,pat in THEMES.items():
        if re.search(pat, r.text):
            groups[k].append((score(r), r.rva, r.text))
tot=0
for k in THEMES:
    g=sorted(set(groups[k]), key=lambda x:(-x[0], x[1]))
    groups[k]=g
    tot+=len(g)
    print("%-18s n=%d"%(k,len(g)))
print("total tagged (multi-tag possible):", tot)
json.dump({k:[[s,hex(a),t] for s,a,t in v[:120]] for k,v in groups.items()}, open('e_ident.json','w'), indent=0)
