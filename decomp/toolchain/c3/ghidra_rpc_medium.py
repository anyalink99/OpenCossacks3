"""Frozen 40-function, 100..500-byte continuation of the Ghidra RPC pilot.

Reuses the first pilot's compiler and independent acceptance checker unchanged.
The original short-function experiment is never overwritten.
"""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path

import ghidra_rpc_pilot as pilot

pilot.PILOT = pilot.ROOT / '.local/ghidra-rpc-medium-20261011'
PUBLIC = pilot.ROOT / 'experiments/ghidra-rpc-medium-20261011'
QUOTAS = {
    '100-199': {'leaves': 4, 'branches': 8, 'loops': 3, 'calls': 5},
    '200-349': {'branches': 2, 'loops': 5, 'calls': 5},
    '350-500': {'branches': 1, 'loops': 2, 'calls': 5},
}


def select():
    native, index, manifest, pins = pilot.inputs()
    destination = pilot.PILOT/'selection.json'
    if destination.exists():
        raise ValueError('Medium selection already frozen')
    existing = {f['va'] for s in pilot.pascal_sets(manifest) for f in s['functions']}
    excluded = {'indirect_calls', 'indirect_jumps', 'external_tail_edges',
                'multi_span_or_nonentry_start', 'incomplete_decode',
                'segmented_memory_or_seh', 'relocated_image_data',
                'image_immediate', 'absolute_memory', 'x87'}
    census = pilot.ROOT/'experiments/mass-census/report.jsonl'
    pool = []
    for line in census.read_text().splitlines():
        row = json.loads(line)
        va, size = row['va'], row['declared_bytes']
        if (va in existing or va < 0x4b0000 or not 100 <= size <= 500 or
                row['cfg'] != 'closed_under_supported_static_rules' or
                excluded.intersection(row['features'])):
            continue
        if index['ranges'].get(str(va), {}).get('chunks') != [{'start': va, 'end': va+size}]:
            continue
        features = row['features']
        group = ('calls' if 'direct_calls' in features else 'loops' if 'back_edges' in features
                 else 'branches' if 'conditional_branches' in features else 'leaves')
        band = '100-199' if size < 200 else '200-349' if size < 350 else '350-500'
        code = pilot.image_bytes(native, va, size)
        instructions = pilot.decode(code, va)
        pool.append({**row, 'group': group, 'band': band, 'name': 'sub_%08X' % va,
            'native_sha256': pilot.sha(code), 'shape': pilot.shape(instructions),
            'priority': hashlib.sha256(('ghidra-medium-20261011:%08X' % va).encode()).hexdigest(),
            'asm': [{'address': i.address, 'bytes': i.bytes.hex(),
                     'text': i.mnemonic+' '+i.op_str} for i in instructions]})
    chosen, seen = [], set()
    for band, groups in QUOTAS.items():
        for group, count in groups.items():
            selected = []
            for row in sorted((r for r in pool if r['band']==band and r['group']==group),
                              key=lambda r: r['priority']):
                if row['shape'] in seen:
                    continue
                seen.add(row['shape'])
                selected.append(row)
                if len(selected) == count:
                    break
            if len(selected) != count:
                raise ValueError('Not enough distinct eligible shapes: '+band+' '+group)
            chosen += selected
    frozen = {'schema': 1, 'pins': pins, 'count': len(chosen), 'quotas': QUOTAS,
        'selection_rule': '100..500 bytes; distinct normalized instruction shapes; '
            'stratified fixed quotas; SHA256(seed:VA) priority; not shortest-first; '
            'no FPU/SEH/image-data/indirect control flow; not baseline Pascal',
        'scope': 'Stratified supported-integer feasibility sample, not representative of all game code',
        'eligible_pool_counts': dict(Counter(r['band']+'/'+r['group'] for r in pool)),
        'census_sha256': pilot.sha(census.read_bytes()), 'functions': chosen}
    pilot.write_json(destination, frozen)
    PUBLIC.mkdir(parents=True, exist_ok=True)
    pilot.write_json(PUBLIC/'selection.json', frozen)
    print(json.dumps({'count':len(chosen),'bytes':sum(r['declared_bytes'] for r in chosen),
        'size_range':[min(r['declared_bytes'] for r in chosen),max(r['declared_bytes'] for r in chosen)],
        'groups':dict(Counter(r['group'] for r in chosen))},indent=2))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=['select','connect','collect','baseline','evaluate','evaluate-batch'])
    parser.add_argument('--submissions',type=Path)
    parser.add_argument('--round')
    args = parser.parse_args()
    pilot.PILOT.mkdir(parents=True, exist_ok=True)
    if args.command == 'select':
        select()
    elif args.command.startswith('evaluate'):
        if not args.submissions or not args.round:
            parser.error('Missing --submissions/--round')
        (pilot.evaluate_batch if args.command=='evaluate-batch' else pilot.evaluate)(args.submissions,args.round)
    else:
        getattr(pilot,args.command)()


if __name__=='__main__':
    main()
