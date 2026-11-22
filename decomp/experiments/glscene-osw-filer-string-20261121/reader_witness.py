"""Typed filer virtual roots, string reader call edges, and UTF-8 table operands."""
import re
from struct import pack

from address_link import image_bytes, relocation_types
from runtime_slots import call, slot


def facts(v,c,n,mapped,source,class_rows,require):
    images=(c,n)
    support,owners={},{}
    def at(name):
        entry, = mapped[1,'persistentclasses.'+name]
        return entry
    reader_c, = v.s.base.meta.vmts(c,'TBinaryReader')
    reader, = class_rows['tbinaryreader']
    base, = class_rows['tvirtualreader']
    reader_n=reader['vmt']
    require(reader['parent']==base['vmt'] and reader['size']==base['size']==8
            and v.s.ptr(c,reader_c-40)==8,'Different binary reader stream-wrapper layout')
    root=(at('tbinaryreader.readstring'),0x89E710)
    require((slot(c,reader_c+20),slot(n,reader_n+20))==root
            and [q['address'] for q in reader['virtual_methods'] if q['offset']==20]==[root[1]]
            and 'function TBinaryReader.ReadString : String;' in source,
            'Different source and native string reader virtual dispatch')
    owners[root[1]]=dict(kind='TBinaryReader_ReadString_VMT',vmt=[reader_c,reader_n],slot=20,
                         borrowed_stream_offset=4)
    def bind_call(pair, name, target, field_off):
        dest=at(name),target
        require(tuple(call(pe,entry+field_off-1) for pe,entry in zip(images,pair))==dest,
                'Different filer call operand '+name)
        witness=dict(kind='paired_filer_call_from_typed_virtual_root',owners=pair,
                     operand=field_off,compiled=name,native=target)
        support[dest]=witness
        owners[target]=witness
        return dest
    value=bind_call(root,'tbinaryreader.readvalue',0x89E624,40)
    wide=bind_call(root,'tbinaryreader.readwidestring',0x89E7E0,78)
    error=bind_call(root,'tvirtualreader.readtypeerror',0x89D6B8,132)
    require(bind_call(wide,'tvirtualreader.readtypeerror',error[1],162)==error,
            'Different common typed stream error path')
    utf=bind_call(wide,'utf8towidestring',0x89D580,153)
    require('FStream.Read(Result, SizeOf(Result));' in source
            and "raise EReadError.CreateFmt('%s, read type error', [ClassName]);" in source,
            'Different Delphi value reader or error contract')

    declarations = (
       (80,'bytesFromUTF8','byte_table'),(133,'offsetsFromUTF8','dword_table'),
       (139,'MaximumUCS2','scalar'),(160,'MaximumUCS4','scalar'),
       (174,'ReplacementCharacter','scalar'),(188,'halfBase','scalar'),
       (194,'halfShift','scalar'),(205,'SurrogateHighStart','scalar'),
       (228,'halfMask','scalar'),(235,'SurrogateLowStart','scalar'),
    )
    def storage(raw,kind):
        fields = [int(token[1:],16) if token.startswith('$') else int(token)
                  for token in re.findall(r'\$[0-9a-fA-F]+|\d+',raw)]
        if kind=='byte_table':
            require(len(fields)==256 and max(fields)<=5,'Different UTF8 first-byte LUT extent')
            return bytes(fields)
        count=6 if kind=='dword_table' else 1
        require(len(fields)==count, 'Different UTF8 offset table or scalar value')
        return pack('<'+'I'*count,*fields)

    for off,name,kind in declarations:
        line = re.search(r'\b'+name+r'\s*:[^=]+=\s*(.*?);',source,re.S)
        require(line is not None,'Missing Pascal UTF conversion data '+name)
        expected=storage(line[1],kind)
        cell=tuple(slot(pe,entry+off) for pe,entry in zip(images,utf))
        require(mapped[2,'persistentclasses.'+name.lower()]=={cell[0]}, 'Different UTF table MAP declaration')
        for pe,address in zip(images,cell):
            sec=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            require(sec and not sec.Characteristics&0x20000000
                   and image_bytes(pe,address,len(expected))==expected
                   and not any(address<=p<address+len(expected) for p in relocation_types(pe)),
                   'Different full Delphi UTF conversion table or scalar '+name)
        support[cell]=dict(kind='exact_Filer_UTF_table_from_Pascal',
                           declaration=name,offset=off,size=len(expected),sha256=v.sha(expected))
    return support,owners
