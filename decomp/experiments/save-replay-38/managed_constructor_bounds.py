"""Strict complete D7 player constructor with one managed finally frame.

Own allocation guard, ClassCreate/AfterConstruction, every FS access, the single
registered cleanup and complete return suffix are checked. Ordinary/nested
nonconstructor bodies are outside this profile. Original checkers are unchanged.
"""
import struct,capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,relocation_types
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS

PROFILE='d7-player-managed-constructor-finally-bounds-v1'

def bounded(pe,start,upper,runtime,frames,constructor_helpers=None):
    if frames!=1 or constructor_helpers is None or len(constructor_helpers)!=2:raise LinkFailure('managed_ctor_exact_scope')
    if not start<upper<=start+8192:raise LinkFailure('map_finally_upper_invalid')
    raw=image_bytes(pe,start,upper-start)
    if raw[:3]!=bytes.fromhex('558bec'):raise LinkFailure('map_finally_prologue_missing')
    signature=bytes.fromhex('33c05568');first=raw.find(signature,3,80)
    if first<0:raise LinkFailure('map_finally_outer_registration_missing')
    handler=struct.unpack_from('<I',raw,first+4)[0]
    if not start<handler<upper-7:raise LinkFailure('map_finally_outer_handler_bound')
    # The registered outer thunk's short jump is followed only by this explicit
    # compiler epilogue grammar. Padding and the next MAP symbol are excluded.
    continuation=handler+7;epilogue=[]
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);decoder.detail=True
    constructor_fs=set()
    if constructor_helpers is not None:
        create,after=constructor_helpers
        if raw[:15]!=bytes.fromhex('558bec6a0053565784d2740883c4f0') or raw[15]!=0xe8:
            raise LinkFailure('managed_ctor_allocation_guard')
        if start+20+struct.unpack_from('<i',raw,16)[0]!=create:
            raise LinkFailure('managed_ctor_create_identity')
        tail=raw[continuation-start:continuation-start+29]
        if len(tail)!=29 or tail[:7]!=bytes.fromhex('8bc784db740fe8') or tail[11:]!=bytes.fromhex('648f050000000083c40c8bc75f5e5b595dc3'):
            raise LinkFailure('managed_ctor_unlink_grammar')
        if continuation+11+struct.unpack_from('<i',tail,7)[0]!=after:
            raise LinkFailure('managed_ctor_after_identity')
        epilogue=list(decoder.disasm(tail,continuation));constructor_fs.add(continuation+11)
    if not epilogue or epilogue[-1].mnemonic!='ret' or epilogue[-2].bytes!=b'\x5d':
        raise LinkFailure('map_finally_epilogue_return_missing')
    end=epilogue[-1].address+epilogue[-1].size
    code=raw[:end-start];instructions=decode(code,start);rows={i.address:i for i in instructions}
    relocs=relocation_types(pe);owned=[];expected_fs=set(constructor_fs);offset=0
    while True:
        at=code.find(signature,offset)
        if at<0:break
        offset=at+1;registration=start+at
        if registration not in rows or code[at+8:at+14]!=bytes.fromhex('64ff30648920') or relocs.get(registration+4)!=3:
            raise LinkFailure('map_finally_registration_encoding')
        h=struct.unpack_from('<I',code,at+4)[0];j=rows.get(h);back=rows.get(h+5)
        if not j or not back or j.mnemonic!='jmp' or j.size!=5 or len(j.operands)!=1 or j.operands[0].type!=X86_OP_IMM or j.operands[0].imm!=runtime:
            raise LinkFailure('map_finally_runtime_thunk')
        if back.mnemonic!='jmp' or back.size!=2 or back.operands[0].type!=X86_OP_IMM:
            raise LinkFailure('map_finally_cleanup_backjump')
        cont=h+7;unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',cont)
        positions=[n for n in range(len(code))if code.startswith(unlink,n)]
        if len(positions)!=1:raise LinkFailure('map_finally_unlink_not_unique')
        un=start+positions[0];cleanup=un+len(unlink)
        if un not in rows or relocs.get(un+9)!=3 or not registration<un<cleanup<h<cont<=end:
            raise LinkFailure('map_finally_frame_order_or_relocation')
        if back.operands[0].imm!=cleanup or rows.get(h-1) is None or rows[h-1].bytes!=b'\xc3':
            raise LinkFailure('map_finally_cleanup_end')
        expected_fs.update([registration+8,registration+11,un+5])
        owned.append({'registration':registration,'unlink':un,'cleanup':cleanup,'handler':h,'continuation':cont})
    if len(owned)!=frames or owned[0]['handler']!=handler:
        raise LinkFailure('map_finally_frame_count')
    for i,a in enumerate(owned):
        for b in owned[i+1:]:
            if not (a['registration']<b['registration']<b['continuation']<=a['unlink'] or a['continuation']<=b['registration']):
                raise LinkFailure('map_finally_crossed_frames')
    actual_fs=set()
    for ins in instructions:
        string_copy=(ins.mnemonic,bytes(ins.bytes))in[('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5')]
        if ins.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not string_copy:raise LinkFailure('map_finally_opcode')
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                if string_copy:continue
                if op.mem.segment!=X86_REG_FS:raise LinkFailure('map_finally_foreign_segment')
                actual_fs.add(ins.address)
    if actual_fs!=expected_fs:raise LinkFailure('map_finally_unowned_fs_access')
    closed_cfg(instructions,start,address_fields(instructions,start,pe),[runtime])
    return code,{'profile':PROFILE,'constructor_helpers':constructor_helpers,'frames':owned,'end':end,'upper_bound':upper,'fs_instructions':sorted(actual_fs)}


def replay(code,at,compiled,va,proof,native,allow_changes=False):
    from address_link import replay_link,sha
    if proof.get('cfg_profile')!=PROFILE:raise LinkFailure('managed_ctor_profile')
    if proof['native_va']!=va or proof['compiled_va']!=at or len(code)!=proof['size']:
        raise LinkFailure('managed_ctor_placement')
    required={'System.@ClassCreate','System.@AfterConstruction','System.@HandleFinally'}
    spans=proof['constructor_runtime_spans']
    if len(spans)!=3 or {s['symbol']for s in spans}!=required:
        raise LinkFailure('managed_ctor_runtime_pins')
    for s in spans:
        if sha(image_bytes(native,s['native_va'],s['size']))!=s['native_sha256']:
            raise LinkFailure('managed_ctor_runtime_changed')
    cr={s['symbol']:s['compiled_va']for s in spans};nr={s['symbol']:s['native_va']for s in spans}
    def check(pe,start,runtimes):
        return bounded(pe,start,start+len(code),runtimes['System.@HandleFinally'],1,
          (runtimes['System.@ClassCreate'],runtimes['System.@AfterConstruction']))
    found,_=check(compiled,at,cr)
    if found!=code:raise LinkFailure('managed_ctor_trailing_code')
    linked=replay_link(code,at,compiled,va,proof,allow_changes)
    found,_=check(native,va,nr)
    if found!=image_bytes(native,va,len(code)):raise LinkFailure('managed_ctor_native_trailing_code')
    # Rebound code is checked in a copy of the actual PE, preserving relocation
    # ownership. The baseline native allocation/lifetime envelope cannot change.
    from address_link import load_pe
    data=bytearray(native.__data__);off=native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)
    data[off:off+len(linked)]=linked;edited=load_pe(bytes(data));check(edited,va,nr)
    return linked
