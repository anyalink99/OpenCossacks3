"""Owned console fixture; prove six compiled source bodies before execution."""
import hashlib
import importlib.util
import json
import shutil
import subprocess
import sys
import time
import uuid
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    if sys.flags.optimize:
        raise RuntimeError('Enabled assertions required')
    widths = load('_tx64_cpu_widths', D / 'experiments/tx64-widths-20261117/build.py')
    base = widths.base
    native, index, manifest, pins = base.p.inputs()
    out = ROOT / '.local' / ('tx64-cpu-' + uuid.uuid4().hex)
    source = out / 'fixture'
    source.mkdir(parents=True)
    inputs = {}
    for folder, name in [('pascal-tx64-widths', 'Tx64Widths.pas'),
                         ('pascal-tx64-encoding', 'Tx64State.pas'),
                         ('pascal-tx64-operands', 'Tx64Operands.pas')]:
        original = D / 'recovered' / folder / name
        shutil.copyfile(original, source / name)
        inputs[original.relative_to(ROOT).as_posix()] = digest(original)
    shutil.copyfile(HERE / 'WidthsCpu.dpr', source / 'WidthsCpu.dpr')
    inputs[(HERE / 'WidthsCpu.dpr').relative_to(ROOT).as_posix()] = digest(HERE / 'WidthsCpu.dpr')
    inputs[(HERE / 'run.py').relative_to(ROOT).as_posix()] = digest(HERE / 'run.py')
    for module in list(sys.modules.values()) + [base.carrier_compile, base.p]:
        path = Path(getattr(module, '__file__', '') or '.').resolve()
        if path.suffix == '.py' and path.is_relative_to(D.resolve()):
            inputs[path.relative_to(ROOT).as_posix()] = digest(path)
    snapshot = {p.name: digest(p) for p in source.iterdir()}
    settings = widths.old.old.settings(manifest)
    settings.update(source_directory='fixture', entry_point='WidthsCpu.dpr',
                    output_image='WidthsCpu.exe', unit_directories=[])
    compiled = base.carrier_compile.compile_carrier(out, settings)
    entries = base.b.b.b.map_entries((source / 'build/WidthsCpu.map').read_text(), compiled)
    names = {q['symbol']: q['address'] for q in sorted(entries, key=lambda q: -q['segment'])}
    reports = [json.loads((D / 'experiments' / name / 'proof.json').read_bytes())
               for name in ['tx64-widths-20261117', 'tx64-encoding-20261117']]
    wanted = {'Tx64Widths.ScalarWidth', 'Tx64Widths.WidthBytes', 'Tx64Widths.ClampScale',
              'Tx64State.ClearModRM', 'Tx64State.ClearSIB', 'Tx64State.ClearScalar'}
    proven = []
    for row in [q for report in reports for q in report['functions'] if q['map_symbol'] in wanted]:
        symbol = row['map_symbol']
        at = names[symbol]
        raw = widths.image_bytes(native, row['va'], row['size'])
        assert raw.hex() == row['native']
        code = widths.image_bytes(compiled, at, row['size'])
        if symbol == 'Tx64Widths.WidthBytes':
            widths.cases.prove(code, at, compiled, raw, row['va'], native, {})
        else:
            base.p.prove_body(code, at, compiled, raw, row['va'], native, {}, spans=[],
                              finally_handlers=(0x404d1c,))
        following = min(q['address'] for q in entries
                        if q['segment'] == 1 and q['address'] > at)
        assert following - at == (row['size'] + 3) // 4 * 4
        proven.append(dict(symbol=symbol, native_va=row['va'], compiled_va=at,
                           size=row['size'], compiled_sha256=hashlib.sha256(code).hexdigest()))
    assert {q['symbol'] for q in proven} == wanted
    executable = source / 'build/WidthsCpu.exe'
    before_exe = digest(executable)
    start = time.time()
    child = subprocess.Popen([str(executable)], cwd=source / 'build',
                             stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    try:
        stdout, stderr = child.communicate(timeout=10)
    except subprocess.TimeoutExpired:
        child.kill()
        child.communicate()
        raise
    assert child.returncode == 0 and stdout.strip() == b'PASS 1084' and not stderr, (child.returncode, stdout, stderr)
    assert digest(executable) == before_exe
    assert all(digest(source / name) == value for name, value in snapshot.items())
    assert all(digest(ROOT / name) == value for name, value in inputs.items())
    result = dict(passed=True, checks=1084, source_credit=0, owned_pid=child.pid,
                  executable=str(executable.relative_to(ROOT)), executable_sha256=before_exe,
                  wall_seconds=time.time()-start, inputs=inputs, snapshot=snapshot,
                  exact_body_proofs=proven, stdout=stdout.decode().strip(),
                  compiler_profile=settings['compiler_profile'],
                  compiler_sha256=settings['compiler_sha256'],
                  libraries=settings['libraries'],
                  engine_runtime=False, source_edit=False, game_assets_required=False,
                  unsigned_negative_width=2)
    (out / 'result.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(dict(passed=True, checks=1084, evidence=str(out / 'result.json'))))


if __name__ == '__main__':
    main()
