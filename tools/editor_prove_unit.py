"""Proves recovered editor units with tracked files only, with the setup of recovery-editor/src/units.json.

    python tools/editor_prove_unit.py UNIT... [--check] [--force] [--decl DIR] [--jobs N]
    python tools/editor_prove_unit.py --all --check

units.json: "default" holds the setup of every unit, "units" what differs: compiler, lib71, stubs (extra directories,
searched before the shared ones), args (replaces the further arguments), units (the units proved, when one carrier holds
several). A unit's own stubs/ directory is searched first;
recovery-editor/accepted.json gives the addresses of the accepted routines, targets.json in the unit's directory those of
other routines that the prover cannot locate by itself; "Unit.TClass.Name#2" is the second body of an overloaded name.
A receipt that proves less than the stored one is not kept (--force keeps it); --check stores nothing.
"""
import argparse
import functools
import json
import os
import re
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / 'recovery-editor/src'
PROOFS = ROOT / '.local/ed2/carrier_proofs'
DECL = 'recovery-editor/src/_decl'
ACCEPTED = ROOT / 'recovery-editor/accepted.json'
RANK = {'proved': 2, 'bytes_differ': 1}


def setup(unit):
    table = json.loads((SRC / 'units.json').read_text(encoding='utf-8'))
    return {**table['default'], **table['units'].get(unit, {})}


def result(path):
    """(proved, compiled, state of the unit block) of a receipt, or None."""
    if not path.exists():
        return None
    d = json.loads(path.read_text(encoding='utf-8'))
    blocks = [(v.get('block') or {}).get('status') for v in (d.get('unit_code') or {}).values()]
    return sum(f['status'] == 'proved' for f in d['functions']), len(d['functions']), blocks[0] if blocks else None


def worse(new, old):
    return old is not None and (new is None or new[0] < old[0] or RANK.get(new[2], 0) < RANK.get(old[2], 0))


@functools.lru_cache(None)
def accepted_names():
    """receipt -> {symbol: [addresses]} of the accepted functions."""
    out = {}
    for f in json.loads(ACCEPTED.read_text(encoding='utf-8'))['functions'] if ACCEPTED.exists() else ():
        for p in f['proof_sources'] if f.get('name') else ():
            out.setdefault(Path(p).stem, {}).setdefault(f['name'], []).append(f['va'])
    return out


def targets(unit):
    """{symbol: address}: the accepted functions of the unit, which the prover no longer searches, and targets.json."""
    out = {n: vas[0] for n, vas in accepted_names().get(unit, {}).items() if len(vas) == 1}
    own = SRC / unit / 'targets.json'
    return {**out, **(json.loads(own.read_text(encoding='utf-8')) if own.exists() else {})}


def prove(unit, name, decl=DECL):
    """Runs the prover; returns (receipt path, messages)."""
    s, home = setup(unit), 'recovery-editor/src/' + unit
    cmd = [sys.executable, 'tools/editor_carrier_prove.py', '--carrier', home, '--entry', s.get('entry', 'Carrier.dpr'),
           '--units', ','.join(s.get('units', [unit])), '--name', name, '--compiler', s['compiler']] + ['--lib71'] * s['lib71']
    own = [home + '/stubs'] if (ROOT / home / 'stubs').is_dir() else []
    for d in own + s.get('stubs', []) + [decl if x == DECL else x for x in s['shared']]:
        cmd += ['--stub-dir', d]
    tmp = ROOT / '.local/tmp'
    tmp.mkdir(parents=True, exist_ok=True)
    at = targets(unit)
    if at:
        (tmp / (name + '.targets.json')).write_text(json.dumps(at), encoding='utf-8')
        cmd += ['--targets', '.local/tmp/%s.targets.json' % name]
    path = PROOFS / (name + '.json')
    path.unlink(missing_ok=True)
    try:
        r = subprocess.run(cmd + s['args'], cwd=ROOT, env=dict(os.environ, TEMP=str(tmp), TMP=str(tmp)), timeout=900,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, encoding='latin1')
        text = r.stdout
    except subprocess.TimeoutExpired:
        text = 'Error: time limit'
    if 'Could not create output file' in text:
        text = 'Error: another proof of %s is running, start this one again after it\n' % unit + text
    errors = [x.strip() for x in text.splitlines() if re.search(r'\) (Error|Fatal)|(Error|Fatal|error):', x)]
    return path, [x for x in errors if 'compilation failed' not in x]


def run(unit, a):
    stored = PROOFS / (unit + '.json')
    old = result(stored)
    if a.check:
        name = 'check_' + unit
        path, errors = prove(unit, name, a.decl)
        new = result(path)
        if a.keep and path.exists():
            shutil.copy(path, Path(a.keep) / (unit + '.json'))
        path.unlink(missing_ok=True)
        shutil.rmtree(ROOT / '.local/ed2/carrier_build' / name, ignore_errors=True)
    else:
        saved = stored.read_bytes() if stored.exists() else None
        path, errors = prove(unit, unit, a.decl)
        new = result(path)
        if saved and worse(new, old) and not a.force:
            stored.write_bytes(saved)
            errors.insert(0, 'receipt restored')
    show = lambda r: '%d/%d %s' % r if r else '-'  # noqa: E731
    bad = new is None or worse(new, old)
    return bad, '%-5s %s: %s (stored: %s)%s' % ('WORSE' if bad else 'ok', unit, show(new), show(old),
                                                ''.join('\n      ' + x[:200] for x in errors[:a.errors] if bad))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('units', nargs='*')
    ap.add_argument('--all', action='store_true', help='every unit with a carrier or an entry of its own')
    ap.add_argument('--check', action='store_true', help='compare with the stored receipt, store nothing')
    ap.add_argument('--force', action='store_true', help='keep a receipt that proves less')
    ap.add_argument('--decl', default=DECL, help='another directory in the place of ' + DECL)
    ap.add_argument('--keep', help='with --check: directory for copies of the new receipts')
    ap.add_argument('--jobs', type=int, default=1)
    ap.add_argument('--errors', type=int, default=6, help='messages shown for a failure')
    a = ap.parse_args()
    units = a.units or sorted(p.name for p in SRC.glob('*') if a.all and p.name[0] != '_' and (p / setup(p.name).get('entry', 'Carrier.dpr')).is_file())
    failed = 0
    accepted_names()  # once, before the workers start
    with ThreadPoolExecutor(a.jobs) as pool:
        for bad, text in pool.map(lambda u: run(u, a), units):
            failed += bad
            print(text, flush=True)
    raise SystemExit(bool(failed))


if __name__ == '__main__':
    main()
