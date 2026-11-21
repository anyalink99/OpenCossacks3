"""Verify source-declared objects and typed clipboard registration stores."""
import re

from address_link import has_relocation
from runtime_slots import call, slot


def facts(v,helper,c,native,mapped,group,rows):
    known={}
    images=c,native
    by={(q['unit'].casefold(),q['role']):q for q in rows}

    def offers(a,b,record):
        helper.require(known.setdefault((a,b),record)==record,'Different lifecycle data witness')

    for u,variable,cls,initializer,finalizer,final_offsets in (
            ('tntmenus','TntPopupList','TTntPopupList','TntPopupList := TTntPopupList.Create;',
             'FreeAndNil(TntPopupList);',(26,)),
            ('synedithighlighter','G_PlaceableHighlighters','TSynHighlighterList',
             'G_PlaceableHighlighters := TSynHighlighterList.Create;',
             'G_PlaceableHighlighters.Free;',(26,38))):
        i=by.get((u,'initialization'))
        f=by.get((u,'finalization'))
        if i is None or f is None:
            continue
        src=(v.D/'recovered'/i['source']).read_text(encoding='latin1')
        helper.require(variable+': '+cls+';' in src and initializer in src and finalizer in src,
                       'Different typed startup and teardown object')
        destinations=[]
        for pe,start,stop in zip(images,(i['ca'],i['va']),(f['ca'],f['va'])):
            field=slot(pe,start+22)
            helper.require(v.image_bytes(pe,start+21,1)==b'\xa3'
                           and all(slot(pe,stop+k)==field for k in final_offsets),
                           'Different sole constructed object cell')
            sec=pe.get_section_by_rva(field-pe.OPTIONAL_HEADER.ImageBase)
            helper.require(bool(sec.Characteristics&0x80000000) and not sec.Characteristics&0x20000000,
                           'Unowned writable lifecycle object storage')
            destinations.append(field)
        a,b=destinations
        helper.require(mapped[2,u+'.'+variable.casefold()]=={a},'Different named Delphi object cell')
        offers(a,b,dict(kind='paired_initialized_object_and_finalization',unit=u,symbol=variable,
                        class_name=cls,constructor_store=22,final_operands=list(final_offsets),width=4))

    for unit,allocations in (
            ('clipbrd',(('CF_PICTURE',b'Delphi Picture',10,21,2),('CF_COMPONENT',b'Delphi Component',26,37,2))),
            ('synedit',(('SynEditClipboardFormat',None,10,20,4),))):
        row=by.get((unit,'initialization'))
        if row is None:
            continue
        src=(v.D/'recovered'/row['source']).read_text(encoding='latin1')
        imports=helper.import_thunks(c),helper.import_thunks(native)
        for symbol,label,text_offset,store,width in allocations:
            if label is None:
                match=re.search(r"SYNEDIT_CLIPBOARD_FORMAT\s*=\s*'([^']+)'",src)
                helper.require(bool(match) and symbol+' := RegisterClipboardFormat(SYNEDIT_CLIPBOARD_FORMAT);' in src,
                               'Different named SynEdit clipboard format')
                label=match[1].encode('ascii')
            else:
                statement=symbol+" := RegisterClipboardFormat('"+label.decode('ascii')+"');"
                helper.require(statement in src and symbol+': Word;' in src,'Different Delphi clipboard declaration')
            data=label+b'\0'
            strings=[]
            destinations=[]
            for pe,at,imported in zip(images,(row['ca'],row['va']),imports):
                text,address=slot(pe,at+text_offset),slot(pe,at+store)
                sec=pe.get_section_by_rva(text-pe.OPTIONAL_HEADER.ImageBase)
                helper.require(not sec.Characteristics&0x80000000 and not has_relocation(pe,text,len(data))
                               and v.image_bytes(pe,text,len(data))==data
                               and v.image_bytes(pe,at+text_offset-1,1)==b'\x68'
                               and imported(call(pe,at+text_offset+4))==(b'user32.dll',b'RegisterClipboardFormatA'),
                               'Different literal passed to the stock clipboard API')
                opcode=b'\x66\xa3' if width==2 else b'\xa3'
                helper.require(v.image_bytes(pe,at+store-len(opcode),len(opcode))==opcode,
                               'Different exact typed clipboard store')
                strings.append(text)
                destinations.append(address)
            a,b=destinations
            helper.require(mapped[2,unit+'.'+symbol.casefold()]=={a},'Different named clipboard format cell')
            offers(*strings,dict(kind='scoped_exact_pchar_clipboard_literal',value=label.decode('ascii'),width=len(data)))
            offers(a,b,dict(kind='paired_clipboard_format_registration_store',value=label.decode('ascii'),
                            symbol=symbol,width=width,operand=store))
    return known
