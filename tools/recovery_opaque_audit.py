"""Map every effective opaque.bin read, then find evidence in tracked source files."""
import argparse
import bisect
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = Path(__file__).resolve().parents[1]
REC = ROOT / 'decomp/recovered'
sys.path.insert(0, str(ROOT/'decomp/toolchain/c3'))
from fixed_image import assemble
import pefile

COPY = re.compile(rb'^opaque (0x[\da-f]+), (0x[\da-f]+), (0x[\da-f]+)$', re.M)
TEXT_FORMATS = {'.pas','.dpr','.pp','.inc','.cpp','.c','.h','.hpp','.dfm','.rc','.glsl','.vert','.frag','.fx','.hlsl','.lfm'}
ASSETS = {'.bmp','.cur','.ico','.png','.jpg','.jpeg','.wav','.res','.manifest'}
PASCAL = re.compile(rb"'((?:[^'\r\n]|'')+)'")
CSTRING = re.compile(rb'"((?:[^"\\\r\n]|\\.)+)"')
NUMBER_ARRAY = re.compile(rb'(?is)\b(\w+)\s*:\s*(?:packed\s+)?array\s*\[[^\]\r\n]+\]\s*of\s+(byte|shortint|word|smallint|integer|longint|longword|cardinal)\s*=\s*\(([\s\d,$a-fx+-]+)\)\s*;')
def sha(data):
    return hashlib.sha256(data).hexdigest()
def read(path):
    return json.loads(path.read_bytes())
def put(path, obj):
    path.write_text(json.dumps(obj,ensure_ascii=True,indent=1)+'\n',encoding='ascii')
def spans(mask):
    return [(m.start(),m.end()) for m in re.finditer(b'\x01+',mask)]
def full(mask, start, size):
    return 0<=start and start+size<=len(mask) and mask.count(1,start,start+size)==size

def dependencies(manifest, native, workers, validate):
    opaque=(REC/'opaque.bin').read_bytes()
    if sha(opaque)!=manifest['opaque_sha256'] or len(opaque)!=len(native):
        raise ValueError('Opaque template hash or extent changed')
    mask=bytearray(b'\1')*len(opaque)
    chunks=sorted(manifest['chunks'],key=lambda r:r['file_offset'])
    previous=0
    for row in chunks:
        start=row['file_offset'];end=start+row['size']
        if not previous<=start<end<=len(mask):raise ValueError('Overlapping assembly chunks')
        previous=end
        body=(REC/row['source']).read_bytes()
        if sha(body)!=row['source_sha256']:raise ValueError('Changed assembly source: '+row['source'])
        mask[start:end]=bytes(end-start)
        for m in COPY.finditer(body.replace(b'\r\n',b'\n')):
            rel,off,n=(int(x,16) for x in m.groups())
            if off!=start+rel or not start<=off<off+n<=end:raise ValueError('Nonidentity opaque copy')
            mask[off:off+n]=b'\1'*n
    sys.path.insert(0,str(ROOT/'decomp/experiments/fixed-map-bindings-127'))
    from mixed_data_image import emit_source_strings, opaque_reads
    from functools import partial
    from operand_storage_fields import KEY as operand_fields, emit as emit_operands
    from typed_opaque_fields import all_fields, emit as emit_typed

    emit_source_fields = partial(emit_typed, emit_strings=emit_source_strings)

    def source_fields(chunk):
        return [*all_fields(chunk), *chunk.get(operand_fields, ())]

    if validate:
        with tempfile.TemporaryDirectory(prefix='opaque-',dir=ROOT/'.local') as tmp:
            stage=Path(tmp);(stage/'asm').mkdir()
            (stage/'opaque.bin').write_bytes(opaque.translate(bytes(i^255 for i in range(256))))
            def challenge(r):
                src=stage/r['source'];src.parent.mkdir(parents=True,exist_ok=True)
                shutil.copyfile(REC/r['source'],src)
                target=stage/(src.stem+'.bin')
                rc,log=assemble(REC/'tools/nasm.exe',src,target)
                if rc:raise ValueError(log)
                built=target.read_bytes();off=r['file_offset'];n=r['size']
                expected=bytes(v^(255 if k else 0) for v,k in zip(native[off:off+n],mask[off:off+n]))
                if built!=expected or sha(native[off:off+n])!=r['baseline_sha256']:
                    raise ValueError('Poison trace disagrees with static reads in '+r['source'])
                if source_fields(r):
                    produced=emit_operands(r,built,opaque_reads(src,r),emit_source_fields)
                    expected=bytearray(expected)
                    for item in source_fields(r):
                        i=item['offset'];j=i+item['size']
                        expected[i:j]=native[off+i:off+j]
                    if produced!=expected:raise ValueError('Poisoned source text mismatch')
            with ThreadPoolExecutor(max_workers=workers) as pool:list(pool.map(challenge,chunks))
    before=sum(mask)
    for r in chunks:
        for item in source_fields(r):
            off=r['file_offset']+item['offset'];size=item['size']
            if not full(mask,off,size):raise ValueError('Source string overwrites generated data')
            mask[off:off+size]=bytes(size)
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        for r in layer['functions']:
            off=r['file_offset'];mask[off:off+r['size']]=bytes(r['size'])
    # SetDown is installed by the ordinary mixed build; EPSILON2 has a separate frontend.
    if any(l.get('module')=='vcl-setdown-20261118' for l in manifest['pascal_layers']):
        from importlib import import_module
        sys.path.insert(0,str(ROOT/'decomp/experiments/fixed-map-bindings-127'))
        binding=import_module('setdown_data')
        mask[binding.OFFSET:binding.OFFSET+binding.SIZE]=bytes(binding.SIZE)
    for lo,hi in spans(mask):
        if opaque[lo:hi]!=native[lo:hi]:raise ValueError('Remaining input differs from native at '+hex(lo))
    return mask,before

