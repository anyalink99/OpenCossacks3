"""Version 1 rule of a Delphi 7 program block: d7-program-block-v1 (PROG, wave 10; new versioned module, no accepted
check changes).

The main `begin..end.` of a `program` (cossacks.dpr: 008F1A08, the PE entry point) is compiled by dcc32 as the image's
entry routine: `push ebp; mov ebp, esp; [frame zeroing]; [push ebx..]; mov eax, InitTable; call SysInit.@InitExe;
try <statements> finally <temporaries> end; [pop ..]; call System.@Halt0`, followed by its literals. The library
probe and the round build cannot produce it (a library has no program block), and the accepted CFG walk refuses its end:
`call @Halt0` is the last instruction (Halt0 runs the exit procedures and ExitProcess and never returns), so
address_link.closed_cfg raises `unterminated_body`. The program carrier compiles a real `program` and locates the block
by its MAP symbol `<Program>.<Program>` (dcc32 names the main block after the program; the MAP reader adds the owning
module of the code contribution), which must equal the MAP's "Program entry point" and the PE entry point.

Exactly these additions to the accepted strict proof (address_link.prove_body / replay_link, SHA-pinned, derived by
one textual edit of closed_cfg; nothing else changes and every byte is still compared):

1. Terminal runtime call: in the closed CFG of a program block, a direct `call` whose target is the image's
   System.@Halt0 ends its path (no fall-through). It must be the body's last instruction, the only call to @Halt0 in the
   body, and bound by the RTL identity (compiled System.@Halt0 -> native 00405264 is checked as HALT0); the walk
   (`bounded`) cuts the body right after the first such call at which the CFG closes over every decoded byte, never
   past the MAP extent; on both sides the walk must close there.
2. Program InitTable operand: the immediate of the `mov eax, imm32` right before the body's only `call @InitExe`
   (compiled SysInit.@InitExe bound to native 00407D98) binds to the native immediate at the same offset when, in each
   image, it is a relocated pointer to a PackageInfo record in a code section: UnitCount in 1..4096, UnitInfo a
   relocated pointer to record+8, UnitCount (Init, FInit) pairs each nil or a relocated code address, the table ending
   exactly at the program block, and the record starting exactly at the end of the program's own `Finalization`
   routine (a closed ordinary body). Unit counts may differ (the carrier links only the units the block uses); the
   record's content is data, owned by its own data family (native: PackageInfoTable, delphi-unit-startup-table), and
   is not part of this proof. Only the prologue (frame setup and register pushes) may precede the pair.
3. Entry: the compiled body starts at the compiled PE entry point; the native body starts at the PE entry point of the
   official DRM-free reference image decomp/game-g/cossacks.exe (SHA-256 pinned; the pipeline image
   decomp/game/cossacks.exe enters its SteamStub `.bind` section instead) and has the same bytes there.
4. Post-body PChar literals up to the end of the code section: the program block is the last code of the image, so its
   literal pool ends at the end of CODE, and the accepted PChar binder (which reads a fixed 256-byte window) cannot read
   the last strings. `tail_pchar_bindings` binds a relocated immediate pair with exactly the accepted evidence (both
   targets at the same distance past their body end, under 4096 bytes; identical NUL-terminated strings, terminator
   included), reading each string only up to the end of its section.

The proof's extent is the code [entry, end of the call @Halt0); the post-body literals (PChar and AnsiString records
the block references) are bound by the accepted literal binders and stay data. Receipt (`program`): halt0 (offset of
the call's rel32, compiled and native targets), init_table (compiled, native, unit counts, finalization addresses),
entry, tail_pchars (rule 4 bindings with the string hashes). `replay` re-derives the walk and the InitTable record from the freshly compiled image, checks the receipt's
@Halt0 and InitTable patches and replays the strict link (the whole-image installer's path).
"""
import hashlib
import inspect
from pathlib import Path

import capstone

import address_link
from address_link import LinkFailure, decode, image_bytes, relocation_types

