"""Negative tests of enum-subrange-typeinfo-20261204 (each must be refused). python tests.py"""
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import physical  # noqa: E402
import verify  # noqa: E402
import witness  # noqa: E402

ROOT = physical.ROOT
EXP = physical.EXP
read = physical.producer.read
KEY = 'tkEnumeration.TLeftRight'


def with_description(change):
    d = json.loads(read(EXP + 'subranges.json'))
    change(d[KEY])
    path = HERE / '_subranges_test.json'
    path.write_text(json.dumps(d), encoding='utf-8')
    return path


def refused(name, thunk):
    try:
        thunk()
    except (ValueError, KeyError) as e:
        print('ok  ', name, '->', str(e)[:100])
        return 1
    print('FAIL', name, 'accepted')
    return 0


def run_with(change):
    path = with_description(change)
    data = path.read_bytes()
    try:
        r = lambda p: data if p == EXP + 'subranges.json' else read(p)  # noqa: E731
        compiled = witness.check(ROOT, subranges_path=EXP + path.name)
        verify.native_checks(r, compiled)
    finally:
        path.unlink()


def main():
    compiled = witness.check(ROOT)
    verify.native_checks(read, compiled)
    print('ok   positive control')
    classes = (ROOT / 'decomp/recovered/pascal-fast-rtl-123/Classes.pas').read_text(encoding='latin-1')
    tests = [
        ('wrong maximum', lambda: run_with(lambda d: d.update(maximum=2))),
        ('other parent enumeration', lambda: run_with(lambda d: d.update(base_type='tkEnumeration.TBiDiMode'))),
        ('other unit name', lambda: run_with(lambda d: d.update(unit='Controls'))),
        ('declaration not in the source', lambda: run_with(lambda d: d.update(declaration='TLeftRight = taLeftJustify..taCenter;'))),
        ('edited declaring unit (taCenter bound)', lambda: verify.native_checks(read, witness.check(
            ROOT, extra={'Classes.pas': classes.replace('TLeftRight = taLeftJustify..taRightJustify;',
                                                        'TLeftRight = taLeftJustify..taCenter;', 1)}))),
        ('full enumeration probed as a subrange', lambda: witness.check(ROOT, probe=(HERE / witness.PROBE).read_bytes(),
                                                                       extra={'Classes.pas': classes.replace(
            'TLeftRight = taLeftJustify..taRightJustify;', 'TLeftRight = (lrLeft, lrRight);', 1)})),
    ]
    ok = sum(refused(n, t) for n, t in tests)
    print(json.dumps(dict(passed=ok + 1, total=len(tests) + 1)))
    return ok == len(tests)


if __name__ == '__main__':
    sys.exit(0 if main() else 1)
