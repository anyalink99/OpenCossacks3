"""Fresh source-only D7 comparison carriers; never load or execute the DLLs."""
import json
from pathlib import Path
import subprocess
import sys
from acquire import ROOT, OUT, LOCAL, sha, save

sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from geometry_catalog import literal_hits, structural_hits
from rtl_catalog import map_symbols
from inventory import image, TARGET
import pefile


def main():
    candidates = json.loads((OUT / 'source-comparison.json').read_bytes())['candidates']
    chosen = [r for r in candidates if r['kind'] == 'antp_ifps2'
              or 'ifps3__' in r['label']
              or r['label'] in ('RemObjects HEAD', 'RemObjects 2006', 'RemObjects 2013', 'RemObjects 2015')]
    compiler = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
    lib = ROOT / 'decomp/recovered/tools/Delphi7/lib'
    native, _ = image()
    index_path = ROOT / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_bytes())
    assert index['snapshot']['sha256'] == TARGET
    window = [f for f in index['snapshot']['functions'] if 0x517000 <= f['ea'] < 0x536300]
    reports = []
    for number, candidate in enumerate(chosen):
        source = ROOT / candidate['source_dir']
        build = LOCAL / 'probes' / str(number)
        build.mkdir(parents=True, exist_ok=True)
        if candidate['kind'] == 'antp_ifps2':
            body = '''uses ifspas;
function CreateEngine: Pointer;
begin Result := TIfPasScript.Create(nil); end;
procedure RunEngine(E: TIfPasScript);
begin E.RunScript; end;
procedure SetScript(E: TIfPasScript; const S: string);
begin E.SetText(S); end;
exports CreateEngine, RunEngine, SetScript;
'''
        elif candidate['kind'] == 'author_archive':
            body = '''uses ifpscomp, ifps3;
function CreateCompiler: Pointer;
begin Result := TIFPSPascalCompiler.Create; end;
function CreateEngine: Pointer;
begin Result := TIFPSExec.Create; end;
function CompileScript(C: TIFPSPascalCompiler; const S: string): Boolean;
begin Result := C.Compile(S); end;
exports CreateCompiler, CreateEngine, CompileScript;
'''
        else:
            body = '''uses uPSCompiler, uPSRuntime;
function CreateCompiler: Pointer;
begin Result := TPSPascalCompiler.Create; end;
function CreateEngine: Pointer;
begin Result := TPSExec.Create; end;
function CompileScript(C: TPSPascalCompiler; const S: string): Boolean;
begin Result := C.Compile(S); end;
exports CreateCompiler, CreateEngine, CompileScript;
'''
        dpr = build / 'ScriptProbe.dpr'
        dpr.write_bytes(('library ScriptProbe;\n' + body + 'begin end.\n').encode())
        directories = sorted({p.parent for p in source.rglob('*') if p.suffix.lower() in ('.pas', '.inc')})
        search = ';'.join(map(str, directories))
        command = [str(compiler), '-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
                   '-U' + search + ';' + str(lib), '-I' + search,
                   '-N' + str(build), '-E' + str(build), str(dpr)]
        result = subprocess.run(command, cwd=build, capture_output=True, timeout=100)
        log = (result.stdout + result.stderr).decode('latin-1')
        (build / 'compiler.log').write_bytes(log.encode())
        row = {'label': candidate['label'], 'source_dir': candidate['source_dir'],
               'source_archive_sha256': candidate['archive_sha256'],
               'identity_proof_eligible': candidate.get('identity_proof_eligible', True),
               'source_patches': [], 'compiler_sha256': sha(compiler.read_bytes()),
               'command': command, 'dpr': dpr.read_text(), 'compiler_exit_code': result.returncode,
               'compiler_log': log, 'build_dir': build.relative_to(ROOT).as_posix()}
        reports.append(row)
        if result.returncode:
            print(candidate['label'], 'FAILED', log[-1100:], flush=True)
        else:
            dll, map_path = dpr.with_suffix('.dll'), dpr.with_suffix('.map')
            probe = pefile.PE(str(dll))
            symbols = map_symbols(map_path.read_text(), probe)
            selected = [s for s in symbols if s['unit'].lower().startswith(('ups', 'ifps', 'ifsp', 'ifpi'))]
            row.update(dll_sha256=sha(dll.read_bytes()), map_sha256=sha(map_path.read_bytes()),
                       linked_symbols=len(selected))
            row['literal'] = literal_hits(native, probe, index['snapshot']['functions'], selected, symbols)
            row['script_window_structural'] = structural_hits(native, probe, window, selected, symbols)
            print(candidate['label'], len(selected), 'symbols;', len(row['literal']), 'literal;',
                  len(row['script_window_structural']), 'structural candidates', flush=True)
        save('compiled-probes.json', {'scope': 'Unmodified source comparison; no DLL execution, source identity or credit claimed',
             'binary_sha256': TARGET, 'index_sha256': sha(index_path.read_bytes()),
             'structural_window': ['00517000', '00536300'], 'probes': reports})


if __name__ == '__main__':
    main()
