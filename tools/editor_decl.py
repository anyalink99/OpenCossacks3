"""Declaration-only units of the engine, game and editor classes for the carriers of editor.exe.

    python tools/editor_decl.py [--out DIR] [--check]     (default: recovery-editor/src/_decl)

Sources, strongest first:
  editor.exe        RTTI and VMTs: classes, parents, InstanceSize, published fields, methods and properties, slots
  .local/ed2/names/const.json  typed constants (tools/editor_const.py)
  editor.elf        FPC RTTI: enumerations, sets, records, arrays, pointers, event types with their unit
  .local/ed2/names  names.json (editor VA -> unit, class, method, parameter types); names_a.json fills its holes
  decomp, port      const/var/out of the parameters (declarations that call game routines byte-exact, by game
                    address) and the names of private fields whose offsets fit the editor class
Every routine carries `// @VA` (interface) and `{@VA}` (implementation): tools/editor_carrier_prove.py binds calls by
these markers. Bodies are empty. --check compiles all units with Delphi 7 and compares InstanceSize, parents and the
offsets of all named fields with the declarations.
"""
import argparse
import collections
import json
import re
import shutil
import struct
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import editor_carrier_prove as ecp  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
L = ROOT / '.local/ed2'
D71 = ROOT / 'decomp/recovered/tools/Delphi71'
OUT = ROOT / 'recovery-editor/src/_decl'
IDENT = re.compile(r'[A-Za-z_]\w*$')
RESERVED = set('''and array as asm begin case class const constructor destructor dispinterface div do downto else end
except exports file finalization finally for function goto if implementation in inherited initialization inline
interface is label library mod nil not object of or out packed procedure program property raise record repeat
resourcestring set shl shr string then threadvar to try type unit until uses var while with xor'''.split())
FIXES = ROOT / 'tools/editor_decl_fix.txt'  # members read from the code of the units that use them, and proved there


class Fixes:
    """Corrections of the derived declarations (syntax: head of editor_decl_fix.txt); they win over every other source."""

    def __init__(self, path):
        self.directives = {}
        self.routines, self.home = {}, {}  # editor address -> declaration; class -> unit
        tables = ('fields', 'types', 'properties', 'methods', 'variables', 'unit_routines', 'extra', 'members', 'consts',
                  'uses')
        for t in tables:
            setattr(self, t, collections.defaultdict(dict if t in ('fields', 'types', 'extra') else list))
        self.without, self.protected = collections.defaultdict(set), collections.defaultdict(set)
        self.first, self.library = collections.defaultdict(list), set()
        unit = cls = None
        for n, line in enumerate(path.read_text(encoding='latin1').splitlines(), 1):
            text = re.sub(r'(^|\s)#.*', '', line).strip()
            if not text:
                continue
            word, _, rest = text.partition(' ')
            rest = rest.strip()
            if word == 'unit':
                unit, cls = rest, None
            elif word == 'class':
                cls = rest
                self.home[cls] = unit
            elif word == 'property':
                self.properties[cls].append(rest.rstrip(';'))
            elif text == 'library':
                self.library.add(unit)
            elif word == 'without':
                self.without[cls].add(rest.upper())
            elif word == 'first':
                self.first[cls] += [x.upper() for x in rest.replace(',', ' ').split()]
            elif word == 'protected':
                self.protected[cls].add(rest.upper())
            elif word == 'type':  # size, then the declaration
                size, _, decl = rest.partition(' ')
                name = decl.split('=')[0].strip()
                self.extra[unit][name.upper()] = (name, int(size), decl if decl.endswith(';') else decl + ';')
            elif word == 'const':
                self.consts[unit].append(rest.rstrip(';'))
            elif word == 'uses':
                self.uses[unit].append(rest)
            elif word == 'var':
                m = re.match(r'@([0-9A-F]{8}) (\w+): (.+?);?$', rest)
                self.variables[unit].append((m[2], m[3], int(m[1], 16)))
            elif word == 'member':  # member of a record type
                m = re.match(r'(\w+)\.(\w+) = (\w+)$', rest)
                self.members[m[1].upper()].append((m[2], m[3]))
            elif word[0] == '@':
                va = int(word[1:], 16)
                rest = rest if rest.endswith(';') else rest + ';'
                m = re.search(r' ((?:stdcall|cdecl|message \w+);)$', rest)
                self.routines[va] = rest[:m.start()] if m else rest
                self.directives[va] = ' ' + m[1] if m else ''
                (self.methods[cls] if cls else self.unit_routines[unit]).append(va)
            elif word[0] == '+':
                m = re.match(r'(\w+): (.+?);?$', rest)
                self.fields[cls][int(word[1:], 16)] = (m[1], m[2])
            elif re.match(r'\w+: \w+;?$', text) and cls:
                self.types[cls][text.split(':')[0]] = text.split(':')[1].strip(' ;')
            else:
                raise SystemExit('%s(%d): %s' % (path.name, n, line))


BASE = {  # FPC name -> (Delphi name, size)
    'LONGINT': ('Integer', 4), 'INTEGER': ('Integer', 4), 'LONGWORD': ('Cardinal', 4), 'CARDINAL': ('Cardinal', 4),
    'DWORD': ('Cardinal', 4), 'BYTE': ('Byte', 1), 'SHORTINT': ('ShortInt', 1), 'WORD': ('Word', 2),
    'SMALLINT': ('SmallInt', 2), 'INT64': ('Int64', 8), 'QWORD': ('Int64', 8), 'SINGLE': ('Single', 4),
    'DOUBLE': ('Double', 8), 'EXTENDED': ('Extended', 10), 'BOOLEAN': ('Boolean', 1), 'CHAR': ('Char', 1),
    'ANSICHAR': ('Char', 1), 'WIDECHAR': ('WideChar', 2), 'ANSISTRING': ('string', 4), 'WIDESTRING': ('WideString', 4),
    'UNICODESTRING': ('WideString', 4), 'SHORTSTRING': ('ShortString', 256), 'POINTER': ('Pointer', 4),
    'PCHAR': ('PChar', 4), 'PANSICHAR': ('PChar', 4), 'PWIDECHAR': ('PWideChar', 4), 'VARIANT': ('Variant', 16),
    'LONGBOOL': ('LongBool', 4), 'BYTEBOOL': ('ByteBool', 1), 'WORDBOOL': ('WordBool', 2), 'CURRENCY': ('Currency', 8),
    'TDATETIME': ('TDateTime', 8), 'TOBJECT': ('TObject', 4), 'TCLASS': ('TClass', 4), 'HWND': ('HWND', 4),
    'HDC': ('HDC', 4), 'HGLRC': ('HGLRC', 4), 'TGUID': ('TGUID', 16), 'PINTEGER': ('PInteger', 4),
    'PLONGINT': ('PInteger', 4), 'PSINGLE': ('PSingle', 4), 'PBYTE': ('PByte', 4), 'PWORD': ('PWord', 4),
    'PDOUBLE': ('PDouble', 4), 'PBOOLEAN': ('PBoolean', 4), 'TCOLOR': ('TColor', 4), 'TGRAPHICSCOLOR': ('TColor', 4),
    'TPOINT': ('TPoint', 8), 'TRECT': ('TRect', 16), 'TNOTIFYEVENT': ('TNotifyEvent', 8), 'TCURSOR': ('TCursor', 2),
    'TSHIFTSTATE': ('TShiftState', 1), 'TMOUSEBUTTON': ('TMouseButton', 1), 'IUNKNOWN': ('IUnknown', 4),
    'TCAPTION': ('TCaption', 4), 'TTRANSLATESTRING': ('string', 4), 'TCOMPONENTNAME': ('TComponentName', 4),
    'TLMKEY': ('TWMKey', 0), 'TLMESSAGE': ('TMessage', 0), 'TUDBTNTYPE': ('TUDBtnType', 1), 'TFILENAME': ('TFileName', 4),
    'TKEYEVENT': ('TKeyEvent', 8), 'TKEYPRESSEVENT': ('TKeyPressEvent', 8), 'TMOUSEEVENT': ('TMouseEvent', 8),
    'TMOUSEMOVEEVENT': ('TMouseMoveEvent', 8), 'TMOUSEWHEELEVENT': ('TMouseWheelEvent', 8), 'THANDLE': ('THandle', 4),
    'TMOUSEWHEELUPDOWNEVENT': ('TMouseWheelUpDownEvent', 8), 'TCLOSEACTION': ('TCloseAction', 1),
    'TSEEKORIGIN': ('TSeekOrigin', 1), 'TOPERATION': ('TOperation', 1), 'TALIGN': ('TAlign', 1),
    'TALIGNMENT': ('TAlignment', 1), 'TSHORTCUT': ('TShortCut', 2), 'TTHREADPRIORITY': ('TThreadPriority', 1),
    'LPARAM': ('LPARAM', 4), 'WPARAM': ('WPARAM', 4), 'LRESULT': ('LRESULT', 4), 'PTRINT': ('Integer', 4),
    'PTRUINT': ('Cardinal', 4), 'SIZEINT': ('Integer', 4), 'PPOINTER': ('PPointer', 4), 'TMETHOD': ('TMethod', 8)}
# names of the port for the vector types of the FPC build (the same types, the engine's usual names)
ALIAS = [('TAffineVector', 'TVector3f'), ('TVector', 'TVector4f'), ('TMatrix', 'TMatrix4f'),
         ('TAffineMatrix', 'TMatrix3f'), ('THmgPlane', 'TVector4f'), ('TColorVector', 'TVector4f')]
STOCK_USES = ['Windows', 'Messages', 'SysUtils', 'Classes', 'Graphics', 'Controls', 'Forms', 'StdCtrls', 'ExtCtrls',
              'ComCtrls', 'Menus', 'Buttons', 'Dialogs']


def load(p):
    return json.loads(Path(p).read_text(encoding='utf-8'))


# ------------------------------------------------------------------------------------------ types of the Linux build
class ElfTypes:
    """Type information records of editor.elf (FPC 3.0, i386, packed)."""

    def __init__(self):
        self.data = (L / 'editor.elf').read_bytes()
        off, n = struct.unpack_from('<I', self.data, 28)[0], struct.unpack_from('<H', self.data, 44)[0]
        self.segs = [(v, o, fs) for t, o, v, _, fs, *_ in
                     (struct.unpack_from('<8I', self.data, off + 32 * i) for i in range(n)) if t == 1]
        self.ref, self.types, self.by_name = {}, {}, collections.defaultdict(list)
        for s in load(L / 'linux_symbols.json')['symbols']:
            if s['kind'] == 'rtti' and not s['ref'].endswith(('_s2o', '_o2s', '_S2O', '_O2S')) and s.get('addr'):
                self.ref[s['addr']] = s['ref']
        for a, r in self.ref.items():
            unit, _, name = r.partition('_$$_')
            try:
                t = self.parse(a)
            except (IndexError, struct.error, UnicodeDecodeError):
                continue
            t.update(unit=unit, key=name.upper(), va=a)
            self.types[a] = t
            self.by_name[name.upper()].append(t)

    def fo(self, va):
        for v, o, fs in self.segs:
            if v <= va < v + fs:
                return o + va - v
        raise IndexError(va)

    def parse(self, a):
        d, p = self.data, self.fo(a)

        def sstr():
            nonlocal p
            n = d[p]
            s = d[p + 1:p + 1 + n].decode('latin1')
            p += 1 + n
            return s

        def num(fmt):
            nonlocal p
            v, = struct.unpack_from('<' + fmt, d, p)
            p += struct.calcsize(fmt)
            return v
        kind = num('B')
        t = dict(kind=kind, name=sstr())
        if kind in (1, 2, 3, 17, 18):
            t.update(ord=num('B'), lo=num('i'), hi=num('i'))
            if kind == 3:
                t['base'] = num('I')
                t['values'] = [sstr() for _ in range(t['hi'] - t['lo'] + 1)] if t['hi'] - t['lo'] < 300 else []
        elif kind == 4:
            t['float'] = num('B')
        elif kind == 5:
            t.update(ord=num('B'), of=num('I'))
        elif kind == 13:
            t['size'], n = num('I'), num('I')
            t['fields'] = [(num('I'), num('I')) for _ in range(n)]
        elif kind == 12:
            t.update(size=num('I'), count=num('I'), of=num('I'))
            t['dims'] = [num('I') for _ in range(num('B'))]
        elif kind == 21:
            num('I'), num('I'), num('i')
            t['of'] = num('I')
        elif kind == 23:
            num('B'), num('B')
            t['result'] = num('I')
            t['params'] = [(num('B'), num('I'), sstr()) for _ in range(num('B'))]
        elif kind == 6:
            mk, n = num('B'), num('B')
            ps = [(num('B'), sstr(), sstr()) for _ in range(n)]
            t['result'] = None
            if mk in (1, 5):
                sstr()
                t['result'] = num('I')
            num('B')
            t['params'] = [(f, num('I'), nm) for f, nm, _ in ps]
        elif kind in (28, 29):
            t['of'] = num('I')
        elif kind == 7:
            t['len'] = num('B')
        return t


# ------------------------------------------------------------------------------------------------ evidence of the game
HEADER = re.compile(r'(?im)^[ \t]*((class\s+)?(procedure|function|constructor|destructor)\s+(?:\w+\.)*(\w+)\s*'
                    r'(\([^)]*\))?\s*(:\s*[\w.]+)?\s*;)')


def call_signatures():
    """game address -> Counter of the declarations used by the recovered callers (cached)."""
    cache = L / 'names/call_signatures.json'
    if cache.exists():
        return load(cache)
    out = collections.defaultdict(collections.Counter)
    files = [p for p in (ROOT / 'decomp/recovered').rglob('*.pas') if 'tools' not in p.parts]
    files += list((ROOT / 'port/game').glob('*.pas')) + list((ROOT / 'port/decl').glob('*.pas'))
    for p in files:
        for m in HEADER.finditer(p.read_text(encoding='latin1')):
            a = re.search(r'(00[4-8][0-9A-Fa-f]{5})(?:_|$)', m[4])
            if a:
                out[a[1].upper()][re.sub(r'\s+', ' ', m[3] + ' ' + (m[5] or '') + ' ' + (m[6] or ''))] += 1
    cache.write_text(json.dumps(out), encoding='utf-8')
    return out


def split_params(text):
    """[(modifier, name, type)] of a parameter list."""
    out = []
    for part in (text or '').strip().strip('()').split(';'):
        part = re.sub(r'=.*', '', re.sub(r'\{.*?\}', '', part)).strip()
        m = re.match(r'(?i)(?:(const|var|out)\s+)?([\w\s,]+?)\s*(?::\s*(.+))?$', part)
        if part and m:
            out += [((m[1] or '').lower(), n.strip(), (m[3] or '').strip()) for n in m[2].split(',')]
    return out


