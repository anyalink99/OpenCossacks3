"""Write the Pascal unit once from selection.json (authoring step; the unit is then the edited source).

python generate.py [--selection selection.json] [--unit PATH]
The declaration of each object is `G<VA>: <type> = <initializer>;`. Types come from the selection
(instruction/companion evidence); companion record types and pointer targets are referenced through
`uses` of the accepted companion units, qualified by unit name.
"""
import argparse
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
UNIT = 'InitializedGlobals34'


def companion_units(rows):
    """unit name -> source path; rows whose companion unit name is ambiguous are reported."""
    units, conflict = {}, set()

    def need(unit, src, va):
        if units.setdefault(unit, src) != src:
            conflict.add(va)
    for r in rows:
        if r['type_source'].startswith('companion') and re.fullmatch(r'\w+', r['type']) and r['type'] not in SCALARS:
            need(r['companion']['unit'], r['companion']['source'], r['va'])
    return units, conflict


SCALARS = {'Integer', 'LongInt', 'Cardinal', 'LongWord', 'DWORD', 'Single', 'Double', 'Byte', 'ShortInt', 'Word',
           'SmallInt', 'Boolean', 'Int64', 'Extended', 'Pointer', 'AnsiString'}


def type_text(r):
    if r['type'] == 'CodePointer':
        return 'Pointer'
    if r['type_source'].startswith('companion') and re.fullmatch(r'\w+', r['type']) and r['type'] not in SCALARS:
        return r['companion']['unit'] + '.' + r['type']
    return r['type']


def render(selection):
    rows = selection['rows']
    units, conflict = companion_units(rows)
    for u, s in selection['uses'].items():
        if units.setdefault(u, s) != s:
            raise ValueError('Companion unit name used by two layers: ' + u)
    if conflict:
        raise ValueError('Ambiguous companion type units: ' + ', '.join('%08X' % v for v in sorted(conflict)))
    lines = [f'unit {UNIT};',
             '',
             '{ Initialized globals of the game DATA section, batch 34 (batch 33 code + class-typed companions + pointee), described by their Pascal types.',
             '  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the',
             '  accepted code that reads it (see selection.json: reader instruction or the companion declaration',
             '  of an accepted template layer); the value is the initial value of the global. Pointer constants',
             '  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).',
             '  Names keep the VA until the declaring unit is known. }',
             '',
             'interface',
             '']
    if units:
        names = sorted(units, key=str.lower)
        lines.append('uses')
        for i in range(0, len(names), 6):
            part = ', '.join(names[i:i + 6])
            lines.append('  ' + part + (';' if i + 6 >= len(names) else ','))
        lines.append('')
    lines += ['{$J+}', 'const']
    for r in rows:
        decl = f'  G{r["va"]:08X}: {type_text(r)} = {r["value"]};'
        if len(decl) > 118:
            head = f'  G{r["va"]:08X}: {type_text(r)} = '
            parts = re.split(r'(?<=,) ', r['value'])
            lines.append(head.rstrip())
            cur = '    '
            for p in parts:
                if len(cur) + len(p) > 116:
                    lines.append(cur.rstrip())
                    cur = '    '
                cur += p + ' '
            lines.append(cur.rstrip() + ';')
        else:
            lines.append(decl)
    lines += ['', 'implementation', '', 'end.', '']
    return '\n'.join(lines), units


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--selection', type=Path, default=HERE / 'selection.json')
    ap.add_argument('--unit', type=Path, required=True)
    a = ap.parse_args()
    text, units = render(json.loads(a.selection.read_bytes()))
    a.unit.write_bytes(text.encode('latin1'))
    print(a.unit, len(units), 'companion units')


if __name__ == '__main__':
    main()