PROFILE = 'd7-program-block-v1'
PROFILES = (PROFILE,)
BASE_SHA256 = {'address_link.py': 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'}
HALT0 = 0x405264      # System.@Halt0 (frozen IDR identity; rtl_identity table)
INITEXE = 0x407D98    # SysInit.@InitExe (native index `_Unit1.@InitExe`, frozen owner 00407D98..00407DD9)
FINALLY = 0x404D1C    # System.@HandleFinally
MAX_UNITS = 4096
REFERENCE = 'decomp/game-g/cossacks.exe'
REFERENCE_SHA256 = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
_REF = None
HIGHLOW = 3
_PROLOGUE = {'push ebp', 'mov ebp, esp', 'push 0', 'dec ecx', 'push ecx', 'push ebx', 'push esi', 'push edi'}
_CFG_OLD = ("        if call and len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM:\n"
            "            target = ins.operands[0].imm & 0xffffffff\n"
            "            if start <= target < end:\n"
            "                pending.append(target)\n")
_CFG_NEW = _CFG_OLD + ("            if target in _TERMINAL.get(start, ()):\n"
                       "                continue\n")
_NS = None


def _require(condition, reason, detail=''):
    if not condition:
        raise LinkFailure(reason, detail)


def _derived():
    """address_link with closed_cfg's single edit (a call to a terminal target of this start ends its path); prove_body
    and replay_link are the pinned originals compiled against it."""
    global _NS
    if _NS is None:
        path = Path(address_link.__file__)
        if hashlib.sha256(path.read_bytes()).hexdigest() != BASE_SHA256['address_link.py']:
            raise LinkFailure('program_block_base_changed', 'address_link.py')
        source = inspect.getsource(address_link.closed_cfg)
        if source.count(_CFG_OLD) != 1:
            raise LinkFailure('program_block_base_changed', 'closed_cfg')
        ns = dict(vars(address_link))
        ns['_TERMINAL'] = {}
        exec(compile(source.replace(_CFG_OLD, _CFG_NEW), str(path) + ':closed_cfg[d7-program-block-v1]', 'exec'), ns)
        for fn in (address_link.prove_body, address_link.replay_link):
            exec(compile(inspect.getsource(fn), str(path) + ':' + fn.__name__, 'exec'), ns)
        _NS = ns
    return _NS


def _with_terminal(terminal, fn, *args, **kw):
    ns = _derived()
    old = dict(ns['_TERMINAL'])
    ns['_TERMINAL'].clear()
    ns['_TERMINAL'].update(terminal)
    try:
        return fn(*args, **kw)
    finally:
        ns['_TERMINAL'].clear()
        ns['_TERMINAL'].update(old)


def entry_point(pe):
    return pe.OPTIONAL_HEADER.ImageBase + pe.OPTIONAL_HEADER.AddressOfEntryPoint


def reference_entry(raw, va):
    """Rule 3, native side: va is the entry point of the pinned DRM-free reference image and its bytes there are raw."""
    global _REF
    if _REF is None:
        path = Path(__file__).resolve().parents[3] / REFERENCE
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != REFERENCE_SHA256:
            raise LinkFailure('program_reference_image_changed', REFERENCE)
        _REF = address_link.load_pe(data)
    _require(va == entry_point(_REF), 'program_native_not_entry', hex(va))
    _require(image_bytes(_REF, va, len(raw)) == raw, 'program_reference_bytes_differ', hex(va))
    return entry_point(_REF)


def _code(pe, va):
    s = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    return s is not None and bool(s.Characteristics & 0x20000000)


def _dword(pe, va):
    return int.from_bytes(image_bytes(pe, va, 4), 'little')


def _call_target(ins):
    if ins.mnemonic == 'call' and len(ins.operands) == 1 and ins.operands[0].type == capstone.x86_const.X86_OP_IMM \
            and ins.size == 5:
        return ins.operands[0].imm & 0xffffffff
    return None


def map_program(text, program, pe):
    """{main, finalization, contribution} compiled VAs from a carrier MAP: dcc32 lists the program block as `<Program>`
    and the program's finalization as `Finalization` inside the program's code contribution, and states the entry point,
    which must be the main block and the PE entry point."""
    import re
    code = next(s_ for s_ in pe.sections if s_.Characteristics & 0x20)
    base = pe.OPTIONAL_HEADER.ImageBase + code.VirtualAddress
    contrib = [(int(m[1], 16), int(m[2], 16)) for m in
               re.finditer(r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE\s+S=\.text\s+G=\S+\s+M=(\w+)', text, re.M)
               if m[3].lower() == program.lower()]
    _require(len(contrib) == 1, 'program_contribution', program)
    lo, size = contrib[0]
    entry = re.findall(r'^Program entry point at 0001:([0-9A-F]{8})', text, re.M)
    _require(len(entry) == 1, 'program_entry_point_not_in_map')
    pubs = {}
    for off, name in re.findall(r'^ 0001:([0-9A-F]{8})\s+(\S+)\s*$', text, re.M):
        o = int(off, 16)
        if lo <= o < lo + size:
            pubs.setdefault(name.lower(), set()).add(o)
    main, fin = pubs.get(program.lower(), set()), pubs.get('finalization', set())
    _require(len(main) == 1 and len(fin) == 1, 'program_symbols', program)
    main, fin = next(iter(main)), next(iter(fin))
    _require(main == int(entry[0], 16) and fin < main, 'program_main_block_not_entry', program)
    _require(base + main == entry_point(pe), 'program_main_block_not_pe_entry', program)
    return dict(main=base + main, finalization=base + fin, contribution=(base + lo, base + lo + size))


def bounded(pe, at, upper, halt0, handlers=(FINALLY,)):
    """The program block's code [at, end): the first `call halt0` (direct rel32) at which the closed CFG (with that call
    terminal) covers every decoded instruction from `at`, inside [at, upper)."""
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    raw = image_bytes(pe, at, upper - at)
    ins = []
    for i in md.disasm(raw, at):
        ins.append(i)
        if _call_target(i) == halt0:
            body = list(ins)
            end = i.address + i.size
            try:
                fields = address_link.address_fields(body, at, pe)
                _with_terminal({at: {halt0}}, _derived()['closed_cfg'], body, at, fields, set(handlers))
            except LinkFailure:
                continue
            return image_bytes(pe, at, end - at)
    raise LinkFailure('program_block_no_terminal_halt0', hex(at))


def finalization_closed(pe, fin, table, handlers):
    """The program's Finalization routine is exactly [fin, table): it decodes completely, ends in `ret` and its closed
    CFG (accepted closed_cfg, the image's @HandleFinally as finally handler) reaches every instruction."""
    _require(fin < table <= fin + 4096, 'program_init_table_not_after_finalization', hex(fin))
    try:
        body = decode(image_bytes(pe, fin, table - fin), fin)
        _require(body[-1].mnemonic == 'ret', 'not_ret')
        address_link.closed_cfg(body, fin, address_link.address_fields(body, fin, pe), set(handlers))
    except LinkFailure as error:
        raise LinkFailure('program_init_table_not_after_finalization', '%s %s' % (hex(fin), error)) from None
    return table


def package_info(pe, table, entry, fin, handlers):
    """Check the PackageInfo record at `table` (see the module text); returns its UnitCount."""
    rel = relocation_types(pe)
    _require(_code(pe, table), 'program_init_table_not_code', hex(table))
    count = _dword(pe, table)
    _require(0 < count <= MAX_UNITS, 'program_init_table_count', hex(table))
    _require(rel.get(table + 4) == HIGHLOW and _dword(pe, table + 4) == table + 8, 'program_init_table_units', hex(table))
    _require(table + 8 + 8 * count == entry, 'program_init_table_not_before_entry', hex(table))
    for k in range(2 * count):
        a = table + 8 + 4 * k
        v = _dword(pe, a)
        _require(v == 0 or (rel.get(a) == HIGHLOW and _code(pe, v)), 'program_init_table_entry', hex(a))
        _require(v != 0 or a not in rel, 'program_init_table_entry', hex(a))
    finalization_closed(pe, fin, table, handlers)
    return count


def init_table(cc, at, code, n, va, raw, bindings, compiled_initexe, compiled_fin, native_fin, finally_handlers=(FINALLY,)):
    """Rule 2: the InitTable operand pair (compiled, native) and its evidence; adds the binding."""
    dc, dn = decode(code, at), decode(raw, va)
    _require(bindings.get(compiled_initexe) == INITEXE, 'program_initexe_unbound')
    kc = [j for j, i in enumerate(dc) if _call_target(i) == compiled_initexe]
    kn = [j for j, i in enumerate(dn) if _call_target(i) == INITEXE]
    _require(len(kc) == 1 and kc == kn and kc[0] >= 1, 'program_initexe_call', str((kc, kn)))
    k = kc[0]
    for ins in (dc, dn):
        for p in ins[:k - 1]:
            text = (p.mnemonic + ' ' + p.op_str).strip()
            _require(text in _PROLOGUE or text.startswith('mov ecx, ')
                     or (p.mnemonic == 'jne' and p.size == 2 and (p.operands[0].imm & 0xffffffff) < p.address)
                     or text.startswith('add esp, ') or text.startswith('sub esp, '), 'program_initexe_not_in_prologue',
                     text)
    mc, mn = dc[k - 1], dn[k - 1]
    _require(mc.bytes[0] == 0xB8 and mc.size == 5 and mn.bytes[0] == 0xB8 and mn.size == 5,
             'program_init_table_operand')
    _require(relocation_types(cc).get(mc.address + 1) == HIGHLOW and relocation_types(n).get(mn.address + 1) == HIGHLOW,
             'program_init_table_operand_not_relocated')
    ct, nt = _dword(cc, mc.address + 1), _dword(n, mn.address + 1)
    ch = {a for a, b in bindings.items() if b in finally_handlers}
    cu = package_info(cc, ct, at, compiled_fin, ch)
    nu = package_info(n, nt, va, native_fin, set(finally_handlers))
    _require(bindings.setdefault(ct, nt) == nt, 'program_init_table_bound_twice', hex(ct))
    return dict(compiled=ct, native=nt, compiled_units=cu, native_units=nu, offset=mc.address + 1 - at,
                compiled_finalization=compiled_fin, native_finalization=native_fin)


def _section_end(pe, va):
    s = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    _require(s is not None, 'program_literal_outside_image', hex(va))
    return pe.OPTIONAL_HEADER.ImageBase + s.VirtualAddress + s.Misc_VirtualSize


def tail_pchar_bindings(cc, at, code, n, va, raw, bindings):
    """Rule 4: PChar operands into the post-body literals, read up to the section end; returns {compiled: native}."""
    done = {}
    if len(code) != len(raw):
        return done
    dc, dn = decode(code, at), decode(raw, va)
    if [i.size for i in dc] != [i.size for i in dn]:
        return done
    fc, fn = address_link.address_fields(dc, at, cc), address_link.address_fields(dn, va, n)
    if [(f.offset, f.kind) for f in fc] != [(f.offset, f.kind) for f in fn]:
        return done
    for a, b in zip(fc, fn):
        if a.kind != 'image_immediate' or a.target in bindings:
            continue
        dc_, dn_ = a.target - (at + len(code)), b.target - (va + len(raw))
        if not (0 <= dn_ < 4096 and dn_ == dc_):
            continue
        sc, sn = _section_end(cc, a.target), _section_end(n, b.target)
        cb = image_bytes(cc, a.target, min(256, sc - a.target))
        nb = image_bytes(n, b.target, min(256, sn - b.target))
        e = nb.find(bytes(1))
        if e <= 0 or nb[:e + 1] != cb[:e + 1]:
            continue
        bindings[a.target] = b.target
        done[a.target] = b.target
    return done


def _halt0(code, at, halt0):
    ins = decode(code, at)
    calls = [i for i in ins if _call_target(i) == halt0]
    _require(len(calls) == 1 and calls[0] is ins[-1], 'program_halt0_not_last')
    return ins[-1].address + 1 - at


def prove(code, at, cc, raw, va, n, bindings, spans=(), finally_handlers=(FINALLY,), *, compiled_halt0,
          compiled_initexe, compiled_finalization, native_finalization, tail_pchars=None):
    """d7-program-block-v1 strict proof of the compiled program block against the native one; returns the receipt part
    {patches, program}."""
    _require(at == entry_point(cc), 'program_compiled_not_entry', hex(at))
    reference_entry(raw, va)
    _require(bindings.get(compiled_halt0) == HALT0, 'program_halt0_unbound')
    oc, on = _halt0(code, at, compiled_halt0), _halt0(raw, va, HALT0)
    _require(oc == on, 'program_halt0_offset_differs')
    table = init_table(cc, at, code, n, va, raw, bindings, compiled_initexe, compiled_finalization, native_finalization,
                       finally_handlers)
    ns = _derived()
    patches = _with_terminal({at: {compiled_halt0}, va: {HALT0}}, ns['prove_body'], code, at, cc, raw, va, n, bindings,
                             spans=spans, finally_handlers=finally_handlers)
    last = [p for p in patches if p['offset'] == oc]
    _require(len(last) == 1 and last[0]['native_target'] == HALT0 and last[0]['compiled_target'] == compiled_halt0,
             'program_halt0_patch')
    tp = [p for p in patches if p['offset'] == table['offset']]
    _require(len(tp) == 1 and tp[0]['native_target'] == table['native'], 'program_init_table_patch')
    tails = []
    for ct, nt in sorted((tail_pchars or {}).items()):
        _require(bindings.get(ct) == nt and any(p['compiled_target'] == ct and p['native_target'] == nt for p in patches),
                 'program_tail_pchar_unused', hex(ct))
        s = image_bytes(n, nt, min(256, _section_end(n, nt) - nt))
        tails.append(dict(compiled=ct, native=nt, string_sha256=hashlib.sha256(s[:s.index(0) + 1]).hexdigest()))
    return dict(patches=patches, program=dict(profile=PROFILE, entry=dict(compiled=at, native=va),
                                              halt0=dict(offset=oc, compiled=compiled_halt0, native=HALT0),
                                              init_table=table, tail_pchars=tails))


def replay(code, at, cc, va, proof, allow_changes=False):
    """Replay of a d7-program-block-v1 link proof on a freshly compiled carrier image (no native image read); the
    signature of the installer head's replays (allow_changes: a source edit keeping the layout, as replay_link)."""
    _require(proof.get('cfg_profile') == PROFILE, 'program_profile')
    p = proof.get('program') or {}
    _require(p.get('profile') == PROFILE and p.get('entry') == dict(compiled=at, native=va), 'program_receipt_entry')
    _require(at == entry_point(cc), 'program_compiled_not_entry', hex(at))
    h = p.get('halt0') or {}
    _require(h.get('native') == HALT0, 'program_receipt_halt0')
    _require(_halt0(code, at, h.get('compiled')) == h.get('offset'), 'program_halt0_not_last')
    t = p.get('init_table') or {}
    _require(t.get('native', 0) and _dword(cc, at + t['offset']) == t['compiled'], 'program_receipt_init_table')
    _require(package_info(cc, t['compiled'], at, t['compiled_finalization'],
                          set(proof.get('compiled_finally_handlers', []))) == t['compiled_units'],
             'program_receipt_init_table')
    pt = [q for q in proof['patches'] if q['offset'] == t['offset']]
    _require(len(pt) == 1 and pt[0]['native_target'] == t['native'] and pt[0]['compiled_target'] == t['compiled']
             and not pt[0]['relative'], 'program_init_table_patch')
    ph = [q for q in proof['patches'] if q['offset'] == h['offset']]
    _require(len(ph) == 1 and ph[0]['native_target'] == HALT0 and ph[0]['compiled_target'] == h['compiled']
             and ph[0]['relative'], 'program_halt0_patch')
    return _with_terminal({at: {h['compiled']}}, _derived()['replay_link'], code, at, cc, va, proof, allow_changes)
