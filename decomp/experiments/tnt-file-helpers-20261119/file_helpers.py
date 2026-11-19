"""Verify complete TNT path handlers and wide file error helpers."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM

from address_link import relocation_types
from trial import require, v


HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'tnt-file-primitives-20261119'
PRIMITIVES = v.load('_tnt_file_helper_witnesses', PREVIOUS / 'file_primitives.py')
REG = PRIMITIVES.REG
KERNEL = PRIMITIVES.KERNEL
EXCEPTION_CREATE = 0x8E53BC
INPUTS = (Path(__file__).resolve(), PREVIOUS / 'proof.json', PREVIOUS / 'inputs-sha256.json',
          *PRIMITIVES.INPUTS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from PRIMITIVES.scalar_bindings(compiled, native, mapped)
    for ca, va, evidence in PRIMITIVES.helper_bindings(compiled, native, mapped, idr, map_text, pairs, index):
        for patch in evidence['patches']:
            if patch['evidence'] == 'pinned_symbol_binding':
                source, target = patch['compiled_target'], patch['native_target']
                require(pairs.setdefault(source, target) == target, 'Different native helper dependency')
        yield ca, va, evidence


def exception_extent(pe, at, handler):
    code, fields = REG.code_fields(pe, at, 139)
    fs = [(ins.address-at, ins.bytes.hex()) for ins in v.decode(code, at)
          if any(operand.type == X86_OP_MEM and operand.mem.segment for operand in ins.operands)]
    require(fs == [(0x22, '64ff30'), (0x25, '648920'), (0x54, '648910'), (0x77, '648f0500000000')],
            'Delphi exception constructor FS frames differ')
    relocations = relocation_types(pe)
    require(fields[0x1E].target == at+0x65 and fields[0x58].target == at+0x6C
            and relocations.get(at+0x1E) == relocations.get(at+0x58) == 3
            and fields[0x66].target == handler and fields[0x6B].target == at+0x5C
            and code[0x64:0x66] == b'\xc3\xe9' and code[0x6A] == 0xEB
            and code[-3:] == b'\xc2\x08\x00', 'Delphi exception constructor cleanup or return differs')
    graph = dict(end=at+len(code), constructor_unlink=at+0x77,
                 frames=[dict(registration=at+0x1C, unlink=at+0x54, handler=at+0x65,
                              cleanup=at+0x5C, continuation=at+0x6C)])
    return code, graph


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != EXCEPTION_CREATE:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'][str(va)]['chunks']
    require(size == 139 and chunks == item['native_chunks'] == [dict(start=va, end=va+size)]
            and ca+size <= bounds[ca]['upper_bound']
            and not any(chunk['start'] < va+size and va < chunk['end'] for key, owner in index['ranges'].items()
                        if int(key) != va for chunk in owner['chunks']), 'WideException native extent overlaps an owner')
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = exception_extent(compiled, ca, handler)
    raw, native_graph = exception_extent(native, va, KERNEL)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(KERNEL,))
    symbol = item['symbol']
    proof = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca,
                 size=size, indexed_bytes=size, outside_index_bytes=0, native_chunks=chunks, profile='ordinary',
                 status='full_pascal_exact', code=code.hex(), native=raw.hex(),
                 compiled_sha256=v.sha(code), native_sha256=v.sha(raw), patches=patches, graph=graph,
                 native_graph=native_graph, compiled_finally_handlers=[handler],
                 instruction_sizes=[ins.size for ins in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, va, v.proof(proof)) == raw,
            'WideException constructor replay differs')
    return proof