def source_index():
    names=subprocess.check_output(['git','ls-files','-z'],cwd=ROOT).decode('utf-8').split('\0')
    texts=defaultdict(set);whole=defaultdict(list);arrays=[];count=Counter()
    for name in sorted(set(names)-{''}):
        ext=Path(name).suffix.lower()
        if ext=='.json' and name.startswith('decomp/recovered/source-'):
            def index_text(v):
                if isinstance(v,str):
                    for encoding in ('utf-8','cp1251'):
                        try:texts[v.encode(encoding)].add(name)
                        except UnicodeEncodeError:pass
                elif isinstance(v,dict):
                    for value in v.values():index_text(value)
                elif isinstance(v,list):
                    for value in v:index_text(value)
            index_text(read(ROOT/name));count[ext]+=1
            continue
        if ext not in TEXT_FORMATS|ASSETS or name.startswith(('decompiled/','derived/')):continue
        raw=(ROOT/name).read_bytes()
        count[ext]+=1
        if ext in ASSETS:
            if len(raw)>=8:whole[sha(raw)].append((name,len(raw),raw))
            continue
        matches=CSTRING if ext in {'.c','.cpp','.h','.hpp','.rc','.glsl','.vert','.frag','.fx','.hlsl'} else PASCAL
        for m in matches.finditer(raw):
            t=m[1]
            if matches is PASCAL:t=t.replace(b"''",b"'")
            if 1<=len(t)<=8192:texts[t].add(name)
        if ext in {'.pas','.dpr','.pp','.inc'}:
            for m in NUMBER_ARRAY.finditer(raw):
                width={b'byte':1,b'shortint':1,b'word':2,b'smallint':2}.get(m[2].lower(),4)
                try:
                    values=[int(x.strip().replace(b'$',b'0x'),0) for x in m[3].split(b',') if x.strip()]
                    encoded=b''.join(int(x).to_bytes(width,'little',signed=x<0) for x in values)
                except (ValueError,OverflowError):continue
                if len(encoded)>=8 and len(set(encoded))>=3:arrays.append((name,m[1].decode(),encoded))
    return texts,whole,arrays,count

def occurrences(native,mask,raw):
    at=-1
    while True:
        at=native.find(raw,at+1)
        if at<0:return
        if full(mask,at,len(raw)):yield at

