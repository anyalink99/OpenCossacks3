"""Pin completed paxCompiler acquisition and comparison evidence, without source credit."""
import json
from pathlib import Path
from discover import ROOT, OUT, LOCAL, sha, save


def main():
    packages = json.loads((OUT / 'package-markers.json').read_bytes())['packages']
    trials = json.loads((OUT / 'trial-probes.json').read_bytes())['probes']
    source = json.loads((OUT / 'compiled-optimized-resources.json').read_bytes())
    summaries = []
    for row in trials:
        summaries.append({'capture_timestamp': row['timestamp'], 'compiler_exit_code': row['compiler_exit_code'],
                          'retained_pax_symbols': row.get('linked_symbols'),
                          'max_literal_bytes': max((m['size'] for h in row.get('literal', []) for m in h['matches']), default=0),
                          'script_window_structural_symbols': len(row.get('script_window_structural', [])),
                          'script_window_max_structural_bytes': max((h['size'] for h in row.get('script_window_structural', [])), default=0),
                          'native_script_class_matches': len(row.get('script_class_overlap', []))})
    in_window = lambda address: 0x517000 <= address < 0x536300
    source_summary = {'retained_pax_symbols': source['linked_symbols'], 'literal_symbols': len(source['literal']),
                      'max_literal_bytes': max(m['size'] for h in source['literal'] for m in h['matches']),
                      'script_window_literal_11plus': [h for h in source['literal'] if any(m['size'] > 10 and any(in_window(a) for a in m['native_addresses']) for m in h['matches'])],
                      'script_window_structural_30plus': [h for h in source['structural'] if h['size'] > 30 and any(in_window(m['address']) for m in h['matches'])]}
    native = json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())
    native_types = [{'name': c['name'], 'size': c['size'], 'parent_name': c['parent_name']} for c in native['classes'] if c['name'] in ('TDSCompiler', 'TDSProgram', 'TDSManager')]
    versions = [{'archive': p['archive'], 'version_statements': [v for v in p['versions'] if len(Path(v['file']).parts) <= 2]} for p in packages]
    fixed = [ROOT / 'decomp/game/cossacks.exe', ROOT / 'decomp/reference/native_ranges.json',
             ROOT / 'decomp/reference/delphi_metadata.json', ROOT / 'recovery/accepted.json',
             ROOT / 'decomp/recovered/project-manifest.json', ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE',
             OUT.parent / 'script-engine-20261025/fingerprint.json',
             OUT.parent / 'script-engine-20261025/inspect_dream.py', OUT.parent / 'dwscript-survey-20261117/survey.py']
    fixed += [ROOT / 'decomp/toolchain/c3' / n for n in ('geometry_catalog.py', 'rtl_catalog.py', 'inventory.py')]
    reports = sorted(p for p in OUT.glob('*.json') if p.name not in ('summary.json', 'verification.json'))
    inputs = fixed + reports + sorted(OUT.glob('*.py'))
    save('summary.json', {'scope': 'All distinct ZIP bodies returned by recorded vendor CDX query plus one third-party 4.2 source mirror; not all released versions',
                         'inputs': [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p.read_bytes())} for p in inputs],
                         'vendor_zip_count': len(packages), 'raw_marker_matching_packages': sum(bool(p['marker_hits']) for p in packages),
                         'version_evidence': versions, 'trial_probes': summaries, 'source_probe': source_summary,
                         'native_types': native_types, 'new_accepted_bytes': 0, 'closest_identified_version': None,
                         'missing_releases': 'No comparison input for intermediate 1.x/2.x releases absent from the recorded vendor archive query; FPC 2.9 has no D7 body comparison'})
    print('Saved summary: 17 vendor packages, 4 trial carriers, one modified third-party source carrier; no identified version or new source credit.')


if __name__ == '__main__':
    main()
