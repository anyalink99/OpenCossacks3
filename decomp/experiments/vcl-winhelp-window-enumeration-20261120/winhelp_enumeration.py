"""Bind WinHelp class literals and the viewer singleton producer."""
from pathlib import Path

from address_link import has_relocation, image_bytes, relocation_types
from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
REG_PATH = v.D / 'experiments/tnt-unicode-registration-20261119/registration.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/WinHelpViewer.pas'
INPUTS = (HERE / 'winhelp_enumeration.py', REG_PATH, SOURCE)
REG = v.load('_winhelp_enumeration_extent', REG_PATH)
DESTRUCTOR = 'WinHelpViewer.TWinHelpViewer.Destroy'


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    if item['symbol'] == DESTRUCTOR:
        for image, entry, vmt in zip((compiled, native), (ca, item['va']),
                                     v.s.class_identity(compiled, native, 'TWinHelpViewer')):
            require(relocation_types(image).get(vmt - 4) == 3 and v.s.ptr(image, vmt - 4) == entry,
                    'Different WinHelp destructor VMT slot')
    return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)


def direct_call(image, address):
    code = image_bytes(image, address, 5)
    require(code[0] == 0xE8, ('Expected direct call', address))
    return address + 5 + int.from_bytes(code[1:], 'little', signed=True)


def literal(image, callback, text):
    field = callback + 0x24
    relocs = relocation_types(image)
    require(relocs.get(field) == 3, 'Missing class name operand')
    addr = v.s.ptr(image, field)
    raw = text.encode('ascii') + b'\0'
    section = image.get_section_by_rva(addr - image.OPTIONAL_HEADER.ImageBase)
    require(section and not section.Characteristics & 0x80000000 and
            not has_relocation(image, addr, len(raw)) and image_bytes(image, addr, len(raw)) == raw,
            'Different WinHelp class name')
    thunk = direct_call(image, callback + 0x1E)
    require(import_thunks(image)(thunk) == (b'user32.dll', b'GetClassNameA'),
            'WinHelp callback does not obtain a class name')
    return addr


def viewer_producer(image, constructor, vmt, slot):
    relocs = relocation_types(image)
    stores = []
    for address, rel in relocs.items():
        section = image.get_section_by_rva(address - image.OPTIONAL_HEADER.ImageBase)
        if rel != 3 or not section or not section.Characteristics & 0x20000000:
            continue
        if v.s.ptr(image, address) != slot or image_bytes(image, address - 13, 3) != b'\xb2\x01\xa1':
            continue
        if image_bytes(image, address - 1, 1) != b'\xa3' or relocs.get(address - 10) != 3:
            continue
        self_cell = v.s.ptr(image, address - 10)
        if self_cell == vmt - 76 and relocs.get(self_cell) == 3 and v.s.ptr(image, self_cell) == vmt:
            if direct_call(image, address - 6) == constructor:
                stores.append(address)
    address, = stores
    section = image.get_section_by_rva(slot - image.OPTIONAL_HEADER.ImageBase)
    require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
            'WinHelp viewer reference is not writable data')
    return dict(constructor=constructor, vmt=vmt, store=address - 1,
                allocation_bytes=image_bytes(image, address-13, 17).hex())


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    for name, compare, text in (('WindowEnumerationTester','StrIComp','MS_WINHELP'),
                                ('DialogEnumerationTester','StrComp','#32770')):
        require(f"{compare}(Buf, '{text}')" in source, 'Missing source class name comparison')
        symbol = 'winhelpviewer.' + name.casefold()
        ca, = mapped[1, symbol]
        va, = idr[symbol]
        yield literal(compiled, ca, text), literal(native, va, text), dict(
            kind='GetClassNameA callback literal', source=name, value=text)

    require('HelpViewer := TWinHelpViewer.Create;' in source and 'HelpViewer := nil;' in source,
            'Different singleton producer or destructor')
    name = 'winhelpviewer.twinhelpviewer.create'
    cctor, = mapped[1, name]
    nctor, = idr[name]
    cslot, = mapped[2, 'winhelpviewer.helpviewer']
    nslot = 0x900028
    vmts = v.s.class_identity(compiled, native, 'TWinHelpViewer')
    left = viewer_producer(compiled, cctor, vmts[0], cslot)
    right = viewer_producer(native, nctor, vmts[1], nslot)
    yield cslot, nslot, dict(kind='WinHelp viewer singleton allocation and store', compiled=left, native=right)
