"""Version 1 Delphi threadvar access: the TLS displacement after `call SysInit.@GetTls` as a bound operand.

Delphi 7 compiles every access to a `threadvar` as `call SysInit.@GetTls` (the current thread's TLS block in eax),
then an instruction with the memory operand `[eax + disp32]` whose displacement is the variable's offset inside the
module's TLS block. The linker lays that block out per link set (modules in link order, the referenced threadvars of
each in declaration order), so a body compiled into a probe or carrier library carries other offsets than the game
(`non_address_bytes_differ`, e.g. [eax+8] for [eax+0x10]); the displacement carries no relocation, so the strict proof
(`address_link.prove_body`) can only compare it as a plain byte.

This profile treats that displacement as a binding, exactly:

* TLS site. A `call` whose target is the identified @GetTls (compiled: the bound SysInit.@GetTls; native 00407D4C,
  IDR `_Unit1.@GetTls`, checked byte for byte against the compiled routine outside relocated and branch fields)
  starts a site. The following instructions up to the first one with an eax-based memory operand must neither read
  nor write eax nor branch; that operand must be `[eax + disp32]` (no index, no segment, 4-byte displacement, no
  relocation in either image). Anything else after a @GetTls call refuses the body (`tls_access_shape`). Both images
  must have the same sites at the same byte offsets.
* Compiled identity. The linker does not name threadvars in the MAP (only SysInit.TlsLast, the block's end). The
  carrier names them itself: its program file holds `TlsWitness<j> := @Unit.Var;` (one Pointer global per bound
  threadvar, `witness_source`), which compiles in the entry body to `call @GetTls; lea eax, [eax + disp32];
  mov [TlsWitness<j>], eax` (relocated). That linker-produced displacement is the compiled offset of Unit.Var in
  this very image (`compiled_witness`); every witness slot must appear exactly once and each offset must lie inside
  the block (below TlsLast).
* Native identity. A threadvar declared `dep_XXXXXXXX` (or bound explicitly by an item `binds` entry) names its native
  address; it must lie in the native TLS template (IMAGE_TLS_DIRECTORY StartAddressOfRawData .. end + zero fill), and
  the native offset is that address minus the start (`native_tls`).
* The mapping compiled offset -> native offset must be one-to-one over the witnessed threadvars, and every site of the
  body must use a witnessed compiled offset whose bound native offset is exactly the native site's displacement
  (`tls_unbound_offset`, `tls_binding_differs`). Interior offsets (fields of a record threadvar) are refused.

The compiled body with each site's displacement replaced by its bound native offset is then proved by the accepted
strict proof unchanged: `address_link.prove_body` (SHA-pinned; d7-threadvar-tls-v1) or the exception-frame proof
`d7_except_dead_tail_link` (d7-threadvar-tls-except-v1), both reading the compiled image through a view that shows the
substituted displacements only at those fields. Every other byte, operand binding and the CFG are checked by that code.

The replay (whole-image installer) re-derives everything from the freshly compiled body and image: the same sites with
the recorded compiled offsets, the same witness instructions in the compiled entry body, then writes the recorded native
offsets and replays the inner proof (its digests included).
"""
import hashlib
from pathlib import Path
import re
import struct

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_AH, X86_REG_AL, X86_REG_AX, X86_REG_EAX

PROFILE = 'd7-threadvar-tls-v1'
EXCEPT_PROFILE = 'd7-threadvar-tls-except-v1'
HERE = Path(__file__).resolve().parent
LINK = HERE / 'address_link.py'
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
EXCEPT = HERE / 'd7_except_dead_tail_link.py'
EXCEPT_SHA256 = '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a'
for _path, _digest in ((LINK, LINK_SHA256), (EXCEPT, EXCEPT_SHA256)):
    assert hashlib.sha256(_path.read_bytes()).hexdigest() == _digest, f'{_path.name} source changed'

import address_link as AL  # noqa: E402  (pinned above)

