"""Version 1 profile of the RTL's hand-written exception dispatchers: d7-rtl-except-handler-v1.

System._HandleAnyException (00404A68) and System._HandleOnException (00404B94) are BASM routines that the runtime enters
as the language exception handler of a Delphi try/except frame. Each combines four constructs that four accepted
profiles admit one at a time, plus two the RTL alone uses:

* in-body asm labels used as immediates (`push offset @@returnAddress`, `mov [edi].TExcFrame.desc, offset
  @@exceptFinally`) and the code right after the handler thunk at such a label (d7-basm-label-entry-v1); here the
  thunk is `jmp _HandleFinally` (00404D1C), whose runtime enters the code right after the jmp exactly like the two
  exception runtimes do (`ADD ECX, TExcDesc.instructions; CALL ECX`), so @HandleFinally joins the label-entry runtime set;
* explicit FS access to the SEH chain (`mov ebx, fs:[ebx]`, d7-basm-seh-bounds-v1);
* the threadvar RaiseListPtr through `call SysInit.@GetTls` (d7-threadvar-tls-v1), here with two accesses per call
  (`push [eax].RaiseListPtr; mov [eax].RaiseListPtr, esp`, and the pop in @@destroyExcept);
* `call edx` (ExceptObjProc held in a register; the accepted walks admit register calls);
* new: a call through a relocated procedure-variable cell, `call dword ptr [RtlUnwindProc]`, and
* new: the computed jump into the exception descriptor's handler code that leaves the routine, `jmp ebx` /
  `jmp dword ptr [ebx+4]` (BASM indirect profiles admit a computed jump only with a table or with a dead end-RET).

The walk is d7-basm-label-entry-v1's (the SHA-pinned d7_basm_seh_bounds over d7_basm_bounds over the frozen regex-62
walk, with label entries) with exactly these edits:

* `call dword ptr [abs]` with a HIGHLOW relocation on the displacement, no base, index or segment register, whose cell
  lies outside every executable section (a data cell: a procedure variable) is an ordinary returning call; its operand
  is an ordinary `image_memory` address field of the strict proof (bound to the native cell like every variable);
* `jmp reg32` or `jmp dword ptr [reg32 + disp8]` (no index, no segment, displacement below 0x100, no relocation in the
  instruction) is a computed terminal jump: no successor in the walk or in the closed CFG (shape `computed`); the
  body needs at least one, at least one label entry and at least one explicit FS access;
* the label-entry runtime set is @HandleAnyException, @HandleOnException and @HandleFinally (native 00404A68, 00404B94,
  00404D1C; the compiled addresses bound to them).

The proof: the routine is an `asm` routine in its Pascal source; every `call @GetTls` site of the body is mapped (a
site's accesses are all `[eax + disp32]` operands after the call up to the first instruction that writes eax or
transfers control; any other read of eax in between refuses) and each access's compiled TLS offset is replaced by the
native offset bound through the carrier witness (d7_tls_link.bind_threadvars, one-to-one, the same site layout in both
images); on that normalized body both walks must agree (bytes, labels, computed jumps, FS accesses), and the pinned
address_link.prove_body (by SHA-256) with the closed CFG of the walk (label continuations, computed terminal jumps)
binds every address operand and compares every other byte. The receipt carries the TLS sites and witness, the labels,
the computed jumps and the compiled exception runtimes; `replay` re-derives the sites and the witness from the freshly
compiled image, writes the native TLS offsets and replays the strict proof.
"""
import hashlib
from pathlib import Path
import types

import capstone
from capstone.x86_const import X86_OP_MEM, X86_OP_REG, X86_REG_AH, X86_REG_AL, X86_REG_AX, X86_REG_EAX

import d7_basm_label_entry as LABEL
import d7_basm_seh_bounds as SEH
import d7_tls_link as TLS
from address_link import LinkFailure, decode, has_relocation, sha

