"""Recompute audit facts from pinned evidence; never mutate production inputs."""
import collections
import datetime
import json
import sys
from pathlib import Path

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
sys.path.insert(0, str(ROOT / 'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from address_link import image_bytes, load_pe, sha
from fixed_image import pascal_sets


def read(p):
    return json.loads(p.read_text(encoding='utf-8'))


def union(intervals):
    merged = []
    for start, end in sorted(intervals):
        if merged and start <= merged[-1][1]:
            merged[-1][1] = max(end, merged[-1][1])
        else:
            merged.append([start, end])
    return sum(b-a for a, b in merged)


def main():
    native, index, manifest, pins = pilot.inputs()
    census = [json.loads(x) for x in (ROOT/'experiments/mass-census/report.jsonl').read_text().splitlines()]
    by_va = {r['va']: r for r in census}
    intervals = [(c['start'], c['end']) for r in index['ranges'].values() for c in r['chunks']]
    buckets = collections.defaultdict(list)
    for s in pascal_sets(manifest):
        for f in s['functions']:
            origin = f.get('origin', s.get('origin', 'workbench_pascal'))
            buckets['stock_dcu' if origin == 'stock_dcu' else 'pascal'].append(f)
    baseline = {f['va'] for fs in buckets.values() for f in fs}
    coverage = {}
    for key, fs in buckets.items():
        coverage[key] = {'bodies': len(fs), 'unique_bodies': len({f['va'] for f in fs}),
                         'declared_bytes': sum(f['size'] for f in fs),
                         'unique_bytes': union((f['va'], f['va']+f['size']) for f in fs)}
    experimental = {}
    for name in ['ghidra-rpc-pilot-20261011', 'ghidra-rpc-medium-20261011']:
        d = read(ROOT/'experiments'/name/'summary.json')
        experimental[name] = {r['va'] for r in d['rows'] if r['accepted']}
    d = read(ROOT/'experiments/rea-pilot-20261012/summary.json')
    experimental['rea-pilot-20261012'] = {int(r['name'][4:], 16) for r in d['rows'] if r['control'] or r['rea']}
    cal = read(OUT/'calibration/report.json')
    selection = read(OUT/'calibration/selection.json')
    experimental['sol-calibration-20261016'] = {r['va'] for r in cal['functions'] if r['proof_status'].endswith('_exact')}
    exp_union = set().union(*experimental.values())
    unresolved = [r for r in census if r['va'] not in baseline | exp_union]
    sections = []
    base = native.OPTIONAL_HEADER.ImageBase
    for s in native.sections:
        start, end = base+s.VirtualAddress, base+s.VirtualAddress+s.SizeOfRawData
        indexed = union((max(start,a),min(end,b)) for a,b in intervals if a<end and b>start)
        sections.append({'name':s.Name.decode().strip('\0'), 'raw_bytes':s.SizeOfRawData,
                         'executable':bool(s.Characteristics & 0x20000000), 'indexed_unique_bytes':indexed,
                         'outside_index_bytes':s.SizeOfRawData-indexed})
    hashes = collections.defaultdict(list)
    for r in unresolved:
        chunks = index['ranges'][str(r['va'])]['chunks']
        data = b''.join(image_bytes(native,c['start'],c['end']-c['start']) for c in chunks)
        hashes[sha(data)].append(r)
    dupes = [rs for rs in hashes.values() if len(rs)>1]
    auto = []
    for p in sorted((ROOT/'recovered/build').glob('auto-*-report.json')):
        if 'behavior' in p.name: continue
        r = read(p)
        auto.append({'file':p.name,'seconds':r['seconds'], 'blocked':sorted((v['va'],v['reason'],v.get('pattern')) for v in r['blocked'])})
    groups = {}
    for g, pool in selection['pools'].items():
        rows = [r for r in cal['functions'] if r['group']==g]
        accepted = [r for r in rows if r['proof_status'].endswith('_exact')]
        groups[g] = {**pool, 'sample':len(rows),'sample_bytes':sum(r['declared_bytes'] for r in rows),
                     'accepted':len(accepted),'accepted_bytes':sum(r['declared_bytes'] for r in accepted)}
    result = {'schema':1,'generated_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(), 'pins':pins,
              'native_index':{'bodies':len(census),'declared_bytes':sum(r['declared_bytes'] for r in census),
                              'unique_bytes':union(intervals)},
              'baseline':coverage, 'sections':sections,
              'experiments':{k:{'bodies':len(v),'bytes':sum(by_va[a]['declared_bytes'] for a in v)} for k,v in experimental.items()},
              'experiment_union':{'bodies':len(exp_union),'overlap_baseline':len(exp_union & baseline),
                                  'new_bodies':len(exp_union-baseline),'new_bytes':sum(by_va[a]['declared_bytes'] for a in exp_union-baseline)},
              'remaining_after_all_proofs':{'bodies':len(unresolved),'declared_bytes':sum(r['declared_bytes'] for r in unresolved)},
              'literal_duplicate_bodies':{'groups':len(dupes),'members':sum(len(x) for x in dupes),
                                         'excess_members':sum(len(x)-1 for x in dupes),
                                         'warning':'Identical bytes alone do not prove identical relocated targets, context or types; no source credit deducted.'},
              'repeated_failed_jobs':{'jobs':auto,'same_candidates_reasons':len({str(r['blocked']) for r in auto})==1},
              'calibration_strata':groups,'calibration_excluded_tail':{k:v for k,v in selection['excluded_tail'].items() if k!='functions'},
              'baseline_build_report':read(ROOT/'recovered/build/report.json')}
    (OUT/'audit-facts.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ['baseline_build_report','pins','repeated_failed_jobs']},ensure_ascii=False,indent=2))


if __name__=='__main__':
    main()
