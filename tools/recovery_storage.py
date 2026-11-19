"""Inspect archived VCL storage refusals using authenticated Delphi sources, DLL and MAP."""
import argparse
from bisect import bisect_left, bisect_right
from collections import defaultdict
from functools import lru_cache
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
D = ROOT / 'decomp'
EXP = D / 'experiments'
sys.path.insert(0, str(EXP / 'forms-hints-20261118'))
sys.path.insert(0, str(EXP / 'shared-batch-proof-20261118'))
from storage_query import old
from address_link import sha, image_bytes, relocation_types, load_pe, decode
from call_bindings import import_thunks
from library_batch import map_entries
from capstone.x86_const import X86_OP_IMM, X86_OP_REG


def read(path):
    return json.loads(path.read_bytes())


def checked(path, expected):
    raw = path.read_bytes()
    if sha(raw) != expected:
        raise ValueError('Input digest differs: '+str(path))
    return raw


TRIVIA = re.compile(r"//[^\n]*|\{[^}]*\}|\(\*.*?\*\)|'(?:''|[^'])*'", re.S)
HEADER = re.compile(r'^(?:class\s+)?(?:function|procedure|constructor|destructor)\s+([\w.]+)', re.I)
DECL = re.compile(r'^\s*([\w]+(?:\s*,\s*\w+)*)\s*:\s*([^;:=]+?)(?:\s*=\s*[^;]+)?;\s*$', re.I)


def source_index(raw):
    """Stock Delphi unit layout. Use top-level sections only, with a MAP check at lookup."""
    text = TRIVIA.sub(lambda m: re.sub(r'[^\r\n]', ' ',m[0]),raw.decode('latin1'))
    declarations, routines = defaultdict(list),defaultdict(list)
    implementation = variables = False
    owner = None
    for line_no,line in enumerate(text.splitlines(),1):
        tag = line.strip().casefold()
        if tag == 'implementation':
            implementation = True
        if not implementation or not tag:
            continue
        h = HEADER.match(line)
        if h:
            owner = h[1].casefold()
            routines[owner].append([])
            variables = False
        if owner:
            routines[owner][-1].append((line_no,line))
            if (line.casefold().startswith('end;') or
                    re.search(r'\b(?:forward|external)\b[^;]*;\s*$',line,re.I)):
                owner = None
            continue
        if line == line.lstrip():
            variables = tag == 'var'
        elif variables:
            m = DECL.fullmatch(line)
            if m:
                for name in re.split(r'\s*,\s*',m[1]):
                    declarations[name.casefold()].append(dict(name=name,line=line_no,type=m[2].strip()))
    return declarations,routines


def origin(insns, position, thunk, branch_targets=()):
    """Local static value at this instruction. Never infer runtime execution."""
    ins = insns[position]
    if ins.mnemonic != 'mov' or len(ins.operands)!=2:
        return dict(kind='unresolved')
    src = ins.operands[1]
    if src.type==X86_OP_IMM:
        return dict(kind='constant',value=src.imm)
    if src.type!=X86_OP_REG:
        return dict(kind='unresolved')
    reg=ins.reg_name(src.reg)
    prev=insns[position-1] if position and ins.address not in branch_targets else None
    if prev and prev.mnemonic=='call' and reg in ('eax','ax','al') and prev.operands[0].type==X86_OP_IMM:
        identity=thunk(prev.operands[0].imm)
        if identity:
            return dict(kind='import_result',dll=identity[0].decode(),api=identity[1].decode(),register=reg)
    if prev and prev.mnemonic=='xor' and prev.op_str==f'{reg}, {reg}':
        return dict(kind='constant',value=0)
    return dict(kind='register',register=reg)


def targets_by_field(pe):
    result=defaultdict(list)
    for at,kind in relocation_types(pe).items():
        if kind==3:
            result[int.from_bytes(image_bytes(pe,at,4),'little')].append(at)
    return result


def writable(pe,va):
    section=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
    return bool(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000)


