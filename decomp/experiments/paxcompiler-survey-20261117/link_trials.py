"""Link vendor D7 DCUs for static identification only; never recovered-source credit."""
import json
from pathlib import Path
import struct
import subprocess
import sys
import zipfile
from discover import ROOT, OUT, LOCAL, sha, save
from vmt_inventory import inventory

sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from geometry_catalog import literal_hits, structural_hits
from rtl_catalog import map_symbols
from inventory import image, TARGET
import pefile


def main():
    downloads = json.loads((OUT / 'vendor-downloads.json').read_bytes())['packages']
    packages = [p for p in downloads if p['capture']['original'].endswith('/paxcomp_d7.zip')]
    compiler = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
    lib = ROOT / 'decomp/recovered/tools/Delphi7/lib'
    native, raw = image()
    index_path = ROOT / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_bytes())
    assert index['snapshot']['sha256'] == TARGET
    window = [f for f in index['snapshot']['functions'] if 0x517000 <= f['ea'] < 0x536300]
    script_names = {c['name'] for c in json.loads((OUT.parent / 'script-engine-20261025/fingerprint.json').read_bytes())['classes']}
    header = struct.pack('<IIHHHHIHHII', 0, 32, 0xffff, 0, 0xffff, 0, 0, 0, 0, 0, 0)
    reports = []
    for package in packages:
        stamp = package['capture']['timestamp']
        build = LOCAL / ('trial-' + stamp)
        units = build / 'vendor-d7'
        units.mkdir(parents=True, exist_ok=True)
        inputs = []
        with zipfile.ZipFile(ROOT / package['local']) as z:
            for name in z.namelist():
                path = Path(name)
                if not name.lower().startswith('d7/') or path.suffix.lower() not in ('.dcu', '.def', '.inc', '.res'):
                    continue
                data = z.read(name)
                (units / path.name).write_bytes(data)
                inputs.append({'path': name, 'sha256': sha(data)})
        for name in ('Buttons.res', 'ExtDlgs.res', 'Controls.res'):
            (build / name).write_bytes(header)
        dpr = build / 'TrialProbe.dpr'
        dpr.write_bytes(b'''library TrialProbe;
uses PaxCompiler, PaxProgram;
function CreateCompiler: Pointer;
begin Result := TPaxCompiler.Create(nil); end;
function CreatePascalLanguage: Pointer;
begin Result := TPaxPascalLanguage.Create(nil); end;
function CreateProgram: Pointer;
begin Result := TPaxProgram.Create(nil); end;
function CompileScript(Compiler: TPaxCompiler; ProgramObject: TPaxProgram): Boolean;
begin Result := Compiler.Compile(ProgramObject); end;
exports CreateCompiler, CreatePascalLanguage, CreateProgram, CompileScript;
begin end.
''')
        command = [str(compiler), '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
                   '-U' + str(units) + ';' + str(lib), '-I' + str(units),
                   '-N' + str(build), '-E' + str(build), str(dpr)]
        result = subprocess.run(command, cwd=build, capture_output=True, timeout=60)
        log = (result.stdout + result.stderr).decode('latin-1')
        (build / 'compiler.log').write_bytes(log.encode())
        row = {'timestamp': stamp, 'archive_sha256': package['sha256'], 'vendor_inputs': inputs,
               'compiler_sha256': sha(compiler.read_bytes()), 'command': command, 'dpr': dpr.read_text(),
               'compiler_exit_code': result.returncode, 'compiler_log': log,
               'probe_only_resources': {'names': ['Buttons.res', 'ExtDlgs.res', 'Controls.res'], 'sha256': sha(header),
                                        'scope': 'Empty standard UI .res carriers for non-executed code comparison only'}}
        reports.append(row)
        if result.returncode:
            print(stamp, 'LINK FAILED', log[-1100:], flush=True)
            save('trial-probes.json', {'scope': 'Binary-only vendor DCU identification; source recovery and runtime are not claimed', 'probes': reports})
            continue
        dll = dpr.with_suffix('.dll')
        probe = pefile.PE(str(dll))
        symbols = map_symbols(dpr.with_suffix('.map').read_text(), probe)
        selected = [s for s in symbols if s['unit'].lower().startswith('pax')]
        classes = inventory(dll.read_bytes())
        row.update(probe_sha256=sha(dll.read_bytes()), map_sha256=sha(dpr.with_suffix('.map').read_bytes()),
                   linked_symbols=len(selected), class_count=len(classes),
                   script_class_overlap=[c for c in classes if c['name'] in script_names],
                   pax_classes=[c for c in classes if c['name'].startswith('TPax') or c['name'] in ('TKernel', 'TParser', 'TScanner', 'TEmitter')])
        print(stamp, len(selected), 'pax* symbols; comparing full-index literal bodies', flush=True)
        row['literal'] = literal_hits(native, probe, index['snapshot']['functions'], selected, symbols)
        # A targeted structural search covers the independently bounded game
        # compiler window. No whole-image masked-match completeness is claimed.
        row['script_window_structural'] = structural_hits(native, probe, window, selected, symbols)
        print(stamp, len(row['literal']), 'literal candidates;', len(row['script_window_structural']), 'script-window shapes', flush=True)
        save('trial-probes.json', {'scope': 'Binary-only vendor DCU identification; source recovery and runtime are not claimed',
                                  'binary_sha256': TARGET, 'index_sha256': sha(index_path.read_bytes()),
                                  'structural_window': ['00517000', '00536300'], 'probes': reports})


if __name__ == '__main__':
    main()
