"""Prove Delphi COM lifecycle roots and the installed dispatch hook identities."""
from pathlib import Path
import re

from address_link import address_fields, ansi_literal, closed_cfg, image_bytes, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
THREAD = BASE/'comobj-thread-initialization-20261120/com_thread.py'
LOADER = BASE/'comobj-loader-and-exceptions-20261120/proof.json'
DISPATCH = BASE/'comobj-automation-dispatch-20261120/proof.json'
ARRAY = BASE/'save-replay-10/native-bindings.json'
VARIANTS = v.D/'reference/delphi7/Source/Rtl/Sys/Variants.pas'
TYPINFO = v.D/'reference/delphi7/Source/Rtl/Common/TypInfo.pas'
FORMS = v.D/'recovered/pascal-vcl-142/Forms.pas'
api = v.load('_com_lifecycle_api',COM)
thread = v.load('_com_lifecycle_thread',THREAD)
INPUTS = (HERE/'com_lifecycle.py',COM,THREAD,LOADER,DISPATCH,ARRAY,VARIANTS,FORMS,TYPINFO,
          *api.INPUTS,*thread.INPUTS)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    require(index['ranges'].get(str(va),{}).get('chunks',[])==item['native_chunks']==[] and not any(
        x['start']<va+size and va<x['end'] for key,other in index['ranges'].items()
        if int(key)!=va for x in other['chunks']), 'COM lifecycle owner overlaps another interval')
    hc, = mapped[1,'system.@handlefinally']
    hn = 0x404D1C
    graphs = []
    for pe,at,handler in ((compiled,ca,hc),(native,va,hn)):
        raw = image_bytes(pe,at,size)
        instructions = v.decode(raw,at)
        fields = address_fields(instructions,at,pe)
        closed_cfg(instructions,at,fields,(handler,))
        if item['symbol']=='ComObj.Finalization':
            records=[(f.offset,f.target-at) for f in fields if not f.relative and at<=f.target<at+size]
            require(records==[(7,0x76),(0x71,0x7D)] and raw[0x76]==0xE9 and
                    at+0x7B+int.from_bytes(raw[0x77:0x7B],'little',signed=True)==handler and
                    raw[0x7B:]==b'\xeb\xf8\x5d\xc3',
                    'Finalization finally and saved return continuation differ')
        graphs.append((raw,instructions,dict(end=at+size,
                     instructions=[[ins.address-at,ins.size] for ins in instructions],
                     fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])))
    (left,ld,lg),(right,_rd,rg)=graphs
    patches=v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    row=dict(symbol=item['symbol'],map_symbol=item['symbol'],name=item['symbol'].partition('.')[2],
             va=va,compiled_va=ca,size=size,native_chunks=[],indexed_bytes=0,outside_index_bytes=size,
             profile='ordinary',status='full_pascal_exact',code=left.hex(),native=right.hex(),
             compiled_sha256=v.sha(left),native_sha256=v.sha(right),patches=patches,
             graph=lg,native_graph=rg,compiled_finally_handlers=[hc],instruction_sizes=[i.size for i in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right,'COM unit lifecycle replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    source=api.SOURCE.read_text(encoding='latin1')
    images=compiled,native
    cstartup,=mapped[1,'comobj.comobj']
    nstartup,=idr['_unit212.initialization']
    cend,=mapped[1,'comobj.finalization']
    nend,=idr['_unit212.finalization']
    inits=(cstartup,nstartup)
    finalizers=(cend,nend)
    require(nstartup==0x6073EC and nend==0x60736C and
            all(start-end==128 for start,end in zip(inits,finalizers)),'Different COM lifecycle pair')
    lines=('LoadComExProcs;','VarDispProc := @VarDispInvoke;','DispCallByIDProc := @DispCallByID;',
           'SafeCallErrorProc := @SafeCallError;','if not IsLibrary then','SaveInitProc := InitProc;',
           'InitProc := @InitComObj;','OleUninitializing := True;','ComClassManagerVar.Free;',
           'SafeCallErrorProc := nil;','DispCallByIDProc := nil;','VarDispProc := nil;')
    require(all(line in source for line in lines),'Different stock COM initialization or shutdown source')
    for script,name,off,role in ((LOADER,'ComObj.LoadComExProcs',9,'call'),
                                  (DISPATCH,'ComObj.VarDispInvoke',0xF,'address')):
        proof,=(r for r in read(script)['functions'] if r['symbol']==name)
        pair=proof['compiled_va'],proof['va']
        require(mapped[1,name.casefold()]=={pair[0]},'Changed accepted COM initialization dependency')
        for pe,at,target,digest in zip(images,inits,pair,(proof['compiled_sha256'],proof['native_sha256'])):
            actual=api.reg.direct_call(pe,at+off) if role=='call' else thread.slot(pe,at,off)
            require(actual==target and v.sha(image_bytes(pe,target,proof['size']))==digest,
                    'Accepted COM lifecycle dependency bytes differ')
        yield *pair,dict(kind='Accepted Pascal initialization dependency', symbol=name)
    cthread,=mapped[1,'comobj.initcomobj']
    nthread=0x6072F4
    yield cthread,nthread,dict(kind='Accepted source COM thread initializer')
    observed=list(thread.bindings(compiled,native,mapped,idr,map_text,pairs,index))
    for ca,va,row in observed:
        if row['role'] in ('save','need'):
            yield ca,va,row

    cdisp,=mapped[1,'comobj.dispcallbyid']
    sdisp,=mapped[1,'comobj.dispcall']
    ndisp,sd=0x607218,0x607134
    csafe,=mapped[1,'comobj.safecallerror']
    nsafe=0x606A38
    ctor,=mapped[1,'comobj.eoleexception.create']
    for pe,at,disp,name in zip(images,inits,(cdisp,ndisp),(sdisp,sd)):
        require(thread.slot(pe,at,0x22)==disp and
                image_bytes(pe,disp,12)==bytes.fromhex('558bec538b5d1031c0505050') and
                api.reg.direct_call(pe,disp+0x1E)==name,'Different retained DispatchByID callback ABI')
    yield cdisp,ndisp,dict(kind='Retained ASM DispatchByID callback with paired argument setup and static dispatcher')
    for pe,at,safe,exception in zip(images,inits,(csafe,nsafe),(ctor,0x6065D0)):
        require(thread.slot(pe,at,0x27)==safe and
                import_thunks(pe)(api.reg.direct_call(pe,safe+0x31))==(b'oleaut32.dll',b'GetErrorInfo') and
                api.reg.direct_call(pe,safe+0xB6)==exception,'Different SafeCallError callback ABI')
    yield csafe,nsafe,dict(kind='SafeCallError callback with OleAut32 error info and accepted exception')

    for symbol,init_off,end_off in (('variants.vardispproc',0x15,0x3D),
                                     ('system.dispcallbyidproc',0x1C,0x34),
                                     ('system.safecallerrorproc',0x2D,0x2B)):
        fields=tuple(thread.slot(pe,at,init_off) for pe,at in zip(images,inits))
        slots=tuple(thread.slot(pe,field,0) for pe,field in zip(images,fields))
        require(mapped[2,symbol]=={slots[0]} and all(
            thread.slot(pe,at,end_off)==field and image_bytes(pe,at+end_off+4,4)==b'\x33\xd2\x89\x10'
            for pe,at,field in zip(images,finalizers,fields)),'Different paired COM hook registration or clear')
        if symbol=='variants.vardispproc':
            va,=idr['variants.initialization']
            ca,=mapped[1,'variants.variants']
            require('VarDispProc := @_DispInvokeError;' in VARIANTS.read_text(encoding='latin1') and all(
                image_bytes(pe,at+0x29,1)==b'\xa3' and thread.slot(pe,at,0x2A)==data
                for pe,at,data in zip(images,(ca,va),slots)), 'Different Variants fallback initialization')
        if symbol=='system.dispcallbyidproc':
            ca,=mapped[1,'system.system']
            va,=idr['system.initialization']
            require(all(image_bytes(pe,at+0x2F,2)==b'\xc7\x05' and thread.slot(pe,at,0x31)==data
                        for pe,at,data in zip(images,(ca,va),slots)), 'Different RTL disp-call fallback initialization')
        yield *fields,dict(kind='Delphi named pointer slot established by unit stores and finalizer', symbol=symbol,slots=slots)

    for name,off in (('system.islibrary',0x34),('system.initproc',0x3E)):
        fields=tuple(thread.slot(pe,at,off) for pe,at in zip(images,inits))
        cells=tuple(thread.slot(pe,cell,0) for pe,cell in zip(images,fields))
        require(mapped[2,name]=={cells[0]}, 'Different RTL state MAP declaration')
        if name=='system.islibrary':
            libc,=mapped[1,'system.@startlib']
            exen,=idr['system.@startexe']
            require(all(thread.slot(pe,at,offset)==cell and image_bytes(pe,at+offset-2,2)==b'\xc6\x05' and
                        image_bytes(pe,at+offset+4,1)==bytes((value,))
                        for pe,at,offset,cell,value in zip(images,(libc,exen),(0xAA,0x35),cells,(1,0))),
                    'Different executable or library startup flag')
        else:
            start,=idr['forms.tapplication.initialize']
            require('if InitProc <> nil then TProcedure(InitProc);' in FORMS.read_text(encoding='latin1') and
                    thread.slot(native,start,2)==fields[1] and thread.slot(native,start,0xD)==fields[1],
                    'Native application startup does not consume InitProc')
        yield *fields,dict(kind='Typed RTL state with independent startup witness', symbol=name,slots=cells)

    counts=tuple(thread.slot(pe,at,2) for pe,at in zip(images,inits))
    require(all(image_bytes(pe,at,2)==b'\x83\x2d' and thread.slot(pe,close,0x13)==counter and
                image_bytes(pe,close+0x11,2)==b'\xff\x05'
                for pe,at,close,counter in zip(images,inits,finalizers,counts)),'Different paired unit counter')
    yield *counts,dict(kind='Paired Delphi compiler emitted unit lifetime counter')
    for name,off,opcode in (('OleUninitializing',0x1B,b'\xc6\x05'),('ComClassManagerVar',0x21,b'\x01\xa1')):
        records=tuple(thread.slot(pe,at,off) for pe,at in zip(images,finalizers))
        require(mapped[2,'comobj.'+name.casefold()]=={records[0]} and all(
            image_bytes(pe,at+off-2,2)==opcode for pe,at in zip(images,finalizers)),
            'Different typed COM finalization store or free')
        yield *records,dict(kind='Named unit finalizer ownership', symbol=name)

    tables=tuple(thread.slot(pe,at,0x54) for pe,at in zip(images,finalizers))
    kinds=tuple(thread.slot(pe,at,0x5F) for pe,at in zip(images,finalizers))
    class_words=('Apartment','Free','Both','Neutral')
    source_kinds = re.search(r'TTypeKind\s*=\s*\(([^)]+)\)',TYPINFO.read_text(encoding='latin1'))[1]
    require([name.strip() for name in source_kinds.split(',')].index('tkLString')==10,
            'Different Delphi long string kind')

    require("('', 'Apartment', 'Free', 'Both', 'Neutral');" in source,'Different stock ThreadStrs constants')
    for pe,at,table,kind in zip(images,finalizers,tables,kinds):
        require(v.s.ptr(pe,table)==0 and image_bytes(pe,at+0x58,5)==b'\xb9\x05\x00\x00\x00' and
                image_bytes(pe,thread.slot(pe,kind,0),8)==b'\x0a\x06String',
                'Different ThreadStrs count or AnsiString RTTI')
        for offset,name in enumerate(class_words,1):
            text=name.encode('ascii')
            require(ansi_literal(pe,thread.slot(pe,table,4*offset))==
                    b'\xff'*4+len(text).to_bytes(4,'little')+text+b'\0','Different complete ThreadStrs literal')
    yield *tables,dict(kind='Complete COM ThreadStrs typed constant array',values=['',*class_words])
    yield *kinds,dict(kind='Delphi AnsiString RTTI for ThreadStrs finalization')
    c_finalize,=mapped[1,'system.@finalizearray']
    n_finalize=read(ARRAY)['System.@FinalizeArray']
    require(n_finalize==0x406270,'Different retained FinalizeArray ABI')
    yield c_finalize,n_finalize,dict(kind='Retained Delphi FinalizeArray ABI')
