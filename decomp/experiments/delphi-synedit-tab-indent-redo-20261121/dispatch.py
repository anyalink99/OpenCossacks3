"""Replay the compiler's command selection for four Delphi command identifiers."""
import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX
from address_link import image_bytes, relocation_types

MASK = 0xffffffff
MIN = 0x80000000


def select(image, start, upper, command):
    disassemble = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    disassemble.detail = True
    raw = image_bytes(image,start,upper-start)
    reloc = relocation_types(image)
    value = command
    flags = (False, False, False, False)
    pc = start + 0x46
    trace = []
    if raw[0x43:0x46] != b'\x0f\xb7\xc3' or raw[0x1a:0x1c] != b'\x8b\xda':
        raise ValueError('Different Delphi command parameter ABI')
    def test(op):
        zf, cf, sf, of = flags
        return {'je': zf, 'jne': not zf, 'ja': not cf and not zf, 'jb': cf, 'jae': not cf,
                'jbe': cf or zf, 'jg': not zf and sf == of, 'jge': sf == of,
                'jl': sf != of, 'jle': zf or sf != of}[op]
    for step in range(100):
        if not start <= pc < upper:
            raise ValueError('Command selection escaped dispatcher')
        i = next(disassemble.disasm(raw[pc-start:],pc,count=1))
        after = pc+i.size
        mnemonic, ops = i.mnemonic, i.operands
        if (mnemonic in ('cmp','add','sub') and len(ops)==2 and ops[0].type==X86_OP_REG
                and ops[0].reg==X86_REG_EAX and ops[1].type==X86_OP_IMM):
            src = ops[1].imm & MASK
            a = value
            subtract = mnemonic != 'add'
            res = (a-src if subtract else a+src) & MASK
            overflow = bool(((a^src) if subtract else (~(a^src)&MASK)) & (a^res) & MIN)
            carry = a<src if subtract else a+src>MASK
            flags = not res, carry, bool(res&MIN), overflow
            if mnemonic != 'cmp':
                value = res
            trace.append((pc-start,mnemonic,src,value,after-start))
        elif mnemonic in ('dec','inc') and len(ops)==1 and ops[0].type==X86_OP_REG and ops[0].reg==X86_REG_EAX:
            before = value
            value = (value+(-1 if mnemonic=='dec' else 1)) & MASK
            flags = not value,flags[1],bool(value&MIN),before==(MIN if mnemonic=='dec' else MIN-1)
            trace.append((pc-start,mnemonic,0,value,after-start))
        elif i.group(capstone.CS_GRP_JUMP) and len(ops)==1 and ops[0].type==X86_OP_IMM:
            taken = mnemonic=='jmp' or test(mnemonic)
            if taken:
                after = ops[0].imm & MASK
            trace.append((pc-start,mnemonic,ops[0].imm-start,value,after-start))
        elif mnemonic=='jmp' and len(ops)==1 and ops[0].type==X86_OP_MEM:
            t=ops[0].mem
            if t.base or t.index!=X86_REG_EAX or t.scale!=4 or t.segment or ops[0].size!=4:
                raise ValueError('Unknown indexed command dispatch')
            cell=(t.disp&MASK)+4*value
            if reloc.get(pc+i.disp_offset)!=3 or reloc.get(cell)!=3 or not start<=cell<=upper-4:
                raise ValueError('Unowned command dispatch cell')
            after=int.from_bytes(raw[cell-start:cell-start+4],'little')
            trace.append((pc-start,mnemonic,cell-start,value,after-start))
        else:
            return pc,trace,i
        pc=after
    raise ValueError('Cyclic command dispatch')