def assignments(bodies, unit, writer_unit, short):
    """Keep qualified external writes. A local or parameter can shadow the global."""
    implementations=[body for body in bodies if any(re.match(r'^\s*begin\b',s,re.I) for _,s in body)]
    if len(implementations)!=1:
        return []
    body,=implementations
    start=next(i for i,(_,s) in enumerate(body) if re.match(r'^\s*begin\b',s,re.I))
    preamble='\n'.join(line for _,line in body[:start])
    shadow=bool(re.search(r'\b'+re.escape(short)+r'\s*(?:,\s*\w+)*\s*:',preamble,re.I))
    qualifier=re.escape(unit)+r'\s*\.\s*'
    if not shadow and unit.casefold()==writer_unit.casefold():
        qualifier='(?:'+qualifier+')?'
    pattern=r'(?<![\w.])'+qualifier+re.escape(short)+r'\s*:=\s*([^;]+)'
    return [dict(line=i,rhs=m[1].strip()) for i,line in body[start:]
            for m in re.finditer(pattern,line,re.I)]


class Archive:
    def __init__(self, home, receipt_sha256):
        self.home=home
        receipt=json.loads(checked(home/'producer.json',receipt_sha256))
        settings=receipt['context']['settings']
        self.folder=home/settings['source_directory']
        output=Path(settings['output_image'])
        build=self.folder/'build'
        def artifact(path):
            return checked(path,receipt['artifacts'][path.relative_to(home).as_posix()])
        self.built=load_pe(artifact(build/output))
        self.entries=map_entries(artifact(build/output.with_suffix('.map')).decode('latin1'),self.built)
        self.sources=receipt['context']['copied_inputs']
        self.native=load_pe(checked(D/'game/cossacks.exe',old.IMAGE))
        self.index=json.loads(checked(D/'reference/native_ranges.json',old.INDEX))
        self.index_sources()

    @classmethod
    def from_verified(cls, *, folder, sources, built, native, index, entries):
        """Use objects already authenticated by the running batch proof."""
        self=cls.__new__(cls)
        self.folder,self.sources,self.built=folder,sources,built
        self.native,self.index,self.entries=native,index,entries
        self.index_sources()
        return self

    def index_sources(self):
        self.ref=read(D/'reference/delphi7/manifest.json')
        self.names=defaultdict(set)
        self.reverse=defaultdict(set)
        for row in self.entries:
            self.names[row['segment'],row['symbol'].casefold()].add(row['address'])
            self.reverse[row['segment'],row['address']].add(row['symbol'])
        self.starts=sorted(a for s,a in self.reverse if s==1)
        self.idr=defaultdict(set)
        self.idr_names=defaultdict(set)
        seed=EXP/'official-vcl-142'
        idr=seed/'native-idr-evidence.map'
        pin=read(seed/'inputs-sha256.json')[idr.relative_to(D).as_posix()]
        for name,addr in re.findall(r'^\s*0001:[\da-fA-F]+\s+(\S+)_([\da-fA-F]{8})\s*$',
                                    checked(idr,pin).decode('latin1'),re.M):
            at=int(addr,16)
            self.idr[at].add(name)
            self.idr_names[name.casefold()].add(at)
        self.thunk=import_thunks(self.native)
        self.relocs=targets_by_field(self.native)
        self.compiled_relocs=targets_by_field(self.built)

    @lru_cache(maxsize=32)
    def source(self,unit):
        files=[k for k in self.sources if k.casefold()==unit.casefold()+'.pas']
        refs=[r for r in self.ref['files'] if r['path'].casefold()=='source/vcl/'+unit.casefold()+'.pas']
        if len(files)!=1 or len(refs)!=1:
            return {},{},dict(status='unavailable')
        path,ref=files[0],refs[0]
        raw=checked(self.folder/path,self.sources[path])
        reference=checked(D/'reference/delphi7'/ref['path'],ref['sha256'])
        decl,routines=source_index(raw)
        return decl,routines,dict(status='exact' if raw==reference else 'adapted',file=path,
            compiled_source_sha256=sha(raw),reference=ref['path'],reference_sha256=ref['sha256'],
            distribution=self.ref['distribution'],license='decomp/reference/delphi7/license.txt')

    def mapped_owner(self,entry):
        names=self.idr.get(entry,set())
        if len(names)!=1:
            return None,None
        name,=names
        addresses=self.names.get((1,name.casefold()),set())
        if len(addresses)!=1 or self.idr_names[name.casefold()]!={entry}:
            return name,None
        ca,=addresses
        return name,ca if len(self.reverse[1,ca])==1 else None

    @lru_cache(maxsize=128)
    def references(self,target):
        fields=sorted(self.relocs[target])
        sites=[]
        for fn in self.index['snapshot']['functions']:
            for lo,hi in fn['chunks']:
                within=fields[bisect_left(fields,lo):bisect_left(fields,hi)]
                if not within: continue
                name,ca=self.mapped_owner(fn['ea'])
                try:
                    insns=decode(image_bytes(self.native,lo,hi-lo),lo)
                except ValueError:
                    continue
                branches={i.operands[0].imm for i in insns if i.mnemonic.startswith('j')
                          and i.operands and i.operands[0].type==X86_OP_IMM}
                for pos,ins in enumerate(insns):
                    for field in within[bisect_left(within,ins.address):bisect_left(within,ins.address+ins.size)]:
                        access=old.describe_field(ins,field,target)
                        if not access: continue
                        site=dict(owner=name,entry=fn['ea'],instruction_va=ins.address,field_va=field,
                                  instruction=ins.mnemonic+' '+ins.op_str,**access)
                        if access['effect'] in ('write','read-modify-write'):
                            site['value']=origin(insns,pos,self.thunk,branches)
                            site['indexed_caller_count']=fn['callers']
                            prev=insns[pos-1] if pos else None
                            if (prev and ins.address not in branches and prev.mnemonic.startswith('j')
                                    and prev.mnemonic!='jmp' and prev.operands[0].type==X86_OP_IMM):
                                site['fallthrough_condition']=dict(branch_va=prev.address,
                                    branch=prev.mnemonic,skipped_if_taken_to=prev.operands[0].imm)
                        if ca is not None and lo==fn['ea']:
                            start=ca+ins.address-lo
                            end=bisect_right(self.starts,ca)
                            if end<len(self.starts) and start+ins.size<=self.starts[end]:
                                self.pair_site(site,ins,start,field-ins.address)
                        sites.append(site)
        owner_sets=defaultdict(set)
        for site in sites: owner_sets[site['field_va']].add(site['entry'])
        for site in sites:
            if len(owner_sets[site['field_va']])>1:
                site.pop('compiled_target',None)
                site.pop('compiled_instruction_va',None)
                site['owner_ambiguous']=True
        return sites

    @lru_cache(maxsize=128)
    def counterpart_targets(self,ca):
        """Check the reverse direction on overlapping, independently named code extents."""
        targets=set()
        for field in self.compiled_relocs.get(ca,()):
            i=bisect_right(self.starts,field)-1
            if i<0 or i+1==len(self.starts): continue
            start=self.starts[i]
            names=self.reverse[1,start]
            if len(names)!=1: continue
            name=next(iter(names)).casefold()
            native_entries=self.idr_names.get(name,set())
            if len(native_entries)!=1: continue
            entry,=native_entries
            if self.mapped_owner(entry)[1]!=start: continue
            chunks=self.index['ranges'].get(str(entry),{}).get('chunks',[])
            end=next((c['end'] for c in chunks if c['start']==entry),entry)
            size=min(end-entry,self.starts[i+1]-start)
            if not start<=field<=start+size-4: continue
            other=entry+(field-start)
            if relocation_types(self.native).get(other)!=3: continue
            target=int.from_bytes(image_bytes(self.native,other,4),'little')
            if any(s.get('compiled_target')==ca and s['field_va']==other for s in self.references(target)):
                targets.add(target)
        return sorted(targets)

    def pair_site(self,site,ins,start,offset):
        # Same named entry, displacement offset, opcode and operands on both
        # images. Only the single relocated address field may differ.
        if relocation_types(self.built).get(start+offset)!=3: return
        raw=image_bytes(self.built,start,ins.size)
        if raw[:offset]!=ins.bytes[:offset] or raw[offset+4:]!=ins.bytes[offset+4:]: return
        decoded=decode(raw,start)
        if len(decoded)!=1: return
        ca=int.from_bytes(raw[offset:offset+4],'little')
        left=old.describe_field(decoded[0],start+offset,ca)
        if left and all(site.get(k)==v for k,v in left.items()):
            site.update(compiled_target=ca,compiled_instruction_va=start)

    def query(self,symbol,ca,va):
        sites=self.references(va)
        names=sorted(self.reverse.get((2,ca),set()))
        candidates=[]
        for name in names:
            unit,_,short=name.partition('.')
            decl,_,source=self.source(unit)
            declarations=decl.get(short.casefold(),[])
            writes=[]
            for s in sites:
                if (s.get('compiled_target')!=ca or not s['owner'] or s['owner'].casefold()==symbol.casefold()
                        or s['effect']!='write' or s.get('base') or s.get('index') or s.get('segment')):
                    continue
                writer_unit,_,method=s['owner'].partition('.')
                _,writer_source,writer_revision=self.source(writer_unit)
                if writer_revision['status']!='exact': continue
                matches=assignments(writer_source.get(method.casefold(),[]),unit,writer_unit,short)
                if matches:
                    writes.append(dict(owner=s['owner'],instruction_va=s['instruction_va'],value=s['value'],
                                       indexed_caller_count=s['indexed_caller_count'],
                                       fallthrough_condition=s.get('fallthrough_condition'),assignment_candidates=matches))
            candidates.append(dict(symbol=name,declarations=declarations,source=source,other_writers=writes))
        paired={s['compiled_target'] for s in sites if 'compiled_target' in s}
        reverse=self.counterpart_targets(ca)
        caller_seen=any(s.get('compiled_target')==ca and (s['owner'] or '').casefold()==symbol.casefold()
                        and s['effect'] in ('read','write','read-modify-write') and s['access_bytes']
                        and not any(s.get(k) for k in ('base','index','segment')) for s in sites)
        status='unresolved'
        if len(names)>1 or len(paired)>1 or len(reverse)>1:
            status='ambiguous'
        elif candidates:
            c=candidates[0]
            if (self.names[2,c['symbol'].casefold()]=={ca} and len(c['declarations'])==1
                    and c['source']['status']=='exact' and caller_seen and c['other_writers']
                    and reverse==[va] and writable(self.built,ca) and writable(self.native,va)):
                status='corroborated_candidate'
        return dict(consumer=symbol,compiled_target=ca,native_target=va,map_names=names,candidates=candidates,
                    status=status,sites=sites,paired_targets=sorted(paired),reverse_targets=reverse,consumer_site=caller_seen,
                    unresolved_fields=sorted(set(self.relocs[va])-{s['field_va'] for s in sites}),
                    source_credit=0)


    def diagnose_pair(self,symbol,ca,va):
        """Add independent readers when the consumer is the only known writer."""
        q=self.query(symbol,ca,va)
        q['reader_witnesses']=[]
        if (q['status']!='unresolved' or len(q['candidates'])!=1 or not q['consumer_site']
                or q['paired_targets']!=[ca] or q['reverse_targets']!=[va]
                or not writable(self.built,ca) or not writable(self.native,va)):
            return q
        c,=q['candidates']
        name=c['symbol']
        if (len(c['declarations'])!=1 or c['source']['status']!='exact'
                or self.names[2,name.casefold()]!={ca}):
            return q
        unit,_,short=name.partition('.')
        _,routines,_=self.source(unit)
        direct=[s for s in q['sites'] if s.get('compiled_target')==ca
                and not any(s.get(k) for k in ('base','index','segment')) and s.get('owner')]
        readers=[s for s in direct if s['effect']=='read' and s['owner'].casefold()!=symbol.casefold()
                 and s['owner'].partition('.')[0].casefold()==unit.casefold()]
        writer=symbol.partition('.')[2].casefold()
        imports=[]
        for s in direct:
            if (s['owner'].casefold()!=symbol.casefold() or s['effect']!='write'
                    or s['value']['kind']!='import_result'): continue
            api=s['value']['api']
            stmt=assignments(routines.get(writer,[]),unit,unit,short)
            if not any(re.match(r'(?:\w+\.)?'+re.escape(api)+r'\s*\(',r['rhs'],re.I) for r in stmt): continue
            # Check the adjacent direct call and import thunk in the compiled image too.
            at=s['compiled_instruction_va']-5
            call=image_bytes(self.built,at,5)
            identity=import_thunks(self.built)(at+5+int.from_bytes(call[1:],'little',signed=True)) if call[0]==0xe8 else None
            if identity==(s['value']['dll'].encode(),api.encode()):
                imports.append(dict(api=api,store_va=s['instruction_va']))
        for s in readers:
            bodies=routines.get(s['owner'].partition('.')[2].casefold(),[])
            lines=[line for body in bodies for _,line in body]
            if not any(re.search(r'\b'+re.escape(short)+r'\b',line,re.I) for line in lines): continue
            returned=any(re.search(r'\bResult\s*:=\s*'+re.escape(short)+r'\s*;',line,re.I) for line in lines)
            if (returned and s['access_bytes']==4 and all(
                    image_bytes(pe,at,6)==b'\xa1'+addr.to_bytes(4,'little')+b'\xc3'
                    for pe,at,addr in ((self.native,s['instruction_va'],va),(self.built,s['compiled_instruction_va'],ca)))):
                q['reader_witnesses'].append(dict(reader=s['owner'],at=s['instruction_va'],basis='named result returned from relocated cell'))
            elif imports:
                q['reader_witnesses'].append(dict(reader=s['owner'],at=s['instruction_va'],
                    basis='named read and source assignment from matching import',producer=imports))
        if q['reader_witnesses']:
            q['status']='corroborated_reader_candidate'
        return q


