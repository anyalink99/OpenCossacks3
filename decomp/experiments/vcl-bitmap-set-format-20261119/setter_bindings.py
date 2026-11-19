"""Confirm the bitmap format setter's typed tables and complete native extent."""
import re
from pathlib import Path

from address_link import relocation_types, resource_string_identity
from trial import require, v


EXP = v.D / 'experiments'
EXTENT = EXP / 'vcl-extended-dispatch-20261119/extended_extent.py'
PALETTE = EXP / 'vcl-palette-sparse-list-20261119/definitions.py'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
extent = v.load('_bitmap_full_extent', EXTENT)
palette = v.load('_bitmap_palette_initialization', PALETTE)
INPUTS = (Path(__file__).resolve(), EXTENT, extent.BASE, extent.prior.METADATA_PATH, extent.prior.DMT_PATH, PALETTE, CONSTS,
          palette.CLASSES)
SYMBOL = 'Graphics.TBitmap.SetPixelFormat'


class NamedBitmapExtent(extent.ExtendedDispatchProof):
    def dispatch(self, row, ca):
        info, vmts = self.tables('TBitmap', 'Graphics')
        require(row['symbol'] == SYMBOL and row['va'] == 0x4386F4, 'Unexpected bitmap owner')
        return dict(kind='independent IDR name and compatible TBitmap receiver layout', class_name=info['name'],
                    width=info['size'], compiled_vmt=vmts[0], native_vmt=vmts[1], compiled_method=ca)


def bindings(compiled, native, mapped, idr, bodies):
    ca, left, va, right = bodies[SYMBOL]
    base = v.D / 'recovered/pascal-vcl-142/Graphics.pas'
    source = base.read_text(encoding='latin1')
    table, = re.findall(r'BitCounts:\s*array\s*\[pf1Bit\.\.pf32Bit\]\s*of\s*Byte\s*=\s*\(([^)]+)\);', source)
    expected_table = bytes(int(x) for x in table.split(','))
    require(expected_table == bytes((1, 4, 8, 16, 16, 24, 32)) and 'biBitCount := BitCounts[Value]' in source,
            'Pixel-format table type changed')
    expected_text, = re.findall(r"^\s*SInvalidPixelFormat\s*=\s*'([^']+)';", CONSTS.read_text(encoding='latin1'), re.M)
    require('pfCustom: InvalidGraphic(@SInvalidPixelFormat);' in source, 'Pixel-format error use changed')
    module, = mapped[2, 'sysinit.hinstance']
    resources, tables = [], []
    for image, at, code, hinstance in ((compiled, ca, left, module), (native, va, right, 0x8FD668)):
        require(code[0x39] == 0xA1 and code[0x90:0x93] == bytes.fromhex('0fb692'),
                'Pixel-format operands changed instruction roles')
        relocations = relocation_types(image)
        require(relocations.get(at + 0x3A) == relocations.get(at + 0x93) == 3,
                'Pixel-format table or resource operand lacks relocation')
        resource = v.s.ptr(image, at + 0x3A)
        require(relocations.get(resource) == 3, 'Pixel-format resource cell lacks relocation')
        descriptor = v.s.ptr(image, resource)
        owner, texts = resource_string_identity(image, descriptor)
        require(owner == hinstance and texts == {0: expected_text}, 'Pixel-format error resource differs')
        resources.append(dict(cell=resource, descriptor=descriptor, owner=owner, texts=texts))
        table_base = v.s.ptr(image, at + 0x93)
        require(v.image_bytes(image, table_base + 1, 7) == expected_table and
                not any(table_base + index in relocations for index in range(1, 8)),
                'Pixel-format table entries or start ordinal differ')
        tables.append(table_base)
    require(resources[1]['cell'] == 0x8FBF90 and tables[1] == 0x8F34D3, 'Native pixel-format identities moved')
    yield resources[0]['cell'], resources[1]['cell'], dict(kind='SInvalidPixelFormat resource', descriptors=resources)
    yield tables[0], tables[1], dict(kind='Complete pf1Bit through pf32Bit table', first_ordinal=1, values=list(expected_table))
    c_cell, n_cell, evidence = next(palette.palette_and_list(compiled, native, mapped, idr))
    require(n_cell == 0x8FFD50, 'Unexpected SystemPalette16 native cell')
    yield c_cell, n_cell, evidence
