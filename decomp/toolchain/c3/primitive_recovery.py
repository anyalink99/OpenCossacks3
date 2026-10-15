"""Generate Pascal for entire verified primitive bodies, never ASM disguised as Pascal.

Unknown names/prototypes are retained as technical register-ABI wrappers. This
backend is deliberately narrow; the compiler, native ownership and exact full
body comparison are mandatory acceptance gates, not inferred semantic labels.
"""
import argparse
from collections import Counter
import copy
import json
import re
from pathlib import Path
import time

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from address_link import LinkFailure, decode, has_relocation, image_contains, load_pe, prove_body, sha
from fixed_image import (ROOT, TARGET, compile_pascal, exported_body, inside,
                         pascal_sets, write_json)
from batch_recovery import checkpoint, job_lock
from recovery_gate import FailureCache, candidate_key, compiler_context, preflight
from delphi_abi import frame_bit_test


def recognize(code, va, pe):
    instructions=decode(code,va)
    if instructions[-1].bytes != b'\xc3' or len(instructions)>8:
        return None
    if has_relocation(pe,va,len(code)):
        return None
    frame=frame_bit_test(instructions)
    if frame:
        return frame
    compound=recognize_fields(instructions[:-1])
    if compound:
        return compound
    if len(instructions)>2:
        return None
    if len(instructions)==1:
        return {'kind':'empty','declaration':'procedure {name};','body':''}
    ins=instructions[0]
    operands=ins.operands
    reg=lambda op: ins.reg_name(op.reg) if op.type==X86_OP_REG else ''
    make=lambda kind,heading,body: {'kind':kind,'declaration':heading,'body':body}
    if ins.mnemonic=='xor' and len(operands)==2 and reg(operands[0])==reg(operands[1])=='eax':
        return make('constant','function {name}: Cardinal;','Result := 0;')
    if ins.mnemonic=='mov' and len(operands)==2:
        dest,source=operands
        names={'eax':'Cardinal','al':'Byte','ax':'Word'}
        if reg(dest) in names and source.type==X86_OP_IMM and not image_contains(pe,source.imm & 0xffffffff):
            value=source.imm & ((1<<(dest.size*8))-1)
            return make('constant','function {name}: '+names[reg(dest)]+';','Result := $%X;'%value)
        if reg(dest)=='eax' and reg(source) in ('edx','ecx'):
            target='B' if reg(source)=='edx' else 'C'
            return make('register_value','function {name}(A, B, C: Cardinal): Cardinal;',
                        'Result := '+target+';')
    if len(operands)==2 and ins.mnemonic in ('mov','movzx'):
        dest,source=operands
        getter=source.type==X86_OP_MEM and reg(dest) in ('eax','al','ax')
        setter=dest.type==X86_OP_MEM and reg(source) in ('edx','dl','dx') and ins.mnemonic=='mov'
        memory=source if getter else dest if setter else None
        if memory is not None and ins.reg_name(memory.mem.base)=='eax' and not memory.mem.index and not memory.mem.segment:
            offset=memory.mem.disp
            types={1:('Byte','C3PU8'),2:('Word','C3PU16'),4:('Cardinal','C3PU32')}
            if 0<=offset<=65535 and memory.size in types:
                scalar,pointer=types[memory.size]
                field_type='C3Field%d_%04X'%(memory.size*8,offset)
                expression='P%s(A)^.Value'%field_type
                if getter:
                    result='Cardinal' if reg(dest)=='eax' else scalar
                    value=make('field_get','function {name}(A: Pointer): '+result+';',
                               'Result := '+expression+';')
                else:
                    value=make('field_set','procedure {name}(A: Pointer; Value: '+scalar+');',
                               expression+' := Value;')
                value['field']={'name':field_type,'offset':offset,'type':scalar}
                return value
    if len(operands)==1 and reg(operands[0])=='eax':
        expressions={'inc':'A + 1','dec':'A - 1','not':'not A','neg':'-A'}
        if ins.mnemonic in expressions:
            return make('unary','function {name}(A: Cardinal): Cardinal;',
                        'Result := '+expressions[ins.mnemonic]+';')
    if len(operands)==2 and reg(operands[0])=='eax':
        operators={'add':'+','sub':'-','and':'and','or':'or','xor':'xor','shl':'shl','shr':'shr'}
        if ins.mnemonic in operators:
            if reg(operands[1])=='edx' and ins.mnemonic not in ('shl','shr'):
                return make('binary','function {name}(A, B: Cardinal): Cardinal;',
                            'Result := A '+operators[ins.mnemonic]+' B;')
            if operands[1].type==X86_OP_IMM and not image_contains(pe,operands[1].imm & 0xffffffff):
                return make('scalar_arithmetic','function {name}(A: Cardinal): Cardinal;',
                            'Result := A '+operators[ins.mnemonic]+' $%X;'%(operands[1].imm & 0xffffffff))
    return None


