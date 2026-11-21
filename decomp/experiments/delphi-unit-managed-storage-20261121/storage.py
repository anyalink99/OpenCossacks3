"""Check Delphi lifecycle records, ordinal RTTI, and managed string cleanup."""
import re
from struct import pack

from address_link import ansi_literal, relocation_types
from runtime_slots import call, slot

INIT_GRAPHICS=0x43969C
FINI_GRAPHICS=0x4395C8
FINI_THEMES=0x461778
FINI_MENUS=0x486078


def facts(v, h, c, n, mapped, rows):
    require=h.require
    pairs={}
    images=(c,n)
    reloc={id(im):relocation_types(im) for im in images}

    def raw_type(im, cell, prefix):
        dst=slot(im,cell)
        sec=im.get_section_by_rva(dst-im.OPTIONAL_HEADER.ImageBase)
        require(sec and not sec.Characteristics&0x80000000
                and v.image_bytes(im,dst,len(prefix))==prefix
                and not any(dst<=o<dst+len(prefix) for o in reloc[id(im)]),
                'Different relocated Delphi type data')
        return dst

    def string_type(im, cell):
        return raw_type(im,cell,b'\x0a\x06String')

    def runtime(im, at, label, target):
        result=call(im,at)
        require(result in (mapped[1,label] if im is c else {target}), 'Different Delphi managed-type consumer')

    def managed_record(r, offsets, name, width, declaration):
        path=v.D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
        source=path.read_text(encoding='latin1')
        require(re.search(declaration,source,re.I|re.S), 'Different Pascal record declaration')
        type_name=name.encode('ascii')
        header=bytes((14,len(type_name)))+type_name+pack('<II',width,1)
        cells=[]
        for im,start in zip(images,(r['ca'],r['va'])):
            cell=slot(im,start+offsets[0])
            for off in offsets:
                require(slot(im,start+off)==cell and v.image_bytes(im,start+off-2,2)==b'\x8b\x15',
                        'Different use of managed-record type descriptor')
                runtime(im,start+off+4,'system.@finalizearray',0x406270)
            dst=raw_type(im,cell,header)
            member=dst+len(header)
            string_type(im,slot(im,member))
            require(v.s.ptr(im,member+4)==4 and member+4 not in reloc[id(im)],
                    'Different managed String field offset')
            cells.append(cell)
        pairs[tuple(cells)]=dict(kind='paired_Delphi_managed_record_RTTI',record=name,record_width=width,
                                  string_field_offset=4,use_offsets=list(offsets))

    def managed_string(r, offset, module, variable, source):
        match=re.search(r'\b'+variable+r"\s*:\s*string\s*=\s*'([^']+)';",source,re.I)
        require(bool(match),'Different source-initialized managed string value')
        value=match[1].encode('latin1')
        signature=pack('<iI',-1,len(value))+value+b'\0'
        cells=[]
        for im,start in zip(images,(r['ca'],r['va'])):
            cell=slot(im,start+offset)
            require(v.image_bytes(im,start+offset-1,1)==b'\xb8'
                    and ansi_literal(im,slot(im,cell))==signature,
                    'Different initialized Delphi string slot')
            runtime(im,start+offset+4,'system.@lstrclr',0x405400)
            cells.append(cell)
        require(mapped[2,(module+'.'+variable).lower()]=={cells[0]},'Different Delphi string slot MAP owner')
        pairs[tuple(cells)]=dict(kind='paired_source_initialized_AnsiString',symbol=module+'.'+variable,
                                  operand=offset,length=len(value),literal_sha256=v.sha(signature))

    for r in rows:
        va=r['va']
        if va==INIT_GRAPHICS:
            source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
            for off,name,definition,ordinal,minimum,maximum in (
                (221,'TColor','-$7FFFFFFF-1..$7FFFFFFF',4,-2147483648,2147483647),
                (241,'TFontCharset','0..255',1,0,255),
            ):
                require(name+' = '+definition+';' in source and 'RegisterIntegerConsts(TypeInfo('+name+'),' in source,
                        'Different Pascal ordinal type and consuming constructor')
                encoded=name.encode('ascii')
                body=bytes((1,len(encoded)))+encoded+pack('<Bii',ordinal,minimum,maximum)
                addresses=[]
                for im,start in zip(images,(r['ca'],va)):
                    addr=slot(im,start+off)
                    require(v.image_bytes(im,start+off-1,1)==b'\xa1', 'Different typed EAX RTTI operand')
                    runtime(im,start+off+4,'classes.registerintegerconsts',0x4244C0)
                    raw_type(im,addr,body)
                    addresses.append(addr)
                pairs[tuple(addresses)]=dict(kind='paired_Delphi_ordinal_RTTI',type_name=name,
                                            ordinal=ordinal,bounds=[minimum,maximum],operand=off)
        elif va==FINI_GRAPHICS:
            managed_record(r,(157,178),'TIdentMapEntry',8,
                           r'TIdentMapEntry\s*=\s*record\s*Value:\s*Integer;\s*Name:\s*String;\s*end;')
        elif va in (FINI_THEMES,FINI_MENUS):
            source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
            module,variable,offset=('Themes','Copyright',36) if va==FINI_THEMES else ('Menus','ValidMenuHotkeys',77)
            managed_string(r,offset,module,variable,source)
        if va==FINI_MENUS:
            require('MenuKeyCaps: array[TMenuKeyCap] of string' in source,'Different MenuKeyCaps Pascal type')
            cinit,=mapped[1,'menus.menus']
            runtime_units=v.load('_retained_menu_import_records',v.D/'experiments/delphi-unit-import-tables-20261121/imports_scope.py')
            tables=runtime_units.facts(v,h,c,n,mapped,[dict(unit='Menus',role='initialization',ca=cinit,va=0x4860E8)])
            contract,=tables.values()
            require(contract['count']==18,'Different menu key caption resource count')
            arrays=[]
            types=[]
            for im,start,records in ((c,r['ca'],contract['compiled_entries']),
                                      (n,va,contract['native_entries'])):
                base=slot(im,start+56)
                require(v.image_bytes(im,start+60,5)==bytes.fromhex('b912000000') and
                        sorted(q['destination'] for q in records)==list(range(base,base+18*4,4)),
                        'Different managed element extent for menu caption cleanup')
                typ=slot(im,start+67)
                string_type(im,typ)
                runtime(im,start+71,'system.@finalizearray',0x406270)
                arrays.append(base)
                types.append(typ)
            require(mapped[2,'menus.menukeycaps']=={arrays[0]},'Different named caption array')
            pairs[tuple(arrays)]=dict(kind='paired_initialized_menu_caption_array',length=18,
                                     init_tables=[contract['compiled_table'],contract['native_table']])
            pairs[tuple(types)]=dict(kind='paired_Delphi_AnsiString_RTTI',operand=67,length=18)
    return pairs
