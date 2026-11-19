"""Check the Delphi managed storage locations from independent native evidence."""
import re
import struct

from address_link import relocation_types
from trial import require, v


def call_target(image, site):
    op, delta = struct.unpack('<Bi', v.image_bytes(image, site, 5))
    require(op == 0xE8, 'Missing direct runtime call')
    return site + 5 + delta


def relocation_operand(image, site, prefix):
    require(v.image_bytes(image, site, len(prefix)) == prefix, 'Wrong operand opcode')
    field = site + len(prefix)
    require(relocation_types(image).get(field) == 3, 'Address operand does not have HIGHLOW')
    return v.s.ptr(image, field)


def stritem_descriptor(image):
    signature = b'\x0e\x08TStrItem' + struct.pack('<II', 8, 1)
    relocations = relocation_types(image)
    records = []
    for section in image.sections:
        for match in re.finditer(re.escape(signature), section.get_data()):
            cell = image.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + match.start() - 4
            if relocations.get(cell) != 3 or v.s.ptr(image, cell) != cell + 4:
                continue
            require(relocations.get(cell + 22) == 3, 'Managed field type is not relocated')
            field_type = v.s.ptr(image, cell + 22)
            require(relocations.get(field_type) == 3, 'Type cell is not relocated')
            string_type = v.s.ptr(image, field_type)
            require(v.image_bytes(image, string_type, 8) == b'\x0a\x06String'
                    and v.s.ptr(image, cell + 26) == 4, 'TStrItem managed field layout changed')
            records.append(dict(cell=cell, string_type=string_type, field_type=field_type,
                                field_offset=4, width=8, bytes=v.image_bytes(image, cell, 30).hex()))
    record, = records
    return record


def unique(lookup, name):
    address, = lookup(name)
    return address


def bindings(images, mapped, idr, map_text):
    carrier = v.D / 'recovered' / v.UNIT
    lookups = (lambda name: mapped[1, name], lambda name: idr[name])
    grids = (carrier / 'Grids.pas').read_text(encoding='latin1')
    require(re.search(r'PStrItem = \^TStrItem;\s+TStrItem = record\s+FObject: TObject;\s+FString: string;\s+end;', grids)
            and 'New(Result);' in grids and 'Dispose(P);' in grids, 'Unexpected source record or managed operations')
    descriptors = [stritem_descriptor(image) for image in images]
    anchors = []
    for image, lookup, descriptor in zip(images, lookups, descriptors):
        new = unique(lookup, 'grids.newstritem')
        dispose = unique(lookup, 'grids.disposestritem')
        sites = {'system.@new': new + 18, 'system.@lstrasg': new + 32, 'system.@dispose': dispose + 6}
        for site in (new + 7, dispose):
            require(relocation_operand(image, site, b'\x8b\x15') == descriptor['cell'],
                    'New/Dispose use a different type')
        require(v.image_bytes(image, new + 13, 5) == b'\xb8\x08\x00\x00\x00'
                and v.image_bytes(image, new + 25, 7) == bytes.fromhex('893b8d43048bd6'),
                'Managed allocator ABI or assignment changed')
        for name, site in sites.items():
            require(call_target(image, site) == unique(lookup, name), 'Wrong retained runtime call: ' + name)
        anchors.append(dict(new=new, dispose=dispose, sites=sites))
    c_record, n_record = descriptors
    yield c_record['cell'], n_record['cell'], dict(kind='Unique relocated TStrItem RTTI and two typed consumers',
        compiled=c_record, native=n_record, consumers=anchors)

    text = (carrier / 'WinHelpViewer.pas').read_text(encoding='latin1')
    require(len(re.findall(r'^\s*ViewerName\s*:\s*String;', text, re.M)) == 1
            and 'Result := ViewerName;' in text, 'ViewerName source declaration changed')
    native_final, = idr['winhelpviewer.finalization']
    native_init, = idr['winhelpviewer.initialization']
    lines = v.scene.line_table(map_text, images[0], 'WinHelpViewer')
    compiled_final, = {address for address, line in lines if line == 665}
    compiled_init, = {address for address, line in lines if line == 660}
    cells = []
    witnesses = []
    keys = ('system.@handlefinally', 'system.@lstrclr', 'system.@intfclear')
    for image, start, end, lookup in zip(images, (compiled_final, native_final), (compiled_init, native_init), lookups):
        handler, clear_string, clear_intf = (unique(lookup, name) for name in keys)
        code, graph = v.s.managed.bounded(image, start, end, handler)
        require(len(code) == 0x77 and graph['frames'], 'Unexpected WinHelp finalization extent')
        cell = relocation_operand(image, start + 0x4C, b'\xb8')
        require(call_target(image, start + 0x51) == clear_string
                and all(call_target(image, start + offset) == clear_intf for offset in (0x47, 0x5B)),
                'Expected one string clear between interface cleanup calls')
        all_string_clears = [ins.address for ins in v.decode(code, start)
                            if ins.bytes[0] == 0xE8 and call_target(image, ins.address) == clear_string]
        require(all_string_clears == [start + 0x51], 'Ambiguous string cleanup')
        section = image.get_section_by_rva(cell - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'ViewerName is not writable data')
        cells.append(cell)
        witnesses.append(dict(start=start, next_start=end, clear=clear_string, graph=graph, sha256=v.sha(code)))
    require(mapped[2, 'winhelpviewer.viewername'] == {cells[0]}, 'ViewerName cleanup does not match variable MAP')
    yield cells[0], cells[1], dict(kind='Unit finalization uniquely clears WinHelpViewer.ViewerName',
                                  compiled_cell=cells[0], native_cell=cells[1], finalizers=witnesses)
