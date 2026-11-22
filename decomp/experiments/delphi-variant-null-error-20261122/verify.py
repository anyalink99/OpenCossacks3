"""Reproduce Delphi's typed exception for an invalid NULL Variant operation."""
import argparse
from collections import defaultdict
from pathlib import Path
import re
import sys
from types import FunctionType


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT, PROJECT, base, digest, read, recipe, verify
from recovery_scan_inputs import names_and_bounds
from address_link import address_fields, decode, image_bytes, relocation_types, resource_string_identity
from call_bindings import import_thunks


SOURCE = 'pascal-variant-source-probe-20261121/C3StockVariants.pas'
STOCK = ROOT / 'decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas'
SYS_CONST = STOCK.with_name('SysConst.pas')
META = ROOT / 'decomp/reference/delphi_metadata.json'
CATALOG = ROOT / 'decomp/reference/native_index_v2.json'
SLUG = 'pascal-rtl-variant-null'
CLASS = 'EVariantInvalidNullOpError'
FINALLY = 0x404D1C
LOADER_ABI = ROOT / 'decomp/experiments/imagelist-construction-20261118/verify.py'
INHERITED_PINS = ROOT / 'decomp/experiments/variants-array-info-owner-20261121/inputs-sha256.json'
IDR_MAP = 'derived/cossacks_idr.map'


def read_current_pins(path):
    value = read(path)
    if path == INHERITED_PINS:
        assert value[IDR_MAP] == 'f2daeadfba6f0e14b9c603408a42297545c4c14f147fdeca0e740369a4eb3e06'
        current = digest((ROOT / IDR_MAP).read_bytes())
        assert current == '916d31f5a8f0ef657992143063315dde6d97c65ee2cbeb6f17c3e5aa67ab4259'
        return dict(value, **{IDR_MAP: current})
    return value


def resource_loader(compiled, native, mapped, names):
    """Recheck the published LoadStr boundary with this carrier's own addresses."""
    compiled_entry, = mapped[1, 'system.loadresstring']
    native_entry = 0x407AE0
    assert names['system.loadstr'] == {native_entry}
    terminals = (('system.findresourcehinstance', 0x406F64), ('system.loadstring', 0x4013D0),
                 ('system.@lstrfrompcharlen', 0x4054F0), ('system.@lstrfrompchar', 0x4055F8))
    images = compiled, native
    starts = compiled_entry, native_entry
    extents = 86, 87
    buffer_sizes = 1024, 4096
    roles = []
    for role, address in terminals:
        compiled_target, = mapped[1, role]
        if role == 'system.loadstring':
            for pe, target in zip(images, (compiled_target, address)):
                assert import_thunks(pe)(target) == (b'user32.dll', b'LoadStringA')
        else:
            assert names[role] == {address}
        roles.append((compiled_target, address))
    traces = []
    graphs = []
    for index, (pe, entry, size, capacity) in enumerate(zip(images, starts, extents, buffer_sizes)):
        raw, graph = base.bounded_body(pe, entry, entry + size, profile='recovery')
        assert len(raw) == size
        instructions = list(decode(raw, entry))
        if index == 1:
            spill = instructions.pop(3)
            assert (spill.address - entry, spill.mnemonic, spill.op_str) == (8, 'push', 'eax')
        positions = {op.address: ordinal for ordinal, op in enumerate(instructions)}
        calls = {pair[index]: ordinal for ordinal, pair in enumerate(roles)}
        trace = []
        for op in instructions:
            operand = op.op_str
            if op.mnemonic == 'call':
                operand = f'terminal:{calls[op.operands[0].imm]}'
            elif op.mnemonic in ('je', 'jge', 'jmp'):
                operand = f'instruction:{positions[op.operands[0].imm]}'
            elif op.mnemonic == 'add' and operand.startswith('esp, '):
                assert op.operands[1].imm in (0x100000000 - capacity + (4 if index == 1 else 0), capacity)
                operand = 'esp, scratch'
            elif op.mnemonic == 'push' and operand == hex(capacity):
                operand = 'scratch_capacity'
            trace.append((op.mnemonic, operand))
        traces.append(trace)
        graphs.append(dict(entry=entry, size=size, fields=[vars(field) for field in graph],
                           sha256=digest(raw)))
    assert traces[0] == traces[1]
    return compiled_entry, native_entry, dict(compiled_graph=graphs[0], native_graph=graphs[1],
        buffer_sizes=list(buffer_sizes), terminal_pairs=[list(pair) for pair in roles],
        normalized_instructions=[list(op) for op in traces[0]])


