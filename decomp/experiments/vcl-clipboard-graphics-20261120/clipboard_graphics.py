"""Bind clipboard graphic classes, error resource and owned global pointer."""
from pathlib import Path
import re

from address_link import relocation_types, resource_string_identity
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Clipbrd.pas'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
REG = v.load('_clipboard_graphics_extent', REG_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, SOURCE, CONSTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    refs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native clipboard entry differs: '+symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native clipboard method', symbol=symbol)
    for cls in ('TPicture','TBitmap','TMetafile','TGraphic','Exception'):
        vmts = v.s.class_identity(compiled,native,cls)
        require(all(rel.get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm for pe,rel,vm in zip(images,refs,vmts)),
                'Clipboard type test VMT differs: '+cls)
        yield vmts[0]-76, vmts[1]-76, dict(kind='Named clipboard graphics class VMT self pointer', cls=cls, vmts=vmts)
    ca, = mapped[1,'classes.tpersistent.destroy']
    va = 0x42566C
    vmts = v.s.class_identity(compiled,native,'TPersistent')
    require(all(r.get(vm-4)==3 and v.s.ptr(pe,vm-4)==at for pe,r,vm,at in zip(images,refs,vmts,(ca,va))),
            'Clipboard inherited TPersistent destructor differs')
    yield ca, va, dict(kind='Named TPersistent destructor VMT slot', vmts=vmts)
    source = SOURCE.read_text(encoding='latin1')
    message, = re.findall(r"\bSInvalidClipFmt\s*=\s*'([^']+)';", CONSTS.read_text(encoding='latin1'))
    module, = mapped[2,'sysinit.hinstance']
    error_cells = 0x458EFC, 0x8FBE0C
    require('Exception.CreateRes(@SInvalidClipFmt)' in source and
            all(r.get(cell)==3 and resource_string_identity(pe,v.s.ptr(pe,cell))==(owner,{0:message})
                for pe,r,cell,owner in zip(images,refs,error_cells,(module,0x8FD668))),
            'Clipboard format error resource differs')
    yield *error_cells, dict(kind='Complete SInvalidClipFmt resource text and module', text=message)
    require('if (FClipboard = Self) then\n    FClipboard := nil;' in source and 'FClipboard.Free;' in source,
            'Clipboard owned global guard or release changed')
    cell, = mapped[2,'clipbrd.fclipboard']
    cells = cell, 0x8FFF7C
    c_final, = mapped[1,'clipbrd.finalization']
    n_final, = idr['clipbrd.finalization']
    c_destroy, = mapped[1,'clipbrd.tclipboard.destroy']
    n_destroy, = idr['clipbrd.tclipboard.destroy']
    c_free, = mapped[1,'system.tobject.free']
    n_free, = idr['system.tobject.free']
    for pe,rel,at,final,destroy,free in zip(images,refs,cells,(c_final,n_final),(c_destroy,n_destroy),(c_free,n_free)):
        require(rel.get(final+0x1A)==3 and v.s.ptr(pe,final+0x1A)==at and
                v.image_bytes(pe,final+0x19,1)==b'\xa1' and REG.direct_call(pe,final+0x1E)==free and
                v.image_bytes(pe,destroy+0x0B,2)==b'\x3b\x35' and
                v.image_bytes(pe,destroy+0x11,5)==bytes.fromhex('750733c0a3'),
                'Clipboard destructor or named finalization does not use its owned storage')
        require(all(rel.get(destroy+off)==3 and v.s.ptr(pe,destroy+off)==at for off in (0xD,0x16)),
                'Clipboard destructor test and clear refer to different storage')
    yield *cells, dict(kind='FClipboard released by unit finalization and cleared when destroying Self',
                       finalization=(c_final,n_final), destructor=(c_destroy,n_destroy))
