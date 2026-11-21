"""Diagnostic witnesses for Delphi class, lifecycle, control-flow and source ownership."""
from collections import defaultdict
from functools import lru_cache
import importlib.util
from pathlib import Path
import re
import struct
import sys
import recovery_scan_engine as engine
from recovery_scan_inputs import ROOT
from address_link import image_bytes,decode,relocation_types
def slot(image,at):
    if relocation_types(image).get(at)!=3: raise ValueError('Missing Delphi pointer relocation')
    return int.from_bytes(image_bytes(image,at,4),'little')

from d7_unit_lifecycle import NATIVE_STARTUP_TABLE,select_table

EXP=ROOT/'decomp/experiments'

@lru_cache(maxsize=None)
def load(relative):
    path=EXP/relative
    spec=importlib.util.spec_from_file_location('recovery_module_'+path.parent.name.replace('-','_')+'_'+path.stem,path)
    result=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result

def constructor(image,at,top,runtimes):
    # Both routines require the guarded call to ClassCreate, paired call to
    # AfterConstruction, exact FS unlink, register/stack restore and a closed CFG.
    plain=load('glscene-lifecycle-20261025/constructor_bounds.py')
    framed=load('save-replay-19/framed_constructor.py')
    for provider in (plain.constructor_body,framed.framed_constructor_body):
        try:
            code,graph=provider(image,at,top,runtimes)
            return dict(size=len(code),graph=graph,sha256=engine.digest(code))
        except engine.LinkFailure as exc:
            reason=str(exc)
    return dict(refusal=reason)

def constructor_witness(c,n,entries,names,ca,ct,va,nt):
    labels=('system.@classcreate','system.@afterconstruction')
    def pair(label):
        left={r['address'] for r in entries if r['segment']==1 and r['symbol'].lower()==label}
        right=names.get(label,set())
        if len(left)!=1 or len(right)!=1: raise ValueError('Missing independent constructor runtime '+label)
        return next(iter(left)),next(iter(right))
    cr,nr=zip(*(pair(label) for label in labels))
    return [constructor(c,ca,ct,cr),constructor(n,va,nt,nr)]

def destructor(image,name):
    # The self-pointer and name slot are both relocated in a Delphi VMT.
    if not hasattr(image,'_c3_scan_classes'):
        classes=defaultdict(list)
        base=image.OPTIONAL_HEADER.ImageBase
        import struct
        rel=relocation_types(image)
        for section in image.sections:
            data=section.get_data()
            start=base+section.VirtualAddress
            for offset in range(0,len(data)-76,4):
                root=start+offset+76
                if struct.unpack_from('<I',data,offset)[0]!=root or rel.get(root-76)!=3 or rel.get(root-44)!=3: continue
                try:
                    nm=slot(image,root-44)
                    label=image_bytes(image,nm+1,image_bytes(image,nm,1)[0]).decode('ascii')
                    classes[label.casefold()].append(root)
                except (ValueError,IndexError,UnicodeError): continue
        image._c3_scan_classes=classes
    roots=image._c3_scan_classes.get(name.casefold(),[])
    if len(roots)!=1: return None
    root=roots[0]
    chain=[]
    at=root
    while at:
        if len(chain)>20 or slot(image,at-76)!=at: raise ValueError('Invalid class hierarchy')
        p=slot(image,at-44)
        class_name=image_bytes(image,p+1,image_bytes(image,p,1)[0]).decode('ascii')
        chain.append([class_name,int.from_bytes(image_bytes(image,at-40,4),'little')])
        cell=int.from_bytes(image_bytes(image,at-36,4),'little')
        at=slot(image,slot(image,at-36)) if cell else 0
    return dict(root=root,chain=chain,destroy=slot(image,root-4))

