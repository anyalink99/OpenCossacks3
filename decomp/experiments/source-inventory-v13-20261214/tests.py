"""Positive, negative, and latency tests for Inductive Delta Inventory v13."""
import json
from pathlib import Path
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
sys.path.insert(0, str(HERE))

import git_merkle_anchor as GMA  # noqa: E402
import inventory as V13  # noqa: E402


def main():
    phys_dir = ROOT / '.local/inv-v12-final'
    if not (phys_dir / 'summary.json').exists():
        phys_dir = ROOT / '.local/coverage30p20/physical'
    assert (phys_dir / 'summary.json').exists(), 'Missing verified physical inventory dir'

    # 1. Build BASE anchor for 985143489
    anchor = GMA.build_anchor(ROOT, '9851434895ee84aca1f327574bee00ffdc635e8a', phys_dir)
    origin, avail = GMA.load_anchor_state(anchor)

    # Find 3 truly unowned 4-byte aligned slots in CODE section (avail == 0 and origin == 0)
    code_sec = next(s for s in anchor['sections'] if s['name'] == 'CODE')
    unowned_offs = []
    for off in range(code_sec['raw_offset'] + 0x1000, code_sec['raw_offset'] + code_sec['raw_size'] - 16, 4):
        if not any(origin[off:off + 4]) and not any(avail[off:off + 4]):
            unowned_offs.append(off)
            if len(unowned_offs) == 3:
                break
    assert len(unowned_offs) == 3, 'Could not find 3 unowned 4-byte CODE slots'

    # Also find 1 already-owned 4-byte slot for overlap refusal test!
    owned_off = next(
        off for off in range(code_sec['raw_offset'] + 0x1000, code_sec['raw_offset'] + code_sec['raw_size'] - 16, 4)
        if avail[off] == 3
    )

    blob = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    code_delta = code_sec['va'] - code_sec['raw_offset']

    with tempfile.TemporaryDirectory(prefix='v13-test-') as tmp:
        tmp_p = Path(tmp)

        # 2. Positive test A: real commit transition 985143489 -> 0aa0ece8a (zero new bytes, pure verification)
        res_clean = V13.run_delta(ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3', output_dir=tmp_p / 'out_clean')
        assert res_clean['delta_added_bytes'] == 0
        assert res_clean['primary_metric']['numerator'] == 5619589
        assert (tmp_p / 'out_clean/next-anchor.json').exists()

        # 3. Positive test B: 2 parallel declarative data_layers adding +12 B into truly unowned slots!
        def mk_write(off, sym):
            raw = blob[off:off + 4]
            return {
                'file_offset': off, 'va': off + code_delta, 'size': 4,
                'bytes_hex': raw.hex(),
                'baseline_sha256': __import__('hashlib').sha256(raw).hexdigest(),
                'symbol': sym, 'role': 'test_gap',
            }

        layer_a = tmp_p / 'layer_a.json'
        layer_b = tmp_p / 'layer_b.json'
        layer_a.write_text(json.dumps({
            'schema': 1,
            'name': 'v13-test-layer-a',
            'route': 'data_layers',
            'binary_sha256': anchor['binary_sha256'],
            'evidence': 'v13-test-a/proof.json',
            'inputs_sha256': {},
            'writes': [mk_write(unowned_offs[0], 'TestGapA0'), mk_write(unowned_offs[1], 'TestGapA1')],
        }), encoding='utf-8')
        layer_b.write_text(json.dumps({
            'schema': 1,
            'name': 'v13-test-layer-b',
            'route': 'data_layers',
            'binary_sha256': anchor['binary_sha256'],
            'evidence': 'v13-test-b/proof.json',
            'inputs_sha256': {},
            'writes': [mk_write(unowned_offs[2], 'TestGapB0')],
        }), encoding='utf-8')

        res_dl = V13.run_delta(
            ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
            output_dir=tmp_p / 'out_dl', extra_data_layers=[layer_a, layer_b]
        )
        assert res_dl['delta_added_bytes'] == 12, res_dl
        assert res_dl['primary_metric']['numerator'] == 5619589 + 12

        # 4. Negative test C: overlapping an already-owned BASE byte MUST be refused!
        layer_overlap = tmp_p / 'layer_overlap.json'
        layer_overlap.write_text(json.dumps({
            'schema': 1,
            'name': 'v13-test-overlap',
            'route': 'data_layers',
            'binary_sha256': anchor['binary_sha256'],
            'evidence': 'v13-test-ov/proof.json',
            'inputs_sha256': {},
            'writes': [mk_write(owned_off, 'OverlapOwned')],
        }), encoding='utf-8')
        try:
            V13.run_delta(ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
                          extra_data_layers=[layer_overlap])
            raise AssertionError('Expected overlap refusal')
        except ValueError as err:
            assert 'Overlapping BASE ownership' in str(err), str(err)

        # 5. Negative test D: tampered anchor byte_state_zlib_sha256 MUST be refused!
        bad_anchor = dict(anchor, byte_state_zlib_sha256='0' * 64)
        try:
            V13.run_delta(ROOT, bad_anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3')
            raise AssertionError('Expected tampered anchor refusal')
        except ValueError as err:
            assert 'byte_state_zlib_sha256' in str(err), str(err)

        # 6. Negative test E: non-ancestor head MUST be refused!
        try:
            V13.run_delta(ROOT, anchor, head_rev='d69003f0705b5dd3725adcaf8f9b15fc98769d45')
            raise AssertionError('Expected non-ancestor refusal')
        except ValueError as err:
            assert 'Delta inventory refused' in str(err), str(err)

        print(json.dumps({
            'passed': True,
            'tests': 5,
            'clean_delta_timings': res_clean['timings'],
            'data_layers_delta_timings': res_dl['timings'],
            'speedup_vs_v10_1500s': round(1500.0 / max(res_dl['timings']['total_seconds'], 0.001), 1),
        }, indent=2))


if __name__ == '__main__':
    main()