def recognize_fields(instructions):
    """Direct Pascal field chains and constant assignments, no inferred calls."""
    if not instructions:
        return None
    pointer='A'
    fields=[]
    statements=[]
    for position,ins in enumerate(instructions):
        if ins.mnemonic not in ('mov','movzx') or len(ins.operands)!=2:
            return None
        dest,source=ins.operands
        getter=source.type==X86_OP_MEM and dest.type==X86_OP_REG and ins.reg_name(dest.reg) in ('eax','al','ax')
        constant_set=dest.type==X86_OP_MEM and source.type==X86_OP_IMM and ins.mnemonic=='mov'
        memory=source if getter else dest if constant_set else None
        if (memory is None or ins.reg_name(memory.mem.base)!='eax' or memory.mem.index or memory.mem.segment
                or not 0<=memory.mem.disp<=65535 or memory.size not in (1,2,4)):
            return None
        scalar={1:'Byte',2:'Word',4:'Cardinal'}[memory.size]
        name='C3Field%d_%04X'%(memory.size*8,memory.mem.disp)
        fields.append({'name':name,'offset':memory.mem.disp,'type':scalar})
        expression='P%s(%s)^.Value'%(name,pointer)
        if getter:
            if statements:
                return None
            if position<len(instructions)-1:
                if ins.mnemonic!='mov' or ins.reg_name(dest.reg)!='eax' or memory.size!=4:
                    return None
                pointer='Pointer('+expression+')'
            else:
                # Single nonconstant access uses the original primitive path;
                # this backend adds only the new compound family.
                if len(instructions)==1:
                    return None
                result='Cardinal' if ins.reg_name(dest.reg)=='eax' else scalar
                return {'kind':'field_chain','fields':fields,
                        'declaration':'function {name}(A: Pointer): '+result+';',
                        'body':'Result := '+expression+';'}
        else:
            if pointer!='A':
                return None
            value=source.imm & ((1<<(memory.size*8))-1)
            statements.append(expression+' := $%X;'%value)
    if statements:
        return {'kind':'constant_field_set','fields':fields,
                'declaration':'procedure {name}(A: Pointer);','body':'\n  '.join(statements)}
    return None


def generate_source(candidates):
    declarations,implementations,exports=[],[],[]
    fields={r['template']['field']['name']:r['template']['field'] for r in candidates
            if 'field' in r['template']}
    for row in candidates:
        for field in row['template'].get('fields',[]):
            fields[field['name']]=field
    records=[]
    for name,field in sorted(fields.items()):
        padding='    Padding: array[0..%d] of Byte;\n'%(field['offset']-1) if field['offset'] else ''
        records.append('  %s = packed record\n%s    Value: %s;\n  end;\n  P%s = ^%s;'%(
            name,padding,field['type'],name,name))
    for row in candidates:
        heading=row['template']['declaration'].format(name=row['name'])
        declarations.append(heading)
        implementations.append('// @native VA=$%08X; pattern=%s; not an original name/prototype\n%s\nbegin\n%s\nend;'%(
            row['va'],row['template']['kind'],heading,
            '  '+row['template']['body'] if row['template']['body'] else ''))
        exports.append(row['name'])
    unit=('unit C3NativePrimitives;\ninterface\ntype\n  C3PU8 = ^Byte;\n  C3PU16 = ^Word;\n'
          '  C3PU32 = ^Cardinal;\n'+ '\n'.join(records)+'\n'+ '\n'.join(declarations)+'\nimplementation\n'+
          '\n\n'.join(implementations)+'\nend.\n')
    project='library C3Primitives;\nuses C3NativePrimitives;\nexports\n  '+',\n  '.join(exports)+';\nbegin end.\n'
    return {'C3NativePrimitives.pas':unit,'C3Primitives.dpr':project}


