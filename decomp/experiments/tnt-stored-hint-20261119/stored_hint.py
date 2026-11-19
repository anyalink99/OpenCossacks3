"""Bind Unicode property storage, action-link selection and the hint-window ABI."""
from pathlib import Path

from address_link import Field, address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
RTTI_PATH = BASE / 'vcl-property-and-named-methods-20261118/verify.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
FILE_PATH = BASE / 'tnt-file-primitives-20261119/file_primitives.py'
RECT_PATH = BASE / 'vcl-speed-button-paint-20261119/speed_paint.py'
GLOBALS_PATH = BASE / 'fast-vcl-117/global_contracts.py'
REG = v.load('_stored_hint_registration', REG_PATH)
RTTI = v.load('_stored_hint_rtti', RTTI_PATH)
DMT = v.load('_stored_hint_dmt', DMT_PATH)
FILE = v.load('_stored_hint_file', FILE_PATH)
RECT = v.load('_stored_hint_rect', RECT_PATH)
GLOBALS = v.load('_stored_hint_globals', GLOBALS_PATH)
ACTIVATE = 0x8E4030

ACCEPTED = (
    ('fast-tnt-112', 0x8E29B4, 'TntControls.TntControl_IsCaptionStored'),
    ('fast-tnt-112', 0x8E2D0C, 'TntControls.TntControl_IsHintStored'),
    ('tnt-action-link-selection-20261118', 0x8D8EBC, 'TntActnList.TntControl_GetActionLinkClass'),
    ('unicode-ui-20261116', 0x8E2A68, 'TntControls.TntControl_GetText'),
    ('ui-unicode-20261116c', 0x8E2BD8, 'TntControls.TntControl_SetText'),
    ('ui-unicode-20261116c', 0x8E3CA4, 'TntControls.ExtractTntHintCaption'),
    ('unicode-ui-20261116b', 0x8D3C88, 'TntWindows.Tnt_DrawTextW'),
    ('official-vcl-116', 0x493BAC, 'Controls.THintWindow.CalcHintRect'),
)
INPUTS = (Path(__file__).resolve(), REG_PATH, RTTI_PATH, DMT_PATH, FILE_PATH, RECT_PATH, GLOBALS_PATH,
          *FILE.INPUTS, RECT.CLASSES, v.D / 'recovered/pascal-vcl-107/Controls.pas',
          *(BASE / folder / 'proof.json' for folder, _, _ in ACCEPTED))


def name_address(mapped, symbol):
    address, = mapped[1, symbol.casefold()]
    return address


def accepted_dependencies(native, mapped):
    for folder, va, symbol in ACCEPTED:
        row, = (row for row in read(BASE / folder / 'proof.json')['functions'] if row['va'] == va)
        raw = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(raw),
                'Accepted TNT or VCL dependency changed: ' + symbol)
        yield name_address(mapped, symbol), va, dict(kind='Named admitted dependency', symbol=symbol,
                                                    size=len(raw), native_sha256=v.sha(raw))


def stored_properties(compiled, native, mapped):
    for cls, property_name, va in (
        ('TTntCustomEdit', 'Hint', 0x8DCF04), ('TTntCustomComboBox', 'Hint', 0x8DE778),
        ('TTntCustomListBox', 'Hint', 0x8DF5F0), ('TTntCustomLabel', 'Hint', 0x8DF9C8),
        ('TTntLabel', 'Caption', 0x8DF908), ('TTntButton', 'Caption', 0x8DFB10),
        ('TTntButton', 'Hint', 0x8DFB34), ('TTntSpeedButton', 'Caption', 0x8E62C0),
        ('TTntSpeedButton', 'Hint', 0x8E62E4), ('TTntTabSheet', 'Caption', 0x8E7640),
        ('TTntTabSheet', 'Hint', 0x8E7680), ('TTntPageControl', 'Hint', 0x8E782C),
    ):
        unit = {'TTntSpeedButton': 'TntButtons', 'TTntTabSheet': 'TntComCtrls',
                'TTntPageControl': 'TntComCtrls'}.get(cls, 'TntStdCtrls')
        owner = 'TTntCustomLabel' if cls == 'TTntLabel' else cls
        ca = name_address(mapped, f'{unit}.{owner}.Is{property_name}Stored')
        property_type = 'WideString' if property_name == 'Hint' else 'TWideCaption'
        query = dict(cls=cls, unit=unit, property=property_name, accessor='stored', property_type=[11, property_type])
        cv, nv = v.s.class_identity(compiled, native, cls)
        cells = []
        for pe, vm, at in ((compiled, cv, ca), (native, nv, va)):
            target, cell = RTTI.property_slot(pe, vm, query, relocation_types(pe))
            require(target == at, 'Stored property ownership changed: ' + cls + '.' + property_name)
            cells.append(cell)
        yield ca, va, dict(kind='Published Delphi stored predicate', property=query, cells=cells)


