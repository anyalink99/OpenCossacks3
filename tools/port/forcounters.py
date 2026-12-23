"""Uses of the counter of a for loop after the loop has ended normally, in the sources of the port.

    python tools/port/forcounters.py [FILE ...]      port/game, port/compat and port/diag without a file
    python tools/port/forcounters.py --selftest

Delphi 7 leaves the counter one step past the end (High + 1, or -1 after "downto 0"), Free Pascal leaves the last
value. Code of the original that uses the counter after the loop must be written in the port as a while loop or
with the value that Delphi leaves; neither compiler nor tests see the mistake (found in the path search, 0x7E1B77).
The compiler has no hint for it, so this is a small statement parser with data flow: branches, break, continue,
exit, goto, try, loops around the loop and nested routines that read the counter of the routine around them. A
counter given to a routine counts as a use: ALLOWED names those that only receive a value there.
Exit code 1: a use that is not in ALLOWED, or a loop that the parser did not reach."""
import re
import sys
from pathlib import Path

TOK = re.compile(r"\{[^}]*\}|\(\*.*?\*\)|//[^\n]*|'(?:[^'\n]|'')*'|#\$?\w+|[A-Za-z_]\w*|\d+(?:\.\d+)?(?:[eE][+-]?\d+)?|\$[0-9A-Fa-f]+|:=|<=|>=|<>|\.\.|\S", re.S)
STOP = {';', 'end', 'else', 'until', 'except', 'finally', None}
class P:
    def __init__(s, text, name):
        s.T = []; ln = 1; p = 0; s.name = name; s.hits = {}; s.err = []; s.loops = 0; s.seen = set(); skip = []
        for m in TOK.finditer(text):
            ln += text.count('\n', p, m.start()); p = m.start(); t = m.group()
            if t[0] == '{' or t[:2] in ('(*', '//'):
                d = re.match(r'\{\$(IFDEF|IFNDEF|IF|ELSE|ELSEIF|ENDIF|IFOPT)\b\s*(\w*)', t, re.I)
                if d:        # the port's branch: FPC, OC3PORT and win32 are defined
                    k = d.group(1).upper(); n = d.group(2).upper(); on = n in ('FPC', 'OC3PORT', 'WIN32', 'WINDOWS', 'CPU386', 'CPUI386')
                    if k == 'IFDEF': skip.append(not on)
                    elif k == 'IFNDEF': skip.append(on)
                    elif k in ('IF', 'IFOPT'): skip.append(False)
                    elif k in ('ELSE', 'ELSEIF') and skip: skip[-1] = not skip[-1]
                    elif k == 'ENDIF' and skip: skip.pop()
                continue
            if any(skip): continue
            s.T.append((t.lower(), ln))
        s.i = 0
    def t(s, k=0): return s.T[s.i + k][0] if 0 <= s.i + k < len(s.T) else None
    def ln(s): return s.T[min(s.i, len(s.T) - 1)][1]
    # ---- expressions: every name read; a stale counter among them is a hit
    def use(s, i, S):
        v, ln = s.T[i]
        if v in S and S[v] and s.T[i - 1][0] != '.':
            for l in S[v]: s.hits.setdefault((v, l), []).append(ln)
        for (n, vs) in s.nested:
            if v == n and s.T[i - 1][0] != '.':
                for x in vs:
                    for l in S.get(x, ()): s.hits.setdefault((x, l), []).append(ln)
    def expr(s, S, stop):
        d = 0
        while s.t() is not None:
            x = s.t()
            if d == 0 and x in stop: return
            if x in ('(', '['): d += 1
            elif x in (')', ']'): d -= 1
            elif re.match(r'[a-z_]', x): s.use(s.i, S)
            s.i += 1
    # ---- statements: S maps a counter to the lines of the loops that left it; None = not reached
    def join(s, *L):
        L = [x for x in L if x is not None]
        if not L: return None
        r = {}
        for x in L:
            for k, v in x.items(): r[k] = r.get(k, frozenset()) | v
        return r
    def seq(s, S, ends):
        while s.t() not in ends and s.t() is not None:
            if s.t() == ';': s.i += 1; continue
            j = s.i; S = s.stmt(S)
            if s.i == j: s.err.append((s.name, s.ln(), s.t())); s.i += 1
        return S
    def loop(s, S, body):
        """body(S) parses once and returns (state after, state at the exit); two rounds for the back edge"""
        j = s.i; b, c = s.br, s.co; s.br, s.co = [], []
        a, e = body(S); a = s.join(a, *s.co); s.i = j; s.br, s.co = [], []
        a, e = body(s.join(S, a)); a = s.join(a, *s.co); s.i = j; s.br, s.co = [], []
        a, e = body(s.join(S, a)); br = s.br; s.br, s.co = b, c
        return e, br
    def stmt(s, S):
        D = S if S is not None else {}
        x = s.t()
        if s.t(1) == ':' and re.match(r'\w', x) and s.t(2) != '=':
            s.i += 2; S = s.join(S, *s.lab.get(x, [])); return S if s.t() in STOP else s.stmt(S)
        if x == 'begin':
            s.i += 1; S = s.seq(S, ('end',)); s.i += 1; return S
        if x == 'asm':
            while s.t() != 'end': s.i += 1
            s.i += 1; return S
        if x == 'if':
            s.i += 1; s.expr(D, ('then',)); s.i += 1
            a = S if s.t() in STOP else s.stmt(S); b = S
            if s.t() == 'else':
                s.i += 1
                if s.t() not in STOP: b = s.stmt(S)
            return s.join(a, b)
        if x == 'case':
            s.i += 1; s.expr(D, ('of',)); s.i += 1; out = []; els = False
            while s.t() not in ('end', None):
                if s.t() == 'else':
                    s.i += 1; out.append(s.seq(S, ('end',))); els = True; break
                if s.t() == ';': s.i += 1; continue
                while s.t() != ':' and s.t() is not None: s.i += 1
                s.i += 1
                out.append(S if s.t() in STOP else s.stmt(S))
            s.i += 1
            return s.join(*(out + ([] if els else [S])))
        if x == 'with':
            s.i += 1; s.expr(D, ('do',)); s.i += 1
            return S if s.t() in STOP else s.stmt(S)
        if x == 'while':
            s.i += 1
            def body(Z):
                s.expr(Z or {}, ('do',)); s.i += 1; e = Z
                if s.t() not in STOP: Z = s.stmt(Z)
                body.end = s.i; return Z, e
            e, br = s.loop(S, body); s.i = body.end; return s.join(e, *br)
        if x == 'repeat':
            s.i += 1
            def body(Z):
                Z = s.seq(Z, ('until',)); Z = s.join(Z, *s.co); s.i += 1; s.expr(Z or {}, STOP)
                body.end = s.i; return Z, Z
            e, br = s.loop(S, body); s.i = body.end; return s.join(e, *br)
        if x == 'for':
            line = s.ln(); v = s.t(1); s.seen.add(s.i); s.i += 2; s.loops += 1
            s.expr(D, ('do',)); s.i += 1
            K = None if S is None else {k: q for k, q in S.items() if k != v}
            def body(Z):
                Z = None if Z is None else {k: q for k, q in Z.items() if k != v}
                if s.t() not in STOP: Z = s.stmt(Z)
                body.end = s.i; return Z, None
            j = s.i; b, c = s.br, s.co; s.br, s.co = [], []
            a, _ = body(K); a = s.join(K, a, *s.co); s.i = j; s.br, s.co = [], []
            z, _ = body(a); z = s.join(a, z, *s.co); br = s.br; s.br, s.co = b, c; s.i = body.end
            if z is not None: z = dict(z); z[v] = frozenset([line])
            return s.join(z, *br)
        if x == 'try':
            s.i += 1; a = s.seq(S, ('except', 'finally')); k = s.t(); s.i += 1; m = s.join(S, a)
            if k == 'finally': b = s.seq(m, ('end',)); s.i += 1; return b if a is not None else None
            b = []
            while s.t() not in ('end', None):
                if s.t() == 'on':
                    while s.t() != 'do': s.i += 1
                    s.i += 1; b.append(m if s.t() in STOP else s.stmt(m))
                elif s.t() == 'else': s.i += 1; b.append(s.seq(m, ('end',)))
                elif s.t() == ';': s.i += 1
                else: b.append(s.seq(m, ('end',)))
            s.i += 1; return s.join(a, *(b or [m]))
        if x == 'break' and s.t(1) in STOP: s.br.append(S); s.i += 1; return None
        if x == 'continue' and s.t(1) in STOP: s.co.append(S); s.i += 1; return None
        if x == 'exit':
            s.i += 1; s.expr(D, STOP); return None
        if x == 'raise': s.i += 1; s.expr(D, STOP); return None
        if x == 'goto': s.lab.setdefault(s.t(1), []).append(S); s.i += 2; return None
        if s.t(1) == ':=' :                       # v := e
            s.i += 2; s.expr(D, STOP)
            return None if S is None else {k: q for k, q in S.items() if k != x}
        s.expr(D, STOP); return S
    # ---- routines
    def routine_body(s):
        """at a header token; parses the declarations, the nested routines and the body. Returns (name, outer names it uses)"""
        s.i += 1; name = s.t()
        while s.t(1) == '.': s.i += 2; name = s.t()
        d = 0; decl = set()
        while not (d == 0 and s.t() == ';'):
            d += s.t() in ('(', '['); d -= s.t() in (')', ']')
            if d and s.t(1) in (',', ':'): decl.add(s.t())
            s.i += 1
        s.i += 1
        while s.t() in ('overload', 'stdcall', 'register', 'cdecl', 'assembler', 'nostackframe', 'inline', 'virtual', 'override', 'reintroduce', 'safecall', 'pascal', 'message', 'forward', 'external', 'dynamic', 'abstract', 'platform', 'deprecated'):
            k = s.t()
            while s.t() != ';': s.i += 1
            s.i += 1
            if k in ('forward', 'external'): return name, set()
        nest = []
        while s.t() not in ('begin', 'asm', None):
            if s.t() in ('procedure', 'function', 'constructor', 'destructor') and s.T[s.i - 1][0] in (';', 'end'):
                keep = s.nested; s.nested = []; nest.append(s.routine_body()); s.nested = keep
            else:
                if s.t(1) in (',', ':') : decl.add(s.t())
                s.i += 1
        s.nested = nest; b = s.i; s.lab = {}; s.br = []; s.co = []
        s.stmt({}); 
        if s.lab: s.i = b; s.stmt({})            # once more: the states of the gotos
        names = {t for t, _ in s.T[b:s.i]} - decl
        for _, u in nest: names |= u - decl
        s.i += 1; s.nested = []
        return name, names
    def run(s):
        s.nested = []; k = next((i for i, (t, _) in enumerate(s.T) if t == 'implementation'), 0); s.i = k; n = 0
        while s.t() is not None:
            if s.t() in ('procedure', 'function', 'constructor', 'destructor') and s.t(-1) in (';', 'end', 'implementation', 'class', 'begin') or s.t() in ('procedure', 'function', 'constructor', 'destructor') and s.t(-1) not in ('=', ':', 'to', '(', ','):
                s.routine_body(); n += 1
            elif s.t() == 'type':
                s.i += 1
                while s.t() not in ('implementation', 'var', 'const', 'resourcestring', 'initialization', None) and not (s.t() in ('procedure', 'function', 'constructor', 'destructor') and s.cls == 0):
                    if s.t() in ('class', 'record', 'object', 'interface') and s.t(1) not in (';', 'of') and s.t(-1) in ('=', 'packed', ':'): 
                        # to the matching end; 'class(TBase);' has none
                        j = s.i + 1
                        if s.T[j][0] == '(':
                            while s.T[j][0] != ')': j += 1
                            j += 1
                        if s.T[j][0] == ';': s.i = j; continue
                        s.cls += 1
                    elif s.t() == 'end': s.cls = max(0, s.cls - 1)
                    elif s.t() == 'case' : pass
                    s.i += 1
            else: s.i += 1
        return n
    cls = 0

