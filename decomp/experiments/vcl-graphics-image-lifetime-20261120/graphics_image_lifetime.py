"""Witness independent graphics image destructor and DPI data identities."""
from pathlib import Path
import re

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/Graphics.pas'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
REG = v.load('_graphic_image_extent', REG_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, SOURCE, WINDOWS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    refs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native graphics entry differs: '+symbol)
        if symbol.endswith('.Destroy'):
            vmts = v.s.class_identity(compiled,native,symbol.split('.')[1])
            require(all(rel.get(vm-4) == 3 and v.s.ptr(pe,vm-4) == at
                        for pe,rel,vm,at in zip(images,refs,vmts,(ca,na))), 'Native graphics destructor slot differs')
        yield ca, na, dict(kind='Paired Delphi MAP and native Graphics entry', symbol=symbol)
    ca, = mapped[1,'classes.tpersistent.destroy']
    va = 0x42566C
    vmts = v.s.class_identity(compiled,native,'TPersistent')
    require(all(rel.get(vm-4)==3 and v.s.ptr(pe,vm-4)==at for pe,rel,vm,at in zip(images,refs,vmts,(ca,va))),
            'Inherited graphics destructor ownership differs')
    yield ca, va, dict(kind='Named TPersistent VMT destructor entry', vmts=vmts)
    source = SOURCE.read_text(encoding='latin1')
    require('ScreenLogPixels := GetDeviceCaps(DC, LOGPIXELSY);' in source and
            re.search(r'\bLOGPIXELSY\s*=\s*90;',WINDOWS.read_text(encoding='latin1')), 'Graphics DPI source differs')
    c_init, = mapped[1,'graphics.initscreenlogpixels']
    n_init, = idr['graphics.initscreenlogpixels']
    c_slot, = mapped[2,'graphics.screenlogpixels']
    slots = c_slot, 0x8FFD58
    for pe, rel, start, at in zip(images,refs,(c_init,n_init),slots):
        require(v.image_bytes(pe,start+0xA,3)==bytes.fromhex('6a5a53') and
                import_thunks(pe)(REG.direct_call(pe,start+0xD))==(b'gdi32.dll',b'GetDeviceCaps') and
                v.image_bytes(pe,start+0x12,1)==b'\xa3' and rel.get(start+0x13)==3 and
                v.s.ptr(pe,start+0x13)==at, 'LOGPIXELSY result is not written to graphics DPI slot')
        section = pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'DPI slot does not have writable data storage')
    yield *slots, dict(kind='Known GetDeviceCaps(LOGPIXELSY) producer and relocated DWORD result store',
                       initializer=(c_init,n_init), offset=0x13)
