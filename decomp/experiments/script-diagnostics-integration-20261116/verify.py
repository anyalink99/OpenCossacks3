"""Versioned integration adapter; preserves the frozen RTL source proof/checkers."""
import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

if sys.flags.optimize:
    raise RuntimeError('Assertions required')
HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
PRIOR = D / 'experiments/rtl-core-20261116'
READ = lambda p: json.loads(p.read_bytes())
SHA = lambda b: hashlib.sha256(b).hexdigest()
MAPS = ('experiments/fast-script-98aa/native-idr-evidence.map',
        'experiments/fast-script-98ab/native-idr-evidence.map')


def inputs():
    expected = READ(HERE / 'inputs-sha256.json')
    original = READ(PRIOR / 'inputs-sha256.json')
    assert set(original) <= set(expected)
    for name, digest in expected.items():
        data = (D / name).read_bytes()
        if name in MAPS:
            # These two textual identity maps were pinned as CRLF locally but
            # committed as LF. Require BOTH original and Git-byte identities;
            # no other input or arbitrary whitespace normalization is allowed.
            lf = data.replace(b'\r\n', b'\n')
            assert data in (lf, lf.replace(b'\n', b'\r\n'))
            assert SHA(lf) == digest
            assert SHA(lf.replace(b'\n', b'\r\n')) == original[name]
        else:
            assert SHA(data) == digest, name
            if name in original:
                assert digest == original[name], name
    return expected


def main():
    before = inputs()
    sys.path.insert(0, str(PRIOR))
    spec = importlib.util.spec_from_file_location('_diagnostic_rtl_prior', PRIOR / 'verify.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    report, native, index, manifest, archive = prior.build.run()
    report['sources'] = prior.sources()
    prior.ownership(report['functions'], index, manifest)
    assert report == READ(PRIOR / 'proof.json')
    assert (report['accepted_count'], report['indexed_bytes'], report['full_native_bytes']) == (117, 10151, 10623)

    # The original verifier establishes uniqueness in CODE. The mixed builder
    # also includes DATA, which has a different SysUtils.Format public. Keep
    # the original compiled VA and complete replay proof, and verify that exact
    # ambiguity independently before using its existing explicit-VA path.
    from address_link import load_pe, image_bytes, replay_link
    from library_batch import map_entries, unique_names
    from rtl_catalog import canonical
    unit = archive / prior.build.UNIT / 'build'
    compiled = load_pe((unit / 'RTLProbe123.dll').read_bytes())
    entries = map_entries((unit / 'RTLProbe123.map').read_text(), compiled)
    matches = [q for q in entries if canonical(q['symbol']) == canonical('SysUtils.Format')]
    row, = [q for q in report['functions'] if q['va'] == 0x40ddf8]
    assert len(matches) == 2 and {q['segment'] for q in matches} == {1, 2}
    assert [q['address'] for q in matches if q['segment'] == 1] == [row['compiled_va']]
    assert canonical('SysUtils.Format') not in unique_names(entries)
    data = image_bytes(compiled, row['compiled_va'], row['size'])
    assert data.hex() == row['code']
    assert replay_link(data, row['compiled_va'], compiled, row['va'], prior.build.b.proof(row)) == bytes.fromhex(row['native'])
    layer, = [s for s in manifest['pascal_layers'] if s.get('module') == prior.build.MODULE]
    installed, = [q for q in layer['functions'] if q['va'] == row['va']]
    assert 'map_symbol' not in installed
    assert installed['link_proof'] == prior.build.b.proof(row)
    original_manifest = copy.deepcopy(manifest)
    original_layer, = [s for s in original_manifest['pascal_layers'] if s.get('module') == prior.build.MODULE]
    original_row, = [q for q in original_layer['functions'] if q['va'] == row['va']]
    original_row['map_symbol'] = 'SysUtils.Format'
    prior.install(report, native, original_manifest, False)
    assert inputs() == before
    print(json.dumps(dict(passed=True, fresh_functions=117, original_frozen_proof_unchanged=True,
                         explicit_code_binding='0040DDF8', code_data_map_collision=matches,
                         text_map_transport=MAPS, runtime_executed=False)), flush=True)


if __name__ == '__main__':
    main()
