"""Recover PE relocation block headers from neighboring source-owned fixup declarations."""
import ast,operator
import struct

from pathlib import Path
import importlib.util

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.relative_to(ROOT).as_posix()+'/'
REC='decomp/recovered/'
PREFIX='delphi_linker_pages/chunk_'
SOURCE=REC+'editor_witness_relocations/chunk_0090f000.asm'
spec=importlib.util.spec_from_file_location('linker_page_composer',HERE.parent/'reachable-operand-relocations-20261126/producer.py')
common=importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.PREFIX=PREFIX
common.EXP=EXP
require,read,digest=common.require,common.read,common.digest
compose,prior_manifest,pins=common.compose,common.prior_manifest,common.pins
IMAGE_BASE=0x400000
SECTION_OFFSET=0x500800
SECTION_SIZE=248320


def arithmetic(node):
    if isinstance(node,ast.Constant) and type(node.value) is int:
        return node.value
    if isinstance(node,ast.UnaryOp) and isinstance(node.op,ast.USub):
        return -arithmetic(node.operand)
    if isinstance(node,ast.BinOp):
        op={ast.Add:operator.add,ast.Sub:operator.sub,ast.Mult:operator.mul}.get(type(node.op))
        if op:
            return op(arithmetic(node.left),arithmetic(node.right))
    raise ValueError('Non-address term in a linker declaration')


def declared_sites(source):
    cursor=0
    macro=False
    sites={}
    for line in source.decode('ascii').splitlines():
        line=line.partition(';')[0].strip()
        if line.startswith('%macro '):
            macro=True
        elif line=='%endmacro':
            macro=False
        elif not macro and line and not line.startswith('bits '):
            operation,args=line.split(' ',1)
            if operation=='dw':
                for text in args.split(','):
                    node=ast.parse(text.strip(),mode='eval').body
                    require(isinstance(node,ast.BinOp) and isinstance(node.op,ast.BitOr)
                            and isinstance(node.left,ast.BinOp) and isinstance(node.left.op,ast.LShift)
                            and arithmetic(node.left.left)==3 and arithmetic(node.left.right)==12
                            and isinstance(node.right,ast.BinOp) and isinstance(node.right.op,ast.BitAnd)
                            and arithmetic(node.right.right)==4095,'Unsupported HIGHLOW declaration')
                    sites[cursor]=arithmetic(node.right.left)
                    cursor+=2
            else:
                a,b,n=(int(t.strip(),0) for t in args.split(','))
                if operation=='opaque':
                    require(a==cursor and b==SECTION_OFFSET+a,'Different predecessor layout')
                    cursor+=n
                else:
                    require(operation=='vmt_slots' and n>0,'Unknown assembler directive')
                    for slot in range(b,b+n):
                        sites[cursor]=a+4*slot
                        cursor+=2
    require(cursor==SECTION_SIZE and not macro,'Incomplete relocation producer')
    return sites


def fields(reader):
    sites=declared_sites(reader(SOURCE))
    words=sorted(sites)
    pages={}
    if words[0]<16:
        pages[0]=sites[words[0]] & ~4095
    for before,after in zip(words,words[1:]):
        lo,hi=sites[before]&~4095,sites[after]&~4095
        gap=after-before-2
        if lo>=hi or not 8<=gap<16:
            continue
        starts=range((before+2+3)&~3,after-7,4)
        if len(starts)==1:
            pages[starts[0]]=hi
    entries=[]
    def field(at,value,role,expression):
        entries.append((SECTION_OFFSET+at,expression,role,struct.pack('<I',value),'dd '+expression))
    for at,page in sorted(pages.items()):
        field(at,page-IMAGE_BASE,'page',f'({page:#x} - {IMAGE_BASE:#x})')
    ordered=sorted(pages)
    for at,following in zip(ordered,ordered[1:]):
        if pages[following]-pages[at]==4096:
            field(at+4,following-at,'block size',f'({following:#x} - {at:#x})')
    return sorted(entries)
