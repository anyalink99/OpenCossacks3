"""Compare the production PE loader and read-only binding checks on saved artifacts."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter

from pe_cache import LastParsedImage

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for folder in ('fixed-map-bindings-127','archive-retry-pe-20261120'):
    sys.path.insert(0,str(HERE.parent/folder))
from pe_benchmark import load_pe, peak_mib, backend
from install import MapCache, exported_body, pascal_sets


def digest(data):
    return sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def write(path, value):
    path.write_text(json.dumps(value,indent=2)+'\n',encoding='utf8')


def slim_body(row):
    fields = ('va','size','name','map_symbol')
    output = {k:row[k] for k in fields if k in row}
    if 'link_proof' in row:
        proof = row['link_proof']
        output['link_proof'] = {k:proof[k] for k in ('compiled_va','compiled_sha256') if k in proof}
    return output


def capture(archive, cache, folder):
    manifest_path = archive/'decomp/recovered/project.json'
    manifest_raw = manifest_path.read_bytes()
    manifest = json.loads(manifest_raw)
    report_folder = archive/'.local/baseline95'
    receipt = read(report_folder/'current.json')
    trace_path = report_folder/'artifact-timings.json'
    trace_raw = trace_path.read_bytes()
    trace = json.loads(trace_raw)
    if trace['nonce'] != receipt['request_nonce'] or trace['nonce'] != 'ranges-3':
        raise ValueError('Wrong archived build')
    existing = (archive/'decomp/recovered/build/cossacks.exe').read_bytes()
    reference = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    if not (receipt['whole_file_byte_exact'] and len(existing)==receipt['size']==manifest['original_size']
            and digest(existing)==receipt['sha256']==manifest['original_sha256'] and existing==reference):
        raise ValueError('Existing EXE or archive receipt differs')

    store = backend.Store(cache)
    by_key = {}
    layers = iter(enumerate(pascal_sets(manifest)))
    skip_fields = {'functions','skipped','claim','sources','origin','module'}
    jobs, omitted = [], []
    for event in trace['events']:
        if event['task']!='compile':
            continue
        if not (event['hit'] and event['passed']):
            raise ValueError('Unverified compiler event')
        key = event['key']
        if key not in by_key:
            path = cache/'entries'/'compile'/key
            inputs = read(path/'receipt.json')['payload']['inputs']
            if store.key('compile',inputs)!=key:
                raise ValueError('Wrong compiler key')
            result, files = store.read(path,'compile',key,inputs)
            if result['exit_code']:
                raise ValueError('Unsuccessful archived compiler job')
            raw, map_data = files['image.bin'],files['symbols.map']
            image_id, map_id = digest(raw),digest(map_data)
            for identity,ext,data in ((image_id,'.pe',raw),(map_id,'.map',map_data)):
                artifact = folder/(identity+ext)
                if not artifact.exists():
                    artifact.write_bytes(data)
            by_key[key] = inputs['compiler']['settings'],image_id,map_id
        settings,image_id,map_id = by_key[key]
        for index,layer in layers:
            if {k:v for k,v in layer.items() if k not in skip_fields} == settings:
                break
            omitted.append([index,layer['source_directory'],sum('map_symbol' in r for r in layer['functions'])])
        else:
            raise ValueError('Compile trace cannot be aligned with the manifest')
        rows = [slim_body(row) for row in layer['functions']]
        jobs.append(dict(image=image_id,map=map_id,rows=rows))
    if len(jobs)!=492 or len(by_key)!=295 or next(layers,None) is not None or len(omitted)!=11:
        raise ValueError('Wrong archived cohort')
    write(folder/'jobs.json',jobs)
    return dict(whole_exe_archive=dict(size=len(existing),sha256=receipt['sha256'],byte_equal=True),
                manifest_sha256=digest(manifest_raw),trace_sha256=digest(trace_raw),omitted_layers=omitted)


def sample(folder, cached):
    parses = 0
    def parse(data):
        nonlocal parses
        parses += 1
        return load_pe(data)
    loader = LastParsedImage(parse) if cached else parse
    maps = MapCache()
    observations = sha256()
    bindings = map_bindings = sha_checks = 0
    pe_seconds = 0.
    start = perf_counter()
    for job in read(folder/'jobs.json'):
        raw = (folder/(job['image']+'.pe')).read_bytes()
        if digest(raw)!=job['image']:
            raise ValueError('Modified PE image')
        tick = perf_counter()
        image = loader(raw)
        pe_seconds += perf_counter()-tick
        index = None
        if any('map_symbol' in row for row in job['rows']):
            index = maps.load(folder/(job['map']+'.map'),image)
        for row in job['rows']:
            proof = row.get('link_proof')
            if 'map_symbol' in row:
                target = index.resolve(row)
                map_bindings += 1
            else:
                try:
                    target = exported_body(image,row['name'])
                except ValueError:
                    if not proof:
                        raise
                    target = proof['compiled_va']
            code = image.get_data(target-image.OPTIONAL_HEADER.ImageBase,row['size'])
            if len(code)!=row['size']:
                raise ValueError('Truncated bound body')
            body_hash = digest(code)
            if proof and 'compiled_sha256' in proof:
                if body_hash!=proof['compiled_sha256'] or target!=proof['compiled_va']:
                    raise ValueError(f"Archived compiled proof differs at {row['va']:#x}")
                sha_checks += 1
            observations.update(f"{row['va']}:{target}:{body_hash}\n".encode())
            bindings += 1
    return dict(cached=cached,parses=parses,hits=492-parses,pe_seconds=pe_seconds,
                wall_seconds=perf_counter()-start,peak_mib=peak_mib(),bindings=bindings,
                map_bindings=map_bindings,pinned_compiled_bodies=sha_checks,decisions=observations.hexdigest())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive',type=Path)
    parser.add_argument('cache',type=Path)
    parser.add_argument('out',type=Path)
    parser.add_argument('--worker',choices=('baseline','cached'))
    args = parser.parse_args()
    folder = args.out/'artifacts'
    if args.worker:
        print(json.dumps(sample(folder,args.worker=='cached')))
        return
    folder.mkdir(parents=True)
    provenance = capture(args.archive,args.cache,folder)
    samples = []
    for order in (('baseline','cached'),('cached','baseline'),('baseline','cached')):
        for mode in order:
            cmd = [sys.executable,__file__,str(args.archive),str(args.cache),str(args.out),'--worker',mode]
            r = json.loads(subprocess.check_output(cmd))
            if r['parses'] != (372 if r['cached'] else 492):
                raise ValueError('Unanticipated PE cache behavior')
            samples.append(r)
            print(mode,r['parses'],round(r['pe_seconds'],2),round(r['peak_mib'],1),flush=True)
    for key in ('bindings','map_bindings','pinned_compiled_bodies','decisions'):
        if len({r[key] for r in samples})!=1:
            raise ValueError('Different binding decisions')
    medians = {str(c):{k:median(r[k] for r in samples if r['cached']==c)
                       for k in ('pe_seconds','wall_seconds','peak_mib')} for c in (False,True)}
    write(args.out/'results.json',dict(provenance=provenance,samples=samples,medians=medians))


if __name__ == '__main__':
    main()
