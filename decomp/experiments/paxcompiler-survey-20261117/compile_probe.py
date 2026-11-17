"""Compile a retained source probe and compare complete candidate bodies, never execute it."""
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
from discover import ROOT, OUT, LOCAL, save, sha

sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from geometry_catalog import literal_hits, structural_hits
from inventory import image, TARGET
from rtl_catalog import map_symbols
import pefile

mode = sys.argv[1]
profile = mode.removesuffix('-resources')
source_report = json.loads((OUT / 'source-comparison.json').read_bytes())
row = source_report['candidates'][0]
original = LOCAL / 'source' / row['commit'] / 'Sources'
build = LOCAL / ('probe-' + mode)
build.mkdir(parents=True, exist_ok=True)
sources = build / 'Sources'
shutil.copytree(original, sources, dirs_exist_ok=True)
patches = []
if profile in ('encoding-repaired', 'd7-compatible', 'optimized'):
    dependency = ROOT / 'decomp/recovered/pascal-regex/RegExpr.pas'
    reference = dependency.read_bytes()
    block = re.search(rb" RusRangeLo = .*? RusRangeHiHigh = .*?;", reference, re.DOTALL)[0].strip()
    path = sources / 'RegExpr2.pas'
    before = path.read_bytes()
    start = before.index(b"  RusRangeLo = '")
    end = before.index(b'{$ENDIF}', start)
    after = before[:start] + block + b'\r\n' + before[end:]
    path.write_bytes(after)
    patches.append({'path': 'RegExpr2.pas', 'before_sha256': sha(before), 'after_sha256': sha(after),
                    'change': 'Restore syntactically corrupt ANSI Russian character constants from inspected existing TRegExpr source',
                    'reference_path': dependency.relative_to(ROOT).as_posix(), 'reference_sha256': sha(reference),
                    'replacement_block_hex': block.hex()})
if profile in ('d7-compatible', 'optimized'):
    path = sources / 'PAXCOMP_OLE.pas'
    before = path.read_bytes()
    after, replaced = re.subn(rb'PaxCompiler,\s*AnsiStrings;', b'PaxCompiler;', before)
    assert replaced == 1
    after = after.replace(b'AnsiStrings.StrLen', b'SysUtils.StrLen')
    assert after != before
    path.write_bytes(after)
    patches.append({'path': 'PAXCOMP_OLE.pas', 'before_sha256': sha(before), 'after_sha256': sha(after),
                    'change': 'Use Delphi 7 SysUtils.StrLen; remove later AnsiStrings unit dependency'})
if profile == 'optimized':
    path = sources / 'PaxCompiler.def'
    before = path.read_bytes()
    after = before.replace(b'{$O-}', b'{$O+}')
    assert after != before
    path.write_bytes(after)
    patches.append({'path': 'PaxCompiler.def', 'before_sha256': sha(before), 'after_sha256': sha(after),
                    'change': 'Enable optimization for alternate comparison profile; unchanged method sources'})
dpr = build / 'PaxProbe.dpr'
dpr.write_bytes(b'''library PaxProbe;
uses PaxCompiler, PaxProgram;
function CreateCompiler: Pointer;
begin Result := TPaxCompiler.Create(nil); end;
function CreatePascalLanguage: Pointer;
begin Result := TPaxPascalLanguage.Create(nil); end;
function CreateProgram: Pointer;
begin Result := TPaxProgram.Create(nil); end;
function CompileScript(Compiler: TPaxCompiler): Boolean;
begin Result := Compiler.Compile; end;
exports CreateCompiler, CreatePascalLanguage, CreateProgram, CompileScript;
begin end.
''')
compiler = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
lib = ROOT / 'decomp/recovered/tools/Delphi7/lib'
resource_inputs = []
if mode in ('d7-compatible-resources', 'optimized-resources'):
    # Standard empty Win32 .res header. These UI-only probe inputs are not game
    # assets, not recovered source, and never used to claim runtime correctness.
    import struct
    resource_header = struct.pack('<IIHHHHIHHII', 0, 32, 0xffff, 0, 0xffff, 0, 0, 0, 0, 0, 0)
    for name in ('Buttons.res', 'ExtDlgs.res', 'Controls.res'):
        (build / name).write_bytes(resource_header)
        resource_inputs.append({'name': name, 'sha256': sha(resource_header), 'scope': 'Empty UI resource solely for non-executed comparison carrier'})
command = [str(compiler), '-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-',
           '-U' + str(sources) + ';' + str(lib), '-I' + str(sources),
           '-N' + str(build), '-E' + str(build), str(dpr)]
result = subprocess.run(command, cwd=build, capture_output=True, timeout=90)
log = (result.stdout + result.stderr).decode('latin-1')
(build / 'compiler.log').write_bytes(log.encode())
report = {'scope': 'Fresh original-source D7 candidate probe; no runtime or source identity is asserted',
          'mode': mode, 'source_commit': row['commit'], 'source_archive_sha256': row['archive_sha256'],
          'compiler_sha256': sha(compiler.read_bytes()), 'command': command, 'dpr': dpr.read_text(),
          'patches': patches, 'compiler_exit_code': result.returncode, 'compiler_log': log}
report['probe_only_resources'] = resource_inputs
if result.returncode:
    print(log[-3000:], flush=True)
else:
    native, _ = image()
    index_path = ROOT / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_bytes())
    assert index['snapshot']['sha256'] == TARGET
    probe = pefile.PE(str(dpr.with_suffix('.dll')))
    symbols = map_symbols(dpr.with_suffix('.map').read_text(), probe)
    selected = [s for s in symbols if s['unit'].lower().startswith(('pax',))]
    report.update(binary_sha256=TARGET, index_sha256=sha(index_path.read_bytes()),
                  probe_sha256=sha(dpr.with_suffix('.dll').read_bytes()), map_sha256=sha(dpr.with_suffix('.map').read_bytes()),
                  linked_symbols=len(selected))
    print(len(selected), 'retained pax* symbols, checking literal bodies', flush=True)
    report['literal'] = literal_hits(native, probe, index['snapshot']['functions'], selected, symbols)
    print(len(report['literal']), 'literal candidates, checking structural bodies', flush=True)
    report['structural'] = structural_hits(native, probe, index['snapshot']['functions'], selected, symbols)
    print(len(report['structural']), 'structural candidates; NOT proofs', flush=True)
save('compiled-' + mode + '.json', report)
