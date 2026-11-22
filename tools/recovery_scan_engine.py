"""Source-aware, read-only screening of one Delphi DLL/MAP against the pinned native image."""
from bisect import bisect_left, bisect_right
from collections import Counter, defaultdict
from functools import lru_cache
import importlib.util
from pathlib import Path
import re
import sys

from recovery_scan_inputs import BASELINE, IMAGE, PROJECT, ROOT, digest
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import capstone
from address_link import (LinkFailure, address_fields, decode, image_bytes, prove_body,
                          relocation_types, replay_link)
from graph_link import bounded_body as graph_bounded_body
import d7_frames_bounds

FRAME_FALLBACK = ('graph_segment_or_seh_reference', 'recovery_seh_')


def bounded_body(pe, address, upper, profile='recovery', finally_handlers=()):
    """Ordinary bounds first; Delphi frame shapes fall back to the versioned frames profile.

    The fallback only widens which FS instructions may appear inside a body
    (paired finally frames, constructor frame removal). Proofs stay ordinary
    prove_body/replay_link proofs over the same bytes.
    """
    try:
        return graph_bounded_body(pe, address, upper, profile=profile, finally_handlers=finally_handlers)
    except LinkFailure as exc:
        if profile != 'recovery' or not str(exc).startswith(FRAME_FALLBACK):
            raise
    code, fields, _ = d7_frames_bounds.bounded(pe, address, upper, finally_handlers)
    return code, fields
from library_batch import map_entries
from recovery_map_bounds import MapBounds
from recovery_pe_index import load_indexed_pe
from recovery_scan_profiles import Profiles
import recovery_scan_imports as imports

MODULE = ROOT/'decomp/experiments/rtl-probe123-batch-20261120/verify.py'
spec = importlib.util.spec_from_file_location('_recovery_source_declarations',MODULE)
declarations = importlib.util.module_from_spec(spec)
spec.loader.exec_module(declarations)

def load_image():
    data = IMAGE.read_bytes()
    if digest(data)!=BASELINE:
        raise ValueError('Native image differs from baseline')
    return load_indexed_pe(data)

def read_carrier(item):
    path = Path(item['map'])
    mp,dll = path.read_bytes(),path.with_suffix('.dll').read_bytes()
    if digest(mp)!=item['map_hash'] or digest(dll)!=item['dll_hash']:
        raise ValueError(f'Carrier changed during scan: {path}')
    image = load_indexed_pe(dll)
    text = mp.decode('cp1252').replace('\r\n','\n')
    entries = map_entries(text,image)
    return image,text,entries

def prefix(image,relocs,decoder,start,upper):
    """Mask only address operands. Keep the position of a concrete searchable byte run."""
    data = image_bytes(image,start,min(64,upper-start))
    masked = set()
    end = 0
    for ins in decoder.disasm(data,start):
        at = ins.address-start
        end = at+ins.size
        if ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP):
            if ins.imm_size:
                masked.update(range(at+ins.imm_offset,at+ins.imm_offset+ins.imm_size))
        for i in range(at,end):
            if relocs.get(start+i)==3:
                masked.update(range(i,i+4))
        if ins.group(capstone.CS_GRP_RET):
            break
    runs = []
    pos = 0
    for stop in sorted({i for i in masked if i<end}|{end}):
        if stop-pos >= 8:
            runs.append((pos,data[pos:stop]))
        pos = stop+1
    if not runs:
        return None
    off,needle = max(runs,key=lambda r:len(r[1]))
    return off,needle,tuple((i,data[i]) for i in range(end) if i not in masked)

class SignatureSearch:
    def __init__(self,image):
        self.segments = [(image.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
                          s.get_data()[:s.Misc_VirtualSize]) for s in image.sections if s.Characteristics & 0x20000000]
        self.hits = {}
        self.requests = 0

    def find(self, signature):
        offset,needle,fixed = signature
        self.requests += 1
        if needle not in self.hits:
            hits = []
            for index,(_,data) in enumerate(self.segments):
                hit = data.find(needle)
                while hit>=0:
                    hits.append((index,hit))
                    hit = data.find(needle,hit+1)
            self.hits[needle] = hits
        for index,hit in self.hits[needle]:
            base,data = self.segments[index]
            pos = hit-offset
            if pos>=0 and pos+fixed[-1][0]<len(data) and all(data[pos+i]==value for i,value in fixed):
                yield base+pos

