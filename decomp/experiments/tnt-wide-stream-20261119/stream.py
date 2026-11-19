"""Prove TWideStrings reader registration, dependencies, and both cleanup frames."""
from pathlib import Path
from struct import pack

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_tnt_wide_stream_bounds', REG_PATH)
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntWideStrings.pas'
FAST = BASE / 'fast-tnt-112/proof.json'
WIDE = BASE / 'ui-unicode-20261116c/proof.json'
INPUTS = Path(__file__).resolve(), REG_PATH, FAST, WIDE
READER = 0x8D7978
SIZE = 348


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    require(all(value in source for value in (
        "Filer.DefineProperty('Strings', ReadData, WriteData, DoWrite);",
        'procedure TWideStrings.ReadData(Reader: TReader);',
        'procedure TWideStrings.WriteData(Writer: TWriter);', 'function DoWrite: Boolean;',
    )), 'Wide property declaration changed')
    prop, = mapped[1, 'tntwidestrings.twidestrings.defineproperties']
    reader, = mapped[1, 'tntwidestrings.twidestrings.readdata']
    writer, = mapped[1, 'tntwidestrings.twidestrings.writedata']
    offsets = ((0x12, reader, READER), (0x1B, writer, 0x8D7D08))
    _, cf = REG.code_fields(compiled, prop, 58)
    _, nf = REG.code_fields(native, 0x8D716C, 58)
    for off, left, right in offsets:
        require(cf[off].kind == nf[off].kind == 'image_immediate' and
                cf[off].target == left and nf[off].target == right and
                relocation_types(compiled).get(prop+off) == relocation_types(native).get(0x8D716C+off) == 3,
                'TFiler callback registration changed')
    yield reader, READER, dict(kind='Exact relocated ReadData pointer in TFiler.DefineProperty', field=0x12)

    for report, name, va in (
        (FAST, 'TntWideStrings.DoWrite', 0x8D7114),
        (FAST, 'TntWideStrings.TWideStrings.BeginUpdate', 0x8D70FC),
        (FAST, 'TntWideStrings.TWideStrings.EndUpdate', 0x8D71B8),
        (WIDE, 'TntWideStrings.TWideStrings.WriteData', 0x8D7D08),
    ):
        row, = [entry for entry in read(report)['functions'] if entry['va'] == va]
        ca, = mapped[1, name.casefold()]
        require(row['symbol'] == name and v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Retained TWideStrings callback or list method changed')
        yield ca, va, dict(kind='Fresh Delphi symbol and previously accepted exact body', symbol=name,
                           sha256=row['native_sha256'], proof=report.relative_to(v.D).as_posix())


def reader_bounds(image, start, upper, runtime):
    end = start + SIZE
    require(end <= upper, 'ReadData crosses its source or native bound')
    code = v.image_bytes(image, start, SIZE)
    instructions = v.decode(code, start)
    by_address = {instruction.address: instruction for instruction in instructions}
    relocs = relocation_types(image)
    frames, expected_fs = [], set()
    for entry, unlink in ((0x12, 0x115), (0x81, 0xF8)):
        register, restore = start + entry, start + unlink
        require(code[entry:entry+4] == bytes.fromhex('33c05568') and
                code[entry+8:entry+14] == bytes.fromhex('64ff30648920') and relocs.get(register+4) == 3,
                'ReadData registration changed')
        handler = v.s.ptr(image, register+4)
        continuation = handler + 7
        require(register < restore < handler < continuation < end, 'ReadData cleanup crosses its body')
        thunk, back = by_address[handler], by_address[handler+5]
        require(thunk.mnemonic == back.mnemonic == 'jmp' and thunk.size == 5 and back.size == 2 and
                thunk.operands[0].imm == runtime, 'ReadData finally dispatch differs')
        shape = bytes.fromhex('33c05a595964891068') + pack('<I', continuation)
        cleanup = restore + len(shape)
        require(code[unlink:unlink+len(shape)] == shape and relocs.get(restore+9) == 3 and
                back.operands[0].imm == cleanup and by_address[handler-1].bytes == b'\xc3',
                'ReadData normal and exceptional cleanup no longer converge')
        expected_fs.update((register+8, register+11, restore+5))
        frames.append(dict(register=register, unlink=restore, handler=handler, continuation=continuation, cleanup=cleanup))
    require(frames[1]['continuation'] <= frames[0]['unlink'], 'ReadData finally nesting differs')
    accesses = set()
    for instruction in instructions:
        for operand in instruction.operands:
            if operand.type == X86_OP_MEM and operand.mem.segment:
                require(operand.mem.segment == X86_REG_FS, 'Unexpected ReadData x86 segment')
                accesses.add(instruction.address)
    require(accesses == expected_fs and code[-1:] == b'\xc3', 'Unverified ReadData exception frame or terminal')
    closed_cfg(instructions, start, address_fields(instructions, start, image), (runtime,))
    return code, dict(end=end, upper_bound=upper, frames=frames, fs_instructions=sorted(accesses))


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    if item['va'] != READER:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    end = READER + SIZE
    require(str(READER) not in index['ranges'] and item['native_bound'] == end and not any(
        chunk['start'] < end and chunk['end'] > READER for owner in index['ranges'].values() for chunk in owner['chunks']
    ), 'ReadData overlaps another frozen native owner')
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = reader_bounds(compiled, ca, bounds[ca]['upper_bound'], handler)
    baseline, native_graph = reader_bounds(native, READER, end, 0x404D1C)
    patches = v.prove_body(code, ca, compiled, baseline, READER, native, pairs, finally_handlers=(0x404D1C,))
    name = item['symbol']
    row = dict(symbol=name, map_symbol=name, name=name.partition('.')[2], va=READER, compiled_va=ca, size=SIZE,
               native_chunks=[], indexed_bytes=0, outside_index_bytes=SIZE, profile='ordinary',
               status='full_pascal_exact', code=code.hex(), native=baseline.hex(),
               compiled_sha256=v.sha(code), native_sha256=v.sha(baseline), patches=patches,
               graph=graph, native_graph=native_graph, compiled_finally_handlers=[handler],
               instruction_sizes=[instruction.size for instruction in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, READER, v.proof(row)) == baseline, 'TWideStrings exact replay differs')
    return row
