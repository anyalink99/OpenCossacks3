"""Prove Win32 procedure cells and the inherited vector-list dispatch family."""
from address_link import address_fields, closed_cfg, decode, image_bytes, relocation_types
from runtime_slots import call, slot


def typed_wrapper(require, image, start, upper, name):
    if name == 'flatsb.initializeflatsb':
        size, padding = 40, b''
        signature = dict(call_offsets=[16], callee_cleanup=4, wrapper_cleanup=4,
                         return_type='Win32 LongBool', arguments=['HWND'])
    else:
        require(name == 'uxtheme.usethemes', 'Unexpected typed Win32 wrapper')
        size, padding = 39, b'\x90'
        signature = dict(call_offsets=[9,19], callee_cleanup=0, wrapper_cleanup=0,
                         return_type='Delphi Boolean', arguments=[])
    require(upper == start+size+len(padding)
            and (not padding or image_bytes(image,start+size,len(padding)) == padding),
            'Different complete Win32 MAP extent')
    body = image_bytes(image,start,size)
    ins = decode(body,start)
    fields = address_fields(ins,start,image)
    indirect = [i for i in ins if i.mnemonic == 'call']
    require([i.address-start for i in indirect] == signature['call_offsets']
            and all(bytes(i.bytes[:2]) == b'\xff\x15' for i in indirect), 'Different typed indirect call graph')
    for i in indirect:
        require(any(f.offset == i.address-start+2 and f.kind == 'image_memory' and f.read_width == 4
                    for f in fields), 'Win32 procedure target is not a relocated four-byte cell')
    if size == 40:
        require(body[12:16] == bytes.fromhex('8b450850') and body[-3:] == b'\xc2\x04\x00',
                'Different typed HWND stdcall argument and cleanup')
    else:
        require(body[15:19] == bytes.fromhex('85c0740a') and body[33:] == bytes.fromhex('b001c333c0c3'),
                'Different short-circuit Win32 theming predicate')
    closed_cfg(ins,start,fields)
    return body, signature, ins, fields


def win32(v, helper, c, n, mapped, idr, accepted, installed, row, source, paired):
    require = helper.require
    src = row['label']
    if src == 'flatsb.initializeflatsb':
        parent, name, fields = 0x43C098, 'flatsb.initflatsb', (
            ('flatsb._initializeflatsb',34,22,'InitializeFlatSB'),)
        require('_InitializeFlatSB: function(hWnd: HWND): Bool; stdcall;' in source
                and '@_InitializeFlatSB := GetProcAddress(ComCtl32DLL,' in source,
                'Different source-owned FlatSB procedure signature')
    else:
        parent, name, fields = 0x43C90C, 'uxtheme.initthemelibrary', (
            ('uxtheme.themelibrary',6,None,None),
            ('uxtheme.isthemeactive',732,718,'IsThemeActive'),
            ('uxtheme.isappthemed',750,736,'IsAppThemed'))
        require('Result := IsAppThemed and IsThemeActive' in source
                and all(f"GetProcAddress(ThemeLibrary, '{k}')" in source for k in ('IsThemeActive','IsAppThemed')),
                'Different source-owned themed predicate calls')
    ca, = mapped[1,name]
    info = installed[parent]
    size = info['size']
    require(idr[name] == {parent} and accepted[parent]['ranges'] == [[parent,parent+size]]
            and v.sha(image_bytes(n,parent,size)) == info['baseline_sha256'],
            'Different retained Win32 binding producer')
    pairs = paired(v,c,n,ca,parent,size)
    old = {f['offset']:f for f in info['link_proof']['patches']}
    result={}
    for name, offset, literal_at, api in fields:
        left,right=pairs[offset]
        require(mapped[2,name]=={left.target} and old[offset]['native_target']==right.target
                and not left.relative and not right.relative,
                'Different relocated Win32 state target')
        if api:
            expected=(b'kernel32.dll',b'GetProcAddress')
            for image, root in ((c,ca),(n,parent)):
                word=image_bytes(image, root+literal_at, 5)
                addr=int.from_bytes(word[1:],'little')
                val=api.encode('ascii')+b'\0'
                require(word[0]==0x68 and image_bytes(image,addr,len(val))==val
                        and image_bytes(image,root+offset-1,1)==b'\xa3'
                        and helper.import_thunks(image)(call(image,root+offset-6))==expected,
                        'Different GetProcAddress typed result producer')
        result[left.target,right.target]=dict(kind='paired_Win32_same_cell_producer',
                declaration=name, parent=parent, operand=offset, api=api,
                producer_sha256=info['baseline_sha256'])
    return result


