"""Check both complete resource import tables and the RTL bootstrap flag."""
from struct import pack

from address_link import ansi_literal, relocation_types, resource_string_identity
from runtime_slots import call, slot


def facts(v,h,c,n,mapped,rows):
    require=h.require
    r,=rows
    require(r['va']==0x41310C,'Unexpected SysUtils startup body')
    source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
    rtl=(v.D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas').read_text(encoding='latin1')
    require("HexDisplayPrefix: string = '$';" in source and
            "if ModuleIsCpp then HexDisplayPrefix := '0x';" in source and 'ModuleIsCpp: Boolean;' in rtl,
            'Different Pascal bootstrap flag and initial string declaration')
    pinned=v.load('_exact_Delphi_initialization_table_abi',
                  v.D/'experiments/delphi-unit-import-tables-20261121/imports_scope.py')
    images=c,n
    rel={id(im):relocation_types(im) for im in images}
    module_c,=mapped[2,'sysinit.hinstance']
    modules=module_c,0x8FD668
    result={}
    for off,role,count,width in ((27,'resstringimports',29,8),(37,'imports',40,12)):
        n_loader,prefix,suffix=pinned.LOADERS[role]
        c_loader,=mapped[1,'system.@init'+role]
        head,tail=bytes.fromhex(prefix),bytes.fromhex(suffix)
        facts=[]
        for im,start,module,loader in zip(images,(r['ca'],r['va']),modules,(c_loader,n_loader)):
            table=slot(im,start+off)
            require(v.image_bytes(im,start+off-1,1)==b'\xb8' and call(im,start+off+4)==loader
                    and v.image_bytes(im,loader,len(head))==head
                    and v.s.ptr(im,table)==count and table not in rel[id(im)],
                    'Different Delphi SysUtils table and loader role')
            if tail:
                at=loader+len(head)
                require(call(im,at) in (mapped[1,'system.loadresstring'] if im is c else {0x407AE0})
                        and v.image_bytes(im,at+5,len(tail))==tail,
                        'Different Delphi resource loader continuation')
            entries=[]
            for index in range(count):
                base=table+4+index*width
                dst,indirect=slot(im,base),slot(im,base+4)
                rva=dst-im.OPTIONAL_HEADER.ImageBase
                section=im.get_section_by_rva(rva)
                require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000
                        and 0<=rva-section.VirtualAddress<=section.Misc_VirtualSize-4,
                        'Different writable imported resource destination')
                resource=slot(im,indirect)
                identity=resource_string_identity(im,resource)
                require(identity is not None and identity[0]==module,
                        'Different PE resource descriptor module')
                if width==12:
                    require(v.s.ptr(im,base+8)==0 and base+8 not in rel[id(im)],
                            'Different optionally displaced resource descriptor')
                entries.append(dict(destination=dst,indirection=indirect,resource=resource,strings=identity[1]))
            require(len({e['destination'] for e in entries})==count,'Duplicate bootstrap resource destination')
            facts.append((table,loader,entries))
        (a,al,left),(b,bl,right)=facts
        require([(e['destination']-left[-1]['destination'],e['strings']) for e in left]
                ==[(e['destination']-right[-1]['destination'],e['strings']) for e in right],
                'Different complete typed resource import ordering')
        result[a,b]=dict(kind='paired_SysUtils_startup_import_table',record_stride=width,count=count,
                         operand=off,loader=role,compiled_loader=al,native_loader=bl,
                         compiled_entries=left,native_entries=right)

    a,b=[],[]
    for im,entry,module in zip(images,(r['ca'],r['va']),modules):
        flag=slot(im,entry+48)
        require(flag==module-3 and im.get_data(flag-im.OPTIONAL_HEADER.ImageBase,1) in (b'',b'\0')
                and v.image_bytes(im,entry+46,2)==bytes.fromhex('803d')
                and v.image_bytes(im,entry+52,1)==b'\0',
                'Different adjacent SysInit Boolean flag')
        prefix=slot(im,entry+56)
        text=slot(im,entry+61)
        require(ansi_literal(im,slot(im,prefix))==pack('<iI',-1,1)+b'$\0'
                and ansi_literal(im,text)==pack('<iI',-1,2)+b'0x\0'
                and call(im,entry+65) in (mapped[1,'system.@lstrasg'] if im is c else {0x405454}),
                'Different SysUtils conditional display-prefix initialization')
        a.append(flag)
        b.append(prefix)
    require(mapped[2,'sysinit.moduleiscpp']=={a[0]} and mapped[2,'sysutils.hexdisplayprefix']=={b[0]},
            'Different typed bootstrap flag or output variable MAP name')
    result[tuple(a)]=dict(kind='paired_SysInit_Boolean_from_resource_module_storage',operand=48,
                          module_addresses=modules,module_relative_offset=-3,width=1)
    result[tuple(b)]=dict(kind='paired_SysUtils_initialized_HexDisplayPrefix',operand=56,
                          init_value='$',cpp_value='0x',width=4)
    return result
