"""Verify typed font records, character sets and callbacks from paired images."""
from pathlib import Path
import re
from struct import pack

from address_link import relocation_types, resource_string_identity
from dispatch_owners import INPUTS as DISPATCH_INPUTS, dispatch_bindings
from runtime_slots import call, slot, storage
from string_filer import exact, named
from synedit_bindings import EXPERIMENTS, SOURCE, shape
from trial import read, require, v

HERE = Path(__file__).resolve().parent
PRIOR = EXPERIMENTS/'fast-synedit-126/proof.json'
SEARCH = EXPERIMENTS/'synedit-78/proof.json'
INPUTS = (HERE/'font_owners.py', PRIOR, SEARCH, *DISPATCH_INPUTS,
          *(SOURCE/f'{unit}.pas' for unit in ('SynTextDrawer','SynEditSearch','SynEditTypes',
            'SynEditHighlighter','SynHighlighterPas','SynEditStrConst')))


def font_bindings(compiled,native,mapped,idr,rows):
    roots=[r for r in rows if 'style' in r]
    images=compiled,native
    yield from dispatch_bindings(compiled,native,mapped,idr,roots)

    def parsed(name):
        return (SOURCE/(name+'.pas')).read_text(encoding='latin1')

    def verify_map(symbol,pair):
        require(mapped[1,symbol.casefold()]=={pair[0]},'Different typed font or search source MAP owner')

    def paired_call(where,offset,target):
        require(tuple(call(pe,at+offset) for pe,at in zip(images,where))==target,
                'Different paired font or search call target')

    source=parsed('SynTextDrawer')
    style_row,=[r for r in roots if r['symbol']=='SynTextDrawer.TheFontStock.SetStyle']
    style=style_row['compiled_va'],style_row['va']
    get_dbcs=0x45751C,0x8A0C54
    verify_map('SynTextDrawer.TheFontStock.GetIsDBCSFont',get_dbcs)
    require('function TheFontStock.GetIsDBCSFont: Boolean;' in source and
            'Result := FpInfo^.IsDBCSFont;' in source, 'Different shared font Boolean getter')
    yield *get_dbcs,dict(kind='Complete Boolean font information field access',proof=exact(images,get_dbcs,7,()))

    use=0x457754,0x8A0E8C
    manager=0x4570A8,0x8A07E0
    lock=0x4570C8,0x8A0800
    ctor=0x4570CC,0x8A0804
    cls=0x456E54,0x8A058C
    global_slot=0x479BD4,0x905450
    for name,pair in (('UseFontHandles',use),('GetFontsInfoManager',manager),
                      ('TheFontsInfoManager.LockFontsInfo',lock),('TheFontsInfoManager.Create',ctor)):
        symbol='TheFontStock.'+name if name=='UseFontHandles' else name
        verify_map('SynTextDrawer.'+symbol,pair)
    require('Inc(pFontsInfo^.LockCount);' in source and
            'gFontsInfoManager := TheFontsInfoManager.Create;' in source and
            mapped[2,'syntextdrawer.gfontsinfomanager']=={global_slot[0]},'Different font-manager lifetime source')
    require(tuple(slot(pe,cell) for pe,cell in zip(images,cls))==
            tuple(v.s.class_identity(compiled,native,'TheFontsInfoManager')), 'Different font-manager VMT cell')
    for pe,at,g,cell,make in zip(images,manager,global_slot,cls,ctor):
        storage(pe,g)
        require(slot(pe,at+2)==slot(pe,at+0x16)==slot(pe,at+0x1B)==g
                and slot(pe,at+0xC)==cell and call(pe,at+0x10)==make
                and v.image_bytes(pe,make,7)==bytes.fromhex('535684d2740883'),
                'Different native font-manager getter, constructor or shared global')
    yield *cls,dict(kind='Paired relocated font information manager class')
    yield *global_slot,dict(kind='Typed writable singleton from paired named constructor and matching getter')
    yield *ctor,dict(kind='Paired font manager constructor reached with DL=1 and matching VMT')
    paired_call(use,9,manager)
    paired_call(use,0x11,lock)
    for name,pair,witness in (('manager',manager,exact(images,manager,32,(global_slot,cls,ctor))),
                              ('lock',lock,exact(images,lock,4,())),('use',use,exact(images,use,28,(manager,lock)))):
        yield *pair,dict(kind='Complete font reference count or manager access',role=name,proof=witness)
    require(any(i.mnemonic=='call' and i.size==5 and call(native,i.address)==use[1]
                for i in v.decode(v.image_bytes(native,style[1],style_row['size']),style[1])),
            'Font style callback does not call the proved font handle routine')

    eto=0x457A70,0x8A11A8
    eto_row,=[r for r in roots if r['symbol']=='SynTextDrawer.TheTextDrawer.ExtTextOut']
    verify_map('SynTextDrawer.InitETODist',eto)
    require('procedure InitETODist(InitValue: Integer);' in source and 'InitETODist(GetCharWidth);' in source,
            'Different ExtTextOut lexical helper declaration')
    for pe,at,target in zip(images,(eto_row['compiled_va'],eto_row['va']),eto):
        raw=v.image_bytes(pe,at,eto_row['size'])
        sites=[i.address for i in v.decode(raw,at)
               if i.mnemonic=='call' and i.size==5 and call(pe,i.address)==target]
        require(len(sites)==1 and any(i.mnemonic=='push' and i.op_str=='ebp'
                                    for i in v.decode(raw,at) if sites[0]-12<=i.address<sites[0]),
                'Different lexical glyph-width and parent frame call')
    yield *eto,dict(kind='Complete lexical ExtTextOut distance helper',
                     proof=exact(images,eto,98,(named(mapped,idr,'System.@ReallocMem'),)))

    bold=0x477DE8,0x8FB460
    require('Bolds: array[Boolean] of Integer = (400, 700);' in source and
            'lfWeight := Bolds[fsBold in Style];' in source and
            all(v.image_bytes(pe,at,8)==pack('<II',400,700) for pe,at in zip(images,bold)),
            'Different two-entry font weight lookup')
    yield *bold,dict(kind='Paired Boolean-indexed double-DWORD font weights',values=[400,700])

    font=0x462CEC,0x8AC1C8
    verify_map('SynEdit.TCustomSynEdit.GetFont',font)
    require(idr['synedit.tsynedit.getfont']=={font[1]},'Different native inherited Font getter')
    yield *font,dict(kind='Complete inherited font field getter',proof=exact(images,font,4,()))

    sensitive=0x476494,0x8C09C4
    verify_map('SynEditSearch.TSynEditSearch.SetSensitive',sensitive)
    old,=[r for r in read(SEARCH)['functions'] if r['va']==sensitive[1]]
    require(old['symbol']=='SynEditSearch.TSynEditSearch.SetSensitive'
            and v.sha(v.image_bytes(native,sensitive[1],old['size']))==old['native_sha256']
            and shape(compiled,sensitive[0],old['size'])==shape(native,sensitive[1],old['size']),
            'Different retained Boolean search settings setter')
    yield *sensitive,dict(kind='Already accepted paired search sensitivity setter',frozen_native_sha256=old['native_sha256'])

    h=(SOURCE/'SynEditHighlighter.pas').read_text(encoding='latin1')
    pas=parsed('SynHighlighterPas')
    types=parsed('SynEditTypes')
    require('Result := [#33..#255];' in h and 'Result := TSynValidStringChars;' in pas and
            "TSynValidStringChars = ['_', '0'..'9', 'A'..'Z', 'a'..'z'] + TSynSpecialChars;" in types,
            'Different named highlighter character classes')
    spec,=re.findall(r'TSynSpecialChars\s*=\s*\[([^]]+)\];',types)
    ranges=list(re.findall(r"'(.)'\.\.'(.)'",spec))
    require(len(ranges)==3,'Different Pascal locale identifier ranges')
    ranges.extend((('_','_'),('0','9'),('A','Z'),('a','z')))
    for pair,values in (((0x459304,0x8A2A40),range(33,256)),
                        ((0x475D34,0x8C03C4),(n for a,b in ranges for n in range(ord(a),ord(b)+1)))):
        bits=bytearray(32)
        for n in values:
            bits[n//8]|=1<<(n%8)
        require(all(v.image_bytes(pe,at,32)==bits and all(at+i not in relocation_types(pe) for i in range(32))
                    for pe,at in zip(images,pair)), 'Different complete Delphi set of Char')
        yield *pair,dict(kind='Complete paired Pascal 256-bit char set',bitmap=bits.hex())

    resource=0x478244,0x8FBE44
    match,=re.findall(r"SYNS_FilterPascal\s*=\s*'([^']+)';",parsed('SynEditStrConst'))
    for pe,at,module in zip(images,resource,(next(iter(mapped[2,'sysinit.hinstance'])),0x8FD668)):
        require(resource_string_identity(pe,slot(pe,at))==(module,{0:match}),'Different Pascal file filter resource')
    yield *resource,dict(kind='Paired typed highlighter filter resource',text=match)

    loader=0x405CE0,0x407AE0
    prior,=[r for r in read(PRIOR)['functions'] if r['symbol']=='SynHighlighterPas.TSynPasSyn.GetLanguageName']
    require(mapped[1,'system.loadresstring']=={loader[0]} and idr['system.loadstr']=={loader[1]}
            and any((p['compiled_target'],p['native_target'])==loader for p in prior['patches'])
            and all(v.sha(v.image_bytes(pe,at,prior['size']))==prior[side+'_sha256']
                    for pe,at,side in zip(images,(prior['compiled_va'],prior['va']),('compiled','native'))),
            'Different existing typed SynEdit resource loader ABI')
    yield *loader,dict(kind='Same paired PResStringRec loader as frozen highlighter language getter',
                       witness=prior['va'])
