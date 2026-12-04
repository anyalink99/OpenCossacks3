"""pack v3 ABSORB=1 (source absorption v1, wave 13): the generated round absorbs exactly the accepted rows inside its rows.

Runs the real pack_v3.py (pinned pack_v2.py and pack.py) in the sandbox of test_pack_v2.py (copies of tools/d7_lifter, decomp/toolchain/c3, base round 246's
build.py/verify.py), then executes the generated verify.py's install() on the sandbox manifest with the round build
stubbed (the fresh proof's native bytes given), and the preflight transition check on the result.

    python tools/d7_lifter/test_pack_absorb.py
"""
import ast
import copy
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import types
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import test_pack_v2 as v2  # noqa: E402
import recovery_source_absorption as ABS  # noqa: E402  (tools/ is on sys.path through test_pack_v2)
import pack_v2  # noqa: E402
import pack_v3  # noqa: E402

HOST, FRAG = 0x506734, 0x50675B
BODY = bytes.fromhex('8bc833c08a412083f8047748ff2485476750005b6750006a6750005b6750006a6750007a6750008b411c8b4008b9030000'
                     '0099f7f9c38b411c8b400883e80285c07d1333c0c38b411c8b4008d1f8790683d000c333c0c3')
SHA = lambda b: hashlib.sha256(b).hexdigest()


def fragment(va=FRAG, size=15):
    digest = SHA(BODY[va - HOST:va - HOST + size])
    return dict(baseline_sha256=digest, file_offset=va - v2.IMAGE_BASE, indexed_bytes=0, instructions=6, size=size, va=va,
                map_symbol=f'GB{va:08X}.TX.sub_{va:08X}', name=f'sub_{va:08X}', unit=f'GB{va:08X}',
                link_proof=dict(native_va=va, size=size, native_sha256=digest, compiled_va=va + 0x10000, compiled_sha256=digest,
                                patches=[], schema=1, instruction_sizes=[3, 3, 5, 1, 2, 1]))


def winner(va=HOST, size=87):
    text = ('unit OSWVectorFileObjects;\ninterface\ntype\n  TFGVertexIndexList = class(TObject)\n  public\n'
            '    function TriangleCount: Integer; virtual;\n  end;\nimplementation\n'
            'function TFGVertexIndexList.TriangleCount: Integer;\nbegin\n  Result := 0;\nend;\nend.\n')
    return dict(va=va, key=f'{va:08X}', size=size, name='OSWVectorFileObjects.TFGVertexIndexList.TriangleCount',
                unit='OSWVectorFileObjects', text=text, symbol='OSWVectorFileObjects.TFGVertexIndexList.TriangleCount',
                keep='@TFGVertexIndexList.TriangleCount', toolchain='delphi70')


def project(*rows):
    """The synthetic manifest with layer round-168: an unrelated row 0x880310, then `rows`."""
    keep = dict(fragment(), va=0x880310, size=18, baseline_sha256='8' * 64, file_offset=0x480310, name='sub_00880310',
                link_proof=dict(native_va=0x880310, size=18, native_sha256='8' * 64, compiled_va=1, compiled_sha256='8' * 64,
                                patches=[], schema=1))
    layer = v2.pascal_layer('round-168', [keep, *rows])
    for row in layer['functions']:
        row.pop('origin', None)
    return v2.manifest(layer)


def pack(box, rnd, winners, manifest, **env_extra):
    box.write('decomp/recovered/project.json', manifest)
    box.write(f'w{rnd}.json', winners)
    env = dict(os.environ, TOOLCHAIN='delphi70', ABSORB='1', **env_extra)
    for key in ('REVISION', 'EXTEND', 'DCU_RETIRE', 'INDEX_SPLIT', 'RULES_WAVE', 'DATE', 'BASE_DATE'):
        if key not in env_extra:
            env.pop(key, None)
    done = subprocess.run([sys.executable, str(box.root / 'tools/d7_lifter/pack_v3.py'), f'w{rnd}.json', str(rnd), '246', 'readme.md'],
                          cwd=box.root, env=env, capture_output=True, text=True)
    return done.returncode, done.stdout + done.stderr, box.root / f'decomp/experiments/game-template-bodies-{rnd}-20261123'


