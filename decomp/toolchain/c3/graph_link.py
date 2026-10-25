"""Place edited Pascal call graphs while preserving original entry addresses.

Generated root interfaces/exports are pinned. Private helpers, direct calls,
integer CFGs and ordinary stack frames are supported. Image-address data,
imports, indirect calls/jumps, x87 and SEH are rejected by the default graph
profile. The separate recovery profile accepts exact x87/dynamic-call bytes
and one pinned finally shape; it does not authorize relocating edited bodies.
"""
import argparse
from collections import deque
import json
from pathlib import Path
import re
import struct
import subprocess

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from address_link import (LinkFailure, address_fields, closed_cfg, decode,
                          image_bytes, image_contains, load_pe, sha)
from batch_recovery import job_lock
from fixed_image import ROOT, TARGET, compile_pascal, exported_body, inside, write_json
from library_batch import map_entries
from out_of_line import append_code_section, check_entry, incoming_references
from primitive_recovery import generate_source


INTEGER_OPS = {'mov','movzx','movsx','lea','push','pop','add','sub','and','or','xor',
               'cmp','test','inc','dec','neg','not','shl','shr','sar','imul','nop',
               'leave','ret','call','jmp'}
CONDITIONS = {'a','ae','b','be','e','g','ge','l','le','ne','no','np','ns','o','p','s'}
INTEGER_OPS |= {'j'+suffix for suffix in CONDITIONS} | {'set'+suffix for suffix in CONDITIONS}
# Recovery compares original complete bodies; it does not relocate edited code
# or promise safe execution. Keep the modification profile unchanged.
RECOVERY_INTEGER_OPS = INTEGER_OPS | {'cdq','cwd','cwde','cbw','idiv','div','mul','adc','sbb','xchg'}
# Explicit x87 operations used by Delphi, not a permissive mnemonic-prefix test.
# Identical instruction bytes preserve operand widths and rounding instructions;
# this does not prove numerical equivalence of rewritten algorithms.
RECOVERY_X87_OPS = {
    'fld','fld1','fldz','fldpi','fldl2e','fldl2t','fldlg2','fldln2',
    'fild','fst','fstp','fist','fistp','fxch','ffree','fchs','fabs','fsqrt',
    'fadd','faddp','fiadd','fsub','fsubp','fsubr','fsubrp','fisub','fisubr',
    'fmul','fmulp','fimul','fdiv','fdivp','fdivr','fdivrp','fidiv','fidivr',
    'fcom','fcomp','fcompp','fucom','fucomp','fucompp','fcomi','fcomip','fucomi','fucomip',
    'ftst','fxam','frndint','fscale','fprem','fprem1','fsin','fcos','fsincos',
    'fptan','fpatan','fyl2x','fyl2xp1','f2xm1','fincstp','fdecstp',
    'fnstsw','fstsw','fnstcw','fstcw','fldcw','wait','sahf','lahf',
}


def code_symbols(text, pe, unit, allow_methods=False):
    """Upper bounds come from independent MAP ownership, not the native size."""
    section=next(s for s in pe.sections if s.Characteristics & 0x20)
    base=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
    contributions=[]
    points=set()
    for line in text.splitlines():
        match=re.match(r'\s*0001:([0-9a-fA-F]{8})\s+(.*)',line)
        if not match:
            continue
        offset=int(match[1],16)
        words=match[2].split()
        if len(words)>1 and any(w.startswith('M=') for w in words):
            owner=next(w[2:] for w in words if w.startswith('M='))
            if owner.lower()==unit.lower():
                contributions.append((base+offset,base+offset+int(words[0],16)))
        elif len(words)==1:
            points.add(base+offset)
    result={}
    for row in map_entries(text,pe):
        if row['segment']!=1 or not row['symbol'].lower().startswith(unit.lower()+'.'):
            continue
        name=row['symbol'][len(unit)+1:]
        # Unit initialization and anonymous linker symbols aren't mod helpers.
        name_pattern=r'[A-Za-z_][A-Za-z_0-9]*(?:\.[A-Za-z_][A-Za-z_0-9]*)*' if allow_methods else r'[A-Za-z_][A-Za-z_0-9]*'
        if name.lower()==unit.lower() or not re.fullmatch(name_pattern,name):
            continue
        address=row['address']
        owners=[(lo,hi) for lo,hi in contributions if lo<=address<hi]
        if len(owners)!=1 or address in result:
            raise LinkFailure('ambiguous_compiled_body_ownership',name)
        upper=min([owners[0][1]]+[p for p in points if address<p<owners[0][1]])
        result[address]={'name':name,'va':address,'upper_bound':upper}
    return result