def discover(item, names, blocked, search, min_size, anonymous):
    image,text,entries = read_carrier(item)
    bounds = MapBounds(text,image,entries)
    decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    decoder.detail = True
    rows = []
    diagnostics = {}
    for unit in sorted(item['units']):
        try:
            methods = bounds.for_unit(unit)
        except LinkFailure as exc:
            diagnostics[unit]=str(exc)
            continue
        name_counts=Counter(method['name'].casefold() for method in methods.values())
        for ca,method in methods.items():
            high = method['upper_bound']
            if high-ca<min_size:
                continue
            name = unit+'.'+method['name'].casefold()
            named = names.get(name,set())
            targets = {a for a in named if not blocked.overlaps(a,a+1)}
            # An anonymous match still needs independent native ownership before installation.
            if anonymous and not named:
                sig = prefix(image,relocation_types(image),decoder,ca,high)
                if sig:
                    targets.update(a for a in search.find(sig) if a%4==0 and not blocked.overlaps(a,a+1))
            for va in sorted(targets):
                rows.append((name,ca,high,va,named=={va} and name_counts[method['name'].casefold()]==1))
    return rows,diagnostics

def init_worker(common):
    global NATIVE, NATIVE_IMPORTS, COMMON, SPAN_STARTS, SPAN_PREFIX_MAX
    NATIVE = load_image()
    NATIVE_IMPORTS = imports.UniqueThunks(NATIVE)
    COMMON = common
    SPAN_STARTS = [a for a,b,owner in common['spans']]
    SPAN_PREFIX_MAX = []
    high = 0
    for a,b,owner in common['spans']:
        high=max(high,b)
        SPAN_PREFIX_MAX.append(high)

def conflicting_owner(va,end):
    spans=COMMON['spans']
    i=bisect_left(SPAN_STARTS,end)-1
    while i>=0 and SPAN_PREFIX_MAX[i]>va:
        a,b,owner=spans[i]
        if owner!=va and b>va:
            return True
        i-=1
    return False

@lru_cache(maxsize=128)
def source(path,expected):
    if digest(path.read_bytes())!=expected:
        raise RuntimeError('Pascal source changed during scan: '+str(path))
    return declarations.source_index(path)

def line_tables(text,image):
    base=image.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in image.sections if s.Characteristics&0x20)
    heads=list(re.finditer(r'^Line numbers for (\S+?)\([^\n]*\)',text,re.M|re.I))
    result=defaultdict(list)
    for i,h in enumerate(heads):
        end=heads[i+1].start() if i+1<len(heads) else len(text)
        result[h[1].casefold()].extend((base+int(off,16),int(line)) for line,off in
                                       re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})',text[h.end():end]))
    return result

def unique_bindings(entries, native_names):
    mapped = defaultdict(set)
    for row in entries:
        if row['segment']==1:
            mapped[row['symbol'].casefold()].add(row['address'])
    by_address=defaultdict(set)
    for label,vas in mapped.items():
        targets=native_names.get(label,())
        if len(vas)==len(targets)==1:
            by_address[next(iter(vas))].add(next(iter(targets)))
    return {ca:next(iter(targets)) for ca,targets in by_address.items() if len(targets)==1}

@lru_cache(maxsize=1)
def _project():
    import json
    return json.loads((PROJECT/'project.json').read_bytes())


