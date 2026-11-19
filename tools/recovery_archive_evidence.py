"""Read-only queries against archived Cossacks proof graphs, PE resources and installed sources."""
import argparse
from base64 import b64decode
from bisect import bisect_left
from collections import Counter, defaultdict
from functools import cached_property
from hashlib import sha1, sha256
import json
from pathlib import Path
import re
import subprocess
import pefile

from recovery_storage import D, ROOT, checked, decode, image_bytes, load_pe, map_entries, old, source_index, targets_by_field
from project_manifest import canonical, parse
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM

BASE = '6b275dea'
CARRIERS = ('official-vcl-121','official-vcl-142')
EXAMPLES = ('vcl-setdown-20261118','forms-hints-20261118','graphics-dpi-20261118',
            'controls-begin-drag-20261119','vcl-managed-storage-20261119',
            'vcl-dialog-flags-main-instance-20261119','vcl-window-control-tables-20261119')
MATH = 'decomp/experiments/glscene-math-batch-20261025/'
LEGIE = 'b6131fe678fac32a0f58210763eefe79282fde9f'
LEGIE_BLOBS = {'VectorGeometry.pas':'d730d733183ea05dab9700b51b06dbd109fa2a76',
               'VectorTypes.pas':'53bcbf4051caa6481281a7cd0c47aa408fd52812'}
PRODUCTS = {
    'official-vcl-121':('.local/cache310/workspaces/edit/recovered/pascal-vcl-121/build/VCLProbe121',
        'd603dfd905ef9f8c9932418d029823afb338193807762f7342b6a0bb1155cf0c',
        'b4267dc800678fa3a432909fb0e17fb98182d2386cd30434ae21d346d121c4e9'),
    'official-vcl-142':('.local/paired19/12/pascal-vcl-142/build/VCLProbe142',
        '18a416c9806ec5cc8b106077fff74d41cb7719ba702fb54bd615f115ed8ee177',
        '3418992c2dc0babe3d75d534a94ec8defa03fe744504f0d3e184169340eb2b42')}


def blob(path):
    return subprocess.check_output(['git','cat-file','blob',BASE+':'+path],cwd=ROOT)


def document(path):
    return json.loads(blob(path))


def git_id(raw):
    return sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()


