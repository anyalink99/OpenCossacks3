"""Tests of the program block rule for the editor (tools/editor_program_block.py): the recovered main program proves,
sources with one change do not, and a changed receipt is refused.

    python -m unittest test_editor_program_block      (from tools; needs .local/ed2/editor.exe and the compiler)
"""
import copy
import json
import os
import shutil
import subprocess
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import editor_program_block as rule  # noqa: E402
import editor_prove_unit as units  # noqa: E402

al = rule.al

SOURCE = ROOT / 'recovery-editor/src/editor'
WORK = '.local/tmp/program_block_test'
NAME = 'program_block_test_%d' % os.getpid()
CHANGES = {
    'constant': ("RestartArguments), SW_SHOW", "RestartArguments), SW_HIDE"),
    'called routine': ('ReleaseMutex(StartupMutex)', 'CloseHandle(StartupMutex)'),
    'text': ("'Can not be run twice'", "'Can not be run three'"),
    'first literal': ("'UnicornStartup'", "'UnicornStartuq'"),
    'variable': ("ExeFileName + ' ' + '-restart'), SW", "RestartArguments + ' ' + '-restart'), SW"),
    'missing statement': ('      InitLogWnd(nil);\n', ''),
}


def prove(change=None):
    """The receipt row of the program block and the compiled image."""
    home = ROOT / WORK / 'editor'
    shutil.rmtree(home, ignore_errors=True)
    shutil.copytree(SOURCE, home, ignore=shutil.ignore_patterns('build'))
    if change:
        text = (home / 'editor.dpr').read_text(encoding='utf-8')
        assert text.count(change[0]) == 1, change
        (home / 'editor.dpr').write_text(text.replace(*change), encoding='utf-8')
    s = units.setup('editor')
    cmd = [sys.executable, 'tools/editor_carrier_prove.py', '--carrier', WORK + '/editor', '--entry', 'editor.dpr',
           '--units', 'editor', '--name', NAME, '--compiler', s['compiler']] + ['--lib71'] * s['lib71'] + s['args']
    for d in [WORK + '/editor/stubs'] * (home / 'stubs').is_dir() + s['shared']:
        cmd += ['--stub-dir', d]
    subprocess.run(cmd, cwd=ROOT, check=True, capture_output=True)
    path = ROOT / '.local/ed2/carrier_proofs' / (NAME + '.json')
    build = ROOT / '.local/ed2/carrier_build' / NAME
    try:
        d = json.loads(path.read_text(encoding='utf-8'))
        dll = (build / 'carrier.dll').read_bytes()
    finally:
        path.unlink(missing_ok=True)
        shutil.rmtree(build, ignore_errors=True)
        shutil.rmtree(ROOT / WORK, ignore_errors=True)
    return next(x for x in d['functions'] + d['extent_failures'] if x['symbol'] == 'editor.editor'), dll


@unittest.skipUnless((ROOT / rule.EDITOR).is_file(), 'editor.exe missing')
class EditorProgramBlock(unittest.TestCase):
    def test_changed_sources_are_refused(self):
        for name, change in CHANGES.items():
            with self.subTest(name):
                row, _ = prove(change)
                self.assertNotEqual(row.get('status'), 'proved')
                self.assertNotIn('link_proof', row)

    def test_proof_and_changed_receipts(self):
        row, dll = prove()
        self.assertEqual(row.get('status'), 'proved', row.get('reason'))
        proof, witnesses = row['link_proof'], row['witnesses']
        cc, n = al.load_pe(dll), al.load_pe((ROOT / rule.EDITOR).read_bytes())
        self.assertEqual(rule.recheck(cc, n, proof, witnesses), al.image_bytes(n, row['editor_va'], row['size']))
        for i in range(len(proof['patches'])):
            wrong = copy.deepcopy(proof)
            wrong['patches'][i]['native_target'] += 4
            with self.assertRaises(al.LinkFailure):
                rule.recheck(cc, n, wrong, witnesses)
        wrong = copy.deepcopy(proof)
        wrong['program']['init_table']['native'] += 8
        with self.assertRaises(al.LinkFailure):
            rule.recheck(cc, n, wrong, witnesses)
        for i in range(len(witnesses)):  # every operand needs its witness
            with self.assertRaises(al.LinkFailure):
                rule.recheck(cc, n, proof, witnesses[:i] + witnesses[i + 1:])


if __name__ == '__main__':
    unittest.main()
