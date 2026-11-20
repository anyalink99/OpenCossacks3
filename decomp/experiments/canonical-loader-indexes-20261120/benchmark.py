"""Measure both canonical loader changes independently on authenticated archive data."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'recovery-optimization-pilots-20261120'))
from pe_trial import archive, load_indexed_pe, validate
import map_binding
from library_batch import map_entries as reference_entries
from map_entries_indexed import map_entries as indexed_entries

MODES = dict(stock=(False,False),pe=(True,False),map=(False,True),combined=(True,True))


def verify_maps(folder):
    fingerprints = set()
    entries = 0
    for job in archive.read(folder/'jobs.json'):
        key = (job['image'],job['map'])
        if key in fingerprints or not any('map_symbol' in row for row in job['rows']):
            continue
        raw = (folder/(job['image']+'.pe')).read_bytes()
        map_raw = (folder/(job['map']+'.map')).read_bytes()
        if tuple(sha256(b).hexdigest() for b in (raw,map_raw))!=key:
            raise ValueError('Changed authenticated DLL or MAP')
        image = load_indexed_pe(raw)
        text = map_raw.decode('utf8')
        old,new = reference_entries(text,image),indexed_entries(text,image)
        if old!=new:
            raise ValueError('Different MAP ownership or order: '+job['map'])
        entries += len(old)
        fingerprints.add(key)
    return dict(image_map_pairs=len(fingerprints),entries=entries)


def worker(folder, mode):
    pe, map_ = MODES[mode]
    if pe:
        archive.load_pe = load_indexed_pe
    map_binding.map_entries = indexed_entries if map_ else reference_entries
    builds = 0
    seconds = 0.
    parse = map_binding.MapBindings.__init__

    def timed(instance,*args):
        nonlocal builds, seconds
        before = perf_counter()
        parse(instance,*args)
        seconds += perf_counter()-before
        builds += 1

    map_binding.MapBindings.__init__ = timed
    result = archive.sample(folder,True)
    return dict(mode=mode,map_builds=builds,map_seconds=seconds,**result)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('artifacts',type=Path)
    ap.add_argument('out',type=Path)
    ap.add_argument('--worker',choices=MODES)
    args = ap.parse_args()
    if args.worker:
        print(json.dumps(worker(args.artifacts,args.worker)))
        return
    args.out.mkdir(parents=True,exist_ok=True)
    checks = dict(pe=validate(args.artifacts),map=verify_maps(args.artifacts))
    archive.write(args.out/'controls.json',checks)
    samples = []
    for order in (('stock','pe','map','combined'), ('combined','map','pe','stock'),
                  ('map','stock','combined','pe')):
        for mode in order:
            cmd = [sys.executable,__file__,str(args.artifacts),str(args.out),'--worker',mode]
            result = json.loads(subprocess.check_output(cmd))
            samples.append(result)
            print(mode,round(result['wall_seconds'],2),round(result['peak_mib'],1),flush=True)
    for key in ('decisions','bindings','map_bindings','pinned_compiled_bodies','parses','map_builds'):
        if len({r[key] for r in samples})!=1:
            raise ValueError('Different archived observations: '+key)
    if samples[0]['bindings']!=12537 or samples[0]['hits']!=120 or samples[0]['parses']!=372:
        raise ValueError('Wrong archive cohort')
    metrics = ('wall_seconds','pe_seconds','map_seconds','peak_mib')
    medians = {mode:{k:median(r[k] for r in samples if r['mode']==mode) for k in metrics}
               for mode in MODES}
    archive.write(args.out/'results.json',dict(medians=medians,controls=checks,samples=samples))


if __name__ == '__main__':
    main()
