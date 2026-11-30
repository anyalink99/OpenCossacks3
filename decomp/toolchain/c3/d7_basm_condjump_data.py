"""Version 1 BASM bodies with inline data: d7-basm-condjump-bounds-v1 (the frozen regex-62 walk with the btr, BASM and
external conditional jump edits) where the bytes no instruction reaches are proved as data of the body.

Hand-written Delphi assembler keeps constants inside the routine: `@@zeroByte: DB 0` (System._LStrToPChar), a zero
WideChar (_WStrToPWChar), x87 power tables after the code (_Pow10), a DD power table and a DD vector of local entry
points with string templates (SysUtils.FloatToDecimal / FloatToText), and explicit `nop` alignment after a `ret`
(FastMM4). The frozen walk requires the linear decode of the body to equal the walk, so these bodies fail with
`regex62_unowned_bytes` / `incomplete_decode`, and prove_body/replay_link (linear decode, instruction-only fields)
cannot prove them, although every byte is compiled.

This module loads the frozen source (SHA-256 checked) with the edits of d7_basm_condjump_bounds (itself pinning
d7_basm_bounds) and replaces only the walk's final ownership step:

* the walk may start at extra entries: the internal targets of relocated pointer cells in the data (a DD vector of
  local labels, called through `call reg`) are code entries. They are found one at a time (see `bounded`); in the
  final walk every extra entry is the target of a relocated cell of the final data, and every internal cell target is a
  walked instruction start, so the code/data split is self-consistent;
* every byte of [start, end) that no walked instruction covers is inline data. `end` is the end of the last instruction,
  or the bound itself (MAP extent / chosen native extent) when an address field of the body (instruction operand or
  data cell) points past the last instruction (tables after the code). At least one data byte is required (other
  bodies keep their profiles). Unreferenced bytes after the last instruction stay outside the body;
* every base relocation whose dword is not inside an instruction must be a HIGHLOW cell lying wholly in the data, not
  overlapping another relocation, pointing into the image;
* every absolute address field of an instruction that points into the body names an instruction start or a data byte;
  only a based/indexed displacement (a table base such as `[edi+eax*4+Table-4]`) may name any byte of the body.
  Branch and call targets inside the body are walked instructions by construction, and no edge falls into data.

Conditional jumps into other routines are admitted exactly as in d7_basm_condjump_bounds (executable target, bound in
the proof). `loop`/`jecxz` keep the frozen treatment (a separate rule).

The proof (`prove`) walks both images and requires the same instruction layout, data runs, cell offsets and frames;
it binds every instruction field as prove_body does (internal targets at the same offset; external ones by pinned
binding, typed span or literal identity) and every data cell like an absolute field (internal: the same instruction
offset; external: pinned binding or typed span). After linking, the compiled body must equal the native body byte for
byte, so every data byte outside a relocated cell is identical. `replay` re-walks the compiled body, requires the
recorded layout and fields, applies the patches and checks their dependencies. Profile `d7-basm-inline-data-v1`;
installed rows carry it as `cfg_profile` and replay through this module.
"""
import struct

from address_link import (LinkFailure, Field, ansi_literal, image_bytes, readonly_literal, resource_string_identity,
                          sha)
import d7_basm_condjump_bounds as CJ

PROFILE = 'd7-basm-inline-data-v1'
CELL = 'd7_basm_data_cell'
# failures of the other bounds/proofs that a body with inline data produces
ERRORS = ('unowned_bytes', 'incomplete_decode', 'unresolved_address_identity', 'external_jump')
_SIGNATURE = ("def bounded(pe, start, upper, handler):\n", "def bounded(pe, start, upper, handler, entries=()):\n")
_PENDING = ("    pending = deque([start] + [f[k] for f in frames for k in ['handler', 'continuation']])\n",
            "    pending = deque([start] + [f[k] for f in frames for k in ['handler', 'continuation']] + list(entries))\n")
_OWNED = ("    code = raw[:end-start]\n"
          "    require([q.address for q in decode(code, start)] == [q.address for q in instructions], 'unowned_bytes')\n"
          "    fields = address_fields(instructions, start, pe)\n",
          "    fields = address_fields(instructions, start, pe)\n"
          "    end, data, cells = _inline_data(pe, raw, start, upper, end, instructions, fields, entries)\n"
          "    code = raw[:end-start]\n")
