"""Half finished sums that Free Pascal rounds once more than Delphi 7, in the sources of the port.

    python tools/port/halfsums.py              the whole game
    python tools/port/halfsums.py --selftest   a small program with two such sums

    R := (A - F(X)) * B + C + F(Y);            { A, B, C and F: Single }

The second call of F needs the floating-point registers, so the first half of the sum is put into memory. Delphi 7
stores it with 10 bytes (fstp tbyte), Free Pascal with the type of its operands, here 4 bytes: the last bits of the
result differ from the original (found in the heights of the map generator, 0x7566B7). No compiler option changes it.
KeepExt of port/compat/D7Math.pas around the first operand of the half makes the expression Extended.
The compiler does not report it, so this tool compiles the game to assembler text (no object files) and looks for the
result of a calculation that goes into a temporary variable of 4 or 8 bytes and is used again after a call.
ACCEPTED names the places that are right as they are. Exit code 1: a place that is not in ACCEPTED."""
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import build

ARITH = ('fadd', 'fsub', 'fmul', 'fdiv', 'fsqrt', 'fsin', 'fcos', 'fpatan', 'fptan', 'fyl', 'fprem', 'frnd', 'fscale',
         'f2xm', 'fisub', 'fiadd', 'fimul', 'fidiv', 'fild', 'fldt')     # what may hold more digits than a Single
PARAM = 'the value is a Single parameter of the routine called: the original rounds it too'
WHOLE = 'a whole number below 2^24 (a size in pixels): a Single holds it exactly'
# (unit, the text of the source line without blanks): the reason
ACCEPTED = {
    ('XGroup', 'StartPoint := VAdd(Origin, VScale(VNormalize(Heading), AStep / 10));'): PARAM,
    ('XGroup', 'A1 := VAdd(A, VScale(NormDir(B, A), AStep / 10));'): PARAM,
    ('XGroup', 'B1 := VAdd(B, VScale(NormDir(A, B), AStep / 10));'): PARAM,
    ('XGroup', 'P1 := VAdd(A, VScale(NormDir(B, A), R / 10));'): PARAM,
    ('XGroup', 'P2 := VAdd(B, VScale(NormDir(A, B), R / 10));'): PARAM,
    ('XGroup', 'L12C := VAdd(L12C, VScale(VNormalize(L108), L98 / 10));'): PARAM,
    ('XGroup', 'L120 := VAdd(L120, VScale(VNormalize(LFC), L98 / 10));'): PARAM,
    ('XGroup', 'L114 := VAdd(L144, VScale(VNegate(FTargetDirection), (L70 - L30) * FMinY));'): PARAM,
    ('OSWTexture', 'Result := Sub_004A6A5C(FLibMaterial.FMaterial.dep_004EF158.FTexWidth * FLibMaterial.FTextureScale.X);'): WHOLE,
    ('OSWTexture', 'Result := Sub_004A6A5C(FLibMaterial.FMaterial.dep_004EF158.FTexHeight * FLibMaterial.FTextureScale.Y);'): WHOLE,
    ('XDScriptGui', 'Result := OSWGeometry.Sub_004A6A5C(M.FMaterial.GetTexture.FTexHeight * M.FTextureScale.Y)'): WHOLE,
    ('XDScriptGui', 'Result := OSWGeometry.Sub_004A6A5C(M.FMaterial.GetTexture.FTexWidth * M.FTextureScale.X);'): WHOLE,
    ('XGuiComboBox', 'Sub_005F5674(Sub_004A6A5C((Sub_005F5AE4 - FField1010) * TXGuiScroll(Sender).Sub_005A8C14));'): WHOLE,
    ('XMiniMap', 'Result := Sub_004A6A5C(Width) div 2 + FPosition.X'): WHOLE,
    ('XMiniMap', 'Result := FScene.FCurrentBuffer.Sub_004D1860 div 2 + FPosition.X'): WHOLE,
    ('XMiniMap', 'Result := FScene.FCurrentBuffer.Sub_004D1860 - Sub_004A6A5C(Width) div 2 + FPosition.X;'): WHOLE,
    ('XMiniMap', 'Result := Sub_004A6A5C(Height) div 2 + FPosition.Y'): WHOLE,
    ('XMiniMap', 'Result := FScene.FCurrentBuffer.Sub_004D1868 div 2 + FPosition.Y'): WHOLE,
    ('XMiniMap', 'Result := (FScene.FCurrentBuffer.Sub_004D1868 - Sub_004A6A5C(Height) div 2) + FPosition.Y;'): WHOLE,
}


