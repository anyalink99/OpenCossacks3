"""Fresh Pascal/MAP/CFG/link proof for game routines written from shape templates.

Each unit holds one `sub_<VA>` body (a plain routine, or a method of a borrowed class
view whose fields sit at the native offsets) plus `dep_<VA>` stubs that stand for native
call targets (plain routines, static methods of the view, or a parent constructor). RTL calls bind by their unique IDR name (`system.@LStrAsg`), and the
finally runtime by its pinned address. Every body is compiled fresh and proved by the
strict `prove_body` and exact replay; a template is only a way to write the source.

Round 30: a variable of another unit is declared in a companion unit GC<key> and read through
an imported-data cell ({$G+}); `cell_bindings` binds the compiled cell to the native cell.
Round 31: x87 constants; `float_bindings` binds a compiled Single/Double/Extended constant to the
native constant of the same instruction when both sit in a code section with identical bytes.
"""
import importlib.util, json, re, shutil, sys, tempfile
from pathlib import Path
if sys.flags.optimize:
    raise RuntimeError('Enabled assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
spec = importlib.util.spec_from_file_location('_game_templateDigests_base65', D / 'experiments/script-object-api-65/build.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import image_bytes, sha, decode, replay_link, relocation_types
from graph_link import code_symbols
import d7_frames_bounds as frames
UNIT = 'pascal-game-template-bodies-Digests-20261125'
MODULE = 'game-template-bodies-Digests-20261125'
ENTRY, IMAGE = 'GameTemplateBodiesDigests.dpr', 'GameTemplateBodiesDigests.dll'
FINALLY = 0x404D1C
ENC = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
read = lambda name: json.loads((EXP / name).read_bytes())


def link_proof(q):
    if q.get('receipt'):
        return q['receipt']
    return dict(schema=1, native_va=q['va'], **{k: q[k] for k in ['compiled_va', 'size', 'compiled_sha256', 'native_sha256',
                                                                   'instruction_sizes', 'patches', 'compiled_finally_handlers']})


def idr_names():
    names = {}
    text = (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1')
    for offset, label, address in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$', text, re.I | re.M):
        va = int(address, 16)
        if int(offset, 16) + 0x401000 == va:
            names.setdefault(label.casefold(), set()).add(va)
    return names


def bounded(pe, at, upper, handler):
    """Ordinary bounds; Delphi constructor frames (pop fs:[0]) use the frame-aware profile."""
    try:
        code, shape = base.bound(pe, at, upper, handler)
        return code, shape, 'ordinary'
    except Exception as error:
        if not any(k in str(error) for k in ('segment', 'seh', 'frame', 'unreachable')):
            raise
    code, _, shape = frames.bounded(pe, at, upper, (handler,))
    return code, shape, frames.PROFILE


def literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel):
    """Bind a compiled AnsiString literal operand to the native literal in the same field, only when
    both literal records (refcount -1, length, characters, #0) are byte-identical."""
    bound = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
        try:
            if image_bytes(n, nt - 8, 4) != bytes([255, 255, 255, 255]):
                continue
            size = int.from_bytes(image_bytes(n, nt - 4, 4), 'little')
            if not 0 < size < 4096 or image_bytes(n, nt - 8, size + 9) != image_bytes(c, ct - 8, size + 9):
                continue
        except Exception:
            continue
        assert bindings.setdefault(ct, nt) == nt
        bound[ct] = nt
    return bound


def cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables):
    """Imported-data cells ({$G+}): bind a compiled cell operand to the native cell operand in the
    same field, only when both cells are relocated DATA dwords and their relocated values are a
    variable pair bound from targets.json (compiled GC<key>.dep_V -> native V)."""
    def data(pe, a):
        s = pe.get_section_by_rva(a - pe.OPTIONAL_HEADER.ImageBase)
        return s is not None and s.Name.rstrip(bytes(1)) == b'DATA'
    bound = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
        if not (data(n, nt) and data(c, ct) and nt in nrel and ct in crel):
            continue
        nv, cv = (int.from_bytes(image_bytes(pe, a, 4), 'little') for pe, a in ((n, nt), (c, ct)))
        if cv in variables and variables[cv] == nv:
            assert bindings.setdefault(ct, nt) == nt
            assert bound.setdefault(ct, (nt, cv, nv)) == (nt, cv, nv)
    return bound


def float_bindings(c, at, code, n, va, raw, bindings):
    """Bind the memory operand of a compiled x87 instruction to the native operand of the same
    instruction (same mnemonic and operand width), only when both addresses lie in an executable
    section and hold identical 4/8/10 bytes: a floating-point constant emitted after the body."""
    widths = {'dword': 4, 'qword': 8, 'xword': 10, 'tbyte': 10}
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != b.mnemonic or not a.mnemonic.startswith('f'):
            continue
        ma = re.fullmatch(r'(dword|qword|xword|tbyte) ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(dword|qword|xword|tbyte) ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt, w = int(ma[2], 16), int(mb[2], 16), widths[ma[1]]
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if image_bytes(c, ct, w) != image_bytes(n, nt, w):
            continue
        assert bindings.setdefault(ct, nt) == nt
        assert bound.setdefault(ct, (nt, w)) == (nt, w)
    return bound


def vmt_bindings(c, at, code, n, va, raw, bindings):
    """`X is T`: bind a compiled `mov r, [slot]` operand to the native operand of the same
    instruction only when both slots lie in an executable section and hold their own address + 76
    (the VMT self-pointer), and the compiled class is named TC<native slot> (ShortString at VMT - 44)."""
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != 'mov' or b.mnemonic != 'mov':
            continue
        ma = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if int.from_bytes(image_bytes(c, ct, 4), 'little') != ct + 76 or int.from_bytes(image_bytes(n, nt, 4), 'little') != nt + 76:
            continue
        name_at = int.from_bytes(image_bytes(c, ct + 76 - 44, 4), 'little')
        name = image_bytes(c, name_at + 1, image_bytes(c, name_at, 1)[0])
        if name != b'TC%08X' % nt:
            continue
        assert bindings.setdefault(ct, nt) == nt
        assert bound.setdefault(ct, (nt, name.decode())) == (nt, name.decode())
    return bound


def typeinfo_bindings(c, at, code, n, va, raw, bindings):
    """TypeInfo(AnsiString) cells (see module docstring): `mov r, [cell]` pairs whose cells both lie
    in an executable section, hold their own address + 4 and precede the record 0Ah, 06h 'String'."""
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != 'mov' or b.mnemonic != 'mov':
            continue
        ma = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if any(int.from_bytes(image_bytes(pe, x, 4), 'little') != x + 4 or image_bytes(pe, x + 4, 8) != bytes([10, 6]) + b'String'
               for pe, x in ((c, ct), (n, nt))):
            continue
        assert bindings.setdefault(ct, nt) == nt
        bound[ct] = nt
    return bound


def tconst_bindings(c, at, code, n, va, raw, bindings):
    """Typed constants in the native code section (see module docstring)."""
    width = {'dword': 4, 'word': 2, 'byte': 1}
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != b.mnemonic or a.mnemonic.startswith('f'):
            continue
        ma = re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1] or a.op_str.replace(ma[2], 'A') != b.op_str.replace(mb[2], 'A'):
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        if ct in bindings:
            continue
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        if ns is None or cs is None or not ns.Characteristics & 0x20000000 or cs.Characteristics & 0x80:
            continue
        w = width[ma[1]]
        if image_bytes(c, ct, w) != image_bytes(n, nt, w):
            continue
        bindings[ct] = nt
        bound[ct] = (nt, w)
    return bound


def handler_tail(n, va, entry_end, end, index):
    """The checked tail between a fixed-index entry's end and the row's end (see module docstring)."""
    ins = list(decode(image_bytes(n, entry_end, end - entry_end), entry_end))
    assert sum(i.size for i in ins) == end - entry_end, 'tail decode'
    assert len(ins) >= 3 and ins[0].mnemonic == 'jmp' and int(ins[0].op_str, 16) == FINALLY, 'tail HandleFinally'
    assert ins[1].mnemonic == 'jmp' and va <= int(ins[1].op_str, 16) < entry_end, 'tail finally jump'
    if not (all(i.mnemonic in ('pop', 'mov') for i in ins[2:-1]) and ins[-1].mnemonic == 'ret'):
        # TRYCONT: code after the try statement (see module docstring)
        cont = ins[2].address
        entry = list(decode(image_bytes(n, va, entry_end - va), va))
        assert sum(i.size for i in entry) == entry_end - va, 'entry decode'
        assert any(i.mnemonic == 'push' and i.op_str == hex(cont) for i in entry), 'tail continuation not pushed by the entry'
        assert ins[-1].mnemonic == 'ret', 'tail ret'
        for i in ins[2:]:
            if i.mnemonic.startswith('j') or i.mnemonic == 'call':
                assert i.op_str.startswith('0x'), 'tail indirect transfer'
                t = int(i.op_str, 16)
                assert i.mnemonic == 'call' or t == FINALLY or va <= t < end, 'tail jump outside the row'
    assert not any(entry_end <= int(k) < end for k in index['ranges']), 'tail overlaps an index entry'
    return [dict(start=va, end=end)]


import d7_except_link as EXCEPT
EXCEPT_NATIVE = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C, 'exit_finally': 0x404E00}
EXCEPT_NAMES = {'finally': 'System.@HandleFinally', 'any': 'System.@HandleAnyException', 'typed': 'System.@HandleOnException',
                'done': 'System.@DoneExcept', 'raise': 'System.@RaiseAgain', 'exit_finally': 'System.@TryFinallyExit'}


