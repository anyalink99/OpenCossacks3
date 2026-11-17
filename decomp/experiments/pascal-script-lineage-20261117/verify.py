"""Check frozen research inputs and locally retained comparison artifacts."""
import json
from pathlib import PurePosixPath
from acquire import ROOT, OUT, LOCAL, save, sha


def check(path, expected):
    assert path.is_file(), str(path)
    assert sha(path.read_bytes()) == expected, str(path)


def main():
    summary = json.loads((OUT / 'summary.json').read_bytes())
    for entry in summary['inputs']:
        check(ROOT / entry['path'], entry['sha256'])
    candidates = json.loads((OUT / 'source-comparison.json').read_bytes())['candidates']
    count = 0
    for row in candidates:
        for entry in row['files']:
            relative = PurePosixPath(entry['path'].replace('\\', '/'))
            assert not relative.is_absolute() and '..' not in relative.parts
            check((ROOT / row['source_dir']).joinpath(*relative.parts), entry['sha256'])
            count += 1
        assert not row['class_matches'] and not row['unit_matches'] and not row['rare_markers']
        assert not row['exact_literals_15plus']
        if row['kind'] == 'remobjects_snapshot':
            archive = LOCAL / ('remobjects-' + row['commit'] + '.zip')
        elif row['kind'] == 'antp_ifps2':
            archive = LOCAL / 'antp-source-rar.response'
        else:
            records = json.loads((OUT / 'author-archives.json').read_bytes())['packages']
            rec = next(p for p in records if p['capture'] == row['capture'])
            archive = ROOT / rec['local']
            assert not row['cdx_digest_verified'] and not row['identity_proof_eligible']
        check(archive, row['archive_sha256'])
    compiled = json.loads((OUT / 'compiled-probes.json').read_bytes())
    for row in compiled['probes']:
        build = ROOT / row['build_dir']
        assert (build / 'ScriptProbe.dpr').read_text() == row['dpr']
        assert (build / 'compiler.log').read_bytes().decode('utf-8') == row['compiler_log']
        if row['compiler_exit_code'] == 0:
            check(build / 'ScriptProbe.dll', row['dll_sha256'])
            check(build / 'ScriptProbe.map', row['map_sha256'])
    assert summary['source_credit'] == 0
    assert not json.loads((OUT / 'all-history.json').read_bytes())['matches']
    save('verification.json', {'passed': True, 'frozen_inputs': len(summary['inputs']),
                              'source_files': count, 'source_sets': len(candidates),
                              'compiled_probes': sum(r['compiler_exit_code'] == 0 for r in compiled['probes']),
                              'scope': 'Input/artifact integrity and report consistency; no source-identity proof or runtime test'})
    print('PASS: frozen inputs,', count, 'source files, archives, DLL/MAP and honest provenance limits')


if __name__ == '__main__':
    main()