def audit(output,workers=2,challenge=False,manifest=None,manifest_digest=None):
    output.mkdir(parents=True,exist_ok=True)
    from project_manifest import ensure
    ensure(REC)
    m=manifest if manifest is not None else read(REC/'project.json');native=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    if sha(native)!=m['original_sha256']:raise ValueError('Native image differs')
    pe=pefile.PE(data=native,fast_load=True);base=pe.OPTIONAL_HEADER.ImageBase
    mask,before=dependencies(m,native,workers,challenge)
    ranges=spans(mask);texts,assets,arrays,counts=source_index()
    matches={};plan=defaultdict(dict);refs=defaultdict(list);extra=[]
    def record(off,n,kind,paths):
        key=(off,n,kind)
        if key not in matches:matches[key]=dict(offset=off,size=n,kind=kind,sources=sorted(paths))
    def va(off):
        return pe.get_rva_from_offset(off)+base
    # Scan every possible AnsiString header, including short and repeated strings.
    header=re.compile(rb'(?=\xff\xff\xff\xff)')
    for h in header.finditer(native):
        a=h.start()
        if a+9>len(native):continue
        n=int.from_bytes(native[a+4:a+8],'little')
        if not 1<=n<=len(native)-a-9 or native[a+8+n]!=0 or not full(mask,a,n+9):continue
        raw=native[a+8:a+8+n];paths=texts.get(raw)
        if paths:
            record(a,n+9,'delphi_ansistring',paths);refs[va(a+8)]=[]
    for l in [m['pascal'],*m['pascal_layers']]:
        if l.get('origin')=='stock_dcu':continue
        for f in l['functions']:
            for patch in f.get('link_proof',{}).get('patches',[]):
                ptr=patch.get('native_target')
                if ptr not in refs or patch['relative'] or patch['width']!=4:continue
                refs[ptr].append((l.get('module'),f['va'],patch['offset']))
                if not f.get('map_symbol') or not f.get('unit') or l.get('compiler_profile')!='d7-save-closure-no-carrier-assert-literals-v1':continue
                off=pe.get_offset_from_rva(ptr-base);size=int.from_bytes(native[off-4:off],'little')
                path=l['source_directory']+'/'+f['unit']+'.pas'
                if 'decomp/recovered/'+path in texts[native[off:off+size]] and native[off:off+size].isascii() and all(32<=b<=126 for b in native[off:off+size]):
                    plan[l['module']].setdefault(ptr,[ptr,f['va'],patch['offset'],size])
    for (off,size,kind),r in list(matches.items()):
        if kind=='delphi_ansistring':r['installed_references']=refs[va(off+8)]
    # Other evidence classes are leads and carry zero source credit until ownership is proved.
    for w,kind in [(1,'cstring'),(2,'utf16_string')]:
        pattern=rb'[\x20-\x7e]{4,}\x00' if w==1 else rb'(?:[\x20-\x7e]\x00){4,}\x00\x00'
        for hit in re.finditer(pattern,native):
            raw=hit[0][:-w:w];paths=texts.get(raw)
            if paths and full(mask,hit.start(),len(hit[0])):record(hit.start(),len(hit[0]),kind,paths)
    for group in assets.values():
        name,n,raw=group[0]
        for off in occurrences(native,mask,raw):record(off,n,'complete_asset',[g[0] for g in group])
    for name,symbol,raw in arrays:
        for off in occurrences(native,mask,raw):
            key=(off,len(raw),'typed_integer_array')
            record(*key,[name])
            if name not in matches[key]['sources']:matches[key]['sources'].append(name)
            matches[key].setdefault('symbols',[]).append([name,symbol])
    sys.path.insert(0,str(ROOT/'decomp/experiments/opaque-source-audit-20261122'))
    import imports, rtti_names, resource_matches
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT'],pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_RESOURCE']])
    for off,n,paths in resource_matches.matches(ROOT,pe,mask,assets):
        record(off,n,'compiled_resource_only',paths)
    named_imports,_=imports.targets(ROOT,pe,mask)
    for row in named_imports+rtti_names.targets(ROOT,pe,mask):
        record(row['offset'],row['size'],row['kind'],[row['source']])
        matches[row['offset'],row['size'],row['kind']]['symbol']=row['text']
    for f in read(ROOT/'recovery/accepted.json')['functions']:
        for lo,hi in f['ranges']:
            off=pe.get_offset_from_rva(lo-base)
            for a,b in spans(mask[off:off+hi-lo]):
                record(off+a,b-a,'accepted_code_still_copied',[f.get('module','accepted ledger')])
    hits=bytearray(len(mask));kinds=defaultdict(list)
    for (off,n,k),item in sorted(matches.items()):
        hits[off:off+n]=b'\1'*n;kinds[k].append((off,n))
    def measure(intervals):
        union=bytearray(len(mask))
        for a,n in intervals:union[a:a+n]=b'\1'*n
        return sum(union)
    summary=dict(image_bytes=len(mask),opaque_sha256=m['opaque_sha256'],image_sha256=sha(native),
                 manifest_sha256=manifest_digest or sha((REC/'project-manifest.json').read_bytes()),assembly_chunks=len(m['chunks']),
                 assembly_poison_verified=challenge,opaque_before_pascal_and_data=before,
                 copied_bytes=sum(mask),copied_intervals=len(ranges),matched_union_bytes=sum(hits),
                 unmatched_copied_bytes=sum(mask)-sum(hits),candidates_by_kind={k:dict(records=len(v),union_bytes=measure(v)) for k,v in sorted(kinds.items())},
                 source_files_by_extension=dict(sorted(counts.items())),source_files=sum(counts.values()),
                 source_credit_from_matches=0)
    put(output/'summary.json',summary);put(output/'copied-ranges.json',ranges)
    put(output/'matches.json',[matches[k] for k in sorted(matches)])
    put(output/'bound-literals.json',{k:list(v.values()) for k,v in sorted(plan.items())})
    print(json.dumps(summary,ensure_ascii=True),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--output',required=True,type=Path)
    ap.add_argument('--challenge',action='store_true');ap.add_argument('--workers',type=int,choices=range(1,9),default=2)
    args=ap.parse_args();audit(args.output,args.workers,args.challenge)