PROFILE = 'd7-rtl-except-handler-v1'
HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_label_entry.py': 'd4fdd5fb1733daa205cd6ee212dd462e244457690f0e5915605ceb3514e14303',
        'd7_basm_seh_bounds.py': '2476eedc7fcfa0ff1c26530e45b22889fa77d0902706ae2e59b117689febf087',
        'd7_tls_link.py': '275d75475419ba151553e281e1c295a949f6752b6de0b41c331967a96ea466f0'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'
FINALLY = 0x404D1C
EXCEPT_RUNTIMES = (0x404A68, 0x404B94, FINALLY)  # native @HandleAnyException, @HandleOnException, @HandleFinally
DISP_LIMIT = 0x100
_EAX = {X86_REG_EAX, X86_REG_AX, X86_REG_AL, X86_REG_AH}


def computed_jump(q):
    """`jmp reg32` / `jmp dword ptr [reg32 + disp8]`: a computed jump leaving the routine (relocations checked by the
    walk)."""
    if q.mnemonic != 'jmp' or len(q.operands) != 1 or q.operands[0].size != 4:
        return False
    op = q.operands[0]
    if op.type == X86_OP_REG:
        return True
    return (op.type == X86_OP_MEM and bool(op.mem.base) and not op.mem.index and not op.mem.segment
            and 0 <= op.mem.disp < DISP_LIMIT)


