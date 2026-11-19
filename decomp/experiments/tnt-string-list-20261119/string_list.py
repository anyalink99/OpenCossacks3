"""Bind TNT string list overrides, managed record layout and retained error paths."""
from pathlib import Path
import re
import struct

from address_link import Field, address_fields, closed_cfg, relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
CARRIER = v.D/'recovered/pascal-fast-tnt-112'
REGISTRATION = BASE/'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_tnt_list_extent',REGISTRATION)
WIDE = CARRIER/'TntWideStrings.pas'
SYSTEM = CARRIER/'TntSystem.pas'
CLASSES = CARRIER/'TntClasses.pas'
DELPHI_RUNTIME = v.D/'reference/delphi7/Source/Rtl/Sys/System.pas'
STRINGS = v.D/'reference/delphi7/Source/Rtl/Common/RTLConsts.pas'
HISTORICAL = BASE/'save-replay-10/native-bindings.json'
DRAWING = BASE/'fast-tnt-122/proof.json'
CONVERSION = BASE/'fast-tnt-118/proof.json'
EXCHANGE = BASE/'fast-tnt-112/proof.json'
INPUTS = (Path(__file__).resolve(),REGISTRATION,WIDE,SYSTEM,CLASSES,DELPHI_RUNTIME,STRINGS,HISTORICAL,
          DRAWING,CONVERSION,EXCHANGE,*REG.INPUTS)
prove_owner = REG.prove_owner


def overrides(compiled,native,mapped):
    slots = {'Destroy':-4,'AddObject':60,'Clear':72,'Delete':76,'Exchange':80,'Get':12,
             'GetObject':24,'InsertObject':104,'Put':32,'PutObject':36}
    source = CLASSES.read_text(encoding='latin1')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol = row['symbol']
        _,klass,method = symbol.split('.')
        cv,nv = v.s.class_identity(compiled,native,klass)
        ca, = mapped[1,symbol.casefold()]
        va = row['va']
        slot = slots[method]
        require(re.search(r'\b(?:procedure|function|destructor)\s+'+method+
                          r'\b(?:\([^)]*\))?(?:\s*:\s*\w+)?\s*;\s*override;',
                          source,re.I), 'Pascal override declaration is absent for '+symbol)
        for pe,vm,start in ((compiled,cv,ca),(native,nv,va)):
            require(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==start,
                    'Delphi VMT method owner differs: '+symbol)
        yield ca,va,dict(kind='Same virtual override and Delphi VMT entry',class_name=klass,
                         slot=slot,compiled_vmt=cv,native_vmt=nv)


def strings_and_finalization(compiled,native,mapped,index):
    source = WIDE.read_text(encoding='latin1')
    require(re.search(r'\bTWideStringItem = record\s+FString: WideString;\s+FObject: TObject;\s+end;',source),
            'Wide string item Pascal field order differs')
    for pe,at in ((compiled,0x474750),(native,0x8D6C60)):
        relocs = relocation_types(pe)
        info = v.s.ptr(pe,at)
        require(relocs.get(at)==3 and info==at+4,'Delphi managed record pointer differs')
        raw = v.image_bytes(pe,info,34)
        require(raw[:17]==b'\x0e\x0fTWideStringItem' and
                struct.unpack_from('<2I',raw,17)==(8,1) and raw[29:33]==bytes(4) and
                relocs.get(info+25)==3,'Record size or single managed field offset differs')
        wide_cell, = struct.unpack_from('<I',raw,25)
        require(relocs.get(wide_cell)==3 and v.image_bytes(pe,v.s.ptr(pe,wide_cell),12)==b'\x0b\x0aWideString',
                'The managed record field is not WideString')
    yield 0x474750,0x8D6C60,dict(kind='Managed Delphi record type with one WideString field',
                               record_name='TWideStringItem',size=8,managed_offset=0)

    symbol = 'System.@FinalizeArray'
    ca, = mapped[1,symbol.casefold()]
    va = read(HISTORICAL)[symbol]
    source = DELPHI_RUNTIME.read_text(encoding='latin1')
    prefix = bytes.fromhex('83f9000f84e00000005053565789c389d689cf31d28a068a56013c0a74253c0b743e'
                           '3c0c74513c0d745c3c0e74763c0f0f84840000003c110f848b000000e997')
    require(va==0x406270 and 'procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);' in source
            and index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+234)]
            and v.image_bytes(compiled,ca,len(prefix))==v.image_bytes(native,va,len(prefix))==prefix,
            'Delphi FinalizeArray intrinsic, type dispatch or historical binding differs')
    yield ca,va,dict(kind='Pinned compiler intrinsic with complete type selector dispatch prefix',
                     symbol=symbol,native_sha256=v.sha(v.image_bytes(native,va,234)))

    path = STRINGS.read_text(encoding='latin1')
    owner, = mapped[2,'sysinit.hinstance']
    for name,cc,nc in (('SDuplicateString',0x488254,0x8FBEF8),('SListIndexError',0x4884C0,0x8FC920),
                       ('SSortedListError',0x488324,0x8FC1DC)):
        text, = re.findall(r'\b'+name+r"\s*=\s*'([^']+)';",path)
        require('Error(PResStringRec(@'+name+'),' in CLASSES.read_text(encoding='latin1'),
                'Pascal list error choice differs')
        for pe,cell,module in ((compiled,cc,owner),(native,nc,0x8FD668)):
            require(relocation_types(pe).get(cell)==3 and
                    resource_string_identity(pe,v.s.ptr(pe,cell))==(module,{0:text}),
                    'Delphi list error resource differs: '+name)
        yield cc,nc,dict(kind='Complete Delphi resource text and module',symbol=name,text=text)


