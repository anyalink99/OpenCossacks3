"""Recheck retained editor calls and typed Win32 common-control initialization."""
from address_link import image_bytes, relocation_types
from d7_switch_link import bounded
from runtime_slots import call


def bookmarks(v, helper, c, n, mapped, idr, symbols, accepted, installed, rows, frozen, runtimes):
    require = helper.require
    owner_va = 0x8B59C8
    native = installed[owner_va]
    root_ca, = mapped[1, 'synedit.tcustomsynedit.executecommand']
    code, graph, _, fields = bounded(c, root_ca, symbols[root_ca]['upper_bound'], (runtimes['finally'],))
    size = native['size']
    native_code = image_bytes(n, owner_va, size)
    require(len(code) == size == frozen['size'] and graph == frozen['graph']
            and native['link_proof']['native_graph'] == frozen['native_graph']
            and native['link_proof']['patches'] == frozen['patches']
            and v.sha(native_code) == native['baseline_sha256'] == frozen['native_sha256']
            and accepted[owner_va]['ranges'] == [[owner_va, owner_va + size]],
            'Different retained SynEdit command dispatcher ownership')
    stored = bytes.fromhex(frozen['code'])
    require(v.sha(stored) == frozen['compiled_sha256'], 'Different retained compiled body')
    fresh_mask, retained_mask = bytearray(code), bytearray(stored)
    for field in fields:
        if not field.relative or not root_ca <= field.target < root_ca + size:
            end = field.offset + field.width
            fresh_mask[field.offset:end] = retained_mask[field.offset:end] = bytes(field.width)
    require(fresh_mask == retained_mask, 'Different fresh command dispatcher instructions')
    retained_patches = {q['offset']: q for q in frozen['patches']}
    result, pairs = {}, {}
    for va, sites in ((0x8B495C, (7905,)), (0x8B4A5C, (7930, 7952))):
        row = rows[va]
        ca = row['compiled_va']
        for offset in sites:
            slot = retained_patches[offset + 1]
            require(call(c, root_ca + offset) == ca and call(n, owner_va + offset) == va
                    and slot['native_target'] == va and slot['kind'] == 'relative_branch'
                    and slot['evidence'] == 'pinned_symbol_binding',
                    'Different typed bookmark command call')
        result[va] = pairs[ca, va] = dict(kind='fresh_exact_bookmark_dispatch_calls',
                    parent=owner_va, native_parent_sha256=frozen['native_sha256'],
                    retained_compiler_sha256=frozen['compiled_sha256'], offsets=sites,
                    declaration=row['source']['declaration'])
    for caller, callee, offset in ((0x8B495C, 0x8BD0E0, 53), (0x8B4A5C, 0x8BD09C, 211)):
        parent, child = rows[caller], rows[callee]
        ca = child['compiled_va']
        require(call(c, parent['compiled_va'] + offset) == ca and call(n, caller + offset) == callee
                and parent['source']['path'] == child['source']['path'],
                'Different typed TSynEditMarkList dispatch')
        result[callee] = pairs[ca, callee] = dict(kind='paired_typed_bookmark_list_call',
                parent=caller, parent_identity=result[caller], offset=offset,
                declaration=child['source']['declaration'])
    max_va = 0x43A1F4
    record = installed[max_va]
    max_size = record['size']
    max_raw = image_bytes(n, max_va, max_size)
    choices = [at for at in mapped[1, 'math.max'] if image_bytes(c, at, max_size) == max_raw]
    max_ca, = choices
    require(max_va in idr['math.max'] and accepted[max_va]['ranges'] == [[max_va, max_va + max_size]]
            and v.sha(max_raw) == record['baseline_sha256'] and max_raw == bytes.fromhex('3bd07c028bc2c3'),
            'Different 32-bit Math.Max overload and register ABI')
    pairs[max_ca, max_va] = dict(kind='retained_register_integer_max_overload', owner=max_va,
                                size=max_size, native_sha256=record['baseline_sha256'])
    return result, pairs


def common_controls(v, helper, c, n, mapped, idr, row, source):
    require = helper.require
    ca, va = row['compiled_va'], row['va']
    name = 'commctrl.initcommoncontrolsex'
    cp, = mapped[1, name]
    np, = idr[name]
    require('ComCtl32DLL: THandle;' in source
            and '_InitCommonControlsEx: function(var ICC: TInitCommonControlsEx): Bool stdcall;' in source
            and 'Result := Assigned(_InitCommonControlsEx) and _InitCommonControlsEx(ICC);' in source
            and np == 0x43AA28 and call(c, cp + 12) == ca and call(n, np + 12) == va,
            'Different typed CommCtrl consumer')
    result = {}
    for name, offsets in (('commctrl.comctl32dll', (3,)), ('commctrl._initcommoncontrolsex', (17, 27))):
        def targets(image, base):
            rel = relocation_types(image)
            found = set()
            for offset in offsets:
                operand = base + offset + 2
                require(image_bytes(image, operand - 2, 2) == (b'\xff\x15' if offset == 27 else b'\x83\x3d')
                        and rel.get(operand) == 3, 'Different CommCtrl memory operand')
                at = int.from_bytes(image_bytes(image, operand, 4), 'little')
                section = image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
                require(section is not None and section.Characteristics & 0x80000000
                        and not section.Characteristics & 0x20000000 and at % 4 == 0,
                        'CommCtrl state is outside aligned writable data')
                found.add(at)
            value, = found
            return value
        left, right = targets(c, cp), targets(n, np)
        require(mapped[3, name] == {left} or mapped[2, name] == {left}
                or len({at for (segment, label), ats in mapped.items() for at in ats
                        if segment != 1 and label == name and at == left}) == 1,
                'Different compiled state declaration')
        result[left, right] = dict(kind='typed_relocated_commctrl_state', declaration=name,
                    consumer=[cp, np], offsets=offsets, width=4)
    for offset, literal in ((10, b'comctl32.dll\0'), (34, b'InitCommonControlsEx\0')):
        pairs = list(zip(row['compiled_fields_raw'], row['native_fields_raw']))
        (a,b), = [(a,b) for a,b in pairs if a.offset == b.offset == offset]
        require(a.kind == b.kind == 'image_immediate'
                and all(image_bytes(image, f.target, len(literal)) == literal
                        for image, f in ((c,a), (n,b))), 'Different complete Win32 ANSI literal')
        result[a.target,b.target] = dict(kind='complete_win32_ansi_literal', latin1=literal[:-1].decode('ascii'),
                    import_operand=offset+5, size=len(literal))
    return result
