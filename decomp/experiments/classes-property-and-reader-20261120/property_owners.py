"""Preserve Delphi Classes interface, RTTI and component-reader native bindings."""
from pathlib import Path
import re
from uuid import UUID

from address_link import ansi_literal, has_relocation, resource_string_identity
from trial import digest, read, require, v
from runtime_slots import SYSTEM, slot
from string_filer import INPUTS as FILER_INPUTS, SOURCE, UPSTREAM, exact, named

HERE = Path(__file__).resolve().parent
PRIOR = v.D/'experiments/classes-string-list-and-filer-20261120/proof.json'
SYSUTILS = SOURCE.parent/'SysUtils.pas'
TYPINFO = SOURCE.parent/'TypInfo.pas'
INPUTS = Path(__file__).resolve(), PRIOR, SYSUTILS, TYPINFO, *FILER_INPUTS


def pair_guids(images, pairs, guid):
    data=UUID(guid).bytes_le
    for pe,at in zip(images,pairs):
        require(v.image_bytes(pe,at,16)==data and not has_relocation(pe,at,16), 'Different Delphi interface GUID')


def source_guid(source, kind):
    matches=re.findall(re.escape(kind) + r" = interface[^\r\n]*\s*\[\s*'\{([A-F0-9-]+)\}'\s*\]",source,re.I)
    guid,=matches
    return guid


