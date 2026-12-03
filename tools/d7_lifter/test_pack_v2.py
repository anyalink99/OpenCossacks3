"""pack v2: a DCU_RETIRE round may empty a stock DCU layer, which keeps its manifest slot (owner decision 2026-12-03, Q2).

Each test runs the real pack.py (v1) or pack_v2.py in a sandbox root (copies of tools/d7_lifter, decomp/toolchain/c3,
the DCU exchange modules, base round 246's build.py/verify.py; a synthetic manifest and native index), then executes
the generated verify.py's install() on the sandbox manifest with the round build stubbed, and runs the transition
check of preflight (recovery_dcu_retirement_v2.normalize_previous + the prefix rule) on the result.

    python tools/d7_lifter/test_pack_v2.py
"""
import ast
import copy
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import types
import unittest

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / 'tools'))
from recovery_coordination import Refusal  # noqa: E402
from recovery_preflight import inspect_project  # noqa: E402
import recovery_dcu_retirement_v2 as DCU  # noqa: E402

BASE = 'game-template-bodies-246-20261123'
STOCK = 'pascal-stock-rtl'
IMAGE_BASE = 0x400000
VA, SIZE = 0x420784, 10            # Variants.TCustomVariantType._AddRef, the last row of pascal-stock-rtl
OTHER_VA = 0x410B44                # a second stock row (non-emptying case)


def stock_row(va, symbol, size=SIZE):
    return dict(baseline_sha256=f'{va:064x}', file_offset=va - IMAGE_BASE, instructions=5, map_symbol=symbol, name=symbol,
                origin='stock_dcu', size=size, unit=symbol.split('.')[0], va=va,
                link_proof=dict(native_va=va, native_sha256=f'{va:064x}', size=size, compiled_va=va + 0x10000,
                                compiled_sha256=f'{va:064x}', patches=[], schema=1, instruction_sizes=[1, 2, 3, 1, 3]))


def stock_layer(rows):
    return dict(claim='Stock DCUs freshly linked', compiler='tools/Delphi7/bin/DCC32.EXE', entry_point='LibraryProbe.dpr',
                functions=rows, libraries=[], library_directory='tools/Delphi7/lib', origin='stock_dcu',
                output_image='LibraryProbe.exe', skipped=[dict(name='System.X', reason='r', va=0x401000)],
                source_directory=STOCK, sources=[dict(path=STOCK + '/LibraryProbe.dpr', sha256='0' * 64)])


def pascal_layer(module, rows):
    return dict(module=module, origin='recovered_pascal', source_directory='pascal-' + module, entry_point=module + '.dpr',
                functions=[dict(r, origin=None) for r in rows])


def manifest(*layers):
    return dict(image_base=IMAGE_BASE, pascal=dict(compiler='tools/Delphi7/bin/DCC32.EXE', functions=[], skipped=[],
                                                   source_directory='pascal', sources=[]),
                pascal_layers=[pascal_layer('first', [stock_row(0x401200, 'GB.First')]), *layers,
                               pascal_layer('later', [stock_row(0x430000, 'GB.Later')])])


def winner(va, symbol, unit='GB00420784_IXC', size=SIZE):
    text = (f'unit {unit};\ninterface\ntype\n  TCustomVariantType = class(TObject)\n  protected\n'
            '    function _AddRef: Integer; stdcall;\n  end;\nimplementation\n'
            'function TCustomVariantType._AddRef: Integer;\nbegin\n  Result := -1;\nend;\nend.\n')
    return dict(va=va, key=f'{va:08X}', size=size, name=symbol, unit=unit, text=text, symbol=symbol,
                keep='@TCustomVariantType.ClassName', keep_classes=['TCustomVariantType'], toolchain='delphi71')


