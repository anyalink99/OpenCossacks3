"""Bounded real-CPU differential tests for generated call-free primitives.

Tests are not an all-input equivalence proof and never auto-install a candidate
that failed exact linking. x87/SEH, external calls and game replay determinism
are outside this initial worker's explicitly enforced scope.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import struct
import subprocess

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from address_link import LinkFailure, decode, has_relocation, image_contains, load_pe, sha
from fixed_image import ROOT, TARGET, exported_body, inside, write_json
from library_batch import map_entries


def primitive_safe(code, address, pe, pointer_input, fixups=None):
    """A small whitelist plus pointer-range dataflow, not arbitrary code trust."""
    rows=decode(code,address)
    if not 1<=len(rows)<=10 or rows[-1].bytes!=b'\xc3' or has_relocation(pe,address,len(code)):
        raise LinkFailure('worker_requires_unrelocated_leaf')
    pointers={'eax':0} if pointer_input else {}
    fixups=fixups or {}
    maximum=0
    for ins in rows[:-1]:
        if ins.mnemonic not in ('mov','movzx','lea','xor','and','or','add','sub','shl','shr','inc','dec','neg','not'):
            raise LinkFailure('worker_instruction_not_allowed',ins.mnemonic)
        for op in ins.operands:
            if op.type==X86_OP_REG and ins.reg_name(op.reg) not in ('eax','edx','ecx','al','dl','cl','ax','dx','cx'):
                raise LinkFailure('worker_nonvolatile_or_stack_register')
            if op.type==X86_OP_IMM and image_contains(pe,op.imm & 0xffffffff):
                raise LinkFailure('worker_image_immediate')
            if op.type==X86_OP_MEM:
                register=ins.reg_name(op.mem.base)
                if op.mem.index or op.mem.segment or register not in pointers:
                    raise LinkFailure('worker_memory_base_not_owned')
                offset=pointers[register]+op.mem.disp
                if not 0<=offset or offset+op.size>131072:
                    raise LinkFailure('worker_memory_range_not_owned')
                maximum=max(maximum,offset+op.size)
        if ins.operands and ins.operands[0].type==X86_OP_REG:
            dest=ins.reg_name(ins.operands[0].reg)
            owner={'al':'eax','ax':'eax','dl':'edx','dx':'edx','cl':'ecx','cx':'ecx'}.get(dest,dest)
            source=ins.operands[1] if len(ins.operands)==2 else None
            # Preserve a pointer only through explicitly tracked scalar steps.
            if (dest==owner and ins.mnemonic=='mov' and source is not None
                    and source.type==X86_OP_MEM and source.size==4
                    and pointers.get(ins.reg_name(source.mem.base),-1)+source.mem.disp in fixups):
                pointers[dest]=fixups[pointers[ins.reg_name(source.mem.base)]+source.mem.disp]
            elif len(ins.operands)==2 and ins.mnemonic in ('add','sub') and ins.operands[1].type==X86_OP_IMM and dest in pointers:
                delta=ins.operands[1].imm
                pointers[dest]+=delta if ins.mnemonic=='add' else -delta
            elif (dest==owner and len(ins.operands)==2 and ins.mnemonic=='mov'
                  and ins.operands[1].type==X86_OP_REG):
                source=ins.reg_name(ins.operands[1].reg)
                if source in pointers: pointers[dest]=pointers[source]
                else: pointers.pop(dest,None)
            else:
                # A partial-register modification also destroys the pointer.
                pointers.pop(owner,None)
    return max(maximum,16)


def graph_fixture(template):
    """Explicit owned pointer graph, never arbitrary pointers from random bytes."""
    if template['kind']!='field_chain':
        return {},16
    fields=template['fields']
    stride=(max(f['offset']+4 for f in fields)+15)&~15
    size=stride*len(fields)
    if size>131072:
        raise LinkFailure('worker_pointer_graph_too_large')
    return {i*stride+f['offset']:(i+1)*stride for i,f in enumerate(fields[:-1])},max(size,16)


def body_from_export(pe, name):
    start=exported_body(pe,name)
    # No branch is admitted by primitive_safe. Its single terminal RET gives
    # an independent compiled leaf bound, not the size of the native function.
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    raw=pe.get_data(start-pe.OPTIONAL_HEADER.ImageBase,64)
    for ins in md.disasm(raw,start):
        if ins.group(capstone.CS_GRP_RET):
            return start,raw[:ins.address+ins.size-start]
        if ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_CALL):
            raise LinkFailure('worker_requires_call_free_leaf')
    raise LinkFailure('worker_compiled_leaf_not_bounded')


def run(project, layer, binary, worker, cases=64):
    native_data=binary.read_bytes()
    if sha(native_data)!=TARGET:
        raise ValueError('Behavior reference changed')
    candidate_path=project/('build/'+layer+'-candidates.json')
    if layer=='primitives' and not candidate_path.exists():
        # First pilot used the singular filename; preserve its recorded inputs.
        candidate_path=project/'build/primitive-candidates.json'
    candidates=json.loads(candidate_path.read_text(encoding='utf-8'))
    manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
    settings=next((s for s in manifest.get('pascal_layers',[]) if s.get('source_directory')=='pascal-'+layer),None)
    if settings is None:
        raise ValueError('Generated layer not found')
    for source in settings['sources']:
        if sha(inside(project,source['path']).read_bytes())!=source['sha256']:
            raise ValueError('Behavior source changed; rebuild the generated layer first')
    # Compile again, rather than treating a stale DLL as current source output.
    from fixed_image import compile_pascal
    compiled=compile_pascal(project,settings)
    native=load_pe(native_data)
    plans,excluded=[],[]
    for row in candidates:
        try:
            raw=native.get_data(row['va']-native.OPTIONAL_HEADER.ImageBase,row['size'])
            if sha(raw)!=row['native_sha256']:
                raise LinkFailure('behavior_native_candidate_changed')
            target,code=body_from_export(compiled,row['name'])
            pointer_input=row['template']['kind'] in ('field_get','field_set','field_chain','constant_field_set')
            fixups,size=graph_fixture(row['template'])
            left=primitive_safe(raw,row['va'],native,pointer_input,fixups)
            right=primitive_safe(code,target,compiled,pointer_input,fixups)
            plans.append((row,raw,code,max(left,right,size),pointer_input,fixups))
        except (ValueError,LinkFailure) as error:
            excluded.append({'name':row['name'],'reason':getattr(error,'reason','behavior_error'),'detail':str(error)})
    payload=bytearray(struct.pack('<III',0x50423344,len(plans),cases))
    for row,a,b,size,pointer,fixups in plans:
        payload.extend(struct.pack('<IIIIII',row['va'],len(a),len(b),size,int(pointer),len(fixups)))
        for offset,target in sorted(fixups.items()):
            payload.extend(struct.pack('<II',offset,target))
        payload.extend(a+b)
    path=project/('build/'+layer+'-behavior.bin')
    path.write_bytes(payload)
    result=subprocess.run([str(worker),str(path)],capture_output=True,text=True,timeout=30,check=False)
    if result.returncode:
        raise RuntimeError('Isolated behavior worker failed: '+result.stdout+result.stderr)
    observations=json.loads(result.stdout)
    if not observations.get('input_complete') or {r['va'] for r in observations['rows']}!={r[0]['va'] for r in plans}:
        raise ValueError('Behavior worker returned incomplete/wrong rows')
    equal=[r for r in observations['rows'] if r['equal']]
    report={'schema':1,'reference_sha256':TARGET,'worker_sha256':sha(worker.read_bytes()),
            'test_plan_sha256':sha(payload),'compiled_image_sha256':sha(compiled.__data__),
            'candidate_bodies':len(candidates),'tested_bodies':len(plans),'equal_in_tests':len(equal),
            'unequal_in_tests':len(plans)-len(equal),'excluded_reasons':dict(Counter(r['reason'] for r in excluded)),
            'cases_per_body':cases,'executed_cases':sum(r['completed_cases'] for r in observations['rows']),
            'results':observations['rows'],'excluded':excluded,
            'scope':'Real x86 CPU, registers EAX/EDX/ECX, condition flags, owned memory, fault detection; '
                    'no x87/SEH/calls/replay tests and no all-input equivalence claim',
            'auto_install':False}
    write_json(project/('build/'+layer+'-behavior-report.json'),report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('results','excluded')},indent=2),flush=True)
    return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'.local/automation')
    parser.add_argument('--layer',default='primitives-fields')
    parser.add_argument('--binary',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--worker',type=Path,default=ROOT/'.local/behavior-worker/behavior_worker.exe')
    parser.add_argument('--cases',type=int,default=64)
    opts=parser.parse_args(args)
    if not 8<=opts.cases<=4096:
        parser.error('--cases must be 8..4096')
    run(opts.project.resolve(),opts.layer,opts.binary.resolve(),opts.worker.resolve(),opts.cases)


if __name__=='__main__':
    main()
