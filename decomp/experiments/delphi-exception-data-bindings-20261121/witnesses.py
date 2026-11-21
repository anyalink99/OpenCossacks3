"""Paired Delphi resource cells and initialized globals with source-bound roles."""
from hashlib import sha256
from struct import pack

from address_link import resource_string_identity, relocation_types
from runtime_slots import call, slot

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain'}


def special(v,helper,c,native,mapped,idr,entries,rows):
    table={}
    owners={}
    images=c,native
    imports=helper.import_thunks(c),helper.import_thunks(native)
    crel,nrel=relocation_types(c),relocation_types(native)

    def exact_code(name):
        chosen,=mapped[1,name]
        return chosen

    def offsets(pe,target):
        return {place for place,role in relocation_types(pe).items()
                if role==3 and v.image_bytes(pe,place,4)==pack('<I',target)}

    def add(a,b,receipt):
        table[a,b]=receipt

    def data_cells():
        if not mapped[1,'system.system'] or not mapped[2,'system.cmdshow']:
            return
        if len(idr['system.initialization'])!=1:
            return
        roots=exact_code('system.system'),next(iter(idr['system.initialization']))
        system_path=v.D/'reference/delphi7/Source/Rtl/Sys/System.pas'
        if sha256(system_path.read_bytes()).hexdigest()!='8a15c4b3445eb537ca40366a2b5c5b1375762556ce2464a61917549476c758a5':
            raise ValueError('Different pinned Delphi System source')
        system=system_path.read_text(encoding='latin1')
        for symbol,off,nslot,role in (('MainThreadID',206,0x8fd034,'GetCurrentThreadId'),
                                      ('CmdShow',119,0x8fd03c,'GetCmdShow')):
            if (symbol+' := '+role+';').casefold() not in system.casefold():
                raise ValueError('Different stock initialization declaration '+symbol)
            cslot,=mapped[2,'system.'+symbol.casefold()]
            slots=cslot,nslot
            for pe,root,p in zip(images,roots,slots):
                if v.image_bytes(pe,root+off-1,1)!=b'\xa3' or slot(pe,root+off)!=p:
                    raise ValueError('Different initialized System cell '+symbol)
            targets=tuple(call(pe,root+off-6) for pe,root in zip(images,roots))
            if role=='GetCurrentThreadId':
                identities=tuple(f(t) for f,t in zip(imports,targets))
                if identities!=((b'kernel32.dll',b'GetCurrentThreadId'),)*2:
                    raise ValueError('Different import at the thread ID store')
            else:
                if targets!=(exact_code('system.getcmdshow'),next(iter(idr['system.getcmdshow']))):
                    raise ValueError('Different reader at the window show store')
            for r in rows:
                for a,b in zip(r['compiled_fields'],r['native_fields']):
                    if a['kind']!='image_memory' or a['read_width']!=4:
                        continue
                    try:
                        if (slot(c,a['target']),slot(native,b['target']))==slots:
                            add(a['target'],b['target'],dict(kind='paired_initialized_delphi_System_storage',
                                symbol=symbol,initializer_roots=roots,store_operand=off,slot_targets=slots))
                    except ValueError:
                        continue

    def window_table(row):
        ca,va=row['compiled_va'],row['va']
        if va!=0x47893c:
            return
        forms=(v.D/'recovered/pascal-vcl-142/Forms.pas').read_text(encoding='latin1')
        body=forms.split('procedure TCustomForm.CMShowingChanged(var Message: TMessage);')[1]
        body=body.split('procedure TCustomForm.',1)[0]
        if ('TWindowState = (wsNormal, wsMinimized, wsMaximized);' not in forms
            or 'FWindowState: TWindowState;' not in forms
            or 'ShowCommands: array[TWindowState] of Integer' not in body
            or body.count('ShowCommands[FWindowState]')!=2
            or '(SW_SHOWNORMAL, SW_SHOWMINNOACTIVE, SW_SHOWMAXIMIZED)' not in body):
            raise ValueError('Different source or bounds for window state table')
        load=bytes.fromhex('0fb6802b0200008b0485')
        off=(933,1048)
        tables=[]
        for pe,at in zip(images,(ca,va)):
            first=slot(pe,at+off[0])
            if (any(v.image_bytes(pe,at+x-len(load),len(load))!=load for x in off)
                or any(slot(pe,at+x)!=first for x in off)
                or offsets(pe,first)!={at+x for x in off}
                or v.image_bytes(pe,first,12)!=bytes.fromhex('010000000700000003000000')):
                raise ValueError('Different exclusive typed window state table')
            tables.append(first)
        a,b=tables
        if a not in mapped[2,'forms.showcommands'] or b!=0x8f3c98:
            raise ValueError('Different MAP scope for ShowCommands')
        add(a,b,dict(kind='paired_private_window_state_enum_lookup',entries=[1,7,3],operands=off,
                     owner=va,field_offset=0x22b,width=12))

    by_va={row['va']:row for row in rows}
    if {0x434f40,0x4496d0} <= by_va.keys():
        child,parent=by_va[0x434f40],by_va[0x4496d0]
        label='graphics.tpicture.loadfromfile'
        parent_label='extdlgs.topenpicturedialog.doselectionchange'
        if idr[parent_label]!={parent['va']} or mapped[1,label]!={child['compiled_va']}:
            raise ValueError('Different picture dialog and file method symbols')
        corpus=v.D/'recovered/pascal-vcl-142'
        ext=(corpus/'ExtDlgs.pas').read_text(encoding='latin1')
        graphic=(corpus/'Graphics.pas').read_text(encoding='latin1')
        parent_source=ext.split('procedure TOpenPictureDialog.DoSelectionChange;',1)[1].split('procedure TOpenPictureDialog.DoClose;',1)[0]
        if (parent_source.count('FImageCtrl.Picture.LoadFromFile(FullName);')!=1 or
            'procedure TPicture.LoadFromFile(const Filename: string);' not in graphic):
            raise ValueError('Different exact picture file method declaration')
        field=164
        pc,pn=parent['compiled_va'],parent['va']
        ca,va=child['compiled_va'],child['va']
        targets=tuple(call(pe,root+field-1) for pe,root in zip(images,(pc,pn)))
        selected=[(a,b) for a,b in zip(parent['compiled_fields'],parent['native_fields'])
                  if a['offset']==b['offset']==field and a['relative'] and b['relative']]
        if targets!=(ca,va) or len(selected)!=1 or (selected[0][0]['target'],selected[0][1]['target'])!=targets:
            raise ValueError('Different exact picture dialog call site')
        receipt=dict(kind='paired_picture_dialog_direct_call',parent=pn,operand=field,
                     symbol=label,parent_symbol=parent_label)
        owners[va]=receipt
        add(ca,va,receipt)

    for row in rows:
        window_table(row)
    if any(row['va'] in (0x47c884,0x47d080) for row in rows):
        data_cells()

    def peer(a,b):
        if (a.target,b.target) in table:
            return table[a.target,b.target]
        if a.kind=='image_immediate':
            x,y=(f(t) for f,t in zip(imports,(a.target,b.target)))
            if x and x==y:
                return dict(kind='same_import_callback_entry',library=x[0].decode(),symbol=x[1].decode())
        if a.kind=='image_memory' and a.read_width==4 and crel.get(a.target)==nrel.get(b.target)==3:
            dst=slot(c,a.target),slot(native,b.target)
            x=resource_string_identity(c,dst[0])
            y=resource_string_identity(native,dst[1])
            if x and y and x[0] in mapped[2,'sysinit.hinstance'] and y[0]==0x8fd668 and x[1]==y[1]:
                return dict(kind='same_relocated_resourcestring_cell',width=4,descriptors=dst,texts=x[1])
        return None

    return peer, owners


