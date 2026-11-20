"""Compare authenticated archived artifacts for two identical compiler recipes."""
import hashlib
import json
from pathlib import Path
import struct
import sys

import pe_trial
from pe_trial import archive
from library_batch import map_entries
from map_binding import MapBindings
from recovery_map_bounds import MapBounds
from address_link import relocation_types

ROOT = pe_trial.ROOT


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def load(store, event):
    key = event['key']
    folder = store.root/'entries/compile'/key
    inputs = archive.read(folder/'receipt.json')['payload']['inputs']
    if store.key('compile',inputs)!=key:
        raise ValueError('Unrecognized compiler cache entry')
    result, files = store.read(folder,'compile',key,inputs)
    if result['exit_code']:
        raise ValueError('Unsuccessful artifact')
    return inputs['compiler'], files['image.bin'], files['symbols.map']


class Artifact:
    def __init__(self, raw, map_bytes):
        self.image = archive.load_pe(raw)
        self.text = map_bytes.decode('utf8')
        self.symbols = MapBindings(self.text,self.image)
        self.bounds = MapBounds(self.text,self.image,map_entries(self.text,self.image))
        self.units = {}
        self.base = self.image.OPTIONAL_HEADER.ImageBase
        self.relocs = relocation_types(self.image)

    def observe(self, row):
        target = self.symbols.resolve(row)
        unit = row['map_symbol'].split('.')[0]
        if unit not in self.units:
            self.units[unit] = self.bounds.for_unit(unit)
        bound = self.units[unit].get(target)
        if bound is None:
            raise ValueError('No unique MAP bound for the resolved entry')
        limit = bound['upper_bound']
        hi = target+row['size']
        if hi > limit:
            raise ValueError('Body exceeds MAP bounds')
        raw = self.image.get_data(target-self.base,row['size'])
        if len(raw)!=row['size']:
            raise ValueError('Truncated body')
        relocs = [(va-target,kind) for va,kind in self.relocs.items() if target<=va<hi]
        return dict(address=target,upper_bound=limit,body=digest(raw),relocations=sorted(relocs))


def controls(rows, raw, map_bytes, artifact):
    row = rows[0]
    before = artifact.observe(row)
    # Keep controls in memory. No modified binary is emitted.
    rva = before['address']-artifact.base
    offset = artifact.image.get_offset_from_rva(rva)
    changed = bytearray(raw)
    changed[offset] ^= 1
    assert Artifact(bytes(changed),map_bytes).observe(row)['body']!=before['body']
    wrong = {**row,'link_proof':{'compiled_va':before['address']+1}}
    try:
        artifact.observe(wrong)
    except ValueError:
        pass
    else:
        raise ValueError('Changed binding passed')
    code_section = next(s for s in artifact.image.sections if s.Characteristics & 0x20)
    map_offset = rva-code_section.VirtualAddress+1
    inserted = f'\n 0001:{map_offset:08X} .ImpactBound\n'.encode()
    try:
        cut = Artifact(raw,map_bytes+inserted).observe(row)
    except ValueError as exc:
        if str(exc)!='Body exceeds MAP bounds':
            raise
    else:
        if cut['upper_bound']==before['upper_bound']:
            raise ValueError('Changed MAP bounds passed')
    detected = ['body hash','compiled address','MAP upper bound']
    for candidate in rows:
        observation = artifact.observe(candidate)
        if not observation['relocations']:
            continue
        delta,kind = observation['relocations'][0]
        rva = observation['address']+delta-artifact.base
        entry, = [entry for block in artifact.image.DIRECTORY_ENTRY_BASERELOC
                  for entry in block.entries if entry.rva==rva and entry.type==kind]
        pos = entry.struct.get_file_offset()
        changed = bytearray(raw)
        word, = struct.unpack_from('<H',raw,pos)
        struct.pack_into('<H',changed,pos,((2 if kind==3 else 3)<<12)|(word & 0xfff))
        probe = Artifact(bytes(changed),map_bytes).observe(candidate)
        if probe['body']!=observation['body'] or probe['relocations']==observation['relocations']:
            raise ValueError('Failed to isolate a relocation change')
        detected.append('relocation type with unchanged body')
        break
    return detected


def main(out):
    paths = [ROOT/'.local/r12results/original-1/artifact-timings.json',
             ROOT/'.local/r12bench/.local/baseline95/artifact-timings.json']
    traces = [[e for e in archive.read(p)['events'] if e['task']=='compile'] for p in paths]
    jobs = archive.read(ROOT/'.local/canonical-pe-cache-242d3222/artifacts/jobs.json')
    store = archive.backend.Store(ROOT/'.local/cache310')
    results = []
    used = set()
    for i,(a,b,job) in enumerate(zip(*traces,jobs,strict=True)):
        rows = [r for r in job['rows'] if 'map_symbol' in r and 'compiled_sha256' in r.get('link_proof',{})
                and r['size']>1]
        if len(rows)<4 or a['name'] in used or not a['name'].startswith('pascal'):
            continue
        recipe_a,dll_a,map_a = load(store,a)
        recipe_b,dll_b,map_b = load(store,b)
        if recipe_a!=recipe_b or digest(dll_b)!=job['image'] or digest(map_b)!=job['map']:
            raise ValueError('Unmatched archived recipes')
        if dll_a==dll_b or map_a==map_b:
            continue
        old,new = Artifact(dll_a,map_a),Artifact(dll_b,map_b)
        observed, comparable, unavailable = [], [], []
        for r in rows:
            try:
                left,right = old.observe(r),new.observe(r)
            except ValueError as error:
                unavailable.append(dict(symbol=r['map_symbol'],reason=str(error)))
                continue
            if right['body']!=r['link_proof']['compiled_sha256']:
                raise ValueError('New archived proof differs')
            observed.append(dict(va=r['va'],symbol=r['map_symbol'],
                                 changed=[k for k in left if left[k]!=right[k]],before=left,after=right))
            comparable.append(r)
        if len(comparable)<4:
            continue
        checks = controls(comparable,dll_b,map_b,new)
        results.append(dict(index=i,carrier=a['name'],keys=[a['key'],b['key']],
                            dll=[digest(dll_a),digest(dll_b)],map=[digest(map_a),digest(map_b)],
                            observations=observed,unavailable=unavailable,controls=checks))
        used.add(a['name'])
        if len(results)==2:
            break
    if len(results)!=2:
        raise ValueError('Two comparable archive pairs are required')
    archive.write(out/'impact.json',results)
    print('Artifact impact:',[(r['carrier'],len(r['observations']),
                              sum(not x['changed'] for x in r['observations'])) for r in results],flush=True)


if __name__=='__main__':
    main(Path(sys.argv[1]))
