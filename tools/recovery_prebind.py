"""Prepare independently checked VCL142 operand identities before a family's first strict trial."""
from collections import defaultdict
import hashlib
import io
import json
from pathlib import Path
import re
import struct
import sys
from time import perf_counter

ROOT = Path(__file__).resolve().parents[1]
EXP = ROOT / 'decomp/experiments'
sys.path.insert(0, str(EXP/'controls-paired-20261119'))
sys.path.insert(0, str(EXP/'batch-storage-selection-20261119'))
from trial import boundary_evidence, compilation_context, digest, forms, import_thunks, products, read, require, strict, symbols, v
from witnesses import extra as frozen_controls_extra
from recovery_controls_witnesses import with_boundary_inputs, with_metadata_snapshot, with_proof_snapshots
from bindings import additional
from address_link import address_fields, readonly_literal
from recovery_native_ranges import NativeInputRoot, NativeOwners


def enum_table(body, images, mapped, idr):
    """Recognize the register-parameter Delphi enum table passed to ShowWindow."""
    symbol=body['symbol']
    unit,_,method=symbol.partition('.')
    if not re.fullmatch(r'\w+',unit): return
    path=v.D/'recovered'/v.UNIT/(unit+'.pas')
    if not path.is_file(): return
    source=path.read_text(encoding='latin1')
    matches=re.findall(r'^procedure '+re.escape(method)+r'\((\w+): (\w+)\);\s*const\s+'
                       r'(\w+): array\[\2\] of Integer =\s*\(([^);]+)\);(.*?)^end;',source,re.M|re.S|re.I)
    if len(matches)!=1: return
    arg,enum,table,items,impl=matches[0]
    if not re.search(r'\bShowWindow\(Handle, '+re.escape(table)+r'\['+re.escape(arg)+r'\]\)',impl,re.I): return
    enums=re.findall(r'^\s*'+re.escape(enum)+r'\s*=\s*\((\w+(?:\s*,\s*\w+)+)\);',source,re.M|re.I)
    items=[s.strip() for s in items.split(',')]
    if len(enums)!=1 or len(enums[0].split(','))!=len(items) or not 2<=len(items)<=256: return
    original=v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
    pins=read(EXP/'batch-storage-selection-20261119/inputs-sha256.json')
    require(digest(original)==pins[original.relative_to(v.D).as_posix()],'Windows constants changed')
    win=original.read_text(encoding='latin1')
    values=[]
    for item in items:
        nums=re.findall(r'^\s*'+re.escape(item)+r'\s*=\s*(\d+);',win,re.M|re.I)
        if len(nums)!=1 or not 0<=int(nums[0])<=2147483647: return
        values.append(int(nums[0]))
    data=struct.pack('<'+'i'*len(values),*values)
    key=symbol.casefold()
    if len(mapped[1,key])!=1 or idr[key]!={body['va']} or body['size']<60: return
    pair=[]
    for pe,entry in zip(images,(next(iter(mapped[1,key])),body['va'])):
        code=v.image_bytes(pe,entry,60)
        if (code[2:6]!=bytes.fromhex('8bda8bf0') or code[35:42]!=bytes.fromhex('33c08ac38b0485')
                or code[46]!=0x50 or code[55]!=0xe8 or v.relocation_types(pe).get(entry+42)!=3): return
        callee=entry+60+int.from_bytes(code[56:60],'little',signed=True)
        if import_thunks(pe)(callee)!=(b'user32.dll',b'ShowWindow'): return
        target=int.from_bytes(code[42:46],'little')
        locations=[]
        for sec in pe.sections:
            raw=sec.get_data()
            at=raw.find(data)
            while at>=0:
                locations.append(pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+at)
                if len(locations)>1: return
                at=raw.find(data,at+1)
        if locations!=[target] or target%4: return
        pair.append(target)
    return (*pair,f'{unit}.{table}: {len(values)} Pascal enum values, full unique table and ShowWindow argument')


