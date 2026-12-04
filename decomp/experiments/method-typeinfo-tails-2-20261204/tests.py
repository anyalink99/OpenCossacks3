"""Negative tests of method-typeinfo-tails-2-20261204 (each must be refused). python tests.py"""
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


def reader_with(path, data):
    def r(p):
        return data if p == path else read(p)
    return r


def refused(name, thunk):
    try:
        thunk()
    except (ValueError, KeyError, AssertionError) as e:
        print('ok  ', name, '->', str(e)[:100])
        return 1
    print('FAIL', name, 'accepted')
    return 0


def main():
    ok = total = 0
    fixture = witness.check(ROOT)
    verify.native_checks(read, fixture)  # positive control
    print('ok   positive control')
    typeless = json.loads(read(EXP + 'typeless.json'))

    def t1():  # a typeless name that has a placed TypeInfo (TObject)
        bad = dict(typeless, TObject=dict(unit='System', source='decomp/recovered/tools/Delphi7/lib/SYSTEM.DCU'))
        physical.declare.resolved(reader_with(EXP + 'typeless.json', json.dumps(bad).encode()), EXP)

    def t2():  # a name with a native TypeInfo record (TLexeme, tkRecord) declared typeless
        manifest = json.loads(read('decomp/recovered/project.json'))
        code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
        verify.no_native_typeinfo(read('decomp/game/cossacks.exe'), code, ['TTexPoint', 'TLexeme'])

    def t3():  # TRenderContextInfo gains a managed field in its accepted unit: it gets TypeInfo, the reference is not nil
        text = (ROOT / typeless['TRenderContextInfo']['source']).read_text(encoding='latin-1')
        text = text.replace('TRenderContextInfo = record\n      scene : TObject;',
                            'TRenderContextInfo = record\n      scene : TObject; sceneName : AnsiString;', 1)
        assert 'sceneName' in text
        witness.check(ROOT, extra={'GLTexture.pas': text})

    def t4():  # the probe declares texPoint with another type: compiled parameter list differs from native
        probe = (HERE / witness.PROBE).read_bytes().replace(b'var texPoint: TTexPoint) of object;\n  THeightFieldGetHeight2',
                                                            b'var texPoint: TVector) of object;\n  THeightFieldGetHeight2', 1)
        verify.native_checks(read, witness.check(ROOT, probe=probe))

    def t5():  # a typeless name not declared in its source
        bad = dict(typeless)
        bad['TTexPoint'] = dict(bad['TTexPoint'], source=typeless['TVector4f']['source'], unit='VectorTypes')
        p = HERE / '_typeless_test.json'
        p.write_text(json.dumps(bad), encoding='utf-8')
        try:
            witness.check(ROOT, typeless_path=EXP + '_typeless_test.json')
        finally:
            p.unlink()

    def t6():  # a selected nil reference declared as a placed type (TObject) in the probe: reference names a record
        probe = (HERE / witness.PROBE).read_bytes().replace(b'var rci: TRenderContextInfo', b'var rci: TObject', 1)
        verify.native_checks(read, witness.check(ROOT, probe=probe))

    for name, t in [('typeless name with a placed TypeInfo', t1), ('typeless name with a native TypeInfo', t2),
                    ('managed field in TRenderContextInfo', t3), ('other parameter type in the probe', t4),
                    ('typeless name not declared in its source', t5), ('nil reference compiled as a class', t6)]:
        total += 1
        ok += refused(name, t)
    print(json.dumps(dict(passed=ok + 1, total=total + 1)))
    return ok == total


if __name__ == '__main__':
    sys.exit(0 if main() else 1)