def bounded_body(pe, address, upper, profile='graph', finally_handlers=()):
    """Walk reachable CFG up to MAP bounds; require contiguous complete bytes."""
    if profile not in ('graph','recovery'):
        raise ValueError('Unknown bounds profile')
    supported = INTEGER_OPS if profile=='graph' else RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | {'movsd','rep movsd'}
    if not address < upper or upper-address>65536:
        raise LinkFailure('compiled_map_bound_invalid')
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    raw=image_bytes(pe,address,upper-address)
    seh=None
    if profile=='recovery':
        from recovery_seh import finally_layout
        seh=finally_layout(pe,raw,address,upper,finally_handlers)
    pending=deque([address])
    if seh:
        pending.extend([seh['handler'],seh['continuation']])
    visited={}
    while pending:
        at=pending.popleft()
        if at in visited:
            continue
        if not address<=at<upper or len(visited)>=2048:
            raise LinkFailure('compiled_cfg_exceeds_map_bound',hex(at))
        ins=next(md.disasm(raw[at-address:],at,count=1),None)
        if ins is None or ins.address+ins.size>upper:
            raise LinkFailure('compiled_cfg_decode_failed',hex(at))
        if any(lo<at+ins.size and at<lo+previous.size for lo,previous in visited.items()):
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions',hex(at))
        if ins.mnemonic not in supported:
            raise LinkFailure('graph_instruction_not_supported',ins.mnemonic)
        # Exact recovery may contain D7's unrolled or counted record copies.
        # Admit only the implicit 32-bit string encodings, never SSE MOVSD,
        # segment/address/operand overrides or a generic REP instruction class.
        string_copy=(profile=='recovery' and
                     (ins.mnemonic,bytes(ins.bytes)) in (('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5')))
        if ins.mnemonic in ('movsd','rep movsd') and not string_copy:
            raise LinkFailure('recovery_movsd_encoding_not_supported')
        if any(op.type==X86_OP_MEM and op.mem.segment for op in ins.operands):
            if not string_copy and (not seh or at not in seh['fs_instructions']):
                raise LinkFailure('graph_segment_or_seh_reference')
        visited[at]=ins
        if ins.group(capstone.CS_GRP_RET):
            continue
        jump=ins.group(capstone.CS_GRP_JUMP)
        call=ins.group(capstone.CS_GRP_CALL)
        if jump or call:
            if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM:
                # An indirect CALL returns to fallthrough; an indirect JMP has
                # unknown intra-body edges and still needs a table proof.
                op=ins.operands[0] if len(ins.operands)==1 else None
                dynamic=(op is not None and op.size==4 and (op.type==X86_OP_REG or
                         (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))))
                if profile!='recovery' or not call or not dynamic:
                    raise LinkFailure('graph_indirect_control_flow')
            else:
                target=ins.operands[0].imm & 0xffffffff
                if address<=target<upper:
                    pending.append(target)
                elif jump and ins.mnemonic!='jmp':
                    raise LinkFailure('graph_conditional_edge_leaves_function')
                if ins.mnemonic=='jmp':
                    if seh and at==seh['handler'] and target==seh['runtime']:
                        pending.append(at+ins.size)
                    continue
        pending.append(at+ins.size)
    end=max(i.address+i.size for i in visited.values())
    cursor=address
    for at,ins in sorted(visited.items()):
        if at!=cursor:
            raise LinkFailure('compiled_cfg_gap_or_overlapping_instructions',hex(at))
        cursor+=ins.size
    code=raw[:end-address]
    if seh and (end!=seh['end'] or not set(seh['fs_instructions']).issubset(visited)):
        raise LinkFailure('recovery_seh_incomplete_owned_frame')
    instructions=decode(code,address)
    fields=address_fields(instructions,address,pe)
    if profile=='graph' and any(not f.relative for f in fields):
        raise LinkFailure('graph_image_data_requires_relocation_backend')
    # An image-looking immediate without a relocation is not guessed scalar.
    for ins in instructions:
        if not (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)):
            relocated_immediate=any(not f.relative and f.offset==ins.address-address+ins.imm_offset
                                    and f.kind=='image_immediate' for f in fields)
            if not relocated_immediate and any(op.type==X86_OP_IMM and image_contains(pe,op.imm & 0xffffffff) for op in ins.operands):
                raise LinkFailure('graph_unrelocated_image_immediate')
    closed_cfg(instructions,address,fields,finally_handlers if seh else ())
    return code,fields


