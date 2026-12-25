"""Own the linker/compiler 'glue' bytes of editor.exe CODE by rule (no compiled build per row).

Kinds (rows in .local/ed2/carrier_proofs/glue/*.json, ledger data-row format with `rule` + `rule_inputs`):

  inittable  Delphi 7 program InitTable (SysInit TPackageInfoTable) at 0xA246A0:
             header  dd UnitCount, dd @Entries     UnitCount = number of PACKAGEINFO units, @Entries = header+8
             entries dd Unit.Initialization, dd Unit.Finalization   one pair per unit in initialization order;
             the program itself is the last entry and has Initialization = nil.
             Source: recovery-editor/src/_glue/InitTable.txt (ordered unit list + symbol of each proc).
             A pointer is resolved through the ledger only (carrier symbol `Unit.Unit` / `Unit.Finalization`,
             or the Act 1 game procedure `<unit>.Initialization_*` / `.Finalization_*` transferred to the editor);
             an entry is proved when both procs resolve to owned functions of the same unit (or nil by rule).
  resstring  TResStringRec = (Module: PLongint = @HInstance, Identifier: Integer), 8 bytes, Module relocated.
             Source: recovery-editor/src/_glue/resourcestrings.json (placement, identifier, text, declaration).
             Proved when the identifier's text is the editor .rsrc string (recovery-editor/resources/strings.json),
             identifiers are unique, and the module variable is the editor's HInstance: the cell every Act 1
             transferred body binds to the game's HInstance 0x8FD668 (Act 1 linked-resource-descriptors module).
  align      Delphi 7 alignment fill (Act 1 linker-alignment-fill*, literal-pool-zero-fill*, typed*):
             a 1-3 byte gap ending on a 4-byte boundary, between two owned items of declared kind, is
             zero bytes when either neighbour is a literal-pool item (AnsiString literal / read-only constant),
             else the code fill 90 | 8B C0 | 8D 40 00 (code, type info, VMT, interface table, import thunk,
             TResStringRec, InitTable; a proved unit block only as the item behind the gap: it never starts
             with a literal, but may end with one).

    python tools/editor_glue.py generate     # discover from ledger + image, write sources and receipts
    python tools/editor_glue.py verify       # re-derive every row from sources + rules + ledger, then compare
    python tools/editor_glue.py classify     # report on const / unknown / pointer-table catalog items

Inputs: editor.exe (or $COSSACKS_EDITOR_EXE), recovery-editor/accepted.json, recovery-editor/resources/
{strings,PACKAGEINFO}.json, recovery-editor/proofs/act1-transfer-v1.json, decomp/game-g/cossacks.exe (module binding),
.local/ed2/cossacks_idr.map (game procedure names), .local/ed2/catalog.json (unit labels only).
Re-runnable: rerun `generate` after the ledger grows (more neighbours become owned).
"""
import bisect
import collections
import hashlib
import json
import os
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXE = os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe'))
SHA = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
GAME = ROOT / 'decomp/game-g/cossacks.exe'
GAME_SHA = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
GAME_HINSTANCE = 0x8FD668      # Act 1 linked-resource-descriptors-20261128 GAME_MODULE
LEDGER = ROOT / 'recovery-editor/accepted.json'
TRANSFER = ROOT / 'recovery-editor/proofs/act1-transfer-v1.json'
STRINGS = ROOT / 'recovery-editor/resources/strings.json'
PKG = ROOT / 'recovery-editor/resources/PACKAGEINFO.json'
IDR = ROOT / '.local/ed2/cossacks_idr.map'
CATALOG = ROOT / '.local/ed2/catalog.json'
SRC = ROOT / 'recovery-editor/src/_glue'
OUT = ROOT / '.local/ed2/carrier_proofs/glue'
INIT_SRC = SRC / 'InitTable.txt'
RES_SRC = SRC / 'resourcestrings.json'
INIT_TABLE = 0xA246A0
GLUE_PROOFS = 'recovery-editor/proofs/carrier/glue/'
CODE_FILL = {1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}
DECL_ROOTS = ('decomp/reference/delphi7/Source', 'decomp/reference/delphi7-update1', 'recovery-editor/src',
              'decomp/recovered')

RULE_INIT_HEADER = ('d7-inittable-header-v1: dd UnitCount (= number of PACKAGEINFO units), '
                    'dd @Entries (= header + 8, own part)')
RULE_INIT_ENTRY = ('d7-inittable-entry-v1: entry i of the ordered unit list = dd @Unit.Initialization, '
                   'dd @Unit.Finalization; procs resolved by symbol through the ledger; program entry (last) has '
                   'Initialization = nil')