# counter and unit where the uses are var or out parameters that receive a new value first
ALLOWED = {('XMap.pas', 'i'): 'Stream.Read(I, 4)', ('XSound.pas', 'i'): 'Stream.Read(I, 4)',
           ('XMapGenerator.pas', 'i'): 'Sub_0071E200(.., I, J)', ('XMapGenerator.pas', 'j'): 'Sub_0071E200(.., I, J)'}


def check(text, name):
    """(uses [(line of the loop, counter, lines)], loops, loops not reached)"""
    p = P(text, name)
    p.run()
    loops = [i for i, (t, _) in enumerate(p.T) if t == 'for' and i + 2 < len(p.T) and p.T[i + 2][0] in (':=', 'in')]
    return (sorted((l, v, sorted(set(u))) for (v, l), u in p.hits.items()), len(loops),
            [p.T[i][1] for i in loops if i not in p.seen])


SELFTEST = """unit t; interface implementation
procedure A(X: Integer); var I, J: Integer;
  procedure N; begin J := I; end;
  function M(I: Integer): Integer; begin Result := I; end;
begin
  for I := 0 to 3 do Foo;
  if X = 1 then I := 5;
  Bar(I);
  for I := 0 to 3 do if Q then Break;
  N;
  for I := 0 to 3 do Foo; I := 3; Bar(I); M(2);
  repeat if J = 3 then Bar; for J := 0 to 2 do Foo; until False;
  for I := 0 to 3 do begin if Q then begin Bar(I); Exit; end; end;
end;
function B: Integer; var I: Integer; begin
  while Z do begin for I := 0 to 2 do case I of 1: Foo; 2: begin Continue; end; else Bar; end; Rec.I := 5; end;
  Result := I; for I := 0 to 3 do if Q then begin Result := I; Break; end;
end;
end."""


def selftest():
    uses, loops, missed = check(SELFTEST, 't')
    assert (loops, missed) == (7, []), (loops, missed)
    assert uses == [(6, 'i', [8]), (9, 'i', [10]), (12, 'j', [12]), (16, 'i', [17])], uses
    print('selftest passed')


def main():
    if sys.argv[1:] == ['--selftest']:
        return selftest()
    root = Path(__file__).resolve().parents[2] / 'port'
    files = [Path(f) for f in sys.argv[1:]] or [f for d in ('game', 'compat', 'diag') for f in sorted((root / d).glob('*'))
                                                if f.suffix in ('.pas', '.inc')]
    bad = total = 0
    for f in files:
        uses, loops, missed = check(f.read_text(encoding='latin-1'), f.name)
        total += loops
        if missed:
            bad += 1
            print('%s: loops not reached by the parser: lines %s' % (f.name, missed))
        for line, v, where in uses:
            if (f.name, v) not in ALLOWED:
                bad += 1
                print('%s(%d): the counter %s is used after the loop in line %s' % (f.name, line, v, ', '.join(map(str, where))))
    print('%d files, %d for loops, %d findings' % (len(files), total, bad))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