def collect_graph(pe,symbols,roots):
    pending=deque(roots)
    bodies={}
    while pending:
        address=pending.popleft()
        if address in bodies:
            continue
        if address not in symbols:
            raise LinkFailure('graph_dependency_not_owned_pascal_symbol',hex(address))
        if len(bodies)>=256:
            raise LinkFailure('graph_body_limit')
        symbol=symbols[address]
        code,fields=bounded_body(pe,address,symbol['upper_bound'])
        bodies[address]={**symbol,'code':code,'fields':fields}
        for field in fields:
            if not address<=field.target<address+len(code):
                pending.append(field.target)
    return bodies


def relocate_body(body,placed_va,targets):
    code=bytearray(body['code'])
    start=body['va']
    patches=[]
    boundaries={i.address for i in decode(bytes(code),start)}
    for field in body['fields']:
        if not field.relative:
            raise LinkFailure('graph_absolute_relocation_not_supported')
        if start<=field.target<start+len(code):
            if field.target not in boundaries:
                raise LinkFailure('graph_internal_edge_not_instruction')
            target=placed_va+field.target-start
        elif field.target in targets:
            target=targets[field.target]
        else:
            raise LinkFailure('graph_unbound_dependency',hex(field.target))
        value=target-(placed_va+field.offset+field.width)
        low,high=-(1<<(field.width*8-1)),1<<(field.width*8-1)
        if not low<=value<high:
            raise LinkFailure('graph_branch_needs_encoding_expansion')
        code[field.offset:field.offset+field.width]=value.to_bytes(field.width,'little',signed=True)
        patches.append({'offset':field.offset,'width':field.width,'compiled_target':field.target,'placed_target':target})
    instructions=decode(bytes(code),placed_va)
    if [i.size for i in instructions]!=[i.size for i in decode(body['code'],start)]:
        raise LinkFailure('graph_relocation_changed_instruction_layout')
    return bytes(code),patches


def setter_contract(code,va):
    """Only a literal MOV [EAX+field], EDX/DX/DL; RET preserves all volatile
    registers and flags. No inferred procedure prototype is needed for this.
    """
    instructions=decode(code,va)
    if len(instructions)!=2 or instructions[-1].bytes!=b'\xc3':
        raise LinkFailure('adapter_original_is_not_pure_setter')
    ins=instructions[0]
    if ins.mnemonic!='mov' or len(ins.operands)!=2:
        raise LinkFailure('adapter_original_is_not_pure_setter')
    dest,source=ins.operands
    if (dest.type!=X86_OP_MEM or source.type!=X86_OP_REG or ins.reg_name(dest.mem.base)!='eax'
            or dest.mem.index or dest.mem.segment or dest.mem.disp<0
            or ins.reg_name(source.reg) not in ('edx','dx','dl')):
        raise LinkFailure('adapter_original_is_not_pure_setter')
    return {'kind':'preserve_pure_setter_volatile_and_flags',
            'derived_from_native_instructions':True,'preserved':['eax','edx','ecx','condition_flags'],
            'stack_arguments':0}


def setter_adapter(address,target):
    # All original inputs remain in registers when the compiled procedure is
    # called. This adapter supports no original stack arguments/results.
    return bytes.fromhex('9c505251')+b'\xe8'+struct.pack('<i',target-(address+9))+bytes.fromhex('595a589dc3')


