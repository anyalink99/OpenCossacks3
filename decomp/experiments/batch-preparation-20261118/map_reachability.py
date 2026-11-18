"""Trace retention evidence in the archived RTLProbe103 image. Addresses belong to that DLL."""
import ast
from bisect import bisect_right
from collections import defaultdict, deque
import json
import re
import sys

from map_requirements import ROOT, HELPER, lex, require, sha

sys.path.insert(0, str(ROOT/'decomp/toolchain/c3'))
sys.path.insert(0, str(ROOT/'decomp/experiments/save-replay-18'))
import capstone
from capstone.x86_const import X86_OP_IMM
from address_link import image_bytes, load_pe, relocation_types
from library_batch import map_entries
from metadata_contract import vmts, pointer

IMAGE = 'c370afd3d27898d1787e88715db7ccdc66b2d6184fac0ec022e903a6161ed09e'
MAP = 'a364db5bc5c42f5ebf424cc05593d964510acb3226730933cc76061bea034c41'
PRODUCERS = {
    '56059fbd86437e74e9220214e83cb2c6f34ef722ac8e483f6b26a73239ddd5ec': False,
    'd2de04b0c952bbc9066af8d985db97a8150bc123d29272faccc8631477d5fbb0': True,
}


def applies(producer):
    raw = producer.read_bytes()
    digest = sha(raw)
    require(digest in PRODUCERS, 'Unreviewed producer; helper applicability unknown')
    fn, = (n for n in ast.parse(raw).body if isinstance(n, ast.FunctionDef) and n.name=='produce')
    calls = [n for n in ast.walk(fn) if isinstance(n, ast.Call) and ast.unparse(n.func)=='b.terminals']
    require(bool(calls)==PRODUCERS[digest], 'Unexpected producer contract')
    return bool(calls)


def checked(path, expected):
    raw = path.read_bytes()
    require(sha(raw)==expected, 'Reference input differs: '+str(path))
    return raw


def check_units(dpr):
    uses = lex(dpr.read_bytes()).split(' ; var refs ',1)[0].partition(' ; uses ')[2]
    require(uses.lower()==r"classes in '..\pascal-fast-classes-103\classes.pas' , actionfamilylayout in 'actionfamilylayout.pas'",
            'Unreviewed unit scope for transitive references')
    checked(dpr.parent/'ActionFamilyLayout.pas','f628a1c5b32ab396b1ac8a037aaa5b0e0a16ae114c0113f4a0b2c25c26cec1b6')


