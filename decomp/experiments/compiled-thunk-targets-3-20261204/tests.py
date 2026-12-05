"""Unit tests of binding rule v2 (v1's five plus three for System layers; no compile): python tests.py

1. parse_map keeps a public only when it is the only name at its address and occurs at no other address;
2. bind places a thunk target when the installing layer's MAP has the same symbol at the body's compiled_va;
3. bind refuses when the installing layer's MAP names another routine there;
4. bind refuses when two installed functions sit at the native target, or none;
5. bind refuses a compiled target without a MAP symbol.
6. v2: bind places a target installed by an editable System layer (CONTEXT['system']) with the same MAP symbol;
7. v2: a System layer naming another routine at the body's compiled_va is refused;
8. v2: the same native target installed by an ordinary and a System layer is not unique and is refused.
Synthetic VMT layouts stand in for describe.vmt_layout; the placement store is a stub with the accepted add() API.
"""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'compiled-typeinfo-tails-20261130'))
sys.path.insert(0, str(HERE))
import describe as dsc  # noqa: E402
import binding  # noqa: E402


class Place:
    def __init__(self):
        self.cells, self.via = {}, {}

    def add(self, key, cell, via):
        self.cells[key] = cell
        self.via.setdefault(key, via)
        return key


class Img:
    def __init__(self, tag):
        self.data = tag


def setup(installed_symbol, functions):
    cimg, limg = Img(b'compiled'), Img(b'installing')
    binding.MAPS.clear()
    binding.MAPS[binding.sha256(cimg.data).hexdigest()] = {0x1000: 'TFoo._AddRef'}
    binding.MAPS[binding.sha256(limg.data).hexdigest()] = {0x2000: installed_symbol}
    binding._images.clear()
    binding._images['L2'] = limg.data
    binding.CONTEXT.clear()
    binding.CONTEXT.update(place=Place(), installed={'L2': ({}, functions)})
    layouts = {id(cimg): [('thunk_0_target', -200, 'branch', 0x1000, 4)],
               id(Img): None}
    native_layout = [('thunk_0_target', -200, 'branch', 0x500000, 4)]

    def vmt_layout(img, vmt):
        return 'VMT', 'TFoo', layouts.get(id(img), native_layout)
    dsc.vmt_layout = vmt_layout
    return cimg


F = dict(name='TFoo._AddRef', va=0x500000, link_proof=dict(compiled_va=0x2000))


def test_parse_map():
    text = ('Publics by Value\n 0001:00000010       A.X\n 0001:00000020       B.Y\n 0001:00000020       B.Z\n'
            ' 0001:00000030       C.W\n 0001:00000040       C.W\nLine numbers\n')

    class Fake:
        sections = [(0x401000, 0x1000, 0x400, 'CODE')]
    old = dsc.Image
    dsc.Image = lambda data: Fake()
    try:
        got = binding.parse_map(text, b'')
    finally:
        dsc.Image = old
    assert got == {0x401010: 'A.X'}, got


def test_bound():
    cimg = setup('TFoo._AddRef', [F])
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert refused == [] and rows == [('thunk_0_target', 0x700000 - 200, 4, ['branch', 'addr@00500000', 'VMT:TFoo', -196])], rows
    assert binding.CONTEXT['place'].via['addr@00500000'] == ['symbol', 'L2', 'TFoo._AddRef', 'TFoo._AddRef']


def test_other_symbol_refused():
    cimg = setup('TBar._AddRef', [F])
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert rows == [] and refused == [('thunk_0_target', 'symbol differs in the installing layer')], refused


def test_not_unique_refused():
    for functions in ([F, dict(F, name='copy')], []):
        cimg = setup('TFoo._AddRef', functions)
        rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
        assert rows == [] and refused[0][1] == 'no unique installed function at the native target', refused


def test_no_symbol_refused():
    cimg = setup('TFoo._AddRef', [F])
    binding.MAPS[binding.sha256(cimg.data).hexdigest()] = {}
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert rows == [] and refused[0][1] == 'no MAP symbol at the compiled target', refused


def system_setup(installed_symbol, ordinary, system):
    cimg = setup(installed_symbol, ordinary)
    binding._system_images.clear()
    binding._system_images['system:S'] = binding._images.pop('L2')
    binding.CONTEXT['system'] = {'system:S': ({}, system)}
    return cimg


def test_system_bound():
    cimg = system_setup('TFoo._AddRef', [], [F])
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert refused == [] and rows == [('thunk_0_target', 0x700000 - 200, 4, ['branch', 'addr@00500000', 'VMT:TFoo', -196])], rows
    assert binding.CONTEXT['place'].via['addr@00500000'] == ['symbol', 'system:S', 'TFoo._AddRef', 'TFoo._AddRef']


def test_system_other_symbol_refused():
    cimg = system_setup('TBar._AddRef', [], [F])
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert rows == [] and refused == [('thunk_0_target', 'symbol differs in the installing layer')], refused


def test_system_and_ordinary_not_unique():
    cimg = system_setup('TFoo._AddRef', [F], [F])
    rows, refused = binding.bind(cimg, 0x600000, Img(b'native'), 0x700000, 'VMT:TFoo', ['thunk_0_target'])
    assert rows == [] and refused[0][1] == 'no unique installed function at the native target', refused


if __name__ == '__main__':
    saved = dsc.vmt_layout
    tests = [f for n, f in sorted(globals().items()) if n.startswith('test_')]
    for t in tests:
        t()
        print('ok', t.__name__)
    dsc.vmt_layout = saved
    print('%d tests passed' % len(tests))
