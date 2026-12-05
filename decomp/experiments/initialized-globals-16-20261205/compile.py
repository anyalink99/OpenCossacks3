"""Compile InitializedGlobals16.pas (batch 16, a versioned copy of batch 4) with the pinned Delphi 7 compiler and read every object from the DLL.

The witness library (generated here, a probe, not source) uses the unit and exports one table of
(Addr, SizeOf) per selected object and one of the addresses of every pointer target symbol. Nothing is
executed: sections, relocations and bytes are read from the PE file. For each object:
  * SizeOf equals the selected type size, the 0-3 bytes after it up to the extent are the compiler's
    4-byte alignment fill (zero in the DLL);
  * a pointer cell is relocated in the DLL and holds exactly the address of the named symbol; the
    emitted dword is the native VA bound to that symbol (G<VA> -> VA; companion dep_<V> -> V through the
    accepted layer's targets.json); every other byte is copied from the DLL and is not relocated.
  * batch 4: a resourcestring cell holds @Unit.SName in the DLL, the compiled TResStringRec there has a relocated
    module pointer and the identifier of a DLL string resource whose text equals the native descriptor's text;
    the emitted dword is that owned native descriptor (an edited name binds to the selected descriptor of its
    text, only if that text is unique in the selection).
Returns the candidate bytes per object (compiled values, native addresses).
"""
import collections
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import tempfile
from pathlib import Path

import pefile

HERE = Path(__file__).resolve().parent
UNIT = 'InitializedGlobals16'


def named(text):
    """A declared (companion) type name rather than a scalar or an inline array type."""
    return bool(re.fullmatch(r'\w+', text)) and text not in ('Integer', 'LongInt', 'Cardinal', 'LongWord', 'DWORD', 'Single',
        'Double', 'Byte', 'ShortInt', 'Word', 'SmallInt', 'Boolean', 'Int64', 'Extended', 'Pointer', 'CodePointer',
        'AnsiString')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def require(test, reason):
    if not test:
        raise ValueError(reason)


def witness(rows, targets, refs, checks=()):
    slots = ',\n'.join(f'    (Addr: @{r["name"]}; Extent: SizeOf({r["name"]}))' for r in rows)
    accepted = [f'{r["accepted_initializer"]["unit"]}.{r["accepted_initializer"]["identifier"]}' for r in checks]
    cks = ',\n'.join(f'    (Addr: @{a}; Extent: SizeOf({a}))' for a in accepted) or '    (Addr: nil; Extent: 0)'
    tgts = ',\n'.join(f'    {refs[t]}' for t in targets) or '    nil'
    units = sorted({t.split('.')[0] for t in targets + accepted if '.' in t}, key=str.lower)
    uses = ', '.join([UNIT] + units)
    return f"""library InitializedGlobals16Witness;
{{ Probe: exports Addr/SizeOf of the objects of {UNIT} and the addresses of their pointer targets. }}
uses {uses};
type TSlot = packed record Addr: Pointer; Extent: Cardinal; end;
const
  Slots: array[0..{len(rows) - 1}] of TSlot = (
{slots});
  Targets: array[0..{max(len(targets), 1) - 1}] of Pointer = (
{tgts});
  Checks: array[0..{max(len(accepted), 1) - 1}] of TSlot = (
{cks});
function GetSlots: Pointer; begin Result := @Slots; end;
function GetTargets: Pointer; begin Result := @Targets; end;
function GetChecks: Pointer; begin Result := @Checks; end;
exports GetSlots, GetTargets, GetChecks;
begin
end.
"""


def string_table(pe):
    """{identifier: text} of the RT_STRING resources of a PE (as discover.string_table)."""
    out = {}
    if not hasattr(pe, 'DIRECTORY_ENTRY_RESOURCE'):
        return out
    for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        if t.id != 6:
            continue
        for blk in t.directory.entries:
            for lang in blk.directory.entries:
                d = pe.get_data(lang.data.struct.OffsetToData, lang.data.struct.Size)
                p = 0
                for i in range(16):
                    n, = struct.unpack_from('<H', d, p)
                    p += 2
                    out[(blk.id - 1) * 16 + i] = d[p:p + 2 * n].decode('utf-16-le')
                    p += 2 * n
    return out