GETTLS_NATIVE = 0x407D4C
GETTLS_IDR = '_unit1.@gettls'
GETTLS_SYMBOL = 'SysInit.@GetTls'
GETTLS_SIZE = 0x40
WITNESS = 'TlsWitness'
_EAX = {X86_REG_EAX, X86_REG_AX, X86_REG_AL, X86_REG_AH}
LinkFailure = AL.LinkFailure


def _fail(reason, detail=''):
    raise LinkFailure(reason, detail)


def _require(condition, reason, detail=''):
    if not condition:
        _fail(reason, detail)


# ---------------------------------------------------------------------------------------------------- TLS sites

def _call_target(ins):
    if ins.mnemonic == 'call' and len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM:
        return ins.operands[0].imm & 0xffffffff
    return None


def tls_sites(code, va, runtimes, pe=None):
    """[{call, instruction, offset, value}] for every `call @GetTls` of the body (offsets from the body start). The first
    eax-based memory operand after the call must be [eax + disp32]; no instruction in between may touch eax or branch."""
    runtimes = set(runtimes)
    ins = AL.decode(code, va)
    sites = []
    for k, call in enumerate(ins):
        if _call_target(call) not in runtimes:
            continue
        for use in ins[k + 1:]:
            mems = [op for op in use.operands if op.type == X86_OP_MEM and op.mem.base == X86_REG_EAX]
            if mems:
                op = mems[0]
                _require(len(mems) == 1 and not op.mem.index and not op.mem.segment and use.disp_size == 4
                         and op.mem.scale == 1, 'tls_access_shape', hex(use.address))
                field = use.address + use.disp_offset
                _require(pe is None or not AL.has_relocation(pe, field, 4), 'tls_field_relocated', hex(field))
                sites.append(dict(call=call.address - va, instruction=use.address - va, offset=field - va,
                                  value=op.mem.disp & 0xffffffff))
                break
            read, written = use.regs_access()
            _require(not (_EAX & (set(read) | set(written))) and not use.group(capstone.CS_GRP_JUMP)
                     and not use.group(capstone.CS_GRP_CALL) and not use.group(capstone.CS_GRP_RET)
                     and not use.group(capstone.CS_GRP_INT), 'tls_access_shape', hex(use.address))
        else:
            _fail('tls_access_shape', 'no access after ' + hex(call.address))
    return sites


# ---------------------------------------------------------------------------------------------------- identities

def native_tls(pe):
    """(start, size) of the image's TLS template from IMAGE_TLS_DIRECTORY (raw data + zero fill)."""
    entry = pe.OPTIONAL_HEADER.DATA_DIRECTORY[9]
    _require(entry.VirtualAddress and entry.Size >= 24, 'tls_directory_missing')
    start, end, _index, _callbacks, zero = struct.unpack('<5I', pe.get_data(entry.VirtualAddress, 20))
    _require(start <= end, 'tls_directory_shape')
    return start, end - start + zero


def tls_last(map_text, pe):
    """SysInit.TlsLast as the linker resolved it: its MAP address (DATA base + offset, modulo 2**32) is the size of the
    module's TLS block."""
    found = set(re.findall(r'^ 0002:([0-9A-F]{8})\s+TlsLast\s*$', map_text, re.M))
    _require(len(found) == 1, 'tls_last_unresolved')
    return (_data_base(pe) + int(found.pop(), 16)) & 0xffffffff


def _data_base(pe):
    data = [s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'data', b'.data')]
    _require(len(data) == 1, 'tls_data_section')
    return pe.OPTIONAL_HEADER.ImageBase + data[0].VirtualAddress


