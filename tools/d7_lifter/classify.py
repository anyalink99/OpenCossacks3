"""Group probe DBG dumps (compiled vs native disassembly) by the first differing instruction.

    DBG=KEY,... probe.py X.json > log; python classify.py log [N]
"""
import re,collections,sys,json
L=open(sys.argv[1],encoding='utf-8',errors='replace').read().split('\n')
c=collections.Counter(); ex={}
for i,l in enumerate(L):
    if l.startswith('== ') and i+2<len(L) and L[i+1].startswith(' C:'):
        C=[x.strip() for x in L[i+1][4:].split(' ; ')]; N=[x.strip() for x in L[i+2][4:].split(' ; ')]
        norm=lambda s: re.sub(r'0x[0-9a-f]{5,}','J',s)
        k=next((j for j,(a,b) in enumerate(zip(C,N)) if norm(a)!=norm(b)),None)
        key='prefix' if k is None else norm(C[k])+'  ||  '+norm(N[k])
        c[key]+=1; ex.setdefault(key,[]).append(l.split()[1])
for k,v in c.most_common(int(sys.argv[2]) if len(sys.argv)>2 else 20): print(v,k,ex[k][:3])