def bodies_of(families):
    by_va = {}
    for family in families:
        for body in family['bodies']:
            at = body['va']
            require(at not in by_va or body == by_va[at], 'Conflicting body at '+hex(at))
            by_va[at] = body
    return list(by_va.values())


def family_priority(families, plan):
    """Show immediate bytes and bytes waiting for exactly one independent binding per family."""
    ready = set(plan["ready"]["symbols"])
    remaining = [r for r in plan["bindings"] if r["basis"] is None]
    ranking = []
    for order, family in enumerate(families, 1):
        sizes = {b["symbol"]:b["size"] for b in family["bodies"]}
        last = []
        for binding in remaining:
            consumers = sorted(sizes.keys() & set(binding["with_other_witnesses"]["symbols"]))
            if consumers:
                last.append(dict(compiled=binding["compiled"],native=binding["native"],symbols=consumers,
                                 bytes=sum(sizes[s] for s in consumers)))
        last.sort(key=lambda r:(-r["bytes"],r["compiled"],r["native"]))
        ranking.append(dict(rank=family.get("rank",order),ready_bytes=sum(sizes[s] for s in sizes.keys() & ready),
                            best_remaining_bytes=last[0]["bytes"] if last else 0,last_bindings=last))
    return sorted(ranking,key=lambda r:(-r["ready_bytes"],-r["best_remaining_bytes"],r["rank"]))


def opportunities(bodies, base, prepared, literal_pairs):
    """Sole initial blocker, reach across consumers, and loss on removing one witnessed pair."""
    required = {}
    all_pairs = set()
    conflicts = defaultdict(set)
    for body in bodies:
        for b in body['bindings']:
            conflicts[b['compiled']].add(b['native'])
    for b in bodies:
        pairs = {(d['compiled'],d['native']) for d in b['bindings']}
        require(b['symbol'] not in required, 'Repeated body name')
        blocked = b['blocked'] or any(len(conflicts[ca])!=1 for ca,_ in pairs)
        missing = {p for p in pairs if base.get(p[0])!=p[1] and p not in literal_pairs.get(b['symbol'],set())}
        all_pairs.update(missing)
        required[b['symbol']] = (b['size'],missing,blocked)
    witnessed = {(ca,va) for ca,(va,_) in prepared.items()}
    def counts(names):
        names=sorted(names)
        return dict(bodies=len(names),bytes=sum(required[n][0] for n in names),symbols=names)
    rows=[]
    for pair in sorted(all_pairs):
        users=[n for n,(_,needs,_) in required.items() if pair in needs]
        sole=[n for n in users if not required[n][2] and required[n][1]=={pair}]
        marginal=[n for n in users if not required[n][2] and required[n][1]-{pair}<=witnessed]
        proof=prepared.get(pair[0])
        rows.append(dict(compiled=pair[0],native=pair[1],basis=proof[1] if pair in witnessed else None,
                         consumers=counts(users),alone=counts(sole),with_other_witnesses=counts(marginal)))
    rows.sort(key=lambda r:(-r['alone']['bytes'],-r['with_other_witnesses']['bytes'],r['native']))
    ready=counts(n for n,(_,needs,blocked) in required.items() if not blocked and needs<=witnessed)
    return dict(bindings=rows,ready=ready,blocked=sorted(set(required)-set(ready['symbols'])),
                ineligible=sorted(n for n,(_,_,blocked) in required.items() if blocked))


def extra(family, images, mapped, idr, index, check=frozen_controls_extra):
    """Run one Controls group; its result or refusal belongs to this group alone."""
    return check(family,images,mapped,idr,index)


