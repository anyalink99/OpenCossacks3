"""Bounded Delphi case tables and mandatory unit roots in the pinned RTLProbe103 carrier."""
import re

from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG
from map_reachability import ReferenceGraph, checked, image_bytes, pointer
from map_requirements import ROOT, require


class PropertyGraph(ReferenceGraph):
    def __init__(self, archive, ref):
        super().__init__(archive,ref)
        raw = checked(ROOT/'decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas',
                      '2c023ebb33cf4802eadef7f950dce2c14724ba19f2371ef0c90a310c1fff75c4')
        enum = re.search(r'TTypeKind\s*=\s*\(([^)]+)\)',raw.decode('cp1252'))
        self.type_kinds = [name.strip() for name in enum[1].split(',')]
        self.tables = {}
        self.unit_routines = set()
        self.register_unit_roots()

    def register_unit_roots(self):
        entry = self.pe.OPTIONAL_HEADER.ImageBase+self.pe.OPTIONAL_HEADER.AddressOfEntryPoint
        prefix = list(self.decoder.disasm(image_bytes(self.pe,entry,24),entry,count=5))
        load,call = prefix[-2:]
        require(load.mnemonic=='mov' and load.op_str.startswith('eax, ') and load.operands[1].type==X86_OP_IMM
                and self.reloc.get(load.address+load.imm_offset)==3 and call.mnemonic=='call'
                and self.names.get(call.operands[0].imm)=='SysInit.@InitLib','Unknown DLL startup')
        header = load.operands[1].imm
        count = pointer(self.pe,header)
        require(0<count<=128 and self.reloc.get(header+4)==3,'Invalid unit table')
        table = pointer(self.pe,header+4)
        require(re.search(r'\{\$IFDEF MSWINDOWS\}\s*uses [^;]+\bVariants\b[^;]*;',self.source),
                'Expected Variants dependency of Classes')
        for unit in ('Classes','Variants'):
            targets = [self.symbols[unit+'.'+name] for name in (unit,'Finalization')]
            pos, = [table+8*i for i in range(count) if all(self.reloc.get(table+8*i+j*4)==3
                    and pointer(self.pe,table+8*i+j*4)==t for j,t in enumerate(targets))]
            for j,t in enumerate(targets):
                self.unit_routines.add(t)
                self.slots['@required units'].append((t,dict(kind='DLL unit table',owner=unit,
                    startup=hex(call.address),header=hex(header),site=hex(pos+4*j),target=self.names[t],target_va=hex(t))))

    def paths(self, roots):
        return super().paths([*roots,'@required units'])

    def vmt_cell_target(self, ins):
        # Delphi loads a class through the read-only self-pointer at VMT-76.
        # Both the absolute operand and the header pointer have HIGHLOW relocations.
        ops = ins.operands
        if (ins.mnemonic!='mov' or len(ops)!=2 or ops[0].type!=X86_OP_REG or ops[1].type!=X86_OP_MEM
                or ops[1].size!=4 or self.reloc.get(ins.address+ins.disp_offset)!=3):
            return None
        mem = ops[1].mem
        cell = mem.disp
        if (mem.base or mem.index or cell+76 not in self.vmt_names or self.reloc.get(cell)!=3
                or pointer(self.pe,cell)!=cell+76):
            return None
        return cell

    def case_arms(self, start, upper, cmp):
        # A reachable unsigned compare must fall straight through JA to an
        # indexed jump on the same register. Every arm is a relocated code VA.
        if not self.names[start].startswith('Classes.'):
            return []
        ops = cmp.operands
        if len(ops)!=2 or ops[0].type!=X86_OP_REG or ops[0].size!=4 or ops[1].type!=X86_OP_IMM:
            return []
        count = ops[1].imm+1
        at = cmp.address+cmp.size
        if not 2<=count<=128 or upper-at<9:
            return []
        following = list(self.decoder.disasm(image_bytes(self.pe,at,min(16,upper-at)),at,count=2))
        if len(following)!=2:
            return []
        guard,jump = following
        if guard.mnemonic!='ja' or jump.mnemonic!='jmp' or jump.operands[0].type!=X86_OP_MEM:
            return []
        mem = jump.operands[0].mem
        table = jump.address+jump.size
        end = table+4*count
        default = guard.operands[0].imm
        if (mem.base or mem.index!=ops[0].reg or mem.scale!=4 or mem.disp!=table
                or self.reloc.get(jump.address+jump.disp_offset)!=3 or not end<=default<upper):
            return []
        arms = []
        for index in range(count):
            slot = table+4*index
            if self.reloc.get(slot)!=3:
                return []
            dest = pointer(self.pe,slot)
            if not end<=dest<upper:
                return []
            arms.append(dest)
        self.tables[jump.address] = dict(owner=self.names[start],compare=hex(cmp.address),guard=hex(guard.address),
             jump=hex(jump.address),table=hex(table),default=hex(default),arms=[hex(a) for a in arms])
        return [(dest,dict(jump=hex(jump.address),slot=hex(table+4*i),index=i,target=hex(dest)))
                for i,dest in enumerate(arms)]

    def property_contracts(self):
        # Match every TTypeKind ordinal against the corresponding Pascal case,
        # including unlisted kinds and tkDynArray (outside the table's bound).
        result = []
        for owner in ('Classes.IsDefaultPropertyValue','Classes.TWriter.WriteProperty'):
            start = self.symbols[owner]
            self.edges(start)
            case, = [r for r in self.tables.values() if r['owner']==owner]
            compared = int(case['compare'],16)
            require(image_bytes(self.pe,compared-3,3)==bytes.fromhex('0fb600'),
                    'Expected zero-extended property kind in EAX')
            header = owner.split('.',1)[1]
            impl = re.split(r'^implementation\s*$',self.source,maxsplit=1,flags=re.M)[1]
            body = re.search(r'^(?:procedure|function) '+re.escape(header)+r'\(.*?(?=^(?:procedure|function) )',
                             impl,re.M|re.S)[0]
            block, = [part for part in re.findall(r'case PropType\^\.Kind of(.*?)\bend;',body,re.S)
                      if 'tkVariant:' in part]
            cases = {}
            for kinds,handler in re.findall(r'((?:tk\w+(?:,\s*)?)+):\s*(?:Result := )?(\w+);',block):
                for kind in re.findall(r'tk\w+',kinds):
                    cases[kind] = 'Classes.'+handler
            require('tkVariant' in cases and len(cases)==13,'Unrecognized Pascal property case')
            rows = []
            for index,kind in enumerate(self.type_kinds):
                dest = case['arms'][index] if index<len(case['arms']) else case['default']
                handler = cases.get(kind)
                item = dict(kind=kind,ordinal=index,target=dest,handler=handler)
                if handler:
                    at = int(dest,16)
                    first,call = list(self.decoder.disasm(image_bytes(self.pe,at,6),at,count=2))
                    require(first.mnemonic=='push' and first.op_str=='ebp' and call.mnemonic=='call'
                            and call.operands[0].type==X86_OP_IMM and self.names.get(call.operands[0].imm)==handler,
                            'MAP and Pascal property handler disagree: '+kind)
                    item['call'] = hex(call.address)
                else:
                    require(dest==case['default'],'Default property case differs: '+kind)
                rows.append(item)
            result.append(dict(table=case, type_kinds=rows))
        return result


def plan(base, graph):
    from map_reachability import refine
    result = refine(base,graph)
    result['property_cases'] = graph.property_contracts()
    result['unit_roots'] = [record for _,record in graph.slots['@required units']]
    return result
