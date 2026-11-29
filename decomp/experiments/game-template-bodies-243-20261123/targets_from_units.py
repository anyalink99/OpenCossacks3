import re,json,glob,os,sys
R=sys.argv[1]
U=f'decomp/recovered/pascal-game-template-bodies-{R}-20261123'; T=f'decomp/experiments/game-template-bodies-{R}-20261123/targets.json'
t=json.load(open(T))['targets']
for f in sorted(glob.glob(U+'/*.pas')):  # every unit of the round, companion units included
    unit=os.path.basename(f)[:-4]; text=open(f,encoding='latin-1').read()
    if '\nimplementation\n' not in text: continue
    iface,impl=text.split('\nimplementation\n',1)
    # a declaration list continued on the next line (`var dep_A, dep_B,` + newline + `dep_C: T;`) is one logical line
    iface=re.sub(r',[ \t]*\r?\n[ \t]*',', ',iface)
    impl=re.sub(r'(^var[^\n;]*),[ \t]*\r?\n[ \t]*',r'\1, ',impl,flags=re.M)
    # a type alias (`TName = TC<slot>;`) names the same class: the MAP uses the declared class name
    alias={a:b for a,b in re.findall(r'^[ \t]*(\w+)[ \t]*=[ \t]*(\w+)[ \t]*;',iface,re.M) if b.lower() not in ('class','interface','dispinterface','record','object')}
    for m in re.finditer(r'^(?:class )?(?:function|procedure|constructor|destructor)\s+(?:(\w+)\.)?(dep_([0-9A-F]{8}))\b',impl,re.M):
        cls=alias.get(m[1],m[1]) if m[1] else None
        t.setdefault(unit+'.'+(cls+'.' if cls else '')+m[2], int(m[3],16))
    # nested routines (indented, inside a parent): their MAP name is <unit>.<name>, without a class
    for m in re.finditer(r'^[ \t]+(?:function|procedure)\s+(dep_([0-9A-F]{8}))\b',impl,re.M):
        t.setdefault(unit+'.'+m[1], int(m[2],16))
    invar=False; depth=0
    for line in iface.split('\n'):
        s=line.strip(); low=s.lower()
        if re.match(r'^(type|const)\b',low): invar=False
        if re.match(r'^var\b',low): invar=True; s=s[3:].strip()
        if not invar: continue
        if re.search(r'=\s*(class|record|packed record|object)\b',low): depth+=1
        if depth==0:
            for grp in re.findall(r'(?:^|;)\s*((?:dep_[0-9A-F]{8}\s*,\s*)*dep_[0-9A-F]{8})\s*:',s):
                for nm in re.findall(r'dep_([0-9A-F]{8})',grp): t.setdefault(unit+'.dep_'+nm,int(nm,16))
        if depth and re.match(r'^end;',low): depth-=1
    # unit-level variables declared in the implementation section (`var dep_X[, dep_Y]: T;` at column 0)
    for m in re.finditer(r'^var[ \t]+((?:dep_[0-9A-F]{8}[ \t]*,[ \t]*)*dep_[0-9A-F]{8})[ \t]*:', impl, re.M):
        for nm in re.findall(r'dep_([0-9A-F]{8})', m[1]):
            t.setdefault(unit + '.dep_' + nm, int(nm, 16))
    # typed constants (`const dep_X: T = ...`, interface or implementation): MAP name <unit>.dep_X
    for m in re.finditer(r'^[ \t]*(?:const[ \t]+)?(dep_([0-9A-F]{8}))[ \t]*:(?!=)[^;=\n]*=(?!=)',text,re.M):
        t.setdefault(unit+'.'+m[1], int(m[2],16))
open(T,'wb').write((json.dumps(dict(targets=dict(sorted(t.items()))),indent=2,sort_keys=True)+'\n').encode())
