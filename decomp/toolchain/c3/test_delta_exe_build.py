"""Positive, negative, and live NASM benchmark tests for delta_exe_build.py."""
import hashlib
import json
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))

import delta_exe_build as DEB  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402


def main():
    phys_dir = ROOT / '.local/inv-v12-final'
    if not (phys_dir / 'summary.json').exists():
        phys_dir = ROOT / '.local/coverage30p20/physical'
    anchor = GMA.build_anchor(ROOT, '9851434895ee84aca1f327574bee00ffdc635e8a', phys_dir)

    # Pick ALL 21 real cmw202 .asm chunks from base.json to benchmark real parallel nasm.exe poisoned replay!
    base_manifest = json.loads((ROOT / 'decomp/recovered/project-manifest/base.json').read_bytes())
    cmw202_chunks = [r['source'] for r in base_manifest['chunks'] if r['source'].startswith('class_metadata_witness_202a/')]
    assert len(cmw202_chunks) == 21, f'Expected 21 cmw202 chunks, got {len(cmw202_chunks)}'

    # Also build 1 declarative data_layer on a truly unowned gap
    origin, avail = GMA.load_anchor_state(anchor)
    code_sec = next(s for s in anchor['sections'] if s['name'] == 'CODE')
    unowned_off = next(
        off for off in range(code_sec['raw_offset'] + 0x1000, code_sec['raw_offset'] + code_sec['raw_size'] - 16, 4)
        if not any(origin[off:off + 4]) and not any(avail[off:off + 4])
    )
    blob = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    code_delta = code_sec['va'] - code_sec['raw_offset']
    raw4 = blob[unowned_off:unowned_off + 4]

    with tempfile.TemporaryDirectory(prefix='delta-exe-test-') as tmp:
        tmp_p = Path(tmp)
        dl_path = tmp_p / 'layer.json'
        dl_path.write_text(json.dumps({
            'schema': 1,
            'name': 'delta-exe-test-layer',
            'route': 'data_layers',
            'binary_sha256': DEB.BASELINE_SHA256,
            'evidence': 'delta-exe-test/proof.json',
            'inputs_sha256': {},
            'writes': [{
                'file_offset': unowned_off,
                'va': unowned_off + code_delta,
                'size': 4,
                'bytes_hex': raw4.hex(),
                'baseline_sha256': hashlib.sha256(raw4).hexdigest(),
                'symbol': 'DeltaExeTestGap',
                'role': 'test_gap',
            }],
        }), encoding='utf-8')

        # 1. Pure data_layers delta EXE build (no NASM chunks — typical merge-free data_layers route!)
        out_dl = tmp_p / 'cossacks_dl.exe'
        r_dl = DEB.build_delta_exe(
            ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
            output_exe=out_dl, nonce='test-dl', extra_data_layers=[dl_path], workers=8
        )
        assert r_dl['whole_file_byte_exact'] and r_dl['sha256'] == DEB.BASELINE_SHA256
        assert out_dl.stat().st_size == DEB.BASELINE_SIZE

        # 2. Full 21 real cmw202 NASM chunks + data_layer delta EXE build with parallel nasm.exe!
        out_nasm = tmp_p / 'cossacks_nasm.exe'
        r_nasm = DEB.build_delta_exe(
            ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
            output_exe=out_nasm, nonce='test-nasm21', extra_data_layers=[dl_path],
            extra_asm_sources=cmw202_chunks, workers=8
        )
        assert r_nasm['whole_file_byte_exact'] and r_nasm['delta_nasm_chunks_assembled'] == 21
        assert r_nasm['sha256'] == DEB.BASELINE_SHA256

        # 3. Negative test: tampered byte in data_layer MUST be refused!
        bad_dl = tmp_p / 'bad_layer.json'
        bad_raw = bytes([raw4[0] ^ 0xFF, raw4[1], raw4[2], raw4[3]])
        bad_dl.write_text(json.dumps({
            'schema': 1,
            'name': 'delta-exe-bad-layer',
            'route': 'data_layers',
            'binary_sha256': DEB.BASELINE_SHA256,
            'evidence': 'delta-exe-bad/proof.json',
            'inputs_sha256': {},
            'writes': [{
                'file_offset': unowned_off,
                'va': unowned_off + code_delta,
                'size': 4,
                'bytes_hex': bad_raw.hex(),
                'baseline_sha256': hashlib.sha256(raw4).hexdigest(),
                'symbol': 'BadByte',
                'role': 'test_gap',
            }],
        }), encoding='utf-8')
        try:
            DEB.build_delta_exe(
                ROOT, anchor, head_rev='0aa0ece8a7037dd7cf51c8d28707924bb5013cc3',
                extra_data_layers=[bad_dl], workers=8
            )
            raise AssertionError('Expected tampered data_layer refusal')
        except ValueError as err:
            assert 'differ from baseline' in str(err), str(err)

        print(json.dumps({
            'passed': True,
            'tests': 3,
            'data_layers_only_timings': r_dl['timings'],
            'nasm_21_chunks_plus_dl_timings': r_nasm['timings'],
            'speedup_dl_vs_1220s': round(1220.0 / max(r_dl['timings']['total_seconds'], 0.001), 1),
            'speedup_nasm21_vs_1220s': round(1220.0 / max(r_nasm['timings']['total_seconds'], 0.001), 1),
        }, indent=2))


if __name__ == '__main__':
    main()
