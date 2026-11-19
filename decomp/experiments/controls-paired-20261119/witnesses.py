"""Source/MAP and native use-site identities for the four Controls families."""
from collections import defaultdict
from pathlib import Path

from evidence import forms, v
from call_bindings import import_thunks
from run import read, require


def extra(family, images, mapped, idr, index):
    source=(v.D/'recovered'/v.UNIT/'Controls.pas').read_text(encoding='latin1')
    requested={(b['compiled'],b['native']) for r in family['bodies'] for b in r['bindings']}
    witnesses={}
    def put(ca,va,why):
        if (ca,va) in requested:
            require(ca not in witnesses or witnesses[ca][0]==va,'Competing binding')
            witnesses[ca]=(va,why)

    frozen=read(forms.FROZEN)
    for ca,va in requested:
        if any(r.get('kind')=='native_class_reference_cell' and r['compiled_cell']==ca and r['native_cell']==va
               for r in frozen['native_boundaries']):
            a=v.scene.class_cell(images[0],ca,images[1],va)
            require(a and a['compiled_class']['name']==a['native_class']['name'] and
                    a['compiled_class']['instance_size']==a['native_class']['instance_size'],'Class cell differs')
            put(ca,va,'matching VMT class, instance size and relocated reference')
    if family['rank']==1:
        for r in read(v.EXP.parent/'win32-value-helpers-20261118/proof.json')['functions']:
            name=r['symbol'].casefold()
            if len(mapped[1,name])!=1: continue
            ca,=mapped[1,name]
            if (ca,r['va']) not in requested: continue
            require(v.sha(v.image_bytes(images[0],ca,r['size']))==r['compiled_sha256'] and
                    v.sha(v.image_bytes(images[1],r['va'],r['size']))==r['native_sha256'],'Win32 helper differs')
            put(ca,r['va'],'unique MAP and both complete frozen Win32 helper bodies')
    for r in frozen['native_boundaries']:
        name=r.get('symbol')
        if not name or not r.get('va') or r['kind'] not in ('existing_pinned_RTL_catalog','historical_explicit_ABI','frozen_proven_source_boundary'):
            continue
        addresses=mapped.get((1,name.casefold()),set())
        if len(addresses)!=1: continue
        ca,=addresses
        if (ca,r['va']) not in requested: continue
        if r['kind']=='historical_explicit_ABI': v.verify_historical(name,r)
        elif r['kind']=='frozen_proven_source_boundary':
            rows=read(v.ROOT/r['file'])['functions']
            require(any(row.get('symbol')==name and row['va']==r['va'] and
                        v.sha(v.image_bytes(images[1],row['va'],row['size']))==row['native_sha256']
                        for row in rows),'No matching frozen body')
        put(ca,r['va'],r['kind']+' '+name)
    for r in frozen['zero_credit_dependencies']:
        patches=[p for p in r['patches'] if (p['compiled_target'],p['native_target']) in requested
                 and p['evidence']=='pinned_symbol_binding']
        if not patches or mapped.get((1,r['symbol'].casefold()))!={r['compiled_va']} or len(r['hits'])!=1: continue
        ca,va=r['compiled_va'],r['hits'][0]['va']
        if any(v.image_bytes(pe,a,len(bytes.fromhex(r[k]))).hex()!=r[k] for pe,a,k in
               zip(images,(ca,va),('code','native'))): continue
        for p in patches: put(p['compiled_target'],p['native_target'],'frozen verifier operand in '+r['symbol'])

    # All entries are separately named witnesses. Each normalized instruction
    # has one four-byte image relocation at the stated field. Width and register
    # come from the checked opcode. The linked data address must be writable.
    def routine(name):
        key=('Controls.'+name).casefold()
        ca,=mapped[1,key]
        va,=idr[key]
        require(str(va) in index['ranges'],'Unknown witness extent')
        return ca,va
    def cell(owner,off,prefix,suffix=b''):
        result=[]
        for pe,entry in zip(images,routine(owner)):
            at=entry+off
            data=v.image_bytes(pe,at,len(prefix)+4+len(suffix))
            require(data.startswith(prefix) and data.endswith(suffix),'Unexpected '+owner+' instruction at '+hex(off))
            site=at+len(prefix)
            require(v.relocation_types(pe).get(site)==3,'Missing HIGHLOW')
            address=int.from_bytes(data[len(prefix):len(prefix)+4],'little')
            section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                    'Witness target outside writable storage')
            result.append(address)
        return tuple(result)
    def named(name,pair,why,delta=0):
        require(mapped[2,'controls.'+name.casefold()]=={pair[0]-delta},'MAP differs for '+name)
        put(*pair,'Controls.'+name+' '+why)
    def call(owner,off,expected):
        for pe,entry in zip(images,routine(owner)):
            at=entry+off
            data=v.image_bytes(pe,at,5)
            require(data[0]==0xe8,'Expected call')
            identity=import_thunks(pe)(at+5+int.from_bytes(data[1:],'little',signed=True))
            require(identity==expected,'Unexpected import '+str(identity))

    if family['rank']==1:
        require('Result := FindControl(GetCapture);' in source and 'then Result := CaptureControl;' in source,
                'GetCaptureControl source differs')
        call('GetCaptureControl',0,(b'user32.dll',b'GetCapture'))
        value=cell('GetCaptureControl',0x22,b'\xa1',b'\xc3')
        require(value==cell('GetCaptureControl',0xe,b'\x83\x3d',b'\x00'),'Capture test and result differ')
        named('CaptureControl',value,'GetCaptureControl result and null test')
    if family['rank'] in (2,12):
        require('DragObject := ADragObject;' in source and 'Result := DragControl = Self;' in source and
                'TDragOperation = (dopNone, dopDrag, dopDock);' in source,'Drag source differs')
        # EAX (ADragObject) -> ESI -> first global assignment, then receiver nil-target initialization.
        first=cell('DragInit',0xa,b'\x8b\xf0\x89\x35')
        require(first==cell('DragInit',0x12,b'\xa1',b'\x33\xd2\x89\x50\x04'),'DragObject receiver differs')
        named('DragObject',first,'DragInit first parameter assignment')
        named('DragControl',cell('TControl.Dragging',0,b'\x3b\x05',b'\x0f\x94\xc0\xc3'),'Self equality')
        states=[cell('DragInit',off,b'\xc6\x05',bytes([value])) for off,value in
                ((0xe4,2),(0xf4,0),(0x101,1),(0x10a,0))]
        require(len(set(states))==1 and 'if Immediate then ActiveDrag := dopDrag' in source,'Drag enum assignments differ')
        named('ActiveDrag',states[0],'four typed enum writes in DragInit')
        call('DragInit',0x21,(b'user32.dll',b'GetCursorPos'))
        start=cell('DragInit',0x1c,b'\x68')
        named('DragStartPos',start,'GetCursorPos POINT output')
        require(start==cell('DragInit',0x2b,b'\x8b\x15',b'\x89\x50\x0c'),'POINT.X use differs')
        y=cell('DragInit',0x34,b'\x8b\x15',b'\x89\x50\x10')
        require(y==tuple(a+4 for a in start),'POINT.Y offset differs')
        named('DragStartPos',y,'POINT.Y copy after GetCursorPos',4)
        call('DragInit',0x3d,(b'user32.dll',b'GetCursor'))
        named('DragSaveCursor',cell('DragInit',0x42,b'\xa3'),'GetCursor result')
        for pe,a in zip(images,routine('DragInit')):
            ins,=v.decode(v.image_bytes(pe,a+0x4c,5),a+0x4c)
            require(ins.mnemonic=='call' and ins.operands[0].imm in
                    (mapped[1,'controls.tdragobject.capture'] if pe is images[0] else idr['controls.tdragobject.capture']),
                    'Capture callee differs')
            require(v.image_bytes(pe,a+6,2)==b'\x8b\xf9','ECX threshold copy differs')
        named('DragCapture',cell('DragInit',0x51,b'\xa3'),'Capture result')
        named('DragThreshold',cell('DragInit',0x56,b'\x89\x3d'),'third register parameter')
        require('DragImageList := DragObject.GetDragImages;' in source and 'QualifyingSites := TSiteList.Create;' in source,
                'Drag image assignments differ')
        image=cell('DragInit',0x11b,b'\xa3')
        require(image==cell('DragInit',0x120,b'\x83\x3d',b'\0'),'Drag images null check differs')
        for pe,a in zip(images,routine('DragInit')):
            require(v.image_bytes(pe,a+0x116,5)==b'\x8b\x10\xff\x52\x08','Drag image virtual slot differs')
        named('DragImageList',image,'GetDragImages virtual return and null test')
        sites=cell('DragInit',0x152,b'\xa3')
        for pe,a in zip(images,routine('DragInit')):
            ins,=v.decode(v.image_bytes(pe,a+0x14d,5),a+0x14d)
            ctor=ins.operands[0].imm
            expected=mapped[1,'system.tobject.create'] if pe is images[0] else {r['va'] for r in frozen['native_boundaries'] if r.get('symbol')=='System.TObject.Create' and 'va' in r}
            require(ctor in expected,'TSiteList constructor differs')
        named('QualifyingSites',sites,'TSiteList construction result')
    if family['rank']==18:
        for r in frozen['native_boundaries']:
            if r.get('kind')!='retained_native_initialized_object_reference': continue
            ca,va=r['compiled_va'],r['native_va']
            if (ca,va) not in requested: continue
            require(mapped[2,r['symbol'].casefold()]=={ca} and
                    v.sha(v.image_bytes(images[1],r['native_initializer'],r['native_initializer_size']))==r['native_initializer_sha256'],
                    'Frozen allocation-store witness differs')
            put(ca,va,'frozen named allocation in InitControls: '+r['symbol'])
        require('IMM32DLL := LoadLibrary(Imm32ModName);' in source,'IMM32 source differs')
        call('InitIMM32',0x66,(b'kernel32.dll',b'LoadLibraryA'))
        handle=cell('InitIMM32',0x6b,b'\xa3')
        require(handle==cell('InitIMM32',0x70,b'\x83\x3d',b'\0'),'Loaded IMM32 handle check differs')
        named('IMM32DLL',handle,'InitIMM32 LoadLibraryA result and null test')
        for off,symbol,string,literal in [(0x54,'WindowAtom','WindowAtomString',b'Delphi%.8X'),
                                           (0xa5,'ControlAtom','ControlAtomString',b'ControlOfs%.8X%.8X')]:
            require(symbol+' := GlobalAddAtom(PChar('+string+'));' in source and literal.decode() in source,'Atom source differs')
            call('InitControls',off,(b'kernel32.dll',b'GlobalAddAtomA'))
            for i,(pe,entry) in enumerate(zip(images,routine('InitControls'))):
                loc=entry+(0x32 if off==0x54 else 0x83)
                ins=v.image_bytes(pe,loc,5)
                require(ins[0]==0xb8 and v.relocation_types(pe).get(loc+1)==3,'Expected format literal')
                ptr=int.from_bytes(ins[1:],'little')
                # The native Delphi-window atom uses the game's format prefix.
                expected=b'Unicor%.8X' if i==1 and symbol=='WindowAtom' else literal
                require(v.image_bytes(pe,ptr,len(expected)+1)==expected+b'\0','Atom format literal differs')
            named(symbol,cell('InitControls',off+5,b'\x66\xa3'),'AX store after GlobalAddAtomA')
            named(string,cell('InitControls',off-0xb,b'\xa1'),'string supplying GlobalAddAtomA')
    return witnesses
