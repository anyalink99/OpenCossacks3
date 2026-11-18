"""Prove the retained StripHotkey ABI across its two known register allocations."""
from capstone import CS_GRP_CALL, CS_GRP_JUMP
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from address_link import decode


def normalize(code, va, native, bindings, relocations):
    assert len(code)==(150 if native else 148)
    instructions=list(decode(code,va))
    if native:
        saved=instructions[2]
        restored=instructions[-4]
        assert saved.address==va+2 and bytes(saved.bytes)==b'\x57'
        assert restored.address==va+0x92 and bytes(restored.bytes)==b'\x5f'
        instructions=[i for i in instructions if i.address not in (saved.address,restored.address)]
    assert [i.mnemonic for i in instructions[:2]]==['push','push']
    assert [bytes(i.bytes) for i in instructions[:2]]==[b'\x53',b'\x56']
    assert [bytes(i.bytes) for i in instructions[-3:]]==[b'\x5e',b'\x5b',b'\xc3']
    ordinal={ins.address:i for i,ins in enumerate(instructions)}
    result=[]
    index_register='edi' if native else 'ebx'
    index_begin,index_end=(0x10,0x90) if native else (0x0f,0x8f)
    char_register='bl' if native else 'al'
    char_definitions=(0x19,0x32) if native else (0x18,0x32)
    set_base='eax' if native else 'edx'
    set_index='edx' if native else 'ecx'
    base_sites=(0x1d,0x2a) if native else (0x1c,0x2a)
    char_lane='ebx' if native else 'eax'

    for ins in instructions:
        offset=ins.address-va

        def reg(register):
            name=ins.reg_name(register)
            if name==index_register and index_begin<=offset<=index_end:
                return 'string_index'
            if name==char_register and offset in char_definitions:
                return 'current_byte'
            if name==char_lane and offset==0x22:
                return 'current_byte_lane'
            if name==set_base and offset in base_sites:
                return 'lead_byte_set'
            if name==set_index and offset in (0x22,0x24,0x2a):
                return 'lead_byte_index'
            return name

        args=[]
        for op in ins.operands:
            if op.type==X86_OP_REG:
                args.append(['reg',op.size,reg(op.reg)])
            elif op.type==X86_OP_MEM:
                mem=op.mem
                if not (mem.base or mem.index or mem.segment):
                    assert relocations.get(ins.address+ins.disp_offset)==3
                    target=mem.disp&0xffffffff
                    if not native:
                        target=bindings[target]
                    assert target in (0x8FCD8C,0x8FCDE0)
                    args.append(['locale_cell',op.size,target])
                else:
                    args.append(['mem',op.size,reg(mem.segment),reg(mem.base),reg(mem.index),mem.scale,mem.disp])
            elif op.type==X86_OP_IMM:
                if ins.group(CS_GRP_JUMP):
                    args.append(['branch',ordinal[op.imm]])
                elif ins.group(CS_GRP_CALL):
                    target=op.imm if native else bindings[op.imm]
                    assert target in (0x405454,0x4056C0,0x405960)
                    args.append(['call',target])
                else:
                    args.append(['immediate',op.size,op.imm])
            else:
                raise ValueError(f'Unmodeled StripHotkey operand at {ins.address:#x}')
        result.append([ins.mnemonic,args])
    return result


def verify(native_code,native_va,compiled_code,compiled_va,bindings,native_reloc,compiled_reloc):
    old=normalize(native_code,native_va,True,{},native_reloc)
    new=normalize(compiled_code,compiled_va,False,bindings,compiled_reloc)
    assert len(old)==len(new)
    for i,(expected,observed) in enumerate(zip(old,new)):
        assert observed==expected,(i,expected,observed)
    # The value lane's high bytes are removed before the lead byte bit test.
    assert ['and',[['reg',4,'lead_byte_index'],['immediate',4,255]]] in new
    return dict(convention='EAX const ANSI string; EDX caller-owned ANSI result slot',
                complete_normalized_trace=new,native_size=150,compiled_size=148,
                native_preserved_index='EDI',compiled_preserved_index='EBX',
                native_byte='BL',compiled_byte='AL',source_credit=0)