RULE_RES = ('d7-resstringrec-v1: dd @HInstance (module cell bound to game HInstance 0x8FD668 by every Act 1 '
            'transfer), dd Identifier; Identifier text = editor .rsrc string table text')
RULE_ALIGN = ('d7-align-fill-v1: 1-3 byte gap ending on a 4-byte boundary between two owned items; zero bytes if '
              'either neighbour is a literal-pool item (AnsiString literal / read-only constant), else 90 | 8BC0 | 8D4000 (code, type info, VMT, TResStringRec, InitTable)')


def sha(b):
    return hashlib.sha256(b).hexdigest()


def fsha(p):
    return sha(Path(p).read_bytes())


def rel(p):
    return Path(p).resolve().relative_to(ROOT).as_posix()


class PE:
    def __init__(self, data):
        self.b = data
        p = struct.unpack_from('<I', data, 0x3c)[0]
        self.base = struct.unpack_from('<I', data, p + 52)[0]
        n = struct.unpack_from('<H', data, p + 6)[0]
        so = struct.unpack_from('<H', data, p + 20)[0]
        self.secs = []
        for i in range(n):
            name, vs, va, rs, ro = struct.unpack_from('<8sIIII', data, p + 24 + so + i * 40)
            self.secs.append((name.rstrip(b'\0').decode('latin1'), self.base + va, vs, rs, ro))
        rva, size = struct.unpack_from('<II', data, p + 24 + 96 + 5 * 8)
        self.reloc = set()
        o = self.off(self.base + rva)
        end = o + size
        while o < end:
            page, bs = struct.unpack_from('<II', data, o)
            if bs < 8:
                break
            for k in range((bs - 8) // 2):
                e = struct.unpack_from('<H', data, o + 8 + 2 * k)[0]
                if e >> 12 == 3:
                    self.reloc.add(self.base + page + (e & 0xfff))
            o += bs
        code = [s for s in self.secs if s[0] == 'CODE'][0]
        self.cs, self.ce = code[1], code[1] + min(code[2], code[3])

    def off(self, va):
        for name, sva, vs, rs, ro in self.secs:
            if sva <= va < sva + min(vs, rs):
                return ro + va - sva
        raise ValueError(f'{va:#x} has no file storage')

    def raw(self, va, n):
        o = self.off(va)
        return self.b[o:o + n]

    def d(self, va):
        return struct.unpack('<I', self.raw(va, 4))[0]


def load_editor():
    data = Path(EXE).read_bytes()
    if sha(data) != SHA:
        raise SystemExit('editor.exe: unexpected SHA-256')
    return PE(data)


# ---------------------------------------------------------------- ledger
class Ledger:
    """Owned spans of recovery-editor/accepted.json with the neighbour kind used by the alignment rule."""

    def __init__(self, led=None):
        self.sha = fsha(LEDGER) if led is None else None
        led = led or json.loads(LEDGER.read_text(encoding='utf-8'))
        self.funcs = {}
        self.by_name = {}
        self.by_game = {}
        items = []
        for f in led['functions']:
            self.funcs[f['va']] = f
            if f.get('name'):
                self.by_name.setdefault(f['name'], []).append(f['va'])
            if f.get('game_va'):
                self.by_game.setdefault(f['game_va'], []).append(f['va'])
            for s, e in f['ranges']:
                items.append((s, e, 'code', f.get('route')))
        self.own_rows = 0
        for x in led['data']:
            # rows accepted from this tool's own receipts are re-derived, never used as their own inputs
            if x.get('proof_sources') and all(str(s).startswith(GLUE_PROOFS) for s in x['proof_sources']):
                self.own_rows += 1
                continue
            items.append((x['va'], x['va'] + x['size'], data_kind(x), x.get('route')))
        self.items = sorted(items)

    def with_rows(self, rows):
        """Ledger items plus glue rows (kind from the row) -> sorted [(start, end, kind, src)]."""
        extra = [(r['editor_va'], r['editor_va'] + r['size'], glue_kind(r['kind']), 'glue:' + r['kind'])
                 for r in rows]
        return sorted(self.items + extra)


def data_kind(x):
    route, kind = x.get('route'), x.get('kind')
    if route in ('editor-literal-v1', 'act1-transfer-literal-v1'):   # AnsiString literals proved by content
        return 'literal'
    if route == 'editor-carrier-data-v1':
        return {'string': 'literal', 'const': 'literal', 'typeinfo': 'struct', 'vmt': 'struct',
                'interfaces': 'struct', 'import_thunk': 'code'}.get(kind, 'other')
    if route == 'editor-carrier-block-v1':
        return 'block'      # a whole unit: starts with type info, a VMT or code, its last item is not declared
    if route == 'editor-glue-v1':
        return glue_kind(kind)
    return 'other'          # act1 data transfer spans, unit blocks, ...: kind not declared, no fill rule


def glue_kind(kind):
    return {'resstring': 'struct', 'inittable': 'struct', 'align': 'align'}[kind]


def idr_names():
    names = {}
    for line in IDR.read_text(encoding='latin1').splitlines():
        m = re.match(r'\s*0001:([0-9A-F]{8})\s+(\S+)', line)
        if m:
            names[int(m.group(1), 16) + 0x401000] = m.group(2)
    return names


# ---------------------------------------------------------------- InitTable
ROLE = re.compile(r'^(?P<unit>[A-Za-z_][A-Za-z0-9_]*)\.(?P<role>Initialization|Finalization)_[0-9A-F]{8}$')


def resolve_symbol(sym, led, idr):
    """Symbol of InitTable.txt -> (editor_va, unit, role) or raise.

    `nil`                 -> 0
    `carrier:<U>.<U>`     -> ledger function named so (Delphi names a unit's initialization proc after the unit)
    `carrier:<U>.Finalization`
    `game:<GAMEVA>`       -> the ledger function transferred from that Act 1 game procedure, whose game name is
                             `<unit>.Initialization_*` / `<unit>.Finalization_*`"""
    if sym == 'nil':
        return 0, None, None
    kind, _, key = sym.partition(':')
    if kind == 'carrier':
        u, _, p = key.partition('.')
        role = 'Finalization' if p == 'Finalization' else 'Initialization' if p == u else None
        if not role:
            raise ValueError(f'{sym}: not a unit initialization/finalization symbol')
        vas = led.by_name.get(key, [])
        if len(vas) != 1:
            raise LookupError(f'{sym}: {len(vas)} owned functions')
        return vas[0], u, role
    if kind == 'game':
        gva = int(key, 16)
        m = ROLE.match(idr.get(gva, ''))
        if not m:
            raise ValueError(f'{sym}: game procedure is not a unit initialization/finalization')
        vas = led.by_game.get(gva, [])
        if len(vas) != 1:
            raise LookupError(f'{sym}: {len(vas)} owned functions')
        return vas[0], m.group('unit'), m.group('role')
    raise ValueError(f'{sym}: unknown symbol kind')


def symbol_of(va, led, idr):
    if va == 0:
        return 'nil'
    f = led.funcs.get(va)
    if f is None:
        return None
    if f.get('route') == 'act1-transfer-v1' and f.get('game_va'):
        return f'game:{f["game_va"]:08X}'
    if f.get('name'):
        return 'carrier:' + f['name']
    return None


def unit_labels(led, entries):
    """Catalog unit vote per InitTable entry over its own unit segment (labels only; not a rule input).

    A Delphi unit's code ends with its Finalization/Initialization procs, so the segment of entry k runs from the
    nearest end of another entry's procs below its own end up to that end."""
    if not CATALOG.exists():
        return {}
    items = json.loads(CATALOG.read_text(encoding='utf-8'))['items']
    starts = [i['va'] for i in items]

    def end(va):
        f = led.funcs.get(va)
        return va + (f['size'] if f else 1) if va else 0
    ends = [max(end(a), end(b)) for a, b in entries]
    order = sorted(e for e in ends if e)
    out = {}
    for k, e in enumerate(ends):
        if not e:
            continue
        j = bisect.bisect_left(order, e)
        lo = order[j - 1] if j else 0
        votes = collections.Counter()
        for it in items[bisect.bisect_left(starts, lo):bisect.bisect_left(starts, e)]:
            if it.get('unit') and not it['unit'].startswith('_Unit'):
                votes[it['unit']] += it['size']
        if votes:
            out[k] = votes.most_common(1)[0][0]
    return out


def same_unit(units):
    """Units of an entry's two procs agree: equal names, or one is an anonymous Act 1 IDR name (_UnitN)."""
    named = {u.lower() for u in units if not u.startswith('_Unit')}
    anon = {u.lower() for u in units if u.startswith('_Unit')}
    return len(named) <= 1 and (named or len(anon) <= 1)


def discover_inittable(img, led, idr):
    n, tab = img.d(INIT_TABLE), img.d(INIT_TABLE + 4)
    entries = [(img.d(tab + 8 * i), img.d(tab + 8 * i + 4)) for i in range(n)]
    labels = unit_labels(led, entries)
    canon = {u['name'].lower(): u['name'] for u in json.loads(PKG.read_text(encoding='utf-8'))['units']}
    lines = ['# Delphi 7 InitTable of editor.exe (SysInit TPackageInfoTable at 0xA246A0), source for tools/editor_glue.py',
             '# rule: ' + RULE_INIT_HEADER, '# rule: ' + RULE_INIT_ENTRY,
             '# columns: index  unit  initialization-symbol  finalization-symbol',
             '#   carrier:<U>.<U> / carrier:<U>.Finalization = owned carrier body of that name;',
             '#   game:<VA> = owned editor body transferred from Act 1 game proc <unit>.Initialization_/Finalization_ at VA;',
             '#   nil = no procedure; ?<VA> = procedure not owned yet (entry pending; address kept for the next run)',
             '#   unit = carrier unit, else Act 1 game unit, else catalog segment vote (label only)']
    for i, (ini, fin) in enumerate(entries):
        syms, named, anon = [], [], []
        for va in (ini, fin):
            s = symbol_of(va, led, idr)
            if s is None:
                syms.append(f'?{va:08X}')
                continue
            syms.append(s)
            try:
                _, u, _ = resolve_symbol(s, led, idr)
            except (ValueError, LookupError):
                continue
            if u:
                (anon if u.startswith('_Unit') else named).append((not s.startswith('carrier'), u))
        label = (min(named)[1] if named else labels.get(i) or (anon[0][1] if anon else '?'))
        if i == n - 1 and ini == 0:
            label = 'editor'
        label = canon.get(label.lower(), label)
        lines.append(f'{i:4d}  {label}  {syms[0]}  {syms[1]}')
    SRC.mkdir(parents=True, exist_ok=True)
    INIT_SRC.write_text('\n'.join(lines) + '\n', encoding='utf-8', newline='\n')


def derive_inittable(led, idr):
    """InitTable rows from InitTable.txt + PACKAGEINFO + ledger only (no image byte read)."""
    units = []
    for line in INIT_SRC.read_text(encoding='utf-8').splitlines():
        if line.startswith('#') or not line.strip():
            continue
        i, unit, si, sf = line.split()
        if int(i) != len(units):
            raise ValueError('InitTable.txt: unordered index')
        units.append((unit, si, sf))
    pkg = json.loads(PKG.read_text(encoding='utf-8'))['units']
    if len(pkg) != len(units):
        raise ValueError('InitTable.txt: unit count differs from PACKAGEINFO')
    inputs = {'source': rel(INIT_SRC), 'source_sha256': fsha(INIT_SRC), 'packageinfo': rel(PKG),
              'packageinfo_sha256': fsha(PKG), 'ledger_sha256': led.sha}
    rows, pending = [], []
    head = struct.pack('<II', len(units), INIT_TABLE + 8)
    rows.append(dict(kind='inittable', name='InitTable.header', unit='SysInit', editor_va=INIT_TABLE, size=8,
                     expected=head, rule=RULE_INIT_HEADER,
                     rule_inputs=dict(inputs, unit_count=len(units), packageinfo_units=len(pkg)),
                     pointers=[[4, INIT_TABLE + 8, {'kind': 'own_part', 'name': 'InitTable.entries'}]]))
    for k, (unit, si, sf) in enumerate(units):
        va = INIT_TABLE + 8 + 8 * k
        res, why = [], None
        for off, s, role in ((0, si, 'Initialization'), (4, sf, 'Finalization')):
            if s.startswith('?'):
                why = f'{role} procedure {s[1:]} not owned'
                continue
            try:
                t, u, r = resolve_symbol(s, led, idr)
            except (ValueError, LookupError) as e:
                why = str(e)
                continue
            if t and r != role:
                why = f'{s}: role {r}, expected {role}'
                continue
            if t == 0 and not (role == 'Initialization' and k == len(units) - 1):
                why = 'nil procedure outside the program entry'
                continue
            res.append((off, t, u, s, role))
        us = [u for _, t, u, _, _ in res if t]
        if not why and not same_unit(us):
            why = f'initialization and finalization of different units {sorted(us)}'
        if why:
            pending.append(dict(index=k, unit=unit, editor_va=va, reason=why))
            continue
        res.sort()
        rows.append(dict(kind='inittable', name=f'InitTable[{k}].{unit}', unit=unit, editor_va=va, size=8,
                         expected=struct.pack('<II', res[0][1], res[1][1]), rule=RULE_INIT_ENTRY,
                         rule_inputs=dict(inputs, index=k, initialization=si, finalization=sf),
                         pointers=[[off, t, {'kind': 'unit_' + role.lower(), 'symbol': s}]
                                   for off, t, u, s, role in res if t]))
    return rows, pending


# ---------------------------------------------------------------- resourcestrings
def hinstance_cell(img_editor):
    """Editor module cell = the editor address every Act 1 transfer binds to the game's HInstance."""
    game = Path(GAME).read_bytes()
    if sha(game) != GAME_SHA:
        raise SystemExit('game image: unexpected SHA-256')
    G = PE(game)
    rec = json.loads(TRANSFER.read_text(encoding='utf-8'))['receipts']
    to_editor = collections.Counter()
    for eva, r in rec.items():
        gva = int(r['game_va'], 16)
        for off, width, target, ev in r.get('patches', ()):
            if width == 4 and G.d(gva + off) == GAME_HINSTANCE:
                to_editor[int(target, 16)] += 1
    if len(to_editor) != 1:
        raise ValueError(f'game HInstance is bound to {len(to_editor)} editor cells')
    (cell, uses), = to_editor.items()
    return cell, uses


TOKEN = re.compile(r"""\s+|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*|'(?:[^']|'')*'|\#(?:\$[0-9A-Fa-f]+|\d+)|[A-Za-z_][A-Za-z0-9_.]*|.""", re.S)
SECTION_END = {'const', 'type', 'var', 'implementation', 'function', 'procedure', 'begin', 'resourcestring',
               'threadvar', 'end', 'initialization', 'finalization', 'constructor', 'destructor', 'uses', 'class'}
KNOWN = {'slinebreak': '\r\n'}


def pascal_strings(text):
    """resourcestring sections -> [(name, value)]: 'quoted' and #nn parts, '+', sLineBreak and earlier names of the
    same file; an item with any other expression is skipped."""
    toks = [t for t in TOKEN.findall(text) if not (t[:1].isspace() or t[:1] == '{' or t[:2] in ('(*', '//'))]
    out, known = [], dict(KNOWN)
    i = 0
    while i < len(toks):
        if toks[i].lower() != 'resourcestring':
            i += 1
            continue
        i += 1
        while i + 1 < len(toks) and re.match(r'[A-Za-z_]', toks[i]) and toks[i].lower() not in SECTION_END \
                and toks[i + 1] == '=':
            name, i, val, ok = toks[i], i + 2, '', True
            while i < len(toks) and toks[i] != ';':
                t = toks[i]
                if t[0] == "'":
                    val += t[1:-1].replace("''", "'")
                elif t[0] == '#':
                    val += chr(int(t[2:], 16) if t[1] == '$' else int(t[1:]))
                elif t == '+':
                    pass
                elif t.lower() in known:
                    val += known[t.lower()]
                else:
                    ok = False
                i += 1
            i += 1
            if ok:
                out.append((name, val))
                known[name.lower()] = val
    return out


def declaration_index(texts):
    """text -> sorted [(unit, name, path)] over the recovered and reference Pascal sources."""
    idx = collections.defaultdict(set)
    for r in DECL_ROOTS:
        base = ROOT / r
        for dirpath, dirs, files in os.walk(base):
            dirs[:] = [d for d in dirs if d not in ('build', '.git')]
            for fn in files:
                if not fn.lower().endswith('.pas'):
                    continue
                path = Path(dirpath) / fn
                try:
                    text = path.read_bytes().decode('latin1')
                except OSError:
                    continue
                if 'resourcestring' not in text.lower():
                    continue
                for name, val in pascal_strings(text):
                    if val in texts:
                        idx[val].add((path.stem, name, rel(path)))
    return {t: sorted(v, key=lambda x: (len(x[2]), x[2])) for t, v in idx.items()}


def string_text(strings, ident):
    v = strings.get(str(ident))
    if not v:
        return None
    vals = set(v.values())
    return vals.pop() if len(vals) == 1 else None


def free_spans(items, lo, hi):
    out, cur = [], lo
    for s, e, *_ in items:
        if e <= cur:
            continue
        if s >= hi:
            break
        if s > cur:
            out.append((cur, min(s, hi)))
        cur = max(cur, e)
    if cur < hi:
        out.append((cur, hi))
    return out


def discover_resstrings(img, led, module):
    strings = json.loads(STRINGS.read_text(encoding='utf-8'))
    units = {}
    if CATALOG.exists():
        units = {i['va']: i.get('unit') for i in json.loads(CATALOG.read_text(encoding='utf-8'))['items']
                 if i['kind'] == 'resstring'}
    found = []
    for gs, ge in free_spans(led.items, img.cs, img.ce):
        q = (gs + 3) & ~3
        while q + 8 <= ge:
            ident = img.d(q + 4)
            if img.d(q) == module and q in img.reloc and q + 4 not in img.reloc and 0 < ident < 0x10000:
                found.append((q, ident))
                q += 8
            else:
                q += 4
    texts = {string_text(strings, i) for _, i in found} - {None}
    decl = declaration_index(texts)
    rows = []
    for q, ident in found:
        t = string_text(strings, ident)
        cands = decl.get(t, []) if t is not None else []
        u = units.get(q)
        best = [c for c in cands if u and c[0].lower() == u.lower()] or cands
        rows.append({'va': f'{q:08X}', 'ident': ident, 'unit': u, 'text': t,
                     'declaration': ({'unit': best[0][0], 'name': best[0][1], 'path': best[0][2],
                                      'candidates': len(cands)} if best else None)})
    SRC.mkdir(parents=True, exist_ok=True)
    RES_SRC.write_text(json.dumps({
        'schema': 1, 'rule': RULE_RES,
        'note': 'Placement of each editor TResStringRec (va), its resource identifier and text. text must equal '
                'recovery-editor/resources/strings.json; declaration = the resourcestring found in recovered or '
                'reference Pascal sources with the same text (unit label from the catalog preferred).',
        'records': rows}, indent=1, ensure_ascii=False) + '\n', encoding='utf-8', newline='\n')


def derive_resstrings(led, module, uses):
    src = json.loads(RES_SRC.read_text(encoding='utf-8'))
    strings = json.loads(STRINGS.read_text(encoding='utf-8'))
    inputs = {'source': rel(RES_SRC), 'source_sha256': fsha(RES_SRC), 'strings': rel(STRINGS),
              'strings_sha256': fsha(STRINGS), 'module_binding': {'editor_cell': module, 'game_hinstance':
                                                                  GAME_HINSTANCE, 'transfer_bindings': uses,
                                                                  'transfer': rel(TRANSFER)}}
    seen = collections.Counter(r['ident'] for r in src['records'])
    rows, pending = [], []
    for r in src['records']:
        va = int(r['va'], 16)
        t = string_text(strings, r['ident'])
        if t is None or t != r['text']:
            pending.append(dict(editor_va=va, ident=r['ident'], reason='identifier text differs from .rsrc'))
            continue
        if seen[r['ident']] != 1:
            pending.append(dict(editor_va=va, ident=r['ident'], reason='identifier not unique'))
            continue
        d = r.get('declaration') or {}
        rows.append(dict(kind='resstring', name=(f"{d['unit']}.{d['name']}" if d else f"resourcestring#{r['ident']}"),
                         unit=d.get('unit') or r.get('unit'), editor_va=va, size=8,
                         expected=struct.pack('<II', module, r['ident']), rule=RULE_RES,
                         rule_inputs=dict(inputs, ident=r['ident'], text=t, declaration=r.get('declaration')),
                         pointers=[[0, module, {'kind': 'module_variable', 'name': 'SysInit.HInstance',
                                                'game_va': GAME_HINSTANCE}]]))
    return rows, pending


# ---------------------------------------------------------------- alignment
def derive_align(led, base_rows, lo, hi):
    """Alignment gaps from neighbour kinds only (ledger + already derived glue rows)."""
    items = led.with_rows(base_rows)
    ends, starts = {}, {}
    for s, e, k, src in items:
        ends.setdefault(e, (k, src, s))
        starts.setdefault(s, (k, src, e))
    rows, skipped = [], collections.Counter()
    for gs, ge in free_spans(items, lo, hi):
        n = ge - gs
        if n > 3 or ge % 4:
            continue
        p, q = ends.get(gs), starts.get(ge)
        if not p or not q:
            skipped['neighbour not owned'] += n
            continue
        kinds = (p[0], q[0])
        if 'other' in kinds or 'align' in kinds or p[0] == 'block':
            skipped['neighbour kind not declared'] += n
            continue
        zero = 'literal' in kinds
        rows.append(dict(kind='align', name=None, unit=None, editor_va=gs, size=n,
                         expected=bytes(n) if zero else CODE_FILL[n], rule=RULE_ALIGN,
                         rule_inputs={'ledger_sha256': led.sha, 'fill': 'zero' if zero else 'code',
                                      'prev': {'kind': p[0], 'source': p[1], 'va': p[2]},
                                      'next': {'kind': q[0], 'source': q[1], 'va': ge}},
                         pointers=[]))
    return rows, skipped


# ---------------------------------------------------------------- driver
def derive_all(img_bounds, led, idr, module, uses):
    lo, hi = img_bounds
    init_rows, init_pending = derive_inittable(led, idr)
    res_rows, res_pending = derive_resstrings(led, module, uses)
    # a glue row never overlaps the ledger: keep only rows whose span is still free
    taken = [(s, e) for s, e, *_ in led.items]
    tstarts = [s for s, _ in taken]

    def free(r):
        a, b = r['editor_va'], r['editor_va'] + r['size']
        i = bisect.bisect_right(tstarts, a) - 1
        for s, e in taken[max(i, 0):i + 3]:
            if s < b and a < e:
                return False
        return True
    superseded = [r for r in init_rows + res_rows if not free(r)]
    base = [r for r in init_rows + res_rows if free(r)]
    align_rows, align_skipped = derive_align(led, base, lo, hi)
    return {'inittable': [r for r in base if r['kind'] == 'inittable'],
            'resstring': [r for r in base if r['kind'] == 'resstring'], 'align': align_rows}, \
        {'inittable_pending': init_pending, 'resstring_pending': res_pending,
         'superseded': [(r['kind'], r['editor_va']) for r in superseded], 'align_skipped': dict(align_skipped)}


def receipt(kind, rows, sources):
    data = []
    for r in rows:
        x = {k: v for k, v in r.items() if k != 'expected'}
        x['sha256'] = sha(r['expected'])
        x['status'] = 'proved'
        data.append(x)
    return {'schema': 1, 'profile': f'editor-glue-{kind}-v1', 'route': 'editor-glue-v1',
            'prover': 'tools/editor_glue.py verify (rule-derived; no compiled build)', 'editor_sha256': SHA,
            'sources': [{'path': p, 'sha256': fsha(ROOT / p)} for p in sources], 'data': data}


SOURCES = {'inittable': ['recovery-editor/src/_glue/InitTable.txt', 'recovery-editor/resources/PACKAGEINFO.json',
                         'recovery-editor/accepted.json'],
           'resstring': ['recovery-editor/src/_glue/resourcestrings.json', 'recovery-editor/resources/strings.json',
                         'recovery-editor/proofs/act1-transfer-v1.json'],
           'align': ['tools/editor_glue.py', 'recovery-editor/accepted.json']}  # the rule's implementation is the source


def compare(img, rows):
    good, bad = [], []
    for r in rows:
        actual = img.raw(r['editor_va'], r['size'])
        ok = actual == r['expected']
        relocs = sorted(o for o in range(r['size']) if r['editor_va'] + o in img.reloc)
        ok = ok and relocs == sorted(p[0] for p in r['pointers'])
        (good if ok else bad).append(r)
    return good, bad


def generate():
    img = load_editor()
    led = Ledger()
    idr = idr_names()
    module, uses = hinstance_cell(img)
    discover_inittable(img, led, idr)
    discover_resstrings(img, led, module)
    derived, info = derive_all((img.cs, img.ce), led, idr, module, uses)
    OUT.mkdir(parents=True, exist_ok=True)
    report = {'module_cell': f'{module:08X}', 'module_bindings': uses, **{k: v for k, v in info.items()
                                                                          if k != 'inittable_pending'}}
    report['inittable_pending'] = len(info['inittable_pending'])
    for kind, rows in derived.items():
        good, bad = compare(img, rows)
        if kind == 'align':      # a gap whose native bytes differ from the rule stays unowned (not claimed)
            report['align_native_mismatch'] = {'gaps': len(bad), 'bytes': sum(r['size'] for r in bad),
                                               'examples': [f"{r['editor_va']:08X}" for r in bad[:10]]}
            rows = good
        elif bad:
            raise SystemExit(f'{kind}: {len(bad)} derived rows differ from the image, e.g. '
                             f'{bad[0]["editor_va"]:#x}')
        (OUT / f'{kind}.json').write_text(json.dumps(receipt(kind, rows, SOURCES[kind]), indent=None,
                                                     separators=(',', ':')) + '\n', encoding='utf-8', newline='\n')
        report[kind] = {'rows': len(rows), 'bytes': sum(r['size'] for r in rows)}
    (OUT / 'pending.txt').write_text(json.dumps(info['inittable_pending'] + info['resstring_pending'], indent=1)
                                     + '\n', encoding='utf-8', newline='\n')
    print(json.dumps(report, indent=1))


def underivable(led):
    """[(kind, editor_va)] of the glue rows of a ledger that do not follow from that same ledger. A row is derived from
    the ledger before it; a neighbour that changed its owner since (a literal now held by a carrier's `tail` row, whose
    kind the rule does not know) takes the ground from it."""
    img = load_editor()   # bounds only
    module, uses = hinstance_cell(img)
    derived, _ = derive_all((img.cs, img.ce), Ledger(led), idr_names(), module, uses)
    have = {(k, r['editor_va'], r['size']) for k, rows in derived.items() for r in rows}
    return {(x['kind'], x['va']) for x in led['data'] if x.get('proof_sources') and
            all(str(s).startswith(GLUE_PROOFS) for s in x['proof_sources']) and (x['kind'], x['va'], x['size']) not in have}


def verify_rows():
    """Re-derive every glue row from sources + rules + ledger (no image read), then compare with the image and
    with the receipts. Returns {'glue/<kind>.json#<i>': {'result': 'pass'|'fail', ...}}."""
    led = Ledger()
    idr = idr_names()
    img = load_editor()   # bounds and relocations; bytes are only compared after derivation
    module, uses = hinstance_cell(img)
    derived, info = derive_all((img.cs, img.ce), led, idr, module, uses)
    out = {}
    for kind, rows in derived.items():
        path = OUT / f'{kind}.json'
        if not path.exists():
            continue
        claimed = json.loads(path.read_text(encoding='utf-8'))['data']
        by_va = {r['editor_va']: r for r in rows}
        good, _ = compare(img, rows)
        ok_va = {r['editor_va'] for r in good}
        for i, c in enumerate(claimed):
            r = by_va.get(c['editor_va'])
            key = f'glue/{kind}.json#{i}'
            if r is None:
                out[key] = {'result': 'fail', 'why': 'not derivable from sources+rules+ledger (now)'}
            elif r['size'] != c['size'] or sha(r['expected']) != c['sha256']:
                out[key] = {'result': 'fail', 'why': 'derived bytes differ from receipt'}
            elif c['editor_va'] not in ok_va:
                out[key] = {'result': 'fail', 'why': 'derived bytes or relocations differ from editor.exe'}
            else:
                out[key] = {'result': 'pass', 'bytes': c['size']}
    return out, info


def verify():
    out, info = verify_rows()
    st = collections.Counter()
    for k, v in out.items():
        kind = k.split('/')[1].split('.')[0]
        st[(kind, v['result'])] += v.get('bytes', 0) if v['result'] == 'pass' else 1
    summary = {f'{k}:{r}': n for (k, r), n in sorted(st.items())}
    (OUT / 'verify.out').write_text(json.dumps({'summary': summary, 'rows': out}, indent=0) + '\n',
                                    encoding='utf-8', newline='\n')
    print(json.dumps(summary, indent=1))
    fails = [k for k, v in out.items() if v['result'] != 'pass']
    if fails:
        print('fail:', fails[:10])
        sys.exit(1)


def classify():
    """Report on catalog const / unknown / pointer-table items that are still unowned (no rule applied)."""
    img = load_editor()
    led = Ledger()
    cat = json.loads(CATALOG.read_text(encoding='utf-8'))['items']
    glue = []
    for kind in ('inittable', 'resstring', 'align'):
        if (OUT / f'{kind}.json').exists():
            glue += [(r['editor_va'], r['editor_va'] + r['size'])
                     for r in json.loads((OUT / f'{kind}.json').read_text(encoding='utf-8'))['data']]
    taken = sorted([(s, e) for s, e, *_ in led.items] + glue)
    ts = [s for s, _ in taken]

    def unowned(a, n):
        i = bisect.bisect_right(ts, a) - 1
        return not any(s < a + n and a < e for s, e in taken[max(i, 0):i + 3])
    funcs = set(led.funcs)
    rep = collections.defaultdict(collections.Counter)
    for it in cat:
        if it['kind'] not in ('const', 'unknown', 'table') or not unowned(it['va'], it['size']):
            continue
        if it['kind'] == 'table':
            ptr = [img.d(it['va'] + o) for o in range(0, it['size'], 4)]
            sub = 'table:' + ('all-targets-owned-functions' if all(p in funcs for p in ptr) else 'targets-not-owned')
        else:
            sub = it['kind'] + ':' + (it.get('evidence') or ['?'])[0]
        rep[sub]['items'] += 1
        rep[sub]['bytes'] += it['size']
    print(json.dumps(rep, indent=1))


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'verify'
    {'generate': generate, 'verify': verify, 'classify': classify}[cmd]()
