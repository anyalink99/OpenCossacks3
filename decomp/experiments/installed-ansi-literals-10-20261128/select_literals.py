"""Select the cases of this batch: string objects read by installed Pascal bodies that are still opaque.

Usage (repository root, before installation): python decomp/experiments/installed-ansi-literals-10-20261128/select_literals.py INVENTORY_DIR
INVENTORY_DIR is a fresh physical inventory of the installed tree (native-index-audit-20261116/physical/inventory.py).
"""
import json,sys,re,bisect
from hashlib import sha256
sys.path.insert(0,'decomp/experiments/installed-ansi-literals-20261124')
from physical import record, expressions, OPAQUE, prior_manifest
REC='decomp/recovered/'
read=lambda p: open(p,'rb').read()
m=json.loads(read(REC+'project.json'))
blob=read('decomp/game/cossacks.exe')
ledger={q['va']:q for q in json.loads(read('recovery/accepted.json'))['functions']}
gen1={c['va'] for c in json.loads(read('decomp/experiments/installed-ansi-literals-20261124/cases.json'))}
chunks=sorted(m['chunks'],key=lambda c:c['va']); cst=[c['va'] for c in chunks]
def chunk_of(va):
    i=bisect.bisect_right(cst,va)-1
    return chunks[i] if i>=0 and chunks[i]['va']<=va<chunks[i]['va']+chunks[i]['size'] else None
spans={}
def opaque_ok(c,local,size):
    if c['source'] not in spans:
        try: asm=read(REC+c['source'])
        except Exception: spans[c['source']]=[]; return False
        spans[c['source']]=[(int(a,16),int(a,16)+int(n,16)) for a,b,n in OPAQUE.findall(asm)]
    taken=[(f['offset'],f['offset']+f['size']) for f in c.get('source_strings',[])]
    return any(lo<=local and local+size<=hi for lo,hi in spans[c['source']]) and not any(a<local+size and local<b for a,b in taken)
proofs={}; exprs={}
cases={}
stats=dict(patches=0,nolit=0,owned=0,noexpr=0,nochunk=0)
for L in m['pascal_layers']:
    mod=L.get('module')
    for f in L['functions']:
        lp=f.get('link_proof') or {}
        for p in lp.get('patches',[]):
            if p.get('width')!=4 or p.get('relative'): continue
            ev=p.get('evidence','')
            if ev!='pinned_symbol_binding' and not ev.startswith('immortal_ansi_string_'): continue
            nt=p.get('native_target'); va=nt-8 if nt else None
            if va is None or va in gen1 or va in cases: continue
            off=va-0x400000  # image base; file offset computed via chunk
            c=chunk_of(va)
            if not c: stats['nochunk']+=1; continue
            hdr=blob[c['file_offset']+va-c['va']:c['file_offset']+va-c['va']+8]
            if len(hdr)<8 or int.from_bytes(hdr[:4],'little',signed=True)!=-1: continue
            n=int.from_bytes(hdr[4:],'little'); size=8+n+1
            text=blob[c['file_offset']+va-c['va']+8:c['file_offset']+va-c['va']+8+n]
            sha=sha256(record(text)).hexdigest()
            stats['patches']+=1
            if ev=='pinned_symbol_binding':
                pp='decomp/experiments/'+mod+'/proof.json'
                if pp not in proofs:
                    try: P=json.loads(read(pp)); proofs[pp]={(s['compiled_va'],s['native_va']):s['record_sha256'] for s in P.get('literal_bindings',[])}
                    except Exception: proofs[pp]={}
                if proofs[pp].get((p['compiled_target'],nt))!=sha or pp not in ledger.get(f['va'],{}).get('proof_sources',[]): stats['nolit']+=1; continue
                kind='compiled_binding'
            else:
                dep=p.get('dependency',{})
                if dep.get('sha256')!=sha or dep.get('size')!=size: continue
                kind='immortal'
            if not opaque_ok(c,va-c['va'],size): stats['owned']+=1; continue
            src=[s for s in L['sources'] if s['path'].endswith('.pas')]
            hit=None
            for s in src:
                if s['path'] not in exprs:
                    try: exprs[s['path']]={sha256(record(t)).hexdigest() for t in expressions(read(REC+s['path'])) if t and t.isascii()}
                    except Exception: exprs[s['path']]=set()
                if sha in exprs[s['path']]: hit=s; break
            if not hit or not text.isascii() or size<10: stats['noexpr']+=1; continue
            cases[va]=dict(va=va,size=size,source=hit['path'],source_sha256=hit['sha256'],body=f['va'],field=p['offset'],
                           compiled=p['compiled_target'],kind=kind,module=mod,chunk=c['source'],record_sha256=sha)
out=sorted(cases.values(),key=lambda c:c['va'])
ok=[];end=0
for c in out:
    if c['va']>=end: ok.append(c); end=c['va']+c['size']
print(stats)
import csv
un=[]
for r in csv.DictReader(open(sys.argv[1]+'/physical-ranges.csv')):
    if r['source_availability']=='no_accepted_pascal' and r['va_start']:
        a=int(r['va_start'],16); un.append((a,a+int(r['bytes'])))
un.sort(); ust=[a for a,b in un]
def free(a,b):
    i=bisect.bisect_right(ust,a)-1
    return i>=0 and un[i][1]>=b
bad={c['source'] for c in m['chunks'] if c.get('source_string_proof')}
ok=[c for c in ok if free(c['va'],c['va']+c['size']) and c['chunk'] not in bad]
print(len(ok),sum(c['size'] for c in ok),len({c['chunk'] for c in ok}))
open('decomp/experiments/installed-ansi-literals-10-20261128/cases.json','w',newline='\n').write(json.dumps(ok,indent=1)+'\n')