def lifecycle_pair(compiled,native,entries,names,unit,ca,va):
    native_unit='variants' if unit=='c3stockvariants' else unit
    ci={r['address'] for r in entries if r['segment']==1 and r['symbol'].lower()==unit+'.'+unit}
    ni=names.get(native_unit+'.initialization',set())
    if len(ci)!=1 or len(ni)!=1: return dict(status='initializer_name_missing')
    ci,=ci
    ni,=ni
    receipts=[]
    for image,ini,fin,expected in ((compiled,ci,ca,None),(native,ni,va,NATIVE_STARTUP_TABLE)):
        header,table=startup(image,expected)
        match=[(i,a,b) for i,(a,b) in enumerate(table) if a==ini]
        if len(match)!=1 or match[0][2]!=fin: return dict(status='different_finalizer_slot',table=header,match=match)
        i,_,_=match[0]
        first=image_bytes(image,ini,32)
        last=image_bytes(image,fin,32)
        # The runtime counter can appear after a guarded finally registration.
        def operand(raw,opcode):
            offsets=[i for i in (0,17) if raw[i:i+2]==opcode]
            if len(offsets)!=1: raise ValueError('Unknown Delphi unit counter pattern')
            return offsets[0]+2
        try:
            left,right=operand(first,b'\x83\x2d'),operand(last,b'\xff\x05')
            if first[left+4:left+6]!=b'\x01\x73' or last[right+4]!=0x75:
                raise ValueError('Counter guard or decrement differs')
            cell=slot(image,ini+left)
            if cell!=slot(image,fin+right): raise ValueError('Different init and fini cells')
            section=image.get_section_by_rva(cell-image.OPTIONAL_HEADER.ImageBase)
            if not section or not section.Characteristics&0x80000000: raise ValueError('Counter is not writable storage')
        except ValueError as exc:
            return dict(status='paired_slots',counter_refusal=str(exc))
        receipts.append(dict(table=header,index=i,init=ini,final=fin,cell=cell,width=4,
                       init_site=ini+left-2,fini_site=fin+right-2))
    return dict(status='paired_unit_counter',compiled=receipts[0],native=receipts[1])

startup=lru_cache(maxsize=8)(lambda image,expected:select_table(image,(),expected))

def canonical_blocks(image,at,size):
    raw=image_bytes(image,at,size)
    ins=decode(raw,at)
    fields=engine.address_fields(ins,at,image)
    buf=bytearray(raw)
    for f in fields:
        buf[f.offset:f.offset+f.width]=bytes(f.width)
    leaders={at}
    for i in ins:
        if i.group(engine.capstone.CS_GRP_JUMP):
            leaders.add(i.address+i.size)
            if i.operands[0].type==engine.capstone.x86.X86_OP_IMM: leaders.add(i.operands[0].imm)
    block=at
    rows=[]
    for i in ins:
        if i.address in leaders: block=i.address
        off=i.address-at
        roles=[(f.offset-off,f.width,f.kind) for f in fields if off<=f.offset<off+i.size]
        rows.append((block-at,i.mnemonic,bytes(buf[off:off+i.size]).hex(),roles))
    return rows

def first_difference(c,ca,csize,n,va,nsize):
    left,right=canonical_blocks(c,ca,csize),canonical_blocks(n,va,nsize)
    for i in range(max(len(left),len(right))):
        a=left[i] if i<len(left) else None
        b=right[i] if i<len(right) else None
        if a!=b:
            return dict(instruction=i,compiled_block=a,native_block=b,compiled_end=ca+csize,native_end=va+nsize)
    return None

def frame_accesses(image,at,size):
    # Track only a freshly loaded static link within a straight-line block.
    tracked=set()
    result=[]
    x=engine.capstone.x86
    for ins in decode(image_bytes(image,at,size),at):
        for op in ins.operands:
            if op.type==x.X86_OP_MEM and op.mem.base in tracked:
                result.append([ins.mnemonic,op.mem.disp,op.mem.scale if op.mem.index else 0,op.size,op.access])
        _,written=ins.regs_access()
        tracked.difference_update(written)
        if (ins.mnemonic=='mov' and len(ins.operands)==2 and ins.operands[0].type==x.X86_OP_REG
            and ins.operands[1].type==x.X86_OP_MEM and ins.operands[1].mem.base==x.X86_REG_EBP
            and not ins.operands[1].mem.index and ins.operands[1].mem.disp==8):
            tracked.add(ins.operands[0].reg)
        if ins.group(engine.capstone.CS_GRP_JUMP) or ins.group(engine.capstone.CS_GRP_CALL): tracked.clear()
    return result

def typed_probe(library,unit,wrappers):
    """Typed retention probe via public wrappers; private routines stay reachable through the public implementation."""
    identifier=r'[A-Za-z_]\w*'
    if not all(re.fullmatch(identifier,n) for n in (library,unit)): raise ValueError('Invalid Pascal identifier')
    declarations=[]
    exports=[]
    for declaration,statement in wrappers:
        match=re.fullmatch(r'(?:procedure|function)\s+('+identifier+r')\b[^\n]*;',declaration,re.I)
        if not match or '\n' in declaration: raise ValueError('Invalid wrapper declaration')
        exports.append(match[1])
        declarations.extend([declaration,'begin','  '+statement,'end;',''])
    if len(set(n.lower() for n in exports))!=len(exports): raise ValueError('Duplicate wrapper')
    rows=['library '+library+';',f"uses {unit} in '{unit}.pas';",'',*declarations]
    if exports: rows.append('exports '+', '.join(exports)+';')
    return '\n'.join(rows+['begin','end.','']).replace(".pas';\n\nbegin", ".pas';\nbegin")