def prepare_first_trial(bodies, images, entries, mapped, idr, index, frozen, family_evidence=None, installed=None):
    """Use on a verified carrier. Returned pairs go directly to the unchanged strict checker."""
    family={'bodies':bodies}
    base,_=boundary_evidence(family,images,entries,mapped,idr,frozen)
    wanted={(d['compiled'],d['native']) for b in bodies for d in b['bindings']}
    addresses={p[0] for p in wanted}
    names={e['symbol'].casefold() for e in entries if e['segment']==2 and e['address'] in addresses}
    prepared={}
    gaps=[]
    def collect(label,provider):
        try: return provider()
        except (ValueError,KeyError,AssertionError) as exc:
            gaps.append(dict(provider=label,error=str(exc) or type(exc).__name__))
            return {}
    def add(ca,va,basis):
        if (ca,va) not in wanted: return
        require(base.get(ca,va)==va and prepared.get(ca,(va,None))[0]==va,'Conflicting checked identities')
        if ca not in base: prepared[ca]=(va,basis)
    # Select the original verifier's witness groups by MAP dependencies, independently of rank.
    groups=[]
    if 'controls.capturecontrol' in names: groups.append(1)
    if names & {'controls.'+s for s in ('dragobject','activedrag','dragstartpos','dragcontrol',
               'dragsavecursor','dragcapture','dragthreshold','dragimagelist','qualifyingsites')}: groups.append(2)
    if names & {'controls.'+s for s in ('windowatom','controlatom','imm32dll','controlatomstring','windowatomstring')}:
        groups.append(18)
    check_controls=with_metadata_snapshot(frozen_controls_extra,getattr(family_evidence,'class_cell',None)) if groups else frozen_controls_extra
    check_controls=with_proof_snapshots(check_controls)
    check_controls=with_boundary_inputs(check_controls,wanted)
    for selector in groups or [0]:
        found=collect('Controls group '+str(selector),
                      lambda:extra(dict(family,rank=selector),images,mapped,idr,index,check_controls))
        for ca,(va,why) in found.items():
            add(ca,va,why)
    if names & {'comctrls.toolmenukeyhook','comctrls.menutoolbar2'}:
        found=collect('ComCtrls hook',lambda:additional('ComCtrls',images,mapped,idr,index))
        for ca,va in found.items():
            add(ca,va,'Named hook constructor/release and toolbar Self assignment')
    for b in bodies:
        if any(any(s.get('index') and s.get('scale')==4 for s in d['storage_sites']) for d in b['bindings']):
            table=enum_table(b,images,mapped,idr)
            if table: add(*table)
    if family_evidence is not None:
        for ca, va, basis in family_evidence.discover(bodies, wanted, gaps):
            add(ca, va, basis)
    # Read-only literal operands may pass strict proof without a symbol binding.
    # Inspect the same operand and width in both carriers; keep this fact local to its caller.
    literals=defaultdict(set)
    unresolved=wanted-set(base.items())-{(ca,va) for ca,(va,_) in prepared.items()}
    for b in bodies:
        targets=unresolved & {(d['compiled'],d['native']) for d in b['bindings']}
        if not targets: continue
        key=b['symbol'].casefold()
        if len(mapped[1,key])!=1 or idr[key]!={b['va']}: continue
        fields=[]
        for pe,at in zip(images,(next(iter(mapped[1,key])),b['va'])):
            ins=v.decode(v.image_bytes(pe,at,b['size']),at)
            fields.append({f.offset:f for f in address_fields(ins,at,pe)})
        valid=defaultdict(list)
        for off,l in fields[0].items():
            r=fields[1].get(off)
            if not r: continue
            pair=l.target,r.target
            if pair not in targets: continue
            match=l.literal_read and r.literal_read and l.kind==r.kind=='image_memory' and l.read_width==r.read_width
            a=readonly_literal(images[0],l.target,l.read_width) if match else None
            valid[pair].append(a is not None and a==readonly_literal(images[1],r.target,r.read_width))
        literals[b['symbol']]={p for p,checks in valid.items() if all(checks)}
    plan=opportunities(bodies,base,prepared,literals)
    if installed is not None:
        wanted = {(r['compiled'], r['native']) for r in plan['bindings'] if r['basis'] is None
                  and any(n not in plan['ineligible'] for n in r['consumers']['symbols'])}
        for ca, va, proof in installed.find(images, mapped, wanted, exclude={b['va'] for b in bodies}):
            add(ca, va, proof)
        if wanted:
            plan=opportunities(bodies,base,prepared,literals)
        plan['installed_witnesses'] = dict(revision=installed.revision, **installed.stats)
    plan['unresolved_providers']=gaps
    return base,prepared,plan


