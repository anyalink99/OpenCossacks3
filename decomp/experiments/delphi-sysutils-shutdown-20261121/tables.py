"""Bind the full SysUtils shutdown to its startup imports and typed lifetimes."""
import re
from struct import pack

from address_link import ansi_literal, image_bytes, relocation_types
from runtime_slots import call, slot


def facts(v,h,c,n,mapped,idr,rows):
    require=h.require
    r,=rows
    source=(v.D/'recovered'/r['source']).read_text(encoding='latin1')
    require(r['va']==0x412F8C and r['role']=='finalization'
            and 'FreeAndNil(FLanguages);' in source
            and 'FLanguages: TLanguages;' in source,'Different Pascal SysUtils lifetime')
    images=c,n
    roots=r['ca'],r['va']
    prior=v.D/'experiments/delphi-sysutils-bootstrap-20261121/tables.py'
    startup=v.load('_matched_SysUtils_import_tables',prior)
    ci,=mapped[1,'sysutils.sysutils']
    ni,=idr['sysutils.initialization']
    evidence=startup.facts(v,h,c,n,mapped,[dict(ca=ci,va=ni,source=r['source'])])
    original=next(e for e in evidence.values() if e.get('count')==29)

    def at(name,native,segment=1):
        a,=mapped[segment,name.casefold()]
        return a,native

    def operand(entries,off,prefix=''):
        op=bytes.fromhex(prefix)
        require(not op or all(image_bytes(pe,a+off-len(op),len(op))==op for pe,a in zip(images,entries)),
                'Different typed SysUtils operand '+str(off))
        return tuple(slot(pe,a+off) for pe,a in zip(images,entries))

    def calls(entries,off):
        return tuple(call(pe,a+off) for pe,a in zip(images,entries))

    def add(pair,kind,**fields):
        receipt=dict(kind=kind,**fields)
        require(evidence.setdefault(pair,receipt)==receipt,'Conflicting SysUtils finalization binding')

    rel=tuple(relocation_types(pe) for pe in images)
    def zero_data(pair,width):
        for pe,a,rr in zip(images,pair,rel):
            sec=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                    and a+width<=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize
                    and not any(a<=p<a+width for p in rr),'Different writable SysUtils slot')
            require(pe.get_data(a-pe.OPTIONAL_HEADER.ImageBase,width) in (b'',bytes(width)),
                    'Different initialized zero SysUtils slot')

    end_list=at('SysUtils.FreeTerminateProcs',0x412618)
    walk=at('SysUtils.CallTerminateProcs',0x4125EC)
    free=at('System.@FreeMem',0x402EAC)
    require(idr['sysutils.sub_00412618']=={end_list[1]} and idr['sysutils.callterminateprocs']=={walk[1]}
            and idr['system.@freemem']=={free[1]} and calls(roots,39)==end_list ,
            'Different anchored termination procedure')
    typed=re.search(r'TTerminateProcInfo\s*=\s*record\s+Next:\s*PTerminateProcInfo;\s+Proc:\s*TTerminateProc;\s+end;',source)
    require(typed and 'TerminateProcList: PTerminateProcInfo = nil;' in source and
            'Result := PI^.Proc;' in source and 'PI := PI^.Next;' in source and
            'PI := TerminateProcList;\n    TerminateProcList := PI^.Next;\n    Dispose(PI);' in source,
            'Different Pascal termination list protocol')
    term_cell=(slot(c,walk[0]+5),slot(n,walk[1]+8))
    require(mapped[2,'sysutils.terminateproclist']=={term_cell[0]} and
            term_cell==(slot(c,end_list[0]+2),slot(n,end_list[1]+4)) and
            calls(roots,39)==end_list, 'Different typed termination list identity')
    zero_data(term_cell,4)
    compiled=[('53b0018b1d','eb05ff53048b1b84c0740485db75f35bc3',5),
              ('53bb','eb108b038b108913ba08000000e8',2)]
    native=[('5356518bf4b301a1','8906eb0d8b1eff53048bd88b068b00890684db7405833e0075ea8bc35a5e5bc3',8),
            ('535651bb','8bf4eb168b0389068b068b008903ba080000008b06e8',4)]
    layouts=compiled,native
    for pe,search,cleanup,cell,F,forms,tail in zip(images,walk,end_list,term_cell,free,layouts,
                ('833b0075eb5bc3','833b0075e55a5e5bc3')):
        for a,(initial,body,off) in zip((search,cleanup),forms):
            first=bytes.fromhex(initial)+pack('<I',cell)+bytes.fromhex(body)
            require(image_bytes(pe,a,len(first))==first,'Different fully bounded list reader/disposer')
        off=len(bytes.fromhex(forms[1][0]+forms[1][1]))+4-1
        require(call(pe,cleanup+off)==F and image_bytes(pe,cleanup+off+5,len(bytes.fromhex(tail)))==bytes.fromhex(tail),
                'Different exact list clear continuation ABI')
    add(end_list,'paired_termination_disposer_register_and_stack_forms',dependency_not_installed=True,
        storage=term_cell,reader=walk,allocated_record_width=8,next_field=0,callback_field=4,free_mem=free)

    for off,name,target,call_va,call_name,kind in (
        (30,'FLanguages',0x8FF9C0,0x412B18,'SysUtils.FreeAndNil','TLanguages'),
        (340,'EmptyWideStr',0x8F27EC,0x405B48,'System.@WStrClr','WideString'),
        (350,'EmptyStr',0x8F27E8,0x405400,'System.@LStrClr','AnsiString')):
        pair=operand(roots,off,'b8')
        require(pair==at('SysUtils.'+name,target,2) and calls(roots,off+4)==at(call_name,call_va),
                'Different scoped disposal ABI '+name)
        zero_data(pair,4)
        add(pair,'paired_zero_initialized_RTL_slot',symbol=name,declared_type=kind,width=4,finalization_operand=off)
    require(operand(roots,340)[0]==operand(roots,350)[0]+4 and operand(roots,340)[1]==operand(roots,350)[1]+4
            and "EmptyStr: string = '';" in source and "EmptyWideStr: WideString = '';" in source,
            'Different adjacent stock string types')

    primitive=operand(roots,103,'8b15')
    for pe,x,rr in zip(images,primitive,rel):
        a=slot(pe,x)
        require(image_bytes(pe,a,8)==b'\x0a\x06String' and not any(a<=q<a+8 for q in rr),
                'Different Delphi primitive String type cell')
    add(primitive,'paired_primitive_RTL_String_RTTI')
    array_expected=at('System.@FinalizeArray',0x406270)
    for off,ro,name,ct,codes in (
        (50,61,'TExceptRec',22,None),(71,82,'TErrorRec',7,(2,3,4,5,100,101,106))):
        pair=operand(roots,off,'b8')
        types=operand(roots,ro,'8b15')
        require(calls(roots,ro+4)==array_expected and all(
            image_bytes(pe,a+off+4,5)==b'\xb9'+pack('<I',ct) for pe,a in zip(images,roots)),'Different managed error table count')
        bind_name='ExceptMap' if name=='TExceptRec' else 'ErrorMap'
        require(mapped[2,'sysutils.'+bind_name.casefold()]=={pair[0]},'Different source error map owner')
        decl=r'\b'+name+r'\s*=\s*record\s+'+(r'EClass:\s*ExceptClass;\s+EIdent' if codes is None else r'Code:\s*Integer;\s+Ident')+r':\s*string;\s+end;'
        require(re.search(decl,source),'Different managed error record field declaration')
        head=bytes([14,len(name)])+name.encode('ascii')+pack('<II',8,1)
        payload=[]
        for pe,base,type_ref,st,imports in zip(images,pair,types,primitive,(original['compiled_entries'],original['native_entries'])):
            typed_at=slot(pe,type_ref)
            require(image_bytes(pe,typed_at,len(head))==head
                    and slot(pe,typed_at+len(head))==st
                    and image_bytes(pe,typed_at+len(head)+4,4)==pack('<I',4),
                    'Different full RTTI managed record layout')
            by_dest={q['destination']:q['strings'] for q in imports}
            payload.append([by_dest[base+8*i+4] for i in range(ct)])
            if codes:
                require(tuple(v.s.ptr(pe,base+i*8) for i in range(ct))==codes,
                        'Different I/O error codes')
        require(payload[0]==payload[1],'Different error strings from the verified bootstrap import table')
        if codes is None:
            class_names=re.findall(r'\(EClass:\s*(\w+);',source.split('ExceptMap:')[1])[:ct]
            require(len(class_names)==ct,'Different Pascal exception class list')
            for pe,base in zip(images,pair):
                for i,cls in enumerate(class_names):
                    a=slot(pe,base+i*8)
                    name_addr=slot(pe,a-44)
                    require(image_bytes(pe,name_addr,len(cls)+1)==bytes([len(cls)])+cls.encode('ascii'),
                            'Different exact exception class in array')
        else:
            class_names=None
            creator=at('SysUtils.CreateInOutError',0x410FD4)
            require(idr['sysutils.createinouterror']=={creator[1]} and operand(creator,25)==pair,
                    'Different bounded direct I/O error table consumer')
        add(pair,'paired_resource_initialized_error_records',record=name,count=ct,width=8,
            resource_strings=payload[0],exception_classes=class_names,io_codes=codes)
        add(types,'paired_managed_record_RTTI',record=name,field_type='String',field_offset=4,width=8)

    bools=operand(roots,92,'b8')
    selector=at('SysUtils.BoolToStr',0x40CBFC)
    require(mapped[2,'sysutils.csimpleboolstrs']=={bools[0]} and operand(selector,63)==bools
            and "cSimpleBoolStrs: array [boolean] of String = ('0', '-1');" in source
            and calls(roots,107)==array_expected,'Different static Boolean text source and use')
    for pe,a in zip(images,bools):
        require([ansi_literal(pe,slot(pe,a+4*i))[8:-1] for i in range(2)]==[b'0',b'-1'],
                'Different initialized Boolean text table')
    add(bools,'paired_static_Boolean_string_table',width=8,values=['0','-1'],selector=selector)
    return evidence
