"""Validate read/write pairs through Delphi register Self on the two authenticated images."""
import recovery_scan_engine as engine
from recovery_scan_strategies import destructor


def self_accesses(image, at, end, offset, width):
    # Only the first straight-line path. A conditional fallthrough retains its
    # register values. Stop at alternate-entry joins, calls or indirect branches.
    code=engine.decode(engine.image_bytes(image,at,end-at),at)
    x=engine.capstone.x86
    labels={i.operands[0].imm for i in code if i.group(engine.capstone.CS_GRP_JUMP)
            and i.operands and i.operands[0].type==x.X86_OP_IMM}
    live={x.X86_REG_EAX}
    found=[]
    for i in code:
        if i.address!=at and i.address in labels: break
        if i.group(engine.capstone.CS_GRP_CALL) or i.mnemonic in ('jmp','ret'): break
        for op in i.operands:
            if (op.type==x.X86_OP_MEM and op.mem.base in live and not op.mem.index
                and not op.mem.segment and op.mem.disp==offset and op.size==width):
                found.append([i.mnemonic,op.access])
        dest=None
        if (i.mnemonic=='mov' and len(i.operands)==2 and all(o.type==x.X86_OP_REG for o in i.operands)
            and i.operands[1].reg in live):
            dest=i.operands[0].reg
        _,writes=i.regs_access()
        live.difference_update(writes)
        if dest is not None: live.add(dest)
    return found


def field_pair(compiled,native,cls,sites,offset,width):
    a,b=destructor(compiled,cls),destructor(native,cls)
    if not a or not b or a['chain']!=b['chain'] or not 0<=offset<=a['chain'][0][1]-width: return None
    receipts=[]
    for ca,ct,va,nt in sites:
        left=self_accesses(compiled,ca,ct,offset,width)
        right=self_accesses(native,va,nt,offset,width)
        if not left or left!=right: return None
        receipts.append(dict(compiled=ca,native=va,accesses=left))
    reads={r['native'] for r in receipts for _,access in r['accesses'] if access&1}
    writes={r['native'] for r in receipts for _,access in r['accesses'] if access&2}
    if not any(a!=b for a in reads for b in writes): return None
    return dict(cls=cls,chain=a['chain'],offset=offset,width=width,methods=receipts)