def retained(compiled,native,mapped):
    for path,name,va in ((DRAWING,'TntWindows.Tnt_LoadStringW',0x8D3DD8),
                         (CONVERSION,'TntSystem.UTF8ToWideString',0x8E4638),
                         (EXCHANGE,'TntClasses.TTntStringList.ExchangeItems',0x8D6104)):
        row, = (r for r in read(path)['functions'] if r['va']==va)
        require(row.get('map_symbol',row.get('symbol')).casefold()==name.casefold()
                and row['status']=='full_pascal_exact','Accepted TNT helper identity differs')
        ca, = mapped[1,name.casefold()]
        raw = v.image_bytes(native,va,row['size'])
        require(v.sha(raw)==row['native_sha256'],'Accepted TNT helper bytes differ')
        if path == EXCHANGE:
            require(v.image_bytes(compiled,ca,len(raw))==raw and len(raw)==35,'ExchangeItems source bytes differ')
        yield ca,va,dict(kind='Accepted named TNT helper and pinned native body',
                         symbol=name,size=len(raw),native_sha256=v.sha(raw))


def pinned_calls(compiled,native,mapped,idr,code,raw,ca,va,existing):
    c_slots = REG.code_fields(compiled,ca,len(code))[1]
    n_slots = REG.code_fields(native,va,len(raw))[1]
    require(c_slots.keys()==n_slots.keys(),'TNT error helper operand offsets differ')
    local = dict(existing)
    for offset,field in c_slots.items():
        other = n_slots[offset]
        require((field.kind,field.width,field.relative)==(other.kind,other.width,other.relative),
                'TNT error helper operand shape differs')
        if ca<=field.target<ca+len(code):
            require(other.target-va==field.target-ca,'TNT error helper internal edge differs')
        elif field.target in local:
            require(local[field.target]==other.target,'TNT error helper retained identity differs')
        else:
            identities = [name for (segment,name),addresses in mapped.items()
                          if segment==1 and addresses=={field.target} and idr[name]=={other.target}]
            require(field.kind=='relative_branch' and identities,
                    f'Unproved TNT error helper operand at {offset:#x}: {field.target:#x} -> {other.target:#x}')
            local[field.target]=other.target
    return local


def resource_loader(compiled,native,mapped,idr,pairs,index):
    source = SYSTEM.read_text(encoding='latin1')
    require('WideCustomLoadResString(ResStringRec, Result)' in source and
            'Tnt_LoadStringW(FindResourceHInstance(ResStringRec.Module^)' in source and
            'UTF8ToWideString(PAnsiChar(PCustom + Length(UTF8_BOM)))' in source,
            'TNT resource loader source roles differ')
    loader, = mapped[1,'tntsystem.wideloadresstring']
    callback, = mapped[2,'tntsystem.widecustomloadresstring']
    va, size = 0x8E4518,262
    require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+249)],
            'Native resource resolver entry moved')
    for pe,start,slot,bom in ((compiled,loader,callback,0x4828DC),(native,va,0x905CD4,0x8E4620)):
        raw = v.image_bytes(pe,start,size)
        _,fields = REG.code_fields(pe,start,size)
        require(raw[0x35:0x37]==b'\x83\x3d' and raw[0x42:0x44]==b'\xff\x15' and
                fields[0x37].target==fields[0x44].target==slot and fields[0xA6].target==bom
                and v.image_bytes(pe,bom,4)==b'\xef\xbb\xbf\0', 'Resource hook or UTF-8 marker differs')
        segment=pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase)
        offset=slot-pe.OPTIONAL_HEADER.ImageBase-segment.VirtualAddress
        require(segment.Characteristics&0x80000000 and not segment.Characteristics&0x20000000
                and offset+4<=segment.Misc_VirtualSize and
                (offset>=segment.SizeOfRawData or v.image_bytes(pe,slot,4)==bytes(4)),
                'Delphi resource hook is not the zero-initialized writable code pointer')
    data = {callback:0x905CD4,0x4828DC:0x8E4620}
    code,raw = (v.image_bytes(pe,at,size) for pe,at in ((compiled,loader),(native,va)))
    anchors = pinned_calls(compiled,native,mapped,idr,code,raw,loader,va,{**pairs,**data})
    patches = v.prove_body(code,loader,compiled,raw,va,native,anchors,finally_handlers=(0x404D1C,))
    yield loader,va,dict(kind='Complete retained resource resolver with qualified loader and hook',
                        native_sha256=v.sha(raw),patches=patches)