def place_graph(data,index,rows,bodies,preserve_setters=False):
    native=load_pe(data)
    references=incoming_references(native,index)
    checks={}
    contracts={}
    occupied=[]
    for row in rows:
        va,size=row['va'],row['size']
        if any(lo<va+size and va<hi for lo,hi in occupied):
            raise LinkFailure('graph_replacement_entries_overlap')
        occupied.append((va,va+size))
        if sha(image_bytes(native,va,size))!=row['baseline_sha256']:
            raise LinkFailure('graph_baseline_entry_changed')
        checks[va]=check_entry(native,index,va,size,references)
        if preserve_setters:
            contracts[va]=setter_contract(image_bytes(native,va,size),va)
    blob=bytearray()
    offsets={}
    for address,body in sorted(bodies.items()):
        blob.extend(b'\x90'*((-len(blob))%16))
        offsets[address]=len(blob)
        blob.extend(body['code'])
    _,section=append_code_section(data,blob)
    targets={address:section['va']+offset for address,offset in offsets.items()}
    body_reports=[]
    for address,body in sorted(bodies.items()):
        linked,patches=relocate_body(body,targets[address],targets)
        offset=offsets[address]
        blob[offset:offset+len(linked)]=linked
        body_reports.append({'name':body['name'],'compiled_va':address,'placed_va':targets[address],
                             'size':len(linked),'compiled_sha256':sha(body['code']),
                             'placed_sha256':sha(linked),'patches':patches})
    entries={r['va']:targets[r['compiled_va']] for r in rows}
    if preserve_setters:
        for row in rows:
            blob.extend(b'\x90'*((-len(blob))%16))
            address=section['va']+len(blob)
            blob.extend(setter_adapter(address,targets[row['compiled_va']]))
            entries[row['va']]=address
    result,section=append_code_section(data,blob)
    placements=[]
    for row in rows:
        target=entries[row['va']]
        thunk=b'\xe9'+struct.pack('<i',target-(row['va']+5))+b'\x90'*(row['size']-5)
        offset=native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase)
        if offset!=row['file_offset']:
            raise LinkFailure('graph_entry_file_offset_changed')
        result[offset:offset+row['size']]=thunk
        placements.append({'name':row['name'],'entry_va':row['va'],'old_size':row['size'],
                           'placed_va':target,'compiled_body_placed_va':targets[row['compiled_va']],
                           'entry_thunk_hex':thunk.hex(),'entry_checks':checks[row['va']],
                           'native_entry_bytes_hex':image_bytes(native,row['va'],row['size']).hex(),
                           'adapter':contracts.get(row['va'])})
    final=load_pe(bytes(result))
    if image_bytes(final,section['va'],len(blob))!=bytes(blob):
        raise LinkFailure('graph_placed_bytes_changed')
    return bytes(result),{'section':section,'placements':placements,'bodies':body_reports}


def validate_source_contract(project,settings,candidates,allow_source_edits):
    baseline_sources=generate_source(candidates)
    for source in settings['sources']:
        path=inside(project,source['path'])
        baseline=baseline_sources[path.name].encode('utf-8')
        if sha(baseline)!=source['sha256']:
            raise ValueError('Generated baseline source contract changed')
        actual=path.read_bytes()
        if not allow_source_edits and sha(actual)!=source['sha256']:
            raise ValueError('Source edit requires --allow-source-edits')
        if path.suffix.lower()=='.dpr' and actual!=baseline:
            raise ValueError('Primitive project/export ABI changed')
        if path.suffix.lower()=='.pas' and actual.split(b'\nimplementation\n',1)[0]!=baseline.split(b'\nimplementation\n',1)[0]:
            raise ValueError('Primitive type/interface ABI changed')