class Carrier:
    def __init__(self,home,receipt):
        started=perf_counter()
        raw_receipt=(home/'producer.json').read_bytes()
        require(hashlib.sha256(raw_receipt).hexdigest()==receipt,'Producer receipt differs')
        producer=json.loads(raw_receipt)
        from recovery_pe_index import load_indexed_pe
        # The frozen input reader imports its PE loader. Isolate the substitution to this instance
        # so its original image/hash/manifest checks and other verifier modules stay intact.
        native_reader=v.load('_prebind_native_inputs',Path(v.s.base.p.__file__))
        native_reader.load_pe=load_indexed_pe
        from recovery_manifest_view import for_carrier
        project=native_reader.ROOT/'recovered'
        manifest_path=project/'project.json'
        native_reader.ROOT=NativeInputRoot(native_reader.ROOT)
        read_full=native_reader.read
        # inputs() still hashes the complete file. Resolve its Pascal fields after we have that digest.
        native_reader.read=lambda path: None if path==manifest_path else read_full(path)
        native,self.index,_,pins=native_reader.inputs()
        self.native_owners=None
        m,self.manifest_mode=for_carrier(project,pins['manifest_sha256'],ROOT/'.local/prebind-manifest-cache')
        self.frozen=read(forms.FROZEN)
        require(pins['binary_sha256']==self.frozen['pins']['binary_sha256'],'Native image differs')
        self.compiler_config = m['pascal']
        native_done=perf_counter()
        folder=home/v.UNIT
        from recovery_compiler_context import saved_context
        context=saved_context(home,m,self.frozen['sources'])
        require(context==producer['context'],'Changed compiler context')
        dll=folder/'build'/(v.ENTRY+'.dll')
        map_path=dll.with_suffix('.map')
        kept={}
        hashes={}
        for path in products(folder):
            data=path.read_bytes()
            hashes[path.relative_to(home).as_posix()]=hashlib.sha256(data).hexdigest()
            if path in (dll,map_path):
                kept[path]=data
        require(hashes==producer['artifacts'],'Changed DLL/MAP/DCU')
        built=load_indexed_pe(kept[dll])
        # Match read_text() decoding and universal newlines on the verified byte snapshot.
        with io.TextIOWrapper(io.BytesIO(kept[map_path])) as source:
            self.map_text=source.read()
        self.entries=v.s.base.b.b.b.map_entries(self.map_text,built)
        artifacts_done=perf_counter()
        self.images=(built,native)
        self.mapped,self.idr=symbols(self.entries)
        from recovery_map_bounds import MapBounds
        self._map_index=MapBounds(self.map_text,built,self.entries)
        self.bounds={'Controls':self._map_index.for_unit('Controls')}
        self.bound_index=None
        self.sources=v.source_entries()
        self.timings=dict(native_inputs=native_done-started,saved_artifacts=artifacts_done-native_done,
                          symbols_and_sources=perf_counter()-artifacts_done)

    def index_bounds(self):
        self.bound_index=self._map_index

    def plan(self,bodies,family_evidence=None,installed=None):
        return prepare_first_trial(bodies,self.images,self.entries,self.mapped,self.idr,self.index,self.frozen,
                                   family_evidence,installed)

    def prove(self,b,pairs):
        name=b['symbol']
        impl=[s for s in self.sources.get(name.lower(),[]) if not re.search(r'\bforward\s*;',s,re.I)]
        require(len(impl)==1 and not re.search(r'\b(?:asm|assembler)\b',impl[0],re.I),'Unresolved Pascal implementation')
        if b.get('verification_profile') == 'constructor':
            require(re.match(r'\s*constructor\b', impl[0], re.I), 'Constructor source declaration differs')
            return self.prove_constructor(b, pairs)
        unit=name.partition('.')[0]
        if unit not in self.bounds:
            self.bounds[unit]=(self.bound_index.for_unit(unit) if self.bound_index is not None else
                               v.code_symbols(self.map_text,self.images[0],unit,allow_methods=True))
        # Read-only trial, with no installation or source credit. strict checks native ownership.
        index=(self.native_owners.for_strict(b['va'],b['va']+b['size'])
               if self.native_owners is not None else self.index)
        return strict(b,self.images,index,self.bounds[unit],self.mapped,self.idr,pairs,[])

    def prove_constructor(self, body, pairs):
        name, va, size = body['symbol'], body['va'], body['size']
        require(self.idr[name.casefold()] == {va}, 'Missing unique native IDR name')
        require(self.index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + size)]
                and not any(p['start'] < va + size and va < p['end'] for key, row in self.index['ranges'].items()
                            if int(key) != va for p in row['chunks']), 'Constructor owner differs')
        left, right = self.images
        at, = self.mapped[1, name.casefold()]
        bound = self._map_index.for_unit(name.partition('.')[0])[at]['upper_bound']
        helpers = v.ctor.runtime_pairs(self.map_text, left, right, v.D)
        names = ('System.@ClassCreate', 'System.@AfterConstruction')
        compiled_helpers, native_helpers = zip(*(helpers[key] for key in names))
        code, graph = v.ctor.constructor_body(left, at, bound, compiled_helpers)
        baseline, native_graph = v.ctor.constructor_body(right, va, va + size, native_helpers)
        require(len(code) == len(baseline) == size, 'Constructor extent differs')
        patches = v.prove_body(code, at, left, baseline, va, right, pairs, finally_handlers=(0x404d1c,))
        proof = dict(va=va, compiled_va=at, size=size, compiled_sha256=v.sha(code), native_sha256=v.sha(baseline),
                     instruction_sizes=[i.size for i in v.decode(code, at)], patches=patches,
                     compiled_finally_handlers=[], graph=graph, native_graph=native_graph,
                     profile='constructor', status='full_pascal_exact')
        require(v.replay_link(code, at, left, va, v.proof(proof)) == baseline, 'Constructor replay differs')
        return proof


