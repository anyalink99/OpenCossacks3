"""Read one immutable set of selection inputs per recovery scan."""
from bisect import bisect_left, bisect_right
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT/'decomp/recovered'
IMAGE = ROOT/'decomp/game/cossacks.exe'
INDEX = ROOT/'decomp/reference/native_index_v2.json'
IDR = ROOT/'derived/cossacks_idr.map'
LEGACY_PROFILE = 'legacy-fixed-image-compile-v0'
LEDGER = ROOT/'recovery/accepted.json'
BASELINE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
C_PROOFS = {
    'jpeg': ROOT/'decomp/experiments/jpeg-6b/proof.json',
    'zlib': ROOT/'decomp/experiments/zlib-104/exact-c-core-proof.json',
}

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def fingerprint(value):
    return digest(json.dumps(value, sort_keys=True, separators=(',',':')).encode())

def read(path):
    return json.loads(path.read_bytes())

class Intervals:
    def __init__(self, pairs):
        merged = []
        for start, end in sorted(pairs):
            if end <= start:
                raise ValueError(f'Invalid native interval {start:x}..{end:x}')
            if merged and start <= merged[-1][1]:
                merged[-1] = (merged[-1][0], max(merged[-1][1], end))
            else:
                merged.append((start, end))
        self.starts = [r[0] for r in merged]
        self.ends = [r[1] for r in merged]

    def overlaps(self, start, end):
        i = bisect_left(self.starts, end) - 1
        return i >= 0 and self.ends[i] > start

    def intersections(self, start, end):
        first = bisect_right(self.ends, start)
        last = bisect_left(self.starts, end)
        return [(max(start,a),min(end,b)) for a,b in zip(self.starts[first:last],self.ends[first:last])]

def source_cores(pe):
    from address_link import image_bytes
    records = []
    for library,path in C_PROOFS.items():
        proof = read(path)
        if proof.get('native_sha256',proof.get('binary_sha256')) != BASELINE:
            raise ValueError(f'Unrelated C proof: {path}')
        sections = proof['native'].get('layout',proof['native'])
        for name in ('_TEXT','_DATA'):
            row = sections[name]
            va,size = row['address'],row['size']
            if digest(image_bytes(pe,va,size)) != row['sha256']:
                raise ValueError(f'Changed native {library} {name}')
            records.append(dict(library=library,section=name,start=va,end=va+size,
                                proof=path.relative_to(ROOT).as_posix()))
    return records

def native_inputs(pe, project, coordination, selection_ref=None):
    """Selection against a local snapshot; never grants ownership or a claim."""
    claims = read(coordination)
    if not isinstance(claims.get('claims'),list) or not claims.get('remote_main'):
        raise ValueError('Expected a recovery.py sync snapshot with remote_main and claims')
    ledger = read(LEDGER)
    if selection_ref:
        ledger = json.loads(subprocess.check_output(['git','show',selection_ref+':recovery/accepted.json'],cwd=ROOT))
    remote = json.loads(subprocess.check_output(['git','show',claims['remote_main']+':recovery/accepted.json'],cwd=ROOT))
    if ledger['binary_sha256'] != BASELINE or remote['binary_sha256'] != BASELINE:
        raise ValueError('Selection ledger targets another EXE')
    accepted = [(a,b) for data in (ledger,remote) for row in data['functions'] for a,b in row['ranges']]
    installed = [(r['va'],r['va']+r['size']) for layer in (project['pascal'],*project['pascal_layers'])
                 for r in layer['functions']]
    active = [(a,b) for c in claims['claims'] if c['status'] in ('active','validating','publishing')
              for t in c['targets'] for a,b in t['ranges']]
    cores = source_cores(pe)
    blocked = Intervals(accepted+installed+active+[(r['start'],r['end']) for r in cores])
    return blocked,cores

def names_and_bounds():
    named = defaultdict(set)
    for offset,label,address in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$',
                                            IDR.read_text(encoding='latin1'),re.I|re.M):
        va = int(address,16)
        if int(offset,16)+0x401000 == va:
            named[label.casefold()].add(va)
    index = read(INDEX)['rows']
    owners = {}
    spans = []
    for r in index:
        ranges = [(p['start'],p['end']) for p in r['ranges']]
        if ranges:
            spans.extend((a,b,r['va']) for a,b in ranges)
            if len(ranges)==1 and ranges[0][0]==r['va']:
                owners[r['va']] = ranges[0][1]
    starts = sorted({r['va'] for r in index}|{a for v in named.values() for a in v})
    return dict(named),owners,sorted(spans),starts

def carrier_inventory(project, roots, units):
    """Index source files and carrier paths once, allowing distinct builds of one unit."""
    layers = defaultdict(list)
    for layer in (project['pascal'],*project['pascal_layers']):
        # Legacy layers without a profile build through the unchanged original
        # compiler; the marker only keeps their cache keys distinct.
        if layer.get('origin')=='stock_dcu' or layer.get('origin')!='recovered_pascal' and not layer.get('compiler_profile'):
            continue
        output = Path(layer.get('output_image',''))
        if output.suffix.casefold() != '.dll':
            continue
        sources = {s['path']:s['sha256'] for s in layer.get('sources',())}
        if not any(Path(s).suffix.casefold()=='.pas' and (not units or Path(s).stem.casefold() in units)
                   for s in sources):
            continue
        key = (layer['source_directory'].replace(chr(92),'/').strip('/').casefold(),output.stem.casefold())
        recipe = dict(module=layer.get('module'),sources=sources,profile=layer.get('compiler_profile') or LEGACY_PROFILE)
        if not any(item['sources']==sources and item['profile']==recipe['profile'] for item in layers[key]):
            layers[key].append(recipe)
    maps = sorted({p.resolve() for root in roots for p in (root.rglob('*.map') if root.is_dir() else (root,))})
    hashes = {}
    def file_digest(p):
        if p not in hashes:
            hashes[p] = digest(p.read_bytes()) if p.is_file() else None
        return hashes[p]
    seen = set()
    carriers = []
    skipped = []
    for mp in maps:
        dll = mp.with_suffix('.dll')
        if mp.parent.name.lower()!='build' or not dll.is_file() or not mp.is_file():
            continue
        # A source_directory may be nested (pascal-glscene-math/2003); match
        # the whole relative path and take the workspace above it.
        parts = [q.casefold() for q in mp.parent.parent.parts]
        found = [(directory,stem) for directory,stem in layers if stem==mp.stem.casefold()
                 and parts[-len(directory.split('/')):]==directory.split('/')]
        if len(found)!=1:
            continue
        directory,_ = found[0]
        recipes = layers[found[0]]
        folder = mp.parent.parent.parents[len(directory.split('/'))-1]
        matches = [r for r in recipes if all(
            h==file_digest(folder/path)==file_digest(PROJECT/path) for path,h in r['sources'].items())]
        if not matches:
            skipped.append(dict(path=str(mp),reason='source tree differs or is absent'))
            continue
        for recipe in matches:
            key = fingerprint((file_digest(mp),file_digest(dll),recipe['sources'],recipe['profile']))
            if key in seen:
                continue
            seen.add(key)
            paths = {Path(p).stem.lower():p for p in recipe['sources'] if p.lower().endswith('.pas')
                     and (not units or Path(p).stem.lower() in units)}
            carriers.append(dict(key=key,map=str(mp),map_hash=file_digest(mp),dll_hash=file_digest(dll),
                                 seed=recipe['module'],units=paths,source_hashes=recipe['sources']))
    return carriers,skipped