def verify_placement(image,report,fixtures,worker):
    """Execute only opt-in, trusted edited source with explicit owned inputs.

    Static placement validation is not a memory sandbox. Arbitrary/untrusted
    Pascal, unbounded loops or pointer-chasing need a different test harness.
    """
    data=image.read_bytes()
    if sha(data)!=report['sha256']:
        raise ValueError('Graph verification image changed')
    pe=load_pe(data)
    section=report['section']
    blob=image_bytes(pe,section['va'],section['code_size'])
    roots={r['name']:r for r in report['placements']}
    if not fixtures or set(fixtures)-set(roots):
        raise ValueError('Graph CPU fixtures must select declared root entries')
    results=[]
    for name,fixture in fixtures.items():
        memory=fixture['memory_size']
        cases=fixture.get('cases',64)
        pointer=fixture['pointer_input']
        if type(memory)!=int or not 16<=memory<=131072 or type(cases)!=int or not 8<=cases<=4096 or type(pointer)!=bool:
            raise ValueError('Invalid graph CPU fixture')
        root=roots[name]
        payload=struct.pack('<IIIIIII',0xc3450002,root['entry_va']-pe.OPTIONAL_HEADER.ImageBase,
                            len(blob),memory,cases,int(pointer),root['placed_va']-section['va'])+blob
        plan=image.with_suffix('.'+name+'.cpu.bin')
        plan.write_bytes(payload)
        executed=subprocess.run([str(worker),str(image),str(plan)],capture_output=True,text=True,timeout=15)
        if executed.returncode:
            raise RuntimeError('Placed graph CPU verification failed: '+executed.stdout+executed.stderr)
        result=json.loads(executed.stdout)
        if not result.get('placed_graph_equal_to_relocated_compiler_graph') or result.get('completed_cases')!=cases:
            raise ValueError('Incomplete placed graph CPU verification')
        results.append({'name':name,'comparison':'declared_adapter_and_compiler_graph',
                        'fixture':fixture,'plan_sha256':sha(payload),**result})
        if fixture.get('compare_original'):
            if not root.get('adapter'):
                raise ValueError('Original comparison requires a native-contract setter adapter')
            original=bytes.fromhex(root['native_entry_bytes_hex'])
            setter_contract(original,root['entry_va'])
            payload=struct.pack('<IIIIII',0xc3450001,root['entry_va']-pe.OPTIONAL_HEADER.ImageBase,
                                len(original),memory,cases,int(pointer))+original
            plan=image.with_suffix('.'+name+'.original-cpu.bin')
            plan.write_bytes(payload)
            executed=subprocess.run([str(worker),str(image),str(plan)],capture_output=True,text=True,timeout=15)
            if executed.returncode:
                raise RuntimeError('Original versus modified setter CPU comparison failed: '+executed.stdout+executed.stderr)
            observation=json.loads(executed.stdout)
            if not observation.get('entry_thunk_equal_to_compiled_body') or observation.get('completed_cases')!=cases:
                raise ValueError('Incomplete original setter CPU comparison')
            results.append({'name':name,'comparison':'original_native_setter_in_bounded_tests',
                            'fixture':fixture,'plan_sha256':sha(payload),**observation})
    return {'worker_sha256':sha(worker.read_bytes()),'results':results,
            'scope':'Actual entry thunk versus declared adapter/compiler graph; optional original-setter comparison '
                    'in explicitly reported bounded cases, never all-input equivalence; '
                    'trusted source/fixtures only, process isolation is not a memory/security sandbox'}