def run_carrier(item, candidates, min_size):
    image,text,entries=read_carrier(item)
    lines=line_tables(text,image)
    known=unique_bindings(entries,COMMON['names'])
    # GLScene carriers vs the renamed OSW fork: rename-aware names, class headers and
    # installed proved symbols (see recovery_osw_bindings). Exact names win on conflict.
    import recovery_osw_bindings as osw
    extra=dict(osw.renamed_name_bindings(entries,COMMON['names']))
    extra.update(osw.class_header_bindings(image,NATIVE)[0])
    extra.update(osw.installed_symbol_bindings(entries,image,NATIVE,_project())[0])
    known={**extra,**known}
    handlers=(0x404d1c,) if 0x404d1c in known.values() else ()
    rebuilt_handlers=tuple(ca for ca,va in known.items() if va in handlers)
    compiled_cache={}
    native_cache={}
    profiles=Profiles(image,NATIVE,entries,known)
    compiled_imports=imports.UniqueThunks(image)
    def lookup(a,b,kind):
        if COMMON.get('use_imports',True):
            return imports.witness(compiled_imports,NATIVE_IMPORTS,a,b,kind)
    rows=[]
    for name,ca,top,va,named in candidates:
        row=dict(symbol=name,compiled=ca,va=va,carrier=item['key'],seed=item['seed'])
        native_top=COMMON['owners'].get(va)
        try:
            if ca not in compiled_cache:
                compiled_cache[ca]=bounded_body(image,ca,top,profile='recovery',finally_handlers=rebuilt_handlers)
            code,compiled_fields=compiled_cache[ca]
            if len(code)<min_size or COMMON['blocked'].overlaps(va,va+len(code)):
                continue
            if native_top is None:
                idx=bisect_right(COMMON['starts'],va)
                if idx==len(COMMON['starts']):
                    raise ValueError('No independent native upper bound')
                native_top=COMMON['starts'][idx]
            if va not in native_cache:
                native_cache[va]=bounded_body(NATIVE,va,native_top,profile='recovery',finally_handlers=handlers)
            raw,native_fields=native_cache[va]
            if len(raw)!=len(code) or conflicting_owner(va,va+len(raw)):
                raise ValueError('Native size or ownership differs')
            unit=name.partition('.')[0]
            path=item['units'][unit]
            decl=declarations.source_owner(source(PROJECT/path,item['source_hashes'][path]),
                                           lines[unit],name,ca,len(code))
            ordered=decode(code,ca)
            left=address_fields(ordered,ca,image)
            right=address_fields(decode(raw,va),va,NATIVE)
            # First test the real bindings. An unresolved pair can be inserted into a
            # separate diagnostic trial to enumerate later blockers, never into a proof.
            trial=dict(known)
            missing=[]
            witnesses=[]
            while True:
                try:
                    patches=prove_body(code,ca,image,raw,va,NATIVE,trial,finally_handlers=handlers)
                    break
                except LinkFailure as exc:
                    match=re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)',str(exc))
                    if not match:
                        raise
                    a,b=int(match[1],16),int(match[2],16)
                    if a in trial or not any(l.target==a and r.target==b for l,r in zip(left,right)):
                        raise ValueError('Conflicting or repeated operand identity') from exc
                    trial[a]=b
                    evidence=lookup(a,b,match[3])
                    if evidence:
                        witnesses.append(evidence)
                    else:
                        missing.append((a,b,match[3]))
            row.update(size=len(code),missing=missing,declaration=decl)
            if witnesses:
                row['operand_witnesses']=witnesses
            if not named or COMMON['owners'].get(va)!=va+len(raw):
                row.update(status='deferred',reason='Independent native entry and complete owned interval required')
            else:
                proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=digest(code),
                           native_sha256=digest(raw),instruction_sizes=[i.size for i in ordered],patches=patches,
                           compiled_finally_handlers=list(rebuilt_handlers))
                if replay_link(code,ca,image,va,proof)!=raw:
                    raise ValueError('Strict replay differs')
                if missing:
                    row['status']='blocked'
                else:
                    row.update(status='ready',proof=proof,code=code.hex(),native=raw.hex(),
                               compiled_upper=top,native_upper=native_top,
                               compiled_fields=[vars(f) for f in compiled_fields],
                               native_fields=[vars(f) for f in native_fields])
        except (ValueError,KeyError,IndexError,AttributeError) as exc:
            row.update(status='deferred',reason=str(exc) or type(exc).__name__)
        if row['status']=='deferred' and named and va in COMMON['owners']:
            # A complete independent native interval is required before an advanced
            # profile may enter either actionable queue.
            owned_end=COMMON['owners'][va]
            if not COMMON['blocked'].overlaps(va,owned_end) and not conflicting_owner(va,owned_end):
                unit=name.partition('.')[0]
                path=item['units'][unit]
                def declaration(size):
                    return declarations.source_owner(source(PROJECT/path,item['source_hashes'][path]),
                                                     lines[unit],name,ca,size)
                try:
                    extra=profiles.resolve(ca,top,va,owned_end,known,lookup,min_size,
                                           lambda size: va+size==owned_end,declaration)
                    if extra:
                        row.pop('reason',None)
                        row.pop('operand_witnesses',None)
                        row.update(extra)
                except (ValueError,KeyError,IndexError) as error:
                    row['profile_refusal']=str(error)
        rows.append(row)
    return rows