def gettls_identity(cc, compiled_va, n, idr_names=None, native_va=GETTLS_NATIVE, size=GETTLS_SIZE):
    """The compiled SysInit.@GetTls is the native routine: the IDR names it `_Unit1.@GetTls` (IDR's unit of SysInit:
    TlsGetValue/TlsSetValue imports, AllocTlsBuffer, GetTlsSize, InitThreadTLS) and both 64-byte extents decode to the
    same instructions with equal bytes outside their relocated and branch fields."""
    if idr_names is not None:
        _require(set(idr_names.get(GETTLS_IDR, ())) == {native_va}, 'gettls_idr_identity')
    a, b = AL.image_bytes(cc, compiled_va, size), AL.image_bytes(n, native_va, size)
    ia, ib = AL.decode(a, compiled_va), AL.decode(b, native_va)
    _require([i.size for i in ia] == [i.size for i in ib], 'gettls_body_differs')
    fa, fb = AL.address_fields(ia, compiled_va, cc), AL.address_fields(ib, native_va, n)
    shape = lambda fs: [(f.offset, f.width, f.kind, f.relative) for f in fs]
    _require(shape(fa) == shape(fb), 'gettls_body_differs')
    ma, mb = bytearray(a), bytearray(b)
    for f in fa:
        ma[f.offset:f.offset + f.width] = mb[f.offset:f.offset + f.width] = bytes(f.width)
    _require(ma == mb, 'gettls_body_differs')
    return native_va


def witness_source(symbols, array=WITNESS):
    """Program-file text for the compiled identities of `symbols` (qualified Unit.Var threadvars): a declaration line
    and the statements for the main block; the declaring units must be in the program's uses clause."""
    if not symbols:
        return '', ''
    # one one-element array per threadvar: a shared array's address is kept in a register (mov [ebx+4*j], eax) and
    # stores to plain program globals that are never read are removed with their lea (only the call stays)
    decl = 'var ' + ', '.join(f'{array}{j}' for j in range(len(symbols))) + ': array[0..0] of Pointer;'
    body = '\n'.join(f'  {array}{j}[0] := @{s};' for j, s in enumerate(symbols))
    return decl, body