class ArchiveEvidence:
    @cached_property
    def pe(self):
        pe = load_pe(checked(D/'game/cossacks.exe',old.IMAGE))
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_RESOURCE']])
        return pe

    @cached_property
    def proofs(self):
        return {k:document('decomp/experiments/'+k+'/proof.json') for k in CARRIERS+EXAMPLES}

    @cached_property
    def installed(self):
        pin = document('decomp/recovered/project-manifest.json')['expanded_sha256']
        project = parse((D/'recovered/project.json').read_bytes())
        if sha256(canonical(project)).hexdigest()!=pin:
            raise ValueError('Installed manifest differs from archived revision')
        ranges = defaultdict(list)
        for layer in [project['pascal'],*project['pascal_layers']]:
            for f in layer.get('functions',[]):
                ranges[f['va']].append((f['va'],f['va']+f['size']))
        return ranges

    @cached_property
    def accepted(self):
        return {f['va']:f['ranges'] for f in document('recovery/accepted.json')['functions']}

    @cached_property
    def maps(self):
        by_carrier = {}
        for carrier,(path,dll_pin,map_pin) in PRODUCTS.items():
            path = ROOT/path
            dll = load_pe(checked(path.with_suffix('.dll'),dll_pin))
            entries = map_entries(checked(path.with_suffix('.map'),map_pin).decode('latin1'),dll)
            by_address = defaultdict(set)
            for e in entries:
                by_address[e['address']].add((e['segment'],e['symbol']))
            for fn in self.proofs[carrier]['functions']:
                if ((1,fn['map_symbol']) not in by_address[fn['compiled_va']] or
                        sha256(image_bytes(dll,fn['compiled_va'],fn['size'])).hexdigest()!=fn['compiled_sha256']):
                    raise ValueError('Saved DLL/MAP disagrees with '+fn['symbol'])
            by_carrier[carrier] = by_address
        return by_carrier

    @cached_property
    def metadata(self):
        meta = document('decomp/reference/delphi_metadata.json')
        if meta['input_sha256']!=old.IMAGE:
            raise ValueError('Metadata image differs')
        result = defaultdict(list)
        for row in meta['classes']:
            result[row['vmt']].append(row)
        return result

    @cached_property
    def bodies(self):
        result = {}
        for archive,proof in self.proofs.items():
            for row in proof['functions']:
                va = row['va']
                raw = bytes.fromhex(row['native'])
                if (image_bytes(self.pe,va,len(raw))!=raw or
                        sha256(raw).hexdigest()!=row['native_sha256']):
                    raise ValueError('Body differs: '+row['symbol'])
                result[archive,va] = row
        return result

    @cached_property
    def instructions(self):
        result = {}
        for key,row in self.bodies.items():
            raw = bytes.fromhex(row['native'])
            # The verified graph can skip a literal pool or jump table.
            code = {}
            layout = row['native_graph'].get('instructions')
            if layout is None:
                linear = decode(raw,row['va'])
                if [ins.size for ins in linear]!=row['instruction_sizes'] or sum(row['instruction_sizes'])!=len(raw):
                    raise ValueError('No verified instruction layout for '+row['symbol'])
                layout = [(ins.address-row['va'],ins.size) for ins in linear]
            for offset,size in layout:
                va = row['va']+offset
                ins, = decode(raw[offset:offset+size],va)
                if ins.size!=size:
                    raise ValueError('Instruction boundary differs')
                code[va] = ins
            result[key] = code
        return result

    @cached_property
    def references(self):
        result = defaultdict(list)
        for key,row in self.bodies.items():
            fields = {p['offset']:p for p in row['patches']}
            for at,ins in self.instructions[key].items():
                for offset in range(at-row['va'],at-row['va']+ins.size):
                    p = fields.get(offset)
                    if p is not None:
                        result[p['native_target']].append(dict(archive=key[0],entry=key[1],
                            owner=row['symbol'],site=at,field=key[1]+offset,instruction=ins.mnemonic+' '+ins.op_str,
                            compiled_target=p['compiled_target'],kind=p['kind'],width=p.get('access_width')))
        return result

    @cached_property
    def chunks(self):
        index = json.loads(checked(D/'reference/native_ranges.json',old.INDEX))
        return [(lo,hi,f['ea'],f['name']) for f in index['snapshot']['functions'] for lo,hi in f['chunks']]

    @cached_property
    def relocated(self):
        return targets_by_field(self.pe)

    @cached_property
    def near_calls(self):
        sites = defaultdict(list)
        for sec in self.pe.sections:
            if not sec.Characteristics & 0x20000000:
                continue
            raw = sec.get_data()
            va = self.pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
            i = raw.find(b'\xe8')
            while 0<=i<=len(raw)-5:
                target = (va+i+5+int.from_bytes(raw[i+1:i+5],'little',signed=True)) & 0xffffffff
                sites[target].append(va+i)
                i = raw.find(b'\xe8',i+1)
        return sites

    def indexed_sites(self,target,*,calls=False):
        candidates = sorted((self.near_calls if calls else self.relocated).get(target,()))
        if not candidates:
            return []
        sites = []
        for lo,hi,entry,name in self.chunks:
            selected = candidates[bisect_left(candidates,lo):bisect_left(candidates,hi)]
            if not selected:
                continue
            try:
                code = decode(image_bytes(self.pe,lo,hi-lo),lo)
            except ValueError:
                continue
            for ins in code:
                for field in selected[bisect_left(selected,ins.address):bisect_left(selected,ins.address+ins.size)]:
                    if calls:
                        if ins.mnemonic!='call' or field!=ins.address or ins.operands[0].type!=X86_OP_IMM or ins.operands[0].imm!=target:
                            continue
                        effect = dict(effect='call')
                    else:
                        effect = old.describe_field(ins,field,target)
                        if not effect:
                            continue
                    sites.append(dict(entry=entry,index_name=name,site=ins.address,field=field,
                                      instruction=ins.mnemonic+' '+ins.op_str,**effect))
        owners = defaultdict(set)
        for site in sites:
            owners[site['site']].add(site['entry'])
        for site in sites:
            site['ambiguous_owner'] = len(owners[site['site']])>1
        return sites

    def resource(self,descriptor,language):
        module,ident = (int.from_bytes(image_bytes(self.pe,descriptor+i,4),'little') for i in (0,4))
        if ident>65535:
            raise ValueError('Invalid resource identifier')
        entries = self.pe.DIRECTORY_ENTRY_RESOURCE
        for number in (6,ident//16+1):
            entry, = [e for e in entries.entries if e.id==number]
            entries = entry.directory
        entry, = [e for e in entries.entries if e.id==int(language)]
        data = entry.data.struct
        raw = self.pe.get_data(data.OffsetToData,data.Size)
        pos = 0
        for _ in range(ident%16+1):
            if pos+2>len(raw):
                raise ValueError('Truncated string table')
            size = int.from_bytes(raw[pos:pos+2],'little')*2
            pos += 2
            if pos+size>len(raw):
                raise ValueError('Truncated string')
            start = pos
            pos += size
        return raw[start:pos].decode('utf-16le'), self.pe.OPTIONAL_HEADER.ImageBase+data.OffsetToData+start,module

    def ansi_text(self,query,substring,encoding):
        needle = query.encode(encoding)
        found = []
        for sec in self.pe.sections:
            raw = sec.get_data()
            if needle not in raw:
                continue
            base = self.pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
            for va in self.relocated:
                offset = va-base
                if not 8<=offset<len(raw) or raw[offset-8:offset-4]!=b'\xff'*4:
                    continue
                size = int.from_bytes(raw[offset-4:offset],'little')
                if not size or offset+size>=len(raw) or raw[offset+size]!=0:
                    continue
                data = raw[offset:offset+size]
                if not (needle in data if substring else data==needle):
                    continue
                try:
                    label = data.decode(encoding)
                except UnicodeError:
                    continue
                found.append(dict(text=label,encoding=encoding,encoding_basis='selected byte decoding',
                                  length_bytes=size,native_va=va,referrers=self.indexed_sites(va)))
        return found

    def text(self,query,substring=False,encoding='utf-16le'):
        if not query:
            raise ValueError('Empty query')
        if encoding!='utf-16le':
            return self.ansi_text(query,substring,encoding)
        found = []
        for carrier in CARRIERS:
            for i,row in enumerate(self.proofs[carrier]['native_boundaries']):
                if row.get('kind')!='retained_resource_import_cell':
                    continue
                for language,label in row['texts'].items():
                    if not (query in label if substring else query==label):
                        continue
                    cell,descriptor = row['native_cell'],row['native_descriptor']
                    text,va,module = self.resource(descriptor,language)
                    if (text!=label or module!=row['module'] or
                            int.from_bytes(image_bytes(self.pe,cell,4),'little')!=descriptor):
                        raise ValueError('Resource witness differs')
                    found.append(dict(archive=carrier,boundary=i,text=text,encoding='utf-16le',
                        length_bytes=len(text.encode('utf-16le')),native_va=va,descriptor=descriptor,
                        cell=cell,language=language,referrers=self.indexed_sites(cell),
                        descriptor_referrers=self.indexed_sites(descriptor)))
        return found

    def state(self,symbol):
        reports = []
        for key,row in self.bodies.items():
            if row['symbol'].casefold()!=symbol.casefold():
                continue
            code = self.instructions[key]
            incoming = defaultdict(list)
            for at,ins in code.items():
                if ins.mnemonic.startswith('j') and ins.operands[0].type==X86_OP_IMM:
                    incoming[ins.operands[0].imm].append(at)
            predicates, writes, indirect, indirect_reads = [],[],[],[]
            previous = None
            for at,ins in sorted(code.items()):
                if at in incoming or at==key[1]:
                    predicates = []
                for op in ins.operands:
                    if (op.type==X86_OP_MEM and op.access & 1 and (op.mem.base or op.mem.index) and
                            ins.reg_name(op.mem.base) not in ('ebp','esp')):
                        indirect_reads.append(dict(site=at,width=op.size,instruction=ins.mnemonic+' '+ins.op_str,
                                                   base=ins.reg_name(op.mem.base),index=ins.reg_name(op.mem.index)))
                    if op.type!=X86_OP_MEM or not op.access & 2:
                        continue
                    direct = not (op.mem.base or op.mem.index or op.mem.segment)
                    value = {'kind':'unknown'}
                    if ins.mnemonic=='mov' and len(ins.operands)==2:
                        src = ins.operands[1]
                        value = (dict(kind='constant',value=src.imm) if src.type==X86_OP_IMM else
                                 dict(kind='operand',expression=ins.op_str.split(',',1)[1].strip()))
                    for name,witness in self.proofs[key[0]].get('assignment_witnesses',{}).items():
                        store = witness['native']
                        if (direct and previous and previous.mnemonic=='call' and at not in incoming and
                                previous.address+previous.size==at and previous.address==store['api_call_va'] and
                                at==store['store_va'] and store['va']==op.mem.disp and value.get('expression')=='eax'):
                            value = dict(kind='import_result',api=witness['api'],storage=name)
                    writes.append(dict(site=at,instruction=ins.mnemonic+' '+ins.op_str,width=op.size,
                        target=(op.mem.disp & 0xffffffff) if direct else None,
                        addressing='absolute' if direct else 'indirect',value=value,
                        fallthrough_conditions=list(predicates)))
                if ins.mnemonic in ('call','jmp') and ins.operands[0].type!=X86_OP_IMM:
                    indirect.append(dict(site=at,instruction=ins.mnemonic+' '+ins.op_str,target=None))
                if ins.mnemonic.startswith('j') and ins.mnemonic!='jmp' and ins.operands[0].type==X86_OP_IMM:
                    test = None
                    if (previous and previous.address+previous.size==at and at not in incoming and
                            previous.mnemonic in ('test','cmp')):
                        test = dict(site=previous.address,instruction=previous.mnemonic+' '+previous.op_str)
                    predicates.append(dict(branch=at,condition=ins.mnemonic,taken_to=ins.operands[0].imm,test=test))
                elif ins.mnemonic in ('jmp','ret','retn','retf') or at+ins.size not in code:
                    predicates = []
                previous = ins
            callers = self.indexed_sites(key[1],calls=True)
            reports.append(dict(archive=key[0],entry=key[1],symbol=row['symbol'],writes=writes,
                                unresolved_transfers=indirect,indirect_reads=indirect_reads,callers=callers,runtime_observed=False))
        return reports

    @cached_property
    def boundaries(self):
        rows = defaultdict(list)
        for carrier in CARRIERS:
            for i,b in enumerate(self.proofs[carrier]['native_boundaries']):
                kind = b.get('kind')
                if kind=='native_class_reference_cell':
                    va,ca = b['native_cell'],b['compiled_cell']
                    cls = b['native_class']
                    matches = [r for r in self.metadata[cls['vmt']] if r['name']==cls['name'] and r['unit']==b['native_unit']]
                    rtti = [r['rtti'] for r in matches]
                    detail = dict(name=cls['name'],vmt=cls['vmt'],rtti=rtti,ownership=b['ownership'])
                elif kind=='retained_native_initialized_object_reference':
                    va,ca = b['native_va'],b['compiled_va']
                    detail = dict(name=b['symbol'],initializer=b['native_initializer'],store=b.get('native_allocation_store_va'),
                                  constructor=b.get('native_constructor'),source_data_installed=b['source_data_installed'])
                elif kind=='retained_resource_import_cell':
                    va,ca = b['native_cell'],b['compiled_cell']
                    detail = dict(name='resource '+hex(b['native_descriptor']),descriptor=b['native_descriptor'])
                elif kind=='named_class_virtual_slot':
                    va,ca = b['va'],b.get('compiled_va')
                    detail = dict(name=b['class_name']+'.slot'+str(b['slot']),slot=b['slot'])
                elif kind in ('complete6byte_import_thunk_identity','unique_complete6byte_import_thunk_identity'):
                    va,ca = b.get('va',b.get('native_va')),b.get('compiled_va')
                    detail = dict(name=b.get('symbol') or str(b.get('entry')),dll=b.get('dll'),entry=b.get('entry'))
                elif kind in ('unique_complete_typed_constant','unique_complete_named_typed_initial_data'):
                    va,ca = b['native_va'],b['compiled_va']
                    detail = dict(name=b['symbol'],width=b['size'],source_data_installed=b.get('source_data_installed'))
                elif kind=='named_global_unique_import_cell':
                    va,ca = b['native_va'],b['compiled_va']
                    detail = dict(name=b['symbol'],native_target=b['native_target'])
                else:
                    continue
                if va is None:
                    continue
                names = sorted(self.maps[carrier].get(ca,()))
                rows[va].append(dict(archive=carrier,boundary=i,kind=kind,compiled=ca,map_names=names,**detail))
        return rows

    def binding(self,va):
        rows = self.boundaries.get(va,[])
        references = self.references.get(va,[])
        names = defaultdict(set)
        for r in rows:
            if r.get('compiled') is not None:
                names[r['archive']].add(r['compiled'])
        return dict(native_va=va,boundaries=rows,uses=references,
                    accepted_entry=va in self.accepted,installed_entry=va in self.installed,
                    multiple_compiled_addresses={k:sorted(s) for k,s in names.items() if len(s)>1},
                    distinct_names=sorted({r['name'] for r in rows}))

    def graph(self,symbol):
        result = []
        for state in self.state(symbol):
            key = state['archive'],state['entry']
            row = self.bodies[key]
            uses = []
            for p in row['patches']:
                target = p['native_target']
                uses.append(dict(field=key[1]+p['offset'],kind=p['kind'],native=target,
                                 compiled=p['compiled_target'],basis=p['evidence'],
                                 installed_entry=target in self.installed,accepted_entry=target in self.accepted,
                                 boundaries=self.boundaries.get(target,[])))
            gaps = [{'site':r['site'],'reason':'unresolved indirect transfer'} for r in state['unresolved_transfers']]
            gaps.extend(dict(site=w['site'],reason='unknown indirect write target') for w in state['writes'] if w['target'] is None)
            result.append(dict(**state,dependencies=uses,next_checks=gaps))
        return result

    def audit(self):
        aliases,duplicates,initializers = {},[],{}
        reverse = defaultdict(set)
        missing_map = Counter()
        for va,rows in self.boundaries.items():
            symbols = {r['name'] for r in rows}
            if len(symbols)>1:
                aliases[va] = sorted(symbols)
            for carrier in CARRIERS:
                storage = [r for r in rows if r['archive']==carrier and r['kind'] in
                           ('native_class_reference_cell','retained_native_initialized_object_reference',
                            'retained_resource_import_cell','unique_complete_typed_constant',
                            'unique_complete_named_typed_initial_data','named_global_unique_import_cell')]
                cells = sorted({r['compiled'] for r in storage if r['compiled'] is not None})
                if len(cells)>1:
                    duplicates.append(dict(native_va=va,archive=carrier,compiled_candidates=cells))
                for cell in cells:
                    reverse[carrier,cell].add(va)
                for r in storage:
                    if not r['map_names']:
                        missing_map[carrier]+=1
            for r in rows:
                if 'initializer' in r:
                    initializers.setdefault(va,[]).append({k:r[k] for k in
                        ('archive','name','initializer','store','source_data_installed')})
        # Compare full installed spans, including accepted entries inside another interval.
        intervals = sorted(set(t for ranges in self.installed.values() for t in ranges))
        union = []
        for lo,hi in intervals:
            if union and lo<=union[-1][1]:
                union[-1][1]=max(hi,union[-1][1])
            else:
                union.append([lo,hi])
        starts = [r[0] for r in union]
        missing = {}
        for entry,ranges in self.accepted.items():
            for lo,hi in ranges:
                i=bisect_left(starts,lo+1)-1
                if i<0 or hi>union[i][1]:
                    missing.setdefault(entry,[]).append([lo,hi])
        indexed_tables = []
        table = self.proofs['vcl-setdown-20261118']['down_message']
        access = table['native_access']
        base = int.from_bytes(image_bytes(self.pe,access['field_va'],4),'little')
        for idx in access['index_values']:
            target = base+idx*access['scale']
            value = int.from_bytes(image_bytes(self.pe,target,access['access_bytes']),'little')
            if value!=table['compiled']['values'][idx]:
                raise ValueError('SetDown table value differs')
            indexed_tables.append(dict(name='DownMessage',index=idx,site=access['instruction_va'],
                target=target,offset=idx*access['scale'],width=access['access_bytes'],value=value))
        return dict(boundary_targets=len(self.boundaries),multiple_named_views=aliases,indexed_table_elements=indexed_tables,
                    candidate_duplicate_storage=duplicates,initializers=initializers,
                    conflicting_storage_targets=[dict(archive=c,compiled=ca,targets=sorted(targets))
                        for (c,ca),targets in reverse.items() if len(targets)>1],
                    storage_rows_without_map_name=dict(missing_map),
                    accepted_entries_missing_full_pascal_span=missing,
                    installed_entries_without_ledger_entry=sorted(self.installed.keys()-self.accepted.keys()))

    @cached_property
    def excluded(self):
        return document('decomp/experiments/official-vcl-142/excluded.json')

    def finding(self,symbol):
        refusals = [r for r in self.excluded if r['symbol'].casefold()==symbol.casefold()]
        results = []
        for r in refusals:
            match = re.fullmatch(r'unresolved_address_identity: ([\da-fA-F]+) -> ([\da-fA-F]+) \((\w+)\)',r.get('error',''))
            item = dict(symbol=r['symbol'],error=r.get('error'),status='unresolved',controls=[])
            results.append(item)
            if not match or len(r.get('hits',[]))!=1:
                continue
            ca,va = (int(i,16) for i in match.groups()[:2])
            for key,fn in self.bodies.items():
                if (key[0] not in EXAMPLES or key[1]!=r['hits'][0]['va'] or
                        fn['symbol']!=r['symbol'] or fn['compiled_va']!=r['compiled_va']):
                    continue
                for site in self.references.get(va,[]):
                    if (site['archive'],site['entry'])!=key or site['compiled_target']!=ca or site['kind']!=match[3]:
                        continue
                    ins = self.instructions[key][site['site']]
                    effect = old.describe_field(ins,site['field'],va)
                    if effect is None:
                        continue
                    proof = self.proofs[key[0]]
                    detail = proof.get('bindings',{}).get(str(ca))
                    if key[0]=='vcl-setdown-20261118':
                        detail = {k:v for k,v in proof['down_message'].items() if k in ('compiled','native','native_access')}
                    if key[0]=='forms-hints-20261118':
                        detail = {n:w['api'] for n,w in proof['assignment_witnesses'].items() if w['native']['va']==va}
                    if key[0]=='graphics-dpi-20261118':
                        detail = {n:w for n,w in proof['binding_evidence'].items()
                                  if w.get('native_va')==va or w.get('compiled_va')==ca}
                    if not detail:
                        continue
                    # Point into the immutable archived details, including large initializer/finalizer graphs.
                    item['controls'].append(dict(archive=key[0],site=site,effect=effect,
                        witness_sha256=sha256(canonical(detail)).hexdigest(),
                        basis=(detail if isinstance(detail,str) else detail.get('kind') or list(detail)[:4])))
            if item['controls']:
                item['status']='verified operand and independent archived binding'
                unit,method = r['symbol'].split('.',1)
                name = 'pascal-vcl-142/'+unit+'.pas'
                pin = self.proofs['official-vcl-142']['sources'][name]
                raw = checked(D/'recovered'/name,pin)
                _,routines = source_index(raw)
                item['source'] = dict(path='decomp/recovered/'+name,sha256=pin,
                                      declaration_lines=[body[0][0] for body in routines.get(method.casefold(),[])])
                item['next_check'] = ('Compare the table extent and every reachable index with the archived proof'
                    if any(c['effect'].get('index') for c in item['controls']) else
                    'Compare the declared cell and its independent producer or consumer before retry')
        return results


def library(evidence=None):
    evidence = evidence or ArchiveEvidence()
    origins = document(MATH+'source-origins.json')
    result = []
    for group in document(MATH+'selection.json')['groups']:
        folder,label = group['source_directory'],group['label']
        proof = document(MATH+'pass03/'+label+'/report.json')
        for item in group['inputs']:
            name = item['name']
            if not name.lower().endswith('.pas'):
                continue
            path = 'decomp/recovered/'+folder+'/'+name
            raw = (ROOT/path).read_bytes()
            adaptation = origins.get(label,{}).get(name)
            original = raw
            if adaptation:
                if sha256(raw).hexdigest()!=adaptation['adapted_sha256']:
                    raise ValueError('Changed adapted file '+path)
                for edit in reversed(adaptation['inverse_edits']):
                    original = original[:edit['start']]+b64decode(edit['original'])+original[edit['end']:]
            if sha256(original).hexdigest()!=item['sha256']:
                raise ValueError('Reference hash changed '+path)
            legie = None
            if label=='2006' and name in LEGIE_BLOBS:
                normalized = original.replace(b'\r\n',b'\n')
                if LEGIE_BLOBS[name] not in (git_id(original),git_id(normalized)):
                    raise ValueError('LEGIE blob differs '+name)
                legie = dict(revision=LEGIE,path='glscene/Source/Base/'+name,blob=LEGIE_BLOBS[name],
                    comparison='exact' if git_id(original)==LEGIE_BLOBS[name] else 'normalized LF',
                    license='Mozilla Public License',notice='glscene/Source/readme.htm',
                    notice_blob='e76745faf65dc0927816bbe6135ddf5f588281f0')
            definitions = [dict(symbol=f['symbol'],va=f['va'],map_key=f['map_key'],compiled_va=f['compiled_va'],
                                native_sha256=f['baseline_sha256'],**f['source_definition'])
                           for f in proof['functions'] if f['symbol'].split('.')[0].casefold()==Path(name).stem.casefold()]
            by_va = {f['va']:f for f in proof['functions']}
            for d in definitions:
                va = d['va']
                source = raw.decode('latin1').splitlines()[d['line_start']-1:d['line_end']]
                if (va not in evidence.installed or va not in evidence.accepted or not d['pascal_only']
                        or d['name'].casefold() not in ' '.join(source).casefold()
                        or sha256(image_bytes(evidence.pe,va,by_va[va]['size'])).hexdigest()!=d['native_sha256']):
                    raise ValueError('GLScene declaration/installed proof mismatch at '+hex(va))
            result.append(dict(project='GLScene',revision=group['revision'],path=path,
                sha256=sha256(raw).hexdigest(),reference_sha256=item['sha256'],adapted=bool(adaptation),
                component_notice='GLScene source notice in '+path,legie=legie,definitions=definitions))
    return result


def compiler_findings(query):
    path = D/'experiments/archive-evidence-20261119/compiler.json'
    controls = parse(path.read_bytes())
    if sha256(canonical(controls)).hexdigest()!='7654450716d605e7e01896e30a9e2846577ec6cec7ca3d4ccbe2661ead2aae11':
        raise ValueError('Archived compiler measurements changed')
    findings = [
        ('SetLiteralPools','literal or named constant loads a set from CODE; a typed set constant loads identical bits from DATA',
         ('LiteralMask','NamedMask','TypedMask')),
        ('SetMembershipPools','bit-test index and cmp bound change for a trimmed set literal; a folded full-range difference restores the ten-byte extent',
         ('StoredMask','TrimmedLiteral','FullRangeDifference'))]
    result = []
    for fixture,observation,names in findings:
        test = controls['fixtures'][fixture]
        if test['source_sha256']!=sha256(blob('decomp/tests/delphi/'+fixture+'.dpr')).hexdigest():
            raise ValueError('Compiler evidence source differs')
        methods = {n:test['routines'][n] for n in names}
        if query.casefold() in (fixture+' '+observation+' '+str(methods)).casefold():
            result.append(dict(control=fixture,observation=observation,profile='Delphi 7, {$O-}',
                               source_sha256=test['source_sha256'],methods=methods))
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_subparsers(dest='action',required=True)
    t = actions.add_parser('text')
    t.add_argument('query')
    t.add_argument('--substring',action='store_true')
    t.add_argument('--encoding',choices=('utf-16le','latin1','cp1251'),default='utf-16le')
    actions.add_parser('state').add_argument('symbol')
    actions.add_parser('graph').add_argument('symbol')
    actions.add_parser('finding').add_argument('symbol',nargs='+')
    actions.add_parser('compiler-finding').add_argument('query')
    actions.add_parser('bindings').add_argument('va',type=lambda v:int(v,0))
    actions.add_parser('audit')
    actions.add_parser('library').add_argument('query',nargs='?',default='')
    args = parser.parse_args(argv)
    evidence = ArchiveEvidence()
    if args.action=='text':
        result = evidence.text(args.query,args.substring,args.encoding)
    elif args.action=='state':
        result = evidence.state(args.symbol)
    elif args.action=='graph':
        result = evidence.graph(args.symbol)
    elif args.action=='finding':
        result = [r for symbol in args.symbol for r in evidence.finding(symbol)]
    elif args.action=='compiler-finding':
        result = compiler_findings(args.query)
    elif args.action=='bindings':
        result = evidence.binding(args.va)
    elif args.action=='audit':
        result = evidence.audit()
    else:
        term = args.query.casefold()
        result = [r for r in library() if term in r['path'].casefold()
                  or any(term in d['symbol'].casefold() for d in r['definitions'])]
    print(json.dumps(dict(snapshot=BASE,binary_sha256=old.IMAGE,source_credit=0,result=result),indent=2))


if __name__=='__main__':
    main()
