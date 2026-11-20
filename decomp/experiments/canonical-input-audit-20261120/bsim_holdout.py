"""Blinded BSim holdout with disjoint images and address-only duplicates removed."""
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'recovery-optimization-pilots-20261120'))
from bsim_trial import archive, main
from capstone import CS_GRP_CALL, CS_GRP_JUMP
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
from address_link import image_contains, relocation_types


def normalize(pe,address,raw,instructions):
    content = bytearray(raw)
    relocs = relocation_types(pe)
    for ins in instructions:
        relative = ins.group(CS_GRP_CALL) or ins.group(CS_GRP_JUMP)
        for op in ins.operands:
            if op.type==X86_OP_IMM and ins.imm_size:
                offset, width = ins.imm_offset, ins.imm_size
                target = op.imm & 0xffffffff
                pointer = relative or image_contains(pe,target)
            elif op.type==X86_OP_MEM and ins.disp_size:
                offset, width = ins.disp_offset, ins.disp_size
                pointer = not op.mem.base and image_contains(pe,op.mem.disp & 0xffffffff)
            else:
                continue
            at = ins.address+offset
            if pointer or relocs.get(at)==3:
                index = at-address
                content[index:index+width] = b'\0'*width
    return bytes(content)


if __name__ == '__main__':
    old = archive.read(HERE.parent/'recovery-optimization-pilots-20261120/bsim.json')
    candidates = (265,300,302,412,460,25,27,174,4,5,400,1,2,55,110,162,205,242,278,333,372,402,445,488)
    main(Path(sys.argv[1]).resolve(),candidates,normalize=normalize,excluded=old['archive_images'],minimum=12)
