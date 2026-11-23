"""Round 8 (relocation pool): globals, class references, literals. Writes r{R}.json; `all` ignores proved state."""
import json, re, sys, struct
from pathlib import Path
import pefile
HERE = Path(__file__).parent
R = int(sys.argv[1])
POOL = json.loads(Path('C:/cossacks-deep/.local/run-8h/reloc-pool.json').read_bytes())
pe = pefile.PE('C:/cossacks-deep/decomp/game/cossacks.exe', fast_load=True)
IMG = pe.get_memory_mapped_image(); B = 0x400000
code = [s for s in pe.sections if s.Name.startswith(b'CODE')][0]; CLO = B + code.VirtualAddress; CHI = CLO + code.Misc_VirtualSize
from lits import lit, pas


def kind(v):
    try:
        if struct.unpack_from('<i', IMG, v - 8 - B)[0] == -1:
            return 'LIT'
        if CLO <= v < CHI and struct.unpack_from('<I', IMG, v - B)[0] == v + 76:
            return 'CLS'
        return 'CODE' if CLO <= v < CHI else 'G'
    except Exception:
        return 'G'


H = lambda v: '%08X' % v
X = r'(0x[0-9a-f]+)'


def unit(k, iface, impl, cls=None, sym=None):
    text = '\n'.join([f'unit GB{k};', 'interface', *iface, 'implementation', *impl, 'end.', ''])
    sym = sym or (f'GB{k}.TV{k}.sub_{k}' if cls else f'GB{k}.sub_{k}')
    keep = '@' + sym.split('.', 1)[1]
    return dict(text=text, symbol=sym, keep=keep)


def stub(head):
    h = head.replace(' stdcall;', '').rstrip().rstrip(';')
    if h.startswith(('procedure', 'constructor', 'destructor')):
        return 'begin end;'
    rt = h.rsplit(':', 1)[1].strip()
    return {'Integer': 'begin Result := 0; end;', 'Boolean': 'begin Result := False; end;', 'AnsiString': "begin Result := ''; end;"}.get(rt, 'begin Result := nil; end;')


