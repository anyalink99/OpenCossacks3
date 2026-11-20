"""Verify string conversions and independently named VarUtils OleAut32 slots."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, has_relocation, image_bytes, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE=Path(__file__).resolve().parent
BASE=v.D/'experiments'
REG=BASE/'tnt-unicode-registration-20261119/registration.py'
RTL=v.D/'reference/delphi7/Source/Rtl/Sys'
REFERENCE=RTL/'Variants.pas'
UTILS=RTL/'VarUtils.pas'
SYSUTILS=RTL/'SysUtils.pas'
SOURCE=v.D/'recovered/pascal-variants-source-20261120/VariantsRecovered.pas'
DPR=SOURCE.parent/'VariantsSourceProbe.dpr'
INPUTS=(HERE/'variant_strings.py',REG,REFERENCE,UTILS,SYSUTILS,SOURCE,DPR)
reg=v.load('_variant_string_extent',REG)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    chunks=index['ranges'][str(va)]['chunks']
    require(chunks==item['native_chunks'] and bounds[ca]['upper_bound']>=ca+size and not any(
        x['start']<va+size and va<x['end'] for key,other in index['ranges'].items()
        if int(key)!=va for x in other['chunks']), 'Variant conversion overlaps another owner')
    hc,=mapped[1,'system.@handlefinally']
    hn=0x404D1C
    graphs=[]
    for pe,at,handler in ((compiled,ca,hc),(native,va,hn)):
        raw=image_bytes(pe,at,size)
        code=v.decode(raw,at)
        fields=address_fields(code,at,pe)
        closed_cfg(code,at,fields,(handler,))
        graphs.append((raw,code,dict(end=at+size,instructions=[[i.address-at,i.size] for i in code],
             fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])))
    (left,ld,lg),(right,_rd,rg)=graphs
    patches=v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    indexed=sum(r['end']-r['start'] for r in chunks)
    row=dict(symbol=item['symbol'],map_symbol=item['symbol'],name=item['symbol'].partition('.')[2],
             va=va,compiled_va=ca,size=size,native_chunks=chunks,indexed_bytes=indexed,
             outside_index_bytes=size-indexed,profile='ordinary',status='full_pascal_exact',
             code=left.hex(),native=right.hex(),compiled_sha256=v.sha(left),native_sha256=v.sha(right),
             patches=patches,graph=lg,native_graph=rg,compiled_finally_handlers=[hc],
             instruction_sizes=[i.size for i in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right,'Variant conversion replay differs')
    return row


def slot(image,at):
    require(relocation_types(image).get(at)==3,'Missing Variant address relocation')
    return v.s.ptr(image,at)


def literal(image,at,text):
    section=image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
    require(section and not section.Characteristics&0x80000000 and not has_relocation(image,at,len(text))
            and image_bytes(image,at,len(text))==text, 'Different Variant API name')


def api_producer(image,owner,export_offset,name):
    thunk=import_thunks(image)
    require(image_bytes(image,owner+4,1)==b'\x68' and
            thunk(reg.direct_call(image,owner+9))==(b'kernel32.dll',b'GetModuleHandleA'),
            'VarUtils does not select OleAut32')
    literal(image,slot(image,owner+5),b'oleaut32.dll\0')
    at=owner+export_offset
    require(image_bytes(image,at-18,2)==b'\x55\xba' and image_bytes(image,at-12,1)==b'\xb8' and
            image_bytes(image,at-2,2)==b'\x59\xa3','Different VarUtils default, name and result store ABI')
    fallback=slot(image,at-16)
    literal(image,slot(image,at-11),name.encode('ascii')+b'\0')
    resolver=reg.direct_call(image,at-7)
    head=image_bytes(image,resolver,43)
    require(head[:25]==bytes.fromhex('558bec538bda8bd38b4d088379fc007415508b45088b40fc50') and
            thunk(reg.direct_call(image,resolver+0x19))==(b'kernel32.dll',b'GetProcAddress') and
            head[30:]==bytes.fromhex('8bd085d275028bd38bc25b5dc3'),
            'Different GetProcAddress fallback routine')
    return dict(init=owner,fallback=fallback,api_slot=slot(image,at),resolver=resolver)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    source=SOURCE.read_text(encoding='latin1')
    stock=REFERENCE.read_text(encoding='latin1').replace('unit Variants;','unit VariantsRecovered;',1)
    normalize=lambda content:[line.rstrip() for line in content.rstrip().splitlines()]
    require(normalize(source)==normalize(stock),'Different Pascal Variant copy beyond its unit name')
    for row in read(HERE/'forecast.json')['bodies']:
        require(idr[row['original_symbol'].casefold()]=={row['va']},'Native named Variant owner is ambiguous')
    images=compiled,native
    for name in ('VarToWStr','VarToLStr','VarFromLStr'):
        ca,=mapped[1,'variantsrecovered._'+name.casefold()]
        va,=idr['variants.@'+name.casefold()]
        require(re.search(r'\bprocedure _'+name+r'\(',source),'Missing source Variant runtime helper')
        yield ca,va,dict(kind='Paired Delphi MAP and unique named native Variant runtime', symbol=name)

    targets=(
        ('VarI4FromStr',0x141,'VarToIntAsString',0x34,0x41A674),
        ('VarR8FromStr',0x16D,'VarToDoubleAsString',0x39,0x41BC20),
        ('VarDateFromStr',0x183,'VarToDateAsString',0x3C,0x41C308),
        ('VarCyFromStr',0x199,'VarToCurrencyAsString',0x39,0x41C8A0),
        ('VarBoolFromStr',0x1AF,'VarToBoolAsString',0x39,0x41B714),
    )
    varutils=UTILS.read_text(encoding='latin1')
    c_init,=mapped[1,'varutils.initializevarutils']
    n_init,=idr['_unit32.sub_004188d4']
    for api,offset,consumer,field,va in targets:
        require(f"{api} := FindProc('{api}', @Backup{api});" in varutils and
                f'{api}(S, VAR_LOCALE_USER_DEFAULT, 0,' in source,'Different VarUtils API role or fallback')
        ca,=mapped[1,'variantsrecovered.'+consumer.casefold()]
        c_fallback,=mapped[1,'varutils.backup'+api.casefold()]
        c_storage,=mapped[2,'varutils.'+api.casefold()]
        evidence=[api_producer(pe,at,offset,api) for pe,at in zip(images,(c_init,n_init))]
        require(evidence[0]['fallback']==c_fallback and evidence[0]['api_slot']==c_storage,
                'Different Delphi MAP VarUtils producer')
        aliases=tuple(slot(pe,at+field) for pe,at in zip(images,(ca,va)))
        require(all(slot(pe,target)==proof['api_slot'] for pe,target,proof in zip(images,aliases,evidence)),
                'Variant conversion consumes another OleAut32 slot')
        yield *aliases,dict(kind='Exact OleAut32 export and named initialized procedure variable',
                            api=api,records=evidence)

    c_bool,=mapped[1,'variantsrecovered._vartobool']
    n_bool,=idr['variants.@vartobool']
    cb=reg.direct_call(compiled,c_bool)
    nb=reg.direct_call(native,n_bool)
    require(mapped[1,'variantsrecovered._vartoboolean']=={cb} and all(
        image_bytes(pe,at+5,8)==bytes.fromhex('f6d819c0f7d8c355')
        for pe,at in zip(images,(c_bool,n_bool))),'Different signed Boolean runtime wrapper')
    yield cb,nb,dict(kind='Paired VarToBool wrapper calls the Boolean converter')

    cr,nr=0x412180,0x419748
    require(cr in mapped[1,'variantsrecovered.varresultcheck'] and nr in idr['variants.varresultcheck']
            and 'procedure VarResultCheck(AResult: HRESULT; ASourceType, ADestType: TVarType); overload;' in source,
            'Ambiguous typed VarResultCheck overload')
    bodies=[]
    for pe,at,i in ((compiled,cr,0),(native,nr,1)):
        raw=bytearray(image_bytes(pe,at,51))
        require(raw[:22]==bytes.fromhex('5385c0742c8bd881eb05000280740783eb05740deb16'),
                'Different typed HRESULT mismatch and overflow dispatch')
        for off,name in ((0x1A,'varcasterror'),(0x25,'varoverflowerror'),(0x2C,'translateresult')):
            target=reg.direct_call(pe,at+off)
            candidates=mapped[1,'variantsrecovered.'+name] if i==0 else idr['variants.'+name]
            require(target in candidates,'VarResultCheck calls another typed error handler')
            raw[off+1:off+5]=bytes(4)
        require(raw[-2:]==b'\x5b\xc3','Different HRESULT handler return')
        bodies.append(bytes(raw))
    require(bodies[0]==bodies[1],'Different typed VarResultCheck instructions')
    yield cr,nr,dict(kind='Full typed HRESULT and source/destination TVarType dispatch')

    src=SYSUTILS.read_text(encoding='latin1')
    for name,ca,va,size,off in (('Extended',0x407254,0x40EB0C,25,0x11),
                                ('Double',0x407270,0x40EB28,41,0x14)):
        require(f'function TryStrToFloat(const S: string; out Value: {name}): Boolean;' in src and
                ca in mapped[1,'sysutils.trystrtofloat'] and va in idr['sysutils.trystrtofloat'],
                'Missing typed TryStrToFloat overload')
        normalized=[]
        cpchar,=mapped[1,'system.@lstrtopchar']
        npchar,=idr['system.@lstrtopchar']
        first = 8 if name=='Extended' else 0xB
        for pe,at,target,pchar in zip(images,(ca,va),(0x4070E0,0x40E95C),(cpchar,npchar)):
            raw=bytearray(image_bytes(pe,at,size))
            require(reg.direct_call(pe,at+first)==pchar and raw[-3:]==b'\x5e\x5b\xc3',
                    'TryStrToFloat string ABI or return differs')
            for call in (first,off):
                raw[call+1:call+5]=bytes(4)
            normalized.append(bytes(raw))

            require(reg.direct_call(pe,at+off)==target and image_bytes(pe,at+off-2,2)==b'\x33\xc9',
                    'Different fvExtended formatter in TryStrToFloat')
            if name=='Double':
                require(image_bytes(pe,at+0x1D,5)==bytes.fromhex('db2c24dd1e'),
                        'Different Double overload narrowing')
        require(normalized[0]==normalized[1],'Different typed float conversion wrapper')
        yield ca,va,dict(kind='Delphi typed conversion overload and result width', type=name)