def run(project,layer,names,index_path,output,allow_source_edits=False,fixtures=None,worker=None,preserve_setters=False):
    if output.exists() or output.with_suffix('.json').exists():
        raise ValueError('Graph output/report exists; preserve it and choose a new file')
    with job_lock(project):
        manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
        settings=next((s for s in manifest.get('pascal_layers',[]) if s.get('source_directory')=='pascal-'+layer),None)
        if not settings or settings.get('origin')=='stock_dcu':
            raise ValueError('Graph roots require a generated Pascal source layer')
        candidates_path=project/('build/'+layer+'-candidates.json')
        if layer=='primitives' and not candidates_path.exists():
            candidates_path=project/'build/primitive-candidates.json'
        candidates=json.loads(candidates_path.read_text(encoding='utf-8'))
        validate_source_contract(project,settings,candidates,allow_source_edits)
        if len(set(names))!=len(names) or not 1<=len(names)<=64:
            raise ValueError('Specify 1..64 distinct root functions')
        rows=[]
        for name in names:
            row=next((r for r in settings['functions'] if r['name']==name and r.get('origin')=='generated_pascal_template'),None)
            if row is None:
                raise ValueError('Root is not an accepted generated function: '+name)
            rows.append(dict(row))
        data=(project/'build/cossacks.exe').read_bytes()
        index_data=index_path.read_bytes()
        index=json.loads(index_data)
        if sha(data)!=TARGET or index['snapshot']['sha256']!=TARGET or sha(index_data)!=manifest['index_sha256']:
            raise ValueError('Graph baseline/index changed')
        report={'schema':2,'status':'compiling','baseline_sha256':TARGET,'layer':layer,'functions':names,
                'runtime_tested':False,'equivalence_proven':False,'whole_file_byte_exact':False,
                'scope':'Pinned generated root interface, NOT recovered original prototypes; optional instruction-derived '
                        'pure-setter register/flags adapters; transitive private Pascal integer CFGs and direct calls only; '
                        'no image data/imports/indirect control/SEH/x87; unknown indirect native entries remain a risk'}
        report_path=output.with_suffix('.json')
        report_path.parent.mkdir(parents=True,exist_ok=True)
        write_json(report_path,report)
        try:
            compiled=compile_pascal(project,settings)
            directory=inside(project,settings['source_directory'])
            text=(directory/'build'/Path(settings['output_image']).with_suffix('.map')).read_text(encoding='utf-8')
            units={r['unit'] for r in rows}
            if len(units)!=1:
                raise ValueError('All graph roots must belong to the same unit')
            symbols=code_symbols(text,compiled,next(iter(units)))
            for row in rows:
                row['compiled_va']=exported_body(compiled,row['name'])
                if symbols.get(row['compiled_va'],{}).get('name')!=row['name']:
                    raise LinkFailure('graph_export_map_identity_differs')
            bodies=collect_graph(compiled,symbols,[r['compiled_va'] for r in rows])
            result,placement=place_graph(data,index,rows,bodies,preserve_setters)
            if output.resolve() in {(ROOT/'game/cossacks.exe').resolve(),(project/'build/cossacks.exe').resolve()}:
                raise ValueError('Graph output cannot overwrite the baseline')
            output.write_bytes(result)
            report.update(status='experimental_edited_image_built',sha256=sha(result),output=str(output),**placement,
                          source_sha256={s['path']:sha(inside(project,s['path']).read_bytes()) for s in settings['sources']},
                          compiled_image_sha256=sha(compiled.__data__))
            if fixtures is not None:
                report['placed_graph_verification']=verify_placement(output,report,fixtures,worker)
        except (ValueError,RuntimeError,OSError) as error:
            report.update(status='failed',reason=getattr(error,'reason','graph_build_error'),error=str(error))
            raise
        finally:
            write_json(report_path,report)
    print(json.dumps({k:v for k,v in report.items() if k not in ('bodies','placements')},ensure_ascii=False,indent=2),flush=True)
    return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,required=True)
    parser.add_argument('--layer',default='primitives-fields')
    parser.add_argument('--function',action='append',required=True)
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--allow-source-edits',action='store_true')
    parser.add_argument('--preserve-setter-registers',action='store_true',help='Native MOV-setter contract adapter; rejects other roots')
    parser.add_argument('--cpu-fixtures',type=Path,help='Explicit trusted-source owned-input fixtures; not a sandbox')
    parser.add_argument('--worker',type=Path,default=ROOT/'.local/behavior-worker/pe_leaf_worker.exe')
    opts=parser.parse_args(args)
    fixtures=json.loads(opts.cpu_fixtures.read_text(encoding='utf-8')) if opts.cpu_fixtures else None
    return run(opts.project.resolve(),opts.layer,opts.function,opts.index.resolve(),opts.output.resolve(),
               opts.allow_source_edits,fixtures,opts.worker.resolve(),opts.preserve_setter_registers)


if __name__=='__main__':
    main()
