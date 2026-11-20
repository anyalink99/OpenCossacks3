"""Explain saved x86 proof artifacts without executing a producer or verifier."""
import argparse
from collections import Counter
import difflib
import hashlib
import json
from pathlib import Path

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG
from candidate_evidence import relative_file

ROOT = Path(__file__).resolve().parents[1]
REASONS = {
    'body_size_differs':'Recorded body extents differ. Inspect independently bounded chunks and the matching MAP; do not pad or truncate to force equality.',
    'instruction_boundaries_differ':'Compare decoded instruction lengths and declarations/compiler context before treating offsets as corresponding.',
    'unresolved_address_identity':'Establish the actual callee/global and symbol-plus-offset binding. Similar opcodes or names do not establish identity.',
    'non_address_bytes_differ':'Inspect constants, registers, stack locations and instruction selection after accounting for recorded relocations.',
    'address_operand_layout_differs':'Inspect relocation fields, operand widths and address access; do not normalize arbitrary immediates.',
    'unreachable_body_bytes':'Inspect all chunks, padding/data and exceptional control flow; an early return is not a body boundary.',
}


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def va(value):
    return value if isinstance(value, int) else int(value, 16)


def records(data):
    if isinstance(data, list):
        return [(f'/{i}', row, 'deferred') for i,row in enumerate(data)]
    rows = [(f'/functions/{i}',r,'accepted_record') for i,r in enumerate(data.get('functions', []))]
    deferred, prefix = data.get('deferred', []), '/deferred'
    if isinstance(deferred, dict):
        deferred, prefix = deferred.get('deferred', []), '/deferred/deferred'
    if not isinstance(deferred, list):
        raise ValueError('Unsupported deferred-record shape')
    return rows + [(f'{prefix}/{i}',r,'deferred') for i,r in enumerate(deferred)]


def archive_side(row, native, pins):
    key, hash_key = ('native','native_sha256') if native else ('code','compiled_sha256')
    if key not in row:
        return None
    entry = row.get('va' if native else 'compiled_va')
    if entry is None:
        return None
    graph = row.get('native_graph') if native else row.get('graph',row.get('compiled_cfg'))
    # A saved instruction inventory may leave inline tables/padding between runs.
    # Retain these bytes without inventing instructions for them.
    chunks=[dict(va=va(entry),hex=row[key],sha256=row.get(hash_key),kind='code')]
    if graph and isinstance(graph.get('instructions'),list) and graph['instructions']:
        raw=bytes.fromhex(row[key])
        if row.get(hash_key) and sha(raw)!=row[hash_key]:
            raise ValueError('Archived body hash mismatch')
        spans=[];cursor=0
        for off,size in graph['instructions']:
            if off<cursor or size<1 or off+size>len(raw):
                raise ValueError('Invalid saved instruction inventory')
            if off>cursor:spans.append((cursor,off,'unclassified'))
            if spans and spans[-1][2]=='code' and spans[-1][1]==off:
                spans[-1]=(spans[-1][0],off+size,'code')
            else:spans.append((off,off+size,'code'))
            cursor=off+size
        if cursor<len(raw):spans.append((cursor,len(raw),'unclassified'))
        chunks=[dict(va=va(entry)+a,hex=raw[a:b].hex(),sha256=sha(raw[a:b]),kind=kind) for a,b,kind in spans]
    return dict(entry=va(entry), module=dict(name='native' if native else 'compiled',
        sha256=pins.get('binary_sha256') if native else None),
        chunks=chunks,
        cfg=graph, reported_native_chunks=row.get('native_chunks') if native else None,
        extent_status='archived byte region; reported native chunks retained separately')


