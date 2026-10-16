"""Small evidence-derived Delphi ABI patterns; never guesses original types."""
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM


def observations(instructions):
    return {'ret_stack_bytes':sorted({int(i.operands[0].imm) if i.operands else 0
                                     for i in instructions if i.mnemonic=='ret'}),
            'frame_stack_offsets':sorted({op.mem.disp for i in instructions for op in i.operands
                                         if op.type==X86_OP_MEM and i.reg_name(op.mem.base)=='ebp'}),
            'signed_division':any(i.mnemonic=='idiv' for i in instructions),
            'x87_instructions':[i.mnemonic for i in instructions if i.mnemonic.startswith('f') or i.mnemonic=='wait'],
            'indirect_calls':[{'address':i.address,'operand':i.op_str,'target_set':'unresolved'}
                              for i in instructions if i.mnemonic=='call' and i.operands and i.operands[0].type!=X86_OP_IMM],
            'claim':'Observed instructions only; original prototype and parent-frame identity unproved'}


def frame_bit_test(instructions):
    """Explicit stack-passed frame pointer, negative byte offset, Boolean AL.

    PChar indexing supports negative offsets in DCC32; bounded array indexing
    would reject negative constants even with range checks disabled. Full body
    compile/proof is still mandatory. No claim that this was an original cdecl
    function rather than a nested routine's hidden static link.
    """
    if len(instructions)!=7:
        return None
    if [bytes(i.bytes) for i in instructions[:3]]!=[b'\x55',b'\x8b\xec',b'\x8b\x45\x08']:
        return None
    if bytes(instructions[4].bytes)!=b'\x0f\x95\xc0' or bytes(instructions[5].bytes)!=b'\x5d' or bytes(instructions[6].bytes)!=b'\xc3':
        return None
    ins=instructions[3]
    if ins.mnemonic!='test' or len(ins.operands)!=2:
        return None
    mem,imm=ins.operands
    if (mem.type!=X86_OP_MEM or mem.size!=1 or ins.reg_name(mem.mem.base)!='eax'
            or mem.mem.index or mem.mem.segment or not -4096<=mem.mem.disp<0
            or imm.type!=X86_OP_IMM or not 0<imm.imm<=255):
        return None
    return {'kind':'frame_bit_test','declaration':'function {name}(Frame: PChar): Boolean; cdecl;',
            'body':'Result := (Ord(Frame[%d]) and $%X) <> 0;'%(mem.mem.disp,imm.imm),
            'abi':'Explicit stack frame-pointer wrapper; original prototype not established'}
