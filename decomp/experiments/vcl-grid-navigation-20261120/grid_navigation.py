"""Bind nested grid navigation helpers to the admitted editor frame."""
from pathlib import Path

from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_grid_navigation_extent',REG_PATH)
KEYDOWN = BASE / 'vcl-grid-edit-20261120/proof.json'
SELECTION = BASE / 'fast-vcl-120/proof.json'
TEXT_LENGTH = BASE / 'vcl-direct-call-closure-20261119/proof.json'
SOURCE = v.D / 'recovered/pascal-vcl-142/Grids.pas'
INPUTS = (Path(__file__).resolve(),REG_PATH,KEYDOWN,SELECTION,TEXT_LENGTH,SOURCE)
prove_owner = REG.prove_owner


def entry(mapped,name):
    ca, = mapped[1,name.casefold()]
    return ca


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    key = entry(mapped,'Grids.TInplaceEdit.KeyDown')
    row, = [r for r in read(KEYDOWN)['functions'] if r['va']==0x5E9594]
    require(row['map_symbol']=='Grids.TInplaceEdit.KeyDown' and row['status']=='full_pascal_exact' and
            row['compiled_sha256']==v.sha(v.image_bytes(compiled,key,row['size'])) and
            row['native_sha256']==v.sha(v.image_bytes(native,row['va'],row['size'])),
            'Accepted grid KeyDown owner differs')
    source=SOURCE.read_text(encoding='latin1')
    require('Grid.KeyDown(Key, Shift);' in source and 'Windows.GetCaretPos(P);' in source and
            'Longint(@Result.StartPos), Longint(@Result.EndPos)' in source,
            'Nested editor and grid frame source differs')
    for name,va,site in (('SendToParent',0x5E93E8,136),('RightSide',0x5E94F0,302),('LeftSide',0x5E9548,249)):
        ca = entry(mapped,'Grids.'+name)
        require(REG.direct_call(compiled,key+site)==ca and REG.direct_call(native,row['va']+site)==va,
                'KeyDown nonlocal call no longer reaches '+name)
        yield ca,va,dict(kind='Named nested call bound to accepted KeyDown frame',offset=site)
    caret=entry(mapped,'Grids.CaretPos')
    right=entry(mapped,'Grids.RightSide')
    left=entry(mapped,'Grids.LeftSide')
    for pe,rs,ls,target in ((compiled,right,left,caret),(native,0x5E94F0,0x5E9548,0x5E94B4)):
        require(REG.direct_call(pe,rs+0x26)==REG.direct_call(pe,ls+0x18)==target,
                'Editor boundary checks use another nested caret routine')
    yield caret,0x5E94B4,dict(kind='Caret helper called by both confirmed KeyDown child paths')
    for file, symbol, va in ((SELECTION,'Grids.Selection',0x5E9490),
                            (TEXT_LENGTH,'Mask.TCustomMaskEdit.GetTextLen',0x5E5B68)):
        row, = [r for r in read(file)['functions'] if r['va']==va]
        require(row.get('map_symbol',row.get('symbol')).casefold()==symbol.casefold() and row['status']=='full_pascal_exact'
                and row['native_sha256']==v.sha(v.image_bytes(native,va,row['size'])),
                'Accepted editor location dependency differs')
        yield entry(mapped,symbol),va,dict(kind='Accepted nested selection or text length ABI',
                                         symbol=symbol,native_sha256=row['native_sha256'])