def generated_install(experiment, root):
    """The generated verify.py's install() with its absorption constants, the round build stubbed."""
    text = (experiment / 'verify.py').read_text(encoding='utf-8')
    tree = ast.parse(text)
    namespace, selection = v2.generated_install(experiment, root)
    namespace['ABS'] = ABS
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ('ABSORBS', 'ABSORBED', 'OLDS') for t in node.targets):
            exec(compile(ast.Module([node], []), 'verify.py', 'exec'), namespace)
    return namespace, selection


def report(selection, body=BODY):
    rows = [dict(name=s['symbol'].split('.')[-1], map_symbol=s['symbol'], va=s['va'], size=s['size'], indexed_bytes=0,
                 native_sha256=SHA(body), native=body.hex(), instruction_sizes=[2] * 30) for s in selection]
    return dict(functions=rows), types.SimpleNamespace(get_offset_from_rva=lambda rva: rva)


class PackAbsorbTests(unittest.TestCase):
    def test_pinned_v2_and_only_the_absorb_branch_added(self):
        self.assertEqual(hashlib.sha256(pack_v3.V2.read_bytes()).hexdigest(), pack_v3.V2_SHA256)
        text = pack_v3.source()
        self.assertEqual((text.count(pack_v3.ABSORB), text.count(pack_v3.RTLX2)), (1, 1))
        self.assertEqual(text.replace(pack_v3.ABSORB, '').replace(pack_v3.RTLX2, ''), pack_v2.source())

    @classmethod
    def setUpClass(cls):
        cls.box = v2.Sandbox()
        cls.box._copy(v2.REPO / 'tools/recovery_source_absorption.py')

    @classmethod
    def tearDownClass(cls):
        cls.box.close()

    def install(self, experiment, manifest, body=BODY):
        self.box.write('decomp/recovered/project.json', manifest)
        namespace, selection = generated_install(experiment, self.box.root)
        namespace['install'](*report(selection, body), True)
        return json.loads((self.box.root / 'decomp/recovered/project.json').read_bytes()), namespace

    def test_absorbing_round(self):
        manifest = project(fragment())
        code, out, experiment = pack(self.box, 951, [winner()], manifest)
        self.assertEqual(code, 0, out)
        self.assertIn('pack: source absorption of 1 accepted rows into 1 bodies', out)
        selection = json.loads((experiment / 'selection.json').read_bytes())
        self.assertEqual(selection[0]['absorbs'], [dict(module='round-168', va=FRAG)])
        absorbs = json.loads((experiment / 'absorbs.json').read_bytes())
        self.assertEqual(absorbs['absorbs'], [dict(module='round-168', va=FRAG, position=1, row=manifest['pascal_layers'][1]['functions'][1])])
        after, _ = self.install(experiment, copy.deepcopy(manifest))
        self.assertEqual([r['va'] for r in after['pascal_layers'][1]['functions']], [0x880310])  # same slot, fragment dropped
        new = after['pascal_layers'][-1]
        self.assertEqual(new['source_absorption'], dict(schema=1, absorbs=absorbs['absorbs']))
        self.assertEqual([(r['va'], r['size']) for r in new['functions']], [(HOST, 87)])
        additions, fresh = v2.transition(manifest, after)
        self.assertEqual((len(additions), fresh[0][0]), (1, (HOST, HOST + 87)))
        self.assertEqual(set(ABS.retirements(manifest, after)), {FRAG})

    def test_slice_mismatch_stops_the_install(self):
        manifest = project(fragment())
        code, out, experiment = pack(self.box, 952, [winner()], manifest)
        self.assertEqual(code, 0, out)
        changed = bytearray(BODY)
        changed[FRAG - HOST] ^= 0xFF
        with self.assertRaisesRegex(ValueError, 'slice'):
            self.install(experiment, copy.deepcopy(manifest), bytes(changed))

    def test_partial_overlap_or_nothing_to_absorb_is_refused(self):
        code, out, _ = pack(self.box, 953, [winner()], project(fragment(HOST + 0x50, 15)))  # runs past 0x50678B
        self.assertNotEqual(code, 0)
        self.assertIn('which it cannot absorb', out)
        code, out, _ = pack(self.box, 954, [winner()], project())
        self.assertNotEqual(code, 0)
        self.assertIn('no row contains an accepted row', out)
        code, out, experiment = pack(self.box, 955, [winner()], project(fragment()), EXTEND='1')  # never both transitions
        self.assertNotEqual(code, 0)
        self.assertFalse((experiment / 'absorbs.json').exists())


if __name__ == '__main__':
    unittest.main()
