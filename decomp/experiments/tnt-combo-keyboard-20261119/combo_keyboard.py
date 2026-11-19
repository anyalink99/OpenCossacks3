"""Check TNT combo box dispatch, keyboard cleanup and retained string paths."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM

from address_link import address_fields, closed_cfg, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
STREAM_PATH = BASE/'tnt-stream-resource-20261119/stream_resource.py'
STREAM = v.load('_tnt_combo_cleanup',STREAM_PATH)
CONTROL_PATH = BASE/'tnt-unicode-text-controls-20261119/unicode_text_controls.py'
CONTROL = v.load('_tnt_combo_dispatch',CONTROL_PATH)
REG = STREAM.REG
SOURCE = v.D/'recovered/pascal-fast-tnt-112/TntStdCtrls.pas'
SYSTEM = v.D/'reference/delphi7/Source/Rtl/Sys/System.pas'
RETAINED = {
    'unicode-ui-20261116': (
        ('TntControls.TntControl_GetText',0x8E2A68),
        ('TntClasses.TTntStrings.Create',0x8D56FC),
        ('TntStdCtrls.TntCombo_GetSelLength',0x8DDA98),
        ('TntStdCtrls.TntCombo_SetSelStart',0x8DD9FC),
        ('TntStdCtrls.TntCombo_SetSelLength',0x8DDAFC),
    ),
    'ui-unicode-20261116c': (
        ('TntControls.TntControl_SetStoredText',0x8E2A04),
        ('TntControls.TntControl_SetText',0x8E2BD8),
        ('TntStdCtrls.TntCombo_AutoSelect',0x8DDE6C),
    ),
    'fast-tnt-112': (('TntControls.GetWideCharFromWMCharMsg',0x8E2F78),),
    'fast-tnt-122': (('TntStdCtrls.TntCombo_GetSelStart',0x8DD960),),
    'unicode-ui-20261116b': (('TntControls.WideListControl_AddItem',0x8E4240),),
    'tnt-window-dispatch-20261119': (('TntControls.MakeWMCharMsgSafeForAnsi',0x8E2F2C),),
}
INPUTS = (Path(__file__).resolve(),STREAM_PATH,CONTROL_PATH,SOURCE,SYSTEM,
          *(BASE/directory/'proof.json' for directory in RETAINED),*STREAM.INPUTS,*CONTROL.INPUTS)
FRAMES = {
    0x8DE03C: ((0x1E,0x16E,0x172,0x184,0x18B),
               (0x53,0x14D,0x151,0x162,0x169)),
    0x8DE1D0: ((0x1F,0x16C,0x170,0x182,0x189),
               (0x46,0x14B,0x14F,0x160,0x167)),
}


def retained_methods(compiled,native,mapped,map_text,index):
    for directory,entries in RETAINED.items():
        rows = {row['va']:row for row in read(BASE/directory/'proof.json')['functions']}
        for symbol,va in entries:
            row = rows[va]
            ca, = mapped[1,symbol.casefold()]
            name = row.get('map_symbol',row.get('symbol')).casefold()
            aliases = {symbol.casefold()}
            if va==0x8D56FC:
                aliases.add('tntclasses.ttntstringlist.create')
            raw = v.image_bytes(native,va,row['size'])
            require(name in aliases and row['status']=='full_pascal_exact' and
                    v.sha(raw)==row['native_sha256'],'Retained TNT combo dependency differs: '+symbol)
            yield ca,va,dict(kind='Accepted named combo list or Unicode helper',
                             symbol=symbol,size=len(raw),native_sha256=v.sha(raw))

    cv,nv = v.s.class_identity(compiled,native,'TTntStringList')
    binding = v.scene.class_cell(compiled,cv-76,native,nv-76)
    require(binding and nv-76==0x8D462C,'TTntStringList class used by combo destruction differs')
    yield cv-76,nv-76,binding

    symbol = 'TntStdCtrls.TTntCustomComboBox.GetItems'
    source = SOURCE.read_text(encoding='latin1')
    ca, = mapped[1,symbol.casefold()]
    va = 0x8DE714
    require('function TTntCustomComboBox.GetItems: TTntStrings;' in source
            and 'Result := FItems;' in source,'GetItems Pascal field getter differs')
    upper = v.code_symbols(map_text,compiled,'TntStdCtrls',allow_methods=True)[ca]['upper_bound']
    code,_ = v.s.managed.bounded(compiled,ca,upper,None)
    raw = v.image_bytes(native,va,len(code))
    instructions = v.decode(code,ca)
    require(code==raw and len(instructions)==2 and instructions[0].bytes[:2]==b'\x8b\x80'
            and instructions[1].bytes==b'\xc3','GetItems must return the same receiver field')
    yield ca,va,dict(kind='Complete TTntCustomComboBox.FItems getter',
                     native_sha256=v.sha(raw),patches=v.prove_body(code,ca,compiled,raw,va,native,{}))


def rtl_concat(compiled,native,mapped,idr,index):
    source = SYSTEM.read_text(encoding='latin1')
    declarations = {
        'WStrCat': 'procedure _WStrCat(var Dest: WideString; const Source: WideString);',
        'WStrCat3': 'procedure _WStrCat3(var Dest: WideString; const Source1, Source2: WideString);',
    }
    ordered = ('system.@wstrlen','system.@wstrlen','system.@newwidestring',
               'system.move','system.move','system.wstrset')
    for name,va,length,compile_length in (('WStrCat',0x405D90,95,95),('WStrCat3',0x405DF0,104,100)):
        ca, = mapped[1,'system.@'+name.casefold()]
        require(declarations[name] in source and
                index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+length)],
                'WideString concatenation native bound or RTL declaration differs')
        records = []
        for pe,address,size in ((compiled,ca,compile_length),(native,va,length)):
            code = v.image_bytes(pe,address,size)
            ins = v.decode(code,address)
            closed_cfg(ins,address,address_fields(ins,address,pe))
            calls = [i.operands[0].imm for i in ins if i.mnemonic=='call' and i.bytes[0]==0xE8]
            expected = [next(iter((mapped[1,k] if pe is compiled else idr[k]))) for k in ordered]
            require(calls==expected and ins[-1].bytes==b'\xc3'
                    and len([i for i in ins if i.mnemonic=='call'])==len(expected),
                    'Delphi concatenation length, allocation, copy or destination commit differs')
            records.append(dict(address=address,size=size,sha256=v.sha(code),calls=calls))
        yield ca,va,dict(kind='Delphi WideString concatenation ABI, complete CFG and helper call sequence',
                         source=name,records=records)


def dispatch(compiled,native,mapped):
    cv,nv = v.s.class_identity(compiled,native,'TTntCustomComboBox')
    for method,slot,va in (('DestroyWnd',176,0x8DE4A8),('DoEditCharMsg',284,0x8DE5B8),
                           ('CopySelection',224,0x8DE7BC),('CNCommand',-17135,0x8DE748),
                           ('WMChar',258,0x8DE5F0)):
        ca, = mapped[1,('TntStdCtrls.TTntCustomComboBox.'+method).casefold()]
        evidence = []
        for pe,vm,start in ((compiled,cv,ca),(native,nv,va)):
            relocs = relocation_types(pe)
            if method in ('CNCommand','WMChar'):
                row = CONTROL.DMT.dmt(pe,vm,relocs)[slot]
                require(row['va']==start,'Combo message selector differs: '+method)
                evidence.append(row)
            else:
                require(relocs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==start,
                        'Combo virtual method differs: '+method)
                evidence.append(dict(va=start,cell=vm+slot))
        yield ca,va,dict(kind='TTntCustomComboBox virtual or dynamic method owner',selector=slot,evidence=evidence)


def child_calls(compiled,native,mapped):
    for parent,n_parent,length,offset,symbol,va in (
        ('TTntCustomComboBox.DestroyWnd',0x8DE4A8,122,0x43,'TntStdCtrls.TntCombo_BeforeInherited_DestroyWnd',0x8DD5DC),
        ('TTntCustomComboBox.CNCommand',0x8DE748,40,0x13,'TntStdCtrls.TntCombo_CNCommand',0x8DD8D4),
        ('TTntCustomComboBox.CopySelection',0x8DE7BC,35,0x1B,'TntStdCtrls.TntComboBox_CopySelection',0x8DDCE4),
        ('TTntCustomComboBox.WMChar',0x8DE5F0,57,0x21,'TntStdCtrls.TntCombo_AutoSearchKeyPress',0x8DE03C),
        ('TTntCustomComboBox.DoEditCharMsg',0x8DE5B8,53,0x2C,'TntStdCtrls.TntCombo_AutoCompleteKeyPress',0x8DE1D0),
        ('TntCombo_AutoCompleteKeyPress',0x8DE1D0,402,0xB9,'TntStdCtrls.TntCombo_DropDown_PreserveSelection',0x8DDC60),
        ('TntCombo_AutoSearchKeyPress',0x8DE03C,404,0x15C,'TntControls.SetWideCharForWMCharMsg',0x8E2FAC),
        ('TntCombo_AutoCompleteKeyPress',0x8DE1D0,402,0x15A,'TntControls.SetWideCharForWMCharMsg',0x8E2FAC),
    ):
        c_parent, = mapped[1,('TntStdCtrls.'+parent).casefold()]
        ca, = mapped[1,symbol.casefold()]
        for pe,at,target in ((compiled,c_parent,ca),(native,n_parent,va)):
            ins = v.decode(v.image_bytes(pe,at,length),at)
            call, = (i for i in ins if i.address==at+offset)
            require(call.mnemonic=='call' and call.operands[0].imm==target,
                    'Unicode combo helper call differs: '+symbol)
        yield ca,va,dict(kind='Directly called by checked combo source owner',parent=parent,operand=offset+1)


def cleanup_graph(pe,at,size,shapes,handler):
    code,fields = REG.code_fields(pe,at,size)
    relocs = relocation_types(pe)
    frames = []
    fs = set()
    for register,unlink,resume,target,continuation in shapes:
        require(code[register-4:register]==bytes.fromhex('33c05568')
                and code[register+4:register+10]==bytes.fromhex('64ff30648920')
                and code[unlink-5:unlink+4]==bytes.fromhex('33c05a595964891068')
                and relocs.get(at+register)==relocs.get(at+resume)==3,
                'Combo Delphi FS registration or unlink differs')
        require(fields[register].target==at+target and fields[resume].target==at+continuation
                and code[target-1:target+1]==b'\xc3\xe9' and code[target+5]==0xEB
                and fields[target+1].target==handler and fields[target+6].target==at+resume+4
                and continuation==target+7,'Combo finally thunk or continuation differs')
        fs.update((register+4,register+7,unlink))
        frames.append(dict(registration=at+register-4,unlink=at+unlink,
                           cleanup=at+resume+4,handler=at+target,continuation=at+continuation))
    decoded = v.decode(code,at)
    actual = {i.address-at for i in decoded if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}
    require(actual==fs and code[-3:]==b'\xc2\x08\x00',
            'Combo keyboard must restore both FS frames and pop both stack arguments')
    require(frames[0]['registration']<frames[1]['registration']<frames[1]['unlink']<
            frames[1]['continuation']<frames[0]['unlink'],'Combo nested finally order differs')
    return code,dict(end=at+len(code),frames=frames,instruction_sizes=[i.size for i in decoded],stack_arguments=8)


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size = item['va'],item['size']
    if va not in FRAMES:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and va+size==item['native_bound']
            and ca+size<=bounds[ca]['upper_bound']
            and not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items()
                        if int(k)!=va for c in r['chunks']),'Nested combo cleanup crosses another owner')
    handler, = mapped[1,'system.@handlefinally']
    code,graph = cleanup_graph(compiled,ca,size,FRAMES[va],handler)
    raw,native_graph = cleanup_graph(native,va,size,FRAMES[va],STREAM.KERNEL)
    patches = v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(STREAM.KERNEL,))
    indexed=sum(c['end']-c['start'] for c in chunks)
    symbol=item['symbol']
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Combo keyboard replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from dispatch(compiled,native,mapped)
    yield from child_calls(compiled,native,mapped)
    yield from retained_methods(compiled,native,mapped,map_text,index)
    yield from rtl_concat(compiled,native,mapped,idr,index)
    yield next(CONTROL.FILE.scalar_bindings(compiled,native,mapped))
