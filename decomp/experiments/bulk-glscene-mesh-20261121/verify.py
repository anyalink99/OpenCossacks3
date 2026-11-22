"""Verify and install a batch of complete, independently named Delphi routines."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from datetime import datetime
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
from time import perf_counter
from uuid import uuid4

ROOT=Path.cwd()
D=ROOT/'decomp'
P=D/'recovered'
HERE=Path(__file__).resolve().parent
VERIFIER=Path(__file__).resolve().read_bytes()
EXPERIMENTS=D/'experiments'
RTL=EXPERIMENTS/'fast-rtl-123'
IDR=EXPERIMENTS/'ui-synedit-20261116c/native-identities.map'
META=D/'reference/delphi_metadata.json'
CAT=D/'reference/library_matches.json'
sys.path.insert(0,str(D/'toolchain/c3'))
sys.path.insert(0,str(EXPERIMENTS/'shared-batch-proof-20261118'))

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    obj=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj

old=load('_local_delphi_bulk_rtl',RTL/'build.py')
from address_link import (LinkFailure, address_fields, decode, image_bytes, prove_body,
                          relocation_types, replay_link, sha)
from call_bindings import import_thunks
from graph_link import code_symbols
from library_batch import map_entries
from recovery_seh import runtime_bindings

FINALLY=0x404D1C
CLEAN=re.compile(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",re.S)
DECL=re.compile(r'(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)')
MAP_LABEL=re.compile(r'^\s*0001:[0-9a-f]+\s+(\S+)_([0-9a-f]{8})\s*$', re.I|re.M)


def read(path):
    return json.loads(path.read_bytes())


def encoded(obj):
    return (json.dumps(obj,indent=2,sort_keys=True)+'\n').encode()


def normalize(name):
    parts=name.lower().split('.')
    if parts[0].startswith('osw'):parts[0]='gl'+parts[0][3:]
    return '.'.join('tgl'+part[4:] if part.startswith('tosw') else part for part in parts)


def inputs(path):
    reference=RTL/'inputs-sha256.json'
    pins=read(reference)
    for name,digest in pins.items():
        assert sha((D/name).read_bytes())==digest,name
    extra=[reference,IDR,META,CAT,Path(__file__).resolve(),path,
           EXPERIMENTS/'shared-batch-proof-20261118/call_bindings.py']
    return {**pins, **{x.relative_to(D).as_posix():sha(x.read_bytes()) for x in extra}}


def compile_sources(home,seed,manifest):
    cfg=old.settings(manifest)
    for key in ('source_directory','entry_point','output_image'):
        cfg[key]=seed[key]
    for key in ('unit_directories','unit_search_policy'):
        if key in seed:cfg[key]=seed[key]
    for key in ('compiler_sha256','compiler_profile','libraries','compiler_support'):
        expected=seed[key]
        if isinstance(expected,list):
            assert all(a['sha256']==b['sha256'] and Path(a['path'])==P/b['path']
                       for a,b in zip(cfg[key],expected)) and len(cfg[key])==len(expected)
        else:
            assert cfg[key]==expected
    for row in seed['sources']:
        dest=home/row['path']
        dest.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(P/row['path'],dest)
        assert sha(dest.read_bytes())==row['sha256']
    started=perf_counter()
    c=old.base.carrier_compile.compile_carrier(home,cfg)
    mp=home/cfg['source_directory']/'build'/Path(cfg['entry_point']).with_suffix('.map')
    return c,mp.read_text(encoding='latin1'),perf_counter()-started


def free_ranges(spec,manifest,ledger,claims,replay):
    accepted=[tuple(span) for row in ledger['functions']
              if not replay or spec['receipt'] not in row['proof_sources'] for span in row['ranges']]
    installed=[(row['va'],row['va']+row['size']) for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if not replay or layer.get('module')!=spec['module'] for row in layer['functions']]
    active=[tuple(span) for c in claims if c['status'] in ('active','publishing')
            for target in c['targets'] for span in target['ranges']]
    spans=[]
    for lo,hi in sorted([*accepted,*installed,*active]):
        if spans and lo<=spans[-1][1]:spans[-1]=(spans[-1][0],max(spans[-1][1],hi))
        else:spans.append((lo,hi))
    ends=[hi for _,hi in spans]
    return lambda a,b:(pos:=bisect_right(ends,a))==len(spans) or b<=spans[pos][0]


def source_ownership(path, symbol, source_lines):
    text=CLEAN.sub(lambda m:'\n'*m[0].count('\n'),(P/path).read_text(encoding='latin1'))
    implementation=re.search(r'^\s*implementation\b',text,re.I|re.M)
    if not implementation:raise LinkFailure('source_without_implementation')
    heads=list(DECL.finditer(text,implementation.end()))
    want=symbol.partition('.')[2].lower()
    matched,stack=[],[]
    for i,head in enumerate(heads):
        level=len(head[1].expandtabs(4))
        while stack and level<=stack[-1][0]:stack.pop()
        parent=stack[-1][1]+'.' if stack and level>0 else ''
        name=parent+head[2]
        stack.append((level,name))
        if name.lower()!=want:continue
        end=next((h.start() for h in heads[i+1:] if len(h[1].expandtabs(4))<=level),len(text))
        lo=text.count('\n',0,head.start())+1
        hi=text.count('\n',0,end)
        if not source_lines or not all(lo<=line<=hi for line in source_lines):continue
        body=text[head.end():end]
        if re.search(r'\b(?:asm|assembler|external|forward)\b',body,re.I):continue
        if not re.search(r'\bbegin\b',body,re.I):continue
        if re.search(r'\bbegin\s*(?:(?:Result\s*:=\s*(?:nil|0|False|\x27\x27))\s*;\s*)?end;\s*$',body,re.I):continue
        boundary=re.search(r'(?im)^\s*(?:var|const|type|label|begin|procedure|function)\b',body)
        signature=head[0]+(body[:boundary.start()] if boundary else body.split(';',1)[0]+';')
        matched.append(dict(path=path,lines=[lo,hi],map_lines=sorted(set(source_lines)),
                            signature=' '.join(signature.split()),nested_parent=parent.rstrip('.')))
    if len(matched)!=1:raise LinkFailure('unconfirmed_source_map_owner',repr(matched))
    return matched[0]


def identity_inventory(native,catalog):
    by_name=defaultdict(set)
    for name,va in MAP_LABEL.findall(IDR.read_text(encoding='latin1')):
        by_name[name.lower()].add(int(va,16))
    for row in catalog:
        for name in row['names']:
            if '.' in name and not re.search(r'(^|\.)sub_[0-9a-f]+$',name,re.I):
                by_name[name.lower()].add(row['va'])
    rtl=read(CAT)
    assert rtl['input_sha256']==sha(native.__data__)
    for row in rtl['matches']+rtl['identities']:
        by_name[row['symbol'].lower()].add(int(row['address'],16))
    return by_name


class Boundaries:
    def __init__(self,c,n,mapped,identities,text):
        self.images=(c,n)
        self.named=mapped
        self.native=identities
        self.by_va=defaultdict(list)
        for symbol,addresses in mapped.items():
            if len(addresses)==1:self.by_va[next(iter(addresses))].append(symbol)
        self.imports=tuple(import_thunks(pe) for pe in self.images)
        self.relocs=tuple(relocation_types(pe) for pe in self.images)
        self.runtime=runtime_bindings(text,c,n)
        self.classes=read(META)
        assert self.classes['input_sha256']==sha(n.__data__)
        self.metadata={q['vmt']:q for q in self.classes['classes']}
        self.memo={}
        self.owners={}
        self.helpers=None
        self.map_text=text

    def owner_pair(self,row):
        ns=row['native_name'].lower()
        cs=row['symbol'].lower()
        if ns==cs:
            return dict(kind='independent_native_name')
        key=(cs.rsplit('.',1)[0],ns.rsplit('.',1)[0])
        if key in self.owners:return self.owners[key]
        result=None
        cparts,nparts=cs.split('.'),ns.split('.')
        if len(cparts)==len(nparts)==3 and normalize(ns)==cs:
            cn,nn=cparts[1],nparts[1]
            classes=[r for r in self.metadata.values()
                     if r['name'].lower()==nn and (r.get('unit') or '').lower()==nparts[0]]
            if len(classes)==1:
                actual=classes[0]
                m=re.search(r'\b'+re.escape(row['symbol'].split('.')[1])+r'\b',self.map_text,re.I)
                if m:
                    compiled_vmt=old.prior.base.meta.vmts(self.images[0],m[0])
                    if len(compiled_vmt)==1 and old.prior.ptr(self.images[0],compiled_vmt[0]-40)==actual['size']:
                        result=dict(kind='independent_native_name_and_paired_class_extent',
                                    compiled_vmt=compiled_vmt[0],native_vmt=actual['vmt'],instance_size=actual['size'])
        self.owners[key]=result
        return result

    def constructor(self):
        if self.helpers is None:
            c,n=self.images
            pairs=old.ctor.runtime_pairs(self.map_text,c,n,D)
            self.helpers=tuple(zip(*(pairs['System.'+name] for name in ('@ClassCreate','@AfterConstruction'))))
            self.runtime.update(zip(*self.helpers))
        return self.helpers

    def class_pair(self,a,b):
        if self.relocs[0].get(a)!=3 or self.relocs[1].get(b)!=3:return None
        try:
            cv,nv=[old.prior.ptr(pe,at) for pe,at in zip(self.images,(a,b))]
            cc,nc=[old.scene.class_identity(pe,at) for pe,at in zip(self.images,(cv,nv))]
        except (ValueError,TypeError):return None
        if not cc or not nc or nv not in self.metadata:return None
        name=cc['name']
        expected=(name,name.replace('TGL','TOSW',1)) if name.startswith('TGL') else (name,)
        if nc['name'] not in expected or cc['instance_size']!=nc['instance_size']:return None
        if self.metadata[nv]['name']!=nc['name'] or self.metadata[nv]['size']!=nc['instance_size']:return None
        return dict(kind='relocated_typed_class_cell',compiled=cc,native=nc)

    def evidence(self, left,right,proved):
        a,b=left.target,right.target
        if proved.get(a)==b:return dict(kind='complete_proved_body')
        key=(a,b,left.kind)
        if key in self.memo:return self.memo[key]
        result=None
        if self.runtime.get(a)==b:result=dict(kind='pinned_Delphi_runtime')
        elif left.relative:
            terms=[name for name in self.by_va[a] if self.native[name]=={b}]
            if terms:result=dict(kind='unique_named_MAP_and_native_identity',symbols=terms)
            else:
                ca,na=[hook(at) for hook,at in zip(self.imports,(a,b))]
                if ca is not None and ca==na:result=dict(kind='matched_relocated_import',name=ca)
        else:
            result=self.class_pair(a,b)
        self.memo[key]=result
        return result


def variant(native,compiled,index,row,at,bounds,lines,boundaries,proven):
    va,size=row['va'],row['size']
    native_owner=boundaries.owner_pair(row)
    if not native_owner:raise LinkFailure('unconfirmed_native_alias_owner')
    try:
        code,cgraph=old.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],boundaries.finally_at)
        raw,ngraph=old.prior.managed.bounded(native,va,va+size,FINALLY)
    except LinkFailure:
        if not row['symbol'].lower().endswith('.create'):raise
        c_terms,n_terms=boundaries.constructor()
        code,cgraph=old.ctor.constructor_body(compiled,at,bounds[at]['upper_bound'],c_terms)
        raw,ngraph=old.ctor.constructor_body(native,va,va+size,n_terms)
    if len(raw)!=size or len(code)!=size:
        raise LinkFailure('body_size_differs',f'{len(code)} vs {len(raw)} expected {size}')
    cg,ng=decode(code,at),decode(raw,va)
    if [i.size for i in cg]!=[i.size for i in ng]:raise LinkFailure('instruction_boundaries_differ')
    cf,nf=address_fields(cg,at,compiled),address_fields(ng,va,native)
    if len(cf)!=len(nf):raise LinkFailure('address_operand_layout_differs')
    actual_lines=[line for pc,line in lines if at<=pc<at+len(code)]
    owner=source_ownership(row['source'],row['symbol'],actual_lines)
    bindings={}
    evidence={}
    for l,r in zip(cf,nf):
        if at<=l.target<at+size:continue
        witness=boundaries.evidence(l,r,proven)
        if witness:
            assert bindings.get(l.target,r.target)==r.target
            bindings[l.target]=r.target
            evidence[l.target]=witness
    patches=prove_body(code,at,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
    link=dict(schema=1,native_va=va,compiled_va=at,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
              instruction_sizes=[i.size for i in cg],patches=patches,
              compiled_finally_handlers=[boundaries.finally_at] if cgraph.get('frames') else [])
    assert replay_link(code,at,compiled,va,link)==raw
    chunks=index['ranges'][str(va)]['chunks']
    assert chunks==[dict(start=va,end=va+size)]
    return dict(**link,va=va,name=row['symbol'].partition('.')[2],symbol=row['symbol'],
                code=code.hex(),native=raw.hex(),graph=cgraph,native_graph=ngraph,source=owner,
                native_name=row['native_name'],native_owner=native_owner,native_chunks=chunks,indexed_bytes=size,outside_index_bytes=0,
                bindings={str(k):v for k,v in evidence.items()},status='full_pascal_exact')


def timed_receipt(path,event,**data):
    if path:
        with Path(path).open('a',encoding='utf-8') as stream:
            stream.write(json.dumps(dict(time=datetime.now().astimezone().isoformat(),event=event,**data))+'\n')


def run(module,args):
    directory=EXPERIMENTS/module
    source_plan=Path(args.plan) if args.plan else directory/'selection.json'
    spec=read(source_plan)
    native,index,manifest,pins=old.base.p.inputs()
    ledger=read(ROOT/'recovery/accepted.json')
    catalog=read(D/'reference/native_index_v2.json')['rows']
    claims=read(Path(args.claims))['claims'] if args.claims else []
    seed,=[s for s in manifest['pascal_layers'] if s.get('module')==spec['carrier']]
    can_install=free_ranges(spec,manifest,ledger,claims,replay=not args.plan)
    identities=identity_inventory(native,catalog)
    cases=[]
    for row in spec['candidates']:
        e=row['va']+row['size']
        if not can_install(row['va'],e):continue
        if index['ranges'].get(str(row['va']),{}).get('chunks')!=[dict(start=row['va'],end=e)]:continue
        native_name=row['native_name'].lower()
        if identities[native_name]!={row['va']}:continue
        if row['symbol'].lower()!=normalize(native_name):continue
        if row['symbol'].lower()!=native_name and len(native_name.split('.'))!=3:continue
        if row['source'] not in {r['path'] for r in seed['sources']}:continue
        cases.append(row)
    assert cases,'No free, independently named source candidates'
    timed_receipt(args.events,'compilation_started',module=module,eligible=len(cases))
    home=ROOT/'.local'/('bk-'+uuid4().hex[:7])
    compiled,text,seconds=compile_sources(home,seed,manifest)
    timed_receipt(args.events,'compilation',module=module,seconds=seconds,archive=str(home))
    started=perf_counter()
    entries=map_entries(text,compiled)
    mapped=defaultdict(set)
    symbols={}
    for row in entries:
        if row['segment']==1:
            symbol=row['symbol']
            mapped[symbol.lower()].add(row['address'])
            symbols[row['address'],symbol.lower()]=symbol
    boundaries=Boundaries(compiled,native,mapped,identities,text)
    boundaries.finally_at,=mapped['system.@handlefinally']
    assert boundaries.runtime.get(boundaries.finally_at,FINALLY)==FINALLY
    tables={}
    lines={}
    accepted=[]
    proven={}
    failed=[]
    for row in cases:
        va,size,raw_symbol=row['va'],row['size'],row['symbol'].lower()
        unit=raw_symbol.split('.',1)[0]
        tries=[]
        successes=[]
        try:
            if unit not in tables:
                tables[unit]=code_symbols(text,compiled,unit,allow_methods=True)
                lines[unit]=old.scene.line_table(text,compiled,unit)
            ats=sorted(mapped[raw_symbol])
            if not ats:raise LinkFailure('ambiguous_symbol_missing')
            if len(ats)>8:raise LinkFailure('ambiguous_symbol_count')
            for at in ats:
                if at not in tables[unit] or (row.get('ordinal') is not None and ats.index(at)!=row['ordinal']):continue
                candidate=dict(row,symbol=symbols[at,raw_symbol])
                try:
                    proof=variant(native,compiled,index,candidate,at,tables[unit],lines[unit],boundaries,proven)
                    successes.append((at,ats.index(at),proof))
                except (ValueError,KeyError,AssertionError) as error:
                    tries.append(str(error) or type(error).__name__)
            if len(successes)!=1:
                raise LinkFailure('ambiguous_symbol' if len(successes)>1 else 'no_link', ' | '.join(tries))
        except (ValueError,KeyError,AssertionError) as error:
            reason=str(error) or type(error).__name__
            failed.append(dict(va=va,size=size,symbol=raw_symbol,error=reason))
            timed_receipt(args.events,'candidate',module=module,va=va,size=size,symbol=raw_symbol,error=reason)
            continue
        at,ordinal,proof=successes[0]
        assert proven.get(at,va)==va
        proven[at]=va
        accepted.append((dict(row,ordinal=ordinal),proof))
        timed_receipt(args.events,'candidate',module=module,va=va,size=size,symbol=raw_symbol,proved=True)
        print(f'PROVED {va:08X} {size:5d} {proof["symbol"]}',flush=True)
    elapsed=perf_counter()-started
    stats=dict(module=module,eligible=len(cases),proved_bodies=len(accepted),proved_bytes=sum(r['size'] for _,r in accepted),
               compile_seconds=seconds,proof_seconds=elapsed,failures=failed)
    timed_receipt(args.events,'proofs',**stats)
    print(json.dumps(dict(stats,failures=len(failed))),flush=True)
    if not accepted:
        if not args.plan:raise ValueError('Frozen proofs no longer pass')
        return
    selection=dict(spec,candidates=[r for r,_ in accepted])
    rows=[r for _,r in accepted]
    layer=dict(seed,module=module,origin='recovered_pascal',claim='Full exact independent Delphi Pascal body proofs.',functions=[])
    for row in rows:
        va=row['va']
        link={k:row[k] for k in ('schema','native_va','compiled_va','size','compiled_sha256','native_sha256',
                                 'instruction_sizes','patches','compiled_finally_handlers')}
        item=dict(name=row['name'],unit=row['symbol'].split('.')[0],va=va,size=row['size'],
                  indexed_bytes=row['size'],file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                  baseline_sha256=row['native_sha256'],instructions=len(row['instruction_sizes']),link_proof=link)
        if len(mapped[row['symbol'].lower()])==1:item['map_symbol']=row['symbol']
        layer['functions'].append(item)
    doc=dict(module=module,functions=rows,accepted_count=len(rows),full_native_bytes=stats['proved_bytes'],
             indexed_bytes=stats['proved_bytes'],outside_index_bytes=0,
             sources={r['path']:r['sha256'] for r in seed['sources']},
             pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
             source_edit_tested=False,runtime_tested=False)
    if args.plan:
        assert not directory.exists()
        directory.mkdir()
        if Path(__file__).resolve().parent!=directory:
            (directory/'verify.py').write_bytes(VERIFIER)
        (directory/'selection.json').write_bytes(encoded(selection))
        installed_plan=directory/'selection.json'
        # The proof stores stable checksums of the final installed inputs.
        inventory=inputs_after_install(directory/'verify.py',installed_plan)
        (directory/'inputs-sha256.json').write_bytes(encoded(inventory))
        (directory/'proof.json').write_bytes(encoded(doc))
        (directory/'README.md').write_text(
            '# Fresh Delphi Pascal bodies\n\n'
            f'The {seed["source_directory"]} carrier proves {len(rows)} original bodies covering {stats["proved_bytes"]} unique bytes. '
            'Each proof records the exact source declaration, detailed MAP, complete CFG, relocation witnesses and native replay. '
            'Retained routines and class cells remain original dependencies.\n\n'
            'Run verify.py with the recovery interpreter. For an edit, use the source paths in proof.json, rebuild the recovered EXE, '
            'then exercise the owning unit through the application. Source-edit and runtime stages are pending.\n',encoding='utf-8',newline='\n')
        existing=[s for s in manifest['pascal_layers'] if s.get('module')==module]
        assert not existing
        manifest['pascal_layers'].append(layer)
        (P/'project.json').write_bytes(encoded(manifest))
    else:
        assert selection==spec
        assert read(directory/'inputs-sha256.json')==inputs(source_plan)
        assert doc==read(directory/'proof.json')
        assert [s for s in manifest['pascal_layers'] if s.get('module')==module]==[layer]


def inputs_after_install(verifier, selection):
    inventory=inputs(selection)
    if Path(__file__).resolve()!=verifier.resolve():
        inventory.pop(Path(__file__).resolve().relative_to(D).as_posix(),None)
        inventory[verifier.relative_to(D).as_posix()]=sha(verifier.read_bytes())
    return inventory


if __name__=='__main__':
    if sys.flags.optimize:raise RuntimeError('Proofs require Python assertions')
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--module',default=HERE.name)
    parser.add_argument('--plan')
    parser.add_argument('--claims')
    parser.add_argument('--events')
    args=parser.parse_args()
    run(args.module,args)
