"""Unit & live-repo benchmark tests for git_merkle_anchor.py."""
from collections import Counter
import json
from pathlib import Path
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import git_merkle_anchor as GMA  # noqa: E402


def main():
    t0 = time.perf_counter()

    # 1. Classify real Publication Route 20 transition: d69003f07 -> 985143489
    d20 = GMA.classify_delta(ROOT, 'd69003f0705b5dd3725adcaf8f9b15fc98769d45', '9851434895ee84aca1f327574bee00ffdc635e8a')
    assert d20.can_use_delta, f'Expected route 20 to be valid additive delta, got: {d20.invalidation_reasons}'
    assert set(d20.added_cmw_experiments) == {
        'class-metadata-witness-201-20261214',
        'class-metadata-witness-202-20261214',
    }, f'Unexpected CMW delta: {d20.added_cmw_experiments}'
    assert 'vmt-header-pointers-4-20261214' in d20.added_experiments
    assert 'fastcode-uppercase-slot-20261214' in d20.added_experiments
    assert d20.base_manifest_changed
    assert len(d20.added_asm_chunks) > 0

    # 2. Classify real tooling-only transition: 985143489 -> 0aa0ece8a
    d_tool = GMA.classify_delta(ROOT, '9851434895ee84aca1f327574bee00ffdc635e8a', '0aa0ece8a7037dd7cf51c8d28707924bb5013cc3')
    assert d_tool.can_use_delta, f'Expected tooling commit to be valid delta: {d_tool.invalidation_reasons}'
    assert d_tool.total_changed_files == 9

    # 3. Negative test: non-ancestor base MUST be refused
    d_bad = GMA.classify_delta(ROOT, '0aa0ece8a7037dd7cf51c8d28707924bb5013cc3', 'd69003f0705b5dd3725adcaf8f9b15fc98769d45')
    assert not d_bad.can_use_delta and d_bad.invalidation_reasons

    # 4. Negative test: disallowing inventory.py registration MUST refuse Route 20
    d20_strict = GMA.classify_delta(
        ROOT, 'd69003f0705b5dd3725adcaf8f9b15fc98769d45', '9851434895ee84aca1f327574bee00ffdc635e8a',
        allow_inventory_registration=False,
    )
    assert not d20_strict.can_use_delta and any('inventory.py' in r for r in d20_strict.invalidation_reasons)

    # 5. Live build_anchor + verify_anchor_against_git + exact byte-state roundtrip on verified Route 20 physical dir!
    phys_dir = ROOT / '.local/inv-v12-final'
    if not (phys_dir / 'summary.json').exists():
        phys_dir = ROOT / '.local/coverage30p20/physical'
    assert (phys_dir / 'summary.json').exists(), 'Need a verified physical dir for anchor roundtrip test'

    anchor = GMA.build_anchor(ROOT, '9851434895ee84aca1f327574bee00ffdc635e8a', phys_dir)
    t_ver0 = time.perf_counter()
    GMA.verify_anchor_against_git(ROOT, anchor)
    ver_ms = (time.perf_counter() - t_ver0) * 1000.0

    t_unp0 = time.perf_counter()
    origin, avail = GMA.load_anchor_state(anchor)
    unp_ms = (time.perf_counter() - t_unp0) * 1000.0
    assert len(origin) == len(avail) == 5768048
    ca = Counter(avail)
    assert ca[1] == 3813214, ca
    assert ca[3] == 1806375, ca
    assert ca[1] + ca[3] == 5619589, ca

    # 6. Negative test: tamper anchor git_oid -> MUST fail verification!
    bad_anchor = json.loads(json.dumps(anchor))
    bad_anchor['git_oids']['decomp/game/cossacks.exe'] = '0' * 40
    try:
        GMA.verify_anchor_against_git(ROOT, bad_anchor)
        raise AssertionError('Expected tampered OID refusal')
    except ValueError as err:
        assert 'Anchor Git OID mismatch' in str(err)

    print(json.dumps({
        'passed': True,
        'tests': 6,
        'route20_classify_ms': round(d20.elapsed_ms, 2),
        'anchor_build_s': anchor['built_seconds'],
        'anchor_zlib_bytes': anchor['byte_state_zlib_size'],
        'anchor_verify_ms': round(ver_ms, 2),
        'anchor_unpack_ms': round(unp_ms, 2),
        'total_test_s': round(time.perf_counter() - t0, 3),
    }, indent=2))


if __name__ == '__main__':
    main()
