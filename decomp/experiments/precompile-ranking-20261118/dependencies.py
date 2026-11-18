"""Preview external operands from archived VCL probes and evidence at the selected Git snapshot."""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import PurePosixPath
import re

from snapshot import Snapshot, blob, checked, datasets, decision, git, obj, selector, sha


def aligned_refs(compiled, native):
    """Match by encoded operand location; preserve one-sided and incompatible records."""
    def group(refs):
        result = defaultdict(list)
        for ref in refs:
            result[ref['offset']].append(ref)
        return result
    left, right = group(compiled), group(native)
    for offset in sorted(left.keys() | right.keys()):
        a,b = left[offset],right[offset]
        if len(a)==len(b)==1 and (a[0]['kind'],a[0]['operand_width'])==(b[0]['kind'],b[0]['operand_width']):
            yield offset, a[0], b[0], None
        else:
            yield offset, None, None, dict(compiled=a,native=b)


class Evidence:
    def __init__(self, snap, pe=None):
        self.snap = snap
        self.directory = snap.path.rsplit('/',1)[0]
        self.proof = self.directory+'/proof.json'
        self.inputs = {snap.path:snap.archive_digest}
        self.pairs = []
        self.calls = defaultdict(list)
        self.idr = defaultdict(set)
        self.source_cache = {}
        self.owners = {r['va']:r for r in snap.local['functions']}
        self.inputs['decomp/game/cossacks.exe'] = snap.local['binary_sha256']
        self.pe = pe if pe is not None else selector.x.old.load_pe(snap.image)
        official = json.loads(self.load(self.proof))
        checked(official['pins']['binary_sha256']==snap.local['binary_sha256'],'Carrier target differs')
        self.sources = official['sources']
        self.map_path = self.directory+'/native-idr-evidence.map'
        for name,va in re.findall(rb'\s(\S+)_([0-9A-Fa-f]{8})\s*$',self.load(self.map_path),re.M):
            self.idr[int(va,16)].add(name.decode('latin1'))
        for i,r in enumerate(official['native_boundaries']):
            link = f'{self.proof}#/native_boundaries/{i}'
            name = r.get('symbol') or r.get('native_class',{}).get('name')
            if not name:
                continue
            if 'va' in r and r.get('kind') in {'existing_pinned_RTL_catalog','historical_explicit_ABI',
                    'complete6byte_import_thunk_identity','unique_complete6byte_import_thunk_identity',
                    'frozen_proven_source_boundary','named_class_virtual_slot'}:
                self.calls[r['va']].append((name,link))
            for ck,nk,width,label in [
                    ('compiled_va','native_va',r.get('size') or r.get('width') or 1,name),
                    ('compiled_cell','native_cell',4,name+'.cell'),
                    ('compiled_data','native_data',r.get('width',1),name),
                    ('rebuilt','native',r.get('size',1),name)]:
                if isinstance(r.get(ck),int) and isinstance(r.get(nk),int) and isinstance(width,int):
                    self.pairs.append((r[ck],r[nk],max(1,width),label,link))
        self.installed_pairs()

    def load(self, path):
        data = blob(self.snap.head,path)
        self.inputs[path] = sha(data)
        return data

    def installed_pairs(self):
        prefix = 'decomp/recovered/'
        manifest = prefix+'project-manifest.json'
        if not git('ls-tree',self.snap.head,manifest).strip():
            return  # Older snapshots still have the native ledger and the archived VCL boundaries.
        carrier = PurePosixPath(next(iter(self.sources))).parts[0]
        layers = []
        for ref in json.loads(self.load(manifest))['pascal_layers']:
            if ref['path'].endswith('-'+carrier+'.json'):
                path = prefix+ref['path']
                data = self.load(path)
                checked(sha(data)==ref['sha256'],'Installed layer digest mismatch')
                layers.append((path,json.loads(data)))
        seed = next((l for _,l in layers if l.get('module')==self.directory.rsplit('/',1)[1]),None)
        if seed is None:
            return
        def config(layer):
            return {k:v for k,v in layer.items() if k not in {'claim','module','functions'}}
        for path,layer in layers:
            if config(layer)!=config(seed):
                continue
            for i,f in enumerate(layer['functions']):
                if f['va'] not in self.owners:
                    continue
                for j,p in enumerate(f['link_proof'].get('patches',[])):
                    if p['evidence']=='pinned_symbol_binding' or p['evidence'].startswith('typed_symbol_span_'):
                        self.pairs.append((p['compiled_target'],p['native_target'],1,None,
                                           f'{path}#/functions/{i}/link_proof/patches/{j}'))

    def source(self, symbol):
        unit, _, method = symbol.partition('.')
        key = next((p for p in self.sources if PurePosixPath(p).name.lower()==(unit+'.pas').lower()),None)
        if key is None:
            return '', '', None
        path = 'decomp/recovered/'+key
        if key not in self.source_cache:
            raw = self.load(path)
            checked(sha(raw)==self.sources[key],'Pascal source differs from archived carrier: '+key)
            self.source_cache[key] = raw.decode('latin1')
        text = self.source_cache[key]
        impl = re.split(r'(?im)^implementation\s*$',text)[-1]
        heads = list(re.finditer(r'(?im)^\s*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)',impl))
        parts = [impl[h.start():heads[i+1].start() if i+1<len(heads) else None]
                 for i,h in enumerate(heads) if h[1].lower()==method.lower()]
        return text, parts[0] if len(parts)==1 else '', path

    def source_hints(self, row, hit):
        text, body, path = self.source(row['symbol'])
        hints = defaultdict(list)
        if not body:
            return hints
        # Limit parsing to explicitly supported source forms, with comments removed.
        body = re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|(?m://[^\r\n]*)',' ',body)
        targets = {f['target'] for f in hit.get('refs',[]) if f['kind']=='image_immediate'}
        def add_literal(data,label):
            for t in targets:
                try:
                    content = selector.x.old.image_bytes(self.pe,t,len(data))
                except ValueError:
                    continue
                if content==data:
                    hints[t].append(dict(name=label,kind='source_bytes_match',size=len(data),source=path))
        colors = dict(re.findall(r'(?im)^\s*(\w+)\s*=\s*TColor\(\$([\da-f]+)\);',text))
        for name,last,items in re.findall(r'(?is)\b(\w+):\s*array\s*\[0\.\.(\d+)\]\s*of\s+TColor\s*=\s*\(([^()]*)\);',body):
            keys = [k.strip() for k in items.split(',')]
            if len(keys)==int(last)+1 and all(k in colors for k in keys):
                add_literal(b''.join(int(colors[k],16).to_bytes(4,'little') for k in keys),name)
        for lhs,literal in re.findall(r"(\w+(?:\.\w+)*)\s*:=\s*'((?:''|[^'\r\n])*)'\s*;",body):
            raw = literal.replace("''","'").encode('latin1')
            if 0<len(raw)<=255:
                add_literal(bytes([len(raw)])+raw,lhs+' shortstring')
        try:
            instructions = selector.x.old.decode(selector.x.old.image_bytes(self.pe,hit['va'],row['size']),hit['va'])
        except ValueError:
            return hints
        native_imports = {q.address:q.name.decode() for d in self.pe.DIRECTORY_ENTRY_IMPORT for q in d.imports if q.name}
        for call,store in zip(instructions,instructions[1:]):
            if call.bytes[:1]!=b'\xe8' or store.bytes[:1]!=b'\xa3' or store.size!=5:
                continue
            if selector.x.old.relocation_types(self.pe).get(store.address+1)!=3:
                continue
            target = call.operands[0].imm & 0xffffffff
            callee = {n.split('.')[-1] for n in self.idr[target]}
            callee.update(n.split('.')[-1] for n,_ in self.calls[target])
            if selector.x.old.relocation_types(self.pe).get(target+2)==3:
                thunk = selector.x.old.image_bytes(self.pe,target,6)
                if thunk[:2]==b'\xff\x25':
                    name = native_imports.get(int.from_bytes(thunk[2:],'little'))
                    if name:
                        callee.add(name)
            for lhs,rhs in re.findall(r'(\w+(?:\.\w+)*)\s*:=\s*(?:\w+\.)?(\w+)\s*\(',body):
                if rhs.lower() in {n.lower() for n in callee}:
                    t = int.from_bytes(store.bytes[1:],'little')
                    hints[t].append(dict(name=lhs,kind='named_call_result_store',callee=rhs,
                                         instruction_va=store.address,source=path))
        return hints

    def describe(self, group):
        candidates = []
        shared = defaultdict(list)
        for c in group['candidates']:
            for origin in c['evidence']:
                path, index = origin.rsplit('#/',1)
                checked(path==self.snap.path,'Unexpected archive pointer')
                r = self.snap.rows[int(index)]
                hit, = r['hits']
                checked((r['symbol'],hit['va'],r['size'])==(c['symbol'],c['va'],c['size']),
                        'Archived candidate differs from selection')
                candidates.append((r,hit,origin))
                for target,hints in self.source_hints(r,hit).items():
                    for hint in hints:
                        if hint not in shared[target]:
                            shared[target].append(hint)
        bodies = []
        remaining = {}
        for r,hit,origin in candidates:
            deps = {}
            gaps = []
            for off,a,b,gap in aligned_refs(r.get('refs',[]),hit.get('refs',[])):
                if gap is not None:
                    gaps.append(dict(offset=off,**gap))
                    continue
                ca,na,kind = a['target'],b['target'],b['kind']
                key=(ca,na,kind)
                if key not in deps:
                    # This compares target addresses only. Encoded operand width does
                    # not prove the access width, object extent or native ownership.
                    pairs = [(label,link,na-n) for c,n,size,label,link in self.pairs
                             if 0<=na-n<size and ca-c==na-n]
                    conflicts = sorted({link for c,n,size,label,link in self.pairs
                                        if 0<=ca-c<size and na-n!=ca-c})
                    calls = self.calls[na] if kind in ('direct_call','image_immediate','direct_jump') else []
                    owner = self.owners.get(na) if kind in ('direct_call','image_immediate','direct_jump') else None
                    names = sorted({name for name,_,_ in pairs if name} | {name for name,_ in calls} | self.idr[na])
                    hints = shared.get(na,[])
                    labels = {name for name,_,_ in pairs if name}
                    different_hints = len({h['name'].lower() for h in hints})>1
                    status = ('ambiguous' if conflicts or len(labels)>1 or different_hints else 'recorded_pair' if pairs else
                              'native_only' if calls or owner else 'candidate' if hints or names else 'unresolved')
                    deps[key]=dict(compiled_target=ca,native_target=na,kind=kind,names=names,status=status,
                        first_refusal=(na==group['storage_va']),sites=[],source_hints=hints,
                        pair_evidence=[dict(label=n,origin=p,interior_offset=i) for n,p,i in pairs],
                        conflicting_evidence=conflicts,
                        native_evidence=[p for _,p in calls]+(owner['proof_sources'] if owner else []),
                        idr_map=self.map_path if self.idr[na] else None)
                deps[key]['sites'].append(dict(offset=off,width=b['operand_width']))
            for key,d in deps.items():
                if d['status']=='recorded_pair':
                    continue
                item = remaining.setdefault(key,dict(compiled_target=d['compiled_target'],native_target=d['native_target'],
                    kind=d['kind'],status=d['status'],first_refusal=d['first_refusal'],
                    names=sorted(set(d['names']) | {h['name'] for h in d['source_hints']}),consumers=[]))
                if r['symbol'] not in item['consumers']:
                    item['consumers'].append(r['symbol'])
            bodies.append(dict(symbol=r['symbol'],va=hit['va'],archive_row=origin,dependencies=list(deps.values()),
                by_status=dict(Counter(d['status'] for d in deps.values())),unmatched_sites=gaps))
        return dict(storage_va=group['storage_va'],rank=group.get('rank'),candidate_bodies=len(group['candidates']),
                    candidate_bytes=sum(c['size'] for c in group['candidates']),bodies=bodies,remaining=sorted(remaining.values(),
                    key=lambda d:(not d['first_refusal'],-len(d['consumers']),d['native_target'],d['kind'])))


def archived_group(snap, address):
    candidates = {}
    for i,r in enumerate(snap.rows):
        m = selector.REFUSAL.fullmatch(r.get('error',''))
        if m and m[3]=='image_memory' and int(m[2],16)==address and len(r['hits'])==1:
            hit = r['hits'][0]
            if any(f['kind']=='image_memory' and f['target']==address for f in hit.get('refs',[])):
                c = candidates.setdefault((hit['va'],r['symbol'],r['size']),
                        dict(symbol=r['symbol'],va=hit['va'],size=r['size'],evidence=[]))
                c['evidence'].append(f'{snap.path}#/{i}')
    checked(candidates,'No single-hit archived candidates at this address')
    return dict(storage_va=address,candidates=list(candidates.values()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--snapshot',default='current',choices=['current',*[d['label'] for d in datasets()]])
    parser.add_argument('--storage',type=lambda s:int(s,0),help='Inspect a historical refusal group, including occupied owners')
    parser.add_argument('--limit',type=int,default=1,help='Number of free ranked groups when --storage is omitted')
    parser.add_argument('--json',action='store_true',help='Include both addresses, operand sites, sources and evidence pointers')
    args = parser.parse_args()
    if args.limit<1:
        parser.error('limit must be positive')
    snap = Snapshot(decision(args.snapshot))
    groups = snap.ranking()[:args.limit] if args.storage is None else [archived_group(snap,args.storage)]
    evidence = Evidence(snap)
    results = [evidence.describe(g) for g in groups]
    if args.json:
        print(json.dumps(dict(snapshot=snap.selection,groups=results,input_sha256=evidence.inputs),indent=2))
        return
    print(f"{args.snapshot} {snap.head[:12]} | {len(groups)} groups")
    for group in results:
        print(f"0x{group['storage_va']:08X} | {group['candidate_bodies']} bodies, {group['candidate_bytes']} forecast bytes"
              f" | {len(group['remaining'])} open target pairs")
        for row in group['remaining']:
            names = ', '.join(row['names']) or '?'
            print(f"  0x{row['native_target']:08X} {row['status']:12} {names} | {', '.join(row['consumers'])}")
        for row in group['bodies']:
            known = [d for d in row['dependencies'] if d['status']=='recorded_pair']
            names = sorted({name for d in known for name in (d['names'] or [hex(d['native_target'])])})
            print(f"  {row['symbol']} | recorded pairs {len(known)} ({', '.join(names)}) | unmatched sites {len(row['unmatched_sites'])}")


if __name__=='__main__':
    main()