def instruction(ins, chunk):
    operands, shape, stack = [], [], []
    for op in ins.operands:
        if op.type == X86_OP_REG:
            name = ins.reg_name(op.reg)
            operands.append(dict(kind='register',name=name,width=op.size))
            shape.append(('register',name,op.size))
        elif op.type == X86_OP_IMM:
            operands.append(dict(kind='immediate',value=op.imm & 0xffffffff,width=op.size))
            shape.append(('immediate',op.size))
        elif op.type == X86_OP_MEM:
            mem = dict(kind='memory',base=ins.reg_name(op.mem.base),index=ins.reg_name(op.mem.index),
                       segment=ins.reg_name(op.mem.segment),scale=op.mem.scale,displacement=op.mem.disp,width=op.size)
            operands.append(mem)
            shape.append(('memory',mem['base'],mem['index'],mem['segment'],mem['scale'],op.size))
            if mem['base'] in ('esp','ebp'):
                stack.append(mem)
        else:
            operands.append(dict(kind='unsupported',type=op.type)); shape.append(('unsupported',op.type))
    read, written = ins.regs_access()
    control = ('call' if ins.group(capstone.CS_GRP_CALL) else
               'branch' if ins.group(capstone.CS_GRP_JUMP) else
               'return' if ins.group(capstone.CS_GRP_RET) else None)
    return dict(va=ins.address,chunk=chunk,size=ins.size,hex=ins.bytes.hex(),mnemonic=ins.mnemonic,
        operands_text=ins.op_str,operands=operands,registers_read=[ins.reg_name(r) for r in read],
        registers_written=[ins.reg_name(r) for r in written],stack_accesses=stack,
        control=control, direct_target=(operands[0]['value'] if control in ('call','branch') and
            len(operands)==1 and operands[0]['kind']=='immediate' else None)), (chunk,ins.mnemonic,tuple(shape))


def decode_side(side, label, gaps):
    if side is None:
        gaps.append(label+' bytes/extent unavailable')
        return None, []
    md = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32); md.detail=True
    chunks, instructions, shapes, seen = [], [], [], []
    for ci,chunk in enumerate(side.get('chunks', [])):
        raw = bytes.fromhex(chunk['hex']); at = va(chunk['va'])
        if not raw or at < 0 or at+len(raw)>0x100000000:
            raise ValueError(label+' invalid chunk range')
        if any(at < b and a < at+len(raw) for a,b in seen):
            raise ValueError(label+' overlapping chunks')
        seen.append((at,at+len(raw)))
        if chunk.get('sha256') is None:
            gaps.append(label+' chunk hash unavailable')
        elif sha(raw) != chunk['sha256']:
            raise ValueError(label+' chunk hash mismatch')
        item = dict(chunk,va=at,size=len(raw),decoded_bytes=0)
        kind = chunk.get('kind','code')
        if kind == 'code':
            for ins in md.disasm(raw,at):
                row, shape = instruction(ins,ci)
                instructions.append(row);shapes.append(shape);item['decoded_bytes']+=ins.size
            if item['decoded_bytes'] != len(raw):
                item['undecoded_hex']=raw[item['decoded_bytes']:].hex()
                gaps.append(label+' chunk has undecoded bytes; no resynchronization guessed')
        elif kind not in ('data','unclassified'):
            raise ValueError(label+' unsupported chunk kind')
        chunks.append(item)
    if not chunks:
        gaps.append(label+' has no chunks')
    if not side.get('cfg'):
        gaps.append(label+' saved CFG/exception evidence unavailable')
    if not (side.get('module') or {}).get('sha256'):
        gaps.append(label+' module identity unavailable')
    return dict(side,entry=va(side['entry']),chunks=chunks,instructions=instructions), shapes


def difference_kind(left, right):
    if left is None or right is None:
        return 'instruction only on one side'
    if left['control'] or right['control']:
        return 'control-transfer or target difference'
    if left['mnemonic'] != right['mnemonic']:
        return 'instruction difference'
    if left['stack_accesses'] != right['stack_accesses']:
        return 'stack location or width difference'
    if left['registers_read'] != right['registers_read'] or left['registers_written'] != right['registers_written']:
        return 'register usage difference'
    if any(o['kind']=='memory' for o in left['operands']+right['operands']):
        return 'memory operand or binding difference'
    if any(o['kind']=='immediate' for o in left['operands']+right['operands']):
        return 'numeric operand difference; no address identity assumed'
    return 'encoding difference'