def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    exp=v.D/'experiments'
    frozen=exp/'delphi-except-multiframe-20261121/witnesses.py'
    helper.require(sha256(frozen.read_bytes()).hexdigest()=='10391fb50a261371bca777c0ed6b706838f5754caaa55892d4eb7b28341b1edc',
                   'Different pinned exception witness core')
    original=v.load('_accepted_delphi_exception_witnesses',frozen)
    previous=v.load('_accepted_delphi_address_fields',
                    exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    entries,mapped,runtimes,abi,existing,owner=original.recover(
        v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    independent,anchors=special(v,helper,c,native,mapped,idr,entries,rows)
    pending={(a['target'],b['target'],a['kind']) for row in rows
             for a,b in zip(row['compiled_fields'],row['native_fields']) if not a['relative']}
    observed={}
    for va in allowed_parents:
        body=installed[va]
        size=body['size']
        name=body.get('map_symbol') or body['unit']+'.'+body['name']
        if len(mapped[1,name.casefold()])!=1:
            continue
        pc,=mapped[1,name.casefold()]
        if (accepted_by[va]['ranges']!=[[va,va+size]] or
            body['baseline_sha256']!=v.sha(v.image_bytes(native,va,size))):
            raise ValueError('Different retained Pascal data parent')
        try:
            operands=previous.paired_fields(v,c,native,pc,va,size)
        except ValueError:
            continue
        if (pc,va,'image_immediate') in pending:
            observed.setdefault(pc,{})[va]=dict(kind='exact_accepted_Pascal_callback',parent=va,
                     native_sha256=body['baseline_sha256'],width=0,symbol=name)
        stable={(p['offset'],p['native_target'],p['kind'],p['access_width']) for p in
                body.get('link_proof',{}).get('patches',[]) if p.get('evidence')=='pinned_symbol_binding'
                and not p['relative']}
        for off,(a,b) in operands.items():
            if (a.target,b.target,a.kind) not in pending or (off,b.target,b.kind,b.read_width) not in stable:
                continue
            old=observed.setdefault(a.target,{})
            old[b.target]=dict(kind='exact_accepted_pascal_data_field',parent=va,operand=off,
                              native_sha256=body['baseline_sha256'],width=a.read_width,symbol=name)

    def peer(a,b):
        known=observed.get(a.target,{})
        evidence=known.get(b.target) if len(known)==1 else None
        if evidence and evidence['width']>=a.read_width:
            return evidence
        return existing(a,b) or independent(a,b)

    def own(va,ca,label):
        return owner(va,ca,label) or anchors.get(va)

    return entries,mapped,runtimes,abi,peer,own