def failure_diagnostic(archive,symbol,ca,va):
    q=archive.diagnose_pair(symbol,ca,va)
    return {k:q[k] for k in ('status','map_names','candidates','reader_witnesses','consumer_site',
                              'paired_targets','reverse_targets','source_credit')} | {
        'compiled':ca,'native':va,'next_check':('strict body replay with independently checked binding'
            if q['status'].startswith('corroborated_') else 'resolve competing or missing source/native witness')}


def refused_pairs():
    archive=EXP/'official-vcl-142/excluded.json'
    entries=read(ROOT/'recovery/knowledge.json')['refusals']
    receipt,=[r for r in entries if r['path']==archive.relative_to(ROOT).as_posix()]
    rows=defaultdict(list)
    for r in json.loads(checked(archive,receipt['sha256'])):
        m=re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \(image_memory\)',r.get('error',''),re.I)
        if m and len(r.get('hits',[]))==1:
            rows[r['symbol']].append(tuple(int(x,16) for x in m.groups()))
    return rows


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--carrier',type=Path,required=True)
    p.add_argument('--receipt-sha256',required=True)
    p.add_argument('--symbol',required=True)
    for name in ('compiled','native'):
        p.add_argument('--'+name,type=lambda s:int(s,0))
    a=p.parse_args()
    if (a.compiled is None)!=(a.native is None): p.error('Provide both addresses or neither')
    if a.compiled is None:
        pairs=refused_pairs().get(a.symbol,[])
        if len(pairs)!=1: p.error('Expected one archived refusal for this symbol; provide both addresses')
        a.compiled,a.native=pairs[0]
    print(json.dumps(Archive(a.carrier,a.receipt_sha256).diagnose_pair(a.symbol,a.compiled,a.native),indent=2))


if __name__=='__main__':
    main()
