"""Test diagnostic-directed variant selection on standalone Delphi 7 fixtures."""

from hashlib import sha256
import os
from pathlib import Path
from statistics import median
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'archive-retry-pe-20261120'))
from delphi_pair import FILES, ROOT, image_bytes, load_pe, map_entries
sys.path.insert(0, str(ROOT/'tools'))
from proof_diagnostics import decode_side, stack_summary
from address_link import decode

BASE = 'f1adb652'
PROGRAM = '''program VariantProbe;
{$O+}{$R-}{$Q@CHECK@}
var Seen: Integer;
function Probe(A, B, C: Integer): Integer; @CONVENTION@;
begin
  Inc(Seen);
  Result := (A + B) * C@EXTRA@;
end;
begin
  if (Probe(6, 3, 5) <> @EXPECTED@) or (Seen <> 1) then Halt(1);
end.
'''
VARIANTS = [(abi, check) for abi in ('register', 'stdcall') for check in ('-', '+')]
FLAGS = ['-B', '-Q', '-GD', '-U../lib', 'VariantProbe.dpr']


def compile_one(root, label, abi, check, extra=False):
    work = root/label
    work.mkdir()
    source = PROGRAM.replace('@CONVENTION@', abi).replace('@CHECK@', check)
    source = source.replace('@EXTRA@', ' + 9' if extra else '').replace('@EXPECTED@', '54' if extra else '45')
    (work/'VariantProbe.dpr').write_bytes(source.encode('ascii'))
    env = {'SystemRoot': os.environ['SystemRoot'], 'PATH': str(Path(os.environ['SystemRoot'])/'System32'),
           'TEMP': str(root), 'TMP': str(root)}
    start = perf_counter()
    result = subprocess.run([str(root/'bin/DCC32.EXE'), *FLAGS], cwd=work, env=env,
                            capture_output=True, timeout=15)
    if result.returncode:
        raise ValueError(result.stdout.decode('latin1') + result.stderr.decode('latin1'))
    seconds = perf_counter()-start
    exe = work/'VariantProbe.exe'
    subprocess.run([str(exe)], cwd=work, env=env, check=True, timeout=10)
    pe = load_pe(exe.read_bytes())
    rows = map_entries((work/'VariantProbe.map').read_text(encoding='latin1'), pe)
    at, = {r['address'] for r in rows if r['symbol'].casefold() == 'variantprobe.probe'}
    upper = min(r['address'] for r in rows if r['segment'] == 1 and r['address'] > at)
    raw = image_bytes(pe, at, upper-at)
    instructions = decode(raw, at)
    end = next(i.address + i.size for i in instructions if i.mnemonic == 'ret')
    code = raw[:end-at]
    chunk = dict(va=at, hex=code.hex(), sha256=sha256(code).hexdigest())
    side, _ = decode_side(dict(entry=at, chunks=[chunk]), 'fixture', [])
    return dict(code=code, seconds=seconds, stack=stack_summary(side),
                overflow_branch=any(i['mnemonic'] in ('jo', 'jno') for i in side['instructions']))


def allowed(target):
    # A deliberately bounded fixture has only these two conventions and option values.
    cleanup = target['stack']['return_cleanup']
    if cleanup not in ([0], [12]):
        return []
    return [(('register' if cleanup == [0] else 'stdcall'), '+' if target['overflow_branch'] else '-')]


def arm(root, label, target, choices):
    trials = []
    for position, (abi, check) in enumerate(choices):
        candidate = compile_one(root, f'{label}-{position}', abi, check)
        exact = candidate['code'] == target['code']
        trials.append(dict(abi=abi, overflow_check=check, seconds=candidate['seconds'], exact=exact))
        if exact:
            break
    return dict(compilations=len(trials), compile_seconds=sum(i['seconds'] for i in trials),
                exact=any(i['exact'] for i in trials), attempts=trials)


def run(work):
    with TemporaryDirectory(dir=work) as scratch:
        root = Path(scratch)
        pins = {}
        for name in FILES:
            path = root/name
            data = subprocess.check_output(['git', 'show', BASE+':decomp/recovered/tools/Delphi7/'+name], cwd=ROOT)
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(data)
            pins[name] = sha256(data).hexdigest()
        cases = []
        for i, (abi, check) in enumerate((('register', '+'), ('stdcall', '+'))):
            target = compile_one(root, f'target-{i}', abi, check)
            assert allowed(target) == [(abi, check)]
            modes = [('full', VARIANTS), ('guided', allowed(target))]
            if i:
                modes.reverse()
            arms = {mode: arm(root, f'{mode}-{i}', target, picks) for mode, picks in modes}
            assert all(a['exact'] for a in arms.values())
            cases.append(dict(abi=abi, overflow_check=check, stack=target['stack'], matching=arms))
        foreign = compile_one(root, 'negative-target', 'stdcall', '+', extra=True)
        negative = arm(root, 'negative', foreign, allowed(foreign))
        assert not negative['exact']
    return dict(base=BASE, pinned_inputs=pins, flags=FLAGS, cases=cases, negative=negative, source_credit=0,
                total_compilations={m: sum(c['matching'][m]['compilations'] for c in cases) for m in ('full','guided')},
                total_compilation_seconds={m: sum(c['matching'][m]['compile_seconds'] for c in cases)
                                           for m in ('full','guided')})