def port_fields():
    """class name (upper) -> {game offset: (field, type)} from the offset comments of port/decl and port/game."""
    out = collections.defaultdict(dict)
    for d in ('port/decl', 'port/game'):
        for p in sorted((ROOT / d).glob('*.pas')):
            cls = None
            for line in p.read_text(encoding='latin1').split('\n'):
                m = re.match(r'\s*(\w+)\s*=\s*class\b(?!\s*;)(?!\s+of\b)', line)
                if m:
                    cls = m[1].upper()
                    continue
                if re.match(r'\s*end\s*;', line):
                    cls = None
                m = cls and re.match(r'\s*(\w+)\s*:\s*([^;]+);\s*\{\s*(?:\+?\$?)([0-9A-Fa-f]{1,4})\b', line)
                if m:
                    out[cls].setdefault(int(m[3], 16), (m[1], m[2].strip()))
    return out


def port_methods():
    """(class, method) (upper) -> [(kind, params text, result)] of named methods and routines in port/decl and port/game."""
    out = collections.defaultdict(list)
    for d in ('port/decl', 'port/game'):
        for p in sorted((ROOT / d).glob('*.pas')):
            text = re.sub(r'\{[^}]*\}|//[^\n]*', '', p.read_text(encoding='latin1'))
            for m in re.finditer(r'(?i)\b(procedure|function|constructor|destructor)\s+(?:(\w+)\.)?(\w+)\s*(\([^)]*\))?\s*'
                                 r'(?::\s*([\w.]+))?\s*;', text):
                row = (m[1].lower(), re.sub(r'\s+', ' ', m[4] or ''), m[5])
                if row not in out[(m[2] or '').upper(), m[3].upper()]:
                    out[(m[2] or '').upper(), m[3].upper()].append(row)
    return out


def port_sequences():
    """class name (upper) -> [(field, type)] in declaration order, for classes without offset comments."""
    out = {}
    for d in ('port/decl', 'port/game'):
        for p in sorted((ROOT / d).glob('*.pas')):
            text = p.read_text(encoding='latin1')
            for m in re.finditer(r'(?ims)^\s*(\w+)\s*=\s*class\s*\([^)]*\)(.*?)^\s*end\s*;', text):
                rows = [(n.strip(), t.strip()) for x in re.finditer(r'(?m)^\s*(\w+(?:\s*,\s*\w+)*)\s*:\s*([^;()]+);', m[2])
                        for n, t in [(n, x[2]) for n in x[1].split(',')]]
                if rows and m[1].upper() not in out:
                    out[m[1].upper()] = rows
    return out


def port_properties():
    """class name (upper) -> {property (upper): (name, read accessor, write accessor)} from port/decl and port/game."""
    out = collections.defaultdict(dict)
    for d in ('port/decl', 'port/game'):
        for p in sorted((ROOT / d).glob('*.pas')):
            cls = None
            for line in p.read_text(encoding='latin1').split('\n'):
                m = re.match(r'\s*(\w+)\s*=\s*class\b(?!\s*;)(?!\s+of\b)', line)
                if m:
                    cls = m[1].upper()
                    continue
                if re.match(r'\s*end\s*;', line):
                    cls = None
                m = cls and re.match(r'(?i)\s*property\s+(\w+)\s*:\s*[^;]*?(?:\bread\s+(\w+))?\s*(?:\bwrite\s+(\w+))?\s*;', line)
                if m and (m[2] or m[3]):
                    out[cls].setdefault(m[1].upper(), (m[1], m[2] or '', m[3] or ''))
    return out


class Casing:
    """Spelling of the upper-case Linux names: known identifiers first, then words of known identifiers."""

    def __init__(self, known):
        self.whole, words = {}, collections.Counter()
        texts = [p.read_text(encoding='latin1') for d in ('port/decl', 'port/game')
                 for p in sorted((ROOT / d).glob('*.pas'))]
        exe = (L / 'editor.exe').read_bytes()
        texts.append(' '.join(m.decode() for m in re.findall(rb'[A-Za-z][A-Za-z0-9]{3,40}(?=\0)', exe)))
        votes = collections.defaultdict(collections.Counter)
        for i, t in enumerate(texts):
            for w in re.findall(r'\b[A-Za-z]\w{1,60}\b', t):
                votes[w.upper()][w] += 1
        for w in known:
            votes[w.upper()][w] += 100000
        for up, c in votes.items():
            w = max(c, key=lambda x: (c[x] * (x != x.upper() and x != x.lower()), c[x]))
            self.whole[up] = w
            for part in re.findall(r'[A-Z][a-z]+|[A-Z]+(?![a-z])|\d+', w):
                if len(part) > 1:
                    words[part.upper(), part] += 1
        self.words = collections.defaultdict(dict)
        for (up, w), n in words.items():
            if n > self.words[up].get('n', 0):
                self.words[up] = dict(w=w, n=n)
        self.cache = {}

    def __call__(self, up):
        if up not in self.cache:
            self.cache[up] = self.find(up)
        return self.cache[up]

    def find(self, up):
        w = self.whole.get(up)
        if w and (w != w.upper() and w != w.lower() or len(up) < 3):
            return w
        best = [(0, '')] + [None] * len(up)
        for i in range(1, len(up) + 1):
            for j in range(max(0, i - 16), i):
                if best[j] is None:
                    continue
                part = up[j:i]
                e = self.words.get(part)
                if e and (i - j > 2 or e['n'] > 40):
                    c = best[j][0] + 1 + 8 / (e['n'] + 1) + (1.5 if i - j < 3 else 0)
                    s = best[j][1] + (e['w'] if e['w'] != e['w'].upper() else part[0] + part[1:].lower()
                                      if i - j > 3 else e['w'])
                else:
                    c, s = best[j][0] + 3 * (i - j), best[j][1] + part.lower()
                if best[i] is None or c < best[i][0]:
                    best[i] = (c, s)
        s = best[-1][1]
        return s[0].upper() + s[1:]


def stock_source():
    """Declarations of the stock library: classes {name: dict(parent, unit, methods)}, types {name upper: (name, unit)}."""
    dcu = {p.stem.casefold() for p in (D71 / 'lib').iterdir() if p.suffix.casefold() == '.dcu'}
    classes, types, done = {}, {}, set()
    for base in ('decomp/reference/delphi7-update1', 'decomp/reference/delphi7'):
        for p in sorted((ROOT / base).rglob('*.pas')):
            if p.stem.casefold() not in dcu or p.stem.casefold() in done or 'Clx' in p.parts or \
                    re.match('Q[A-Z]', p.stem):
                continue
            done.add(p.stem.casefold())
            text = re.split(r'(?im)^\s*implementation\b', p.read_text(encoding='latin1'))[0]
            text = re.sub(r'//[^\n]*|\{[^}]*\}', '', text)
            for m in re.finditer(r'(?im)^\s*(\w+)\s*=\s*(?!class\s*;)\S', text):
                types.setdefault(m[1].upper(), (m[1], p.stem))
            for m in re.finditer(r'(?ims)^\s*(\w+)\s*=\s*class\b(?!\s*;)(?!\s+of\b)\s*(?:\(\s*(\w+)[^)]*\)(?!\s*;))?(.*?)^\s*end\s*;',
                                 text):
                ms = {}
                for x in re.finditer(r'(?is)\b(procedure|function|constructor|destructor)\s+(\w+)\s*(\([^)]*\))?\s*'
                                     r'(:\s*[\w.]+)?\s*;((?:\s*(?!procedure|function|constructor|destructor|property)'
                                     r'\w+(?:\s+\w+)?;)*)', m[3]):
                    ms.setdefault(x[2].upper(), (re.sub(r'\s+', ' ', '%s %s%s%s;' % (x[1], x[2], x[3] or '', x[4] or '')),
                                                 x[5].lower()))
                props = {x[1].upper() for x in re.finditer(r'(?i)\bproperty\s+(\w+)', m[3])}
                classes.setdefault(m[1].upper(), dict(name=m[1], parent=(m[2] or 'TObject').upper() if m[1] != 'TObject' else '', unit=p.stem,
                                                      methods=ms, props=props))
    return classes, types


class Ref:
    """A type used in a declaration: text, size, unit that declares it and the fall-back text for a unit cycle."""

    def __init__(self, text, size, unit=None, fallback=None, kind='ord', align=None):
        self.text, self.size, self.unit, self.fallback, self.kind = text, size, unit, fallback, kind
        self.align = align or (size if size in (1, 2, 4) or size == 8 and kind != 'rec' else 4)


