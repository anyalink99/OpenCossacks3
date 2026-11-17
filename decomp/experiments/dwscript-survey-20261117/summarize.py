"""Summarize recorded source comparisons and fresh compiler probes without source credit."""
import json
from pathlib import Path
import subprocess
import zipfile
from survey import ROOT, OUT, LOCAL, sha, save
import pefile


def main():
    sf = json.loads((OUT / 'sourceforge.json').read_bytes())
    gh = json.loads((OUT / 'github-snapshots.json').read_bytes())
    history = json.loads((OUT / 'all-history.json').read_bytes())
    accepted = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
    native = pefile.PE(str(ROOT / 'decomp/game/cossacks.exe'))
    rows, compiled = [], []
    for path in sorted(OUT.glob('compiled-*.json')):
        for row in json.loads(path.read_bytes())['candidates']:
            record = {'report': path.name, 'archive': row['archive'], 'compiler_exit_code': row['compiler_exit_code']}
            if not row['compiler_exit_code']:
                structural = row['structural']
                local = [h for h in structural if any(0x517000 <= m['address'] < 0x536300 for m in h['matches'])]
                record.update(symbols=row['linked_symbols'], literal_symbols=len(row['literal']),
                              max_literal_bytes=max((m['size'] for h in row['literal'] for m in h['matches']), default=0),
                              structural_symbols=len(structural), max_structural_bytes=max((h['size'] for h in structural), default=0),
                              script_window_max_structural_bytes=max((h['size'] for h in local), default=0))
                compiled.append(row)
            else:
                record['errors'] = [line.strip() for line in row['compiler_log'].splitlines() if 'Error:' in line or 'Fatal:' in line]
            rows.append(record)
    # Record why superficially promising masked matches are not source identities.
    examples = []
    metadata = json.loads((ROOT / 'decomp/reference/delphi_metadata.json').read_bytes())
    reference = next(r for r in compiled if r['archive'] == 'dws2src20-20030907.zip')
    probe = pefile.PE(str(Path(reference['command'][-1]).with_suffix('.dll')))
    for symbol, address in [('dws2Comp.TDelphiWebScriptII.GetVersion', 0x52F5C8),
                            ('dws2Symbols.TSymbol.GetCaption', 0x51FFFC),
                            ('dws2Tokenizer.TState.Create', 0x52250C),
                            ('dws2Comp.Tdws2EmptyUnit.Destroy', 0x51934C)]:
        hit = next(h for h in reference['structural'] if h['symbol'] == symbol)
        native_hit = next(m for m in hit['matches'] if m['address'] == address)
        example = {'source_symbol': symbol, 'native_address': f'{address:08X}', 'size': hit['size'],
                   'possible_native_addresses': len(hit['matches']), 'probe_references': hit['probe_references'],
                   'native_references': native_hit['references'],
                   'already_accepted': any(a <= address < b for f in accepted['functions'] for a, b in f['ranges'])}
        if symbol.endswith('GetVersion'):
            text = lambda pe, va: pe.get_data(va - pe.OPTIONAL_HEADER.ImageBase, 100).split(b'\0')[0].decode('latin-1')
            example['probe_literal'] = text(probe, hit['probe_references'][0]['target'])
            example['native_literal'] = text(native, native_hit['references'][0]['target'])
        if symbol == 'dws2Tokenizer.TState.Create':
            target = next(r['target'] for r in native_hit['references'] if r['kind'] == 'image_memory')
            cls = next(c for c in metadata['classes'] if c['vmt_header'] == target)
            example.update(source_constructed_class='TList', native_constructed_class=cls['name'],
                           native_constructed_class_parent=cls['parent_name'],
                           reason='Masked constructor target denotes a different independently named class; no callee/type identity')
        examples.append(example)
    architecture = []
    for prefix in ('a8ee970e', '16125b0f', '4cc0627c'):
        archive = next((LOCAL / 'archives').glob('github-' + prefix + '*.zip'))
        with zipfile.ZipFile(archive) as z:
            for name, marker in [('Source/dwsTokenizer.pas', 'UnicodeString'),
                                 ('Source/jitter/dwsJITx86.pas', 'TdwsJITx86 = class')]:
                if name not in z.namelist():
                    continue
                raw = z.read(name)
                lines = raw.decode('latin-1').splitlines()
                number, line = next((i, line) for i, line in enumerate(lines, 1) if marker in line)
                architecture.append({'archive': archive.name, 'source': name, 'sha256': sha(raw), 'line': number, 'excerpt': line.strip()})
    inputs = [ROOT / 'decomp/game/cossacks.exe', ROOT / 'decomp/reference/native_ranges.json',
              OUT.parent / 'script-engine-20261025/fingerprint.json', ROOT / 'recovery/accepted.json',
              ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE',
              ROOT / 'decomp/recovered/project-manifest.json', ROOT / 'decomp/reference/delphi_metadata.json']
    inputs += [ROOT / 'decomp/toolchain/c3' / name for name in ('geometry_catalog.py', 'rtl_catalog.py', 'inventory.py')]
    inputs += sorted(OUT.glob('compiled-*.json')) + [OUT / 'sourceforge.json', OUT / 'github-snapshots.json', OUT / 'all-history.json']
    inputs += sorted(OUT.glob('*.py'))
    save('summary.json', {'scope': 'Source provenance research and D7 candidate probes; no installation, execution or new accepted source',
                         'inputs': [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p.read_bytes())} for p in inputs],
                         'sourceforge_archives': len(sf['candidates']), 'github_snapshots': len(gh['candidates']),
                         'all_history_commits': history['commits'], 'all_history_source_blobs': history['source_blobs'],
                         'all_history_source_bytes': history['source_bytes'], 'all_history_matches': len(history['matches']),
                         'source_name_or_rare_marker_matches': sum(bool(r['class_matches'] or r['unit_matches'] or r['rare_markers']) for r in sf['candidates'] + gh['candidates']),
                         'compile_probes': rows, 'structural_examples': examples, 'architecture_examples': architecture,
                         'new_accepted_bytes': 0, 'closest_identified_version': None})
    for row in rows:
        print(row['report'], row['archive'], 'exit', row['compiler_exit_code'], 'literal max', row.get('max_literal_bytes'), flush=True)


if __name__ == '__main__':
    main()