def errors(compiled,native,mapped,idr,pairs,index):
    body = WIDE.read_text(encoding='latin1')
    require('raise EStringListError.CreateFmt(Msg, [Data]) at ReturnAddr;' in body and
            'Error(WideLoadResString(Msg), Data);' in body,'TWideStrings error overloads differ')
    variants = mapped[1,'tntwidestrings.twidestrings.error']
    ca,outer = sorted(variants)
    va = 0x8D7278
    rel= b'\x8b\x45\x04\xc3'
    require(v.image_bytes(compiled,ca-4,4)==v.image_bytes(native,va-4,4)==rel,
            'Nested ReturnAddr does not return the caller frame address')
    c_vmt,n_vmt = v.s.class_identity(compiled,native,'EStringListError')
    require(n_vmt-76==0x4221DC,'Native list error VMT differs')
    for pe,vm in ((compiled,c_vmt),(native,n_vmt)):
        require(relocation_types(pe).get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm,'List error VMT lacks class self pointer')
    code,raw = (v.image_bytes(pe,at,115) for pe,at in ((compiled,ca),(native,va)))
    anchors=pinned_calls(compiled,native,mapped,idr,code,raw,ca,va,
                         {**pairs,ca-4:va-4,c_vmt-76:n_vmt-76})
    masked=[]
    for pe,at,data in ((compiled,ca,code),(native,va,raw)):
        ins=v.decode(data,at)
        fields=address_fields(ins,at,pe)
        offsets={f.offset:f for f in fields}
        require(data[0x4B]==0xE9 and offsets[0x4C].target in
                (mapped[1,'system.@raiseexcept'] if pe is compiled else {0x404D54})
                and data[0x50:0x58]==bytes.fromhex('33c05a5959648910')
                and offsets[0x15].target==at+0x66 and offsets[0x59].target==at+0x6D
                and data[0x6B:0x6D]==b'\xeb\xf0' and data[-1:]==b'\xc3',
                'Nonreturning list-error transfer or Delphi cleanup differs')
        # Audit the unreachable compiler-emitted normal unlink separately.
        # The retained native error overload has no source installation.
        dead=Field(0,0,'audited_unreachable_normal_unlink',at+0x50,False)
        handler,=mapped[1,'system.@handlefinally'] if pe is compiled else {0x404D1C}
        closed_cfg(ins,at,fields+[dead],(handler,))
        value=bytearray(data)
        for field in fields:
            value[field.offset:field.offset+field.width]=bytes(field.width)
        masked.append(bytes(value))
    require(masked[0]==masked[1],'Retained formatted exception instructions differ')
    yield ca,va,dict(kind='Retained WideString error overload with source ReturnAddr and nonreturning raise',
                     size=115,native_sha256=v.sha(raw),native_terminal=va+0x4B,
                     native_dependencies=sorted(anchors.values()))

    va=0x8D72EC
    size=85
    require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+size)],
            'Native PResStringRec error overload extent differs')
    code,raw=(v.image_bytes(pe,at,size) for pe,at in ((compiled,outer),(native,va)))
    anchors=pinned_calls(compiled,native,mapped,idr,code,raw,outer,va,pairs)
    patches=v.prove_body(code,outer,compiled,raw,va,native,anchors,finally_handlers=(0x404D1C,))
    yield outer,va,dict(kind='Complete PResStringRec error overload and formatting dispatch',
                        native_sha256=v.sha(raw),size=size,patches=patches)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from overrides(compiled,native,mapped)
    yield from strings_and_finalization(compiled,native,mapped,index)
    yield from retained(compiled,native,mapped)
    yield from resource_loader(compiled,native,mapped,idr,pairs,index)
    yield from errors(compiled,native,mapped,idr,pairs,index)
