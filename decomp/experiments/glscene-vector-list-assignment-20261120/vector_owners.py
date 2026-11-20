"""Check typed vector assignment and the existing native Clear contract."""
from pathlib import Path

from address_link import relocation_types
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
BASE = EXP/'geometry-math-56/proof.json'
CLEAR = EXP/'fast-library-100/proof.json'
SOURCE = v.D/'recovered/pascal-glscene-scene/svn-2004-06-30-GLScene/VectorLists.pas'
INPUTS = (HERE/'vector_owners.py', BASE, CLEAR, SOURCE, *TABLE_INPUTS)


def branch(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[0]==0xE8,'Expected a direct typed vector-list call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def vector_bindings(compiled,native,mapped,rows):
    yield from verify_dispatch(compiled,native,mapped,rows)
    vmts=v.s.class_identity(compiled,native,'TBaseList')
    images=compiled,native
    owner=0x426408,0x4A94CC
    clear=0x426584,0x4A96C4
    source=SOURCE.read_text(encoding='latin1')
    require('procedure TBaseList.Assign(Src: TPersistent);' in source and
            'procedure TBaseList.Clear;' in source and 'SetCount(0);' in source
            and mapped[1,'vectorlists.tbaselist.assign']=={owner[0]} and
            mapped[1,'vectorlists.tbaselist.clear']=={clear[0]},'Different Pascal vector list declarations')
    for pe,at,target in zip(images,vmts,owner):
        require(relocation_types(pe).get(at+8)==3 and v.s.ptr(pe,at+8)==target,
                'Different inherited vector-list assignment slot')
    for path,pair,symbol in ((BASE,owner,'C3VectorLists.TRecoveredBaseList.Assign'),
                             (CLEAR,clear,'VectorLists100.TListView100.Clear')):
        record,=[r for r in read(path)['functions'] if r['va']==pair[1] and r['symbol']==symbol]
        require(v.sha(v.image_bytes(native,pair[1],record['size']))==record['native_sha256'],
                'Changed frozen vector list parent or Clear owner')
        proof=dict(kind='Frozen native method and paired Delphi list ABI',symbol=symbol,
                   witness=path.relative_to(v.D).as_posix())
        if pair==clear:
            for pe,at,tag in zip(images,clear,(0x12,0x18)):
                require(v.image_bytes(pe,at,11)==bytes.fromhex('538bd885db74')+bytes((tag,))+
                        bytes.fromhex('33d28bc3'), 'Different nil check, Self or zero count ABI')
            _, = [p for p in record['patches'] if p['native_target']==branch(native,clear[1]+11)
                  and p['evidence']=='pinned_symbol_binding']
            require(mapped[1,'vectorlists.tbaselist.setcount']=={branch(compiled,clear[0]+11)},
                    'Different retained zero-count call')
            proof['argument']='Self with no stack arguments; both versions set count to zero'
        yield *pair,proof
    for row in rows:
        if not row['symbol'].startswith('VectorLists.'):
            continue
        cls=row['cls']
        expected=row['compiled_vmt'],row['vmt']
        cells=tuple(vmt-76 for vmt in expected)
        for pe,cell,vmt in zip(images,cells,expected):
            require(relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==vmt,
                    'Different relocated vector element class test')
        yield *cells,dict(kind='Paired vector subtype VMT-tested by Assign',class_name=cls)