_CLOSED = ("    closed_cfg(instructions, start, fields, [handler] if frames else [])\n",
           "    _inline_targets(start, end, instructions, fields, data)\n")
_RETURN = ("fields=[vars(f) for f in fields])\n", "fields=[vars(f) for f in fields], data=data, cells=cells)\n")
EDITS = tuple((o, n.replace(repr(CJ.PROFILE), repr(PROFILE))) for o, n in CJ.EDITS) + (
    _SIGNATURE, _PENDING, _OWNED, _CLOSED, _RETURN)
_HELPER = '''
from bisect import bisect_left


class InlineDataEntries(Exception):
    """d7-basm-inline-data-v1: relocated code pointers in unreached bytes name entries the walk has not started from."""
    def __init__(self, targets):
        super().__init__(sorted(targets))
        self.targets = frozenset(targets)


def _inline_data(pe, raw, start, upper, end, instructions, fields, entries):
    """d7-basm-inline-data-v1: the bytes of the body that no walked instruction covers are inline data (see
    d7_basm_condjump_data). Returns the body end, the data runs [offset, length] and the relocated data cell offsets."""
    def require(ok, label):
        if not ok: raise LinkFailure('regex62_inline_data_' + label)
    starts = {q.address for q in instructions}
    code = {k for q in instructions for k in range(q.address, q.address + q.size)}
    relocs = relocation_types(pe)
    addresses = pe._c3_relocation_addresses

    def cells_before(end):
        found = []
        for at in addresses[bisect_left(addresses, start - 3):bisect_left(addresses, end)]:
            if at in code:
                continue  # inside an instruction: address_fields owns it (an address operand or a refusal)
            require(relocs[at] == 3 and all(start <= k < end and k not in code for k in range(at, at + 4)), 'cell_layout')
            require(not any(k in relocs for k in range(at + 1, at + 4)), 'cell_overlap')
            target = struct.unpack_from('<I', raw, at - start)[0]
            require(image_contains(pe, target), 'cell_target_outside_image')
            found.append((at, target))
        return found
    # bytes after the last instruction belong to the body only when an address field of the body (an instruction
    # operand or a relocated cell of the data before them) points into them; the body then runs to the bound
    if any(not f.relative and end <= f.target < upper for f in fields) or any(end <= t < upper for _, t in cells_before(end)):
        end = upper
    data = [k for k in range(start, end) if k not in code]
    require(data, 'required')
    cells = cells_before(end)
    more = {t for _, t in cells if start <= t < end and t not in starts}  # code pointers into the body: entries
    cells = [at - start for at, _ in cells]
    if more:
        raise InlineDataEntries(more)
    runs = []
    for k in data:
        if runs and runs[-1][0] + runs[-1][1] == k - start:
            runs[-1][1] += 1
        else:
            runs.append([k - start, 1])
    return end, runs, cells


def _inline_targets(start, end, instructions, fields, data):
    """d7-basm-inline-data-v1: an absolute address field pointing into the body names an instruction start or a data
    byte; a based/indexed displacement (table base) may name any byte of the body. Internal branch targets and cell
    targets are walked instructions by construction."""
    starts = {q.address for q in instructions}
    inline = {start + o + k for o, n in data for k in range(n)}
    for f in fields:
        if f.relative or not start <= f.target < end:
            continue
        based = f.kind == 'image_memory' and not f.read_width
        if not (based or f.target in starts or f.target in inline):
            raise LinkFailure('regex62_inline_data_target_inside_instruction', hex(f.target))
'''


