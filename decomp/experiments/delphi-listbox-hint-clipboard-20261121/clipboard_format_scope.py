"""Type the clipboard initializer's registered formats and Delphi lifetime slot."""
from address_link import image_bytes, relocation_types
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, select_table
from runtime_slots import call,slot


def recover(v,h,c,n,mapped,idr,source):
    require=h.require
    images=c,n
    text=source.read_text(encoding='latin1')
    ci,=mapped[1,'clipbrd.clipbrd']
    cf,=mapped[1,'clipbrd.finalization']
    ni,=idr['clipbrd.initialization']
    nf,=idr['clipbrd.finalization']
    require(ni==0x4468C0,'Different native clipboard initialization')
    cl,ce=select_table(c,[ci])
    nl,ne=select_table(n,[],NATIVE_STARTUP_TABLE)
    lc=ce.index((ci,cf))
    ln=ne.index((ni,nf))
    init=ci,ni
    term=cf,nf
    results={}

    def op(roots,off,code):
        prefix=bytes.fromhex(code)
        require(all(image_bytes(pe,a+off-len(prefix),len(prefix))==prefix for pe,a in zip(images,roots)),
                'Different clipboard operand encoding')
        return tuple(slot(pe,a+off) for pe,a in zip(images,roots))

    state=op(init,2,'832d')
    require(state==op(term,19,'ff05'),'Different guarded clipboard singleton lifecycle')
    results[state]=dict(kind='paired_clipboard_unit_state_counter',initialization=init,finalization=term,width=4)
    slots=[]
    for name,mark,ref,store in (('CF_PICTURE','Unicorn Picture',10,21),('CF_COMPONENT','Unicorn Component',26,37)):
        literal=op(init,ref,'68')
        output=op(init,store,'66a3')
        require(name+': Word;' in text and name+" := RegisterClipboardFormat('"+mark+"');" in text
                and mapped[2,'clipbrd.'+name.lower()]=={output[0]},'Different registered format declaration')
        payload=mark.encode('ascii')+bytes(1)
        for pe,a,value,cell in zip(images,init,literal,output):
            rels=relocation_types(pe)
            section=pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase)
            data=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
            require(h.import_thunks(pe)(call(pe,a+ref+4))==(b'user32.dll',b'RegisterClipboardFormatA')
                    and section and not section.Characteristics&0x80000000
                    and not any(value<=x<value+len(payload) for x in rels)
                    and image_bytes(pe,value,len(payload))==payload
                    and data and data.Characteristics&0x80000000
                    and pe.get_data(cell-pe.OPTIONAL_HEADER.ImageBase,2) in (b'',bytes(2)),
                    'Different source-owned registration literal or Word storage')
        target = tuple(call(pe, a + ref + 4) for pe, a in zip(images, init))
        results[target] = dict(kind='same_import_thunk', library='user32.dll', symbol='RegisterClipboardFormatA')
        slots.append(output)
        results[literal]=dict(kind='paired_delphi_clipboard_format_literal',exact_name=mark,length=len(payload))
        results[output]=dict(kind='paired_registered_clipboard_Word',name=name,store=store,width=2)
    require(slots[1]==tuple(a+2 for a in slots[0]),'Different adjacent format slots')
    instance=op(init,44,'a3')
    require(mapped[2,'clipbrd.fclipboard']=={instance[0]} and 'FClipboard := nil;' in text and
            'FClipboard: TClipboard;' in text,'Different source singleton initialization')
    results[instance]=dict(kind='paired_Clipboard_singleton_zero_store',initializer=init,width=4)
    role=dict(kind='paired_clipboard_unit_initializer',compiled_pair=(ci,cf),native_pair=(ni,nf),
              compiled_index=lc,native_index=ln,compiled_table=cl,native_table=nl)
    return results,role