def stack_summary(side):
    """Describe observed x86 stack operands without inferring variable identities."""
    instructions = side['instructions']
    entry = side['entry']
    frame = ([i['hex'] for i in instructions[:2]] in (['55', '8bec'], ['55', '89e5'])
             and instructions[0]['va'] == entry and instructions[1]['va'] == entry+1)
    if frame:
        frame = all('ebp' not in i['registers_written'] or i['mnemonic'] in ('pop', 'leave')
                    for i in instructions[2:])
    slots = Counter()
    cleanup = set()
    entry_pushes = []
    expected = entry
    for ins in instructions:
        if ins['mnemonic'] != 'push' or ins['va'] != expected or ins['operands'][0]['kind'] != 'register':
            break
        entry_pushes.append(ins['operands'][0]['name'])
        expected += ins['size']
    for ins in instructions:
        for op in ins['stack_accesses']:
            base, offset = op['base'], op['displacement']
            region = 'register_relative'
            if frame and base == 'ebp' and not op['index'] and not op['segment']:
                region = 'below_frame' if offset < 0 else 'above_frame_header' if offset >= 8 else 'frame_header'
            slots[base, offset, op['width'], op['index'] or '', op['scale'], op['segment'] or '', region] += 1
        if ins['mnemonic'] == 'ret':
            cleanup.add(ins['operands'][0]['value'] if ins['operands'] else 0)
    return dict(canonical_frame=frame, entry_register_pushes=entry_pushes, return_cleanup=sorted(cleanup),
                slots=[dict(base=b, offset=o, width=w, index=i, scale=s, segment=seg, region=area, occurrences=n)
                       for (b,o,w,i,s,seg,area), n in sorted(slots.items())])


def compare_stack(compiled, native):
    sides = {label: stack_summary(side) for label, side in (('compiled', compiled), ('native', native)) if side}
    fields = ('canonical_frame', 'entry_register_pushes', 'return_cleanup', 'slots')
    changed = [key for key in fields if sides['compiled'][key] != sides['native'][key]] if len(sides) == 2 else []
    return dict(sides=sides, differing_fields=changed, comparable=len(sides) == 2)


def compare_sides(compiled, native, cshape, nshape, bindings):
    left,right=compiled['instructions'],native['instructions']
    differences=[]
    # Shape is used ONLY to align display rows. Equality always compares raw bytes
    # and decoded operands, including constants, addresses and registers.
    matcher=difflib.SequenceMatcher(a=cshape,b=nshape,autojunk=False)
    for _,a,b,c,d in matcher.get_opcodes():
        for i in range(max(b-a,d-c)):
            li,ri=(a+i if a+i<b else None),(c+i if c+i<d else None)
            l,r=(left[li] if li is not None else None),(right[ri] if ri is not None else None)
            if l and r and (l['hex'],l['mnemonic'],l['operands'])==(r['hex'],r['mnemonic'],r['operands']):
                continue
            annotations=[]
            if l:
                offset=l['va']-compiled['entry']
                annotations=[dict(x,interpretation='recorded binding only; not revalidated or normalized') for x in bindings
                             if isinstance(x.get('offset'),int) and offset<=x['offset']<offset+l['size']]
            differences.append(dict(kind=difference_kind(l,r),compiled=l,native=r,recorded_bindings=annotations,
                compiled_context=left[max(0,(li if li is not None else a)-2):min(len(left),(li if li is not None else a)+3)],
                native_context=right[max(0,(ri if ri is not None else c)-2):min(len(right),(ri if ri is not None else c)+3)]))
    return differences