def handler_gaps(n, va, chunks, index):
    """The checked finally handlers between the chunks of one index entry (see module docstring)."""
    end = chunks[-1]['end']
    owned = [(c['start'], c['end']) for k, r in index['ranges'].items() if int(k) != va for c in r['chunks']]
    for a, b in zip(chunks, chunks[1:]):
        lo, hi = a['end'], b['start']
        assert lo < hi, 'chunk order'
        ins = list(decode(image_bytes(n, lo, hi - lo), lo))
        assert sum(i.size for i in ins) == hi - lo and len(ins) == 2, 'gap decode'
        assert ins[0].mnemonic == 'jmp' and int(ins[0].op_str, 16) == FINALLY, 'gap HandleFinally'
        assert ins[1].mnemonic == 'jmp' and va <= int(ins[1].op_str, 16) < end, 'gap finally jump'
        assert not any(x < hi and lo < y for x, y in owned), 'gap owned by another index entry'
    return [dict(start=va, end=end)], sum(c['end'] - c['start'] for c in chunks)


def counter_binding(c, at, code, n, va, raw, bindings, symbol):
    """Unit Finalization bodies only: bind the compiled unit init counter of `inc dword ptr [X]`
    to the native counter of the same instruction when the native target lies in a data section."""
    unit, _, name = symbol.rpartition('.')
    if name != 'Finalization' and name != unit:
        return {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic == b.mnemonic and a.mnemonic in ('inc', 'sub') and a.op_str.startswith('dword ptr [0x') and b.op_str.startswith('dword ptr [0x'):
            ct, nt = (int(re.search(r'\[(0x[0-9a-f]+)\]', i.op_str)[1], 16) for i in (a, b))
            section = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
            if section is not None and not section.Characteristics & 0x20000000:
                assert bindings.setdefault(ct, nt) == nt
                return {ct: nt}
            return {}
    return {}


def digest_ownership(native, report):
    """Match game class names, layout, virtual slots and local round-add call sites."""
    relocations = relocation_types(native)
    found = {row['va']: row for row in report['functions']}
    owners = []
    for version, vmt, slots in [(4, 0x6bce14, {0: 0x6bd4f0, 4: 0x6bcfa4, 8: 0x6bd4b0, 12: 0x6bd4c4, 16: 0x6bd4e0}),
                                (5, 0x6bce8c, {4: 0x6bd7ac})]:
        read32 = lambda va: int.from_bytes(image_bytes(native, va, 4), 'little')
        assert relocations.get(vmt - 76) == 3 and read32(vmt - 76) == vmt
        assert relocations.get(vmt - 44) == 3 and read32(vmt - 40) == 84
        name = ('TXHashMessageDigest' + str(version)).encode('ascii')
        assert image_bytes(native, read32(vmt - 44), len(name) + 1) == bytes([len(name)]) + name
        for offset, value in slots.items():
            assert relocations.get(vmt + offset) == 3 and read32(vmt + offset) == value and value in found
        parent, helper = (0x6bcfa4, 0x6bcf3c) if version == 4 else (0x6bd7ac, 0x6bd724)
        source = found[parent]
        calls = [patch for patch in source['patches'] if patch['native_target'] == helper]
        assert calls and all(patch['compiled_target'] == found[helper]['compiled_va'] for patch in calls)
        owners.append(dict(native_vmt=vmt, class_name=name.decode(), size=84, slots=slots,
                           transform=parent, nested_add=helper, direct_calls=len(calls)))
    copy = (D / 'recovered' / UNIT / 'C3MessageDigest.pas').read_bytes()
    reference = (D / 'reference/delphi7/Source/Indy/IdHashMessageDigest.pas').read_bytes()
    expected = reference.replace(b'\r\n', b'\n').replace(b'unit IdHashMessageDigest;', b'unit C3MessageDigest;')
    split = expected.index(b'procedure TIdHashMessageDigest5.MDCoder;')
    expected = expected[:split].replace(b'DoAdd', b'DoAdd4') + expected[split:].replace(b'DoAdd', b'DoAdd5')
    before = b'  LBitSize,\n  LSize: Int64;\n  S: String;\n  S1: String;'
    after = b'  S: String;\n  S1: String;\n  LBitSize,\n  LSize: Int64;'
    assert expected.count(before) == 1 and copy == expected.replace(before, after)
    report['digest_owners'] = owners
    report['reference_source_sha256'] = sha(reference)


def run():
    n, index, m, pins = base.base.p.inputs()
    cfg = base.settings(m)
    cfg.update(source_directory=UNIT, entry_point=ENTRY, output_image=IMAGE)
    archive = ROOT / '.local/game-template-bodies-Digests'
    archive.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archive))
    shutil.copytree(D / 'recovered' / UNIT, out / UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.base.carrier_compile.compile_carrier(out, cfg)
    text = (out / UNIT / 'build/GameTemplateBodiesDigests.map').read_text()
    entries = base.base.b.b.b.map_entries(text, c)
    addresses = {}
    for q in entries:
        addresses.setdefault(q['symbol'], set()).add(q['address'])
    names = {symbol: next(iter(sites)) for symbol, sites in addresses.items() if len(sites) == 1}
    handler = names['System.@HandleFinally']
    bindings = {handler: FINALLY}
    ids = idr_names()
    runtime = {}
    for q in entries:
        s = q['symbol']
        if s in names and q['segment'] == 1 and (s.startswith('@') or s.startswith('System.')):
            vas = ids.get(('system.' + s if s.startswith('@') else s).casefold(), set())
            if len(vas) == 1:
                bindings.setdefault(q['address'], next(iter(vas)))
                runtime[s] = next(iter(vas))
    targets = read('targets.json')['targets']
    # a declared stub the linker eliminated (an overload no call resolves to) has no address to
    # bind; every native target a patch uses must still be bound (checked below)
    eliminated = sorted(k for k in targets if k not in names)
    targets = {k: v for k, v in targets.items() if k in names}
    for k, v in targets.items():
        assert bindings.setdefault(names[k], v) == v, k
    table_elements = {}
    for symbol, start, count in [('C3MessageDigest.MD5_SINE', 0x8fa3d4, 64), ('C3MessageDigest.MD4_INIT_VALUES', 0x8fa3c4, 4)]:
        address = names[symbol]
        table = image_bytes(c, address, count * 4)
        assert image_bytes(n, start, count * 4) == table
        for index_ in range(count):
            compiled_element, native_element = address + index_ * 4, start + index_ * 4
            assert bindings.setdefault(compiled_element, native_element) == native_element
            table_elements[compiled_element] = native_element
    rows = []
    crel, nrel = set(relocation_types(c)), set(relocation_types(n))
    literals, counters, cells, floats, vmts, typeinfos, tconsts = {}, {}, {}, {}, {}, {}, {}
    variables = {names[k]: v for k, v in targets.items() if k.split('.')[0].startswith('GC')}
    for item in read('selection.json'):
        va, at = item['va'], names[item['symbol']]
        symbols = code_symbols(text, c, item['unit'], allow_methods=True)
        indexed = str(va) in index['ranges']
        chunks = index['ranges'][str(va)]['chunks'] if indexed else [dict(start=va, end=va + item['size'])]
        assert chunks[0]['start'] == va
        if item.get('profile') == EXCEPT.PROFILE:
            # the strict exception profile proves the whole extent, handlers included; the gaps
            # between index chunks must still belong to no other index entry
            end = va + item['size']
            assert not indexed or chunks[-1]['end'] <= end  # the exception profile proves the whole extent
            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) != va for x in r['chunks']]
            assert not any(x < end and va < y for x, y in owned), 'except row overlaps another index entry'
            in_index = sum(x['end'] - x['start'] for x in chunks) if indexed else 0
            raw, code = image_bytes(n, va, item['size']), image_bytes(c, at, item['size'])
            literals.update(literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            cells.update(cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables))
            floats.update(float_bindings(c, at, code, n, va, raw, bindings))
            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}
            receipt = EXCEPT.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)
            assert EXCEPT.replay(code, at, c, va, receipt) == raw
            q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                     size=len(code), indexed_bytes=in_index, outside_index_bytes=len(raw) - in_index, code=code.hex(), native=raw.hex(),
                     patches=receipt['patches'], receipt=receipt, status='full_pascal_exact', compiled_sha256=sha(code),
                     native_sha256=sha(raw), instruction_sizes=receipt['instruction_sizes'], native_chunks=[dict(start=va, end=end)],
                     idr_name=item['idr_name'], bounds=EXCEPT.PROFILE)
            rows.append(q)
            continue
        if len(chunks) > 1:
            assert indexed and chunks[-1]['end'] == va + item['size']
            chunks, in_index = handler_gaps(n, va, chunks, index)
            entry_end = va + in_index  # indexed byte count below
        else:
            entry_end = chunks[0]['end']
            if indexed and va + item['size'] != entry_end:
                chunks = handler_tail(n, va, entry_end, va + item['size'], index)
        raw, ng, nprofile = bounded(n, va, chunks[0]['end'], FINALLY)
        code, cg, cprofile = bounded(c, at, symbols[at]['upper_bound'] if at in symbols else at + item['size'], handler)
        assert len(raw) == chunks[0]['end'] - va and nprofile == cprofile
        if len(code) == len(raw):
            literals.update(literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            counters.update(counter_binding(c, at, code, n, va, raw, bindings, item['symbol']))
            cells.update(cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables))
            floats.update(float_bindings(c, at, code, n, va, raw, bindings))
            vmts.update(vmt_bindings(c, at, code, n, va, raw, bindings))
            typeinfos.update(typeinfo_bindings(c, at, code, n, va, raw, bindings))
            tconsts.update(tconst_bindings(c, at, code, n, va, raw, bindings))
        patches = base.base.p.prove_body(code, at, c, raw, va, n, bindings, finally_handlers=[FINALLY])
        q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                 size=len(code), indexed_bytes=entry_end - va if indexed else 0, outside_index_bytes=len(raw) - (entry_end - va) if indexed else len(raw), code=code.hex(), native=raw.hex(),
                 graph=cg, native_graph=ng, patches=patches, status='full_pascal_exact', compiled_sha256=sha(code),
                 native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, at)], compiled_finally_handlers=[handler] if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(handler) for i in decode(code, at)) else [],
                 native_chunks=chunks, idr_name=item['idr_name'], bounds=cprofile)
        assert replay_link(code, at, c, va, link_proof(q)) == raw
        rows.append(q)
    own = {q['va'] for q in rows}
    used = {p['native_target'] for q in rows for p in q['patches'] if not q['va'] <= p['native_target'] < q['va'] + q['size']}
    assert used <= set(targets.values()) | set(runtime.values()) | {FINALLY} | set(literals.values()) | set(table_elements.values()) | set(counters.values()) | {v[0] for v in cells.values()} | {v[0] for v in floats.values()} | {v[0] for v in vmts.values()} | set(typeinfos.values()) | {v[0] for v in tconsts.values()}, sorted(hex(v) for v in used - set(targets.values()))
    def prefix(v):
        try:
            return sha(image_bytes(n, v, 16))
        except Exception:
            return None  # uninitialized data (BSS) has no file bytes
    boundaries = [dict(symbol=k, native_va=v, prefix_sha256=prefix(v), source_credit=0, body_installed=False)
                  for k, v in sorted(targets.items()) if v not in own]
    report = dict(schema=1, module=MODULE, digest_table_elements=sorted(table_elements.items()), functions=rows, native_boundaries=boundaries, eliminated_declarations=eliminated,
                  runtime_bindings={k: v for k, v in sorted(runtime.items()) if v in used},
                  tconst_bindings=[dict(compiled_va=k, native_va=v[0], width=v[1], native_bytes=image_bytes(n, v[0], v[1]).hex()) for k, v in sorted(tconsts.items())],
                  typeinfo_bindings=[dict(compiled_va=k, native_va=v, native_cell_sha256=sha(image_bytes(n, v, 12))) for k, v in sorted(typeinfos.items())],
                  vmt_bindings=[dict(compiled_va=k, native_va=v[0], compiled_class=v[1], native_vmt_sha256=sha(image_bytes(n, v[0], 76))) for k, v in sorted(vmts.items())],
                  float_bindings=[dict(compiled_va=k, native_va=v[0], size=v[1], sha256=sha(image_bytes(n, v[0], v[1]))) for k, v in sorted(floats.items())],
                  cell_bindings=[dict(compiled_va=k, native_va=v[0], compiled_variable=v[1], native_variable=v[2]) for k, v in sorted(cells.items())],
                  unit_counter_bindings=[dict(compiled_va=k, native_va=v) for k, v in sorted(counters.items())],
                  literal_bindings=[dict(compiled_va=k, native_va=v, record_sha256=sha(image_bytes(n, v - 8, int.from_bytes(image_bytes(n, v - 4, 4), 'little') + 9))) for k, v in sorted(literals.items())],
                  pins={k: v for k, v in pins.items() if k != 'manifest_sha256'})
    digest_ownership(n, report)
    (archive / 'last.json').write_bytes(ENC(dict(archive=str(out), report=report)))
    return report, n


if __name__ == '__main__':
    report, _ = run()
    print(json.dumps(dict(matched=len(report['functions']), bytes=sum(q['size'] for q in report['functions']))))
