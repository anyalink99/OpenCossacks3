"""Prove the scoped SynEdit word scanner roles, locale state and paint calls."""
from pathlib import Path
import re

from dispatch_owners import INPUTS as DISPATCH_INPUTS, dispatch_bindings
from runtime_slots import call, slot, storage
from string_filer import exact, named
from synedit_bindings import EXPERIMENTS, SOURCE, shape
from trial import read, require, v

HERE = Path(__file__).resolve().parent
LOCALE = EXPERIMENTS/'ansi-menu-comparison-20261118/proof.json'
MATH = v.D/'reference/delphi7/Source/Rtl/Common/Math.pas'
FROZEN = (
    ('ui-synedit-20261116c',0x46E70C,0x8B849C,'SynEdit.TCustomSynEdit.PrepareIdentChars'),
    ('synedit-78',0x4716A8,0x8BBB14,'SynEdit.TCustomSynEdit.GetHighlighterAttriAtRowCol'),
    ('synedit-78',0x47299C,0x8BCDE4,'SynEdit.TCustomSynEdit.GetDisplayLineCount'),
    ('synedit-78',0x459708,0x8A2E44,'SynEditMiscProcs.MinMax'),
    ('synedit-78',0x4633F8,0x8AC924,'SynEdit.TCustomSynEdit.HideCaret'),
    ('fast-synedit-126',0x471F68,0x8BC32C,'SynEdit.TCustomSynEdit.PluginsAfterPaint'),
    ('synedit-78',0x468934,0x8B1F08,'SynEdit.TCustomSynEdit.UpdateCaret'),
)
INPUTS = (HERE/'word_owners.py', *DISPATCH_INPUTS, LOCALE, MATH, SOURCE/'SynEditMiscProcs.pas',
          *(EXPERIMENTS/module/'proof.json' for module in sorted({r[0] for r in FROZEN})))


def word_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    roots=[r for r in rows if 'style' in r]
    yield from dispatch_bindings(compiled,native,mapped,idr,roots)
    for module,ca,va,symbol in FROZEN:
        path=EXPERIMENTS/module/'proof.json'
        owner,=[r for r in read(path)['functions'] if r['va']==va and r['symbol']==symbol]
        size=owner['size']
        require(mapped[1,symbol.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==owner['native_sha256']
                and shape(compiled,ca,size)==shape(native,va,size),
                'Different paired SynEdit paint or word dependency')
        yield ca,va,dict(kind='Frozen source method and equal paired instruction layout',
                         symbol=symbol,proof=path.relative_to(v.D).as_posix())

    math=MATH.read_text(encoding='latin1')
    for label,ca,va in (('Min',0x42B108,0x43A13C),('Max',0x42B110,0x43A1F4)):
        symbol='Math.'+label
        require(f'function {label}(const A, B: Integer): Integer;' in math
                and ca in mapped[1,symbol.casefold()] and va in idr[symbol.casefold()],
                'Different signed Integer Min/Max function')
        yield ca,va,dict(kind='Complete signed Integer standard-library overload',symbol=symbol,
                         proof=exact(images,(ca,va),7,()))

    c_source=(SOURCE/'SynEditMiscProcs.pas').read_text(encoding='latin1')
    require('SysLocale.FarEast' in c_source and 'in LeadBytes' in c_source,'Different SynEdit MBCS source')
    cells={}
    for label,ca,va,width in (('LeadBytes',0x4785B8,0x8FCD8C,32),('SysLocale',0x4785D0,0x8FCDE0,14)):
        symbol='SysUtils.'+label
        prior,=[r for r in read(LOCALE)['retained_locale_cells'] if r['symbol']==symbol]
        expected,=mapped[2,symbol.casefold()]
        require(slot(compiled,ca)==expected and slot(native,va)==prior['native']
                and prior['native_cell']==va and prior['size']==width, 'Wrong initialized RTL locale cell')
        for pe,at in zip(images,(expected,prior['native'])):
            storage(pe,at)
            storage(pe,at+width-4)
        cells[label]=(ca,va)
        yield ca,va,dict(kind='Paired typed SysUtils locale reference and initialized native owner',symbol=symbol,
                         width=width,precedent=prior)
    syn_source=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    declaration,=re.findall(r'Brackets: array\[0\.\.7\] of char = \(([^;]+)\);',syn_source,re.I)
    value=''.join(re.findall(r"'([^'])'",declaration)).encode('ascii')
    pair=0x47817C,0x8FB7F0
    require(value==b'()[]{}<>' and mapped[2,'synedit.brackets']=={pair[0]}
            and all(v.image_bytes(pe,at,len(value))==value for pe,at in zip(images,pair)),
            'Different ordered eight-character matching brackets')
    yield *pair,dict(kind='Complete Pascal compiled bracket character table',value=value.decode('ascii'))

    word_roots={r['symbol'].rpartition('.')[2]:(r['compiled_va'],r['va']) for r in roots}
    byte_type=named(mapped,idr,'SysUtils.ByteType')
    length=named(mapped,idr,'System.@LStrLen')
    for row in rows:
        if 'style' in row:
            continue
        label=row['symbol'].partition('.')[2]
        pair=row['compiled_va'],row['va']
        require(mapped[1,row['symbol'].casefold()]=={pair[0]} and row['declaration'] in c_source,
                'Different typed SynEdit character scanner')
        callers = {
            'StrScanForCharInSet': ('NextWordPosEx','WordEndEx'),
            'StrRScanForCharInSet': ('PrevWordPosEx','WordStartEx'),
            'StrScanForMultiByteChar': ('NextWordPosEx',),
            'StrRScanForMultiByteChar': ('PrevWordPosEx',),
        }
        witnesses = []
        for name in callers[label]:
            consumer=next(r for r in roots if r['symbol'].endswith('.'+name))
            edges=[]
            for pe,at,target in zip(images,word_roots[name],pair):
                raw=v.image_bytes(pe,at,consumer['size'])
                edges.append(tuple(i.address-at for i in v.decode(raw,at)
                                   if i.mnemonic=='call' and i.size==5 and raw[i.address-at]==0xE8
                                   and call(pe,i.address)==target))
            require(edges[0] and edges[0]==edges[1],'Virtual word method calls another character scanner')
            witnesses.append(dict(consumer=name,offsets=list(edges[0])))
        report=exact(images,pair,row['size'],(byte_type,length,*cells.values()))
        yield *pair,dict(kind='Complete Pascal scanner reached from independent paired VMT owners',
                         symbol=row['symbol'],call_sites=witnesses,proof=report)
