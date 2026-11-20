"""Verify shared VCL font setup and the highlighter's lexical registry branches."""
from pathlib import Path

from address_link import ansi_literal
from call_bindings import import_thunks
from dispatch_owners import INPUTS as DISPATCH_INPUTS, dispatch_bindings
from runtime_slots import call, slot
from string_filer import exact, named
from synedit_bindings import EXPERIMENTS, SOURCE, shape
from trial import read, require, v

HERE = Path(__file__).resolve().parent
MANAGER = EXPERIMENTS/'synedit-font-and-highlighter-data-20261120/proof.json'
CLEANUP = EXPERIMENTS/'synedit-mouse-and-renderer-cleanup-20261120/proof.json'
INPUTS = (HERE/'setup_owners.py', MANAGER, CLEANUP, *DISPATCH_INPUTS,
          SOURCE/'SynTextDrawer.pas', SOURCE/'SynEditHighlighter.pas')


def setup_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    roots=[r for r in rows if 'style' in r]
    yield from dispatch_bindings(compiled,native,mapped,idr,roots)
    for path,ca,va,symbol in (
        (MANAGER,0x4570A8,0x8A07E0,'SynTextDrawer.GetFontsInfoManager'),
        (CLEANUP,0x45731C,0x8A0A54,'SynTextDrawer.TheFontsInfoManager.ReleaseFontsInfo'),
        (CLEANUP,0x4575C0,0x8A0CF8,'SynTextDrawer.TheFontStock.ReleaseFontsInfo'),
    ):
        prior,=[r for r in read(path)['functions'] if r['va']==va and r['symbol']==symbol]
        require(mapped[1,symbol.casefold()]=={ca}
                and all(v.sha(v.image_bytes(pe,at,prior['size']))==prior[side+'_sha256']
                        for pe,at,side in zip(images,(ca,va),('compiled','native'))),
                'Different admitted font manager or cleanup method')
        yield ca,va,dict(kind='Exact previously admitted font manager/cleanup routine',symbol=symbol,
                         proof=path.relative_to(v.D).as_posix())

    drawer=(SOURCE/'SynTextDrawer.pas').read_text(encoding='latin1')
    for class_name,pair,lit in (
        ('EheFontStockException',(0x456EB4,0x8A05EC),(0x457674,0x8A0DAC)),
        ('EheTextDrawerException',(0x456FA4,0x8A06DC),(0x457938,0x8A1070)),
    ):
        expected=b"SetBaseFont: 'Value' must be specified.\0"
        require(tuple(slot(pe,at) for pe,at in zip(images,pair))==
                tuple(v.s.class_identity(compiled,native,class_name))
                and all((ansi_literal(pe,at) or b'')[8:]==expected for pe,at in zip(images,lit))
                and class_name+'.Create' in drawer,'Different VCL font argument exception')
        yield *pair,dict(kind='Paired relocated font argument exception',class_name=class_name)

    make=0x457110,0x8A0848
    retrieve=0x457350,0x8A0A88
    find=0x457288,0x8A09C0
    get=0x4572D0,0x8A0A08
    for name,pair in (('CreateFontsInfo',make),('RetrieveLogFontForComparison',retrieve),
                      ('FindFontsInfo',find),('GetFontsInfo',get)):
        require(mapped[1,'syntextdrawer.thefontsinfomanager.'+name.casefold()]=={pair[0]},
                'Different scoped shared font entry')
    require('function TheFontsInfoManager.CreateFontsInfo(ABaseFont: TFont;' in drawer and
            shape(compiled,make[0],0x43)==shape(native,make[1],0x43),
            'Different retained font-record constructor and argument layout')
    for pe,at,ctor in zip(images,make,named(mapped,idr,'Graphics.TFont.Create')):
        require(v.image_bytes(pe,at+0x39,1)==b'\xa1' and call(pe,at+0x3E)==ctor,
                'Different VCL font instance creation in retained helper')
    yield *make,dict(kind='Typed native shared-font object allocation, including retained exception handling',
                      native_prefix=0x43)
    for offset,pair in ((0x10,retrieve),(0x19,find),(0x2A,make)):
        require(tuple(call(pe,at+offset) for pe,at in zip(images,get))==pair,
                'Different shared font comparison or creation call')
    get_object=0x40652C,0x408604
    require(all(import_thunks(pe)(at)==(b'gdi32.dll',b'GetObjectA') for pe,at in zip(images,get_object)),
            'Different LOGFONT query API')
    yield *get_object,dict(kind='Matched GDI GetObjectA LOGFONT query')
    for name,pair,size,deps in (
        ('RetrieveLogFontForComparison',retrieve,58,(get_object,named(mapped,idr,'Graphics.TFont.GetHandle'),
            named(mapped,idr,'SysUtils.StrEnd'),named(mapped,idr,'System.@FillChar'))),
        ('FindFontsInfo',find,70,(named(mapped,idr,'Classes.TList.Get'),named(mapped,idr,'SysUtils.CompareMem'))),
        ('GetFontsInfo',get,74,(retrieve,find,make,named(mapped,idr,'Classes.TList.Add'))),
    ):
        yield *pair,dict(kind='Complete typed shared font implementation',method=name,proof=exact(images,pair,size,deps))

    registry=(SOURCE/'SynEditHighlighter.pas').read_text(encoding='latin1')
    parent,=[r for r in roots if r['symbol'].endswith('.LoadFromBorlandRegistry')]
    parent_pair=parent['compiled_va'],parent['va']
    registry_entries = (
        ('Registry.TRegistry.Create', (0x42EE7C, 0x449EF8)),
        ('Registry.TRegistry.SetRootKey', (0x42EF1C, 0x449FD4)),
    )
    for symbol, (ca, va) in registry_entries:
        require(ca in mapped[1, symbol.casefold()] and va in idr[symbol.casefold()],
                'Different paired registry constructor or root setter identity')
    for label,pair in (('LoadOldStyle',(0x4581DC,0x8A1914)),('LoadNewStyle',(0x458550,0x8A1C88))):
        require(f'function {label}(rootKey: HKEY; attrKey, attrName: string): boolean;' in registry
                and f'Result := {label}(rootKey, attrKey, attrName)' in registry
                and mapped[1,'synedithighlighter.'+label.casefold()]=={pair[0]}
                and shape(compiled,pair[0],0x5B)==shape(native,pair[1],0x5B),
                'Different lexical registry parser ABI')
        for pe,at,target,creator,set_root in zip(images,parent_pair,pair,
                *(pair for _, pair in registry_entries)):
            parent_body=v.image_bytes(pe,at,parent['size'])
            sites=[i.address for i in v.decode(parent_body,at) if i.mnemonic=='call' and i.size==5
                   and call(pe,i.address)==target]
            require(len(sites)==1 and call(pe,target+0x56)==creator and call(pe,target+0x63)==set_root,
                    'Different native registry parser branch or HKEY setter')
        yield *pair,dict(kind='Paired lexical registry parser, scoped HKEY and string ABI',symbol=label)
