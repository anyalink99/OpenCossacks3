"""Witness the Delphi FlatSB loader's typed API slots and import cells."""
from address_link import image_bytes, relocation_types
from call_bindings import import_thunks
from trial import require, v

FLATSB = v.D / 'reference/delphi7/Source/Rtl/Win/FlatSB.pas'


def flat_scroll_cells(compiled, native, mapped, idr, index):
    source = FLATSB.read_text(encoding='latin1')
    name = 'flatsb.initflatsb'
    ca, = mapped[1, name]
    va, = idr[name]
    size = 353
    require(index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + size)], 'Native FlatSB resolver extent changed')
    operations = (('GetScrollPos', 0xDA), ('SetScrollPos', 0xFB), ('SetScrollInfo', 0x11C))
    for suffix, _ in operations:
        require(f"@FlatSB_{suffix} := GetProcAddress(ComCtl32DLL, 'FlatSB_{suffix}');" in source and
                f'@FlatSB_{suffix} := @{suffix};' in source, 'Different FlatSB initializer source')
    by_image = []
    for image, start in ((compiled, ca), (native, va)):
        body, graph = v.s.managed.bounded(image, start, start + size, 0)
        require(len(body) == size, 'Incomplete FlatSB resolver')
        relocs = relocation_types(image)
        thunks = import_thunks(image)

        def relocated(offset):
            require(relocs.get(start + offset) == 3, 'Missing FlatSB initializer relocation')
            return int.from_bytes(body[offset:offset + 4], 'little')

        def call(offset):
            require(body[offset] == 0xE8, 'Unexpected resolver call opcode')
            return start + offset + 5 + int.from_bytes(body[offset + 1:offset + 5], 'little', signed=True)

        require(body[2] == 0x68 and image_bytes(image, relocated(3), 13).lower() == b'comctl32.dll\0'
                and thunks(call(7)) == (b'kernel32.dll', b'GetModuleHandleA') and body[12:16] == b'\x8b\xd8\x85\xdb',
                'FlatSB resolver uses another module')
        found = {}
        for suffix, offset in operations:
            literal = ('FlatSB_' + suffix).encode('ascii') + b'\0'
            require(body[offset] == 0x68 and image_bytes(image, relocated(offset + 1), len(literal)) == literal and
                    body[offset + 5] == 0x53 and thunks(call(offset + 6)) == (b'kernel32.dll', b'GetProcAddress'),
                    'Unexpected FlatSB API lookup')
            require(body[offset + 11:offset + 15] == b'\x8b\xf0\x89\x35' and
                    body[offset + 19:offset + 24] == bytes.fromhex('85f6750ab8') and body[offset + 28] == 0xA3,
                    'Different FlatSB result and fallback assignment')
            cell = relocated(offset + 15)
            require(relocated(offset + 29) == cell, 'Different fallback cell')
            require(thunks(relocated(offset + 24)) == (b'user32.dll', suffix.encode('ascii')), 'Changed User32 fallback')
            section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                    'FlatSB API cell is not writable data')
            found[cell] = dict(api=suffix, initializer=start, initializer_graph_sha256=v.sha(v.ENC(graph)),
                               slot=cell, lookup=start + offset + 6, fallback=start + offset + 24, aliases=[])
        for addr, kind in relocs.items():
            section = image.get_section_by_rva(addr - image.OPTIONAL_HEADER.ImageBase)
            if kind != 3 or not section or section.Characteristics & 0x20000000:
                continue
            pointed = int.from_bytes(image_bytes(image, addr, 4), 'little')
            if pointed in found:
                found[pointed]['aliases'].append(addr)
        by_image.append({entry['api']: entry for entry in found.values()})
    for suffix, _ in operations:
        left, right = (result[suffix] for result in by_image)
        require(mapped[2, ('FlatSB.FlatSB_' + suffix).casefold()] == {left['slot']}, 'FlatSB MAP data differs')
        require(len(left['aliases']) == len(right['aliases']) == 1, 'Ambiguous FlatSB import cell')
        evidence = dict(kind='FlatSB initialized API storage and import cell', compiled=left, native=right)
        yield left['slot'], right['slot'], evidence
        yield left['aliases'][0], right['aliases'][0], evidence


def help_tester_cell(compiled, native, mapped, idr, text):
    source = (v.D / 'recovered/pascal-vcl-142/WinHelpViewer.pas').read_text(encoding='latin1')
    require('WinHelpTester : IWinHelpTester;' in source and 'if Assigned(WinHelpTester) then\n    WinHelpTester := nil;' in source,
            'Changed typed WinHelp interface release')
    symbol = 'winhelpviewer.twinhelpviewer.shutdown'
    ca, = mapped[1, symbol]
    va, = idr[symbol]
    upper, = idr['winhelpviewer.twinhelpviewer.understandstopic']
    require(upper == va + 48, 'WinHelp Shutdown native extent changed')
    bounds = (v.code_symbols(text, compiled, 'WinHelpViewer', allow_methods=True)[ca]['upper_bound'], upper)
    compiled_clear, = mapped[1, 'system.@intfclear']
    native_clear, = idr['system.@intfclear']
    helpers = compiled_clear, native_clear
    observations = []
    for image, entry, bound, clear in zip((compiled, native), (ca, va), bounds, helpers):
        body, graph = v.s.managed.bounded(image, entry, bound, 0)
        require(len(body) == 45 and body[0x18:0x1A] == b'\x83\x3d' and body[0x1E:0x22] == bytes.fromhex('00740ab8'),
                'Different WinHelpTester branch or complete Shutdown extent')
        require(body[0x26] == 0xE8 and body[0x2B:] == bytes.fromhex('5bc3'), 'Different interface clear ABI')
        cell = int.from_bytes(body[0x1A:0x1E], 'little')
        require(int.from_bytes(body[0x22:0x26], 'little') == cell, 'WinHelpTester test and cleared variable differ')
        relocs = relocation_types(image)
        require(relocs.get(entry + 0x1A) == relocs.get(entry + 0x22) == 3, 'Missing WinHelpTester cell relocations')
        require(entry + 0x2B + int.from_bytes(body[0x27:0x2B], 'little', signed=True) == clear, 'Wrong interface clear target')
        section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Name.rstrip(b'\0') == b'BSS' and section.Characteristics & 0x80000000,
                'WinHelpTester does not use writable interface storage')
        observations.append(dict(cell=cell, shutdown=entry, shutdown_size=len(body), body_sha256=v.sha(body),
                                 clear=clear, cfg_sha256=v.sha(v.ENC(graph))))
    a, b = observations
    require(mapped[2, 'winhelpviewer.winhelptester'] == {a['cell']}, 'WinHelpTester MAP differs')
    yield a['cell'], b['cell'], dict(kind='WinHelpTester interface lifecycle', compiled=a, native=b)