def used_after_call(lines, start, place):
    """does a call stand between the store into the place and its next use?"""
    call = False
    for s in lines[start:start + 400]:
        if s.startswith('\tcall'):
            call = True
        elif s.startswith('\t') and place in s:
            return call
        elif s and s[0] not in '#.\t':
            return False
    return False


def scan(text):
    """[(line number, source line)] of one assembler file"""
    lines = text.split('\n')
    found, sizes, named, src, wide = [], {}, set(), (0, ''), False
    for i, s in enumerate(lines):
        if s.startswith('#'):
            m = re.match(r'# \[(\d+)\] ?(.*)', s)
            if m:
                src = int(m[1]), m[2].strip()
            m = re.match(r'# Var \S+ located at ebp([-+]\d+)', s)
            if m:
                named.add(m[1])
            m = re.match(r'# Temp (-?\d+),(\d+) (allocated|released)', s)
            if m and m[3] == 'allocated':
                named.discard(m[1])
                sizes[m[1]] = int(m[2])
            elif m:
                sizes.pop(m[1], None)
        elif not s.startswith('\t'):
            if s.endswith(':') and not s.startswith('.'):       # the next routine
                sizes, named, wide = {}, set(), False
        else:
            op, _, arg = s[1:].partition('\t')
            if op == 'call':
                wide = False
            m = re.match(r'(-\d+)\(%ebp\)$', arg)
            if op in ('fstps', 'fstpl', 'fsts', 'fstl') and m and wide and m[1] not in named \
                    and sizes.get(m[1]) in (4, 8) and used_after_call(lines, i + 1, arg):
                found.append(src)
            if op.startswith(ARITH):
                wide = True
            elif op.startswith('fld'):
                wide = False
    return found


def assemble(target, out):
    build.TARGET, build.DEBUG = 'win32', False
    args = [a for a in build.fpc_args(target, out, out) if a not in ('-gl', '-gw2', '-Xg')]
    p = subprocess.run(args + ['-al', '-at', '-s', '-B'], capture_output=True, text=True, errors='replace', cwd=build.ROOT)
    if p.returncode:
        print((p.stdout + p.stderr)[-1500:])
        sys.exit('halfsums: the compiler did not finish')


SELFTEST = """program t;
{$MODE DELPHI}
function F(X: Single): Single; begin F := X * 3; end;
function K(X: Extended): Extended; begin K := X; end;
var A, B, R: Single;
begin
  A := 0.1; B := 0.7;
  R := (A - F(A)) * B + A + F(B);
  R := (K(A) - F(A)) * B + A + F(B);
  R := A + F(B);
  R := F(A) * B + F(B) * A;
  WriteLn(R);
end.
"""


def main():
    build.OUT.mkdir(parents=True, exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='halfsums-', dir=build.OUT))
    try:
        if sys.argv[1:] == ['--selftest']:
            (out / 't.pas').write_text(SELFTEST)
            assemble(out / 't.pas', out)
            got = [n for n, _ in scan((out / 't.s').read_text(encoding='latin-1'))]
            assert got == [8, 11], got
            print('selftest passed')
            return 0
        if not (build.GEN / 'OC3DiagBuild.pas').exists():
            build.write_build_info()
        assemble(build.PORT / 'OpenCossacks3.lpr', out)
        files = sorted(out.glob('*.s'))
        if len(files) < 100:
            sys.exit('halfsums: only %d assembler files' % len(files))
        bad, seen = 0, set()
        for f in files:
            for n, line in dict.fromkeys(scan(f.read_text(encoding='latin-1'))):
                seen.add((f.stem, line))
                if (f.stem, line) not in ACCEPTED:
                    bad += 1
                    print('%s.pas:%d: half of this sum is rounded over a call, see KeepExt in D7Math.pas: %s'
                          % (f.stem, n, line[:140]))
        for unit, line in sorted(set(ACCEPTED) - seen):
            print('note: accepted place not found any more, remove it from halfsums.py: %s: %s' % (unit, line[:100]))
        print('%d units, %d accepted places, %d findings' % (len(files), len(seen & set(ACCEPTED)), bad))
        return 1 if bad else 0
    finally:
        shutil.rmtree(out, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
