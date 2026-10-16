"""Bounded historical-source experiment; candidates never earn recovery credit."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--reference-root', type=Path, required=True)
    parser.add_argument('--downloads', type=Path, required=True)
    options = parser.parse_args()
    reference = options.reference_root.resolve()
    downloads = options.downloads.resolve()
    output = Path(__file__).resolve().parent
    sys.path.insert(0, str(reference / 'decomp/toolchain/c3'))
    from geometry_catalog import public_headers, retention_probe, literal_hits
    from inventory import image, TARGET
    from rtl_catalog import map_symbols
    import pefile

    native, _ = image()
    index_path = reference / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_text())
    assert index['snapshot']['sha256'] == TARGET
    compiler = reference / 'decomp/.local/toolchains/original/DCC32.EXE'
    compiler_lib = reference / 'decomp/.local/toolchains/lib'
    sources = [
        ('GLScene-0.9.1-2003', downloads / 'glscene-0.9.1/Source/Base/Geometry.pas'),
        ('GLScene-1.0.0.0714-2006', downloads / 'glscene-1.0.0.0714/Source/Base/VectorGeometry.pas'),
        ('existing-Lazarus-snapshot', reference / 'decomp/.local/upstream/GLScene/Source/base/glvectorgeometry.pas'),
        ('GLScene-0.9.1-BB', downloads / 'glscene-0.9.1/Source/Base/GeometryBB.pas'),
        ('GLScene-1.0.0.0714-BB', downloads / 'glscene-1.0.0.0714/Source/Base/GeometryBB.pas'),
        ('existing-Lazarus-BB', reference / 'decomp/.local/upstream/GLScene/Source/base/geometrybb.pas'),
    ]
    report = {
        'scope': 'Literal complete reference-free body candidates, not recovered or integrated source',
        'binary_sha256': TARGET,
        'index_sha256': hashlib.sha256(index_path.read_bytes()).hexdigest(),
        'compiler_sha256': hashlib.sha256(compiler.read_bytes()).hexdigest(),
        'revisions': [],
    }
    accepted_path = reference / 'recovery/accepted.json'
    accepted = json.loads(accepted_path.read_text())
    report['accepted_ledger_sha256'] = hashlib.sha256(accepted_path.read_bytes()).hexdigest()
    accepted_ranges = [(lo, hi) for f in accepted['functions'] for lo, hi in f['ranges']]
    for name, path in sources:
        row = {'revision': name, 'source': str(path)}
        report['revisions'].append(row)
        build = output / name
        build.mkdir(exist_ok=True)
        try:
            text = path.read_text(encoding='latin-1')
            row['source_sha256'] = hashlib.sha256(path.read_bytes()).hexdigest()
            unit = re.search(r'(?im)^unit\s+(\w+)\s*;', text)[1]
            headers, _ = public_headers(text)
            root = path.parent.parent
            vector_types = next(p.stem for p in path.parent.glob('*.pas') if p.stem.lower() in ('vectortypes', 'glvectortypes'))
            probe_text = retention_probe(headers).replace('GLVectorGeometry', unit).replace('GLVectorTypes', vector_types)
            if unit.lower() == 'geometrybb':
                geometry = next(p.stem for p in path.parent.glob('*.pas') if p.stem.lower() in ('geometry', 'vectorgeometry', 'glvectorgeometry'))
                probe_text = probe_text.replace('uses ', 'uses ' + geometry + ', ', 1)
            source = build / 'GeometryCatalogProbe.dpr'
            source.write_text(probe_text, encoding='utf-8')
            units = [path.parent, root / 'Platform', root, compiler_lib]
            command = [str(compiler), '-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
                       '-U' + ';'.join(map(str, units)), '-I' + str(root),
                       '-N' + str(build), '-E' + str(build), str(source)]
            result = subprocess.run(command, cwd=build, capture_output=True, text=True, errors='replace', timeout=40)
            (build / 'compiler.log').write_text(result.stdout + result.stderr)
            row['compiler_exit_code'] = result.returncode
            row['public_declarations'] = len(headers)
            if result.returncode:
                row['error'] = (result.stdout + result.stderr)[-1800:]
                continue
            binary = source.with_suffix('.dll')
            probe = pefile.PE(str(binary))
            all_symbols = map_symbols(source.with_suffix('.map').read_text(), probe)
            symbols = [s for s in all_symbols if s['unit'].lower() == unit.lower()]
            findings = literal_hits(native, probe, index['snapshot']['functions'], symbols, all_symbols)
            row.update(linked_symbols=len(symbols), findings=findings,
                       unambiguous=sum(not r['ambiguous'] for r in findings),
                       probe_sha256=hashlib.sha256(binary.read_bytes()).hexdigest())
            addresses = {}
            for finding in findings:
                for match in finding['matches']:
                    for address in match['native_addresses']:
                        addresses[address] = match['size']
            row['candidate_native_addresses'] = len(addresses)
            row['candidate_native_bytes'] = sum(addresses.values())
            fresh = {address: size for address, size in addresses.items()
                     if not any(address < hi and lo < address + size for lo, hi in accepted_ranges)}
            row['not_accepted_candidates'] = [{'address': address, 'size': size} for address, size in sorted(fresh.items())]
            row['not_accepted_candidate_bytes'] = sum(fresh.values())
            print(name, 'symbols', len(symbols), 'candidates', len(findings), 'single-address', row['unambiguous'], 'bytes', row['candidate_native_bytes'], flush=True)
        except Exception as error:
            row['error'] = str(error)
            print(name, 'ERROR', error, flush=True)
        finally:
            (output / 'report.json').write_text(json.dumps(report, indent=2))
    baseline = {address for f in report['revisions'][2].get('findings', [])
                for match in f['matches'] for address in match['native_addresses']}
    for row in report['revisions']:
        extra = [r for r in row.get('not_accepted_candidates', []) if r['address'] not in baseline]
        row['new_vs_existing_probe_candidates'] = extra
        row['new_vs_existing_probe_candidate_bytes'] = sum(r['size'] for r in extra)
    dws_root = downloads / 'dws2-2.0/dws2rel'
    native_metadata = json.loads((reference / 'decomp/reference/delphi_metadata.json').read_text())
    native_classes = {c['name'] for c in native_metadata['classes']}
    source_classes = set()
    for pascal in dws_root.rglob('*.pas'):
        source_classes.update(re.findall(r'(?i)\b(\w+)\s*=\s*class\b', pascal.read_text(encoding='latin-1')))
    dws = {'archive_sha256': hashlib.sha256((downloads / 'dws2src20-20030907.zip').read_bytes()).hexdigest(),
           'source_classes': len(source_classes), 'native_class_name_overlap': sorted(source_classes & native_classes),
           'native_TDS_classes': sorted(c for c in native_classes if c.startswith('TDS')),
           'DWS_TDS_classes': sorted(c for c in source_classes if c.startswith('TDS')),
           'native_script_units': [u['name'] for u in native_metadata['package']['contains'] if u['name'].startswith('ds')]}
    report['dws2'] = dws
    build = output / 'DWSII-2.0-2003'
    build.mkdir(exist_ok=True)
    source = build / 'DwsProbe.dpr'
    source.write_text('library DwsProbe;\nuses dws2Comp;\nfunction CreateScript: Pointer;\nbegin\nResult := TDelphiWebScriptII.Create(nil);\nend;\nexports CreateScript;\nbegin end.\n')
    units = [dws_root / 'Source', dws_root / 'Libraries', compiler_lib]
    command = [str(compiler), '-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
               '-U' + ';'.join(map(str, units)), '-I' + str(dws_root / 'Source'),
               '-N' + str(build), '-E' + str(build), str(source)]
    result = subprocess.run(command, cwd=build, capture_output=True, text=True, errors='replace', timeout=40)
    (build / 'compiler.log').write_text(result.stdout + result.stderr)
    dws['compiler_exit_code'] = result.returncode
    if result.returncode:
        dws['compiler_error'] = (result.stdout + result.stderr)[-1800:]
    else:
        binary = source.with_suffix('.dll')
        probe = pefile.PE(str(binary))
        all_symbols = map_symbols(source.with_suffix('.map').read_text(), probe)
        symbols = [s for s in all_symbols if s['unit'].lower().startswith('dws2')]
        findings = literal_hits(native, probe, index['snapshot']['functions'], symbols, all_symbols)
        dws.update(linked_symbols=len(symbols), findings=findings,
                   probe_sha256=hashlib.sha256(binary.read_bytes()).hexdigest())
        print('DWSII', len(symbols), 'linked symbols;', len(findings), 'literal candidates', flush=True)
    (output / 'report.json').write_text(json.dumps(report, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
