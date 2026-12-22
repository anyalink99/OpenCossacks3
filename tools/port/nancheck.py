"""Finds negated float comparisons in the port that FPC compiles wrongly for NaN.

FPC (3.2.2, also without optimisation) turns "not (A > B)" into "A <= B". For NaN every ordered comparison is False, so
"not (A > B)" has to be True, but the compiled test is False. The original leaves, skips or clamps in these places when
a NaN arrives; the port went on with it. Write instead (port/KNOWLEDGE.md):

    if A > B then ... else Exit;            and in a longer condition or a result:   NotTrue(A > B)

A source line is a finding if it holds "not (A > B)" (or <, >=, <=) and the machine code of that line in the built exe
holds a float comparison; comparisons of integers are left out by this. A "not" around several comparisons,
"not ((A > B) or (C > D))", is compiled right (TestNaN.TestNegatedCompound) and is no finding.

  nancheck.py [EXE]     exit code 1 if there is a finding. EXE: default .local/port/bin-win32/OpenCossacks3.exe, with
                        its .dbg next to it"""
import re
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import run

ROOT = Path(__file__).resolve().parents[2]
DIRS = ('port/game', 'port/compat', 'port/diag')
NEGATION = re.compile(r'\bnot\s*(?=\()', re.I)
COMPARISON = re.compile(r'<=|>=|(?<!<)>|<(?!>)')
FLOAT = re.compile(r'\b(fu?comp?p?i?p?|fi?comp?|u?comis[sd]|cmp\w*s[sd])\b')


def single(text, start):
    """the parenthesis at START holds one comparison and no and / or; one that goes on in the next line counts as well"""
    depth, top = 0, ''
    for c in text[start:]:
        depth += (c in '([') - (c in ')]')
        if depth == 0:
            break
        if depth == 1 and c not in '()[]':
            top += c
    return bool(COMPARISON.search(top)) and not re.search(r'\b(and|or|xor|not)\b', top, re.I)


def candidates():
    for d in DIRS:
        for f in sorted((ROOT / d).glob('*.pas')):
            lines = f.read_text(encoding='utf-8', errors='replace').splitlines()
            for i, line in enumerate(lines, 1):
                code = re.sub(r"'[^']*'|\{[^}]*\}|//.*", '', line)
                if any(single(code, m.end()) for m in NEGATION.finditer(code)):
                    yield f.name, i, line.strip()


def gdb(exe, commands):
    script = ROOT / '.local' / 'port' / 'nancheck.gdb'
    script.write_text('set pagination off\nset width 0\n' + '\n'.join(commands) + '\n')
    r = subprocess.run([str(run.GDB), '-q', '-batch', '-ex', 'symbol-file ' + exe.with_suffix('.dbg').as_posix(),
                        '-x', str(script), exe.as_posix()], capture_output=True, text=True, errors='replace', cwd=ROOT)
    script.unlink()
    return r.stdout


def main():
    exe = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / '.local' / 'port' / 'bin-win32' / 'OpenCossacks3.exe'
    found = list(candidates())
    commands = []
    for name, line, _ in found:
        commands += ['echo @@%s:%d\\n' % (name, line), 'info line %s:%d' % (name, line)]
    where = {}
    for part in gdb(exe, commands).split('@@')[1:]:
        head, _, text = part.partition('\n')
        where[head.strip()] = re.findall(r'starts at address (0x[0-9a-f]+).*?ends at (0x[0-9a-f]+)', text)
    commands = []
    for key, spans in where.items():
        commands.append('echo @@%s\\n' % key)
        commands += ['disassemble %s,%s' % s for s in spans]
    floats = {part.partition('\n')[0].strip() for part in gdb(exe, commands).split('@@')[1:] if FLOAT.search(part)}
    unknown = [k for k, spans in where.items() if not spans]
    bad = [(n, i, s) for n, i, s in found if '%s:%d' % (n, i) in floats]
    for n, i, s in bad:
        print('%s:%d: %s' % (n, i, s))
    for k in unknown:
        print('no code for', k, '(not built into this exe, or part of another line)')
    print('%s: %d lines with a negated comparison, %d of them on floats, %d without code' % (
        'FAIL' if bad else 'ok', len(found), len(bad), len(unknown)))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