def compiled_witness(cc, map_text, symbols, runtimes, array=WITNESS):
    """{symbol: {compiled_offset, witness_va, slot_va}} from the compiled entry body: for each j exactly one
    `call @GetTls; lea eax, [eax + disp32]; mov dword ptr [TlsWitness<j>], eax` (relocated store)."""
    slots = {}
    for j in range(len(symbols)):
        at = set(re.findall(r'^ 0002:([0-9A-F]{8})\s+' + re.escape(array) + str(j) + r'\s*$', map_text, re.M))
        _require(len(at) == 1, 'tls_witness_slot_unresolved', str(j))
        slots[_data_base(cc) + int(at.pop(), 16)] = j
    entry = cc.OPTIONAL_HEADER.ImageBase + cc.OPTIONAL_HEADER.AddressOfEntryPoint
    code_base = cc.OPTIONAL_HEADER.ImageBase + next(s for s in cc.sections if s.Characteristics & 0x20).VirtualAddress
    owners = [(code_base + int(lo, 16), code_base + int(lo, 16) + int(ln, 16)) for lo, ln in
              re.findall(r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE', map_text, re.M)]
    owner = [(lo, hi) for lo, hi in owners if lo <= entry < hi]
    _require(len(owner) == 1, 'tls_witness_entry_owner')
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    ins = list(md.disasm(AL.image_bytes(cc, entry, owner[0][1] - entry), entry))
    relocs = AL.relocation_types(cc)
    found = {}
    for a, b, c in zip(ins, ins[1:], ins[2:]):
        if _call_target(a) not in runtimes:
            continue
        if not (b.mnemonic == 'lea' and b.disp_size == 4 and len(b.operands) == 2 and b.operands[0].reg == X86_REG_EAX
                and b.operands[1].type == X86_OP_MEM and b.operands[1].mem.base == X86_REG_EAX
                and not b.operands[1].mem.index and not b.operands[1].mem.segment):
            continue
        if not (c.mnemonic == 'mov' and len(c.operands) == 2 and c.operands[1].type != X86_OP_MEM
                and c.operands[1].reg == X86_REG_EAX and c.operands[0].type == X86_OP_MEM
                and not c.operands[0].mem.base and not c.operands[0].mem.index and c.operands[0].size == 4):
            continue
        target = c.operands[0].mem.disp & 0xffffffff
        j = slots.get(target)
        if j is None:
            continue
        _require(relocs.get(c.address + c.disp_offset) == 3, 'tls_witness_store_relocation', hex(c.address))
        _require(not AL.has_relocation(cc, b.address + b.disp_offset, 4), 'tls_field_relocated', hex(b.address))
        _require(symbols[j] not in found, 'tls_witness_duplicate', symbols[j])
        found[symbols[j]] = dict(compiled_offset=b.operands[1].mem.disp & 0xffffffff, witness_va=a.address,
                                 slot_va=target)
    _require(set(found) == set(symbols), 'tls_witness_missing', ','.join(sorted(set(symbols) - set(found))))
    return found


def bind_threadvars(cc, map_text, n, declared, runtimes):
    """{compiled_offset: entry} for the declared threadvars ({qualified symbol: native VA}). Compiled offsets from the
    witness (inside the block below TlsLast, one per threadvar), native offsets from the native TLS template."""
    symbols = sorted(declared)
    witness = compiled_witness(cc, map_text, symbols, runtimes)
    last = tls_last(map_text, cc)
    start, size = native_tls(n)
    result = {}
    for s in symbols:
        w = witness[s]
        native = declared[s] - start
        _require(0 <= w['compiled_offset'] < last, 'tls_compiled_offset_range', s)
        _require(0 <= native < size, 'tls_native_offset_range', s)
        # distinct threadvars have distinct compiled offsets; several probe units may each declare their own copy of
        # one native threadvar, so injectivity towards the native block is required per body (_substitute)
        _require(w['compiled_offset'] not in result, 'tls_compiled_offset_shared', s)
        result[w['compiled_offset']] = dict(symbol=s, native_offset=native, native_va=declared[s], **w)
    return result


# ---------------------------------------------------------------------------------------------------- proof

class _View:
    """The compiled image with the body's bytes replaced by `data` (the substituted TLS displacements) for the inner
    proof; everything else is the image itself."""

    def __init__(self, pe, va, data):
        self._pe, self._lo, self._data = pe, va - pe.OPTIONAL_HEADER.ImageBase, bytes(data)

    def __getattr__(self, name):
        return getattr(self._pe, name)

    def get_data(self, rva=0, length=None):
        raw = bytearray(self._pe.get_data(rva, length))
        lo, hi = max(rva, self._lo), min(rva + len(raw), self._lo + len(self._data))
        if lo < hi:
            raw[lo - rva:hi - rva] = self._data[lo - self._lo:hi - self._lo]
        return bytes(raw)


def _substitute(code, at, cc, raw, va, n, runtimes, tls):
    left = tls_sites(code, at, runtimes, cc)
    right = tls_sites(raw, va, {GETTLS_NATIVE}, n)
    _require(left, 'tls_no_site')
    _require([(s['call'], s['instruction'], s['offset']) for s in left] ==
             [(s['call'], s['instruction'], s['offset']) for s in right], 'tls_site_layout_differs')
    forward, backward, sites = {}, {}, []
    out = bytearray(code)
    for a, b in zip(left, right):
        entry = tls.get(a['value'])
        _require(entry is not None, 'tls_unbound_offset', hex(a['value']))
        _require(entry['native_offset'] == b['value'], 'tls_binding_differs',
                 '%s %x -> %x, native %x' % (entry['symbol'], a['value'], entry['native_offset'], b['value']))
        _require(forward.setdefault(a['value'], b['value']) == b['value'], 'tls_mapping_not_function')
        _require(backward.setdefault(b['value'], a['value']) == a['value'], 'tls_mapping_not_injective')
        out[a['offset']:a['offset'] + 4] = b['value'].to_bytes(4, 'little')
        sites.append(dict(call=a['call'], instruction=a['instruction'], offset=a['offset'],
                          compiled_tls_offset=a['value'], native_tls_offset=b['value'], symbol=entry['symbol'],
                          native_va=entry['native_va']))
    witness = [dict(symbol=e['symbol'], compiled_tls_offset=d, witness_va=e['witness_va'], slot_va=e['slot_va'])
               for d, e in sorted(tls.items()) if d in forward]
    return bytes(out), sites, witness


def _runtimes(bindings):
    found = sorted(a for a, b in bindings.items() if b == GETTLS_NATIVE)
    _require(found, 'gettls_unbound')
    return found


def prove(code, at, cc, raw, va, n, bindings, tls, spans=(), finally_handlers=()):
    """d7-threadvar-tls-v1: the strict address_link proof of the body with its TLS displacements bound."""
    runtimes = _runtimes(bindings)
    norm, sites, witness = _substitute(code, at, cc, raw, va, n, runtimes, tls)
    view = _View(cc, at, norm)
    patches = AL.prove_body(norm, at, view, raw, va, n, bindings, spans=spans, finally_handlers=finally_handlers)
    ins = AL.decode(norm, at)
    handlers = sorted({_call_target(i) or (i.operands[0].imm & 0xffffffff) for i in ins
                       if i.mnemonic in ('jmp', 'call') and len(i.operands) == 1 and i.operands[0].type == X86_OP_IMM}
                      & {a for a, b in bindings.items() if b in finally_handlers})
    proof = dict(schema=1, cfg_profile=PROFILE, compiled_va=at, native_va=va, size=len(code),
                 compiled_sha256=AL.sha(code), native_sha256=AL.sha(raw), instruction_sizes=[i.size for i in ins],
                 patches=patches, compiled_finally_handlers=handlers)
    return _finish(proof, code, norm, sites, witness, runtimes)


def prove_except(code, at, cc, raw, va, n, bindings, tls, *, compiled_runtimes, native_runtimes):
    """d7-threadvar-tls-except-v1: the exception-frame proof (d7_except_dead_tail_link) with the TLS displacements
    bound."""
    import d7_except_dead_tail_link as DT
    runtimes = _runtimes(bindings)
    norm, sites, witness = _substitute(code, at, cc, raw, va, n, runtimes, tls)
    inner = DT.prove(norm, at, _View(cc, at, norm), raw, va, n, bindings, compiled_runtimes=compiled_runtimes,
                     native_runtimes=native_runtimes)
    _require(inner['compiled_sha256'] == AL.sha(norm), 'tls_inner_extent')
    proof = dict(inner, cfg_profile=EXCEPT_PROFILE, compiled_sha256=AL.sha(code))
    return _finish(proof, code, norm, sites, witness, runtimes)


def _finish(proof, code, norm, sites, witness, runtimes):
    proof.update(tls_normalized_sha256=AL.sha(norm), tls_sites=sites, tls_witness=witness,
                 tls_runtime=dict(compiled=list(runtimes), native=GETTLS_NATIVE))
    return proof


def check_witness(pe, witness, runtimes):
    """The recorded witness instructions of the compiled image still give each threadvar its recorded offset."""
    for w in witness:
        code = AL.image_bytes(pe, w['witness_va'], 5 + 6 + 5)
        ins = AL.decode(code, w['witness_va'])
        _require(len(ins) == 3 and _call_target(ins[0]) in set(runtimes), 'tls_witness_changed', w['symbol'])
        lea, store = ins[1], ins[2]
        _require(lea.mnemonic == 'lea' and lea.bytes[:2] == b'\x8d\x80' and
                 struct.unpack_from('<I', lea.bytes, 2)[0] == w['compiled_tls_offset'], 'tls_witness_changed',
                 w['symbol'])
        _require(store.bytes[:1] == b'\xa3' and struct.unpack_from('<I', store.bytes, 1)[0] == w['slot_va'] and
                 AL.relocation_types(pe).get(store.address + 1) == 3, 'tls_witness_changed', w['symbol'])


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay: the fresh body's TLS sites and the image's witness must give the recorded compiled offsets;
    the recorded native offsets are written and the inner proof is replayed on that body."""
    profile = proof.get('cfg_profile')
    _require(profile in (PROFILE, EXCEPT_PROFILE), 'tls_profile_changed')
    _require((va, native_va, len(code)) == (proof['compiled_va'], proof['native_va'], proof['size']),
             'tls_replay_identity')
    if not allow_changes:
        _require(AL.sha(code) == proof['compiled_sha256'], 'compiled_body_changed')
    runtimes = proof['tls_runtime']['compiled']
    _require(proof['tls_runtime']['native'] == GETTLS_NATIVE, 'tls_runtime_changed')
    check_witness(pe, proof['tls_witness'], runtimes)
    recorded = {w['compiled_tls_offset']: w['symbol'] for w in proof['tls_witness']}
    sites = tls_sites(code, va, runtimes, pe)
    _require([(s['call'], s['instruction'], s['offset'], s['value']) for s in sites] ==
             [(s['call'], s['instruction'], s['offset'], s['compiled_tls_offset']) for s in proof['tls_sites']],
             'tls_sites_changed')
    _require(all(recorded.get(s['compiled_tls_offset']) == s['symbol'] for s in proof['tls_sites']),
             'tls_witness_changed')
    norm = bytearray(code)
    for s in proof['tls_sites']:
        norm[s['offset']:s['offset'] + 4] = s['native_tls_offset'].to_bytes(4, 'little')
    norm = bytes(norm)
    if not allow_changes:
        _require(AL.sha(norm) == proof['tls_normalized_sha256'], 'tls_normalized_body_changed')
    inner = dict(proof, compiled_sha256=AL.sha(norm) if allow_changes else proof['tls_normalized_sha256'])
    view = _View(pe, va, norm)
    if profile == PROFILE:
        return AL.replay_link(norm, va, view, native_va, inner, allow_changes)
    import d7_except_dead_tail_link as DT
    inner['cfg_profile'] = DT.PROFILE
    return DT.replay(norm, va, view, native_va, inner, allow_changes)


# ---------------------------------------------------------------------------------------------------- sources

_KEYWORDS = r'(?:implementation|interface|function|procedure|constructor|destructor|var|const|type|begin|uses|' \
            r'threadvar|resourcestring|initialization|finalization|end)\b'


def interface_threadvars(text):
    """Names declared in the interface `threadvar` sections of a unit source (comments removed)."""
    clean = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', ' ', text, flags=re.S)
    head = re.split(r'\bimplementation\b', clean, maxsplit=1, flags=re.I)[0]
    names = []
    for block in re.finditer(r'\bthreadvar\b(.*?)(?=\b' + _KEYWORDS + r'|\Z)', head, re.S | re.I):
        for decl in block.group(1).split(';'):
            if ':' in decl:
                names += [x.strip() for x in decl.split(':', 1)[0].split(',') if x.strip()]
    return names


def declared_threadvars(units, binds=None):
    """{qualified Unit.Var: native VA} for the interface threadvars of `units` ({unit: text}) named dep_XXXXXXXX or
    bound explicitly in `binds` (qualified name -> native VA)."""
    binds = {k.lower(): v for k, v in (binds or {}).items()}
    out = {}
    for unit, text in units.items():
        for name in interface_threadvars(text):
            q = f'{unit}.{name}'
            m = re.fullmatch(r'dep_([0-9A-Fa-f]{8})', name)
            if q.lower() in binds:
                va = binds[q.lower()]
                _require(m is None or int(m.group(1), 16) == va, 'tls_declared_binding_conflict', q)
            elif m:
                va = int(m.group(1), 16)
            else:
                continue
            out[q] = va
    return out