class ReferenceGraph:
    def __init__(self, archive, ref):
        unit = archive/'pascal-fast-classes-103'
        proof = json.loads(checked(archive/'proof.json', ref['inputs'][HELPER+'proof.json']))
        self.source = checked(unit/'Classes.pas', ref['unit_sha256']).decode('cp1252')
        checked(unit/'RTLProbe103.dpr', proof['sources']['RTLProbe103.dpr'])
        self.pe = load_pe(checked(unit/'build/RTLProbe103.dll', IMAGE))
        text = checked(unit/'build/RTLProbe103.map', MAP).decode('cp1252')
        self.reloc = relocation_types(self.pe)
        entries = [r for r in map_entries(text,self.pe) if r['segment']==1]
        names = defaultdict(set)
        addresses = defaultdict(set)
        for row in entries:
            names[row['address']].add(row['symbol'])
            addresses[row['symbol']].add(row['address'])
        self.names = {at:next(iter(ns)) for at,ns in names.items() if len(ns)==1}
        self.symbols = {name:next(iter(loc)) for name,loc in addresses.items()
                        if len(loc)==1 and next(iter(loc)) in self.names}
        self.code = next(s for s in self.pe.sections if s.Characteristics & 0x20)
        base = self.pe.OPTIONAL_HEADER.ImageBase+self.code.VirtualAddress
        # Bound traversal at every public (also anonymous symbols) and contribution end.
        offsets = {int(n,16) for n in re.findall(r'^\s*0001:([\da-fA-F]{8})\s+',text,re.M)}
        for off,size in re.findall(r'^\s*0001:([\da-fA-F]{8})\s+([\da-fA-F]+)\s+C=',text,re.M):
            offsets.add(int(off,16)+int(size,16))
        self.points = sorted({base+n for n in offsets} | {base+self.code.Misc_VirtualSize})
        self.slots = defaultdict(list)
        self.vmt_names = {}
        for row in proof['functions']:
            at = row['compiled_va']
            require(row['symbol'] in names[at] and image_bytes(self.pe,at,row['size']).hex()==row['code'],
                    'Reference body differs from the pre-decision proof')
        metadata = json.loads(checked(ROOT/'decomp/reference/delphi_metadata.json',
                              '0fd115a26e09f09b1da4fcdd439ab3f5c04f3ff3534181716df49ed656613874'))
        classes = {r['name']:r for r in metadata['classes'] if r['unit']=='Classes'}
        grouped = defaultdict(list)
        for row in proof['native_boundaries']:
            if row.get('kind')=='named_class_slot':
                grouped[row['class_name']].append(row)
        for cls,slots in grouped.items():
            vmt, = vmts(self.pe,cls)
            self.vmt_names[vmt] = cls.lower()
            for row in slots:
                at = vmt+row['offset']
                require(self.reloc.get(at)==3 and pointer(self.pe,at)==row['compiled_va'], 'VMT slot changed')
                if row['compiled_va'] in self.names:
                    self.slots[cls.lower()].append((row['compiled_va'],dict(kind='VMT', owner=cls,
                        site=hex(at), offset=row['offset'], target=self.names[row['compiled_va']],
                        target_va=hex(row['compiled_va']))))
            # D7 dynamic method table: count, signed 16-bit IDs, method pointers.
            if cls in classes and self.reloc.get(vmt-48)==3:
                table = pointer(self.pe,vmt-48)
                count = int.from_bytes(image_bytes(self.pe,table,2),'little')
                known = {m['index'] for m in classes[cls]['dynamic_methods']}
                for i in range(count):
                    index = int.from_bytes(image_bytes(self.pe,table+2+i*2,2),'little',signed=True)
                    at = table+2+count*2+i*4
                    dest = pointer(self.pe,at)
                    if index in known and self.reloc.get(at)==3 and dest in self.names:
                        self.slots[cls.lower()].append((dest,dict(kind='DMT',owner=cls,site=hex(at),
                            index=index,target=self.names[dest],target_va=hex(dest))))
        self.parents = {}
        for line_no,line in enumerate(self.source.splitlines(),1):
            match = re.match(r'^\s*(\w+)\s*=\s*class\s*\(\s*(\w+)',line,re.I)
            if match:
                cls,parent = match.groups()
                if cls in classes and classes[cls]['parent_name']==parent:
                    self.parents[cls.lower()] = parent.lower(),line_no
        self.decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
        self.decoder.detail = True
        self.cache = {}

    def edges(self, start):
        if start in self.cache:
            return self.cache[start]
        upper = self.points[bisect_right(self.points,start)]
        work = [(start,())]
        seen = set()
        edges = []
        while work:
            at,via = work.pop()
            if at in seen or not start<=at<upper:
                continue
            seen.add(at)
            ins = next(self.decoder.disasm(image_bytes(self.pe,at,min(15,upper-at)),at,count=1),None)
            if not ins:
                continue
            if hasattr(self,'case_arms') and ins.mnemonic=='cmp':
                work.extend((dest,(*via,record)) for dest,record in self.case_arms(start,upper,ins))
            jump = ins.group(capstone.CS_GRP_JUMP)
            direct = (jump or ins.group(capstone.CS_GRP_CALL)) and len(ins.operands)==1 and ins.operands[0].type==X86_OP_IMM
            target = None
            if direct:
                target = ins.operands[0].imm & 0xffffffff
                if jump and start<=target<upper:
                    work.append((target,via))
            elif ins.imm_size==4 and self.reloc.get(at+ins.imm_offset)==3:
                target = int.from_bytes(ins.bytes[ins.imm_offset:ins.imm_offset+4], 'little')
            vmt_cell = None
            if hasattr(self,'vmt_cell_target'):
                vmt_cell = self.vmt_cell_target(ins)
                if vmt_cell is not None:
                    target = vmt_cell+76
            if (target in self.vmt_names or target in self.names and
                    (direct or re.fullmatch(r'Classes\.T\w+\.\w+',self.names[target])
                     or start in getattr(self,'unit_routines',()) and self.names[target].startswith('Variants.@'))):
                dest = self.vmt_names.get(target,target)
                label = self.vmt_names.get(target) or self.names[target]
                edges.append((dest,dict(kind='instruction',owner=self.names[start],site=hex(at),
                                        instruction=ins.mnemonic+' '+ins.op_str, target=label,target_va=hex(target))))
                if via:
                    edges[-1][1]['via_tables'] = list(via)
                if vmt_cell is not None:
                    edges[-1][1]['class_self_pointer'] = hex(vmt_cell)
            if not (ins.group(capstone.CS_GRP_RET) or ins.mnemonic in ('jmp','int3','ud2','iret')):
                work.append((at+ins.size,via))
        self.cache[start] = edges
        return edges

    def paths(self, roots):
        parents = {root:None for root in roots}
        work = deque(roots)
        while work:
            node = work.popleft()
            if isinstance(node,str):
                edges = list(self.slots.get(node,[]))
                if node in self.parents:
                    parent,line = self.parents[node]
                    edges.append((parent,dict(kind='Pascal ancestor',owner=node,target=parent,
                                              source='Classes.pas',line=line)))
            else:
                edges = self.edges(node)
            for dest,edge in edges:
                if dest not in parents:
                    parents[dest] = node,edge
                    work.append(dest)
        paths = {}
        # This verifier asks only for MAP name presence. One reached overload
        # proves presence of the name, while its recorded site keeps the exact VA.
        for at,symbol in self.names.items():
            if at not in parents or symbol in paths:
                continue
            route = []
            node = at
            while parents[node]:
                node,edge = parents[node]
                route.append(edge)
            paths[symbol] = list(reversed(route))
        return paths

    def inbound_examples(self, symbols):
        incoming = defaultdict(list)
        for at in self.names:
            for dest,edge in self.edges(at):
                if edge['kind']=='instruction':
                    incoming[dest].append((at,edge))
        examples = {}
        for symbol in symbols:
            at = self.symbols.get(symbol)
            work = deque([(at,[])])
            seen = {at}
            while work and symbol not in examples:
                node,path = work.popleft()
                for src,edge in incoming[node]:
                    if src in seen:
                        continue
                    seen.add(src)
                    chain = [edge,*path]
                    if self.names[src].startswith('Classes.'):
                        examples[symbol] = chain
                        break
                    work.append((src,chain))
        return examples


def refine(base, graph):
    kept = graph.paths(base['keep_classes'])
    dropped = graph.paths(base['append_reference_classes'])
    warnings = dict(base['warning_by_symbol'])
    retained = {}
    helpers = {}
    for symbol in base['required_symbols']:
        if symbol in warnings and symbol in kept:
            retained[symbol] = kept[symbol]
            del warnings[symbol]
        if symbol.startswith('Variants.@'):
            if symbol in kept:
                helpers[symbol] = dict(status='kept_path',path=kept[symbol])
            elif symbol in dropped:
                helpers[symbol] = dict(status='only_omitted_path_observed',path=dropped[symbol])
                warnings[symbol] = 'only_omitted_path_observed'
            else:
                helpers[symbol] = dict(status='no_path_observed')
    for symbol,path in graph.inbound_examples(helpers).items():
        helpers[symbol]['caller_example'] = path
    return dict(base,warning_by_symbol=warnings, retained_paths=retained, helper_paths=helpers,
                reference_dll_sha256=IMAGE,reference_map_sha256=MAP)
