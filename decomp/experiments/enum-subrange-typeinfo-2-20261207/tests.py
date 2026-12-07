"""Negative tests of enum-subrange-typeinfo-2-20261207 (each must be refused). python tests.py"""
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
KEY = 'tkEnumeration.TBorderStyle'
FORMS = 'decomp/recovered/pascal-vcl-142/Forms.pas'
MENUS = 'decomp/recovered/pascal-fast-vcl-117/Menus.pas'
MENU_KEY = 'tkEnumeration.TMenuAutoFlag'
TEST = '_subranges_test.json'


def write_test(described):
    path = HERE / TEST
    path.write_text(json.dumps(described), encoding='utf-8')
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
    """Both entries, the Forms entry's description changed; witness and native checks."""
    d = json.loads(read(EXP + 'subranges.json'))
    change(d[KEY])
    path = write_test(d)
    data = path.read_bytes()
    try:
        r = lambda p: data if p == EXP + 'subranges.json' else read(p)  # noqa: E731
        verify.native_checks(r, witness.check(ROOT, subranges_path=EXP + TEST))
    finally:
        path.unlink()


def run_unplaced(new_key):
    """The Forms entry under a key that neither placement source knows (witness record renamed alike)."""
    d = json.loads(read(EXP + 'subranges.json'))
    d[new_key] = d.pop(KEY)
    path = write_test(d)
    data = path.read_bytes()
    try:
        compiled = witness.check(ROOT)
        compiled[new_key] = compiled.pop(KEY)
        r = lambda p: data if p == EXP + 'subranges.json' else read(p)  # noqa: E731
        verify.native_checks(r, compiled)
    finally:
        path.unlink()


def run_forms(text):
    """Only the Forms entry, compiled with an edited Forms.pas."""
    path = write_test({KEY: json.loads(read(EXP + 'subranges.json'))[KEY]})
    try:
        verify.native_checks(read, witness.check(ROOT, subranges_path=EXP + TEST, extra={'Forms.pas': text}))
    finally:
        path.unlink()


def run_menus(text):
    """Only the Menus entry, compiled with an edited Menus.pas."""
    path = write_test({MENU_KEY: json.loads(read(EXP + 'subranges.json'))[MENU_KEY]})
    try:
        verify.native_checks(read, witness.check(ROOT, subranges_path=EXP + TEST, extra={'Menus.pas': text}))
    finally:
        path.unlink()


def run_full():
    """The full enumeration TFormBorderStyle (BaseType = itself) described as a subrange of the same layer."""
    d = json.loads(read(EXP + 'subranges.json'))[KEY]
    d.update(declaration='TFormBorderStyle = (bsNone, bsSingle, bsSizeable, bsDialog, bsToolWindow, bsSizeToolWin);',
             maximum=5)
    path = write_test({'tkEnumeration.TFormBorderStyle': d})
    try:
        witness.check(ROOT, subranges_path=EXP + TEST)
    finally:
        path.unlink()


def main():
    counts = verify.native_checks(read, witness.check(ROOT))
    print('ok   positive control', dict(counts))
    forms = (ROOT / FORMS).read_text(encoding='latin-1')
    decl = 'TBorderStyle = bsNone..bsSingle;'
    table = 'BorderStyles: array[TBorderStyle] of DWORD = (0, WS_BORDER);'
    menus = (ROOT / MENUS).read_text(encoding='latin-1')
    tests = [
        ('wrong maximum', lambda: run_with(lambda d: d.update(maximum=2))),
        ('other parent enumeration', lambda: run_with(lambda d: d.update(base_type='tkEnumeration.TMenuItemAutoFlag'))),
        ('other unit name', lambda: run_with(lambda d: d.update(unit='Controls'))),
        ('declaration not in the source', lambda: run_with(lambda d: d.update(declaration='TBorderStyle = bsNone..bsSizeable;'))),
        ('unplaced subrange (no editor placement, no descriptor binding)', lambda: run_unplaced('tkEnumeration.TBorderStyles')),
        ('edited declaring unit Forms (bsSizeable bound, dependants no longer compile)', lambda: run_forms(
            forms.replace(decl, 'TBorderStyle = bsNone..bsSizeable;', 1).replace(
                table, 'BorderStyles: array[TBorderStyle] of DWORD = (0, WS_BORDER, WS_THICKFRAME);', 1))),
        ('edited declaring unit Menus (maParent bound, dependants no longer compile)', lambda: run_menus(
            menus.replace('TMenuAutoFlag = maAutomatic..maManual;', 'TMenuAutoFlag = maAutomatic..maParent;', 1).replace(
                'cMenuAutoFlagToItem: array [TMenuAutoFlag] of TMenuItemAutoFlag = (maAutomatic, maManual);',
                'cMenuAutoFlagToItem: array [TMenuAutoFlag] of TMenuItemAutoFlag = (maAutomatic, maManual, maParent);', 1))),
        ('full enumeration described as a subrange', run_full),
    ]
    ok = sum(refused(n, t) for n, t in tests)
    print(json.dumps(dict(passed=ok + 1, total=len(tests) + 1)))
    return ok == len(tests)


if __name__ == '__main__':
    sys.exit(0 if main() else 1)