def procvar_call(q, pe, relocs):
    """`call dword ptr [abs]` through a relocated cell outside every executable section (a procedure variable)."""
    if q.mnemonic != 'call' or len(q.operands) != 1:
        return False
    op = q.operands[0]
    if op.type != X86_OP_MEM or op.size != 4 or op.mem.base or op.mem.index or op.mem.segment:
        return False
    if relocs.get(q.address + q.disp_offset) != 3:
        return False
    section = pe.get_section_by_rva((op.mem.disp & 0xffffffff) - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and not section.Characteristics & 0x20000000


_LINK_EDITS = LABEL._LINK_EDITS + (
    ("            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:\n"
     "                raise LinkFailure('indirect_jump_requires_table_proof', hex(at))\n",
     "            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:\n"
     "                # d7-rtl-except-handler-v1: a computed jump into the exception descriptor leaves the routine\n"
     "                if computed_jump(ins):\n"
     "                    continue\n"
     "                raise LinkFailure('indirect_jump_requires_table_proof', hex(at))\n"),
)
link = types.ModuleType('address_link_rtl_except')
link.__file__ = str(LABEL.LINK)
link.EXCEPT_RUNTIMES = frozenset(EXCEPT_RUNTIMES)
link.computed_jump = computed_jump
exec(compile(LABEL._text(LABEL.LINK, LABEL.LINK_SHA256, _LINK_EDITS), str(LABEL.LINK) + ' [rtl except handler]', 'exec'),
     link.__dict__)

_WALK_EDITS = (
    ("    labels = set()\n", "    labels = set(); computed = set()\n"),
    ("            else: require(call and op.size == 4 and (op.type == X86_OP_REG or op.type == X86_OP_MEM and "
     "(op.mem.base or op.mem.index)), 'indirect_jump_or_call')\n",
     "            else:\n"
     "                # d7-rtl-except-handler-v1: a computed jump leaving the routine (no successor)\n"
     "                if computed_jump(q) and not any(a in relocs for a in range(at, at + q.size)):\n"
     "                    computed.add(at); continue\n"
     "                # d7-rtl-except-handler-v1: a call through a relocated procedure-variable cell returns\n"
     "                require(call and op.size == 4 and (op.type == X86_OP_REG or op.type == X86_OP_MEM and "
     "(op.mem.base or op.mem.index) or procvar_call(q, pe, relocs)), 'indirect_jump_or_call')\n"),
    ("    require(bool(labels), 'no_label_entry')\n",
     "    require(bool(labels), 'no_label_entry')\n    require(bool(computed), 'no_computed_jump')\n"),
    ("labels=[a-start for a in sorted(labels)], ", "labels=[a-start for a in sorted(labels)], "
     "computed=[a-start for a in sorted(computed)], "),
)


def _load_walk():
    basm = SEH.BASM_FILE.read_bytes()
    assert hashlib.sha256(basm).hexdigest() == SEH.BASM_SHA256, 'pinned d7_basm_bounds source changed'
    edits = tuple((o, n.replace(repr(SEH.BASM.PROFILE), repr(PROFILE))) for o, n in SEH.BASM.EDITS)
    edits += ((SEH._SEGMENT_OLD, SEH._SEGMENT_NEW), (SEH._SEEN_OLD, SEH._SEEN_NEW), (SEH._RESULT_OLD, SEH._RESULT_NEW),
              (SEH._CHECK_OLD, SEH._CHECK_NEW)) + LABEL._WALK_EDITS + _WALK_EDITS
    module = types.ModuleType('d7_rtl_except_handler_impl')
    module.__file__ = str(SEH.SOURCE)
    module.BASM_EXTRA, module.BASM_STRING = SEH.BASM.BASM, frozenset(SEH.BASM._STRING)
    module.seh_fs_access = SEH.seh_fs_access
    module.computed_jump, module.procvar_call = computed_jump, procvar_call
    text = LABEL._text(SEH.SOURCE, SEH.SOURCE_SHA256, edits)
    old = ('from address_link import (LinkFailure, image_bytes, relocation_types, decode,\n'
           '                          address_fields, closed_cfg, image_contains)\n')
    assert text.count(old) == 1
    text = text.replace(old, 'from address_link import (LinkFailure, image_bytes, relocation_types, decode,\n'
                             '                          address_fields, image_contains)\n', 1)
    exec(compile(text, str(SEH.SOURCE) + ' [rtl except handler]', 'exec'), module.__dict__)
    module.closed_cfg = link.closed_cfg
    assert module.PROFILE == PROFILE
    return module


_walk = _load_walk()


def _fail(reason, detail=''):
    raise LinkFailure(reason, detail)


def _require(condition, reason, detail=''):
    if not condition:
        _fail(reason, detail)


def bounded(pe, start, upper, handler, except_handlers):
    """The walk: (code, shape) with shape `labels`, `computed`, `seh_fs`; `except_handlers` are this image's exception
    runtimes (EXCEPT_RUNTIMES natively, the compiled addresses bound to them)."""
    _walk.EXCEPT_HANDLERS = frozenset(except_handlers)
    return _walk.bounded(pe, start, upper, handler)


def compiled_except_handlers(bindings, code=None, va=None):
    """The compiled addresses bound to EXCEPT_RUNTIMES; with a body, only those it jumps to directly."""
    found = sorted(a for a, b in bindings.items() if b in EXCEPT_RUNTIMES)
    if code is None:
        return found
    used = {i.operands[0].imm & 0xffffffff for i in decode(code, va)
            if i.mnemonic == 'jmp' and len(i.operands) == 1 and i.operands[0].type == 2}  # X86_OP_IMM
    return [a for a in found if a in used]


def tls_sites(code, va, runtimes, pe=None):
    """[{call, accesses: [{instruction, offset, value}]}] per `call @GetTls` (offsets from the body start): every
    `[eax + disp32]` operand after the call up to the first instruction that writes eax or transfers control; any other
    read of eax in between, or a site without access, refuses."""
    runtimes = set(runtimes)
    ins = decode(code, va)
    sites = []
    for k, call in enumerate(ins):
        if TLS._call_target(call) not in runtimes:
            continue
        accesses = []
        for use in ins[k + 1:]:
            if use.group(capstone.CS_GRP_JUMP) or use.group(capstone.CS_GRP_CALL) or use.group(capstone.CS_GRP_RET) \
                    or use.group(capstone.CS_GRP_INT):
                break
            mems = [op for op in use.operands if op.type == X86_OP_MEM and op.mem.base == X86_REG_EAX]
            read, written = use.regs_access()
            if mems:
                op = mems[0]
                _require(len(mems) == 1 and not op.mem.index and not op.mem.segment and use.disp_size == 4
                         and op.mem.scale == 1, 'rtl_tls_access_shape', hex(use.address))
                _require(not any(o.type == X86_OP_REG and o.reg in _EAX for o in use.operands), 'rtl_tls_access_shape',
                         hex(use.address))
                field = use.address + use.disp_offset
                _require(pe is None or not has_relocation(pe, field, 4), 'rtl_tls_field_relocated', hex(field))
                accesses.append(dict(instruction=use.address - va, offset=field - va, value=op.mem.disp & 0xffffffff))
            else:
                _require(not _EAX & set(read), 'rtl_tls_access_shape', hex(use.address))
            if _EAX & set(written):
                break
        _require(accesses, 'rtl_tls_access_shape', 'no access after ' + hex(call.address))
        sites.append(dict(call=call.address - va, accesses=accesses))
    return sites


def _flat(sites):
    return [(s['call'], a['instruction'], a['offset']) for s in sites for a in s['accesses']]


def _substitute(code, at, cc, raw, va, n, runtimes, tls):
    left = tls_sites(code, at, runtimes, cc)
    right = tls_sites(raw, va, {TLS.GETTLS_NATIVE}, n)
    _require(left, 'rtl_tls_no_site')
    _require(_flat(left) == _flat(right), 'rtl_tls_site_layout_differs')
    forward, backward, out, records = {}, {}, bytearray(code), []
    for s, t in zip(left, right):
        for a, b in zip(s['accesses'], t['accesses']):
            entry = tls.get(a['value'])
            _require(entry is not None, 'rtl_tls_unbound_offset', hex(a['value']))
            _require(entry['native_offset'] == b['value'], 'rtl_tls_binding_differs',
                     '%s %x -> %x, native %x' % (entry['symbol'], a['value'], entry['native_offset'], b['value']))
            _require(forward.setdefault(a['value'], b['value']) == b['value'], 'rtl_tls_mapping_not_function')
            _require(backward.setdefault(b['value'], a['value']) == a['value'], 'rtl_tls_mapping_not_injective')
            out[a['offset']:a['offset'] + 4] = b['value'].to_bytes(4, 'little')
            records.append(dict(call=s['call'], instruction=a['instruction'], offset=a['offset'],
                                compiled_tls_offset=a['value'], native_tls_offset=b['value'], symbol=entry['symbol'],
                                native_va=entry['native_va']))
    witness = [dict(symbol=e['symbol'], compiled_tls_offset=d, witness_va=e['witness_va'], slot_va=e['slot_va'])
               for d, e in sorted(tls.items()) if d in forward]
    return bytes(out), records, witness


def _gettls(bindings):
    found = sorted(a for a, b in bindings.items() if b == TLS.GETTLS_NATIVE)
    _require(found, 'rtl_gettls_unbound')
    return found


def prove(code, at, cpe, raw, va, npe, bindings, tls, spans=(), source=None, routine=None, compiled_finally=0):
    """The receipt of d7-rtl-except-handler-v1 (see the module docstring), or LinkFailure."""
    if source is None or routine is None or not SEH.basm_routine(source, routine):
        _fail('rtl_except_not_basm_routine', str(routine))
    runtimes = _gettls(bindings)
    norm, sites, witness = _substitute(code, at, cpe, raw, va, npe, runtimes, tls)
    view = TLS._View(cpe, at, norm)
    cfs, nfs = SEH.seh_instructions(norm, at, view), SEH.seh_instructions(raw, va, npe)
    _require(cfs and cfs == nfs, 'rtl_except_fs_accesses_differ')
    chandlers = compiled_except_handlers(bindings)
    ccode, cshape = bounded(view, at, at + len(code), compiled_finally, chandlers)
    ncode, nshape = bounded(npe, va, va + len(raw), FINALLY, EXCEPT_RUNTIMES)
    _require(ccode == norm and ncode == raw, 'rtl_except_walk_extent')
    _require(cshape['labels'] == nshape['labels'] and cshape['labels'], 'rtl_except_labels_differ')
    _require(cshape['computed'] == nshape['computed'] and cshape['computed'], 'rtl_except_computed_jumps_differ')
    patches = link.prove_body(norm, at, view, raw, va, npe, bindings, spans=spans, finally_handlers=[FINALLY])
    return dict(schema=1, cfg_profile=PROFILE, compiled_va=at, native_va=va, size=len(code), compiled_sha256=sha(code),
                native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(norm, at)], patches=patches,
                compiled_finally_handlers=sorted(k for k, v in bindings.items() if v == FINALLY),
                compiled_except_handlers=compiled_except_handlers(bindings, norm, at),
                labels=nshape['labels'], computed=nshape['computed'], seh_fs=nfs,
                tls_normalized_sha256=sha(norm), tls_sites=sites, tls_witness=witness,
                tls_runtime=dict(compiled=list(runtimes), native=TLS.GETTLS_NATIVE))


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay: the fresh body's TLS sites and the image's witness give the recorded compiled offsets; the
    recorded native offsets are written; the walk gives the recorded labels and computed jumps; the pinned replay_link
    (closed CFG with the label continuations and computed jumps) replays the strict proof; the FS accesses stay."""
    _require(proof.get('cfg_profile') == PROFILE, 'rtl_except_profile_changed')
    _require((va, native_va, len(code)) == (proof['compiled_va'], proof['native_va'], proof['size']),
             'rtl_except_replay_identity')
    if not allow_changes:
        _require(sha(code) == proof['compiled_sha256'], 'compiled_body_changed')
    runtimes = proof['tls_runtime']['compiled']
    _require(proof['tls_runtime']['native'] == TLS.GETTLS_NATIVE, 'rtl_tls_runtime_changed')
    TLS.check_witness(pe, proof['tls_witness'], runtimes)
    recorded = {w['compiled_tls_offset']: w['symbol'] for w in proof['tls_witness']}
    fresh = [(s['call'], a['instruction'], a['offset'], a['value']) for s in tls_sites(code, va, runtimes, pe)
             for a in s['accesses']]
    _require(fresh == [(s['call'], s['instruction'], s['offset'], s['compiled_tls_offset']) for s in proof['tls_sites']],
             'rtl_tls_sites_changed')
    _require(all(recorded.get(s['compiled_tls_offset']) == s['symbol'] for s in proof['tls_sites']), 'rtl_tls_witness_changed')
    norm = bytearray(code)
    for s in proof['tls_sites']:
        norm[s['offset']:s['offset'] + 4] = s['native_tls_offset'].to_bytes(4, 'little')
    norm = bytes(norm)
    if not allow_changes:
        _require(sha(norm) == proof['tls_normalized_sha256'], 'rtl_tls_normalized_body_changed')
    view = TLS._View(pe, va, norm)
    _, shape = bounded(view, va, va + len(norm), proof['compiled_finally_handlers'][0] if proof['compiled_finally_handlers'] else 0,
                       proof['compiled_except_handlers'])
    _require(shape['labels'] == proof['labels'] and shape['computed'] == proof['computed'], 'rtl_except_walk_changed')
    inner = dict(proof, compiled_sha256=sha(norm) if allow_changes else proof['tls_normalized_sha256'])
    result = link.replay_link(norm, va, view, native_va, inner, allow_changes)
    cfs = SEH.seh_instructions(norm, va, view)
    _require(cfs and cfs == proof['seh_fs'] and all(result[o:o + len(h) // 2].hex() == h for o, h in cfs),
             'rtl_except_fs_replay_changed')
    return result
