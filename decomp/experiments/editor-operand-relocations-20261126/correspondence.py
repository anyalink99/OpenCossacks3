"""Check relocation declarations against matching instructions in two independently linked executables."""
from bisect import bisect_left
from collections import deque
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

import capstone as cs
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_REG_INVALID
import pefile


def require(ok, message):
    if not ok:
        raise ValueError(message)


class Image:
    def __init__(self, path):
        self.blob = path.read_bytes()
        pe = pefile.PE(data=self.blob, fast_load=True)
        self.base = pe.OPTIONAL_HEADER.ImageBase
        self.sections = []
        for section in pe.sections:
            name = section.Name.rstrip(b'\0').decode('ascii')
            va = self.base + section.VirtualAddress
            self.sections.append((va,va+max(section.Misc_VirtualSize,section.SizeOfRawData),name))
            if name == 'CODE':
                self.code_va = va
                self.code_end = va+section.SizeOfRawData
                self.delta = section.PointerToRawData-va
        directory = pe.OPTIONAL_HEADER.DATA_DIRECTORY[5]
        start = pe.get_offset_from_rva(directory.VirtualAddress)
        self.relocation_delta = self.base + directory.VirtualAddress - start
        end = start+directory.Size
        self.fixups = {}
        while start < end:
            page, size = struct.unpack_from('<II',self.blob,start)
            require(page%4096==0 and size>=8 and size%4==0 and start+size<=end,'Invalid relocation block')
            for offset in range(start+8,start+size,2):
                word, = struct.unpack_from('<H',self.blob,offset)
                if word:
                    site = self.base + page + (word&4095)
                    require(word>>12 == 3 and site not in self.fixups,'Unexpected relocation type or duplicate site')
                    self.fixups[site] = offset
            start += size

    def code(self, va, size):
        require(self.code_va<=va and va+size<=self.code_end,'Procedure outside CODE')
        return self.blob[va+self.delta:va+self.delta+size]

    def section(self, address):
        return next((name for lo,hi,name in self.sections if lo<=address<hi),None)


def trace(insns):
    index = {ins.address:ins for ins in insns}
    todo = [insns[0].address]
    seen = set()
    while todo:
        pc = todo.pop()
        while pc in index and pc not in seen:
            ins = index[pc]
            seen.add(pc)
            if ins.group(cs.CS_GRP_RET) or ins.mnemonic in ('int3','ud2','hlt','iret','iretd'):
                break
            if ins.group(cs.CS_GRP_JUMP):
                if ins.operands and ins.operands[0].type==X86_OP_IMM:
                    target=ins.operands[0].imm & 0xffffffff
                    if target in index:
                        todo.append(target)
                if ins.mnemonic in ('jmp','ljmp'):
                    break
            pc += ins.size
    return seen


def operand(ins, relative):
    if relative==ins.disp_offset and ins.disp_size==4:
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.base==X86_REG_INVALID and op.mem.segment==X86_REG_INVALID:
                return 'memory'
    if relative==ins.imm_offset and ins.imm_size==4 and ins.mnemonic in ('mov','push'):
        if ins.operands and ins.operands[-1].type==X86_OP_IMM:
            return 'address'
    return None


def compare(game, editor, g, e, size, decoder):
    # Game relocation records are deliberately not used to identify fields.
    raw=game.code(g,size);other=editor.code(e,size)
    left=list(decoder.disasm(raw,g));right=list(decoder.disasm(other,e))
    if not left or not right or len(left)!=len(right) or left[-1].address+left[-1].size!=g+size or right[-1].address+right[-1].size!=e+size:
        return None
    live=trace(left); live_editor=trace(right)
    if {a-g for a in live}!={a-e for a in live_editor}:
        return None
    fields=[]
    for a,b in zip(left,right):
        if (a.id,a.size,a.address-g)!=(b.id,b.size,b.address-e):
            return None
        x=bytearray(a.bytes); y=b.bytes
        # PC-relative near calls and tail branches are placed independently by each linker.
        if a.size==5 and x[0] in (0xe8,0xe9) and x[0]==y[0] and a.operands[0].type==b.operands[0].type==X86_OP_IMM:
            ga=a.operands[0].imm&0xffffffff;ea=b.operands[0].imm&0xffffffff
            if game.section(ga)!='CODE' or editor.section(ea)!='CODE':
                return None
            if g<=ga<g+size or e<=ea<e+size:
                if ga-g!=ea-e:return None
            x[1:5]=y[1:5]
        for off in {b.imm_offset,b.disp_offset} - {0}:
            if b.address+off not in editor.fixups or off+4>b.size:
                continue
            kind=operand(a,off)
            if kind is None or operand(b,off)!=kind:
                continue
            gv=int.from_bytes(x[off:off+4],'little');ev=int.from_bytes(y[off:off+4],'little')
            section=game.section(gv)
            if section is None or section!=editor.section(ev):
                continue
            x[off:off+4]=y[off:off+4]
            if a.address in live and b.address in live_editor and gv!=ev:
                fields.append([a.address-g,off,kind,section])
        if x!=y:
            return None
    return fields


def decoder():
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32)
    md.detail=True
    return md