def virtual_slot(pe, vm, offset, at):
    require(relocation_types(pe).get(vm + offset) == 3 and v.s.ptr(pe, vm + offset) == at,
            f'VMT slot {offset} does not name the expected method at {at:#x}')


def action_links(compiled, native, mapped):
    for child, va, inherited, parent, action in (
        ('TntButtons.TTntSpeedButton', 0x8E68DC, 'Buttons.TSpeedButton', 0x4489CC, 'TSpeedButtonActionLink'),
        ('TntComCtrls.TTntPageControl', 0x8E7D80, 'Controls.TWinControl', 0x492E34, 'TWinControlActionLink'),
        ('TntStdCtrls.TTntButton', 0x8DFB7C, 'StdCtrls.TButtonControl', 0x46B94C, 'TButtonActionLink'),
    ):
        ca = name_address(mapped, child + '.GetActionLinkClass')
        vmts = v.s.class_identity(compiled, native, child.partition('.')[2])
        for pe, vm, at in zip((compiled, native), vmts, (ca, va)):
            row = DMT.dmt(pe, vm, relocation_types(pe))[-39]
            require(row['va'] == at, 'Action-link DMT selector -39 changed')
            if child.endswith('.TTntButton'):
                virtual_slot(pe, vm, 224, at)
        yield ca, va, dict(kind='Selected Delphi dynamic GetActionLinkClass method', selector=-39, vmts=vmts)
        parent_ca = name_address(mapped, inherited + '.GetActionLinkClass')
        link_vmts = v.s.class_identity(compiled, native, action)
        for pe, at, vm in zip((compiled, native), (parent_ca, parent), link_vmts):
            body = v.image_bytes(pe, at, 6)
            require(body[0] == 0xA1 and body[-1] == 0xC3 and
                    relocation_types(pe).get(at + 1) == 3 and v.s.ptr(pe, at + 1) == vm - 76 and
                    relocation_types(pe).get(vm - 76) == 3 and v.s.ptr(pe, vm - 76) == vm,
                    'Inherited action-link class getter changed: ' + inherited)
        yield parent_ca, parent, dict(kind='Inherited action-link class getter', cls=action, vmts=link_vmts)


def predicate(compiled, native, mapped, vmts):
    symbol = 'TntControls.DataPointsToHintInfoForTnt'
    ca, va, size = name_address(mapped, symbol), 0x8E3C4C, 86
    expected = {0x29: ('System.TObject.InheritsFrom', 0x4047AC),
                0x44: ('System.@HandleAnyException', 0x404A68),
                0x4B: ('System.@DoneExcept', 0x404DD0)}
    normalized, branches = [], []
    for pe, start, vm in zip((compiled, native), (ca, va), vmts):
        code, offsets = REG.code_fields(pe, start, size)
        ins = v.decode(code, start)
        fs = [(i.address - start, i.bytes.hex()) for i in ins
              if any(o.type == X86_OP_MEM and o.mem.segment for o in i.operands)]
        reloc = relocation_types(pe)
        require(fs == [(0x10, '64ff30'), (0x13, '648920'), (0x3E, '648910')] and
                reloc.get(start + 0xC) == reloc.get(start + 0x24) == 3 and
                offsets[0xC].target == start + 0x43 and offsets[0x24].target == vm - 76 and
                code[0x41:0x44] == bytes.fromhex('eb0ce9') and
                code[0x48:0x4B] == bytes.fromhex('33dbe8') and code[-1] == 0xC3,
                'Hint data predicate catch-all exception profile changed')
        mask, internal = bytearray(code), []
        for field in offsets.values():
            if start <= field.target < start + size:
                internal.append((field.offset, field.target - start))
            elif field.offset != 0x24:
                name, target = expected[field.offset]
                require(field.target == (name_address(mapped, name) if pe is compiled else target),
                        'Hint data predicate uses different runtime routine')
            mask[field.offset:field.offset + field.width] = bytes(field.width)
        # The exact registered handler returns control to the checked catch-all body.
        implicit = Field(0, 0, 'verified_any_except_resume', start + 0x48, False)
        closed_cfg(ins, start, list(offsets.values()) + [implicit])
        normalized.append(bytes(mask))
        branches.append(internal)
    require(normalized[0] == normalized[1] and branches[0] == branches[1], 'Hint data predicate CFG differs')
    return ca, va, dict(kind='Retained typed HintInfo check and complete catch-all CFG', size=size,
                        native_sha256=v.sha(v.image_bytes(native, va, size)))


