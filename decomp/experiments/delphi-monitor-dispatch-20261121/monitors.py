"""Full graphs for MultiMon wrappers with independently typed stdcall targets."""
from collections import deque
import re

import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_EBP

from address_link import address_fields, closed_cfg, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS
from runtime_slots import call, slot


# Table order follows TMultiMonApi, which differs from code order.
WRAPPERS = {
    0x439880: ('_GetSystemMetrics','GetSystemMetrics',108,4,9,30),
    0x439998: ('xMonitorFromWindow','MonitorFromWindow',122,8,16,37),
    0x439908: ('xMonitorFromRect','MonitorFromRect',118,8,14,35),
    0x439A30: ('xMonitorFromPoint','MonitorFromPoint',121,12,11,32),
    0x439AC8: ('xGetMonitorInfo','GetMonitorInfo',180,8,17,38),
    0x439B9C: ('xGetMonitorInfoA','GetMonitorInfoA',180,8,17,38),
    0x439C70: ('xGetMonitorInfoW','GetMonitorInfoW',180,8,17,38),
    0x439D44: ('xEnumDisplayMonitors','EnumDisplayMonitors',275,16,17,38),
}
LOADER = 0x439798


def bounded(require, image, start, upper, pointers, pop, callback):
    require(0 < upper-start <= 4096, 'Invalid complete monitor MAP extent')
    data=image_bytes(image,start,upper-start)
    relocs=relocation_types(image)
    decoder=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32)
    decoder.detail=True
    pending=deque([start])
    visited={}
    edges=set()
    calls=set()
    while pending:
        at=pending.popleft()
        if at in visited:
            continue
        require(start<=at<upper, 'Monitor control flow crosses its MAP boundary')
        ins=next(decoder.disasm(data[at-start:],at,count=1),None)
        require(ins is not None and ins.address+ins.size<=upper, 'Invalid monitor instruction boundary')
        record_copy=(ins.mnemonic,bytes(ins.bytes)) in (
            ('movsd',bytes.fromhex('a5')), ('rep movsd',bytes.fromhex('f3a5')))
        require((record_copy or ins.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS)
                and (record_copy or all(op.type!=X86_OP_MEM or op.mem.segment==0 for op in ins.operands)),
                'Unexpected monitor instruction '+ins.mnemonic+' '+ins.op_str)
        visited[at]=ins
        after=at+ins.size
        off=at-start
        if ins.group(cs.CS_GRP_RET):
            require(bytes(ins.bytes)==bytes((0xC2,pop,0)), 'Different typed stdcall cleanup')
            edges.add((off,pop,'stdcall_return'))
            continue
        branch,invoke=ins.group(cs.CS_GRP_JUMP),ins.group(cs.CS_GRP_CALL)
        if branch or invoke:
            op,=ins.operands
            if op.type==X86_OP_IMM:
                target=op.imm&0xffffffff
                if start<=target<upper:
                    pending.append(target)
                    edges.add((off,target-start,'internal_call' if invoke else 'branch'))
                else:
                    require(invoke,'Unowned external monitor branch')
                    edges.add((off,-1,'external_direct_call'))
            else:
                require(invoke and op.type==X86_OP_MEM and op.size==4, 'Unowned monitor indirect branch')
                if op.mem.base==0 and op.mem.index==0:
                    require(bytes(ins.bytes[:2])==bytes.fromhex('ff15') and relocs.get(at+2)==3
                            and op.mem.disp in pointers, 'Unowned dynamic Win32 API pointer')
                    pop_args,name=pointers[op.mem.disp]
                    calls.add((off,pop_args,name))
                    edges.add((off,pop_args,'typed_pointer_call'))
                else:
                    require(callback and op.mem.base==X86_REG_EBP and op.mem.index==0 and
                            op.mem.disp==0x10 and bytes(ins.bytes)==bytes.fromhex('ff5510'),
                            'Different supplied TMonitorEnumProc argument')
                    calls.add((off,16,'TMonitorEnumProc'))
                    edges.add((off,16,'typed_callback_argument'))
        if ins.mnemonic!='jmp':
            pending.append(after)
            edges.add((off,after-start,'fallthrough'))
    instructions=[]
    cursor=start
    for at,ins in sorted(visited.items()):
        require(cursor==at,'Different complete instruction coverage in monitor wrapper')
        instructions.append(ins)
        cursor+=ins.size
    fields=address_fields(instructions,start,image)
    closed_cfg(instructions,start,fields)
    return data[:cursor-start],dict(pointers=sorted(calls),edges=sorted(edges),
                                     instructions=[[i.address-start,i.size] for i in instructions]),instructions,fields


