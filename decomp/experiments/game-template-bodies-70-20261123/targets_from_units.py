# Round 70 targets: every declared dep_<VA> routine and global variable of the round's units, as probe.py binds
# every MAP symbol `<unit>[.<class>].dep_<VA>` (pack.py's regex only knows T[VWDPM]<8 hex> class names).
import re,json,glob,os
U='decomp/recovered/pascal-game-template-bodies-70-20261123'; T='decomp/experiments/game-template-bodies-70-20261123/targets.json'
t=json.load(open(T))['targets']
for f in sorted(glob.glob(U+'/G*.pas')):
    unit=os.path.basename(f)[:-4]; text=open(f,encoding='latin-1').read()
    if '\nimplementation\n' not in text: continue
    iface,impl=text.split('\nimplementation\n',1)
    for m in re.finditer(r'^(?:class )?(?:function|procedure|constructor|destructor) (?:(\w+)\.)?(dep_([0-9A-F]{8}))\b',impl,re.M):
        t.setdefault(unit+'.'+(m[1]+'.' if m[1] else '')+m[2], int(m[3],16))
    invar=False; depth=0
    for line in iface.split('\n'):
        s=line.strip(); low=s.lower()
        if re.match(r'^(type|const)\b',low): invar=False
        if re.match(r'^var\b',low): invar=True; s=s[3:].strip()
        if not invar: continue
        if re.search(r'=\s*(class|record|packed record|object)\b',low): depth+=1
        if depth==0:
            m=re.match(r'^((?:dep_[0-9A-F]{8}\s*,\s*)*dep_[0-9A-F]{8})\s*:',s)
            if m:
                for nm in re.findall(r'dep_([0-9A-F]{8})',m[1]): t.setdefault(unit+'.dep_'+nm,int(nm,16))
        if depth and re.match(r'^end;',low): depth-=1
open(T,'wb').write((json.dumps(dict(targets=dict(sorted(t.items()))),indent=2,sort_keys=True)+'\n').encode())