def bindings(case, ca, compiled, va, native, entries, layer):
    mapped = defaultdict(set)
    for item in entries:
        mapped[item['segment'], item['symbol'].casefold()].add(item['address'])
    names, _, _, _ = names_and_bounds()
    assert names['variants.varinvalidnullop'] == {va} == {0x4193A4}
    assert mapped[1, 'c3stockvariants.varinvalidnullop'] == {ca}
    compiled_finally, = mapped[1, 'system.@handlefinally']
    compiled_module, = mapped[2, 'sysinit.hinstance']
    bound = base.engine.unique_bindings(entries, names)
    known = dict(bound)
    images = compiled, native
    addresses = ca, va
    operands = [dict((f.offset, f) for f in address_fields(
        decode(image_bytes(pe, start, case['size']), start), start, pe))
        for pe, start in zip(images, addresses)]
    shape = lambda fields: [(f.offset, f.width, f.kind) for f in fields.values()]
    assert shape(operands[0]) == shape(operands[1])
    assert known.get(compiled_finally, FINALLY) == FINALLY
    known[compiled_finally] = FINALLY
    compiled_loader, native_loader, loader_proof = resource_loader(compiled, native, mapped, names)
    assert operands[0][28].target == compiled_loader and operands[1][28].target == native_loader
    assert known.setdefault(compiled_loader, native_loader) == native_loader

    text, = re.findall(r"^\s*SInvalidVarNullOp\s*=\s*'([^']+)';",
                       SYS_CONST.read_text(encoding='latin1'), re.M)
    metadata = read(META)
    assert metadata['input_sha256'] == digest(native.__data__)
    resource = []
    classes = []
    for pe, start, fields, module in zip(images, addresses, operands, (compiled_module, 0x8FD668)):
        relocs = relocation_types(pe)
        resource_slot = fields[23].target
        assert fields[23].kind == 'image_memory'
        assert relocs.get(start + 23) == relocs.get(resource_slot) == 3
        descriptor = int.from_bytes(image_bytes(pe, resource_slot, 4), 'little')
        assert resource_string_identity(pe, descriptor) == (module, {0: text})
        resource.append(dict(slot=resource_slot, descriptor=descriptor, module=module, text=text))

        cell = fields[38].target
        assert fields[38].kind == 'image_memory'
        assert relocs.get(start + 38) == relocs.get(cell) == 3
        table = int.from_bytes(image_bytes(pe, cell, 4), 'little')
        assert cell == table - 76
        assert relocs.get(table - 44) == 3
        name = int.from_bytes(image_bytes(pe, table - 44, 4), 'little')
        assert image_bytes(pe, name, len(CLASS) + 1) == bytes((len(CLASS),)) + CLASS.encode('ascii')
        width = int.from_bytes(image_bytes(pe, table - 40, 4), 'little')
        classes.append(dict(cell=cell, vmt=table, size=width))

    owner, = (q for q in metadata['classes'] if q['name'] == CLASS and q['vmt'] == classes[1]['vmt'])
    assert classes[0]['size'] == classes[1]['size'] == owner['size']
    for left, right in ((resource[0]['slot'], resource[1]['slot']), (classes[0]['cell'], classes[1]['cell'])):
        assert known.setdefault(left, right) == right
    return (compiled_finally,), (FINALLY,), known, dict(
        idr='variants.VarInvalidNullOp', resource=resource, exception=CLASS, class_cells=classes,
        resource_loader=loader_proof)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    assert (PROJECT / SOURCE).read_bytes() == STOCK.read_bytes().replace(b'unit Variants;', b'unit C3StockVariants;', 1)
    project = read(PROJECT / 'project.json')
    seed, = [l for l in project['pascal_layers'] if l.get('module') == 'remainder-seven-20261121']
    entry = 'VariantNullProbe.dpr'
    layer = recipe(seed, SLUG, entry, [SLUG + '/' + entry])
    fresh = FunctionType(verify.__code__, dict(verify.__globals__, read=read_current_pins))
    fresh(HERE, layer, 'C3StockVariants', SOURCE, read(HERE / 'cases.json'), bindings, args.install,
          (STOCK, SYS_CONST, META, CATALOG, LOADER_ABI))


if __name__ == '__main__':
    main()
