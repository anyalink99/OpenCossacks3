"""Resolve VCL bootstrap fields with scoped retained accessors and RTTI."""
import re

from runtime_slots import call, slot

ROWS={
    0x497328: ('Controls','DockSiteList','DockSiteList: TList;','controls.registerdocksite',0x4897B8,
               33,'a3',26,None,None),
    0x46F04C: ('WinHelpViewer','HelpViewerIntf','HelpViewerIntf: ICustomHelpViewer;',
               'winhelpviewer.twinhelpviewer.create',0x46EF60,28,'b8',59,None,None),
    0x46EFD4: ('WinHelpViewer','ViewerName',r'ViewerName\s*:\s*String;',
               'winhelpviewer.twinhelpviewer.getviewername',0x46E62C,7,'8b15',77,'system.@lstrclr',0x405400),
}


def facts(v,h,c,n,mapped,rows,accepted,installed):
    require=h.require
    pairs={}
    for q in rows:
        va=q['va']
        if va not in ROWS:
            continue
        unit,variable,type_pattern,label,parent,off,op,consumer,runtime,runtime_n=ROWS[va]
        source=(v.D/'recovered'/q['source']).read_text(encoding='latin1')
        require(re.search(type_pattern,source,re.I),'Different declared lifecycle object slot')
        if variable=='DockSiteList':
            require('DockSiteList := TList.Create' in source and 'FreeAndNil(DockSiteList);' in source,
                    'Different Controls dock-site ownership')
        elif variable=='HelpViewerIntf':
            require('HelpViewerIntf := Self;' in source and 'HelpIntfs.RegisterViewer(HelpViewerIntf,' in source,
                    'Different WinHelp ICustomHelpViewer parameter')
        else:
            require('Result := ViewerName;' in source,'Different declared WinHelp string accessor')
        retained=installed[parent]
        require(accepted[parent]['ranges']==[[parent,parent+retained['size']]]
                and retained.get('map_symbol',retained['unit']+'.'+retained['name']).lower()==label
                and retained['baseline_sha256']==v.sha(v.image_bytes(n,parent,retained['size'])),
                'Different retained accessor body and native range')
        cp,=mapped[1,label]
        destinations=[]
        opcode=bytes.fromhex(op)
        for im,site,top in ((c,cp,q['ca']),(n,parent,va)):
            dst=slot(im,site+off)
            require(v.image_bytes(im,site+off-len(opcode),len(opcode))==opcode
                    and slot(im,top+consumer)==dst,'Different lifecycle use of established accessor variable')
            sec=im.get_section_by_rva(dst-im.OPTIONAL_HEADER.ImageBase)
            rva=dst-im.OPTIONAL_HEADER.ImageBase
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                    and 0<=rva-sec.VirtualAddress<=sec.Misc_VirtualSize-4,'Different writable lifecycle variable extent')
            if runtime_n is not None:
                target=call(im,top+consumer+4)
                require(target in (mapped[1,runtime] if im is c else {runtime_n}),
                        'Different managed-string finalization call')
            destinations.append(dst)
        require(mapped[2,(unit+'.'+variable).lower()]=={destinations[0]},'Different MAP global owner')
        pairs[tuple(destinations)]=dict(kind='paired_lifecycle_global_from_exact_retained_accessor',
                    symbol=unit+'.'+variable,parent=parent,parent_operand=off,operand=consumer,
                    native_sha256=retained['baseline_sha256'],width=4)
        if va==0x497328:
            safe=v.load('_retained_graphics_managed_type',v.D/'experiments/delphi-unit-managed-storage-20261121/storage.py')
            from d7_unit_lifecycle import select_table
            cinit,=mapped[1,'graphics.graphics']
            _,table=select_table(c,[cinit])
            cgraphics,=[fini for init,fini in table if init==cinit]
            result=safe.facts(v,h,c,n,mapped,[dict(va=0x4395C8,ca=cgraphics,
                                                      source='pascal-vcl-142/Graphics.pas')])
            referenced=slot(c,q['ca']+52),slot(n,va+52)
            require(referenced in result,'Different reused managed graphics record type')
            pairs[referenced]=result[referenced]
    return pairs
