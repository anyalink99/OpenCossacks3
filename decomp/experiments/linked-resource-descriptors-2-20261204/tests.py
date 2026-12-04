"""Negative and positive tests of the version 2 resource descriptor binding (linked-resource-descriptors-2-20261204)."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import physical as p  # noqa: E402
import witness as w  # noqa: E402

results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def refuses(name, fn):
    try:
        fn()
    except ValueError as error:
        check(name, True, str(error)[:100])
        return
    check(name, False, 'accepted')


decls = [('SA', 'OK'), ('SB', 'Cancel'), ('SC', 'OK'), ('SD', 'Cancel'), ('SE', 'Help')]
total, used = w.alignments(['OK', 'Cancel', 'Help'], decls)
check('alignment: two in-order alignments leave the duplicated positions ambiguous', total == 3 and used[0] == {0, 2}
      and used[2] == {4})
total, used = w.alignments(['OK', 'OK', 'Cancel', 'Help'], decls)
check('alignment: the anchoring duplicate fixes every position', total == 1 and used == [{0}, {2}, {3}, {4}])
check('alignment: out-of-order texts do not align', w.alignments(['Help', 'OK'], decls)[0] == 0)
check('literal: quotes, #$0D#$0A, sLineBreak and +', w.literal("'''%s'' x'#$0D#10 + sLineBreak") == "'%s' x\r\n\r\n")
check('sections: const lists are no resourcestrings', w.unit_declarations(
    "unit U;\ninterface\nconst\n  SA = 'OK';\nresourcestring\n  SB = 'Cancel';\nconst\n  SC = 'Help';\nimplementation\nend.") == [('SB', 'Cancel')])
game = w.delphi.DelphiImage(p.read('decomp/game/cossacks.exe'))
rows, refused = w.bind(p.read, game)
sel = json.loads(p.read(p.EXP + 'selection.json'))
names = {(r['site'], r['unit'], r['name']) for r in sel['records']}
check('binding: May at 0x40AD9C is SShortMonthNameMay, at 0x40ADFC SLongMonthNameMay',
      (0x40AD9C, 'SysConst', 'SShortMonthNameMay') in names and (0x40ADFC, 'SysConst', 'SLongMonthNameMay') in names)
check('binding: OK at 0x42F850 is SOKButton, at 0x42F908 SMsgDlgOK',
      (0x42F850, 'Consts', 'SOKButton') in names and (0x42F908, 'Consts', 'SMsgDlgOK') in names)
v1 = {r[1] for r in json.loads(p.read('decomp/experiments/linked-resource-descriptors-20261128/selection.json'))['records']}
check('selection: no descriptor bound by version 1 is selected again', not v1 & {r['site'] for r in sel['records']})
check('selection: every selected text is duplicated among the bound descriptors',
      all(sum(1 for r in rows if r[2] == s['text']) > 1 for s in sel['records']))


def swapped_units():
    data = json.loads(p.read(p.EXP + 'units.json'))
    key = next(k for k in data if k.endswith('/Consts.pas'))
    data[key] = '0' * 64
    blob = (json.dumps(data, indent=1) + '\n').encode()
    w.candidates(lambda path: blob if path == p.EXP + 'units.json' else p.read(path))


refuses('units: a changed unit file is refused (pinned SHA-256)', swapped_units)
block = [r for r in rows if r[3] == 'ZLibConst']
compiled = w.probe(block, {'ZLibConst': block[0][5]})
check('compiled witness: the ZLibConst block compiles to the native text order', [b[2] for b in block] in compiled['ZLibConst'])
check('compiled witness: the reversed order is not a compiled run', [b[2] for b in block][::-1] not in compiled['ZLibConst'])
for name, ok, why in results:
    print('%-80s %s  %s' % (name, 'OK' if ok else 'FAIL', why))
print(json.dumps(dict(tests=len(results), passed=sum(ok for _, ok, _ in results))))
sys.exit(0 if all(ok for _, ok, _ in results) else 1)