def variants(x):
    s = ' ; '.join(a.strip() for a in x['asm'])
    k = H(x['va'])
    calls = [int(c, 16) for c in re.findall(r'call (0x[0-9a-f]+)', s)]
    TV, TD = 'TV' + k, 'TD' + k
    # literal getter
    m = re.fullmatch(rf'push ebx ; mov ebx, edx ; mov eax, ebx ; mov edx, {X} ; call 0x405454 ; pop ebx ; ret', s)
    if m and kind(int(m[1], 16)) == 'LIT':
        t = pas(lit(int(m[1], 16)))
        return [unit(k, [f'type {TV} = class(TObject) function sub_{k}: AnsiString; end;'],
                     [f'function {TV}.sub_{k}: AnsiString;', f'begin Result := {t}; end;'], cls=True)]
    # free a global object
    m = re.fullmatch(rf'cmp dword ptr \[{X}\], 0 ; je {X} ; mov eax, dword ptr \[{X}\] ; call 0x404574 ; xor eax, eax ; mov dword ptr \[{X}\], eax ; ret', s)
    if m and m[1] == m[3] == m[4]:
        g = H(int(m[1], 16))
        return [unit(k, [f'var dep_{g}: TObject;', f'procedure sub_{k};'],
                     [f'procedure sub_{k};', f'begin if dep_{g} <> nil then begin dep_{g}.Free; dep_{g} := nil; end; end;'])]
    # Result := TDep.Create (through a class-reference variable); Add(Result) on Self or a field
    m = re.fullmatch(rf'push ebx ; push esi ; mov ebx, eax ; mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; mov esi, eax ; mov edx, esi ; mov eax, (ebx|dword ptr \[ebx \+ {X}\]) ; call {X} ; mov eax, esi ; pop esi ; pop ebx ; ret', s)
    if m and kind(int(m[1], 16)) == 'CLS':
        c, ctor, add = H(int(m[1], 16)), H(int(m[2], 16)), H(int(m[5], 16))
        decl = [f'type {TD} = class(TObject) constructor dep_{ctor}; end;', f'{TD}C = class of {TD};']
        if m[3] == 'ebx':
            return [unit(k, ['type', f'{TD} = class(TObject) constructor dep_{ctor}; end;', f'{TD}C = class of {TD};',
                             f'{TV} = class(TObject) procedure dep_{add}(P: TObject); function sub_{k}: TObject; end;', f'var dep_{c}: {TD}C;'],
                        [f'constructor {TD}.dep_{ctor};', 'begin end;', f'procedure {TV}.dep_{add}(P: TObject);', 'begin end;',
                         f'function {TV}.sub_{k}: TObject;', f'begin Result := dep_{c}.dep_{ctor}; dep_{add}(Result); end;'], cls=True)]
        f = int(m[4], 16)
        return [unit(k, ['type', f'{TD} = class(TObject) constructor dep_{ctor}; procedure dep_{add}(P: TObject); end;', f'{TD}C = class of {TD};',
                         f'{TV} = class(TObject) ' + (f'Pad0: array[0..{f - 5}] of Byte; ' if f > 4 else '') + f'FX: {TD}; function sub_{k}: TObject; end;',
                         f'var dep_{c}: {TD}C;'],
                    [f'constructor {TD}.dep_{ctor};', 'begin end;', f'procedure {TD}.dep_{add}(P: TObject);', 'begin end;',
                     f'function {TV}.sub_{k}: TObject;', f'begin Result := dep_{c}.dep_{ctor}; FX.dep_{add}(Result); end;'], cls=True)]
    # X(Global) with Self kept in ebx
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; mov edx, dword ptr \[{X}\] ; call {X} ; pop ebx ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g, t = H(int(m[1], 16)), H(int(m[2], 16))
        if t == '00405454':
            return [unit(k, [f'var dep_{g}: AnsiString;', f'function sub_{k}: AnsiString;'], [f'function sub_{k}: AnsiString;', f'begin Result := dep_{g}; end;'])]
        res = []
        for r in range(3):
            rt = ['', ': TObject', ': TObject'][r]
            body = [f'begin dep_{t}(dep_{g}); end;', f'begin Result := dep_{t}(dep_{g}); end;', f'begin Result := TObject(dep_{t}(dep_{g})); end;'][r]
            dt = ['', ': TObject', ': Pointer'][r]
            kindw = 'procedure' if r == 0 else 'function'
            res.append(unit(k, [f'type {TV} = class(TObject) {kindw} dep_{t}(P: Pointer){dt}; {kindw} sub_{k}{rt}; end;', f'var dep_{g}: Pointer;'],
                            [f'{kindw} {TV}.dep_{t}(P: Pointer){dt};', stub(f'{kindw} x(P: Pointer){dt};'), f'{kindw} {TV}.sub_{k}{rt};', body], cls=True))
        return res
    # Result := Table[V] (string table) direct or through a pointer
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, esi ; xor edx, edx ; mov dl, bl ; mov edx, dword ptr \[edx\*4 \+ {X}\] ; call 0x405454 ; pop esi ; pop ebx ; ret', s)
    if m:
        g = H(int(m[1], 16))
        return [unit(k, [f'var dep_{g}: array[Byte] of AnsiString;', f'function sub_{k}(V: Byte): AnsiString;'],
                     [f'function sub_{k}(V: Byte): AnsiString;', f'begin Result := dep_{g}[V]; end;'])]
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, esi ; xor edx, edx ; mov dl, bl ; mov ecx, dword ptr \[{X}\] ; mov edx, dword ptr \[ecx \+ edx\*4\] ; call 0x405454 ; pop esi ; pop ebx ; ret', s)
    if m:
        g = H(int(m[1], 16))
        return [unit(k, ['type TSA = array[Byte] of AnsiString; PSA = ^TSA;', f'var dep_{g}: PSA;', f'function sub_{k}(V: Byte): AnsiString;'],
                     [f'function sub_{k}(V: Byte): AnsiString;', f'begin Result := dep_{g}^[V]; end;'])]
    # procedural variable reached through a pointer variable
    m = re.fullmatch(rf'mov eax, dword ptr \[{X}\] ; cmp dword ptr \[eax\], 0 ; je {X} ; mov eax, dword ptr \[{X}\] ; mov eax, dword ptr \[eax\] ; call eax ; ret ; xor eax, eax ; ret', s)
    if m and m[1] == m[3]:
        g = H(int(m[1], 16))
        res = []
        for r in range(3):
            typ = ['Integer', 'Pointer', 'Integer'][r]
            conv = ' stdcall;' if r == 2 else ''
            z = 'nil' if typ == 'Pointer' else '0'
            res.append(unit(k, [f'type TF = function: {typ};{conv} PF = ^TF;', f'var dep_{g}: PF;', f'function sub_{k}: {typ};'],
                            [f'function sub_{k}: {typ};', f'begin if Assigned(dep_{g}^) then Result := dep_{g}^ else Result := {z}; end;']))
        return res
    # TCollection-style constructor: inherited Create(ItemClass)
    m = re.fullmatch(rf'push ebx ; push esi ; test dl, dl ; je {X} ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov esi, eax ; mov ecx, dword ptr \[{X}\] ; xor edx, edx ; mov eax, esi ; call {X} ; mov eax, esi ; test bl, bl ; je {X} ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop esi ; pop ebx ; ret', s)
    if m and kind(int(m[2], 16)) == 'CLS':
        c, parent = H(int(m[2], 16)), int(m[3], 16)
        TP = 'TP' + k
        return [dict(unit(k, ['type', f'{TP} = class(TObject) constructor Create(C: TClass); end;', f'{TV} = class({TP}) constructor Create; end;',
                              f'var dep_{c}: TClass;'],
                          [f'constructor {TP}.Create(C: TClass);', 'begin end;', f'constructor {TV}.Create;', f'begin inherited Create(dep_{c}); end;'],
                          sym=f'GB{k}.{TV}.Create'), binds={f'GB{k}.{TP}.Create': parent})]
    return []


out = []
for x in POOL:
    vs = variants(x)
    if R < len(vs):
        out.append(dict(va=x['va'], key=H(x['va']), size=x['size'], name=x['name'], unit='GB' + H(x['va']), **vs[R]))
print(len(out), sum(o['size'] for o in out))
(HERE / f'r{R}.json').write_text(json.dumps(out, indent=0))
