"""Identify retained keyboard call sites and a private image method's receiver."""
from runtime_slots import call,slot


def recover(v,h,c,n,mapped,idr,accepted,installed,sources,rows,constructor_bounded,runtimes,finally_runtime):
    require=h.require
    images=c,n
    by_va={r['va']:r for r in rows}
    out={}
    aliases={}
    key_file=sources['syneditkeycmds'].read_text(encoding='latin1')
    image_file=sources['syneditmiscclasses'].read_text(encoding='latin1')

    if 0x8A7C28 in by_va:
        pair=(by_va[0x8A7C28]['compiled_va'],0x8A7C28)
        cparent,=mapped[1,'syneditkeycmds.tsyneditkeystrokes.resetdefaults']
        parent=0x8A7EB0
        retained=installed[parent]
        width=retained['size']
        require(retained['map_symbol']=='NativePairMappings78.PopulateDefaultMappings'
                and width==1734 and accepted[parent]['ranges']==[[parent,parent+width]]
                and v.sha(v.image_bytes(n,parent,width))==retained['baseline_sha256'],
                'Different accepted native keyboard map')
        require('procedure TSynEditKeyStrokes.ResetDefaults;' in key_file
                and 'procedure TSynEditKeyStrokes.AddKey(const ACmd: TSynEditorCommand; const AKey: word;' in key_file,
                'Different Delphi keyboard procedure source')
        p=(cparent,parent)
        old=v.load('_synedit_retained_mapping_call_fields',
                    v.D/'experiments/delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
        fields=old.paired_fields(v,c,n,cparent,parent,width)
        sites=list(range(26,1728,21))
        require(len(sites)==82 and all(tuple(call(pe,a+site) for pe,a in zip(images,p))==pair
                    and fields[site+1][0].target==pair[0] and fields[site+1][1].target==pair[1] for site in sites),
                    'Different DefaultKeyStrokes call coverage')
        aliases[pair[1]]=dict(kind='exact_installed_source_mapping_call',parent=parent,
                              call_sites=sites,parent_native_sha256=retained['baseline_sha256'])
        out[pair]=aliases[pair[1]]

    if any(q in by_va for q in (0x8A4F98,0x8A5018,0x8A5044)):
        label='syneditmiscclasses.tsyninternalimage.'
        cparent,=mapped[1,label+'create']
        cdestroy,=mapped[1,label+'destroy']
        nparent,=idr[label+'create']
        ndestroy=0x8A5018
        require(nparent==0x8A4F98 and
                'constructor TSynInternalImage.Create(aModule: THandle; const Name: string; Count: integer);' in image_file
                and 'fImages := CreateBitmapFromInternalList( aModule, Name );' in image_file
                and 'destructor TSynInternalImage.Destroy;' in image_file,'Different SynEdit image owner declarations')
        vmts=v.s.class_identity(c,n,'TSynInternalImage')
        require(tuple(slot(pe,m-4) for pe,m in zip(images,vmts))==(cdestroy,ndestroy),
                'Different native adjacent virtual destructor')
        pair=(cparent,nparent)
        previous=[]
        for pe,pc,next_pc,fn,rf in zip(images,pair,(cdestroy,ndestroy),runtimes,finally_runtime):
            code,g,f=constructor_bounded(pe,pc,next_pc,126,rf,*fn)
            previous.append((code,g))
            require(code[41:49]==bytes.fromhex('8b4d0c8b55f88bc3') and code[54:59]==bytes.fromhex('8bf8897b04'),
                    'Different receiver, resource name and image result store')
        require(previous[0][1]==previous[1][1], 'Different complete typed image constructor ABI')
        aliases[nparent]=dict(kind='unique_source_image_constructor_before_virtual_destructor',
                              symbol=label+'create',following_destructor=(cdestroy,ndestroy),class_vmt=vmts)
        aliases[ndestroy]=dict(kind='paired_TObject_Destroy_override',class_vmt=vmts,offset=-4)
        cb,=mapped[1,label+'createbitmapfrominternallist']
        nb=0x8A5044
        require(tuple(call(pe,a+49) for pe,a in zip(images,pair))==(cb,nb),
                'Different exact image constructor call target')
        aliases[nb]=dict(kind='paired_typed_constructor_call',parent=pair,call_offset=49,class_vmt=vmts)
        out[cb,nb]=aliases[nb]
    return out,aliases
