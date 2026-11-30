"""Static renders of the relationship maps (PNG) for the report."""
import json, math, collections, csv
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
import networkx as nx

PAL = {'engine/CRT (no literals)':'#8a8f98','engine (mixed literals)':'#a8b0bd','Wwise':'#e4572e',
 'Enlighten':'#f4a259','Oodle':'#8cb369','protobuf/Jam':'#5b8e7d','Battle.net':'#3f88c5','SQLite':'#7b6cf6',
 'D3D/DXGI':'#d1495b','NGX/DLSS':'#76b041','AMD AGS':'#af3800','XeSS':'#2a9d8f','Domino physics':'#c46b02',
 'telemetry/crash':'#9d4edd','ImGui':'#00a8e8','CASC/content':'#ffd166','curl/OpenSSL':'#6d9dc5',
 'Steam':'#4f5d75','Statescript':'#ef476f','replay':'#118ab2'}
BG='#11141a'
def short(f): return f.replace('engine/CRT (no literals)','engine').replace('engine (mixed literals)','engine*').split(' ')[0]

d=json.load(open('analysis/graph/bins.json')); N=d['nodes']; E=d['edges']
n=len(N); idx={nd['id']:i for i,nd in enumerate(N)}
M=np.zeros((n,n))
for e in E: M[idx[e['s']],idx[e['t']]]+=e['w']
M=M+M.T
fig,ax=plt.subplots(figsize=(13,12),dpi=170); fig.patch.set_facecolor(BG); ax.set_facecolor(BG)
im=ax.imshow(np.log10(M+1),cmap='magma',interpolation='nearest')
labels=['%s %s'%(nd['lo'][:4], short(nd['family'])) for nd in N]
ax.set_xticks(range(n)); ax.set_xticklabels(labels,rotation=90,fontsize=4.8)
ax.set_yticks(range(n)); ax.set_yticklabels(labels,fontsize=4.8)
for t,nd in zip(ax.get_xticklabels(),N): t.set_color(PAL.get(nd['family'],'#8a8f98'))
for t,nd in zip(ax.get_yticklabels(),N): t.set_color(PAL.get(nd['family'],'#8a8f98'))
ax.set_title('direct-call adjacency of .text — 63 slices of 768 KiB in address order, log10(calls)',
             color='#dfe3ea',fontsize=12,pad=12)
cb=fig.colorbar(im,ax=ax,fraction=0.03,pad=0.02); cb.ax.tick_params(colors='#9aa4b2',labelsize=8)
fig.tight_layout(); fig.savefig('analysis/graph/architecture-heatmap.png',facecolor=BG)

keepn={nd['id'] for nd in N if nd['degree']>=2500}
G=nx.Graph()
for e in E:
    if e['s'] in keepn and e['t'] in keepn and e['w']>=120: G.add_edge(e['s'],e['t'],weight=e['w'])
pos=nx.spring_layout(G,seed=11,weight='weight',k=1.6/math.sqrt(G.number_of_nodes()),iterations=900)
reg={nd['id']:nd for nd in N}
fig,ax=plt.subplots(figsize=(15,10.5),dpi=170); fig.patch.set_facecolor(BG); ax.set_facecolor(BG); ax.axis('off')
maxw=max(dd['weight'] for _,_,dd in G.edges(data=True))
for u,v,dd in G.edges(data=True):
    t=math.log1p(dd['weight'])/math.log1p(maxw)
    ax.plot([pos[u][0],pos[v][0]],[pos[u][1],pos[v][1]],color=(0.78,0.83,0.9,0.06+0.5*t),lw=0.4+6*t,zorder=1,solid_capstyle='round')
for nd in G.nodes:
    r=reg[nd]; x,y=pos[nd]
    ax.scatter([x],[y],s=(0.010+0.055*math.sqrt(r['degree']/90000))*30000,color=PAL.get(r['family'],'#8a8f98'),
               zorder=3,edgecolors=BG,linewidths=1.2)
    ax.text(x,y-0.055,r['lo'],fontsize=7.2,color='#e7ecf3',ha='center',va='top',zorder=4,fontweight='bold')
    ax.text(x,y-0.093,short(r['family']),fontsize=6.4,color='#aab4c2',ha='center',va='top',zorder=4)
ax.set_title('call backbone — the %d busiest slices and every edge ≥120 direct calls between them' % G.number_of_nodes(),
             color='#dfe3ea',fontsize=12.5,pad=8)
ax.text(0.01,0.02,'node size ~ calls involving the slice · width ~ log(calls) · colour = dominant subsystem literal in the slice · engine* = mixed literals',
        transform=ax.transAxes,color='#6f7a8a',fontsize=9)
fig.savefig('analysis/graph/architecture-backbone.png',facecolor=BG,bbox_inches='tight')
print('regenerated both PNGs; backbone nodes',G.number_of_nodes(),'edges',G.number_of_edges())