def verify_queue(carrier, bodies, plan, pairs, providers):
    from recovery_yield import LastDependency
    by_name={b['symbol']:b for b in bodies}
    needs={name:set() for name in by_name if name not in plan['ineligible']}
    for binding in plan['bindings']:
        if binding['basis'] is None:
            for name in binding['consumers']['symbols']:
                if name in needs:
                    needs[name].add((binding['compiled'],binding['native']))
    queue=LastDependency(needs)
    verdicts={name:'ineligible' for name in plan['ineligible']}
    attempts=[]
    events=[]
    started=perf_counter()

    def prove(name):
        body=by_name[name]
        try:
            proof=carrier.prove(body,pairs)
        except (AssertionError,KeyError,ValueError) as exc:
            verdicts[name]=str(exc) or type(exc).__name__
            fingerprint=None
        else:
            verdicts[name]=proof['status']
            encoded=json.dumps(proof,sort_keys=True,separators=(',', ':')).encode()
            fingerprint=hashlib.sha256(encoded).hexdigest()
        attempts.append(dict(symbol=name,seconds=perf_counter()-started,proof_sha256=fingerprint))

    for name in plan['ready']['symbols']:
        prove(name)
    for label,provider in providers:
        if not queue.dependents:
            break
        begin=perf_counter()
        try:
            # A generator can fail after yielding its first row. Validate the whole group first.
            found=list(provider())
        except (AssertionError,KeyError,ValueError) as exc:
            events.append(dict(provider=label,seconds=perf_counter()-begin,error=str(exc) or type(exc).__name__))
            continue
        arrivals={}
        for ca,va,basis in found:
            require(pairs.get(ca,va)==va and arrivals.get(ca,va)==va,'Conflicting independently checked bindings')
            arrivals[ca]=va
        event=dict(provider=label,seconds=perf_counter()-begin,facts=[])
        for ca,va,basis in found:
            if (ca,va) not in queue.dependents:
                continue
            pairs[ca]=va
            affected,ready=queue.arrive((ca,va))
            event['facts'].append(dict(compiled=ca,native=va,basis=basis,consumers=affected,ready=ready))
            for name in ready:
                prove(name)
        events.append(event)
    remaining={n:sorted(gaps) for n,gaps in queue.waiting.items() if gaps}
    verdicts.update({n:'waiting_for_bindings' for n in remaining})
    require(set(verdicts)==set(by_name),'Missing queue disposition')
    return verdicts,dict(attempts=attempts,providers=events,remaining=remaining,seconds=perf_counter()-started)


