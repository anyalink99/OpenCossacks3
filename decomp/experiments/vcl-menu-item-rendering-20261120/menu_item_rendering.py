"""Bind Win32 VCL rendering constants and the shared menu-item stack."""
from pathlib import Path
import re
import struct

from address_link import ansi_literal, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
DRAW_PATH = BASE / 'vcl-menu-drawing-dispatch-20261119/menu_drawing.py'
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Menus.pas'
GRAPHICS = v.D / 'reference/delphi7/Source/Vcl/Graphics.pas'
DRAW = v.load('_rendered_menu_dependencies', DRAW_PATH)
INPUTS = (Path(__file__).resolve(), DRAW_PATH, SOURCE, GRAPHICS, *DRAW.INPUTS)
prove_owner = DRAW.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, va = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {va}, 'Native menu method differs: '+symbol)
        yield ca, va, dict(kind='Paired Delphi MAP and native menu method', symbol=symbol)
    for cls in ('TMenu','TMainMenu','TPopupMenu','TMenuItem'):
        vmts = v.s.class_identity(compiled,native,cls)
        cells = tuple(vm-76 for vm in vmts)
        require(all(refs.get(cell)==3 and v.s.ptr(pe,cell)==vm for pe,refs,cell,vm in zip(images,relocs,cells,vmts)),
                'Named menu class self pointer differs')
        yield *cells, dict(kind='Named menu class VMT self pointer', cls=cls, vmts=vmts)
    source = SOURCE.read_text(encoding='latin1')
    require("Text := Text + ' ';" in source and "cLineCaption = '-';" in source and
            'Caption := Caption + #9 + ShortCutToText(FShortCut);' in source, 'Menu caption source literals differ')
    for ca, va, text in ((0x444154,0x481BE0,b' '),(0x444160,0x481BEC,b'-'),(0x445784,0x483250,b'-'),
                         (0x443C2C,0x4816B8,b'\x09'),(0x443C38,0x4816C4,b'-')):
        stock = bytes.fromhex('ffffffff01000000')+text+b'\0'
        require(all(ansi_literal(pe,at)==stock for pe,at in zip(images,(ca,va))), 'Menu stocked caption literal differs')
        yield ca, va, dict(kind='Exact Delphi menu AnsiString constant', value=text.hex())
    require('TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut);' in GRAPHICS.read_text(encoding='latin1') and
            'Font.Style := Font.Style + [fsBold];' in source, 'Menu font style set declaration differs')
    bold = 0x444164, 0x481BF0
    require(all(v.image_bytes(pe,at,4) == bytes.fromhex('01000000') for pe,at in zip(images,bold)),
            'Menu fsBold set mask differs')
    yield *bold, dict(kind='TFontStyle fsBold ordinal-set literal', mask=1)
    for name, ca, va, values in (
        ('Alignments',0x458CD4,0x8F3E38,(0,2,1)),
        ('Checks',0x458C5C,0x8F3DC0,(0,8)), ('Enables',0x458C64,0x8F3DC8,(3,0)),
        ('Breaks',0x458C6C,0x8F3DD0,(0,64,32)), ('Separators',0x458C78,0x8F3DDC,(0,2048)),
        ('IBreaks',0x458C80,0x8F3DE4,(0,64,32)), ('IChecks',0x458C8C,0x8F3DF0,(0,8)),
        ('IDefaults',0x458C94,0x8F3DF8,(0,4096)), ('IEnables',0x458C9C,0x8F3E00,(3,0)),
        ('IRadios',0x458CA4,0x8F3E08,(0,512)), ('ISeparators',0x458CAC,0x8F3E10,(0,2048)),
        ('IRTL',0x458CB4,0x8F3E18,(0,24576)), ('IOwnerDraw',0x458CBC,0x8F3E20,(0,256)),
    ):
        word = name == 'Alignments'
        fmt = 'H' if word else 'I'
        type_name = 'Word' if word else 'DWORD'
        require(re.search(r'\b'+name+r': array\[\w+\] of '+type_name+r' = ',source) and
                ca in mapped[2, 'menus.'+name.casefold()], 'VCL menu table MAP or declaration differs: '+name)
        expected = struct.pack('<'+fmt*len(values),*values)
        require(all(v.image_bytes(pe,at,len(expected))==expected for pe,at in zip(images,(ca,va))),
                'VCL menu flags differ: '+name)
        yield ca, va, dict(kind='Exact typed VCL menu flag table', symbol=name, values=list(values))
    yield from DRAW.command_pool(compiled,native,mapped,idr,index)
    require(all(statement in source for statement in ('ShortCutItems: TMenuItemStack;',
            'ShortCutItems := TMenuItemStack.Create;', 'ShortCutItems.Free;', 'ShortCutItems.ClearItem(Self);')),
            'Menu shortcut stack source lifecycle differs')
    ca, = mapped[2,'menus.shortcutitems']
    va = 0x900064
    witnesses = []
    for symbol, offset, dependency in (('menus.tmenuitem.destroy',0x0E,'menus.tmenuitemstack.clearitem'),
                                        ('menus.finalization',0x1A,'system.tobject.free')):
        code_c, = mapped[1,symbol]
        code_n, = idr[symbol]
        jump_c, = mapped[1,dependency]
        jump_n, = idr[dependency]
        for pe, refs, at, cell, dest in zip(images,relocs,(code_c,code_n),(ca,va),(jump_c,jump_n)):
            op = at+offset
            require(refs.get(op)==3 and v.s.ptr(pe,op)==cell and v.image_bytes(pe,op-1,1)==b'\xa1' and
                    DRAW.REG.direct_call(pe,op+4)==dest, 'Menu shortcut stack does not feed its named lifecycle call')
        witnesses.append(dict(entry=(code_c,code_n), offset=offset, callee=(jump_c,jump_n)))
    yield ca, va, dict(kind='Shortcut stack exact ClearItem and finalization consumers', witnesses=witnesses)
