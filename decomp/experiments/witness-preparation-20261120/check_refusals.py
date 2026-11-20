"""Check both sides of two archived discrepancies before proposing a Delphi retry."""

import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT/'tools'), str(ROOT/'decomp/toolchain/c3')]
from address_link import image_bytes, load_pe, sha
from library_batch import map_entries
from proof_diagnostics import compare_stack, compare_sides, decode_side

def run():
    archive = ROOT/'decomp/experiments/workflow-audit-20261016/calibration'
    main = archive/'report.json'
    attempt = archive/'compile/pass1-mechanical1/report.json'
    dll = attempt.parent/'build/Pilot.dll'
    map_path = dll.with_suffix('.map')
    data = json.loads(main.read_bytes())
    results = json.loads(attempt.read_bytes())
    native_raw = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    if sha(native_raw) != data['pins']['binary_sha256'] or results['pins'] != data['pins']:
        raise ValueError('The archived refusal snapshots disagree')
    native_image = load_pe(native_raw)
    compiled_image = load_pe(dll.read_bytes())
    entries = map_entries(map_path.read_text(encoding='latin1'), compiled_image)
    observations = []
    for va in (0x005E9480, 0x008BB030):
        row, = [r for r in data['functions'] if r['va'] == va]
        ref, = [r for r in results['rows'] if r['va'] == va]
        at, = {r['address'] for r in entries
               if r['symbol'].rsplit('.', 1)[-1].casefold() == row['name'].casefold() and r['segment'] == 1}
        left = bytes.fromhex(ref['compiled_diagnostic']['hex'])
        right = image_bytes(native_image, va, row['declared_bytes'])
        if (left != image_bytes(compiled_image, at, len(left)) or sha(right) != row['native_sha256']
                or row['chunks'] != [dict(start=va, end=va+len(right))] or ref['status'] != 'rejected'):
            raise ValueError('Bytes, owner or archived verdict changed')

        def side(code, entry):
            g = []
            decoded = decode_side(dict(entry=entry, chunks=[dict(va=entry, hex=code.hex(), sha256=sha(code))]),
                                  'archive', g)
            if any('undecoded bytes' in reason for reason in g):
                raise ValueError('Incomplete archived byte stream')
            return decoded

        cs, cshape = side(left, at)
        ns, nshape = side(right, va)
        stack = compare_stack(cs, ns)
        diffs = compare_sides(cs, ns, cshape, nshape, [])
        observations.append(dict(native_va=va, compiled_va=at, rejected=ref['reason'],
                                 compiled_bytes=len(left), native_bytes=len(right), stack=stack,
                                 first_difference=diffs[0]['kind'],
                                 second_pass=row['attempts'][-1]['status'],
                                 proposed_variants=0, decision='No independently established ABI or compiler-option correction'))
    return dict(scope='saved rejected Delphi bodies', cases=observations, source_credit=0,
                observation_inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in (main, attempt, dll, map_path)})


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    dest = parser.parse_args().output
    result = run()
    with dest.open('xb') as stream:
        stream.write((json.dumps(result, indent=2)+'\n').encode())