def _load():
    module = CJ.namespace('d7_basm_condjump_data_impl')
    exec(compile(CJ.source_text(EDITS) + _HELPER, str(CJ.SOURCE) + ' [basm inline data]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """(code, shape): the walk from the start, the frames and the relocated code pointers of the data.

    The extra entries are found one at a time: of the internal targets of relocated cells in the unreached bytes, the
    first (by address) from which the walk does not fail is added, and the body is walked again. A relocation in the
    unreached bytes may be the address operand of an instruction that a later entry reaches (FloatToText's LEA of its
    template table), so a target found that way can be spurious: when the walk closes, every extra entry must be named
    by a relocated cell of the final data; unnamed entries are dropped once and the walk must then close with no new
    pointer. The result is self-consistent whatever the search order: every internal cell target of the final data is
    a walked instruction and every extra entry is such a target."""
    global _impl
    if _impl is None:
        _impl = _load()
    walk = lambda extra: _impl.bounded(pe, start, upper, handler, tuple(sorted(extra)))
    entries, settled = frozenset(), False
    while True:
        try:
            code, shape = walk(entries)
        except _impl.InlineDataEntries as more:
            if settled:
                raise LinkFailure('regex62_inline_data_entries')
            first = None
            for target in sorted(more.targets):
                try:
                    walk(entries | {target})
                except _impl.InlineDataEntries:
                    pass
                except LinkFailure as failure:
                    first = first or failure
                    continue  # no code starts there (yet): the next pointer
                entries = entries | {target}
                break
            else:
                raise first  # no pointer starts walkable code: the walk's own refusal from the first one
            continue
        pointers = {struct.unpack_from('<I', code, c)[0] for c in shape['cells']}
        if entries <= pointers:
            return code, shape
        if settled:
            raise LinkFailure('regex62_inline_data_entries')
        entries, settled = entries & pointers, True


def _layout(shape, start):
    """The position-independent layout of a walked body: instructions, data runs, data cells, frames."""
    frames = [{k: v - start for k, v in sorted(f.items())} for f in shape['frames']]
    return dict(size=shape['size'], instructions=[list(x) for x in shape['instructions']],
                data=[list(x) for x in shape['data']], cells=list(shape['cells']), frames=frames)


def _fields(shape, code):
    fields = [Field(**f) for f in shape['fields']]
    fields += [Field(c, 4, CELL, struct.unpack_from('<I', code, c)[0], False) for c in shape['cells']]
    return sorted(fields, key=lambda f: f.offset)


def _row(f):
    return (f.offset, f.width, f.kind, f.relative, f.read_width, f.literal_read)


def prove(compiled_code, compiled_va, compiled_pe, native_code, native_va, native_pe, bindings, spans=(),
          finally_handlers=(0x404D1C,)):
    """Receipt of the strict proof that the linked compiled body equals the native body (see the module text)."""
    if len(compiled_code) != len(native_code):
        raise LinkFailure('body_size_differs')
    handler = finally_handlers[0] if finally_handlers else None
    compiled_handlers = sorted(k for k, v in bindings.items() if handler is not None and v == handler)
    if len(compiled_handlers) > 1:
        raise LinkFailure('inline_data_ambiguous_finally_handler')
    chandler = compiled_handlers[0] if compiled_handlers else None
    code, cshape = bounded(compiled_pe, compiled_va, compiled_va + len(compiled_code), chandler)
    raw, nshape = bounded(native_pe, native_va, native_va + len(native_code), handler)
    if code != compiled_code or raw != native_code:
        raise LinkFailure('inline_data_extent_differs')
    left = _layout(cshape, compiled_va)
    if left != _layout(nshape, native_va):
        raise LinkFailure('inline_data_layout_differs')
    old, new = _fields(cshape, compiled_code), _fields(nshape, native_code)
    if [_row(f) for f in old] != [_row(f) for f in new]:
        raise LinkFailure('address_operand_layout_differs')
    starts = {o for o, s in left['instructions']}
    owner = {o + k: o + s for o, s in left['instructions'] for k in range(s)}
    linked, patches = bytearray(compiled_code), []
    for l, r in zip(old, new):
        evidence = dependency = None
        if compiled_va <= l.target < compiled_va + len(compiled_code):
            offset = l.target - compiled_va
            if r.target == native_va + offset:
                if offset in starts:
                    evidence = 'same_internal_instruction'
                elif not l.relative and l.kind != CELL:
                    evidence = 'same_internal_data'  # a data byte or a table base, checked by the walk
        elif bindings.get(l.target) == r.target:
            evidence = 'pinned_symbol_binding'
        elif not l.relative:
            owners = [s for s in spans if s['rebuilt'] <= l.target < s['rebuilt'] + s['size']
                      and s['native'] + l.target - s['rebuilt'] == r.target
                      and l.target - s['rebuilt'] + max(l.read_width, 1) <= s['size']]
            if len(owners) == 1:
                evidence = 'typed_symbol_span_' + str(owners[0]['size'])
        if evidence is None and l.literal_read and l.kind == 'image_memory':
            a, b = readonly_literal(compiled_pe, l.target, l.read_width), readonly_literal(native_pe, r.target, r.read_width)
            if a is not None and a == b:
                evidence = 'readonly_literal_' + sha(a)
                dependency = {'va': l.target, 'size': len(a), 'sha256': sha(a)}
        if evidence is None and l.kind == 'image_immediate':
            a, b = ansi_literal(compiled_pe, l.target), ansi_literal(native_pe, r.target)
            if a is not None and a == b:
                evidence = 'immortal_ansi_string_' + sha(a)
                dependency = {'va': l.target - 8, 'size': len(a), 'sha256': sha(a)}
            else:
                a, b = resource_string_identity(compiled_pe, l.target), resource_string_identity(native_pe, r.target)
                if a and b and bindings.get(a[0]) == b[0] and a[1] == b[1]:
                    evidence = 'resourcestring_all_languages_' + sha(repr(sorted(a[1].items())).encode())
                    dependency = {'resource_descriptor': l.target, 'module': a[0], 'texts': a[1]}
        if evidence is None:
            raise LinkFailure('unresolved_address_identity', '%08x -> %08x (%s)' % (l.target, r.target, l.kind))
        value = r.target
        if l.relative:
            value -= native_va + owner[l.offset]
            low, high = -(1 << (l.width * 8 - 1)), (1 << (l.width * 8 - 1)) - 1
            if not low <= value <= high:
                raise LinkFailure('branch_out_of_range')
        encoded = (value & ((1 << (l.width * 8)) - 1)).to_bytes(l.width, 'little')
        linked[l.offset:l.offset + l.width] = encoded
        patches.append({'offset': l.offset, 'width': l.width, 'kind': l.kind, 'compiled_target': l.target,
                        'native_target': r.target, 'relative': l.relative, 'evidence': evidence,
                        'access_width': l.read_width, 'literal_read': l.literal_read,
                        'native_field_hex': encoded.hex(), 'dependency': dependency})
    if bytes(linked) != native_code:
        raise LinkFailure('non_address_bytes_differ')
    return dict(schema=1, cfg_profile=PROFILE, compiled_va=compiled_va, native_va=native_va, size=len(compiled_code),
                compiled_sha256=sha(compiled_code), native_sha256=sha(native_code), compiled_handler=chandler,
                compiled_finally_handlers=[chandler] if chandler is not None and left['frames'] else [],
                instruction_sizes=[s for o, s in left['instructions']], compiled_shape=left,
                data_bytes=sum(n for o, n in left['data']), patches=patches)


def replay(code, at, pe, va, proof, allow_changes=False):
    """The native body from the compiled body and a receipt of `prove`, without reading the reference image."""
    if proof.get('cfg_profile') != PROFILE:
        raise LinkFailure('inline_data_profile_version')
    if at != proof['compiled_va'] or va != proof['native_va'] or len(code) != proof['size']:
        raise LinkFailure('inline_data_placement_changed')
    if not allow_changes and sha(code) != proof['compiled_sha256']:
        raise LinkFailure('compiled_body_changed')
    walked, shape = bounded(pe, at, at + len(code), proof['compiled_handler'])
    if walked != bytes(code) or _layout(shape, at) != proof['compiled_shape']:
        raise LinkFailure('inline_data_control_or_data_changed')
    actual = [(f.offset, f.width, f.kind, f.target, f.relative, f.read_width, f.literal_read) for f in _fields(shape, code)]
    expected = [(p['offset'], p['width'], p['kind'], p['compiled_target'], p['relative'], p['access_width'],
                 p['literal_read']) for p in proof['patches']]
    if actual != expected:
        raise LinkFailure('edited_address_operands_changed')
    result = bytearray(code)
    for patch in proof['patches']:
        dependency = patch.get('dependency')
        if dependency:
            if 'resource_descriptor' in dependency:
                texts = {int(k): v for k, v in dependency['texts'].items()}
                if resource_string_identity(pe, dependency['resource_descriptor']) != (dependency['module'], texts):
                    raise LinkFailure('referenced_resource_string_changed')
            elif sha(image_bytes(pe, dependency['va'], dependency['size'])) != dependency['sha256']:
                raise LinkFailure('referenced_literal_changed')
        result[patch['offset']:patch['offset'] + patch['width']] = bytes.fromhex(patch['native_field_hex'])
    if not allow_changes and sha(result) != proof['native_sha256']:
        raise LinkFailure('linked_body_differs_from_proof')
    return bytes(result)