def run(project, binary, index_path, limit=300, minimum_va=0x4b0000, layer='primitives', retry_failures=False):
    started=time.monotonic()
    with job_lock(project):
        manifest_path=project/'project.json'
        manifest=json.loads(manifest_path.read_text(encoding='utf-8'))
        original=binary.read_bytes()
        index=json.loads(index_path.read_text(encoding='utf-8'))
        if sha(original)!=TARGET or manifest['original_sha256']!=TARGET or index['snapshot']['sha256']!=TARGET:
            raise ValueError('Primitive inputs target another game')
        if not re.fullmatch(r'[a-z][a-z0-9-]{0,40}',layer):
            raise ValueError('Invalid primitive layer name')
        directory=project/('pascal-'+layer)
        if directory.exists():
            raise ValueError('Primitive source directory exists; preserve edits and use a new project')
        existing={r['va'] for s in pascal_sets(manifest) for r in s['functions']}
        native=load_pe(original)
        candidates=[]
        # Prefilter independently indexed complete bodies; never truncate at a
        # convenient first RET or use generated-source size as native ownership.
        for address,row in sorted(index['ranges'].items(),key=lambda item:int(item[0])):
            va=int(address)
            chunks=row['chunks']
            if va<minimum_va or va in existing or len(chunks)!=1 or chunks[0]['start']!=va:
                continue
            size=chunks[0]['end']-va
            if not 1<=size<=64:
                continue
            code=native.get_data(va-native.OPTIONAL_HEADER.ImageBase,size)
            try:
                template=recognize(code,va,native)
            except LinkFailure:
                continue
            if template:
                candidates.append({'name':'sub_%08X'%va,'va':va,'size':size,'template':template,
                                   'native_sha256':sha(code),
                                   'file_offset':native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)})
        # Do not fill the pilot with hundreds of empty event handlers simply
        # because they occur earlier in the binary. Prefer meaningful access
        # and arithmetic templates, then larger complete bodies within a kind.
        priorities={'frame_bit_test':0,'field_chain':0,'constant_field_set':0,'field_set':0,'field_get':1,'binary':2,'scalar_arithmetic':3,
                    'unary':4,'register_value':5,'constant':6,'empty':7}
        pool=len(candidates)
        ordered=sorted(candidates,key=lambda r:(priorities[r['template']['kind']],-r['size'],r['va']))
        if not ordered:
            raise ValueError('No complete native primitive candidates found')
        context={'binary_sha256':sha(original),'compiler':compiler_context(project,manifest['pascal'])}
        cache=FailureCache(project/'build/recovery-failures.json')
        candidates,skipped=[],[]
        for row in ordered:
            key=candidate_key(native,index,row['va'],generate_source([row]),context)
            row['failure_key']=key
            previous=cache.get(key,retry_failures)
            if previous:
                skipped.append({**previous,'cached':True,'pattern':row['template']['kind']})
                continue
            gate=preflight(native,index,row['va'])
            if gate['status']!='supported':
                negative={**gate,'name':row['name'],'pattern':row['template']['kind']}
                cache.put(key,negative)
                skipped.append(negative)
                continue
            candidates.append(row)
            if len(candidates)>=limit:
                break
        report_path=project/('build/'+layer+'-report.json')
        if not candidates:
            report={'schema':1,'status':'no_fresh_supported_candidates','layer':None,
                    'recognized_pool':pool,'candidates':0,'accepted_bodies':0,'accepted_native_bytes':0,
                    'cached_failures':sum(bool(r.get('cached')) for r in skipped),
                    'blocked_reasons':dict(Counter(r['reason'] for r in skipped)),
                    'accepted':[],'blocked':skipped,'runtime_tested':False}
            checkpoint(report_path,report)
            return report
        directory.mkdir()
        settings=copy.deepcopy(manifest['pascal'])
        settings.update(source_directory='pascal-'+layer,entry_point='C3Primitives.dpr',
                        output_image='C3Primitives.dll',functions=[],sources=[],skipped=[],
                        claim='Generated Pascal primitives; original prototypes/names are unknown; exact native bodies required')
        for name,source in generate_source(candidates).items():
            path=directory/name
            path.write_text(source,encoding='utf-8',newline='\n')
            settings['sources'].append({'path':'pascal-'+layer+'/'+name,'sha256':sha(path.read_bytes())})
        checkpoint(report_path,{'status':'compiling','candidates':len(candidates),'runtime_tested':False})
        try:
            compiled=compile_pascal(project,settings)
        except (RuntimeError,OSError,ValueError) as error:
            checkpoint(report_path,{'status':'compile_failed','detail':str(error),'runtime_tested':False})
            raise
        # Independent compiled bounds, never a prefix cut to native length.
        from graph_link import code_symbols, bounded_body
        symbols=code_symbols((directory/'build/C3Primitives.map').read_text(errors='replace'),compiled,'C3NativePrimitives')
        accepted,blocked=[],list(skipped)
        for row in candidates:
            try:
                target=exported_body(compiled,row['name'])
                if target not in symbols or symbols[target]['name'].lower()!=row['name'].lower():
                    raise LinkFailure('compiled_root_identity_ambiguous')
                code,_=bounded_body(compiled,target,symbols[target]['upper_bound'],profile='recovery')
                raw=native.get_data(row['va']-native.OPTIONAL_HEADER.ImageBase,row['size'])
                patches=prove_body(code,target,compiled,raw,row['va'],native,{})
                if patches or code!=raw:
                    raise LinkFailure('primitive_requires_address_dependencies')
                accepted.append({'name':row['name'],'unit':'C3NativePrimitives','va':row['va'],'size':row['size'],
                                 'file_offset':row['file_offset'],'baseline_sha256':sha(code),
                                 'instructions':len(decode(code,target)),'origin':'generated_pascal_template',
                                 'pattern':row['template']['kind']})
                cache.discard(row['failure_key'])
            except (ValueError,LinkFailure) as error:
                negative={'name':row['name'],'va':row['va'],'status':'rejected','stage':'compiled_body_proof',
                          'reason':getattr(error,'reason','export_failed'),'detail':str(error),'pattern':row['template']['kind']}
                blocked.append(negative)
                if isinstance(error,LinkFailure):
                    cache.put(row['failure_key'],negative)
        settings['functions'],settings['skipped']=accepted,blocked
        manifest.setdefault('pascal_layers',[]).append(settings)
        report={'schema':1,'status':'verified_candidates','seconds':round(time.monotonic()-started,3),
                'recognized_pool':pool,'candidates':len(candidates),'accepted_bodies':len(accepted),
                'cached_failures':sum(bool(r.get('cached')) for r in skipped),
                'accepted_native_bytes':sum(r['size'] for r in accepted),
                'accepted_patterns':dict(Counter(r['pattern'] for r in accepted)),
                'blocked_reasons':dict(Counter(r['reason'] for r in blocked)),
                'accepted':accepted,'blocked':blocked,'runtime_tested':False,
                'claim':settings['claim']}
        checkpoint(manifest_path,manifest)
        checkpoint(report_path,report)
        write_json(project/('build/'+layer+'-candidates.json'),candidates)
        print(json.dumps({k:v for k,v in report.items() if k not in ('accepted','blocked')},indent=2),flush=True)
        return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'.local/automation')
    parser.add_argument('--binary',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--limit',type=int,default=300)
    parser.add_argument('--minimum-va',type=lambda value:int(value,0),default=0x4b0000)
    parser.add_argument('--layer',default='primitives')
    parser.add_argument('--retry-failures',action='store_true',help='Retry unchanged cached negatives explicitly')
    opts=parser.parse_args(args)
    if not 1<=opts.limit<=5000:
        parser.error('--limit must be between 1 and 5000')
    run(opts.project.resolve(),opts.binary.resolve(),opts.index.resolve(),opts.limit,opts.minimum_va,opts.layer,opts.retry_failures)


if __name__=='__main__':
    main()
