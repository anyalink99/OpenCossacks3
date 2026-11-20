"""Bind VCL dock tree calls, allocation and static alignment tables."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_dock_tree_extent', REG_PATH)
GEOMETRY = BASE / 'classes-geometry-20261118/proof.json'
SOURCE = v.D / 'recovered/pascal-vcl-142/Controls.pas'
INPUTS = (Path(__file__).resolve(), REG_PATH, GEOMETRY, SOURCE)
prove_owner = REG.prove_owner


def entry(mapped, symbol):
    at, = mapped[1, symbol.casefold()]
    return at


def reference(pe, site, value):
    require(relocation_types(pe).get(site) == 3 and v.s.ptr(pe,site) == value,
            f'Unexpected Delphi relocated operand at {site:#x}')


def owners(compiled, native, mapped):
    vmts = v.s.class_identity(compiled, native, 'TDockTree')
    for name, slot, va in (('InsertControl',8,0x494B24),('PositionDockRect',20,0x49580C)):
        ca = entry(mapped, 'Controls.TDockTree.'+name)
        for pe, vm, at in zip((compiled,native),vmts,(ca,va)):
            reference(pe,vm+slot,at)
        yield ca,va,dict(kind='Named TDockTree virtual method',name=name,slot=slot,vmts=vmts)
    save = entry(mapped, 'Controls.TDockTree.SaveToStream')
    nested = entry(mapped, 'Controls.DoSaveZone')
    for pe, vm, root, child in zip((compiled,native),vmts,(save,0x495F14),(nested,0x495E58)):
        reference(pe,vm+28,root)
        require(REG.direct_call(pe,root+0x10B) == child, 'TDockTree.SaveToStream calls a different serializer')
    yield nested,0x495E58,dict(kind='Nested recursive zone serializer reached from the virtual SaveToStream',slot=28)


def zone_tables(compiled,native,mapped):
    insert = entry(mapped,'Controls.TDockTree.InsertControl')
    ctor = entry(mapped,'Controls.TDockZone.Create')
    vmts = v.s.class_identity(compiled,native,'TDockZone')
    for pe,vm,at,constructor,cell in zip((compiled,native),vmts,(insert,0x494B24),
                                         (ctor,0x494188),(0x499880,0x488358)):
        reference(pe,cell,vm)
        reference(pe,vm-76,vm)
        for offset in (0xC4,0x198):
            reference(pe,at+offset,cell)
            require(v.image_bytes(pe,at+offset-3,3) == b'\xb2\x01\xa1' and
                    REG.direct_call(pe,at+offset+4) == constructor,
                    'TDockZone allocation does not use the matching class and create routine')
    yield 0x499880,0x488358,dict(kind='Secondary cell for the named TDockZone VMT',vmts=vmts)
    source = SOURCE.read_text(encoding='latin1')
    require('OrientArray: array[TAlign] of TDockOrientation' in source and
            'MakeLast: array[TAlign] of Boolean' in source and
            'TDockOrientation = (doNoOrient, doHorizontal, doVertical);' in source,
            'Delphi alignment or docking enum declarations differ')
    for name,va,data,offsets in (
        ('OrientArray',0x8F3F64,bytes((0,1,1,2,2,0,0)),(0x117,)),
        ('MakeLast',0x8F3F6C,bytes((0,0,1,0,1,0,0)),(0x1D0,0x1EE)),
    ):
        ca, = mapped[2,'controls.'+name.casefold()]
        for pe,at,owner in ((compiled,ca,insert),(native,va,0x494B24)):
            for offset in offsets:
                reference(pe,owner+offset,at)
            require(v.image_bytes(pe,at,7) == data, 'Docking alignment table contents differ')
        yield ca,va,dict(kind='Exact seven-entry TAlign table',symbol=name,bytes=data.hex())


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield from zone_tables(compiled,native,mapped)
    for va,name in ((0x4236A8,'Classes.Rect'),(0x4236D0,'Classes.Bounds')):
        row, = [r for r in read(GEOMETRY)['functions'] if r['va'] == va]
        require(row.get('map_symbol',row.get('symbol')) == name and row['status'] == 'full_pascal_exact' and
                row['native_sha256'] == v.sha(v.image_bytes(native,va,row['size'])),
                'Accepted Delphi rectangle helper changed')
        yield entry(mapped,name),va,dict(kind='Previously accepted Delphi rectangle helper',symbol=name,
                                        native_sha256=row['native_sha256'])