def explain(root, report_path, target, bundle_path=None, bundle_data=None):
    root=Path(root).resolve();gaps=[];inputs=[]
    def read(name,expected=None):
        raw=relative_file(root,name).read_bytes();actual=sha(raw)
        inputs.append(dict(path=name,sha256=actual))
        if expected is not None and actual!=expected:
            raise ValueError('Artifact hash mismatch: '+name)
        return raw
    raw=read(report_path);data=json.loads(raw)
    selected=[(p,r,k) for p,r,k in records(data) if 'va' in r and va(r['va'])==target]
    if len(selected)!=1:
        raise ValueError('Expected exactly one saved record at the selected VA; found '+str(len(selected)))
    pointer,row,kind=selected[0]
    original=dict(record=pointer,category=kind,**{k:row[k] for k in ('va','symbol','status','error','reason','compiled_size','native_size') if k in row})
    pins=data.get('pins',{}) if isinstance(data,dict) else {}
    sides={}
    bindings=row.get('patches',[]);context=None;artifacts=[]
    result=dict(schema=1,source_credit=0,original=original,inputs=inputs,
        diagnostic_status='partial',gaps=gaps,
        verdict_policy='Original verdict is unchanged. Rendering never grants acceptance or ownership.',
        alignment_policy='Heuristic instruction-shape alignment for display only; no operand normalization or similarity score.',
        tool_sha256=sha(Path(__file__).read_bytes()),decoder=dict(name='capstone',version=capstone.__version__))
    reason=str(row.get('error','')).split(':',1)[0]
    result['recorded_reason_guidance']=REASONS.get(reason,'Inspect the saved reason and its evidence; no root cause is inferred from an unfamiliar label.')
    try:
        sides={k:archive_side(row,k=='native',pins) for k in ('native','compiled')}
        if bundle_path or bundle_data is not None:
            if bundle_path and bundle_data is not None:raise ValueError('Select one archive bundle')
            bundle=json.loads(read(bundle_path)) if bundle_path else bundle_data
            if not isinstance(bundle,dict) or bundle.get('schema')!=1 or bundle.get('report_sha256')!=sha(raw) or bundle.get('record')!=pointer:
                raise ValueError('Bundle does not identify the selected report bytes and record')
            if bundle.get('association')!='recorded':
                gaps.append('Bundle association with the original attempt is unverified')
            sides=bundle['sides'];bindings=bundle.get('bindings',[]);context=bundle.get('compiler_context')
            artifacts=bundle.get('artifacts',[])
            if not isinstance(sides,dict) or not isinstance(bindings,list) or any(not isinstance(b,dict) for b in bindings):
                raise ValueError('Invalid bundle sides/bindings')
            for artifact in artifacts:
                if not artifact.get('sha256'):
                    raise ValueError('Artifact lacks expected hash')
                read(artifact['path'],artifact['sha256'])
        else:
            gaps.append('No auxiliary archive bundle supplied')
        if not pins.get('binary_sha256'):
            gaps.append('Original report does not record the native image identity')
        native_identity=(sides.get('native') or {}).get('module',{}).get('sha256')
        if pins.get('binary_sha256') and native_identity and native_identity!=pins['binary_sha256']:
            raise ValueError('Native module identity disagrees with original report')
        for role in ('native_image','compiled_image','map'):
            role_artifacts=[a for a in artifacts if a.get('role')==role]
            if len(role_artifacts)!=1:
                gaps.append(role+' artifact missing or ambiguous')
            elif role.endswith('_image'):
                module=(sides.get(role.split('_')[0]) or {}).get('module',{})
                if module.get('sha256')!=role_artifacts[0]['sha256']:
                    raise ValueError(role+' artifact/module identity mismatch')
        if context is None:
            gaps.append('Effective compiler/source/DCU context unavailable; no configuration inferred')
        elif not isinstance(context,dict):
            raise ValueError('Compiler context must be a record')
        elif context.get('unresolved') or context.get('conflicts'):
            gaps.append('Recorded compiler-context uncertainty/conflicts remain unresolved')
        compiled,cshape=decode_side(sides.get('compiled'),'compiled',gaps)
        native,nshape=decode_side(sides.get('native'),'native',gaps)
        result.update(sides=dict(compiled=compiled,native=native),recorded_bindings=bindings,
                      compiler_context=context, stack_comparison=compare_stack(compiled, native))
        if native and native['entry']!=target:
            raise ValueError('Native entry disagrees with selected report record')
        differences=compare_sides(compiled,native,cshape,nshape,bindings) if compiled and native else []
        region_differences=[]
        if compiled and native:
            for i in range(max(len(compiled['chunks']),len(native['chunks']))):
                a=compiled['chunks'][i] if i<len(compiled['chunks']) else None
                b=native['chunks'][i] if i<len(native['chunks']) else None
                left=bytes.fromhex(a['hex']) if a else b'';right=bytes.fromhex(b['hex']) if b else b''
                if left!=right:
                    first=next((j for j in range(min(len(left),len(right))) if left[j]!=right[j]),min(len(left),len(right)))
                    region_differences.append(dict(chunk_ordinal=i,compiled_va=a['va'] if a else None,
                        native_va=b['va'] if b else None,compiled_size=len(left),native_size=len(right),first_byte_offset=first,
                        interpretation='ordinal display pairing, not established chunk correspondence'))
        result.update(differences=differences,first_difference=differences[0] if differences else None,
                      raw_region_differences=region_differences)
        result['diagnostic_status']='partial' if gaps else 'rendered'
        result['coverage_note']='All supplied chunks and saved CFG/exception records retained. Their completeness and association are not independently proved by this renderer.'
        result['next_fact']=('Supply the identified missing/stale evidence before drawing a complete comparison.' if gaps else
                             'Inspect the first difference and recorded identities; use the original strict proof workflow for any correction.')
    except (ValueError,KeyError,OSError,TypeError) as error:
        result.update(diagnostic_status='blocked',error=str(error),sides=None,differences=[],first_difference=None,
                      stack_comparison=None,
                      next_fact='Repair the artifact identity/format discrepancy; do not interpret a partial decode as a match.')
    return result