def compile_unit(root, unit_text, selection, workdir=None):
    """-> (rows with compiled bytes, compiler record).  `unit_text`: bytes of InitializedGlobals.pas."""
    rec = root / 'decomp/recovered'
    compiler = rec / 'tools/Delphi7/bin/DCC32.EXE'
    pinned = json.loads((rec / 'project-manifest/layers/base-pascal.json').read_bytes())['compiler_sha256']
    require(sha(compiler.read_bytes()) == pinned, 'Delphi compiler changed')
    rows = selection['rows']
    uses = selection['uses']
    for r in rows:
        if r['type_source'].startswith('companion') and named(r['type']):
            require(uses.get(r['companion']['unit']) == r['companion']['source'], 'Companion type unit not pinned')
    refs = {c['symbol']: c['ref'] for r in rows for c in r['cells'] if c.get('binding') != 'literal'}
    targets = sorted(refs)
    checks = [r for r in rows if r.get('accepted_initializer')]
    with tempfile.TemporaryDirectory(dir=workdir or os.environ.get('C3_TMP') or (root / '.local'), prefix='initglob16-') as tmp:
        stage = Path(tmp)
        (stage / (UNIT + '.pas')).write_bytes(unit_text)
        for unit, src in selection.get('support', uses).items():
            shutil.copyfile(rec / src, stage / Path(src).name)
        (stage / 'InitializedGlobals16Witness.dpr').write_bytes(witness(rows, targets, refs, checks).encode('latin1'))
        proc = subprocess.run([str(compiler), '-B', '-Q', '-GD', '-U' + str(rec / 'tools/Delphi7/lib'),
                               'InitializedGlobals16Witness.dpr'], cwd=stage, capture_output=True)
        log = proc.stdout.decode('latin1', errors='replace')
        require(proc.returncode == 0, 'dcc32 failed:\n' + log[-3000:])
        dll = (stage / 'InitializedGlobals16Witness.dll').read_bytes()
        mp = (stage / 'InitializedGlobals16Witness.map').read_text(encoding='latin1')
    pe = pefile.PE(data=dll)
    ib = pe.OPTIONAL_HEADER.ImageBase
    relocs = {ib + e.rva for d in pe.DIRECTORY_ENTRY_BASERELOC for e in d.entries if e.type == 3}
    exports = {e.name.decode(): e.address for e in pe.DIRECTORY_ENTRY_EXPORT.symbols}

    def table(name):
        stub = pe.get_data(exports[name], 6)
        require(stub[0] == 0xB8 and stub[5] == 0xC3, 'Unexpected witness getter')
        return struct.unpack_from('<I', stub, 1)[0]

    def get(va, n):
        return pe.get_data(va - ib, n)
    data, = [s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA']
    dlo, dhi = ib + data.VirtualAddress, ib + data.VirtualAddress + data.SizeOfRawData
    ts = table('GetTargets')
    taddr = {t: struct.unpack('<I', get(ts + 4 * i, 4))[0] for i, t in enumerate(targets)}
    by_content = collections.defaultdict(set)  # literal content -> native addresses of the selection
    by_text = collections.defaultdict(set)  # batch 4: resource text -> native descriptor addresses of the selection
    for r in rows:
        for c in r['cells']:
            if c.get('binding') == 'resstr':
                by_text[c['resstr']['text']].add(c['target'])
    dll_strings = string_table(pe)
    for r in rows:
        for c in r['cells']:
            if c.get('binding') == 'literal':
                by_content[c['literal']['native_hex']].add(c['target'])
    sl = table('GetSlots')
    out = []
    for i, r in enumerate(rows):
        addr, ext = struct.unpack('<II', get(sl + 8 * i, 8))
        require(ext == r['type_size'], f'{r["name"]}: SizeOf {ext} differs from {r["type"]} ({r["type_size"]})')
        require(dlo <= addr and addr + r['size'] <= dhi and addr % 4 == 0, r['name'] + ': not a DATA typed constant')
        raw = bytearray(get(addr, r['size']))
        fill = {0: b'', 1: bytes.fromhex('90'), 2: bytes.fromhex('8bc0'), 3: bytes.fromhex('8d4000')}[r['fill']]
        require(r['fill'] == -ext % 4 or r['fill'] == 0, r['name'] + ': extent is not SizeOf plus alignment')
        require(bytes(raw[ext:]) == fill, f"{r['name']}: DLL alignment fill differs ({addr:#x}: {get(addr, r['size']).hex()})")
        cells = {c['at'] - r['va']: c for c in r['cells']}
        for k in range(r['size']):
            if addr + k in relocs:
                require(k in cells, f'{r["name"]}+{k}: relocation outside a pointer cell')
        for k, c in cells.items():
            require(addr + k in relocs, f'{r["name"]}+{k}: pointer cell not relocated')
            value, = struct.unpack_from('<I', raw, k)
            if c.get('binding') == 'literal':
                # content binding: the compiled AnsiString literal (refcount -1, length, chars, NUL) equals an owned
                # native literal of the selection; the cell then holds that literal's native address
                n, = struct.unpack('<I', get(value - 4, 4))
                compiled_lit = get(value - 8, n + 9).hex()
                if compiled_lit == c['literal']['native_hex']:
                    target = c['target']  # the cell's own native literal
                else:  # an edited constant: another owned literal of the selection, only if its content is unique
                    require(len(by_content.get(compiled_lit, ())) == 1,
                            f'{r["name"]}+{k}: compiled literal equals no unique owned native literal')
                    target, = by_content[compiled_lit]
                raw[k:k + 4] = struct.pack('<I', target)
                continue
            if c.get('binding') == 'resstr':
                # content binding: the compiled TResStringRec at the cell (relocated module pointer, identifier of a
                # string resource of the DLL) names the same text as the owned native descriptor of the cell
                require(value in taddr.values(), f'{r["name"]}+{k}: cell holds no pointer target of the witness')
                require(value in relocs and value + 4 not in relocs, f'{r["name"]}+{k}: not a resourcestring descriptor')
                ident, = struct.unpack('<I', get(value + 4, 4))
                text = dll_strings.get(ident)
                require(text is not None, f'{r["name"]}+{k}: identifier {ident} is no string resource of the DLL')
                # batch 16: descriptors are matched by their compiled symbol first (repeated texts such as 'OK' =
                # SOKButton / SMsgDlgOK cannot be told apart by text)
                same = sorted({c2['target'] for r2 in rows for c2 in r2['cells'] if c2.get('binding') == 'resstr'
                               and taddr.get(c2['symbol']) == value and c2['resstr']['text'] == text})
                if text == c['resstr']['text'] and value == taddr[c['symbol']]:
                    target = c['target']
                elif len(same) == 1:  # an edited constant naming another selected descriptor
                    target, = same
                else:  # an edited constant: another owned descriptor of the selection, only if its text is unique
                    require(len(by_text.get(text, ())) == 1,
                            f'{r["name"]}+{k}: compiled resourcestring text equals no unique owned descriptor')
                    target, = by_text[text]
                raw[k:k + 4] = struct.pack('<I', target)
                continue
            require(value == taddr[c['symbol']], f'{r["name"]}+{k}: cell does not hold @{c["symbol"]}')
            raw[k:k + 4] = struct.pack('<I', c['target'])
        out.append(dict(name=r['name'], va=r['va'], size=r['size'], compiled_va=addr, bytes=bytes(raw)))
    ck = table('GetChecks')
    agree, differ = [], []
    by_name = {o['name']: o for o in out}
    for i, r in enumerate(checks):
        addr, ext = struct.unpack('<II', get(ck + 8 * i, 8))
        a = r['accepted_initializer']
        mine = by_name[r['name']]['bytes'][:r['type_size']]
        theirs = get(addr, ext) if not any(addr + k in relocs for k in range(ext)) else None
        (agree if theirs == mine else differ).append(dict(name=r['name'], declaration=f"{a['unit']}.{a['identifier']}",
                                                          expression=a['expression'],
                                                          accepted_hex=theirs.hex() if theirs is not None else 'relocated'))
    # the companion symbols are those of the accepted layers: their unit sources are pinned by path and hash
    # only deterministic facts: the DLL carries a link timestamp and the log a duration, so neither is frozen
    record = dict(compiler_sha256=pinned, targets=len(targets),
                  accepted_initializers=dict(agree=[x['name'] for x in agree], differ=differ))
    return out, record


def check_bindings(root, rows, comp_bindings, uses=None, batch1=None, code=None, bound=None, mapb=None):
    """Every companion pointer target is bound to its VA by an accepted targets.json entry; every batch-1
    target (InitializedGlobals.G<VA>) is an object of the installed batch-1 proof at that VA."""
    for r in rows:
        for c in r['cells']:
            s = c['symbol']
            if c.get('binding') in ('literal', 'resstr'):
                continue  # checked by the compile (content) and verify.evidence (ownership)
            if c.get('binding') == 'map':
                m = (mapb or {}).get(c['target'])
                require(m is not None and any((e[0], e[1]) == tuple(s.split('.')) and (uses is None or uses.get(e[0]) == e[2])
                                              for e in m['entries']), 'MAP-bound pointer target not bound: ' + s)
                continue
            if re.fullmatch(r'G[0-9A-F]{8}', s):
                require(int(s[1:], 16) == c['target'], 'In-unit pointer target differs')
                continue
            unit, ident = s.split('.')
            if unit == 'InitializedGlobals':
                require(batch1 is not None and batch1.get(c['target']) == ident and int(ident[1:], 16) == c['target'],
                        'Batch-1 pointer target not bound: ' + s)
                continue
            if code and c['target'] in code and (unit, ident) == code[c['target']][:2]:
                require(uses is None or uses.get(unit) == code[c['target']][2], 'Code entry unit not pinned: ' + s)
                continue
            if bound and c['target'] in bound and (unit, ident) == bound[c['target']][:2]:
                require(uses is None or uses.get(unit) == bound[c['target']][2], 'Bound variable unit not pinned: ' + s)
                continue
            require(any(u == unit and i == ident and (uses is None or p == uses.get(unit))
                        for u, i, p, _ in comp_bindings.get(c['target'], ())),
                    'Unbound companion pointer target ' + s)
