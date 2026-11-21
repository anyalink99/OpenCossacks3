"""Recover the allocator's size classes and tables identified by their users."""
import json
import math
import re
from capstone import Cs,CS_ARCH_X86,CS_MODE_32,CS_OP_MEM
from objects import ROOT,Object,blob,require

HERE='decomp/experiments/data-section-20261122/runtime_tables.py'
CLIFF='decomp/recovered/source-initialized-data/set-variants.json'
GL='decomp/recovered/pascal-glscene-lifecycle/1000714-GLScene/GLScene.pas'
PAK='decomp/recovered/pascal-save-state/C3PakFiles.pas'

def small_blocks(pe,relocs):
    obj=Object(0x8f20d8,'Small-block size classes','memory manager',HERE)
    code=blob(pe,0x40a49c,45)
    require(bytes.fromhex('ba38000000b8d8208f00') in code and bytes.fromhex('83c0204a75e4') in code,
            'Allocator no longer walks 56 records at stride 32')
    sizes=[*range(8,161,8),*range(176,321,16),*range(352,481,32),528,576,624,672,736,800,880,
           960,1056,1152,1264,1376,1504,1648,1808,1984,2176,2384,2608,2608,2608]
    movers=[0x409360,0x409368,0x40937c,0x40939c,0x4093c8,0x4093e8,0x40940c,0x409438,0x409468]
    require(len(sizes)==56,'Unexpected number of allocation size classes')
    dis=Cs(CS_ARCH_X86,CS_MODE_32);dis.detail=True
    for i,size in enumerate(sizes):
        obj.nums('B',[0,0],'unlocked, initial pool flags')
        obj.nums('H',[size,0,0],'block size and initial pool limits')
        obj.nums('I',[0]*5,'initial free-list links and sequential feed state')
        ptr=movers[i] if i<len(movers) else 0
        require((obj.va+32*i+28 in relocs)==bool(ptr),'Invalid allocator callback relocation')
        if ptr:
            writes=set()
            for ins in dis.disasm(blob(pe,ptr,128),ptr):
                if ins.mnemonic=='ret':break
                for op in ins.operands:
                    if op.type==CS_OP_MEM and ins.reg_name(op.mem.base)=='edx' and ins.mnemonic in ('mov','fistp'):
                        writes.update(range(op.mem.disp,op.mem.disp+op.size))
            require(writes==set(range(size-4)),'Wrong usable extent for small-block move callback')
        obj.nums('I',[ptr],f'move {size-4} payload bytes' if ptr else 'use generic move')
    obj.witnesses=[0x40a4a0,0x40a4c1,*movers]
    return obj

def objects(pe,relocs,refs):
    result=[small_blocks(pe,relocs)]
    names=json.loads((ROOT/CLIFF).read_bytes())
    require(len(names)==113 and b'TXCliffBlockSet' in blob(pe,0x84e580,320),'Missing cliff-set type')
    require(bytes.fromhex('be50a88f00b91c000000f3a5a4') in blob(pe,0x84fc87,30)
            and bytes.fromhex('468345c0064783fe71') in blob(pe,0x850b30,28),'Wrong count or short-name stride')
    counts=Object(0x8fa850,'XCliff.TXCliffBlockSet default variant counts','terrain cliffs',CLIFF)
    labels=Object(0x8fa8c4,'XCliff.TXCliffBlockSet name lookup','terrain cliffs',CLIFF)
    for name,n in names.items():
        require(re.fullmatch('[A-Z0-9]{4,5}',name) and 0<=n<256,'Invalid cliff block')
        counts.nums('B',[n],name);labels.nums('B',[len(name)],'ShortString[5] length')
        labels.string(name.encode());labels.zero(5-len(name),'name capacity')
    labels.witnesses=[0x84fcee,0x850acb];counts.witnesses=[0x84fc8f,0x850ac4]
    result.extend([counts,labels])
    for va,direction in [(0x8f2b6c,'lower'),(0x8f2dfc,'upper')]:
        obj=Object(va,'ASCII '+direction+'case','ASCII lookup',HERE)
        require(refs.get(va),'Missing byte lookup')
        obj.witnesses=refs[va]
        values=getattr(bytes(range(256)),direction)()
        obj.nums('B',values,'byte to ASCII '+direction+'case');result.append(obj)
    alphabet=Object(0x8fa3b4,'Hex alphabet','MD5 and hex',HERE)
    alphabet.string(b'0123456789ABCDEF');alphabet.witnesses=refs[alphabet.va];result.append(alphabet)
    md5=Object(0x8fa3c4,'MD5 initial state and round constants','MD5 and hex',HERE)
    state=[0x67452301,0xefcdab89,0x98badcfe,0x10325476]
    md5.nums('I',state,'A B C D');md5.nums('I',[int(abs(math.sin(i))*2**32) for i in range(1,65)],'MD5 sine constants')
    for i in range(64):
        require(refs.get(md5.va+16+4*i),'Unreferenced MD5 round constant')
    md5.witnesses=[refs[md5.va][0],refs[md5.va+16][0]];result.append(md5)
    for name,va,fmt,path,extent in [('cColorDepthToColorBits',0x8f4dfc,'i',GL,6),
                                    ('cDepthPrecisionToDepthBits',0x8f4e14,'i',GL,4),
                                    ('XorKey',0x8fb30c,'B',PAK,16)]:
        text=(ROOT/path).read_text(encoding='latin1')
        found=re.search(name+r'\s*:\s*array\s*\[[^\]]+\]\s*of\s*(?:Byte|Integer)\s*=\s*\(([\d,\s]+)\)',text,re.I)
        require(found,'Missing declaration '+name)
        values=[int(s) for s in found[1].split(',')]
        require(len(values)==extent and va in refs,'Wrong array extent or unresolved access')
        if path==GL:
            require(blob(pe,refs[va][0]-3,3) in (b'\x8b\x04\x85',b'\x8b\x14\x85'),'Wrong integer index')
        else:require(bytes.fromhex('81e00f00000033d28a80') in blob(pe,0x89c220,15),'Wrong 16-byte PAK key mask')
        obj=Object(va,name,'GLScene and PAK',path);obj.witnesses=refs[va]
        obj.nums(fmt,values,name);result.append(obj)
    return result