def vector_family(v, helper, c, n, mapped, metadata, rows, source):
    require=helper.require
    name='TBaseVectorList'
    cv,nv=v.s.class_identity(c,n,name)
    info,=(r for r in metadata['classes'] if r['name']==name and r['vmt']==nv)
    require(metadata['input_sha256']==v.sha(n.__data__),'Different pinned Delphi class metadata')
    sizes=[int.from_bytes(image_bytes(image,at-40,4),'little') for image,at in ((c,cv),(n,nv))]
    require(sizes[0] == sizes[1] == info['size'], 'Different TBaseVectorList object size')
    lo=source.index('TBaseVectorList = class (TBaseList)')
    hi=source.index('property ItemAddress',lo)
    decl=source[lo:hi]
    require('dynamic;' not in decl and decl.count('virtual;')==9,'Different Delphi virtual family declaration')
    methods={entry['offset']:entry['address'] for entry in info['virtual_methods']}
    family=('getextents','sum','normalize','maxspacing','translate','translate','translateinv','lerp','combine')
    targets=[]
    for i,method in enumerate(family):
        c_offset,n_offset=32+4*i,68+4*i
        cbody,nbody=slot(c,cv+c_offset),slot(n,nv+n_offset)
        require(nbody==methods[n_offset], 'Different complete native vector method family')
        if method!='lerp':
            require(cbody in mapped[1,'vectorlists.tbasevectorlist.'+method],
                    'Different typed compiled vector method or overload slot')
        targets.append((cbody,nbody))
    dc,dn=v.s.class_identity(c,n,'TVectorList')
    for row in rows:
        i=(row['native_slot']-68)//4
        a,b=targets[i]
        require(slot(c,dc+row['compiled_slot'])==a and slot(n,dn+row['native_slot'])==b,
                'Different independently inherited TVectorList slot')
    out={}
    for row in rows:
        i=(row['native_slot']-68)//4
        require(0<=i<len(family) and row['compiled_slot']==32+4*i and row['native_slot']==68+4*i
                and (row['compiled_va'],row['va'])==targets[i],
                'Different independently verified vector overload ordinal')
        out[row['va']]=dict(kind='paired_inherited_vector_VMT_slots', receiver=name,
            compiled_VMT=cv,native_VMT=nv,compiled_slot=row['compiled_slot'],native_slot=row['native_slot'],
            instance_size=info['size'],declaration=row['source']['declaration'])
    return out


def vector_storage_and_helpers(v, helper, c, n, mapped, accepted, installed, rows, list_source, geometry_source):
    require=helper.require
    by_va={r['va']:r for r in rows}
    result={}
    extra={}
    specs=(
        (0x4A2188,'vectorgeometry.setvector',24,0x4A9850,39,True),
        (0x4A23F8,'vectorgeometry.addvector',25,0x4A9908,54,True),
        (0x4A9B78,'vectorlists.tbasevectorlist.getitemaddress',10,0x4A9850,98,True),
        (0x4A2630,'vectorgeometry.subtractvector',25,0x4A9A34,39,False),
        (0x4A38F4,'vectorgeometry.vectorspacing',27,0x4A9974,47,False),
    )
    for nv,name,size,owner,offset,retained in specs:
        caller=by_va[owner]
        cv=call(c,caller['compiled_va']+offset)
        require(cv in mapped[1,name] and call(n,owner+offset)==nv,
                'Different correctly typed vector arithmetic call')
        x,y=(image_bytes(image,at,size) for image,at in ((c,cv),(n,nv)))
        require(x==y,'Different full vector arithmetic helper instructions')
        for image,at,code in ((c,cv,x),(n,nv,y)):
            ins=decode(code,at)
            fields=address_fields(ins,at,image)
            require(not fields, 'Vector arithmetic helper has undeclared relocations or branches')
            closed_cfg(ins,at,fields)
        if retained:
            entry=installed[nv]
            require(entry['size']==size and accepted[nv]['ranges']==[[nv,nv+size]]
                    and v.sha(y)==entry['baseline_sha256'],
                    'Different exact retained typed vector dependency')
        extra[cv,nv]=dict(kind='retained_exact_vector_dependency' if retained
                                   else 'typed_vector_dependency_with_exact_retained_instructions',
                          parent=owner, call=offset, map_symbol=name, size=size, native_sha256=v.sha(y))

    def operand(row,offset):
        (f,g),=[(f,g) for f,g in zip(row['compiled_fields_raw'],row['native_fields_raw']) if f.offset==g.offset==offset]
        require(f.kind==g.kind=='image_memory' and f.read_width==g.read_width==4
                and f.literal_read and g.literal_read,'Different typed vector data read')
        return f.target,g.target

    limits=by_va[0x4A9850]
    for symbol,value,offsets,binary in (
        ('cBigValue','1e50',(19,25,31),bytes.fromhex('0000807f')),
        ('cSmallValue','-1e50',(46,52,58),bytes.fromhex('000080ff')),
    ):
        left,right=operand(limits,offsets[0])
        require(mapped[2,'vectorlists.'+symbol.casefold()]=={left} and
                all(operand(limits,k)==(left,right) for k in offsets)
                and f'{symbol} : Single = {value};' in list_source
                and image_bytes(c,left,4)==image_bytes(n,right,4)==binary,
                'Different source-declared Single extrema sentinel storage')
        extra[left,right]=dict(kind='paired_lexical_vector_extreme_constant',type='Single',
                        declaration=symbol,initializer=value,emitted_hex=binary.hex(),operands=offsets)
    total=by_va[0x4A9908]
    left,right=operand(total,9)
    points=slot(c,left),slot(n,right)
    require('NullVector : TAffineVector = (0, 0, 0);' in geometry_source
            and 'Result:=NullVector;' in list_source and all(image_bytes(image,at,12)==bytes(12)
                   for image,at in zip((c,n),points)), 'Different 12-byte NullVector constant')
    extra[left,right]=dict(kind='paired_relocated_NullVector_storage',payload=list(points),
                           typed_width=12,operand=9,sha256=v.sha(bytes(12)))
    return result,extra
