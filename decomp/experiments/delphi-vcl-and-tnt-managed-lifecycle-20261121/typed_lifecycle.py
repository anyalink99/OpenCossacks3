"""Verify published VCL/TNT atom, loader, interface and record cleanup roles."""
import re
from struct import pack

from address_link import ansi_literal, image_bytes, relocation_types
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE,select_table
from runtime_slots import call,slot


def recover(v,h,c,n,mapped,idr,sources,accepted,installed,rows):
    require=h.require
    images=c,n
    rel=tuple(relocation_types(pe) for pe in images)
    all_roles={}
    evidence={}
    native_owners={}

    def add(pair,kind,**support):
        witness=dict(kind=kind,**support)
        require(evidence.setdefault(pair,witness)==witness,'Conflicting VCL lifecycle operand')

    def text(unit,*tokens):
        src=sources[unit].read_text(encoding='latin1')
        require(all(term in src for term in tokens),'Different '+unit+' declaration or source role')
        return src

    def at(name,segment=1):
        a,=mapped[segment,name.casefold()]
        return a

    def op(roots,offset,prefix=''):
        pre=bytes.fromhex(prefix)
        require(not pre or all(image_bytes(pe,r+offset-len(pre),len(pre))==pre for pe,r in zip(images,roots)),
                'Different lifecycle address opcode at offset '+str(offset))
        return tuple(slot(pe,r+offset) for pe,r in zip(images,roots))

    def calls(roots,offset):
        return tuple(call(pe,r+offset) for pe,r in zip(images,roots))

    def import_call(roots,offset,module,entry):
        require(tuple(h.import_thunks(pe)(t) for pe,t in zip(images,calls(roots,offset)))
                ==((module.encode(),entry.encode()),)*2,'Different pinned '+entry+' import')

    def cells_zero(pair,size):
        for pe,at,rr in zip(images,pair,rel):
            sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                    and at+size<=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize
                    and not any(at<=p<at+size for p in rr),'Different writable typed VCL slot')
            require(pe.get_data(at-pe.OPTIONAL_HEADER.ImageBase,size) in (b'',bytes(size)),
                    'Different VCL initial storage')

    def bss_role(symbol,pair,width,kind,**fields):
        require(at(symbol,2)==pair[0],'Different compiled storage '+symbol)
        cells_zero(pair,width)
        add(pair,kind,symbol=symbol,width=width,**fields)

    for unit in sorted({q['label'].split('.')[0] for q in rows}):
        ci,cf=at(unit+'.'+unit),at(unit+'.finalization')
        ni,=idr[unit+'.initialization']
        nf,=idr[unit+'.finalization']
        _,cl=select_table(c,[ci])
        _,nl=select_table(n,[],NATIVE_STARTUP_TABLE)
        li,ri=cl.index((ci,cf)),nl.index((ni,nf))
        cp,fp=(ci,ni),(cf,nf)
        off=19 if unit=='tntcontrols' else 2
        counter=op(cp,off,'832d')
        require(counter==op(fp,19,'ff05'),'Different paired Delphi unit state field')
        cells_zero(counter,4)
        add(counter,'paired_delphi_unit_counter',unit=unit,compiled_index=li,native_index=ri,width=4)
        roles=dict(compiled_pair=(ci,cf),native_pair=(ni,nf),compiled_index=li,native_index=ri)
        all_roles[unit]=roles
        for role,va in (('initialization',ni),('finalization',nf)):
            native_owners[va]=dict(kind='paired_lifecycle_table_slot',unit=unit,role=role,**roles)

        if unit=='comctrls':
            text(unit,'ShellModule: THandle;','FRichEditModule: THandle;',
                 'if ShellModule <> 0 then FreeLibrary(ShellModule);',
                 'if FRichEditModule <> 0 then FreeLibrary(FRichEditModule);',
                 'TConversionFormat = record','Extension: string;','Next: PConversionFormat;',
                 "Extension: 'rtf';","Extension: 'txt';",'Next: @RTFConversionFormat')
            hh=[]
            for s,read,load,invoke in (('ShellModule',27,35,40),('FRichEditModule',47,55,60)):
                pair=op(fp,read,'833d')
                require(pair==op(fp,load,'a1'),'Different DLL handle check/load')
                import_call(fp,invoke,'kernel32.dll','FreeLibrary')
                bss_role(unit+'.'+s,pair,4,'paired_opaque_THandle_disposal',check_operand=read,release_call=invoke)
                hh.append(pair)
            require(hh[0]==tuple(a+4 for a in counter) and hh[1]==tuple(a+4 for a in hh[0]),
                    'Different sequential writable ComCtrls handles')
            rtf,txt=op(fp,82,'b8'),op(fp,66,'b8')
            require(at('ComCtrls.RTFConversionFormat',2)==rtf[0] and at('ComCtrls.TextConversionFormat',2)==txt[0],
                    'Different compiler labels for typed conversion formats')
            record=op(fp,72,'8b15')
            require(record==op(fp,88,'8b15'),'Different conversion-format record type')
            runtime=at('System.@FinalizeRecord'),0x406224
            require(calls(fp,76)==calls(fp,92)==runtime,'Different register ABI for TConversionFormat cleanup')
            source=v.D/'experiments/3ds-support-47/build.py'
            require("'System.@FinalizeRecord':0x406224" in source.read_text(encoding='utf-8'),
                    'Different retained FinalizeRecord identity')
            classes=v.s.class_identity(c,n,'TConversion')
            prefix=bytes([14,17])+b'TConversionFormat'+pack('<II',12,1)
            for pe,rt,tt,ty,cl in zip(images,rtf,txt,record,classes):
                info=slot(pe,ty)
                primitive=slot(pe,info+len(prefix))
                require(image_bytes(pe,info,len(prefix))==prefix
                        and image_bytes(pe,info+len(prefix)+4,4)==pack('<I',4)
                        and image_bytes(pe,slot(pe,primitive),8)==b'\x0a\x06String',
                        'Different managed String field layout in TConversionFormat')
                require(slot(pe,rt)==slot(pe,tt)==cl and v.s.ptr(pe,rt+8)==0 and slot(pe,tt+8)==rt
                        and ansi_literal(pe,slot(pe,rt+4))[8:-1]==b'rtf'
                        and ansi_literal(pe,slot(pe,tt+4))[8:-1]==b'txt',
                        'Different full typed conversion format values')
            add(record,'paired_TConversionFormat_RTTI',width=12,managed_offset=4,managed_type='String')
            add(runtime,'retained_Register_FinalizeRecord_ABI',evidence=source.parent.name+'/build.py')
            add(rtf,'paired_RTF_conversion_entry',type='TConversionFormat',class_vmt=classes)
            add(txt,'paired_text_conversion_entry',type='TConversionFormat',class_vmt=classes,next=rtf)

        elif unit=='tntcomctrls':
            text(unit,'FRichEdit20Module: THandle = 0;', 'AIMM: IActiveIMMApp = nil;',
                 'if Assigned(AIMM) then','AIMM.Deactivate;', 'FreeLibrary(FRichEdit20Module);')
            handle=op(fp,50,'833d')
            require(handle==op(fp,58,'a1'),'Different RichEdit20 guarded release')
            import_call(fp,63,'kernel32.dll','FreeLibrary')
            imm=op(fp,27,'833d')
            clear=at('System.@IntfClear'),0x40761C
            require(imm==op(fp,35,'a1')==op(fp,69,'b8') and calls(fp,73)==clear
                    and idr['system.@intfclear']=={clear[1]},'Different active IMM ownership and release')
            tlb=text('activeimm_tlb','IActiveIMMApp = interface(IUnknown)')
            decl=tlb.split('IActiveIMMApp = interface(IUnknown)',1)[1].split('  end;',1)[0]
            methods=re.findall(r'^\s*(?:function|procedure)\s+(\w+)\s*[:(;]',decl,re.M|re.I)
            off=4*(3+methods.index('Deactivate'))
            require(off==0xF4 and re.search(r'\bDeactivate:\s*HResult;\s*stdcall;',decl)
                    and all(image_bytes(pe,a+39,9)==bytes.fromhex('508b00ff90')+pack('<I',off)
                            for pe,a in zip(images,fp)), 'Different stdcall Active IMM interface slot')
            require(imm==tuple(a+4 for a in handle),'Different adjacent initialized TNT fields')
            bss_role(unit+'.FRichEdit20Module',handle,4,'paired_initialized_RichEdit_THandle',check_operand=50)
            bss_role(unit+'.AIMM',imm,4,'paired_initialized_COM_interface',deactivate_slot=off,
                     interface='IActiveIMMApp',cleanup=clear)

        else:
            require(unit=='tntcontrols','Unsupported VCL unit declaration scope')
            text(unit,'TNT_WM_DESTROY: Cardinal;', "RegisterWindowMessage('TntUnicodeVcl.DestroyWindow')",
                 'WideControlHelpers := TComponentList.Create(True);',
                 'PendingRecreateWndTrapList := TComponentList.Create(False);',
                 'Finalized := True;', 'procedure InitControls;', 'FreeAndNil(WideControlHelpers);',
                 'FreeAndNil(PendingRecreateWndTrapList);')
            marker=b'TntUnicodeVcl.DestroyWindow\0'
            literal=op(cp,27,'68')
            for pe,a,rr in zip(images,literal,rel):
                sec=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
                require(sec and not sec.Characteristics&0x80000000 and not any(a<=x<a+len(marker) for x in rr)
                        and image_bytes(pe,a,len(marker))==marker,'Different registered TNT window message')
            import_call(cp,31,'user32.dll','RegisterWindowMessageA')
            add(literal,'paired_exact_window_message_PChar',text=marker[:-1].decode())
            message=op(cp,37,'a3')
            bss_role(unit+'.TNT_WM_DESTROY',message,4,'paired_registered_window_message_result',store=37)
            globals_=[]
            for name,co,fo in (('WideControlHelpers',56,50),('PendingRecreateWndTrapList',75,60)):
                value=op(cp,co,'a3')
                require(value==op(fp,fo,'b8'),'Different paired TComponentList storage')
                bss_role(unit+'.'+name,value,4,'paired_TComponentList_lifetime',init_store=co,final_operand=fo)
                globals_.append(value)
            require(globals_[1]==tuple(a+8 for a in globals_[0]),'Different TNT component-list cell spacing')
            ctor=calls(cp,50)
            cls=op(cp,46,'a1')
            cv,nv=v.s.class_identity(c,n,'TComponentList')
            cont=(v.D/'reference/delphi7/Source/Rtl/Common/Contnrs.pas').read_text(encoding='latin1')
            require('TComponentList = class(TObjectList)' in cont and ctor[0] in mapped[1,'contnrs.tobjectlist.create']
                    and ctor[1]==0x43A634 and ctor[1] in idr['contnrs.tobjectlist.create']
                    and 'constructor Create(AOwnsObjects: Boolean); overload;' in cont
                    and all(image_bytes(pe,a+41,4)==bytes.fromhex('b101b201')
                            and image_bytes(pe,a+60,4)==bytes.fromhex('33c9b201') for pe,a in zip(images,cp))
                    and cls==op(cp,65,'a1')==tuple(a-76 for a in (cv,nv))
                    and calls(cp,50)==calls(cp,69)==ctor,'Different owner of component-list constructor')
            add(cls,'paired_TComponentList_metaclass',vmt=(cv,nv),allocation_arguments=(True,False))
            add(ctor,'paired_Boolean_Contnrs_constructor_overload',signature='Create(AOwnsObjects: Boolean)',calls=[50,69])
            ca,na=at('TntControls.InitControls'),0x8E43CC
            old=installed[na]
            size=old['size']
            require(accepted[na]['ranges']==[[na,na+size]] and old['baseline_sha256']==v.sha(image_bytes(n,na,size))
                    and calls(cp,79)==(ca,na),'Different accepted atom initializer')
            peer=v.load('_paired_TNT_atom_initializer',
                v.D/'experiments/delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
            peer.paired_fields(v,c,n,ca,na,size)
            add((ca,na),'paired_exact_accepted_atom_initializer',native_sha256=old['baseline_sha256'])
            for name,read,write in (('WindowAtom',39,31),('ControlAtom',27,61)):
                value=op(fp,read)
                require(value==op((ca,na),write,'66a3'),'Different initialized TNT Atom value')
                import_call(fp,read+5,'kernel32.dll','GlobalDeleteAtom')
                bss_role(unit+'.'+name,value,2,'paired_ATOM_storage',writer=write,cleanup=read)
            for name,read,write in (('WindowAtomString',87,6),('ControlAtomString',77,36)):
                value=op(fp,read,'b8')
                require(value==op((ca,na),write,'a1'),'Different paired managed atom-name text')
                bss_role(unit+'.'+name,value,4,'paired_AnsiString_atom_name_storage',reader=write,cleanup=read)
            finalized=op(fp,71,'c605')
            require(all(image_bytes(pe,a+75,1)==b'\x01' for pe,a in zip(images,fp)),'Different Boolean finalization store')
            bss_role(unit+'.Finalized',finalized,1,'paired_unit_finalized_Boolean',store=71)
    return evidence,native_owners,all_roles
