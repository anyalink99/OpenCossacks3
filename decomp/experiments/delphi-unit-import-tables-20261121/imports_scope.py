"""Validate Delphi unit initialization import records and their runtime ABI."""
from address_link import relocation_types, resource_string_identity


LOADERS = {
    'resstrings': (0x4050C0, '5331db57568b3c188d7418048b46048b1601d801da',
                    '83c6084f75ec5e5f5bc3'),
    'resstringimports': (0x4050E4, '5331db57568b3c188d7418048b46048b168b041801da',
                          '83c6084f75eb5e5f5bc3'),
    'imports': (0x40510C, '5331db57568b3c188d7418048b46048b168b041803460889041a83c60c4f75ec5e5f5bc3', ''),
}
ROLES = {
    'buttons': ('imports', 10),
    'dialogs': ('imports', 15),
    'extctrls': ('resstrings', 47),
    'forms': ('imports', 1),
    'idcomponent': ('resstringimports', 9),
    'menus': ('resstringimports', 18),
}


def facts(v, helper, c, n, mapped, rows):
    require = helper.require
    reloc = {id(image): relocation_types(image) for image in (c,n)}
    out = {}

    def slot(image, address):
        require(reloc[id(image)].get(address)==3, 'Missing Delphi table pointer relocation')
        return v.s.ptr(image,address)

    def call(image, address):
        code = v.image_bytes(image,address,5)
        require(code[0]==0xE8, 'Expected direct Delphi table loader call')
        return address+5+int.from_bytes(code[1:],'little',signed=True)

    def readable(image, address, width, writable):
        rva = address-image.OPTIONAL_HEADER.ImageBase
        s = image.get_section_by_rva(rva)
        require(s and 0<=rva-s.VirtualAddress<=s.Misc_VirtualSize-width
                and bool(s.Characteristics&0x80000000)==writable, 'Different table storage extent')

    def string_resource(image, address):
        resource = resource_string_identity(image,address)
        expected = mapped[2,'sysinit.hinstance'] if image is c else {0x8FD668}
        require(resource and resource[0] in expected, 'Different resource descriptor module ownership')
        return resource[1]

    for row in rows:
        unit = row['unit'].casefold()
        if row['role']!='initialization' or unit not in ROLES:
            continue
        role,count = ROLES[unit]
        expected,head,tail = LOADERS[role]
        head,tail = bytes.fromhex(head),bytes.fromhex(tail)
        tables=[]
        for image,start,loader in ((c,row['ca'],next(iter(mapped[1,'system.@init'+role]))),
                                   (n,row['va'],expected)):
            require(v.image_bytes(image,start+9,1)==b'\xb8' and call(image,start+14)==loader,
                    'Different unit startup loader call')
            require(v.image_bytes(image,loader,len(head))==head, 'Different Delphi initialization loader prefix')
            if tail:
                at=loader+len(head)
                dest=call(image,at)
                targets=mapped[1,'system.loadresstring'] if image is c else {0x407AE0}
                require(dest in targets and v.image_bytes(image,at+5,len(tail))==tail,
                        'Different Delphi resource loader continuation')
            root=slot(image,start+10)
            width=12 if role=='imports' else 8
            require(v.s.ptr(image,root)==count and root not in reloc[id(image)], 'Different unit import table count')
            readable(image,root,4+count*width,False)
            entries=[]
            for i in range(count):
                at=root+4+i*width
                dest,source=slot(image,at),slot(image,at+4)
                readable(image,dest,4,True)
                source=source if role=='resstrings' else slot(image,source)
                if width==12:
                    require(v.s.ptr(image,at+8)==0 and at+8 not in reloc[id(image)],
                            'Unexpected Delphi import variable offset')
                if unit=='forms':
                    cv,nv=v.s.class_identity(c,n,'THintWindow')
                    expect=cv if image is c else nv
                    require(source==expect,
                            'Different THintWindow instance class import')
                    semantic='THintWindow VMT reference'
                else:
                    semantic=string_resource(image,source)
                entries.append(dict(destination=dest,source=source,value=semantic))
            tables.append((root,loader,entries))
        (ca,cl,left),(na,nl,right)=tables
        require([(r['destination']-left[-1]['destination'],r['value']) for r in left]
                 ==[(r['destination']-right[-1]['destination'],r['value']) for r in right],
                'Different resources or typed destination order')
        out[ca,na]=dict(kind='paired_delphi_initialization_import_table',unit=unit,loader=role,
                        stride=width,count=count,compiled_table=ca,native_table=na,compiled_abi=cl,native_abi=nl,
                        compiled_entries=left,native_entries=right)
        if unit=='forms':
            destinations=[]
            uses=(helper.import_thunks(c),helper.import_thunks(n))
            value=b'TaskbarCreated\0'
            for image,start,imported in zip((c,n),(row['ca'],row['va']),uses):
                literal=slot(image,start+25)
                require(v.image_bytes(image,start+24,1)==b'\x68' and v.image_bytes(image,literal,len(value))==value
                        and not any(literal<=a<literal+len(value) for a in reloc[id(image)])
                        and imported(call(image,start+29))==(b'user32.dll',b'RegisterWindowMessageA'),
                        'Different Forms taskbar registration literal')
                destinations.append(literal)
            out[tuple(destinations)]=dict(kind='paired_window_registered_message_literal',value='TaskbarCreated',
                                          operand=25,width=len(value))
    return out