def property_bindings(compiled,native,mapped,idr,rows):
    images = compiled,native
    source = SOURCE.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'],'Changed proven Classes source')
    entries={at for values in idr.values() for at in values}
    for r in rows:
        a,b=r['va'],r['va']+r['size']
        require(idr[r['original_symbol']]=={a} and not any(a<x<b for x in entries), 'Ambiguous Classes owner')

    guid=source_guid(source,'IInterfaceComponentReference')
    for pair in ((0x41FC38,0x42C89C),(0x41FB5C,0x42C7C0),(0x42066C,0x42D2D0)):
        pair_guids(images,pair,guid)
        yield *pair,dict(kind='Exact IInterfaceComponentReference GUID from Pascal',guid=guid)

    typed_source=SYSUTILS.read_text(encoding='latin1')
    query=0x40D7A8,0x412B28
    query_object=0x40D7CC,0x412B4C
    for symbol,pair in (('IInterface',query),('TObject',query_object)):
        require(f'function Supports(const Instance: {symbol}; const IID: TGUID; out Intf): Boolean;' in typed_source
                and pair[0] in mapped[1,'sysutils.supports'] and pair[1] in idr['sysutils.supports'],
                'Different Supports overload or declaration')
    proof=exact(images,query,34,())
    yield *query,dict(kind='Full typed IInterface.QueryInterface Supports overload',proof=proof)
    iunknown=0x40D854,0x412BD4
    pair_guids(images,iunknown,'00000000-0000-0000-C000-000000000046')
    h=named(mapped,idr,'System.@HandleFinally')
    intf_clear=named(mapped,idr,'System.@IntfClear')
    proof=exact(images,query_object,134,(
        iunknown,h,intf_clear,query,named(mapped,idr,'System.TObject.GetInterface'),
    ),finally_handlers=(h[1],))
    yield *query_object,dict(kind='Full TObject Supports overload and IUnknown reference lifetime',proof=proof)

    type_source=TYPINFO.read_text(encoding='latin1')
    for name,ca,va,size,result,dependency in (
        ('GetInterfaceProp',0x415DD8,0x4219CC,125,': IInterface;', 'System.@IntfCopy'),
        ('SetInterfaceProp',0x415E58,0x421A4C,113,'; const Value: IInterface);', 'System.@IntfCopy'),
        ('GetVariantProp',0x415C34,0x421870,62,': Variant;', 'TypInfo.AssignVariant'),
    ):
        declaration=(f'{name}(Instance: TObject; PropInfo: PPropInfo'
                     + ('' if name=='SetInterfaceProp' else ')') + result)
        require(declaration in ' '.join(type_source.split()) and
                ca in mapped[1,'typinfo.'+name.casefold()] and va in idr['typinfo.'+name.casefold()],
                'Different PPropInfo overload declaration or entry')
        proof=exact(images,(ca,va),size,(named(mapped,idr,dependency),))
        yield ca,va,dict(kind='Complete Delphi PPropInfo overload and property transfer ABI',
                         symbol=name,proof=proof)

    finalizer=0x404704,0x406270
    witness=read(PRIOR)['bindings'][str(finalizer[0])]['proof']
    for pe,at,key in ((compiled,finalizer[0],'compiled_sha256'),(native,finalizer[1],'native_sha256')):
        require(v.sha(v.image_bytes(pe,at,witness['size']))==witness[key], 'Frozen full array finalizer proof differs')
    yield *finalizer,dict(kind='Previously proved complete Delphi array finalizer',proof=witness)
    variant_info=0x40105C,0x401134
    require('tkVariant   = 12;' in SYSTEM.read_text(encoding='latin1'), 'Unexpected Delphi Variant type kind')
    for pe,at in zip(images,variant_info):
        require(v.image_bytes(pe,slot(pe,at),9)==b'\x0c\x07Variant', 'Different System.Variant type info')
    yield *variant_info,dict(kind='Relocated Delphi tkVariant TypeInfo')

    classes = {}
    for label,ca,va in (('EReadError',0x416124,0x421FC4),('TComponent',0x4173B4,0x4233A8),
                        ('EStreamError',0x415F5C,0x421DFC),('Exception',0x4064AC,0x40AF14)):
        classes[label]=(ca,va)
        require(tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))==tuple(v.s.class_identity(compiled,native,label)),
                'Wrong Delphi property reader exception or component class')
        yield ca,va,dict(kind='Exact paired native class RTTI and VMT',class_name=label)

    module=mapped[2,'sysinit.hinstance'],{0x8FD668}
    for name,ca,va,text in (
        ('SAncestorNotFound',0x42354C,0x8FC004,"Ancestor for '%s' not found"),
        ('SPropertyException',0x4236B8,0x8FCB2C,'Error reading %s%s%s: %s'),
        ('SMemoryStreamError',0x4236D8,0x8FCBF8,'Out of memory while expanding memory stream'),
    ):
        require('@'+name in source,'Different reader or stream resource use')
        for pe,at,accepted in zip(images,(ca,va),module):
            item=resource_string_identity(pe,slot(pe,at))
            require(item and accepted=={item[0]} and item[1]=={0:text},'Wrong Classes resource or module')
        yield ca,va,dict(kind='Matched Win32 resource text and module',symbol=name,text=text)

    dot=0x42355C,0x8FC09C
    require("DotSep: string = '.';" in TYPINFO.read_text(encoding='latin1') and 'Name, DotSep, PropPath' in source,
            'Different property path separator')
    owners=[slot(pe,at) for pe,at in zip(images,dot)]
    require(mapped[2,'typinfo.dotsep']=={owners[0]},'Wrong TypInfo DotSep MAP cell')
    for pe,at in zip(images,owners):
        require(ansi_literal(pe,slot(pe,at))==bytes.fromhex('ffffffff010000002e00'), 'Different retained DotSep value')
    yield *dot,dict(kind='Relocated TypInfo.DotSep AnsiString slot',text='.')

    flags=0x423684,0x8FC990
    require('HeapAllocFlags: Word platform = 2;' in SYSTEM.read_text(encoding='latin1')
            and 'GlobalAllocPtr(HeapAllocFlags, NewCapacity)' in source, 'Wrong TMemoryStream allocation flags ABI')
    owners=[slot(pe,at) for pe,at in zip(images,flags)]
    require(mapped[2,'system.heapallocflags']=={owners[0]} and
            all(v.image_bytes(pe,at,2)==b'\x02\x00' and not has_relocation(pe,at,2)
                for pe,at in zip(images,owners)), 'Different native System allocation flag')
    yield *flags,dict(kind='Relocated two-byte System.HeapAllocFlags',initial_value=2)

    cells=0x41CA4C,0x429674
    require('SubComponents: array of TComponent;' in source and
            'SetLength(SubComponents, Length(SubComponents) + 1);' in source,
            'Different Classes subcomponent array declaration')
    for pe,cell in zip(images,cells):
        at=slot(pe,cell)
        raw=v.image_bytes(pe,at,30)
        require(raw[:2]==b'\x11\x03' and raw[5:17]==bytes.fromhex('0400000000000000ffffffff')
                and raw[21:29]==b'\x07Classes', 'Different four-byte subcomponent pointer array')
        role=slot(pe,slot(pe,at+17))
        require(v.image_bytes(pe,role,12)==b'\x07\x0aTComponent', 'Different subcomponent element kind or name')
    yield *cells,dict(kind='Verified Delphi array of TComponent references',element_size=4)

    getter=0x42026C,0x42CED0
    require('function GetComponentValue(Component: TComponent): string;' in source
            and mapped[1,'classes.getcomponentvalue']=={getter[0]}, 'Different component path getter')
    dependencies=tuple(named(mapped,idr,key) for key in ('System.@LStrAsg','Classes.OwnedBy','System.@LStrCatN',
                                                        'System.@LStrCat3','System.@LStrClr','System.@HandleFinally'))
    proof=exact(images,getter,252,dependencies,finally_handlers=(h[1],))
    yield *getter,dict(kind='Full Delphi nested component path getter',proof=proof)

    designer=0x4197E4,0x4258F4
    require('procedure GetDesigner(Obj: TPersistent; out Result: IDesignerNotify);' in source
            and mapped[1,'classes.getdesigner']=={designer[0]},'Different designer callback ABI')
    guid=source_guid(source,'IDesignerNotify')
    designer_guid=0x41986C,0x42597C
    pair_guids(images,designer_guid,guid)
    proof=exact(images,designer,134,(intf_clear,classes['TComponent'],designer_guid,
                   named(mapped,idr,'System.@CallDynaInst'),named(mapped,idr,'System.@IsClass')))
    yield *designer,dict(kind='Full persistent-owner designer lookup and IDesignerNotify GUID',proof=proof)

    skip=0x41E5DC,0x42B204
    require('procedure TReader.SkipComponent(SkipHeader: Boolean);' in source
            and mapped[1,'classes.treader.skipcomponent']=={skip[0]},'Different reader skip routine')
    dependencies=tuple(named(mapped,idr,key) for key in ('Classes.TReader.ReadStr','Classes.TReader.SkipProperty',
                        'Classes.TReader.EndOfList','Classes.TReader.ReadListEnd','System.@LStrArrayClr','System.@HandleFinally'))
    proof=exact(images,skip,165,dependencies,finally_handlers=(h[1],))
    yield *skip,dict(kind='Full borrowed TReader component skip helper',proof=proof)
