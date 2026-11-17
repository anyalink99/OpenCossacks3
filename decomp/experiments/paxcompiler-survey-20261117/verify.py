"""Offline integrity verification of completed comparisons; does not rerun compilation."""
import base64
import hashlib
import json
from pathlib import Path
import subprocess
from discover import ROOT, OUT, LOCAL, sha


def main():
    summary = json.loads((OUT / 'summary.json').read_bytes())
    for row in summary['inputs']:
        assert sha((ROOT / row['path']).read_bytes()) == row['sha256'], row['path']
    packages = json.loads((OUT / 'vendor-downloads.json').read_bytes())['packages']
    assert len(packages) == 17
    for row in packages:
        data = (ROOT / row['local']).read_bytes()
        assert sha(data) == row['sha256']
        assert base64.b32encode(hashlib.sha1(data).digest()).decode().rstrip('=') == row['capture']['digest']
        assert row['zip_valid'] and row['cdx_digest_verified']
    source = json.loads((OUT / 'source-comparison.json').read_bytes())
    for row in source['candidates']:
        archive = LOCAL / ('pax-' + row['commit'] + '.zip')
        assert sha(archive.read_bytes()) == row['archive_sha256']
        assert not row['class_matches'] and not row['unit_matches'] and not row['rare_markers']
    trials = json.loads((OUT / 'trial-probes.json').read_bytes())['probes']
    assert len(trials) == 4 and all(r['compiler_exit_code'] == 0 for r in trials)
    carrier_reports = trials + [json.loads((OUT / 'compiled-optimized-resources.json').read_bytes())]
    for row in carrier_reports:
        dpr = Path(row['command'][-1])
        assert dpr.read_text() == row['dpr']
        assert sha(dpr.with_suffix('.dll').read_bytes()) == row['probe_sha256']
        assert sha(dpr.with_suffix('.map').read_bytes()) == row['map_sha256']
        resource = row['probe_only_resources']
        resources = resource if isinstance(resource, list) else [{'name': n, 'sha256': resource['sha256']} for n in resource['names']]
        for item in resources:
            assert sha((dpr.parent / item['name']).read_bytes()) == item['sha256']
        if 'vendor_inputs' in row:
            for item in row['vendor_inputs']:
                assert sha((dpr.parent / 'vendor-d7' / Path(item['path']).name).read_bytes()) == item['sha256']
        else:
            patched = {item['path']: item for item in row['patches']}
            original = source['candidates'][0]
            for item in original['files']:
                path = Path(item['path'])
                if path.parts[0] != 'Sources':
                    continue
                expected = patched.get(path.name, {}).get('after_sha256', item['sha256'])
                assert sha((dpr.parent / path).read_bytes()) == expected, str(path)
            for item in patched.values():
                if 'reference_path' in item:
                    assert sha((ROOT / item['reference_path']).read_bytes()) == item['reference_sha256']
    for row in json.loads((OUT / 'package-markers.json').read_bytes())['packages']:
        assert not row['marker_hits']
    assert summary['new_accepted_bytes'] == 0 and summary['closest_identified_version'] is None
    print('PASS: 17 vendor ZIP SHA256/CDX digests, 4 trial carriers, source carrier, native/checker/report hashes and zero-credit boundary.')
    print('Reuses recorded static comparisons; no fresh compilation, runtime or all-released-version completeness is claimed.')


if __name__ == '__main__':
    main()