def text_report(report):
    if 'attempt' in report:
        attempt=report['attempt']
        prefix=[f"Attempt: {attempt['id']}; process: {attempt['process_status']}; exit: {attempt['exit_code']}",
                'Archive: '+attempt['manifest'], 'Log: '+attempt['log']['path']]
        if 'original' not in report:
            return '\n'.join(prefix+['Diagnostics: partial; no per-body verdict inferred.']+
                             ['Missing: '+g for g in attempt['gaps']+report['gaps']]+['Next: '+report['next_fact']])
        return '\n'.join(prefix)+'\n'+text_report({k:v for k,v in report.items() if k!='attempt'})
    o=report['original']
    lines=[f"Original: {o['category']} {o.get('symbol','')} {o.get('error',o.get('status',o.get('reason','')))}",
           f"Diagnostics: {report['diagnostic_status']}; source credit: 0",report['verdict_policy']]
    lines.append('Recorded reason: '+report['recorded_reason_guidance'])
    if report.get('error'):lines.append('Blocked: '+report['error'])
    lines.extend('Missing: '+gap for gap in report['gaps'])
    for label,side in (report.get('sides') or {}).items():
        if side is None:continue
        lines.append(f"{label}: {len(side['chunks'])} supplied chunks, {len(side['instructions'])} decoded instructions; saved CFG: {bool(side.get('cfg'))}")
        for chunk in side['chunks']:
            lines.append(f"  {chunk['va']:08X} +{chunk['size']} {chunk.get('kind','code')}; decoded {chunk['decoded_bytes']} bytes")
    difference=report.get('first_difference')
    if difference:
        lines.append('First displayed difference: '+difference['kind'])
        for label in ('compiled','native'):
            lines.append(label+':')
            for ins in difference[label+'_context']:
                lines.append(f"  {ins['va']:08X} {ins['hex']:24} {ins['mnemonic']} {ins['operands_text']}")
        lines.append('Recorded binding annotations: '+json.dumps(difference['recorded_bindings']))
    else:
        lines.append('No decoded difference displayed; this is not an acceptance result.')
    stack = report.get('stack_comparison')
    if stack and stack['differing_fields']:
        lines.append('Observed stack differences: ' + ', '.join(stack['differing_fields']))
        for label, side in stack['sides'].items():
            lines.append(f"  {label}: {len(side['slots'])} access patterns, return cleanup {side['return_cleanup']}")
    lines.append('Next: '+report['next_fact'])
    lines.append('Use JSON for all instructions, differences, chunks, bindings and saved CFG/exception records.')
    return '\n'.join(lines)


def main(argv=None,root=ROOT):
    parser=argparse.ArgumentParser(description=__doc__)
    selected=parser.add_mutually_exclusive_group(required=True)
    selected.add_argument('--report');selected.add_argument('--attempt')
    parser.add_argument('--va',required=True,help='Native VA in hex')
    parser.add_argument('--bundle')
    parser.add_argument('--format',choices=('text','json'),default='text')
    args=parser.parse_args(argv)
    if args.attempt:
        if args.bundle:parser.error('--bundle is only for --report')
        from recovery_attempt import diagnose_attempt
        result=diagnose_attempt(root,args.attempt,va(args.va))
    else:result=explain(root,args.report,va(args.va),args.bundle)
    print(json.dumps(result,indent=2) if args.format=='json' else text_report(result))
    return 2 if result['diagnostic_status']=='blocked' else 0


if __name__=='__main__':
    raise SystemExit(main())
