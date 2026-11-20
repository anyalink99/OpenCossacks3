"""Prove Delphi OLE Automation call descriptors and paired nested cleanup."""
from pathlib import Path
import re
from struct import unpack

from address_link import address_fields, closed_cfg, image_bytes, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
LOADER = BASE/'comobj-loader-and-exceptions-20261120/proof.json'
GATE = BASE/'comobj-hresult-and-progid-20261120/com_hresult.py'
RTL = v.D/'reference/delphi7/Source/Rtl'
AX = RTL/'Win/ActiveX.pas'
VARS = RTL/'Sys/Variants.pas'
CONSTS = RTL/'Common/ComConst.pas'
RECORDS = BASE/'object-graph-04/bindings.json'
api = v.load('_com_dispatch_extent',COM)
hresult = v.load('_com_dispatch_hresult',GATE)
INPUTS = (HERE/'com_dispatch.py',COM,GATE,LOADER,AX,VARS,CONSTS,RECORDS,*api.INPUTS,*hresult.INPUTS)
ENTRY = 0x606B38


def graphs(image,at,size,handler):
    raw = image_bytes(image,at,size)
    code = v.decode(raw,at)
    fields = address_fields(code,at,image)
    closed_cfg(code,at,fields,(handler,))
    if size==835:
        refs = relocation_types(image)
        entries = [(f.offset,f.target-at) for f in fields if not f.relative and at<=f.target<at+size]
        require(entries==[(0x26,0x333),(0x39,0x310),(0x2F2,0x317),(0x320,0x33A)],
                'Different Automation handler or normal cleanup targets')
        require(all(refs.get(at+off)==3 and raw[off-1]==0x68 for off,_ in entries),
                'Automation cleanup is not relocated to its own code')
        for off,expected in ((0x310,0x2F6),(0x333,0x324)):
            require(raw[off]==0xE9 and at+off+5+int.from_bytes(raw[off+1:off+5],'little',signed=True)==handler
                    and raw[off+5]==0xEB and off+7+int.from_bytes(raw[off+6:off+7],'little',signed=True)==expected,
                    'Automation finally runtime or cleanup target differs')
    return raw,code,dict(end=at+size,instructions=[[i.address-at,i.size] for i in code],
        fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks==item['native_chunks'] and bounds[ca]['upper_bound']>=ca+size and not any(
        x['start']<va+size and va<x['end'] for key,other in index['ranges'].items()
        if int(key)!=va for x in other['chunks']), 'Automation body overlaps another owner')
    hc, = mapped[1,'system.@handlefinally']
    hn=0x404D1C
    left,ld,lg=graphs(compiled,ca,size,hc)
    right,_rd,rg=graphs(native,va,size,hn)
    indexed = sum(x['end']-x['start'] for x in chunks)
    patches=v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    row=dict(symbol=item['symbol'],map_symbol=item['symbol'],name=item['symbol'].partition('.')[2],
             va=va,compiled_va=ca,size=size,native_chunks=chunks,indexed_bytes=indexed,
             outside_index_bytes=size-indexed,profile='ordinary',status='full_pascal_exact',
             code=left.hex(),native=right.hex(),compiled_sha256=v.sha(left),native_sha256=v.sha(right),
             patches=patches,graph=lg,native_graph=rg,compiled_finally_handlers=[hc],
             instruction_sizes=[i.size for i in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right, 'Automation body replay differs')
    return row


def slot(image,at):
    require(relocation_types(image).get(at)==3,'Missing Automation reference relocation')
    return v.s.ptr(image,at)


def excepinfo(image,cell):
    base=slot(image,cell)
    require(image_bytes(image,base,14)==b'\x0e\x0ctagEXCEPINFO', 'Different EXCEPINFO RTTI')
    require(unpack('<II',image_bytes(image,base+14,8))==(32,3), 'EXCEPINFO layout differs')
    for i,offset in enumerate((4,8,12)):
        field=base+22+8*i
        typ=slot(image,slot(image,field))
        require(unpack('<I',image_bytes(image,field+4,4))[0]==offset and
                image_bytes(image,typ,12)==b'\x0b\x0aWideString','Different EXCEPINFO managed field')
    return dict(type_info=base,size=32,wide_string_fields=[4,8,12])


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from hresult.bindings(compiled,native,mapped,idr,map_text,pairs,index)
    source=api.SOURCE.read_text(encoding='latin1')
    images=compiled,native
    names=('DispatchInvoke','RaiseNameException','GetIDsOfNames','RaiseException','VarDispInvoke',
           'DispatchInvokeError','ClearExcepInfo','DispCall','DispCallError')
    native_names=(ENTRY,0x606E7C,0x606EB0,0x606F90,0x606FA8,0x607118,0x607124,0x607134,0x607044)
    locations={name:(next(iter(mapped[1,'comobj.'+name.casefold()])),address)
               for name,address in zip(names,native_names)}
    for name in names:
        require(len(mapped[1,'comobj.'+name.casefold()])==1,'Ambiguous Automation MAP label: '+name)
    cstartup,=mapped[1,'comobj.comobj']
    nstartup,=idr['_unit212.initialization']
    loader,=(row for row in read(LOADER)['functions'] if row['symbol']=='ComObj.LoadComExProcs')
    for pe,at,entry,target in zip(images,(cstartup,nstartup),locations['VarDispInvoke'],
                                  (loader['compiled_va'],loader['va'])):
        require(api.reg.direct_call(pe,at+9)==target and slot(pe,at+0xF)==entry and
                image_bytes(pe,at+0xE,1)==b'\xb8','Different VarDispProc registration')
    require('VarDispProc := @VarDispInvoke;' in source and 'DispatchInvoke(IDispatch(Dispatch), CallDesc,' in source,
            'Missing source VarDispProc declaration or dispatch')
    for name,offset,callee in (
        ('VarDispInvoke',0x53,'RaiseException'),('VarDispInvoke',0x71,'GetIDsOfNames'),
        ('VarDispInvoke',0x91,'DispatchInvoke'),('GetIDsOfNames',0xC4,'RaiseNameException'),
        ('DispatchInvoke',0x2BD,'DispatchInvokeError'),('DispatchInvokeError',4,'DispCallError'),
        ('DispCall',0xA6,'ClearExcepInfo'),('DispCall',0xD4,'DispCallError'),
    ):
        caller,called=locations[name],locations[callee]
        opcode=0xE9 if (name,offset)==('DispCall',0xD4) else 0xE8
        for pe,at,target in zip(images,caller,called):
            branch=image_bytes(pe,at+offset,5)
            require(branch[0]==opcode and
                    at+offset+5+int.from_bytes(branch[1:],'little',signed=True)==target,
                    ('Different Automation direct branch',name,hex(offset)))
    require('FillChar(ExcepInfo, SizeOf(ExcepInfo), 0);' in source and
            'if Status = Integer(DISP_E_EXCEPTION) then' in source, 'Different Automation exception source')
    c_err, n_err = locations['DispCallError']
    for pe,base,target_er,target_ex in zip(images,(c_err,n_err),
            (next(iter(mapped[1,'comobj.eolesyserror.create'])),0x606500),
            (next(iter(mapped[1,'comobj.eoleexception.create'])),0x6065D0)):
        require(bytes.fromhex('09000280') in image_bytes(pe,base,48) and
                api.reg.direct_call(pe,base+0x62)==target_ex and api.reg.direct_call(pe,base+0x8A)==target_er,
                'DispCallError does not select the two accepted exception constructors')
    for name,(ca,va) in locations.items():
        yield ca,va,dict(kind='Paired Automation caller and callee addresses', symbol=name)
    for pe,dispatch,ids in zip(images,locations['DispatchInvoke'],locations['GetIDsOfNames']):
        require(image_bytes(pe,dispatch+0x2B3,3)==b'\xff\x50\x18' and
                image_bytes(pe,ids+0xB9,3)==b'\xff\x50\x14','Different IDispatch invocation slots')

    for pe,at in zip(images,locations['GetIDsOfNames']):
        lookup=import_thunks(pe)
        for off,entry in ((0x3B,b'MultiByteToWideChar'),(0x80,b'MultiByteToWideChar'),(0x9F,b'GetThreadLocale')):
            require(lookup(api.reg.direct_call(pe,at+off))==(b'kernel32.dll',entry),
                    'Different retained GetIDsOfNames encoding or locale call')

    cmod,=mapped[2,'sysinit.hinstance']
    constants=CONSTS.read_text(encoding='latin1')
    for name,routine,off in (('STooManyParams','VarDispInvoke',0x1C),
                              ('SVarNotObject','RaiseException',2),
                              ('SNoMethod','RaiseNameException',0x1B)):
        resource,=re.findall(r"\b"+name+r"\s*=\s*'((?:''|[^'])+)';",constants)
        resource=resource.replace("''","'")
        operands=tuple(slot(pe,at+off) for pe,at in zip(images,locations[routine]))
        require(name in source and all(resource_string_identity(pe,slot(pe,arg))==(module,{0:resource})
                for pe,arg,module in zip(images,operands,(cmod,0x8FD668))),'Different Automation string resource')
        if name=='STooManyParams':
            require(tuple(slot(pe,at+0x4E) for pe,at in zip(images,locations['DispatchInvoke']))==operands,
                    'DispatchInvoke uses a different parameter-limit resource')
        yield *operands,dict(kind='Exact Automation resource descriptor', name=name,text=resource)
    for cls in ('EOleError','EOleException'):
        vmts=v.s.class_identity(compiled,native,cls)
        cells=tuple(vmt-76 for vmt in vmts)
        require(all(slot(pe,cell)==vmt for pe,cell,vmt in zip(images,cells,vmts)),'Different Automation exception class')
        yield *cells,dict(kind='Typed Delphi Automation exception VMT cell', cls=cls)
    activex=AX.read_text(encoding='latin1')
    require("GUID_NULL: TGUID = '{00000000-0000-0000-0000-000000000000}';" in activex and
            re.search(r'bstrSource: WideString;\s*bstrDescription: WideString;\s*bstrHelpFile: WideString;',activex),
            'Different Delphi Automation data source types')
    cg,=mapped[2,'activex.guid_null']
    ng=0x8F3180
    ag=tuple(slot(pe,at+0xAE) for pe,at in zip(images,locations['GetIDsOfNames']))
    require(all(slot(pe,ref)==guid and image_bytes(pe,guid,16)==bytes(16) and
                slot(pe,at+0xB7)==guid for pe,ref,guid,at in zip(images,ag,(cg,ng),locations['DispCall'])),
            'Different null GUID in Automation APIs')
    yield cg,ng,dict(kind='Full typed GUID_NULL literal', width=16)
    yield *ag,dict(kind='Relocated GUID_NULL reference for IDispatch')
    c_init,=mapped[1,'system.@initializerecord']
    n_init=read(RECORDS)['System.@InitializeRecord']
    require(n_init==0x406154,'Different historical InitializeRecord ABI')
    cells=tuple(slot(pe,at+0x19) for pe,at in zip(images,locations['DispatchInvoke']))
    require(all(slot(pe,at+0x329)==cell and api.reg.direct_call(pe,at+0x1D)==init
                for pe,at,cell,init in zip(images,locations['DispatchInvoke'],cells,(c_init,n_init))),
            'Different EXCEPINFO initialization or finalization operand')
    yield c_init,n_init,dict(kind='Retained Delphi InitializeRecord ABI')
    yield *cells,dict(kind='Typed EXCEPINFO with three managed BSTR fields',
                      layouts=[excepinfo(pe,cell) for pe,cell in zip(images,cells)])

    var_source=VARS.read_text(encoding='latin1')
    require('_VarCopy(Dest, Source)' in var_source and '_VarCast(Dest, PVarData(Source.VPointer)^, AVarType)' in var_source,
            'Different Delphi VarCast prefix source')
    c_cast,=mapped[1,'variants.@varcast']
    n_cast=0x41A448
    c_copy,=mapped[1,'variants.@varcopy']
    n_copy,=idr['variants.@varcopy']
    bodies=[]
    for pe,at,copy in zip(images,(c_cast,n_cast),(c_copy,n_copy)):
        raw=image_bytes(pe,at,0x2E)
        require(raw[:20]==bytes.fromhex('53568bda8bf0668b030fb7d03bca750c8bd38bc6') and
                raw[0x1C:0x22]==bytes.fromhex('663d0c407511') and
                api.reg.direct_call(pe,at+0x14)==copy and api.reg.direct_call(pe,at+0x29)==at,
                'Different VarCast by-reference or direct copy path')
        bodies.append(v.sha(raw))
    yield c_cast,n_cast,dict(kind='Delphi VarCast register, by-reference and direct copy ABI', prefix_hashes=bodies)