def run(a):
    started=perf_counter()
    queued=getattr(a,'last_dependency',False)
    families=read(a.forecast)['families']
    if a.rank:
        families=[f for f in families if f['rank'] in a.rank]
        require({f['rank'] for f in families}==set(a.rank),'Unknown family rank')
    bodies=bodies_of(families)
    # An already accepted body can be replayed read-only. Never mix its bytes with a
    # different ledger owner's interval, even when the index and machine code match.
    owners=read(ROOT/'recovery/accepted.json')['functions']
    for body in bodies:
        start,end=body['va'],body['va']+body['size']
        overlaps=[o for o in owners if any(lo<end and start<hi for lo,hi in o['ranges'])]
        require(not overlaps or (len(overlaps)==1 and overlaps[0]['va']==start and
                overlaps[0]['ranges']==[[start,end]]),'Conflicting installed owner: '+body['symbol'])
    ledger_done=perf_counter()
    carrier=Carrier(a.carrier.resolve(),a.receipt)
    carrier_done=perf_counter()
    evidence=None
    if queued or getattr(a, 'family_evidence', False):
        from recovery_family_evidence import FamilyEvidence
        evidence=FamilyEvidence(carrier)
    installed = None
    if getattr(a, 'accepted_witnesses', None):
        from recovery_installed_witnesses import InstalledWitnesses
        installed = InstalledWitnesses(ROOT, a.accepted_witnesses, carrier.frozen['pins']['binary_sha256'],
                                       carrier.compiler_config, carrier.frozen['sources'])
    base,prepared,plan=carrier.plan(bodies,evidence,installed)
    if evidence is not None:
        plan["family_priority"]=family_priority(families,plan)
    plan['producer_sha256']=a.receipt
    plan['manifest_mode']=carrier.manifest_mode
    plan['source_credit']=0
    planned=perf_counter()
    if queued or a.verify:
        trials=plan['ready']['bodies'] if queued else len(bodies)
        # The archive build costs about ten full scans. Count only known trials.
        if trials >= 12:
            carrier.native_owners=NativeOwners(carrier.index)
    native_indexed=perf_counter()
    plan['native_owner_lookup']='indexed' if carrier.native_owners is not None else 'scan'
    if queued:
        from recovery_queue_witnesses import JOBS, Witnesses
        from functools import partial
        carrier.index_bounds()
        indexed=perf_counter()
        witnesses=Witnesses(carrier)
        providers=((job,partial(witnesses.get,job)) for job in JOBS)
        pairs=base | {ca:va for ca,(va,_) in prepared.items()}
        from contextlib import ExitStack
        from recovery_supplemental_idr import GitMapReader
        with ExitStack() as resources:
            witnesses.read_git=GitMapReader(ROOT,resources)
            plan['verdicts'],plan['queue']=verify_queue(carrier,bodies,plan,pairs,providers)
        plan['timings']=dict(ledger_and_forecast=ledger_done-started,carrier=carrier.timings,
                             initial_plan=planned-carrier_done,native_owner_index=native_indexed-planned,
                             map_index=indexed-native_indexed,total=perf_counter()-started)
    elif a.verify:
        pairs={**base,**{ca:va for ca,(va,_) in prepared.items()}}
        plan['verdicts']={}
        for b in bodies:
            try: verdict=carrier.prove(b,pairs)['status']
            except (AssertionError,KeyError,ValueError) as exc: verdict=str(exc)
            plan['verdicts'][b['symbol']]=verdict
    print(json.dumps(plan,indent=2))
    if (a.verify or queued) and any(s!='full_pascal_exact' for s in plan['verdicts'].values()):
        return 2
    return 0