class Sandbox:
    """A throw-away root with exactly the files pack.py reads (ROOT = parents[2] of the pack.py copy)."""

    def __init__(self):
        self.root = Path(tempfile.mkdtemp(prefix='packv2-'))
        copy_tree = lambda rel, pattern='*': [self._copy(p) for p in (REPO / rel).rglob(pattern) if p.is_file()]
        copy_tree('tools/d7_lifter', '*.py')
        copy_tree('decomp/toolchain/c3', '*.py')
        for rel in ('tools/recovery_dcu_retirement.py', 'tools/recovery_dcu_retirement_v2.py',
                    'tools/recovery_sysutils_transition.py', f'decomp/experiments/{BASE}/build.py',
                    f'decomp/experiments/{BASE}/verify.py', 'decomp/recovered/pascal-game-template-bodies-8-20261123/README.md'):
            self._copy(REPO / rel)
        index = {'ranges': {str(VA): dict(chunks=[dict(start=VA, end=VA + SIZE)]),
                            str(OTHER_VA): dict(chunks=[dict(start=OTHER_VA, end=OTHER_VA + SIZE)])}}
        self.write('decomp/reference/native_ranges.json', index)
        (self.root / 'readme.md').write_text('# Template round\n', encoding='utf-8')

    def _copy(self, path):
        target = self.root / path.relative_to(REPO)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)

    def write(self, rel, value):
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes((json.dumps(value, indent=2) + '\n').encode())

    def pack(self, tool, rnd, winners, project, toolchain='delphi71'):
        """Run pack.py / pack_v2.py; returns (returncode, output, experiment directory)."""
        self.write('decomp/recovered/project.json', project)
        self.write(f'w{rnd}.json', winners)
        env = dict(os.environ, DCU_RETIRE='1', TOOLCHAIN=toolchain)
        for key in ('REVISION', 'EXTEND', 'INDEX_SPLIT', 'RULES_WAVE', 'DATE', 'BASE_DATE'):
            env.pop(key, None)
        done = subprocess.run([sys.executable, str(self.root / 'tools/d7_lifter' / tool), f'w{rnd}.json', str(rnd), '246',
                               'readme.md'], cwd=self.root, env=env, capture_output=True, text=True)
        return done.returncode, done.stdout + done.stderr, self.root / f'decomp/experiments/game-template-bodies-{rnd}-20261123'

    def close(self):
        shutil.rmtree(self.root, ignore_errors=True)


def generated_install(experiment, sandbox_root):
    """The generated verify.py's install() (and its module constants), executed against the sandbox manifest with the
    round build stubbed: link proofs and file offsets as a proved replacement of the stock row would carry them."""
    text = (experiment / 'verify.py').read_text(encoding='utf-8')
    tree = ast.parse(text)
    selection = json.loads((experiment / 'selection.json').read_bytes())
    build = types.SimpleNamespace(
        MODULE=experiment.name, UNIT='pascal-' + experiment.name, ENTRY='GameTemplateBodies.dpr', IMAGE='x.dll',
        read=lambda name: json.loads((experiment / name).read_bytes()),
        link_proof=lambda q: dict(native_va=q['va'], size=q['size'], native_sha256=q['native_sha256'],
                                  compiled_va=q['va'] + 0x20000, compiled_sha256=q['native_sha256'], patches=[], schema=1),
        vcl_res=types.SimpleNamespace(with_res=lambda layer: layer),
        toolchain71=types.SimpleNamespace(delphi71=lambda layer: layer),
        base=types.SimpleNamespace(base=types.SimpleNamespace(carrier_compile=types.SimpleNamespace(PROFILE='carrier'))))
    namespace = dict(json=json, copy=copy, sys=sys, Path=Path, build=build, D=sandbox_root / 'decomp', ROOT=sandbox_root,
                     ENC=lambda value: (json.dumps(value, indent=2, sort_keys=True) + '\n').encode(), sources=lambda: {})
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ('RETIRES', 'EMPTIES') for t in node.targets):
            exec(compile(ast.Module([node], []), 'verify.py', 'exec'), namespace)
        elif isinstance(node, ast.FunctionDef) and node.name == 'install':
            exec(compile(ast.Module([node], []), 'verify.py', 'exec'), namespace)
    namespace.setdefault('EMPTIES', None)
    namespace['DCU'] = DCU
    return namespace, selection


