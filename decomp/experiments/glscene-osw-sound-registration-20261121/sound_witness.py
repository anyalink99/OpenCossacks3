"""Identify GLScene sound registration through paired initializers and typed records."""
from struct import unpack

from address_link import ansi_literal, image_bytes, relocation_types
from runtime_slots import call, slot


def facts(v, c, n, mapped, native_by_name, source, class_rows, class_pair, class_chain, require):
    images = (c,n)
    support, owners = {}, {}

    def exact(name, addr):
        value, = mapped[1,name]
        return value,addr

    def relative_scope(roots, offset, expected, role):
        results=tuple(call(pe, root+offset) for pe,root in zip(images,roots))
        require(results==expected,'Different paired direct '+role+' calls')
        support[results]=dict(kind='paired_direct_sound_calls',callers=roots,offset=offset,role=role)
        return results

    def data(roots, off):
        return tuple(slot(pe,at+off) for pe,at in zip(images,roots))

    def writable_storage(symbol, values, evidence):
        require((mapped[2,symbol]|mapped[3,symbol])=={values[0]},'Different Delphi module storage name')
        for pe,at in zip(images,values):
            rva = at-pe.OPTIONAL_HEADER.ImageBase
            sec = pe.get_section_by_rva(rva)
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                    and at%4==0 and rva+4<=sec.VirtualAddress+sec.Misc_VirtualSize,
                    'Different aligned mutable sound module storage')
        support[values] = evidence

    init=exact('glsoundfileobjects.glsoundfileobjects',0x5138F8)
    require(native_by_name['glsoundfileobjects.initialization']=={init[1]},'Different native sound-file initialization')
    register=exact('glsoundfileobjects.registersoundfileformat',0x512FA4)
    getter=exact('glsoundfileobjects.getglsoundfileformats',0x512F84)
    add=exact('glsoundfileobjects.tglsoundfileformatslist.add',0x513768)
    for off,ext,caption,cls in ((25,b'wav',b'Windows WAV files','WAVFile'),
                                (46,b'mp3',b'MPEG Layer3 files','MP3File')):
        require("RegisterSoundFileFormat('%s', '%s', TGL%s);" %
                (ext.decode(),caption.decode(),cls) in source['glsoundfileobjects'],
                'Different Pascal registration arguments')
        related=relative_scope(init,off,register,'register named audio format')
        class_ptr=[]
        for pe,at in zip(images,init):
            require(all(image_bytes(pe,at+off-delta,len(op))==op
                        for delta,op in ((16,b'\x8b\x0d'),(10,b'\xba'),(5,b'\xb8'))),
                    'Different Delphi capability registration argument encodings')
            for delta,expected in ((4,ext),(9,caption)):
                addr=slot(pe,at+off-delta)
                require(ansi_literal(pe,addr)==b'\xff'*4+len(expected).to_bytes(4,'little')+expected+b'\0',
                        'Different Delphi sound file extension or caption')
            class_ptr.append(slot(pe,slot(pe,at+off-14)))
        compiled_name,native_name='TGL'+cls,'TOSW'+cls
        require(class_chain(v,c,class_ptr[0])[0][0]==compiled_name
                and class_chain(v,n,class_ptr[1])[0][0]==native_name
                and any(row['vmt']==class_ptr[1] for row in class_rows[native_name.casefold()]),
                'Different independently registered native audio class')
        entry=owners.setdefault(register[1],dict(kind='OSW_sound_registration_initializer',entry=register[1],
                                                 native_anchor=init[1],calls=[]))
        entry['calls'].append(dict(offset=off,extension=ext.decode(),class_vmt=class_ptr))
    relative_scope(register,19,getter,'get typed sound file formats list')
    relative_scope(register,28,add,'insert typed audio format')
    owners[getter[1]]=dict(kind='paired_audio_registration_result',entry=getter[1],caller=register[1],offset=19)
    owners[add[1]]=dict(kind='paired_audio_registration_insert',entry=add[1],caller=register[1],offset=28)

    format_class=data(getter,12)
    class_vmt = tuple(slot(pe,at) for pe,at in zip(images,format_class))
    witness=class_pair(*class_vmt)
    require(witness['chain'][0][0]=='TOSWSoundFileFormatsList','Different audio format list class')
    support[format_class]=dict(witness,kind='typed_formats_list_class_reference')
    cells=data(getter,2)
    require(cells==data(getter,22)==data(getter,27)
            and 'vSoundFileFormats := TGLSoundFileFormatsList.Create;' in source['glsoundfileobjects'],
            'Different same-cell typed format constructor or return')
    writable_storage('glsoundfileobjects.vsoundfileformats',cells,
                     dict(kind='guarded_audio_format_list_cell',constructors=class_vmt,operands=[2,22,27]))

    record_cell=data(add,38)
    descriptor=[]
    source_record=source['glsoundfileobjects'].split('TGLSoundFileFormat = record',1)[1].split('end;',1)[0]
    require([''.join(row.split()) for row in source_record.splitlines() if row.strip()]==[
        'SoundFileClass:TGLSoundFileClass;','Extension:String;','Description:String;','DescResID:Integer;'],
        'Different Pascal sound format record order')
    for pe,at,ref,name in zip(images,add,record_cell,('TGLSoundFileFormat','TOSWSoundFileFormat')):
        rtti=slot(pe,ref)
        require(image_bytes(pe,rtti,2)==bytes([14,len(name)])
                and image_bytes(pe,rtti+2,len(name))==name.encode(),
                'Different Delphi sound record identity')
        table=rtti+2+len(name)
        require(unpack('<II',image_bytes(pe,table,8))==(16,2)
                and image_bytes(pe,at+42,5)==b'\xb8\x10\x00\x00\x00',
                'Different record allocation extent and managed count')
        for offset,field in ((4,table+8),(8,table+16)):
            require(image_bytes(pe,slot(pe,slot(pe,field)),1)==b'\x0a'
                    and int.from_bytes(image_bytes(pe,field+4,4),'little')==offset,
                    'Different managed ANSI sound-format field')
        descriptor.append(rtti)
    support[record_cell]=dict(kind='typed_GLSoundFormat_TKRecord_descriptor',descriptors=descriptor,
                              extent=16,ansi_string_offsets=[4,8],class_offset=0,id_offset=12)

    install_sound=exact('glsound.tglsoundlibrary.create',0x514D9C)
    require(native_by_name['glsound.tglsoundlibrary.create']=={install_sound[1]}
            and 'vSoundLibraries.Add(Self);' in source['glsound'], 'Different sound library ownership constructor')
    cells=data(install_sound,47)
    for pe,at,callee in zip(images,install_sound,(next(iter(mapped[1,'classes.tlist.add'])),0x424BA4)):
        require(image_bytes(pe,at+44,3)==b'\x8b\xd6\xa1' and call(pe,at+51)==callee,
                'Different typed Add(Self) sound library entry')
    require(native_by_name['classes.tlist.add']=={0x424BA4},'Different native sound list insertion')
    writable_storage('glsound.vsoundlibraries',cells,
                     dict(kind='constructor_owned_TList_of_sound_libraries',owners=install_sound,offset=47))
    use=exact('glsound.tglbasesoundsource.getsoundlibrary',0x51533C)
    search=exact('glsound.getsoundlibrarybyname',0x514928)
    require(native_by_name['glsound.tglbasesoundsource.getsoundlibrary']=={use[1]}
            and 'GetSoundLibraryByName(FSoundLibraryName)' in source['glsound'],
            'Different sound library lookup caller name')
    relative_scope(use,18,search,'GetSoundLibraryByName from the sound source getter')
    for pe,at in zip(images,use):
        require(image_bytes(pe,at+13,4)==bytes.fromhex('740b8b43')
                and image_bytes(pe,at+23,2)==b'\x89\x43',
                'Different sound-library-name guard or cache store')
    owners[search[1]]=dict(kind='typed_sound_source_getter_direct_call',entry=search[1],caller=use[1],offset=18)
    return support,owners
