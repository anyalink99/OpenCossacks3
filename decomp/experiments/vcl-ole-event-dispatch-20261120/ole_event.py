"""Witness OleServer's relocated dynamic-array and OleVariant descriptors."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/OleServer.pas'
TYPINFO = v.D / 'reference/delphi7/Source/Rtl/Common/TypInfo.pas'
REG = v.load('_ole_dispatch_extent', REG_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, SOURCE, TYPINFO)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native OLE event dispatch entry differs: '+symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native event entry', symbol=symbol)
    source = SOURCE.read_text(encoding='latin1')
    layouts = TYPINFO.read_text(encoding='latin1')
    require('TVariantArray = Array of OleVariant;' in source and 'SetLength(vVarArray, vPDispParams.cArgs);' in source
            and 'tkDynArray:' in layouts and 'elType2' in layouts, 'OleServer dynamic array source or Delphi type layout differs')
    cells = 0x4C203C, 0x8E6990
    elem = []
    for pe,at in zip(images,cells):
        refs = relocation_types(pe)
        require(refs.get(at)==refs.get(at+0x17)==refs.get(at+0x1F)==3 and v.s.ptr(pe,at)==at+4 and
                v.image_bytes(pe,at+4,19)==b'\x11\x0dTVariantArray\x10\x00\x00\x00' and
                v.image_bytes(pe,at+0x1B,4)==bytes.fromhex('0c000000') and
                v.image_bytes(pe,at+0x23,10)==b'\x09OleServer', 'TVariantArray layout or declaring Delphi unit differs')
        element = v.s.ptr(pe,at+0x17)
        require(v.s.ptr(pe,at+0x1F)==element and refs.get(element)==3 and v.s.ptr(pe,element)==element+4 and
                v.image_bytes(pe,element+4,12)==b'\x0c\x0aOleVariant', 'Array descriptor points to a different element type')
        elem.append(element)
    yield *cells, dict(kind='Named Delphi dynamic-array TypeInfo with relocated OleVariant element',
                      type='TVariantArray', unit='OleServer', element='OleVariant', element_size=16, element_cells=elem)