def report_for(selection, native=None, file_offset=None):
    rows = [dict(name=s['symbol'].split('.')[-1], map_symbol=s['symbol'], va=s['va'], size=s['size'], indexed_bytes=s['size'],
                 native_sha256=native or f'{s["va"]:064x}', instruction_sizes=[1, 2, 3, 1, 3]) for s in selection]
    offset = (lambda rva: rva) if file_offset is None else file_offset
    return dict(functions=rows), types.SimpleNamespace(get_offset_from_rva=offset)


class Repository:
    def __init__(self, project):
        self.project = project

    def json_at(self, *_):
        return self.project


def transition(before, after):
    """recovery_preflight.inspect_project: the v2 DCU exchange (and the other normalizers), then the prefix rule."""
    return inspect_project(Repository(before), 'BASE', after)


class PackV2Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.box = Sandbox()

    @classmethod
    def tearDownClass(cls):
        cls.box.close()

    def emptying(self, rnd, tool='pack_v2.py', symbol='GB00420784_IXC.TCustomVariantType._AddRef'):
        project = manifest(stock_layer([stock_row(VA, 'Variants.TCustomVariantType._AddRef')]))
        code, out, experiment = self.box.pack(tool, rnd, [winner(VA, symbol)], project)
        return project, code, out, experiment

    def install(self, experiment, project, **report):
        self.box.write('decomp/recovered/project.json', project)
        namespace, selection = generated_install(experiment, self.box.root)
        namespace['install'](*report_for(selection, **report), True)
        return json.loads((self.box.root / 'decomp/recovered/project.json').read_bytes()), namespace

    def test_v1_refuses_to_empty_the_stock_layer(self):
        _, code, out, _ = self.emptying(901, tool='pack.py')
        self.assertNotEqual(code, 0)
        self.assertIn('would empty stock layer pascal-stock-rtl', out)

    def test_v2_empties_the_stock_layer_in_its_slot(self):
        project, code, out, experiment = self.emptying(902)
        self.assertEqual(code, 0, out)
        self.assertIn('pack v2: emptied stock DCU layer(s) keep their manifest slot: pascal-stock-rtl', out)
        selection = json.loads((experiment / 'selection.json').read_bytes())
        self.assertEqual([(s['va'], s['retires_dcu']) for s in selection], [(VA, STOCK)])
        after, namespace = self.install(experiment, project)
        self.assertEqual(namespace['EMPTIES'], {STOCK})
        self.assertEqual(len(after['pascal_layers']), len(project['pascal_layers']) + 1)
        self.assertEqual(after['pascal_layers'][1], dict(project['pascal_layers'][1], functions=[]))  # same slot, no rows
        self.assertEqual(after['pascal_layers'][:-1][2:], project['pascal_layers'][2:])
        new = after['pascal_layers'][-1]
        self.assertEqual(new['dcu_retirement']['retires'], [dict(layer=STOCK, va=VA)])
        self.assertEqual([r['va'] for r in new['functions']], [VA])
        # preflight's transition check accepts it (v2 exchange of an emptied layer, unchanged prefix)
        additions, fresh = transition(project, after)
        self.assertEqual(len(additions), 1)
        self.assertEqual(fresh[0][0], (VA, VA + SIZE))
        # check mode of the generated verifier: the emptied layer is still in the manifest, without rows
        namespace['install'](*report_for(selection), False)

    def test_check_mode_refuses_a_removed_slot(self):
        project, code, out, experiment = self.emptying(903)
        self.assertEqual(code, 0, out)
        after, namespace = self.install(experiment, project)
        dropped = dict(after, pascal_layers=[q for q in after['pascal_layers'] if q.get('origin') != 'stock_dcu'])
        self.box.write('decomp/recovered/project.json', dropped)
        with self.assertRaises(AssertionError):
            namespace['install'](*report_for(json.loads((experiment / 'selection.json').read_bytes())), False)

    def test_transition_refuses_a_removed_slot(self):
        project, code, out, experiment = self.emptying(904)
        self.assertEqual(code, 0, out)
        after, _ = self.install(experiment, project)
        dropped = dict(after, pascal_layers=[q for q in after['pascal_layers'] if q.get('origin') != 'stock_dcu'])
        with self.assertRaises(Refusal):
            transition(project, dropped)

    def test_non_empty_stock_layer_packs_as_v1(self):
        project = manifest(stock_layer([stock_row(OTHER_VA, 'SysUtils.ConvertAddr'),
                                        stock_row(VA, 'Variants.TCustomVariantType._AddRef')]))
        outputs = {}
        for tool, rnd in (('pack.py', 905), ('pack_v2.py', 906)):
            code, out, experiment = self.box.pack(tool, rnd, [winner(VA, 'GB00420784_IXC.TCustomVariantType._AddRef')], project)
            self.assertEqual(code, 0, out)
            self.assertNotIn('pack v2', out)
            outputs[tool] = {p.name: p.read_bytes().replace(str(rnd).encode(), b'R') for p in sorted(experiment.iterdir())}
        self.assertEqual(outputs['pack.py'], outputs['pack_v2.py'])
        after, namespace = self.install(experiment, project)
        self.assertIsNone(namespace['EMPTIES'])
        self.assertEqual(after['pascal_layers'][1], dict(project['pascal_layers'][1], functions=[project['pascal_layers'][1]['functions'][0]]))
        transition(project, after)

    def test_non_stock_layer_is_refused(self):
        project = manifest(pascal_layer('accepted', [stock_row(VA, 'GB.TCustomVariantType._AddRef')]))
        code, out, _ = self.box.pack('pack_v2.py', 907, [winner(VA, 'GB00420784_IXC.TCustomVariantType._AddRef')], project)
        self.assertNotEqual(code, 0)
        self.assertIn('is not one installed stock_dcu row of the same size', out)

    def test_other_routine_is_refused(self):
        _, code, out, _ = self.emptying(908, symbol='GB00420784_IXC.TCustomVariantType._Release')
        self.assertNotEqual(code, 0)
        self.assertIn('by another routine', out)

    def test_replacement_must_prove_the_bytes(self):
        project, code, out, experiment = self.emptying(909)
        self.assertEqual(code, 0, out)
        for report in (dict(native='f' * 64), dict(file_offset=lambda rva: rva + 1)):
            with self.subTest(**{k: str(v)[:8] for k, v in report.items()}):
                with self.assertRaisesRegex(ValueError, 'changes the DCU interval'):
                    self.install(experiment, project, **report)
        # and the transition check refuses an emptied layer whose row has no proved replacement
        after, _ = self.install(experiment, project)
        unproved = copy.deepcopy(after)
        unproved['pascal_layers'][-1]['functions'][0]['link_proof']['native_sha256'] = 'e' * 64
        with self.assertRaises(Refusal):
            transition(project, unproved)
        without = dict(after, pascal_layers=after['pascal_layers'][:-1])
        with self.assertRaises(Refusal):
            transition(project, without)

    def test_emptied_layer_may_only_lose_its_rows(self):
        project, code, out, experiment = self.emptying(910)
        self.assertEqual(code, 0, out)
        after, _ = self.install(experiment, project)
        changed = copy.deepcopy(after)
        changed['pascal_layers'][1]['skipped'] = []
        with self.assertRaises(Refusal):
            transition(project, changed)

    def test_pinned_v1(self):
        sys.path.insert(0, str(self.box.root / 'tools/d7_lifter'))
        try:
            import pack_v2
        finally:
            sys.path.pop(0)
        self.assertEqual(hashlib.sha256(pack_v2.V1.read_bytes()).hexdigest(), pack_v2.V1_SHA256)
        v1 = self.box.root / 'tools/d7_lifter/pack.py'
        original = v1.read_bytes()
        try:
            v1.write_bytes(original + b'\n')
            code, out, _ = self.box.pack('pack_v2.py', 911, [winner(VA, 'GB00420784_IXC.TCustomVariantType._AddRef')],
                                         manifest(stock_layer([stock_row(VA, 'Variants.TCustomVariantType._AddRef')])))
            self.assertNotEqual(code, 0)
            self.assertIn('pinned pack.py (v1) changed', out)
        finally:
            v1.write_bytes(original)


if __name__ == '__main__':
    unittest.main()
