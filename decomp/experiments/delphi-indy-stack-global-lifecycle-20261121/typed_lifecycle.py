"""Typed Indy stack and global lifecycle bindings from declarations and PE witnesses."""
from hashlib import sha256
import json
import re

from address_link import ansi_literal, image_bytes, relocation_types
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, select_table
from runtime_slots import call, slot


def recover(v,h,c,n,mapped,idr,source_dir,table):
    require=h.require
    images=c,n
    rel=[relocation_types(x) for x in images]
    stack=(source_dir/'IdStack.pas').read_text(encoding='latin1')
    win=(source_dir/'IdStackWindows.pas').read_text(encoding='latin1')
    ids=(source_dir/'IdGlobal.pas').read_text(encoding='latin1')
    out={}
    owners={}
    life={}

    def at(name,native_va,segment=1):
        ca,=mapped[segment,name.lower()]
        return ca,native_va

    def source(text,*items):
        require(all(x in text for x in items),'Different typed Indy source declaration '+str([x for x in items if x not in text]))

    def add(pair,kind,**fields):
        require(out.setdefault(pair,dict(kind=kind,**fields))==dict(kind=kind,**fields),'Conflicting Indy role')

    def operand(pair,off,code):
        prefix=bytes.fromhex(code)
        require(not prefix or all(image_bytes(pe,entry+off-len(prefix),len(prefix))==prefix for pe,entry in zip(images,pair)),
                'Different Indy opcode at operand '+str(off))
        return tuple(slot(pe,entry+off) for pe,entry in zip(images,pair))

    def calls(pair,off):
        return tuple(call(pe,entry+off) for pe,entry in zip(images,pair))

    def raw(pair,size,data):
        return all(image_bytes(pe,a,size)==data for pe,a in zip(images,pair))

    def writable(pair,size):
        for pe,a,rels in zip(images,pair,rel):
            s=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
            require(s and s.Characteristics&0x80000000 and not s.Characteristics&0x20000000
                    and a+size<=pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize
                    and not any(a<=a0<a+size for a0 in rels), 'Different typed writable Indy cell')
            data=pe.get_data(a-pe.OPTIONAL_HEADER.ImageBase,size)
            require(not data or data==bytes(size),'Different zero-initialized Indy storage')

    def lifecycle(unit,ni,nf,offset):
        init=at(unit+'.'+unit,ni)
        fini=at(unit+'.finalization',nf)
        require(idr[unit+'.initialization']=={ni} and idr[unit+'.finalization']=={nf},'Different named Indy unit lifecycle')
        _,le=select_table(c,[init[0]])
        _,ri=select_table(n,[],NATIVE_STARTUP_TABLE)
        li,ri0=le.index((init[0],fini[0])),ri.index((ni,nf))
        cnt=operand(init,offset,'832d')
        require(cnt==operand(fini,19,'ff05'),'Different sequential Delphi unit-state operand')
        writable(cnt,4)
        add(cnt,'paired_Delphi_unit_state_counter',unit=unit,compiled_index=li,native_index=ri0)
        life[unit]=dict(compiled_pair=(init[0],fini[0]),native_pair=(ni,nf),compiled_index=li,native_index=ri0)
        for role,pair in (('initialization',init),('finalization',fini)):
            owners[pair[1]]=dict(kind='paired_unit_startup_table',unit=unit,role=role,**life[unit])
        return init,fini

    ci,cf=lifecycle('idstackwindows',0x5B083C,0x5B07F8,2)
    gi,gf=lifecycle('idglobal',0x5B0D8C,0x5B0CD0,21)
    source(stack,'GSocketListClass: TIdSocketListClass;','GServeFileProc: TIdServeFile = nil;',
           'GStackClass: TIdStackClass = nil;','Result := GSocketListClass.Create;')
    source(win,'GSocketListClass := TIdSocketListWindows;', 'GServeFileProc := ServeFile;',
           'GStarted: Boolean = False;', 'if GStarted then begin', 'WSACleanup;')
    source(ids,'GStackClass := TIdStackWindows;', 'ATempPath: string;', 'ATempPath := TempPath;',
           'FIdPorts: TList;','FreeAndNil(FIdPorts);', 'SetLength(IndyFalseBoolStrs, 1);','SetLength(IndyTrueBoolStrs, 1);')
    for pair,off,name,nslot in ((ci,10,'IdStack.GSocketListClass',0x90430C),
                                 (ci,33,'IdStack.GServeFileProc',0x8F7854),
                                 (gi,54,'IdStack.GStackClass',0x8F7850)):
        ref=operand(pair,off,'a1')
        roles=at(name,nslot,2)
        require(tuple(slot(pe,cell) for pe,cell in zip(images,ref))==roles,'Different typed '+name)
        writable(roles,4)
        add(ref,'paired_typed_indy_role_storage',symbol=name,slot=roles,width=4)

    serve=at('IdStackWindows.ServeFile',0x5B0334)
    require(operand(ci,39,'c700')==serve and idr['idstackwindows.servefile']=={serve[1]},'Different ServeFile callback')
    add(serve,'paired_typed_servefile_callback',symbol='IdStackWindows.ServeFile')
    platform=operand(ci,23,'a1')
    plat=at('SysUtils.Win32Platform',0x8F27F0,2)
    init=at('SysUtils.InitPlatformId',0x4115E4)
    require(idr['sysutils.initplatformid']=={init[1]} and operand(init,28,'a3')==plat and
            tuple(slot(pe,a) for pe,a in zip(images,platform))==plat and
            tuple(h.import_thunks(pe)(target) for pe,target in zip(images,calls(init,14)))
            ==((b'kernel32.dll',b'GetVersionExA'),)*2,'Different original Windows platform enum source')
    add(platform,'paired_osversion_platform_field',setter=init,slot=plat,width=4)

    initialized=at('IdStackWindows.GStarted',0x8F7858,2)
    ctor=at('IdStackWindows.TIdStackWindows.Create',0x5AF8A8)
    vmts=v.s.class_identity(c,n,'TIdStackWindows')
    require(tuple(slot(pe,a+12) for pe,a in zip(images,vmts))==ctor and
            operand(ctor,60,'803d')==operand(ctor,128,'c605')==operand(cf,27,'803d')==initialized,
            'Different Boolean one-time startup guard in constructor and finalizer')
    require(all(image_bytes(pe,a+132,1)==b'\x01' and image_bytes(pe,a+64,1)==b'\x00'
                for pe,a in zip(images,ctor)) and all(image_bytes(pe,a+31,1)==b'\0' for pe,a in zip(images,cf)),
            'Different Boolean guard value')
    writable(initialized,1)
    add(initialized,'paired_boolean_winsock_lifetime_flag',width=1,constructor=ctor,finalizer=cf)
    owners[ctor[1]]=dict(kind='paired_virtual_constructor_slot',class_vmt=vmts,slot=12)

    wsa=operand(cf,35,'a1')
    for pe,t,ref in zip(images,table,wsa):
        require(slot(pe,t+4)==slot(pe,ref) and image_bytes(pe,slot(pe,t+8),11)==b'WSACleanup\0',
                'Different ordinal zero stdcall cleanup slot')
    add(wsa,'paired_lifetime_Winsock_cleanup_export',ordinal=0,table=table,call_offset=41)

    pos=at('IdGlobal.IndyPos',0x8F78A8,2)
    sb=at('IdGlobal.SBPos',0x5B0CC8)
    ansi=at('SysUtils.AnsiPos',0x411B90)
    rtl=at('System.@LStrPos',0x405A04)
    lead=operand(gi,67,'a1')
    lead_storage=at('SysUtils.LeadBytes',0x8F2838,2)
    lead_init=at('SysUtils.InitLeadBytes',0x411E9C)
    require(idr['sysutils.initleadbytes']=={lead_init[1]} and idr['sysutils.ansipos']=={ansi[1]} and
            idr['system.@lstrpos']=={rtl[1]} and operand(lead_init,61,'')==lead_storage and
            tuple(slot(pe,a) for pe,a in zip(images,lead))==lead_storage,'Different LeadBytes source ownership')
    source(ids,'if LeadBytes = [] then begin','IndyPos := SBPos;','IndyPos := AnsiPos;',
           'TPosProc = function(const Substr, S: string): Integer;')
    require(operand(gi,87,'c705')==operand(gi,103,'a3')==pos and
            operand(gi,91,'')==sb and operand(gi,98,'b8')==ansi and
            calls(sb,0)==rtl and all(image_bytes(pe,a+5,1)==b'\xc3' for pe,a in zip(images,sb)),
            'Different Indy single-byte code-pointer assignments')
    writable(pos,4)
    add(lead,'paired_sysutils_LeadBytes_set_cell',width=32,storage=lead_storage,initializer=lead_init)
    add(pos,'paired_TPosProc_variables',width=4,single_byte=sb,ansi=ansi)
    add(sb,'paired_exact_Pascal_Pos_wrapper',abi='const String, const String: Integer',rtl=rtl,owner=gi)
    add(ansi,'paired_named_AnsiPos_target',symbol='SysUtils.AnsiPos')
    empty=operand(gi,72,'ba')
    require(raw(empty,32,bytes(32)) and all(image_bytes(pe,a+76,2)==b'\xb1\x20' for pe,a in zip(images,gi)),
            'Different implicit empty lead-byte set of Char')
    add(empty,'paired_empty_256_member_character_set',width=32,owner=gi)

    tp=at('IdGlobal.ATempPath',0x90432C,2)
    require(operand(gi,44,'b8')==operand(gf,82,'b8')==tp and
            calls(gi,35)==at('IdGlobal.TempPath',0x5B0AC4) and calls(gf,86)==at('System.@LStrClr',0x405400),
            'Different managed path initialization/cleanup')
    writable(tp,4)
    add(tp,'paired_managed_AnsiString_Path',width=4,initializer=gi,finalizer=gf)
    ports=at('IdGlobal.FIdPorts',0x904328,2)
    require(operand(gf,30,'b8')==ports and calls(gf,34)==at('SysUtils.FreeAndNil',0x412B18),
            'Different local TList lifetime')
    writable(ports,4)
    add(ports,'paired_local_TList_finalization_storage',width=4,owner=gf)
    primitive=operand(gf,51,'8b15')
    for pe,a in zip(images,primitive):
        require(image_bytes(pe,slot(pe,a),8)==b'\x0a\x06String','Different primitive AnsiString RTTI')
    add(primitive,'paired_delphi_AnsiString_RTTI')
    final_array=at('System.@FinalizeArray',0x406270)
    retained_path=v.D/'experiments/delphi-unit-managed-storage-20261121/proof.json'
    archived=retained_path.read_bytes()
    require(sha256(archived).hexdigest()=='52cd43510000864c277c43573b08fe778bd7f04bc41c8c7652e668a2c59a38a4'
            and any(p.get('native_target')==final_array[1] and p.get('relative') and p.get('evidence')=='pinned_symbol_binding'
                    for r in json.loads(archived)['functions'] for p in r['patches']),
            'Different retained array finalization ABI')
    for off,name,nbase,values in (
        (40,'monthnames',0x8F78C8,'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'),
        (61,'wdays',0x8F78AC,'Sun Mon Tue Wed Thu Fri Sat'),
        (124,'monthnames',0x8F7878,'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'),
        (145,'wdays',0x8F785C,'Sun Mon Tue Wed Thu Fri Sat')):
        payload=values.split()
        require(re.search(r'\b'+name+r': array\[1\.\.'+str(len(payload))+r'\] of string',ids,re.I)
                and all("'"+x+"'" in ids for x in payload),'Different source array of string')
        addr=operand(gf,off,'b8')
        require(addr[0] in mapped[2,'idglobal.'+name] and addr[1]==nbase and operand(gf,off+11,'8b15')==primitive
                and calls(gf,off+15)==final_array and all(image_bytes(pe,a+off+4,5)==bytes([0xb9,len(payload),0,0,0])
 for pe,a in zip(images,gf)),
                'Different fixed managed array element count and cleanup')
        require(all([ansi_literal(pe,slot(pe,t+4*i))[8:-1].decode('ascii') for i in range(len(payload))]==payload
                    for pe,t in zip(images,addr)), 'Different full typed month/day array')
        add(addr,'paired_fixed_AnsiString_array',symbol=name,strings=payload,finalization_offset=off)
    add(final_array,'retained_Delphi_FinalizeArray_ABI',native_symbol='System.@FinalizeArray',
        witness=retained_path.parent.name+'/proof.json')
    for off1,off2,off3,off4,off5,name,nva,tag in (
        (110,121,134,108,114,'IndyFalseBoolStrs',0x90431C,b'.9'),
        (151,162,175,92,98,'IndyTrueBoolStrs',0x904320,b'.01')):
        target=at('IdGlobal.'+name,nva,2)
        require(operand(gi,off1,'b8')==operand(gi,off3,'a1')==operand(gf,off4,'b8')==target,
                'Different managed array initialization and cleanup data path')
        writable(target,4)
        typed=operand(gi,off2,'8b15')
        require(typed==operand(gf,off5,'8b15') and
                calls(gi,off2+4)==at('System.@DynArraySetLength',0x406D50) and
                calls(gf,off5+4)==at('System.@DynArrayClear',0x406E7C),'Different dynamic array runtime use')
        for pe,a,r in zip(images,typed,primitive):
            p=slot(pe,a)
            head=bytes([17,len(tag)])+tag+bytes.fromhex('04000000')
            require(image_bytes(pe,p,len(head))==head
                    and slot(pe,p+len(head))==r and image_bytes(pe,p+len(head)+4,4)==bytes.fromhex('48000000')
                    and slot(pe,p+len(head)+8)==r and image_bytes(pe,p+len(head)+12,9)==b'\x08IdGlobal',
                    'Different dynamic array of AnsiString RTTI')
        add(target,'paired_managed_dynamic_array',declared_type='array of String',width=4)
        add(typed,'paired_dynamic_array_RTTI',declared_type='array of String',primitive=primitive)
    return out,owners,life