class Generator:
    def __init__(self, out):
        self.out = Path(out)
        self.fix = Fixes(FIXES)
        self.wanted = set()  # unit uses that a correction needs
        self.ni = ecp.Image(ecp.EDITOR.read_bytes())
        self.img = ecp._Rtti(self.ni)
        self.C = ecp.editor_classes(self.img)
        self.UP = {c.upper(): c for c in self.C}
        self.stock_cls, self.stock_types = stock_source()
        declared = ecp.stock_classes()
        self.stock = {c: u for c, i in self.C.items() for u in [ecp.stock_unit(c, i, declared)] if u}
        self.stock['TObject'] = 'System'
        cat = load(ecp.CATALOG)
        self.cat_unit, spell = {}, {}
        for it in cat['items']:
            if it.get('unit'):
                spell.setdefault(it['unit'].upper(), it['unit'])
            if it['kind'] == 'vmt' and it.get('class'):
                self.cat_unit[it['class']] = it.get('unit')
        for u in load(L / 'unit_layout.json')['editor_packageinfo']:
            spell[u.upper()] = u
        self.unit_case = spell
        self.elf = ElfTypes()
        self.linux_unit = {}
        for s in load(L / 'linux_symbols.json')['symbols']:
            if s['kind'] == 'vmt' and s['ref'].startswith(('X', 'OSW', 'DS', 'FRM')):
                u, _, c = s['ref'].partition('_$$_')
                self.linux_unit[c] = u
        self.names = {}
        self.aligns = {}
        self.port_props = port_properties()
        self.to_editor = {int(g, 16): t['editor_va'] for g, t in load(L / 'transfer.json')['map'].items()
                          if t.get('editor_va')}
        for f in ('names_a.json', 'names.json'):
            if (L / 'names' / f).exists():
                for k, v in load(L / 'names' / f).items():
                    self.names[int(k, 16)] = v
        self.linked = {v.get('l') for v in self.names.values()}
        self.game = {}
        for g, t in load(L / 'transfer.json')['map'].items():
            if t.get('editor_va'):
                self.game[t['editor_va']] = g
        self.sigs = call_signatures()
        # hashed signatures: accept a clear winner (accidental hits score below -22)
        self.crc = {}
        for a, x in load(L / 'names/crc.json').items():
            h = x['hits']
            if h and h[0][0] > -20 and (len(h) == 1 or h[0][0] - h[1][0] > 4):
                self.crc[int(a)] = h[0][1:]
        self.ports = port_fields()
        self.port_calls, self.port_seq = port_methods(), port_sequences()
        self.port_at = collections.defaultdict(list)
        for (cls, nm), rows in self.port_calls.items():
            m = re.match(r'(?:SUB|DEP)_([0-9A-F]{8})$', nm)
            for k, ps, res in rows if m else ():
                x = (k, res, [(a, b, c) for a, b, c in split_params(ps)])
                if [q[2:] for q in self.port_at[m[1]]] != [x[2:]]:
                    self.port_at[m[1]].append(x)
        self.gimg = ecp._Rtti(ecp.Image((ROOT / 'decomp/game-g/cossacks.exe').read_bytes()))
        self.G = ecp.editor_classes(self.gimg)
        self.code_facts()
        known = list(self.C) + [t['name'] for t in self.elf.types.values()] + list(self.unit_case.values())
        self.pub_fields, self.pub_methods, self.props = {}, {}, {}
        for c, i in self.C.items():
            self.pub_fields[c] = self.field_table(i['vmt'])
            self.pub_methods[c] = self.method_table(i['vmt'])
            ti = self.img.d(i['vmt'] - 60)
            self.props[c] = ecp.rtti_type_info(self.img, ti)['props'] if ti else []
            known += [f[1] for f in self.pub_fields[c]] + list(self.pub_methods[c].values())
            known += [p['name'] for p in self.props[c]]
        self.case = Casing(known)
        self.port_types()
        self.log = collections.Counter()
        self.unsure = []
        self.type_order = collections.defaultdict(list)
        # types that the Linux type information does not hold
        self.extra = {n: (u, x[0], x[1]) for u, xs in self.fix.extra.items() for n, x in xs.items() if n not in self.elf.by_name}
        self.stock_uses = collections.defaultdict(set)
        self.needed = {}  # (unit upper, type key) -> elf type to declare
        self.weak = collections.Counter()
        self.strong = set()
        self.family = collections.defaultdict(set)  # class -> virtual methods it introduces
        self.stored = {}  # setter -> offset of the field it stores to

    # ------------------------------------------------------------------------------------------------ image facts
    def field_table(self, vmt):
        t = self.img.d(vmt - 56)
        if not t:
            return []
        n, tab, p, out = self.img.w(t), self.img.d(t + 2), t + 6, []
        for _ in range(n):
            o, i, nm = self.img.d(p), self.img.w(p + 4), self.img.ss(p + 6)
            v = self.img.d(self.img.d(tab + 2 + 4 * i))
            out.append((o, nm, self.img.clsname(v)))
            p += 7 + len(nm)
        return out

    def method_table(self, vmt):
        t, out = self.img.d(vmt - 52), {}
        if t:
            p = t + 2
            for _ in range(self.img.w(t)):
                out[self.img.d(p + 2)] = self.img.ss(p + 6)
                p += self.img.w(p)
        return out

    def code_facts(self):
        """RET operand of every routine, routines called with a class reference in EAX, parameters used as pointers."""
        import capstone
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        size = {}
        for g, t in load(L / 'transfer.json')['map'].items():
            if t.get('editor_va'):
                size[t['editor_va']] = t['size']
        for f in load(ecp.ACCEPTED)['functions']:  # the catalog holds the open routines only
            size[f['va']] = f['size']
        for it in load(ecp.CATALOG)['items']:
            if it['kind'] == 'function':
                size[it['va']] = it['size']
        self.ret, self.class_call, self.object_call, self.deref = {}, collections.Counter(), collections.Counter(), {}
        self.str_assign = {va for va, n in ecp.editor_names().items() if n.split('.')[-1] == '@LStrAsg'}
        cells = {v['vmt'] - 76 for v in self.C.values()}
        regs = ('eax', 'edx', 'ecx')
        assign = {va for va, n in ecp.editor_names().items() if n.split('.')[-1] in (
            '@LStrAsg', '@LStrClr', '@LStrCat', '@LStrCat3', '@LStrCatN', '@LStrFromPChar', '@UniqueStringA', '@WStrAsg')}
        self.addrefs, ref = collections.Counter(), {va for va, n in ecp.editor_names().items() if n.split('.')[-1] == '@LStrAddRef'}
        for va, n in size.items():
            prologue = True
            hold = {r: {r} for r in regs}  # parameter register -> places that still hold it
            uses, writes, eax_class = set(), set(), False
            for _, _, mn, op in md.disasm_lite(self.img.bytes(va, n), va):
                a = [x.strip() for x in op.split(',')]
                if mn == 'push' and 'fs:' in op:
                    prologue = False
                if mn == 'ret':
                    self.ret[va] = int(op, 0) if op else 0
                for m in re.finditer(r'(dword|byte|word|qword|xword|tbyte)? ?(?:ptr )?\[(e\w\w)( [+-] 0x[0-9a-f]+| [+-] \d+)?\]', op):
                    for r in regs:
                        if m[2] in hold[r] and mn != 'lea':
                            if not m[3]:
                                uses.add((r, m[1]))
                            if (mn in ('mov', 'fstp', 'fst', 'add', 'sub', 'inc', 'dec') and '[' in a[0]):
                                writes.add(r)
                if mn == 'call':
                    if op.startswith('0x'):
                        t = int(op, 16)
                        (self.class_call if eax_class else self.object_call)[t] += 1
                        if prologue and t in ref:
                            self.addrefs[va] += 1
                        if t in assign:
                            for r in regs:
                                if 'eax' in hold[r]:
                                    writes.add(r)
                                    uses.add((r, 'dword'))
                    eax_class = False
                    for r in regs:
                        hold[r] -= set(regs)
                elif len(a) == 2 and mn == 'mov':
                    if a[0] == 'eax':
                        m = re.match(r'dword ptr \[0x([0-9a-f]+)\]$', a[1])
                        eax_class = bool(m and int(m[1], 16) in cells)
                    for r in regs:
                        if a[1] in hold[r] and (re.match(r'e\w\w$', a[0]) or re.match(r'dword ptr \[ebp - ', a[0])):
                            hold[r].add(a[0])
                        else:
                            hold[r].discard(a[0])
                elif a and re.match(r'e\w\w$', a[0]) and mn not in ('cmp', 'test', 'push'):
                    for r in regs:
                        hold[r].discard(a[0])
                    if a[0] == 'eax':
                        eax_class = False
            self.deref[va] = (uses, writes)

    def port_types(self):
        """Record field names of the port: type name (upper) -> [names]."""
        self.records = {}
        for d in ('port/decl', 'port/game'):
            for p in sorted((ROOT / d).glob('*.pas')):
                t = re.sub(r'\{[^}]*\}|//[^\n]*', '', p.read_text(encoding='latin1'))
                for m in re.finditer(r'(?is)\b(\w+)\s*=\s*(?:packed\s+)?record\b(.*?)\bend\s*;', t):
                    if re.search(r'(?i)\bcase\b|\brecord\b', m[2]):
                        continue
                    names = [n.strip() for x in m[2].split(';') if ':' in x for n in x.split(':')[0].split(',')]
                    self.records.setdefault(m[1].upper(), names)

    # ------------------------------------------------------------------------------------------------------ types
    def unit_name(self, up):
        return self.unit_case.get(up.upper(), self.case(up.upper()))

    def unit_of(self, cls):
        u = self.C[cls]['unit'] or self.linux_unit.get(cls.upper()) or self.cat_unit.get(cls)
        if not u or u.startswith(('_Unit', 'unit#')):
            u = next((v['name'].split('.')[0] for v in self.names.values()
                      if v['name'].split('.')[1:2] == [cls.upper()]), None)
        return self.unit_name(u) if u else None

    def class_ref(self, name):
        if name in self.stock:
            u = self.stock[name]
            return Ref(name, 4, None if u == 'System' else ('=' + u), kind='class')
        if name in self.home:
            return Ref(name, 4, self.home[name], 'TObject', 'class')
        return Ref('TObject', 4, kind='class')

    def resolve(self, up, unit=None):
        """Ref of an FPC type name, or None."""
        up = up.upper()
        if up in BASE:
            t, n = BASE[up]
            return Ref(t, n or 4, kind='float' if up in ('SINGLE', 'DOUBLE', 'EXTENDED', 'TDATETIME', 'CURRENCY') else
                       'int64' if up in ('INT64', 'QWORD') else 'str' if t in ('string', 'WideString') else
                       'method' if n == 8 and up.endswith('EVENT') or up == 'TMETHOD' else
                       'rec' if up in ('TPOINT', 'TRECT', 'TGUID', 'TLMKEY', 'TLMESSAGE', 'VARIANT', 'SHORTSTRING') else 'ord',
                       align=1 if n == 0 or up in ('TPOINT', 'TRECT') else None)
        if up.startswith('ARRAY_OF_'):
            r = self.resolve(up[9:], unit)
            return r and Ref('array of ' + r.text, 8, r.unit, r.fallback and 'array of ' + r.fallback, 'open')
        if up in self.UP:
            return self.class_ref(self.UP[up])
        if up in self.extra:
            u, name, size = self.extra[up]
            return Ref(name, size, u, kind='method' if self.fix.extra[u][up][2].endswith(' of object;') else
                       'ord' if size in (1, 2, 4) else 'rec',
                       align=1 if re.search(r'= (set of\b|array\[[^]]*\] of (Byte|Boolean|Char);?$)', self.fix.extra[u][up][2]) else None)
        c = self.elf.by_name.get(up)
        if c:
            own = {u.upper() for u in self.home.values()}
            c = sorted(c, key=lambda t: (t['unit'] != (unit or '').upper(), t['unit'] not in own,
                                         not t['unit'].startswith(('X', 'OSW', 'DS'))))
            t = c[0]
            if up in self.stock_types and not t['unit'].startswith(('X', 'OSW', 'DS', 'FRM')):
                return self.stock_ref(up, self.elf_size(t))
            return self.elf_ref(t)
        if up in self.stock_types:
            return self.stock_ref(up, 4)
        return None

    def stock_ref(self, up, size):
        n, u = self.stock_types[up]
        if up == 'TWAVEFORMATEX':
            return Ref(n, 18, '=' + u, kind='rec', align=1)
        t = (self.elf.by_name.get(up) or [{}])[0].get('kind')
        kind = 'class' if up in self.stock_cls else 'method' if t == 6 else 'rec' if t in (12, 13) else 'ord'
        return Ref(n, size or 4, None if u == 'System' else '=' + u, kind=kind)

    def elf_at(self, a):
        """Ref of a type information address in the ELF image."""
        t = self.elf.types.get(a)
        if not t:
            return None
        k, up = t['kind'], t['key']
        if k in (15, 29, 28) or not re.match(r'DEF\d+$', up):
            if k == 9 or k == 8:
                return Ref('string', 4, kind='str')
            if up in BASE or k == 15 or t['name'].upper() in BASE:
                return self.resolve(t['name'].upper() if up not in BASE else up) or Ref('TObject', 4, kind='class')
            if up in self.stock_types and not t['unit'].startswith(('X', 'OSW', 'DS', 'FRM')):
                return self.stock_ref(up, self.elf_size(t))
            return self.elf_ref(t)
        if k == 12:
            r = self.elf_at(t['of'])
            if not r or not r.size:
                return Ref('array[0..%d] of Byte' % (t['size'] - 1), t['size'], kind='rec', align=1)
            dims, cnt = [], 1
            for d in t['dims']:
                x = self.elf.types.get(d, {})
                lo, hi = x.get('lo', 0), x.get('hi', 0)
                dims.append('%d..%d' % (lo, hi))
                cnt *= hi - lo + 1
            if not dims or cnt != t['count']:
                dims = ['0..%d' % (t['count'] - 1)]
            return Ref('array[%s] of %s' % (', '.join(dims), r.text), r.size * t['count'], r.unit,
                       r.fallback and 'array[%s] of %s' % (', '.join(dims), r.fallback), 'rec', r.align)
        if k == 21:
            r = self.elf_at(t['of']) or Ref('Byte', 1)
            return Ref('array of ' + r.text, 4, r.unit, r.fallback and 'array of ' + r.fallback, 'dyn')
        if k == 5:
            r = self.elf_at(t['of'])
            return r and Ref('set of ' + r.text, self.elf_size(t), r.unit, kind='ord', align=1)
        if k == 7:
            return Ref('string[%d]' % t['len'], t['len'] + 1, kind='rec', align=1)
        if k in (1, 3):
            return Ref('Integer', 4)
        if k == 29:
            return Ref('Pointer', 4)
        return None

    def elf_size(self, t):
        k = t['kind']
        if k in (12, 13):
            return t['size']
        if k == 3:
            return 1 if t['hi'] < 256 else 2
        if k == 5:
            o = self.elf.types.get(t['of'], {})
            n = o.get('hi', 31) // 8 - o.get('lo', 0) // 8 + 1
            return n if n in (1, 2) else 4 if n <= 4 else n
        if k == 4:
            return {0: 4, 1: 8, 2: 10, 3: 8, 4: 8}.get(t['float'], 8)
        if k == 1:
            return 1 if -128 <= t['lo'] and t['hi'] < 256 and (t['lo'] >= 0 or t['hi'] < 128) else \
                2 if -32768 <= t['lo'] and t['hi'] < 65536 else 4
        if k in (2, 18):
            return 1
        if k in (19, 20, 6):
            return 8
        if k == 7:
            return t['len'] + 1
        return 4

    def elf_align(self, t, depth=0):
        if t['kind'] == 13 and depth < 6:
            return max([1] + [self.at_align(f, depth) for f, _ in t['fields']])
        if t['kind'] == 12 and depth < 6:
            return self.at_align(t['of'], depth)
        s = self.elf_size(t)
        return 1 if t['kind'] in (5, 7) else s if s in (1, 2, 4, 8) else 8

    def at_align(self, a, depth):
        t = self.elf.types.get(a)
        return self.elf_align(t, depth + 1) if t else 4

    def elf_ref(self, t):
        unit = self.unit_name(t['unit'])
        k = t['kind']
        if not t['unit'].startswith(('X', 'OSW', 'DS', 'FRM', 'WINM')) and unit not in self.home.values():
            return Ref('Pointer', 4) if k in (29, 23, 28) else None
        if (unit, t['key']) not in self.needed:
            self.needed[unit, t['key']] = t
            self.type_text(t, unit)
        kind = {6: 'method', 13: 'rec', 12: 'rec', 21: 'dyn', 15: 'class', 4: 'float'}.get(k, 'ord')
        name = next((a for a, b in ALIAS if b == t['name'] and a != 'TColorVector'), t['name'])
        return Ref(name, self.elf_size(t), unit, None, kind, self.elf_align(t))

    def check_fix(self, cls, name, r):
        if not r or not r.size:
            raise SystemExit('correction of %s.%s: unknown type' % (cls, name))
        if r.unit and r.fallback:
            self.wanted.add((self.home.get(cls), r.unit))
        return True

    def raw(self, unit, text):
        """Declaration text of a correction: every type name in it makes ``unit`` use the unit of the type."""
        def word(m):
            up = m[0].upper()
            if not re.match(r'[TPIE][A-Z]', m[0]) and up not in self.UP or up in BASE or \
                    not (up in self.UP or up in self.extra or up in self.elf.by_name or up in self.stock_types):
                return m[0]
            r = self.text_ref(m[0], unit)
            if not r:
                return m[0]
            if r.unit and r.fallback:
                self.wanted.add((unit, r.unit))
            t = self.use(unit, r)
            return t if '\1' in t else m[0]
        return re.sub(r'(?<![\w.])[A-Za-z_]\w*', word, text)

    def setter_store(self, va):
        """(offset, size) of the field that a setter with one parameter in EDX or on the stack stores it to, or None."""
        import capstone
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        me, val, at, n = {'eax'}, {'edx', 'dx', 'dl'}, None, 0
        wide = {'eax': ('ax', 'al'), 'ebx': ('bx', 'bl'), 'ecx': ('cx', 'cl'), 'edx': ('dx', 'dl'), 'esi': ('si',), 'edi': ('di',)}
        full = {p: r for r, ps in wide.items() for p in ps + (r,)}
        for _, _, mn, op in md.disasm_lite(self.img.bytes(va, 160), va):
            a, n = [x.strip() for x in op.split(',')], n + 1
            if mn in ('ret', 'jmp') or n > 45:
                return None
            if mn == 'call':
                t = int(op, 16) if op.startswith('0x') else 0
                if at and t in self.str_assign:
                    return at, 4
                me, val, at = me - {'eax', 'edx', 'ecx'}, {v for v in val if full.get(v) not in ('eax', 'edx', 'ecx')}, None
                continue
            if len(a) != 2:
                continue
            m = re.match(r'(dword|word|byte) ptr \[(\w+)(?: \+ (0x[0-9a-f]+|\d+))?\]$', a[0])
            if mn == 'mov' and m and m[2] in me and a[1] in val:
                return int(m[3] or '0', 0), {'dword': 4, 'word': 2, 'byte': 1}[m[1]]
            if mn == 'lea' and a[0] == 'eax':
                m = re.match(r'\[(\w+)(?: \+ (0x[0-9a-f]+|\d+))?\]$', a[1])
                at = int(m[2] or '0', 0) if m and m[1] in me else None
            elif mn == 'add' and a[0] == 'eax' and 'eax' in me:
                at = int(a[1], 0) if re.match(r'0x|\d', a[1]) else None
            if mn in ('mov', 'lea', 'xor', 'add', 'sub', 'movzx', 'and', 'or') and a[0] in full:
                r = full[a[0]]
                src_me = mn == 'mov' and (a[1] in me or a[1] in self.homes)
                src_val = mn == 'mov' and (a[1] in val or bool(re.match(r'dword ptr \[(ebp|esp) \+ (8|4|0xc)\]$', a[1])))
                me.discard(r)
                val -= set(wide.get(r, ())) | {r}
                if src_me:
                    me.add(r)
                if src_val:
                    val |= set(wide.get(r, ())) | {r}
        return None
    homes = ()

    def use(self, unit, ref):
        """Text of a type inside ``unit``; class references of other units are resolved when the unit order is known."""
        if ref.unit is None or ref.unit == unit:
            return ref.text
        if ref.unit.startswith('='):
            self.stock_uses[unit].add(ref.unit[1:])
            return ref.text
        if ref.fallback is None:
            self.strong.add((unit, ref.unit))
            return ref.text
        self.weak[unit, ref.unit] += 1
        return '\1%s|%s|%s\2' % (ref.unit, ref.text, ref.fallback)

    def type_text(self, t, unit):
        k, n = t['kind'], t['name']
        dep = []

        def ref(a, default='Pointer'):
            r = self.elf_at(a)
            if not r:
                return Ref(default, 4)
            dep.append(r)
            return r
        if k == 3:
            s = ', '.join(t['values'])
            if t['base'] and t['base'] != t['va']:  # a subrange carries the names of its part of the base type
                ref(t['base'])
                self.type_order[unit].append(t)
                t['text'] = '%s = %s..%s;' % (n, t['values'][0], t['values'][-1])
                return
            if len(set(v.upper() for v in t['values'])) != len(t['values']) or not all(map(IDENT.match, t['values'])):
                s = ', '.join('%s_%d' % (n[1:], i) for i in range(t['lo'], t['hi'] + 1))
            text = '%s = (%s);' % (n, s)
        elif k == 1:
            text = '%s = %d..%d;' % (n, t['lo'], t['hi'])
        elif k == 5:
            text = '%s = set of %s;' % (n, self.use(unit, ref(t['of'], 'Byte')))
        elif k == 29:
            r = ref(t['of'], '')
            text = '%s = %s;' % (n, '^' + self.use(unit, r) if IDENT.match(r.text or '-') else 'Pointer')
        elif k == 28:
            text = '%s = class of %s;' % (n, self.use(unit, ref(t['of'], 'TObject')))
        elif k in (6, 23):
            ps = []
            for i, (f, a, nm) in enumerate(t['params']):
                if nm.lower() in ('$self', 'self', 'this', 'result', '$result') or nm.startswith('$'):
                    continue
                r = self.elf_at(a)
                mod = 'var ' if f & 1 else 'const ' if f & 2 else 'out ' if f & 32 else ''
                nm = nm if IDENT.match(nm) and nm.lower() not in RESERVED else 'A%d' % i
                ps.append(mod + nm + (': ' + self.use(unit, r) if r else ': Pointer' if not mod else ''))
            r = t['result'] and self.elf_at(t['result'])
            text = '%s = %s%s%s%s;' % (n, 'function' if r else 'procedure', '(' + '; '.join(ps) + ')' if ps else '',
                                       ': ' + self.use(unit, r) if r else '', ' of object' if k == 6 else '')
        elif k == 13:
            text = self.record_text(t, unit)
        elif k == 12:
            t2 = dict(t, key='DEF0', name='')
            self.elf.types[-1] = t2
            r = self.elf_at(-1)
            text = '%s = %s;' % (n, self.use(unit, r))
        elif k == 21:
            text = '%s = array of %s;' % (n, self.use(unit, ref(t['of'], 'Byte')))
        elif k == 7:
            text = '%s = string[%d];' % (n, t['len'])
        elif k == 4:
            text = '%s = %s;' % (n, ['Single', 'Double', 'Extended', 'Comp', 'Currency'][t['float']])
        elif k in (8, 9):
            text = '%s = string;' % n
        else:
            text = '%s = Integer;' % n
        for a, b in self.fix.members.get(n.upper(), ()):
            text, k = re.subn(r'\b%s\b' % a, b, text)
            if not k:
                raise SystemExit('correction of %s: no member %s' % (n, a))
        if n.upper() in self.fix.extra.get(unit, ()):
            text = self.raw(unit, self.fix.extra[unit][n.upper()][2])
        t['text'] = text
        self.type_order[unit].append(t)

    def record_text(self, t, unit):
        names = self.records.get(t['name'].upper(), [])
        rows, end, packed = [], 0, False
        al = 1
        for i, (a, o) in enumerate(t['fields']):
            r = self.elf_at(a)
            nxt = t['fields'][i + 1][1] if i + 1 < len(t['fields']) else t['size']
            if o < end:
                self.log['record field overlaps (variant part)'] += 1
                continue
            if not r or not r.size:
                n = max(nxt - o, 1)
                r = Ref('Pointer', 4) if n == 4 else Ref('array[0..%d] of Byte' % (n - 1), n, align=1)
            if o > end:
                need = (end + r.align - 1) // r.align * r.align
                if need != o:
                    rows.append('Pad%X: array[0..%d] of Byte;' % (end, o - end - 1))
            elif o % r.align:
                packed = True
            al = max(al, r.align)
            nm = names[i] if len(names) == len(t['fields']) and IDENT.match(names[i]) else 'Field%d' % i
            rows.append('%s: %s;' % (nm, self.use(unit, r)))
            end = o + r.size
        if t['size'] > end and t['size'] != (end + al - 1) // al * al:
            rows.append('Pad%X: array[0..%d] of Byte;' % (end, t['size'] - end - 1))
        elif t['size'] == end and end % al:
            packed = True
        return '%s = %srecord\n%s\n  end;' % (t['name'], 'packed ' if packed else '',
                                              '\n'.join('    ' + r for r in rows))

    # ---------------------------------------------------------------------------------------------------- routines
    def nslots(self, vmt):
        ends = [e for e in (self.img.d(vmt + o) for o in range(-72, -40, 4)) if e >= vmt]
        return (min(ends) - vmt) // 4 if ends else 0

    def slot(self, cls, k):
        return self.img.d(self.C[cls]['vmt'] + 4 * k)

    def chain(self, cls):
        while cls in self.C:
            yield cls
            cls = self.C[cls]['parent']

    def signature(self, va, cls=None):
        """dict(kind, name, params [(modifier, name, Ref)], result Ref, sure) of a named routine, or None."""
        e = self.names.get(va)
        if not e:
            return None
        p = e['name'].split('.')
        unit, own, up = p[0], p[1] if len(p) == 3 else None, p[-1]
        if up in ('init', 'finalize') or up.startswith('#') or e.get('sig') is None and len(p) > 3:
            return None
        pub = next((self.pub_methods[c].get(va) for c in ([cls] if cls else []) if c in self.pub_methods), None)
        name = pub or self.case(up)
        kind = 'constructor' if own and e['res'] == own and up.startswith('CREATE') else \
            'destructor' if up == 'DESTROY' and own else 'function' if e['res'] else 'procedure'
        types, res = list(e['sig'] or []), e['res']
        if name.upper() == up and self.game.get(va):  # the port has the routine under its game address
            rows = [x for x in self.port_at.get(self.game[va].upper(), ()) if x[2] is not None]
            port_row = rows[0] if len(rows) == 1 else None
        else:
            port_row = None
        if any('crc' in t for t in types) and e.get('l') in self.crc:
            types, res = self.crc[e['l']]
            types = list(types)
            kind = 'constructor' if own and res == own and up.startswith('CREATE') else 'function' if res else 'procedure'
        decl = self.sigs.get(self.game.get(va), {})
        cands = [(n, *re.match(r'(\w+) (\([^)]*\))? ?(?:: ?([\w.]+))?', t).groups()) for t, n in
                 (decl.items() if isinstance(decl, dict) else ())]
        cands = [(n, split_params(ps), r) for n, k, ps, r in cands]
        if not cands:
            cands = [(1, split_params(ps), r) for k, ps, r in self.port_calls.get(((own or '').upper(), up), ())]
            if len({tuple(x[2].upper() for x in c[1]) for c in cands}) > 1 and any('crc' in t for t in types):
                cands = []
        hashed = any(t.startswith('crc') or 'crc' in t and re.search(r'crc[0-9A-F]{8}', t) for t in types)
        if hashed:
            best = max((c for c in cands if all(x[2] for x in c[1])), key=lambda c: c[0], default=None)
            if not best:
                return None
            refs = [self.text_ref(x[2], unit) for x in best[1]]
            if any(r is None for r in refs):
                return None
            mods = [x[0] for x in best[1]]
            names = [x[1] for x in best[1]]
            if kind == 'procedure' and best[2]:
                kind, res = 'function', best[2]
        else:
            refs = [None if t == 'formal' else self.resolve(t, unit) for t in types]
            if any(r is None and t != 'formal' for r, t in zip(refs, types)):
                self.log['unresolved parameter type'] += 1
                return None
            fit = [c for c in cands if len(c[1]) == len(types) or len(c[1]) == len(types) + 1 and res]
            fit = max(fit, key=lambda c: (c[0], sum(bool(x[0]) for x in c[1])), default=None)
            mods = [x[0] for x in fit[1]][:len(types)] if fit else [None] * len(types)
            names = [x[1] for x in fit[1]][:len(types)] if fit else [''] * len(types)
        if port_row and len(port_row[2]) == len(refs):
            for i, (mod, nm, text) in enumerate(port_row[2]):
                r = self.text_ref(text, unit) if text else None
                if r and refs[i] and r.size == refs[i].size:
                    mods[i], names[i] = mod or 'value', nm
        result = None
        if kind == 'function':
            result = self.resolve(res, unit) or self.text_ref(res, unit)
            if not result or result.kind == 'open' or not IDENT.match(result.text):
                self.log['unresolved result type'] += 1
                return None
        is_class = bool(own) and kind in ('function', 'procedure') and \
            self.class_call[va] > 0 and self.class_call[va] >= self.object_call[va] * 0.2
        params, used = [], set()
        for i, r in enumerate(refs):
            mod = mods[i]
            if r is None:
                mod = mod if mod in ('var', 'const') else 'const'
            elif r.kind in ('class', 'open', 'float', 'int64', 'method') and mod is None:
                mod = 'const' if r.kind == 'open' else ''
            elif r.kind in ('str', 'rec', 'dyn') and not mod:
                mod = 'const'
            nm = names[i] if IDENT.match(names[i] or '') and len(names[i]) > 1 else self.param_name(types[i] if i < len(
                types) else '', name, len(refs))
            if nm.lower() in RESERVED or nm.lower() in ('result', 'self', name.lower()):
                nm = 'A' + nm
            base, k = nm, 2
            while nm.lower() in used:
                nm, k = '%s%d' % (base, k), k + 1
            used.add(nm.lower())
            params.append(['' if mod == 'value' else mod, nm, r])
        if len(params) > 40:  # DCC32 refuses lines over 1023 characters
            params = [[mod, 'P%d' % i, r] for i, (mod, _, r) in enumerate(params, 1)]
        s = dict(kind=kind, name=name, params=params, result=result, is_class=is_class, va=va, own=own, sure=True,
                 fromgame=bool(cands), directive='')
        self.fit_registers(s)
        strs = [x for x in s['params'] if x[2] and x[2].kind == 'str' and x[2].text == 'string' and x[0] in ('', 'const')]
        n = self.addrefs.get(va, 0)
        if n == len(strs) and strs:  # the callee takes its own reference: value parameters
            for x in strs:
                x[0] = ''
        elif n and strs:
            s['sure'] = False
        return s

    def param_name(self, t, method, n):
        if t.startswith('TX') or t.startswith('TOSW'):
            return 'A' + self.case(t)[2 if t.startswith('TX') else 4:]
        if n == 1 and method[:3] == 'Set':
            return 'Value'
        return {'ANSISTRING': 'S', 'WIDESTRING': 'S', 'LONGINT': 'Index', 'TOBJECT': 'AObject', 'SINGLE': 'Value',
                'BOOLEAN': 'Value', 'TSTREAM': 'Stream', 'TVECTOR3F': 'V', 'TVECTOR4F': 'V', 'TCOMPONENT': 'AOwner',
                'TPERSISTENT': 'Source', 'TCOLLECTION': 'Collection', 'POINTER': 'P'}.get(t, 'AValue')

    def text_ref(self, text, unit):
        """Ref of a type written in a source of this project."""
        text = text.strip()
        alias = {'TAFFINEVECTOR': 'TVECTOR3F', 'TVECTOR': 'TVECTOR4F', 'TMATRIX': 'TMATRIX4F', 'TVEC3': 'TVECTOR3F',
                 'TVEC4': 'TVECTOR4F', 'STRING': 'ANSISTRING', 'TAFFINEMATRIX': 'TMATRIX3F', 'TPROC': 'TMETHOD',
                 'THMGPLANE': 'TVECTOR4F', 'TCOLORVECTOR': 'TVECTOR4F'}
        m = re.match(r'(?i)array\s*\[([^\]]+)\]\s*of\s+(.+)$', text)
        if m:
            r, n = self.text_ref(m[2], unit), 1
            for d in m[1].split(','):
                x = re.match(r'\s*(\d+)\s*\.\.\s*(\d+)\s*$', d)
                if not x or not r or not r.size:
                    return None
                n *= int(x[2]) - int(x[1]) + 1
            return Ref('array[%s] of %s' % (m[1], r.text), n * r.size, r.unit,
                       r.fallback and 'array[%s] of %s' % (m[1], r.fallback), 'rec', r.align)
        m = re.match(r'(?i)array\s+of\s+(.+)$', text)
        if m:
            r = self.text_ref(m[1], unit)
            return r and Ref('array of ' + r.text, 4, r.unit, r.fallback and 'array of ' + r.fallback, 'dyn')
        if not IDENT.match(text):
            return None
        return self.resolve(alias.get(text.upper(), text.upper()), unit)

    def stack_bytes(self, s):
        """RET operand of a register-convention routine and the register parameters [(index, register)]."""
        regs = ['eax', 'edx', 'ecx']
        if s['own']:
            regs = regs[1:] if s['kind'] in ('function', 'procedure') else regs[2:]
        n, at = 0, []
        for i, (mod, _, r) in enumerate(s['params']):
            for k in range(2 if r and r.kind == 'open' else 1):
                by_ref = r is None or mod in ('var', 'out') or r.kind in ('open', 'rec', 'dyn', 'str', 'class')
                size = 4 if by_ref else r.size
                if not by_ref and r.kind in ('float', 'int64', 'method') or size > 4:
                    n += (size + 3) // 4 * 4
                elif regs:
                    at.append((i, regs.pop(0)))
                else:
                    n += 4
        r = s['result']
        if r and (r.kind in ('str', 'dyn', 'method') or r.kind == 'rec' and r.size not in (1, 2, 4) or r.size > 10):
            if regs:
                regs.pop(0)
            else:
                n += 4
        return n, at

    def fit_registers(self, s):
        """Turns value parameters into var parameters where RET or the use of the register demands it."""
        ret = self.ret.get(s['va'])
        want, _ = self.stack_bytes(s)
        fl = [i for i, (mod, _, r) in enumerate(s['params']) if r and r.kind in ('float', 'int64', 'method') and
              mod not in ('var', 'out')]
        if ret is not None and want != ret and len(fl) <= 10:
            import itertools
            uses = {u[0] for u in self.deref.get(s['va'], ((), ()))[0]}
            ok = []
            for n in range(1, len(fl) + 1):
                for sub in itertools.combinations(fl, n):
                    old = [s['params'][i][0] for i in sub]
                    for i in sub:
                        s['params'][i][0] = 'var'
                    size, at = self.stack_bytes(s)
                    if size == ret:
                        mixed = len({(p[2].text, p[0]) for p in s['params'] if p[2]}) - len(
                            {p[2].text for p in s['params'] if p[2]})
                        # evidence of use as a pointer, then no mixture of modifiers in one type, then few and late ones
                        ok.append((sum(reg in uses for i, reg in at if i in sub), -mixed, -n, sub))
                    for i, o in zip(sub, old):
                        s['params'][i][0] = o
            if ok:
                for i in max(ok)[3]:
                    s['params'][i][0] = 'var'
                want = ret
        if ret is not None and want != ret:
            if ret == 4 * (len(s['params']) + bool(s['own'])) and not fl:
                s['directive'] = ' stdcall;'
            else:
                s['sure'] = False
        uses, writes = self.deref.get(s['va'], ((), ()))
        for i, reg in self.stack_bytes(s)[1]:
            mod, _, r = s['params'][i]
            if r is None or s['fromgame'] and mod:
                continue
            if r.kind in ('rec',) and mod == 'const' and reg in writes:
                s['params'][i][0] = 'var'
            elif r.kind == 'ord' and not mod and not r.text.startswith('P') and any(u[0] == reg for u in uses):
                s['params'][i][0] = 'var'
            elif r.kind == 'str' and mod == 'const' and reg in writes and any(u == (reg, 'dword') for u in uses):
                s['params'][i][0] = 'var'

    def header(self, unit, s, cls=None):
        """Declaration text (cls: implementation header of that class)."""
        ps = []
        for mod, nm, r in s['params']:
            t = ': ' + self.use(unit, r) if r else ''
            if ps and ps[-1][0] == mod and ps[-1][2] == t:
                ps[-1][1] += ', ' + nm
            else:
                ps.append([mod, nm, t])
        ps = [(m + ' ' if m else '') + n + t for m, n, t in ps]
        res = ': ' + self.use(unit, s['result']) if s['result'] else ''
        return '%s%s %s%s%s%s;' % ('class ' if s['is_class'] else '', s['kind'], cls + '.' if cls else '', s['name'],
                                   '(' + '; '.join(ps) + ')' if ps else '', res)

    # ----------------------------------------------------------------------------------------------------- classes
    def stock_virtual(self, cls, up):
        """Declaration of a virtual method that a stock ancestor of ``cls`` introduces, or None."""
        n = next((c for c in self.chain(cls) if c in self.stock), 'TObject').upper()
        found = None
        while n in self.stock_cls:
            c = self.stock_cls[n]
            if up in c['methods']:
                h, d = c['methods'][up]
                if re.search(r'\b(virtual|dynamic|override)\b', d):
                    found = found or h
                    if not re.search(r'\boverride\b', d):
                        return h
                elif not found:
                    return None
            n = c['parent']
        if up in ('DESTROY',):
            return 'destructor Destroy;'
        if up in ('AFTERCONSTRUCTION', 'BEFOREDESTRUCTION'):
            return 'procedure %s;' % {'A': 'AfterConstruction', 'B': 'BeforeDestruction'}[up[0]]
        return found

    def slot_names(self):
        """(class that introduces it, slot) -> signature of a virtual method: the most frequent name of its bodies."""
        self.intro, votes = {}, collections.defaultdict(list)
        for c in self.C:
            for k in range(self.nslots(self.C[c]['vmt'])):
                o = c
                while True:
                    p = self.C[o]['parent']
                    if p not in self.C or self.nslots(self.C[p]['vmt']) <= k:
                        break
                    o = p
                votes[o, k].append((c, self.slot(c, k)))
        for (o, k), vs in votes.items():
            if o in self.stock:
                continue
            sig, names = {}, collections.Counter()
            for c, va in vs:
                e = self.names.get(va)
                if e and va not in sig:
                    s = self.signature(va, c)
                    if s:
                        sig[va] = s
                        names[s['name'].upper(), len(s['params'])] += 1 + (va == self.slot(o, k)) * 3
            if names:
                best = names.most_common(1)[0][0]
                own = self.slot(o, k)
                s = sig.get(own)
                if not s or (s['name'].upper(), len(s['params'])) != best:
                    s = next(x for x in sig.values() if (x['name'].upper(), len(x['params'])) == best)
                self.intro[o, k] = dict(s, is_class=s['is_class'], own=o.upper())

    def probe_stock(self):
        """Stock parents whose descendants start at a multiple of 8, found by compiling small descendants."""
        ps = sorted({self.C[c]['parent'] for c in self.home} & (set(self.stock) - {'TObject'}))
        tmp = L / 'tmp/L/probe'
        shutil.rmtree(tmp, ignore_errors=True)
        tmp.mkdir(parents=True)
        us = [u for u in dict.fromkeys(self.stock[c] for c in ps) if u not in ('System', 'SysInit')]
        text = ['program Probe;', '{$APPTYPE CONSOLE}', 'uses', ecp.wrap_uses(us), 'type']
        text += ['  T%d = class(%s.%s) public A: Integer; end;\n  U%d = class(T%d) public B: Integer; end;\n  V%d = class(U%d) public C: Integer; end;' %
                 (i, self.stock[c], c, i, i, i, i) for i, c in enumerate(ps)] + ['begin']
        text += ['  Writeln(Integer(@V%d(nil).C) - Integer(@U%d(nil).B));' % (i, i) for i, c in enumerate(ps)]
        (tmp / 'Probe.dpr').write_text('\n'.join(text + ['end.', '']), encoding='latin1')
        (tmp / 'Spin.res').write_bytes(bytes.fromhex('0000000020000000ffff0000ffff0000') + bytes(16))
        x = subprocess.run([str(D71 / 'bin/DCC32.EXE'), '-B', '-Q', '-U%s' % (D71 / 'lib'),
                            '-R%s;%s' % (tmp, D71 / 'lib'), 'Probe.dpr'], cwd=tmp, capture_output=True, text=True)
        if x.returncode:
            raise SystemExit('probe of the stock classes: ' + x.stdout[-600:])
        x = subprocess.run([str(tmp / 'Probe.exe')], capture_output=True, text=True, check=True)
        for c, d in zip(ps, x.stdout.split()):
            self.aligns[c] = int(d)

    def class_align(self, cls):
        if cls not in self.C or cls == 'TObject':
            return 4
        if cls not in self.aligns:
            if cls in self.stock:
                return 4
            self.aligns[cls] = max([self.class_align(self.C[cls]['parent'])] +
                                   [min(r.align, 8) for _, _, r in self.layout(cls)])
        return self.aligns[cls]

    def layout(self, cls):
        """[(offset, name, Ref)] of the fields of a class: published fields, property fields, private fields."""
        i = self.C[cls]
        start = self.C[i['parent']]['size'] if i['parent'] in self.C else 4
        rows = {o: (n, self.text_ref(t, self.home.get(cls, ''))) for o, (n, t) in self.fix.fields.get(cls, {}).items()}
        fixed = {o: o + r.size for o, (n, r) in rows.items() if self.check_fix(cls, n, r)}
        for o, n, c in self.pub_fields[cls]:
            rows[o] = (n, self.class_ref(c))
        for o, (n, r) in self.prop_fields.get(cls, {}).items():
            rows.setdefault(o, (n, r))
        g = self.G.get(cls)
        if g and self.ports.get(cls.upper()):
            gs = self.G[g['parent']]['size'] if g['parent'] in self.G else 4
            anchors = [(gs, start), (g['size'], i['size'])]
            ti = self.gimg.d(g['vmt'] - 60)
            gp = {p['name']: p for p in (ecp.rtti_type_info(self.gimg, ti)['props'] if ti else [])}
            for p in self.props[cls]:
                q = gp.get(p['name'])
                if q and p['get'] >= 0xff000000 and q['get'] >= 0xff000000 and p['get'] & 0xffffff >= start:
                    anchors.append((q['get'] & 0xffffff, p['get'] & 0xffffff))
            anchors.sort()
            for go, (n, text) in sorted(self.ports[cls.upper()].items()):
                a = [x for x in anchors if x[0] <= go]
                b = [x for x in anchors if x[0] > go]
                if not a or not b or a[-1][1] - a[-1][0] != b[0][1] - b[0][0]:
                    continue
                o = go + a[-1][1] - a[-1][0]
                r = self.text_ref(text, self.home.get(cls, ''))
                if o not in rows:
                    if r is None:
                        gap = min([x for x in self.ports[cls.upper()] if x > go] + [g['size']]) - go
                        if gap != 4:
                            continue
                        r = Ref('Pointer', 4)
                    rows[o] = (n, r)
        a = self.class_align(i['parent'])
        seq = self.port_seq.get(cls.upper())
        if seq and g and not self.ports.get(cls.upper()) and g['size'] == i['size']:
            o, found = (start + self.class_align(i['parent']) - 1) // self.class_align(i['parent']) * \
                self.class_align(i['parent']), {}
            for n, text in seq:
                r = self.text_ref(text, self.home.get(cls, ''))
                if not r or not r.size:
                    break
                o = (o + r.align - 1) // r.align * r.align
                found[o] = (n, r)
                o += r.size
            else:
                if (o + 3) // 4 * 4 == i['size']:
                    for o, x in found.items():
                        rows.setdefault(o, x)
        for o, (n, r) in list(rows.items()):
            if r and r.kind == 'class' and r.text in self.C and n[:1] == 'F':
                setter = next((self.names[va]['sig'][0] for va in self.methods.get(cls.upper(), ()) if va in self.names and self.names[va][
                    'name'].split('.')[-1] == 'SET' + n[1:].upper() and len(self.names[va].get('sig') or ()) == 1), '')
                for t in (setter, 'TX' + n[1:].upper(), 'TOSW' + n[1:].upper()):
                    c = self.UP.get(t)
                    if c and c != r.text and r.text in list(self.chain(c)):
                        new = self.class_ref(c)
                        if new.fallback:
                            new.fallback = r.text if r.unit is None or r.unit.startswith('=') else 'TObject'
                        rows[o] = (n, new)
                        break
        for o, (n, r) in list(rows.items()):
            if n in self.fix.types.get(cls, ()):
                r = self.text_ref(self.fix.types[cls][n], self.home.get(cls, ''))
                self.check_fix(cls, n, r)
                rows[o] = (n, r)
            elif o not in fixed and r and any(o < b and a < o + r.size for a, b in fixed.items()):
                del rows[o]
        for va in self.methods.get(cls.upper(), ()):
            e, up = self.names.get(va), self.names.get(va, {}).get('name', '').split('.')[-1]
            if va <= 0 or not e or not up.startswith('SET') or len(up) < 5 or len(e.get('sig') or ()) != 1:
                continue
            r, x = self.resolve(e['sig'][0], self.home.get(cls, '')), self.setter_store(va)
            if not x or not r or r.size != x[1] or r.kind == 'rec':
                continue
            self.stored[va] = x[0]
            if x[0] >= start and not any(o < x[0] + r.size and x[0] < o + q.size for o, (_, q) in rows.items() if q):
                rows[x[0]] = ('F' + self.case(up[3:]), r)
        out, end, used = [], (start + a - 1) // a * a, set()
        for o in sorted(rows):
            n, r = rows[o]
            if o < end or not r.size or o + r.size > i['size'] or o % r.align:
                if o in self.fix.fields.get(cls, ()):
                    print('correction not used: %s +%X %s' % (cls, o, n))
                continue
            if n.upper() in used:
                n = 'F%X' % o
            used.add(n.upper())
            if o > (end + r.align - 1) // r.align * r.align:
                out.append((end, 'FPad%X' % end, Ref('array[0..%d] of Byte' % (o - end - 1), o - end)))
            out.append((o, n, r))
            end = o + r.size
        if i['size'] > (end + 3) // 4 * 4:
            out.append((end, 'FPad%X' % end, Ref('array[0..%d] of Byte' % (i['size'] - end - 1), i['size'] - end)))
        return out

    def property_fields(self):
        """Fields that RTTI property accessors read, assigned to the class that holds the offset."""
        self.prop_fields = collections.defaultdict(dict)
        for c in sorted(self.home, key=lambda c: len(list(self.chain(c)))):
            for p in self.props[c]:
                acc = p['get'] if p['get'] >= 0xff000000 else p['set'] if p['set'] >= 0xff000000 else 0
                if not acc or not p['type'] or p['index'] != 0x80000000 and p['get'] >= 0xff000000 and False:
                    continue
                o = acc & 0xffffff
                own = c
                while self.C[own]['parent'] in self.C and self.C[self.C[own]['parent']]['size'] > o:
                    own = self.C[own]['parent']
                r = self.prop_type(p, self.home[c])
                if own in self.home and r and r.size:
                    self.prop_fields[own].setdefault(o, ('F' + p['name'], r))

    def prop_type(self, p, unit):
        t = ecp.rtti_type_info(self.img, p['type'])
        n, k = t['name'].upper(), t['kind']
        if k == 'tkClass':
            return self.class_ref(t['name'])
        r = self.resolve(n, unit)
        if r and r.size:
            if k in ('tkEnumeration', 'tkInteger', 'tkChar', 'tkSet'):
                r = Ref(r.text, {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}[t['ord']], r.unit, r.fallback, r.kind)
            return r
        if k == 'tkLString':
            return Ref('string', 4, kind='str')
        if k in ('tkInteger', 'tkEnumeration', 'tkSet', 'tkChar'):
            return Ref({1: 'Byte', 2: 'Word', 4: 'Integer'}[{0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}[t['ord']]],
                       {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}[t['ord']])
        if k == 'tkFloat':
            return self.resolve(t['float'])
        if k == 'tkMethod':
            return Ref('TMethod', 8, kind='method', align=4)
        return None

    def class_text(self, cls, unit):
        i = self.C[cls]
        par = i['parent']
        up = cls.upper()
        body, impl, taken = [], [], set()
        parent = self.class_ref(par) if par else Ref('TObject', 4)
        if parent.unit and not parent.unit.startswith('=') and parent.unit != unit:
            self.strong.add((unit, parent.unit))
        elif parent.unit and parent.unit.startswith('='):
            self.stock_uses[unit].add(parent.unit[1:])
        body.append('  { InstanceSize %d }' % i['size'])
        body.append('  %s = class(%s)' % (cls, par if parent.text == par else 'TObject'))
        body.append('  public')
        fields = self.layout(cls)
        # elements of a record property cannot be assigned: without accessors in RTTI, setter or port the field is public
        held = {p['get'] & 0xffffff for c in self.C if cls in self.chain(c) for p in self.props[c] if p['get'] >= 0xff000000}
        named = {self.names[va]['name'].split('.')[-1] for va in self.methods.get(up, ()) if va in self.names}
        names = {n.upper() for _, n, _ in fields}
        for k, (o, n, r) in enumerate(fields):
            if r.kind == 'rec' and o not in self.fix.fields.get(cls, ()) and re.match(r'F[A-Z][a-z]', n) and not n.startswith(('FPad', 'FField')) and \
                    o not in held and not {'SET' + n[1:].upper(), 'GET' + n[1:].upper(), n[1:].upper()} & (named | names) \
                    and self.port_props.get(up, {}).get(n[1:].upper(), ('', '', ''))[2].upper() in ('', n.upper()) and n[1:].lower() not in RESERVED:
                fields[k] = (o, n[1:], r)
        for o, n, r in fields:
            body.append('    %s: %s; // +%X' % (n, self.use(unit, r), o))
            taken.add(n.upper())
        self.field_names[cls] = {o: (n, r) for o, n, r in fields}

        # methods: virtual slots first, in slot order, then the others in source order
        rows, seen = [], set()
        first = self.nslots(self.C[par]['vmt']) if par in self.C else 0
        for k in range(first, self.nslots(i['vmt'])):
            va, s = self.slot(cls, k), self.intro.get((cls, k))
            abstract = va == self.abstract
            if s is None:
                s = dict(kind='procedure', name='VirtualSlot%d' % k, params=[], result=None, is_class=False, sure=False,
                         directive='', own=up)
            s = dict(s, va=va)
            rows.append((s, ' virtual;' + (' abstract;' if abstract else ''), None if abstract or va in seen else va))
            seen.add(va)
        for k in range(first):
            va = self.slot(cls, k)
            if va == self.slot(par, k) or va in seen or va == self.abstract:
                continue
            seen.add(va)
            o = next(c for c in reversed(list(self.chain(cls))) if self.nslots(self.C[c]['vmt']) > k)
            s = self.intro.get((o, k))
            if o in self.stock:
                e = self.names.get(va)
                m = e and e['name'].split('.')[-1]
                known = ecp_names.get(va, '').split('.')[-1].upper()
                h = next((h for h in (self.stock_virtual(cls, x) for x in (m, known) if x) if h), None)
                if h and unit != 'TntActnList':
                    rows.append((dict(raw=h, name=re.match(r'\w+ (\w+)', h)[1]), ' override;', va))
                else:
                    self.log['override of a stock method without a name'] += 1
            elif s:
                rows.append((dict(s, va=va), ' override;', va))
            else:
                rows.append((dict(kind='procedure', name='VirtualSlot%d' % k, params=[], result=None, is_class=False,
                                  sure=False, directive='', own=up), ' override;', va))
        for off, up_ in ((-4, 'DESTROY'), (-32, 'AFTERCONSTRUCTION'), (-28, 'BEFOREDESTRUCTION'), (-24, None), (-12, None)):
            va = self.img.d(i['vmt'] + off)
            pv = self.img.d(self.C[par]['vmt'] + off) if par in self.C else 0
            if va != pv and va not in seen:
                seen.add(va)
                h = up_ and self.stock_virtual(cls, up_)
                if h:
                    rows.append((dict(raw=h, name=re.match(r'\w+ (\w+)', h)[1]), ' override;', va))
        dyn = self.img.d(i['vmt'] - 48)
        if dyn:
            n = self.img.w(dyn)
            for k in range(n):
                va = self.img.d(dyn + 2 + 2 * n + 4 * k)
                if va in seen:
                    continue
                seen.add(va)
                m = self.names.get(va, {}).get('name', '').split('.')[-1] or ecp_names.get(va, '').split('.')[-1].upper()
                h = m and self.stock_virtual(cls, m)
                if h:
                    rows.append((dict(raw=h, name=re.match(r'\w+ (\w+)', h)[1]), ' override;', va))
                elif va in self.fix.routines:
                    rows.append((dict(raw='', name=''), self.fix.directives[va], va))
                else:
                    self.log['dynamic or message method left out'] += 1
        rows = [(dict(raw=self.fix.routines[va], name=re.search(r'(?:procedure|function|constructor|destructor) (\w+)', self.fix.routines[va])[1]),
                 d, va) if va in self.fix.routines else (s, d, va) for s, d, va in rows]
        accessors = {}
        for p in self.props[cls]:
            r = p['type'] and self.prop_type(p, unit)
            for acc, a in (('Get', p['get']), ('Set', p['set'])):
                if 0 < a < 0xfe000000 and r and a not in accessors:
                    s = self.signature(a, cls)
                    if s and s['own'] != up:
                        s = None
                    nm = s['name'] if s else acc + p['name']
                    ps = [['', 'Index', Ref('Integer', 4)]] if p['index'] != 0x80000000 else []
                    if acc == 'Set':
                        ps.append(['const' if r.kind in ('str', 'rec', 'dyn') else '', 'Value', r])
                    accessors[a] = dict(kind='function' if acc == 'Get' else 'procedure', name=nm, params=ps,
                                        result=r if acc == 'Get' else None, is_class=False, sure=True, directive='',
                                        own=up, va=a)
        vas = set(self.methods.get(up, ())) | {a for a in accessors if self.owner(a, cls)}
        for va in sorted(vas):
            if va in seen:
                continue
            seen.add(va)
            s = accessors.get(va) or self.signature(va, cls)
            if va in self.fix.routines:
                h = self.fix.routines[va]
                s = dict(raw=h, name=re.search(r'(?:procedure|function|constructor|destructor) (\w+)', h)[1],
                         directive=self.fix.directives[va])
            if s:
                rows.append((s, s['directive'], va))
        # dropped methods: not those that share the name of a linked method, or that a virtual method of the family names
        linked = {s['name'].upper() for s, _, va in rows if va and va > 0} | self.virtual_names(cls)
        rows = [r for r in rows if not (r[2] and r[2] < 0 and r[0]['name'].upper() in linked)]
        rows = self.member_order(rows, sum(d.startswith(' virtual') for _, d, _ in rows), self.fix.first.get(cls, []))
        # overloads, collisions
        count, texts = collections.Counter(s['name'].upper() for s, _, _ in rows), set()
        for s, d, va in rows:
            u = s['name'].upper()
            h = (self.raw(unit, s['raw']) if va in self.fix.routines else s['raw']) if 'raw' in s else self.header(unit, s)
            key = (u, tuple((x[2].text if x[2] else '').lower() for x in s['params']) if 'params' in s else
                   tuple(x[2].lower() for x in split_params((re.search(r'\(.*\)', h) or [''])[0])))
            if u in taken or not IDENT.match(s['name']) or u.lower() in RESERVED or key in texts:
                if d.startswith((' virtual', ' override')) and d.startswith(' virtual'):
                    n2 = 'VirtualSlot_%s' % s['name']
                    h, s = h.replace(s['name'], n2, 1), dict(s, name=n2)
                    if n2.upper() in taken:
                        self.log['virtual slot name collision'] += 1
                        continue
                    over = ''
                else:
                    self.log['routine with a taken name left out'] += 1
                    continue
            else:
                over = ' overload;' if count[u] > 1 else ''
            texts.add(key)
            linked = va and va > 0
            if linked:
                self.emitted.add(va)
            mark = ' // @%08X' % va if linked else ''
            if s.get('sure') is False and linked:
                mark += ' ?'
                self.unsure.append(va)
            guard = s['name'].upper() in self.fix.protected.get(cls, ())
            body += ['  protected'] * guard + ['    ' + h + over + d + mark] + ['  public'] * guard
            if va or 'abstract' not in d:
                mm = re.match(r'(class )?(\w+) (.*)$', re.sub(r' = [^;)]+(?=[;)])', '', h), re.S)
                conv = ' stdcall;' if 'stdcall' in d else ''
                impl.append('%s%s %s.%s%s%s\nbegin\nend;\n' % (mm[1] or '', mm[2], cls, mm[3], conv,
                                                              ' {@%08X}' % va if linked else ''))
        taken |= set(count)
        # an accessor must be declared, and must not be overloaded
        body += self.property_text(cls, unit, taken, {va: s for s, _, va in rows if va and va > 0 and 'raw' not in s and
                                                      va in self.emitted and count[s['name'].upper()] == 1})
        body.append('  end;')
        return body, impl

    def owner(self, va, cls):
        """True when no ancestor already uses the accessor."""
        for c in list(self.chain(cls))[1:]:
            if any(va in (p['get'], p['set']) for p in self.props.get(c, ())):
                return False
        return True

    def property_text(self, cls, unit, taken, rows):
        out, have = [], set()
        for c in list(self.chain(cls))[1:]:
            have |= self.have_props.get(c, set())
        mine = self.have_props.setdefault(cls, set())
        named = {va: s for va, s in rows.items()}
        for c in list(self.chain(cls))[1:]:
            named.update(self.rows_of.get(c, {}))
        self.rows_of[cls] = rows
        for t in self.fix.properties.get(cls, ()):
            out.append('    property %s;' % self.raw(unit, t))
            mine.add(re.match(r'\w+', t)[0].upper())
        mine |= self.fix.without.get(cls, set())
        for p in self.props[cls]:
            u = p['name'].upper()
            own = p['get'] >= 0xff000000 and p['get'] & 0xffffff in self.field_names[cls]
            if u in taken or u in have and not own or u in mine or not p['type']:
                continue
            anc = next((c for c in self.chain(cls) if c in self.stock), 'TObject').upper()
            seen_stock = False
            while anc in self.stock_cls:
                seen_stock = seen_stock or u in self.stock_cls[anc]['props']
                anc = self.stock_cls[anc]['parent']
            if seen_stock and not own:
                out.append('    property %s;' % p['name'])
                mine.add(u)
                continue
            r = self.prop_type(p, unit)
            if not r:
                continue

            def acc(a, kind):
                if a >= 0xff000000:
                    o = a & 0xffffff
                    for c in self.chain(cls):
                        f = self.field_names.get(c, {}).get(o)
                        if f:
                            return f[0] if f[1].text == r.text else None
                    return None
                if a >= 0xfe000000:
                    k = (a & 0xffff) // 4
                    o = next((c for c in reversed(list(self.chain(cls))) if self.nslots(self.C[c]['vmt']) > k), None)
                    s = self.intro.get((o, k))
                else:
                    s = named.get(a)
                if not s or 'raw' in s:
                    return None
                n = 1 if p['index'] != 0x80000000 else 0
                ok = len(s['params']) == n and s['result'] and s['result'].text == r.text if kind == 'get' else \
                    len(s['params']) == n + 1 and s['params'][-1][2] and s['params'][-1][2].text == r.text
                return s['name'] if ok else None
            g, s = acc(p['get'], 'get'), acc(p['set'], 'set') if p['set'] else None
            if not g and not s:
                self.log['property without accessors left out'] += 1
                continue
            out.append('    property %s: %s%s%s%s;' % (
                p['name'], self.use(unit, r), ' index %d' % p['index'] if p['index'] != 0x80000000 else '',
                ' read ' + g if g else '', ' write ' + s if s else ''))
            mine.add(u)
        # properties without RTTI: a getter with a matching setter, and Items[]
        by = {s['name'].upper(): s for s in rows.values()}
        anc, seen_items = next((c for c in self.chain(cls) if c in self.stock), 'TObject').upper(), False
        while anc in self.stock_cls:
            seen_items = seen_items or 'ITEMS' in self.stock_cls[anc]['props']
            anc = self.stock_cls[anc]['parent']
        for n, s in by.items():
            u = n[3:]
            if n[:3] != 'GET' or not u or s['kind'] != 'function' or s['is_class'] or not s['result'] or \
                    u in taken or u in have or u in mine or not IDENT.match(u) or u.lower() in RESERVED:
                continue
            w = by.get('SET' + u)
            ps = s['params']
            if w and (w['kind'] != 'procedure' or [x[2] and x[2].text for x in w['params']] !=
                      [x[2] and x[2].text for x in ps] + [s['result'].text] or any(
                          x[0] in ('var', 'out') for x in w['params'] + ps)):
                w = None
            if len(ps) > 2 or any(x[0] in ('var', 'out') or not x[2] or len(ps) > 1 and x[2].kind in ('open', 'rec') for x in ps):
                continue
            if w and ps and ps[0][0] != w['params'][0][0]:
                continue
            ix = '[%s]' % '; '.join('%s%s: %s' % (x[0] + ' ' if x[0] else '', x[1], self.use(unit, x[2])) for x in ps) if ps else ''
            nm = s['name'][3:]
            out.append('    property %s%s: %s read %s%s;%s' % (nm, ix, self.use(unit, s['result']), s['name'],
                                                               ' write ' + w['name'] if w else '',
                                                               ' default;' if u == 'ITEMS' and ps else
                                                               '' if w or u == 'ITEMS' else ' // ?'))
            mine.add(u)
        g, w = by.get('GET'), by.get('PUT')  # the lists of the engine
        if g and 'ITEMS' not in taken | have | mine and not seen_items and g['kind'] == 'function' and g['result'] and \
                len(g['params']) == 1 and g['params'][0][2] and g['params'][0][2].text == 'Integer' and not g['is_class']:
            ok = w and [x[2] and x[2].text for x in w['params']] == ['Integer', g['result'].text] and w['params'][1][0] != 'var'
            out.append('    property Items[Index: Integer]: %s read %s%s; default;' % (
                self.use(unit, g['result']), g['name'], ' write ' + w['name'] if ok else ''))
            mine.add('ITEMS')
        # properties over private fields: the port names the accessors; without it a field F<Name> gives <Name>
        fields = {n.upper(): (n, r) for n, r in self.field_names[cls].values()}
        port = dict(self.port_props.get(cls.upper(), {}))
        for u, (n, _) in fields.items():
            if re.match(r'F[A-Z]\w*[a-z]', n) and not re.match(r'F(Pad|Field)?[0-9A-F]+$', n):
                port.setdefault(u[1:], (n[1:], '', ''))
        for u, (nm, get, put) in sorted(port.items()):
            if u in taken or u in have and 'F' + u not in fields or u in mine or not IDENT.match(nm) or \
                    nm.lower() in RESERVED:
                continue

            def called(ref):
                m = re.match(r'(?i)(?:dep|sub|gt?)_?([0-9a-f]{8})$', ref)
                va = m and self.to_editor.get(int(m[1], 16))
                return named.get(va) if va else by.get(ref.upper())
            fld = fields.get(get.upper()) or fields.get('F' + u) or fields.get(put.upper())
            g = called(get) if get else by.get('GET' + u)
            if g and ('raw' in g or g['params'] or not g['result'] or g['is_class']):
                g = None
            r = g['result'] if g else fld and fld[1]
            if not r or r.text.startswith(('array', 'set of')):
                continue
            w = called(put) or by.get('SET' + u)
            if w and ('raw' in w or w['kind'] != 'procedure' or w['is_class'] or [
                    x[2] and x[2].text for x in w['params']] != [r.text] or w['params'][0][0] in ('var', 'out')):
                w = None
            wf = fld if fld and fld[1].text == r.text else None
            if not g and not wf:
                continue
            sure = bool(get or put) and (not put or put.upper() in fields or bool(w)) or bool(w)
            out.append('    property %s: %s read %s%s;%s' % (
                nm, self.use(unit, r), g['name'] if g else wf[0],
                ' write ' + (w['name'] if w else wf[0]) if w or wf else '', '' if sure else ' // ?'))
            mine.add(u)
        for n, s in by.items():
            u = n[3:]
            if n[:3] == 'SET' and u and s['kind'] == 'procedure' and not s['is_class'] and len(s['params']) == 1 and \
                    s['params'][0][2] and s['params'][0][0] not in ('var', 'out') and u not in taken and \
                    u not in have and u not in mine and IDENT.match(u) and u.lower() not in RESERVED and \
                    not s['params'][0][2].text.startswith(('array', 'set of')):
                o, r = self.stored.get(s['va']), s['params'][0][2]
                f = next((f for c in self.chain(cls) for f in [self.field_names.get(c, {}).get(o)] if f), None)
                out.append('    property %s: %s%s write %s; // ?' % (
                    s['name'][3:], self.use(unit, r), ' read ' + f[0] if f and f[1].text == r.text else '', s['name']))
                mine.add(u)
        return out

    # ------------------------------------------------------------------------------------------------------- units
    def run(self):
        global ecp_names
        ecp_names = ecp.editor_names()
        self.abstract = next(va for va, n in ecp_names.items() if n.split('.')[-1] == '@AbstractError')
        self.home, self.field_names, self.have_props, self.rows_of, self.emitted = {}, {}, {}, {}, set()
        # a class without a known unit belongs to the unit of its neighbours, if both sides agree
        seq = sorted((c for c in self.C if self.C[c]['vmt'] > 0x4B0000), key=lambda c: self.C[c]['vmt'])
        known = {c: self.stock.get(c) or self.unit_of(c) for c in self.C}
        for k, c in enumerate(seq):
            if not known[c]:
                a = next((known[x] for x in reversed(seq[:k]) if known[x]), None)
                b = next((known[x] for x in seq[k + 1:] if known[x]), None)
                known[c] = a if a == b else None
        for c in self.C:
            u = None if c in self.stock else known[c]
            if u and not re.match(r'(?i)(Id|FastMM|_|System$|SysUtils$|Classes$|Graphics$|Forms$|Controls$|StdCtrls$|'
                                  r'ComCtrls$|Contnrs$|Menus$|ImgList$|Dialogs$|ExtDlgs$|Buttons$|Grids$|Gauges$|'
                                  r'AppEvnts$|ExtCtrls$|CheckLst$|HelpIntfs$|WinHelpViewer$|Printers$|Variants$|ZLib$)', u) \
                    and IDENT.match(c):
                self.home[c] = u
        self.home.update({c: u for c, u in self.fix.home.items() if c in self.C and c not in self.home})
        self.linux_only()
        self.methods, self.routines = collections.defaultdict(list), collections.defaultdict(list)
        for va, e in self.names.items():
            p = e['name'].split('.')
            if len(p) == 3 and p[1] in self.UP:
                self.methods[p[1]].append(va)
            elif len(p) == 2:
                self.routines[self.unit_name(p[0])].append(va)
        for c, vas in self.fix.methods.items():
            self.methods[c.upper()] = [va for va in self.methods[c.upper()] if va not in vas] + vas
            for x in self.methods:
                if x != c.upper():
                    self.methods[x] = [va for va in self.methods[x] if va not in vas]
        for u, vas in self.fix.unit_routines.items():
            for x in self.routines:
                self.routines[x] = [va for va in self.routines[x] if va not in vas]
            self.routines[u] = self.routines[u] + vas
        lost = [c for c in self.C if c not in self.home and c not in self.stock and self.C[c]['vmt'] > 0x4B0000]
        if lost:
            print('classes without a unit:', *lost)
        self.property_fields()
        self.probe_stock()
        self.slot_names()
        units = set(self.home.values()) | {u for u in self.routines if re.match(r'(?i)X|OSW|ds|frm|WinMain|debug', u)}
        units |= {'OSWVectorTypes'}
        parts = {}
        for a, b in ALIAS:
            self.resolve(b.upper(), 'OSWVectorTypes')
        order = sorted((c for c in self.home), key=lambda c: (len(list(self.chain(c))), self.C[c]['vmt']))
        text = {c: self.class_text(c, self.home[c]) for c in order}
        for u in sorted(units):
            cs, seen = [], set()

            def visit(c):
                if c in seen or self.home.get(c) != u:
                    return
                seen.add(c)
                visit(self.C[c]['parent'])
                cs.append(c)
            for c in sorted((c for c, h in self.home.items() if h == u), key=lambda c: self.C[c]['vmt']):
                visit(c)
            rs, impl, texts = [], [], set()
            sigs = [s for va in sorted(set(self.routines.get(u, ())) - set(self.fix.routines)) for s in [self.signature(va)] if s]
            fixed = {va: re.search(r'(?:procedure|function) (\w+)', self.fix.routines[va])[1].upper()
                     for va in self.routines.get(u, ()) if va in self.fix.routines}
            count = collections.Counter([s['name'].upper() for s in sigs] + list(fixed.values()))
            for va, n in fixed.items():
                h, d = self.raw(u, self.fix.routines[va]), self.fix.directives[va]
                rs.append('%s%s%s // @%08X' % (h, ' overload;' if count[n] > 1 else '', d, va))
                impl.append('%s%s {@%08X}\nbegin\nend;\n' % (re.sub(r' = [^;)]+(?=[;)])', '', h), d, va))
                self.emitted.add(va)
            types = {t['name'].upper() for t in self.type_order.get(u, ())} | {c.upper() for c in cs}
            for s in sigs:
                h, n = self.header(u, s), s['name']
                key = tuple(x[2].text if x[2] else '' for x in s['params'])
                if n.upper() in types or n.lower() in RESERVED or not IDENT.match(n) or (n.upper(), key) in texts:
                    self.log['routine with a taken name left out'] += 1
                    continue
                texts.add((n.upper(), key))
                over = ' overload;' if count[n.upper()] > 1 else ''
                rs.append('%s%s%s // @%08X%s' % (h, over, s['directive'], s['va'], '' if s['sure'] else ' ?'))
                if not s['sure']:
                    self.unsure.append(s['va'])
                self.emitted.add(s['va'])
                impl.append('%s%s {@%08X}\nbegin\nend;\n' % (h, s['directive'], s['va']))
            parts[u] = (cs, rs, impl)
        self.units = sorted(units | {u for u, _ in self.needed} | set(self.fix.variables) | set(self.fix.extra) | set(self.fix.unit_routines) | set(self.fix.home.values()))
        self.unit_order()
        self.units = [u for u in self.units if u not in self.fix.library]
        self.order = [u for u in self.order if u not in self.fix.library]
        self.constants()
        self.out.mkdir(parents=True, exist_ok=True)
        for f in self.out.glob('*.pas'):
            if f.stem not in self.units:
                f.unlink()
        self.write_again = lambda u: self.write_unit(u, *parts.get(u, ([], [], [])), text)
        for u in self.units:
            self.write_again(u)
        (self.out / 'units.json').write_text(json.dumps(self.order), encoding='utf-8')

    def linux_only(self):
        """Methods of the Linux build that the linker of the Windows build dropped: they count as members of the class."""
        have = collections.Counter()
        for e in self.names.values():
            p = e['name'].upper().split('.')
            if len(p) == 3:
                have[p[1], p[2]] += 1
        for s in load(L / 'linux_symbols.json')['symbols']:
            if s['kind'] != 'method' or s.get('type') != 'func' or s.get('cls') not in self.UP or \
                    not IDENT.match(s.get('name') or ''):
                continue
            k = s['cls'], s['name'].upper()
            if have[k]:
                have[k] -= 1
            elif s['addr'] not in self.linked:
                self.names[-s['addr']] = dict(name='%s.%s.%s' % (s['unit'], s['cls'], s['name']), sig=s.get('params') or [],
                                              res=s.get('result'), l=s['addr'])

    def virtual_names(self, cls):
        """Names of the virtual methods that the ancestors and the descendants of a class introduce."""
        if not self.family:
            for (o, _), s in self.intro.items():
                self.family[o].add(s['name'].upper())
        up = {n for c in self.chain(cls) for n in self.family.get(c, ())}
        stock = next((c for c in self.chain(cls) if c in self.stock), 'TObject').upper()
        while stock in self.stock_cls:
            c = self.stock_cls[stock]
            up |= {n for n, (_, d) in c['methods'].items() if re.search(r'virtual|dynamic|override', d)}
            stock = c['parent']
        return up | {n for c in self.C if c in self.family and cls in self.chain(c) for n in self.family[c]}

    def member_order(self, rows, first, ahead=()):
        """Methods in the order of the Linux source; the new virtual methods keep their slot order.

        DCC32 chooses registers at a virtual call by the number of members that the class lists before the method
        (modulo 64); ``ahead`` are static methods that the class lists before all others."""
        early = [r for r in rows[first:] if r[0]['name'].upper() in ahead]
        rows = early + [r for r in rows if not any(r is x for x in early)]
        lead = [r for r in rows if r[0]['name'].upper() in ahead and not r[1].startswith(' virtual')]
        rows = rows[len(lead):]
        place, last = {}, 0
        for va in sorted((r[2] for r in rows if r[2] and r[2] > 0)):
            last = self.names.get(va, {}).get('l') or last
            place[va] = last
        key = [place.get(r[2], -r[2] if r[2] and r[2] < 0 else None) for r in rows]
        slots, best = [k for k in range(first) if key[k]], {}
        for k in slots:  # longest increasing run of the virtual methods: only these take their place among the others
            p = max((best[j] for j in best if key[j] < key[k]), key=len, default=())
            best[k] = p + (k,)
        anchors = set(max(best.values(), key=len, default=()))
        others = sorted(range(first, len(rows)), key=lambda k: (key[k] or 0, k))
        out = []
        for k in range(first):
            while k in anchors and others and (key[others[0]] or 0) < key[k]:
                out.append(rows[others.pop(0)])
            out.append(rows[k])
        return sorted(lead, key=lambda r: ahead.index(r[0]['name'].upper())) + out + [rows[k] for k in others]

    def unit_order(self):
        """Topological order; class references that would close a cycle fall back to TObject."""
        up = collections.defaultdict(set)
        for u, xs in self.fix.extra.items():
            for n, x in xs.items():
                self.raw(u, x[2])
        for u, xs in self.fix.variables.items():
            for x in xs:
                self.raw(u, x[1])
        self.strong |= {(u, v) for u, vs in self.fix.uses.items() for v in vs}
        for a, b in self.strong:
            if a != b:
                up[a].add(b)

        # a class in a method signature of the Linux build proves that the unit uses the other unit in its interface
        proved, order = collections.Counter(), collections.defaultdict(set)
        for s in load(L / 'linux_symbols.json')['symbols']:
            if s.get('cls') and s.get('unit') and (s.get('params') or s.get('result')):
                types, res = s.get('params') or [], s.get('result')
                if any('crc' in t for t in types):
                    types, res = self.crc.get(s['addr'], ([], res))
                a = self.unit_name(s['unit'])
                for t in list(types) + [res or '']:
                    b = self.home.get(self.UP.get(t, ''))
                    if b and b != a and a in self.units:
                        proved[a, b] += 1

        def reach(a, b):
            todo, seen = [a], set()
            while todo:
                x = todo.pop()
                if x == b:
                    return True
                if x not in seen:
                    seen.add(x)
                    todo += up[x] | order[x]
            return False
        for (a, b), n in sorted(proved.items(), key=lambda x: (-x[1], x[0])):
            if reach(b, a):
                self.log['proved unit use in a cycle'] += 1
            else:
                order[a].add(b)
        self.allowed = set()
        # the project owns the other objects; the ones that refer back to it hold it as TObject
        for (a, b), n in sorted(self.weak.items(), key=lambda x: (x[0] not in self.wanted, x[0] not in proved, x[0][1] == 'XProject',
                                                                  x[0][0] != 'XProject', -x[1], x[0])):
            if a != b and not reach(b, a):
                up[a].add(b)
                self.allowed.add((a, b))
        self.up, self.order, state = up, [], {}

        def visit(u, path):
            if state.get(u) == 1:
                raise SystemExit('unit cycle: ' + ' -> '.join(path + (u,)))
            if u in state:
                return
            state[u] = 1
            for v in sorted(up[u]):
                visit(v, path + (u,))
            state[u] = 2
            self.order.append(u)
        for u in self.units:
            visit(u, ())
        self.log['class references replaced by TObject (unit cycle)'] = sum(
            n for k, n in self.weak.items() if k not in self.allowed and k[0] != k[1])

    def string_at(self, cell):
        a = self.img.d(cell)
        return self.img.bytes(a, self.img.d(a - 4)).decode('latin1') if a else ''

    def constants(self):
        """Typed constants (tools/editor_const.py) as variables: string tables, and those with a type in port/game."""
        path, self.variables = L / 'names/const.json', collections.defaultdict(list)
        fixed = {v for rows in self.fix.variables.values() for _, _, v in rows}
        for u, rows in self.fix.variables.items():
            self.variables[u] += [(n, self.raw(u, t), va) for n, t, va in rows]
        enums = {tuple(v.upper() for v in t['values']): t for t in self.elf.types.values() if t.get('values')}
        for up, rows in (load(path) if path.exists() else {}).items():
            u = self.unit_name(up)
            src = ROOT / 'port/game' / (u + '.pas')
            typed = {m[1].upper(): (m[1], m[2]) for m in re.finditer(
                r'(?m)^ +(\w+): *(\w+) *=', src.read_text(encoding='latin1') if src.exists() else '')}
            for name, va, size, kind in rows:
                if va in fixed or u not in self.units:
                    continue
                if kind == 's':
                    texts = tuple(self.string_at(va + 4 * k).upper() for k in range(size // 4))
                    e = enums.get(texts)
                    where = e and self.unit_name(e['unit'])
                    if len(texts) == 1:
                        t = 'string'
                    elif e and (where == u or where in self.up[u]) and (where, e['key']) in self.needed:
                        t = 'array[%s] of string' % e['name']
                    else:
                        t = 'array[0..%d] of string' % (len(texts) - 1)
                    case = self.case(name)
                    if name.startswith('CT') and 'T' + name[2:] in self.elf.by_name:
                        case = 'ct' + self.elf.by_name['T' + name[2:]][0]['name'][1:]
                    elif re.match('[CV][A-Z]', name):
                        case = name[0].lower() + self.case(name[1:])
                    self.variables[u].append((typed.get(name, (case,))[0], t, va))
                elif name in typed:
                    r = self.text_ref(typed[name][1], u)
                    if r and r.size == size and (r.unit in (None, u) or r.unit in self.up[u]):
                        self.variables[u].append((typed[name][0], r.text, va))
        for u, vs in self.variables.items():  # a constant never hides a routine or a type of its unit
            taken = {self.names[a]['name'].split('.')[-1].upper() for a in self.routines.get(u, ()) if a in self.names}
            self.variables[u] = [v for v in vs if v[0].upper() not in taken]

    def final(self, unit, lines):
        def pick(m):
            return m[2] if (unit, m[1]) in self.allowed or (unit, m[1]) in self.strong else m[3]
        return [re.sub(r'\x01([^|]*)\|([^|]*)\|([^\x02]*)\x02', pick, x) for x in lines]

    def opengl(self):
        """(types, constants, headers, imports) of the OpenGL routines that editor.exe imports, as the port declares them."""
        import pefile
        pe = pefile.PE(str(L / 'editor.exe'), fast_load=True)
        pe.parse_data_directories([pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
        dll = {x.name.decode(): d.dll.decode() for d in pe.DIRECTORY_ENTRY_IMPORT if d.dll.lower() == b'opengl32.dll'
               for x in d.imports if x.name}
        src = (ROOT / 'port/game/OSWOpenGL.pas').read_text(encoding='latin1')
        types = re.findall(r'(?m)^  (GL\w+ = \w+; +PGL\w+ = \^GL\w+;)', src)
        types = ['  ' + x for x in types if re.search(r'= (?:Cardinal|ByteBool|ShortInt|SmallInt|Integer|Byte|Word|Single|Double);', x)]
        consts = re.findall(r'(?m)^  GL_\w+ = (?:\$[0-9A-Fa-f]+|\d+);', src)
        consts = list({x.split(' =')[0].upper(): x for x in consts}.values())
        heads = [h.replace('PGLvoid', 'Pointer') for h, n in re.findall(
            r'(?m)^((?:procedure|function) (\w+)[^\n]*; stdcall;) external opengl32;', src) if n in dll]
        return types, consts, heads, [h + " external 'opengl32.dll';\n" for h in heads]

    def write_unit(self, u, cs, rs, impl, text):
        types = self.type_order.get(u, []) + [
            dict(kind=3, name=x[0], text=self.raw(u, x[2])) for n, x in self.fix.extra.get(u, {}).items() if n in self.extra]
        body = ['  %s = class;' % c for c in cs]
        plain = {t['name'] for t in types if t['kind'] == 3 and re.match(r'\w+ = (\(|set of )', t['text'])}
        for t in sorted(types, key=lambda t: {29: 0, 28: 1}.get(t['kind'], 2 if t['name'] in plain else 3)):
            body += ['  ' + t['text']]
        if u == 'OSWVectorTypes':
            body += ['  %s = %s;' % a for a in ALIAS]
            body += ['  PVector = ^TVector;', '  PAffineVector = ^TAffineVector;'] if not any(
                t['name'].upper() == 'PVECTOR' for t in types) else []
        for c in cs:
            body += [''] + text[c][0]
        ims = [x for c in cs for x in text[c][1]] + impl
        stock = [x for x in STOCK_USES if x != u] + sorted(x for x in self.stock_uses[u] if x not in STOCK_USES)
        uses = stock + [v for v in self.order if v in self.up[u] and v != u]
        if 'OSWVectorTypes' in self.units and u != 'OSWVectorTypes' and 'OSWVectorTypes' not in uses and \
                'OSWVectorTypes' in self.order and not self.up.get('OSWVectorTypes'):
            uses.append('OSWVectorTypes')
        lines = ['unit %s;' % u, '', '{ Declarations only, generated by tools/editor_decl.py. }', '',
                 '{$WARNINGS OFF}{$HINTS OFF}', '', 'interface', '', 'uses', ecp.wrap_uses(uses), '']
        gl = self.opengl() if u == 'OSWOpenGL' else ([], [], [], [])
        body, rs, ims = gl[0] + body, rs + gl[2], ims + gl[3]
        consts = gl[1] + ['  %s;' % x for x in self.fix.consts.get(u, ())]
        if consts:
            lines += ['const'] + consts + ['']
        if body:
            lines += ['type'] + self.final(u, body) + ['']
        if self.variables.get(u):
            lines += ['var'] + ['  %s: %s; // @%08X' % x for x in self.variables[u]] + ['']
        lines += self.final(u, rs) + ['', 'implementation', ''] + self.final(u, ims) + ['end.', '']
        data = re.sub(r'(?m)^( *)(function (?:\w+\.)?Friendly(?:Name|Description): string|'
                      r'function (?:\w+\.)?Edit\(\w+: TOSWTextureImage\))', r'\1class \2', '\n'.join(lines))
        data = data.replace('\n', '\r\n').encode('latin1')
        p = self.out / (u + '.pas')
        if not p.exists() or p.read_bytes() != data:  # other carriers may be reading the directory
            p.write_bytes(data)


def recovered_interface(unit, names, fix):
    """Interface of a recovered unit with empty bodies and address markers, or None."""
    src, proof = OUT.parent / unit / (unit + '.pas'), L / 'carrier_proofs' / (unit + '.json')
    if not src.exists() or not proof.exists():
        return None
    text = src.read_text(encoding='latin1')
    m = re.search(r'(?im)^implementation\b', text)
    if not m:
        return None
    vas = collections.defaultdict(list)
    for f in sorted(load(proof)['functions'], key=lambda f: f['compiled_va']):
        va = f.get('editor_va')
        vas[f['symbol'].split('.', 1)[-1].upper()].append(int(va, 16) if isinstance(va, str) else va)
    known = collections.defaultdict(list)
    for va, e in sorted(names.items()):
        u, _, n = e['name'].partition('.')
        if u.upper() == unit.upper():
            known[n.upper()].append(va)
    for n, at in known.items():
        if n not in vas:
            vas[n] = at
        else:  # routines the proof could not place, when the names leave exactly one address for each
            free = [va for va in at if va not in vas[n]]
            if len(free) == vas[n].count(None):
                vas[n] = [va or free.pop(0) for va in vas[n]]
    head = text[:m.start()].rstrip()
    clean = re.sub(r"\{[^}]*\}|//[^\n]*|\(\*.*?\*\)|'[^'\n]*'", lambda x: re.sub(r'[^\n]', ' ', x[0]), head, flags=re.S)
    start = re.search(r'(?im)^interface\b', clean).end()
    routine = re.compile(r'(?i)(?<![=:\w])[ \t]*\b(class\s+)?(procedure|function|constructor|destructor)\s+(\w+)\s*'
                         r'(\([^)]*\))?\s*(:\s*[\w.]+)?\s*;((?:\s*(?:overload|virtual|override|dynamic|abstract|stdcall|cdecl|'
                         r'reintroduce|message\s+\w+)\s*;)*)')
    spans = [(x.start(2), x.end(2), x[1]) for x in re.finditer(
        r'(?is)\b(\w+)\s*=\s*(class\b(?!\s*;)(?!\s+of\b)(?:\s*\([^)]*\))?.*?\bend\s*;)', clean)]
    rows = []
    for x in routine.finditer(clean, start):
        if re.search(r'=\s*$', clean[:x.start(2)]):
            continue
        cls = next((c for a, b, c in spans if a <= x.start() < b), None)
        if 'abstract' not in x[6].lower():
            rows.append((x, cls, ('%s.%s' % (cls, x[3]) if cls else x[3]).upper()))
    count = collections.Counter(k for _, _, k in rows)
    body, used = [], collections.Counter()
    plain = lambda t: re.sub(r'\s|;$', '', t).upper()  # noqa: E731
    given = {(c.upper(), plain(fix.routines[va])): va for c, xs in fix.methods.items() if fix.home.get(c) == unit for va in xs}
    for x, cls, k in rows:
        va = vas[k][used[k]] if len(vas[k]) == count[k] else None
        va = given.get(((cls or '').upper(), plain(head[x.start(2) if not x[1] else x.start(1):x.start(6)])), va)
        used[k] += 1
        ps = re.sub(r'\s+', ' ', re.sub(r'\s*=[^;)]*', '', head[x.start(4):x.end(4)])) if x[4] else ''
        conv = ''.join(' %s;' % c for c in ('stdcall', 'cdecl') if c in x[6].lower())
        body.append('%s%s %s%s%s%s;%s%s\nbegin\nend;\n' % (
            'class ' if x[1] else '', x[2].lower(), cls + '.' if cls else '', x[3], ps,
            ': ' + x[5].lstrip(': ').strip() if x[5] else '', conv, ' {@%08X}' % va if va else ''))
    head = re.sub(r'(?im)^(unit\s+\w+\s*;)', r'\1\n\n{ Interface of the recovered unit with empty bodies, made by '
                  r'tools/editor_decl.py. }\n\n{$WARNINGS OFF}{$HINTS OFF}', head, count=1)
    return head + '\n\nimplementation\n\n' + '\n'.join(body) + '\nend.\n'


def adopt(g, work, never=()):
    """Replaces units by the interfaces of the recovered units as long as everything compiles."""
    # engine and game units are recovered in parts only: their full interface is the generated one
    units = {u: t for u in g.units if u not in never and not u.startswith(('X', 'OSW')) for t in [recovered_interface(u, g.names, g.fix)] if t}
    keep = {u: (work / (u + '.pas')).read_bytes() for u in units}
    for u, t in units.items():
        (work / (u + '.pas')).write_bytes(re.sub(r'\r?\n', '\r\n', t).encode('latin1'))
    refused = {}
    while units:
        code, text = compile_all(work)
        if not code:
            break
        m = next((m for m in re.finditer(r'(?m)(\w+)\.pas\((\d+)\) (?:Error|Fatal): (.*)$', text)), None)
        if not m:
            raise SystemExit(text[-2000:])
        users = re.findall(r'\w+', (work / (m[1] + '.pas')).read_text(encoding='latin1').split('implementation')[0])
        drop = [m[1]] if m[1] in units else [u for u in units if u in users]
        if not drop:
            raise SystemExit(m[0])
        for u in drop:
            refused[u] = '%s(%s): %s' % m.groups()
            (work / (u + '.pas')).write_bytes(keep[u])
            del units[u]
    return sorted(units), refused


def compile_all(out, classes=(), fields=()):
    """Compiles all units into one DLL with a table of the classes and field offsets; returns (exit code, messages)."""
    out = out.resolve()
    order = load(out / 'units.json')
    tmp = L / 'tmp/L/check'
    shutil.rmtree(tmp, ignore_errors=True)
    tmp.mkdir(parents=True)
    # an empty resource file stands in for resources of the stock units that the library directory does not hold
    empty = bytes.fromhex('0000000020000000ffff0000ffff0000') + bytes(16)
    for n in ('Spin.res', 'SPIN.RES'):
        (tmp / n).write_bytes(empty)
    text = ['library All;', 'uses', ecp.wrap_uses(order), 'type', '  TClasses = array[0..%d] of TClass;' % len(classes),
            '  TOffsets = array[0..%d] of Integer;' % len(fields), 'procedure List(var C: TClasses; var F: TOffsets);',
            'begin']
    text += ['  C[%d] := %s.%s;' % (i, u, c) for i, (u, c) in enumerate(classes)]
    text += ['  F[%d] := Integer(%s%s.%s(nil).%s);' % (i, '@@' if m else '@', u, c, f)
             for i, (u, c, f, _, m) in enumerate(fields)]
    text += ['end;', 'exports List;', 'begin', 'end.', '']
    (tmp / 'All.dpr').write_text('\n'.join(text), encoding='latin1')
    r = subprocess.run([str(D71 / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-$O+', '-U%s;%s' % (D71 / 'lib', out),
                        '-R%s;%s' % (tmp, D71 / 'lib'), '-N' + str(tmp), '-E' + str(tmp), 'All.dpr'], cwd=tmp,
                       capture_output=True, text=True, errors='replace')
    return r.returncode, r.stdout


def compile_each(out):
    """Compiles the units one by one in dependency order; returns {unit: its own errors}."""
    out, tmp, bad = out.resolve(), L / 'tmp/L/each', {}
    shutil.rmtree(tmp, ignore_errors=True)
    tmp.mkdir(parents=True)
    for u in load(out / 'units.json'):
        r = subprocess.run([str(D71 / 'bin/DCC32.EXE'), '-Q', '-$O+', '-U%s;%s' % (tmp, D71 / 'lib'), '-N' + str(tmp),
                            str(out / (u + '.pas'))], cwd=tmp, capture_output=True, text=True, errors='replace')
        if r.returncode:
            if 'Could not compile used unit' in r.stdout:
                continue
            bad[u] = [x.split('(', 1)[-1] for x in r.stdout.splitlines() if re.search('Error|Fatal', x)]
    return bad


def check_layout(g, classes, fields, quiet_for=()):
    """Compares InstanceSize, parent and field offsets of the compiled units with the declarations."""
    img = ecp._Rtti(ecp.Image((L / 'tmp/L/check/All.dll').read_bytes()))
    D = ecp.editor_classes(img)
    bad, wrong = [], set()
    for _, c in classes:
        d, e = D.get(c), g.C[c]
        if not d or d['size'] != e['size'] or d['parent'] != e['parent']:
            wrong.add(c)
            bad.append('%s: %s, editor size %s parent %s' % (c, d and (d['size'], d['parent']), e['size'], e['parent']))
    import capstone
    exp = {x.name.decode(): x.address for x in img.img.pe.DIRECTORY_ENTRY_EXPORT.symbols} if hasattr(
        img.img.pe, 'DIRECTORY_ENTRY_EXPORT') else {}
    if not exp:
        img.img.pe.parse_data_directories([0])
        exp = {x.name.decode(): x.address for x in img.img.pe.DIRECTORY_ENTRY_EXPORT.symbols}
    va = img.img.base + exp['List']
    md, value, got = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32), None, {}
    for _, _, mn, op in md.disasm_lite(bytes(img.img.pe.get_memory_mapped_image()[va - img.img.base:]), va):
        m = re.match(r'dword ptr \[edx(?: \+ (0x[0-9a-f]+|\d+))?\], (0x[0-9a-f]+|\d+|e\w\w)$', op)
        r = re.match(r'(eax|ecx), (0x[0-9a-f]+|\d+)$', op)
        if mn == 'mov' and r:
            value = int(r[2], 0)
        elif mn == 'xor' and op in ('eax, eax', 'ecx, ecx'):
            value = 0
        elif mn == 'add' and r and value is not None:
            value += int(r[2], 0)
        elif mn == 'mov' and m and op.startswith('dword ptr [edx'):
            got[int(m[1] or '0', 0) // 4] = value if m[2].startswith('e') else int(m[2], 0)
        elif mn == 'ret':
            break
    miss = 0
    for i, (u, c, f, o, _) in enumerate(fields):
        if got.get(i) != o:
            miss += 1
            if miss < 20:
                bad.append('%s.%s: offset %s, declared %X' % (c, f, got.get(i), o))
    if quiet_for and wrong & quiet_for:
        return wrong & quiet_for
    print('layout: %d classes, %d fields, %d differences' % (len(classes), len(fields), len(bad) + max(miss - 19, 0)))
    print('\n'.join(bad[:40]))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--out', default=str(OUT))
    ap.add_argument('--check', action='store_true', help='generate and check, but do not write to --out')
    a = ap.parse_args()
    work = L / 'tmp/L/gen'
    g = Generator(work)
    g.run()
    print(json.dumps(dict(units=len(g.units), classes=len(g.home), types=sum(map(len, g.type_order.values())),
                          routines=len(g.emitted), unsure=len(g.unsure), notes=dict(g.log)), indent=1))
    code, text = compile_all(work)
    if code:
        for u, x in compile_each(work).items():
            print(u, *x[:12], sep='\n   ')
        raise SystemExit('compile: exit %d\n%s' % (code, '\n'.join(
            [x for x in text.splitlines() if re.search(r'Error|Fatal', x)][:30])))
    never = {}
    while True:
        adopted, refused = adopt(g, work, never)
        names = {u: (work / (u + '.pas')).read_text(encoding='latin1').upper() for u in adopted}
        classes = [(u, c) for u, c in sorted((g.home[c], c) for c in g.home)
                   if u not in g.fix.library and (u not in names or re.search(r'\b%s\s*=\s*CLASS' % c.upper(), names[u]))]
        fields = [(g.home[c], c, n, o, (r.kind == 'method' or r.text.endswith(('Proc', 'WndMethod'))) and
                   r.text not in ('TMethod', 'TFarProc'))
                  for c in sorted(g.home) if g.home[c] not in {*adopted, *g.fix.library} for o, (n, r) in sorted(g.field_names[c].items())]
        code, text = compile_all(work, classes, fields)
        if code:
            raise SystemExit(text[-3000:])
        wrong = check_layout(g, classes, fields, {c for u, c in classes if u in adopted})
        if not wrong:
            break
        for c in wrong:  # not finished yet: InstanceSize or parent differs; the generated unit comes back
            never[g.home[c]] = 'the layout of %s differs' % c
            g.write_again(g.home[c])
    print('unit cycles:', *('%s->%s:%d' % (*k, n) for k, n in sorted(g.weak.items(), key=lambda x: -x[1])
                            if k not in g.allowed and k[0] != k[1]))
    print('interfaces of recovered units:', *adopted)
    for u, why in sorted({**refused, **never}.items()):
        print('  not used:', u, why)
    if a.check:
        return
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    for f in out.glob('*.pas'):
        if not (work / f.name).exists():
            f.unlink()
    for f in work.iterdir():
        t = out / f.name
        if not t.exists() or t.read_bytes() != f.read_bytes():
            t.write_bytes(f.read_bytes())


if __name__ == '__main__':
    main()