def contract(v, helper, c, n, entries, mapped, index, source, inventory):
    require=helper.require
    saved=v.load('_stock_multimon_initializer',v.D/'experiments/official-vcl-142/multimon_state.py')
    names={r['symbol']:r['address'] for r in entries if mapped[r['segment'],r['symbol'].casefold()]=={r['address']}}
    _,witnesses=saved.pin(c,n,names,index,v.s,entries,source,inventory)
    pairs={}
    targets=[{},{}]
    loader_c,=mapped[1,'multimon.initanapi']
    init_c,=mapped[2,'multimon.initapis']
    avail_c,=mapped[2,'multimon.mmavailable']
    readings=[]
    constants={}
    def offer(a,b,witness):
        require((a,b) not in pairs or pairs[a,b]==witness,'Different monitor address identity')
        pairs[a,b]=witness
    for ordinal,(va,(name,variable,size,pop,guard,calloff)) in enumerate(WRAPPERS.items()):
        label='multimon.'+name.lower()
        ca,=mapped[1,label]
        variable_type=re.search(r'\b'+variable+r':\s*(T\w+);',source)
        require(bool(variable_type) and re.search(r'\bfunction\s+'+re.escape(name)+r'\s*\(.*?\)\s*:\s*\w+;\s*stdcall;',
                                                source,re.I|re.S), 'Different stdcall Pascal monitor declaration')
        rec,=[q for q in witnesses if q.get('symbol')=='MultiMon.'+variable]
        for i,key in enumerate(('compiled_va','native_va')):
            targets[i][rec[key]]=(pop,variable)
        offer(rec['compiled_va'],rec['native_va'],rec)
        units=[]
        calls=[]
        for im,start,loader in ((c,ca,loader_c),(n,va,LOADER)):
            state=slot(im,start+guard)
            require(image_bytes(im,start+guard-2,2)==bytes.fromhex('803d')
                    and image_bytes(im,start+guard+4,1)==b'\0'
                    and call(im,start+calloff-1)==loader,
                    'Different typed per-API initialization guard and cache loader')
            units.append(state-ordinal)
            calls.append(start+calloff)
        require(re.search(r'InitApis\[mm'+variable+r'\]',source) and
                re.search(r'@'+variable+r"\s*:=\s*InitAnApi\(mm"+variable+r",\s*@"+variable,source),
                'Different source declaration of lazy monitor API lookup')
        readings.append(dict(symbol=label,ordinal=ordinal,origins=units,guard=guard,calls=calls,pop=pop))
        if variable.startswith('GetMonitorInfo'):
            display=[]
            for im,start in ((c,ca),(n,va)):
                literal=slot(im,start+154)
                require(image_bytes(im,literal,8)==bytes.fromhex('444953504c415900')
                        and image_bytes(im,start+153,1)==bytes.fromhex('68')
                        and not any(literal<=x<literal+8 for x in relocation_types(im)),
                        'Different scoped MonitorInfo DISPLAY literal')
                display.append(literal)
            require("szDevice, 'DISPLAY'" in source,'Different Pascal display fallback literal')
            offer(*display,dict(kind='paired_MultiMon_PChar_display_literal',width=8,value='DISPLAY'))

        constants[va]=dict(kind='named_typed_monitor_callback_from_unit_initializer', symbol=label,
                            assignment=variable, ordinal=ordinal, parameter_type=variable_type[1], pop=pop)
        record=witnesses[-1]
        require(any(q['callback']==name and q['target']==va for q in record['native_callback_identities']),
                'Different independently registered monitor fallback owner')
    bases={(q['origins'][0],q['origins'][1]) for q in readings}
    (a,b),=bases
    require(a==init_c and b==0x8FFDD8, 'Different Boolean initialization flag array')
    for image,root,availability in ((c,a,avail_c),(n,b,b+8)):
        loader=loader_c if image is c else LOADER
        require(slot(image,loader+44)==slot(image,loader+164)==root
                and image_bytes(image,loader+42,2)==bytes.fromhex('80b8')
                and image_bytes(image,loader+162,2)==bytes.fromhex('c680')
                and image_bytes(image,loader+168,1)==b'\x01',
                'Different indexed monitor initialization flag read and write')
        require(all(slot(image,loader+k)==availability for k in (66,98,153)) and availability==root+8,
                'Different adjacent Boolean availability state and writes')
        sec=image.get_section_by_rva(root-image.OPTIONAL_HEADER.ImageBase)
        off=root-image.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
        require(sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                and 0<=off<=sec.Misc_VirtualSize-9,'Different monitor flag storage extent')
    offer(a,b,dict(kind='typed_monitor_API_Boolean_array',width=8,consumers=readings,reader=44,writer=164))
    for q in readings[1:]:
        i=q['ordinal']
        offer(a+i,b+i,dict(kind='typed_monitor_init_flag',ordinal=i,owner=q['symbol'],width=1))
    offer(avail_c,b+8,dict(kind='typed_monitor_availability_flag',operator_offsets=[66,98,153],width=1))
    for rec in witnesses:
        if rec.get('symbol')=='MultiMon.User32Dll':
            offer(rec['compiled_va'],rec['native_va'],rec)
    constants[LOADER]=dict(kind='retained_unit_initializer_calls_to_one_typed_loader',
                           symbol='MultiMon.InitAnApi',consumers=readings)
    offer(loader_c,LOADER,constants[LOADER])
    return pairs,targets,constants