def hint_window(compiled, native, mapped):
    vmts = v.s.class_identity(compiled, native, 'TTntCustomHintWindow')
    prefix = 'TntControls.TTntCustomHintWindow.'
    for method, va, slot, call_offset, callee, target in (
        ('Paint', 0x8E3E70, 200, 0x7E, prefix + 'GetCaption', 0x8E3E54),
        ('ActivateHintData', ACTIVATE, 212, 0xAF, prefix + 'SetCaption', 0x8E3E68),
        ('CalcHintRect', 0x8E41B0, 216, 0x63, 'TntControls.TntHintWindow_CalcHintRect', 0x8E4154),
    ):
        ca = name_address(mapped, prefix + method)
        child = name_address(mapped, callee)
        for pe, vm, at, called in zip((compiled, native), vmts, (ca, va), (child, target)):
            virtual_slot(pe, vm, slot, at)
            require(REG.direct_call(pe, at + call_offset) == called, 'Hint window child method differs')
        yield ca, va, dict(kind='Named virtual hint window method', vmts=vmts, slot=slot)
        yield child, target, dict(kind='Direct child call of confirmed hint-window method',
                                  owner=va, call_offset=call_offset)
    yield predicate(compiled, native, mapped, vmts)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from accepted_dependencies(native, mapped)
    yield from stored_properties(compiled, native, mapped)
    yield from action_links(compiled, native, mapped)
    yield from hint_window(compiled, native, mapped)
    yield next(FILE.scalar_bindings(compiled, native, mapped))
    yield RECT.rectangle(compiled, native, mapped, index)
    names = {entry['symbol']: entry['address'] for entry in v.s.base.b.b.b.map_entries(map_text, compiled)}
    cells, report = GLOBALS.pin(compiled, native, names, index, v.s)
    require(cells.get(0x4885AC) == 0x8FCD5C, 'TNT hint renderer uses a different Forms.Screen cell')
    row, = [record for record in report if record['symbol'] == 'Forms.Screen']
    yield 0x4885AC, 0x8FCD5C, dict(kind='TScreen reference produced by Controls.InitControls', report=[row])


def activation_graph(pe, at, size, handler):
    code, fields = REG.code_fields(pe, at, size)
    relocs = relocation_types(pe)
    shapes = ((0x23, 0x101, 0x105, 0x112, 0x119), (0x63, 0xDA, 0xDE, 0xED, 0xF4),
              (0x7D, 0xB9, 0xBD, 0xCE, 0xD5))
    frames = []
    segments = set(range(0x13, 0x17))
    for register, unlink, resume, jump, continuation in shapes:
        require(code[register-4:register] == bytes.fromhex('33c05568') and
                code[register+4:register+10] == bytes.fromhex('64ff30648920') and
                code[unlink-5:unlink+4] == bytes.fromhex('33c05a595964891068') and
                relocs.get(at+register) == relocs.get(at+resume) == 3 and
                fields[register].target == at+jump and fields[resume].target == at+continuation and
                code[jump-1:jump+1] == b'\xc3\xe9' and code[jump+5] == 0xEB and
                fields[jump+1].target == handler and fields[jump+6].target == at+resume+4,
                'ActivateHintData managed WideString cleanup differs')
        segments.update((register+4, register+7, unlink))
        frames.append(dict(registration=at+register-4, unlink=at+unlink, cleanup=at+resume+4,
                           handler=at+jump, continuation=at+continuation))
    ins = v.decode(code, at)
    require(code[0x13:0x17] == b'\xa5'*4 and code[-3:] == b'\xc2\x04\x00' and
            {i.address-at for i in ins if any(o.type == X86_OP_MEM and o.mem.segment for o in i.operands)} == segments,
            'ActivateHintData TRect copy, segment operations or stack exit changed')
    return code, dict(end=at+size, frames=frames, instruction_sizes=[i.size for i in ins],
                      rect_copy_offsets=list(range(0x13, 0x17)))


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != ACTIVATE:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    require(chunks == item['native_chunks'] and ca+size <= bounds[ca]['upper_bound'] and
            va+size == item['native_bound'] and not any(
                c['start'] < va+size and va < c['end'] for key, row in index['ranges'].items()
                if int(key) != va for c in row['chunks']), 'ActivateHintData crosses another native owner')
    handler = name_address(mapped, 'System.@HandleFinally')
    code, graph = activation_graph(compiled, ca, size, handler)
    raw, native_graph = activation_graph(native, va, size, 0x404D1C)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(0x404D1C,))
    indexed = sum(c['end'] - c['start'] for c in chunks)
    symbol = item['symbol']
    row = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca, size=size,
               indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks, profile='ordinary',
               status='full_pascal_exact', code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw), patches=patches, graph=graph, native_graph=native_graph,
               compiled_finally_handlers=[handler], instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'ActivateHintData replay differs')
    return row
