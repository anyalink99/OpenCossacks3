"""Prove COM thread initialization from its unit install slot and typed state."""
from pathlib import Path

from address_link import address_fields, closed_cfg, image_bytes, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
LOADER = BASE/'comobj-loader-and-exceptions-20261120/com_exceptions.py'
PROOF = BASE/'comobj-loader-and-exceptions-20261120/proof.json'
api = v.load('_com_thread_abi',COM)
loader = v.load('_com_thread_loader',LOADER)
INPUTS = (HERE/'com_thread.py', COM, LOADER, PROOF, *api.INPUTS, *loader.INPUTS)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    require(bounds[ca]['upper_bound']==ca+120 and va+120==0x60736C,
            'Different thread initialization span or following finalizer')
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks']==[] and not any(
        x['start']<va+size and va<x['end'] for key,other in index['ranges'].items()
        if int(key)!=va for x in other['chunks']), 'COM thread initializer overlaps another owner')
    graphs = []
    for pe,at in ((compiled,ca),(native,va)):
        blob = image_bytes(pe,at,size)
        code = v.decode(blob,at)
        fields = address_fields(code,at,pe)
        closed_cfg(code,at,fields)
        require(blob[0x64:0x66]==b'\x6a\x00' and blob[0x6B]==0xE8 and blob[-1]==0xC3,
                'Missing complete CoInitialize fallback and return')
        graphs.append((blob,code,dict(end=at+size,
                      instructions=[[i.address-at,i.size] for i in code],
                      branches=[dict(offset=f.offset,target=f.target) for f in fields if f.relative])))
    (left,ld,lg),(right,_rd,rg) = graphs
    patches = v.prove_body(left,ca,compiled,right,va,native,pairs)
    row = dict(symbol=item['symbol'],map_symbol=item['symbol'],name='InitComObj',
               va=va,compiled_va=ca,size=size,native_chunks=chunks,indexed_bytes=0,
               outside_index_bytes=size,profile='ordinary',status='full_pascal_exact',
               code=left.hex(),native=right.hex(),compiled_sha256=v.sha(left),native_sha256=v.sha(right),
               patches=patches,graph=lg,native_graph=rg,compiled_finally_handlers=[],
               instruction_sizes=[ins.size for ins in ld])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right, 'COM thread initializer replay differs')
    return row


def slot(image,at,offset):
    field = at+offset
    require(relocation_types(image).get(field)==3, 'Missing relocation for initialized state')
    return v.s.ptr(image,field)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    source = api.SOURCE.read_text(encoding='latin1')
    for snippet in ('SaveInitProc := InitProc;', 'InitProc := @InitComObj;',
                    'if SaveInitProc <> nil then TProcedure(SaveInitProc);',
                    'CoInitFlags: Integer = -1;', 'NeedToUninitialize := Succeeded(ComObj.CoInitializeEx(nil, CoInitFlags));',
                    'NeedToUninitialize := Succeeded(CoInitialize(nil));',
                    'if NeedToUninitialize then CoUninitialize;', 'IsMultiThread := IsMultiThread or'):
        require(snippet in source, 'Changed COM thread state source')
    verified, = (row for row in read(PROOF)['functions'] if row['symbol']=='ComObj.LoadComExProcs')
    c_load, = mapped[1,'comobj.loadcomexprocs']
    n_load = verified['va']
    c_unit, = mapped[1,'comobj.comobj']
    n_unit, = idr['_unit212.initialization']
    c_finalize, = mapped[1,'comobj.finalization']
    n_finalize, = idr['_unit212.finalization']
    ca, = mapped[1,'comobj.initcomobj']
    va = 0x6072F4
    c_multi, = mapped[2,'system.ismultithread']
    c_alloc, = mapped[1,'system.sysgetmem']
    n_alloc, = idr['system.sysgetmem']
    n_begin, = idr['system.beginthread']
    rows = []
    images = compiled,native
    for i,(pe,at,unit,cleanup,load,alloc) in enumerate(zip(
            images,(ca,va),(c_unit,n_unit),(c_finalize,n_finalize),(c_load,n_load),(c_alloc,n_alloc))):
        require(api.reg.direct_call(pe,unit+9)==load and slot(pe,unit,0x50)==at and
                image_bytes(pe,unit+0x4E,2)==b'\xc7\x00' and slot(pe,unit,0x3E)==slot(pe,unit,0x4A),
                'Different source-backed unit startup installs callback')
        require(v.sha(image_bytes(pe,load,verified['size'])) ==
                verified['compiled_sha256' if i==0 else 'native_sha256'], 'Accepted COM loader body differs')
        save = slot(pe,unit,0x45)
        require(save==slot(pe,at,2)==slot(pe,at,0xB) and image_bytes(pe,unit+0x44,1)==b'\xa3',
                'Previous initialization procedure does not come from the unit store')
        flags = slot(pe,at,0x11)
        require(all(slot(pe,at,offset)==flags for offset in (0x22,0x45,0x4E)) and
                image_bytes(pe,flags,4)==b'\xff'*4,'COM flags are not their initialized -1 storage')
        _, init_ex = loader.lookup_slot(pe,load,0x22,'CoInitializeEx')
        require(init_ex==slot(pe,at,0x1A)==slot(pe,at,0x2B),'Different COM API initialized slot')
        need = slot(pe,at,0x35)
        require(need==slot(pe,at,0x71)==slot(pe,cleanup,0x47) and
                image_bytes(pe,at+0x34,1)==image_bytes(pe,at+0x70,1)==b'\xa2' and
                import_thunks(pe)(api.reg.direct_call(pe,cleanup+0x4E))==(b'ole32.dll',b'CoUninitialize'),
                'COM result flag is not consumed by the unit finalizer')
        multi_ref = slot(pe,at,0x3A)
        require(multi_ref==slot(pe,at,0x5D),'Different RTL multithreading read and write')
        multi = slot(pe,multi_ref,0)
        alloc_offset = 0x3F if i==0 else 0x3D
        require(slot(pe,alloc,alloc_offset)==multi and image_bytes(pe,alloc+alloc_offset-2,2)==b'\x80\x3d' and
                image_bytes(pe,alloc+alloc_offset+4,1)==b'\0','Different RTL allocator multithread guard')
        if i==0:
            require(multi==c_multi, 'Compiled multithread field not named by Delphi MAP')
        else:
            require(slot(pe,n_begin,0x20)==multi and image_bytes(pe,n_begin+0x1E,2)==b'\xc6\x05' and
                    image_bytes(pe,n_begin+0x24,1)==b'\x01','Native BeginThread sets another flag')
        success = api.reg.direct_call(pe,at+0x2F)
        require(success==api.reg.direct_call(pe,at+0x6B) and
                image_bytes(pe,success,9)==bytes.fromhex('a9000000800f94c0c3'),'Different HRESULT predicate')
        rows.append(dict(save=save,flags=flags,co_initialize_ex=init_ex,need=need,multi_ref=multi_ref,
                         success=success,owner=at,unit_init=unit,unit_finalizer=cleanup,allocator=alloc))
    for field in ('save','flags','co_initialize_ex','need','multi_ref','success'):
        yield rows[0][field],rows[1][field],dict(kind='Observed COM thread and RTL state data flow',
                                              role=field,records=rows)
