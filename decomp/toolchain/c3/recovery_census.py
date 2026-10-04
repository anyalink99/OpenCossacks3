"""Read-only mass recovery inventory, ranked by code bytes and dependencies.

An indexed span is a declared candidate boundary, not an original prototype.
Families and closed-CFG observations are scheduling evidence, not recovered
source, semantic equivalence, or permission to replace any body.
"""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import time

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_GRP_FPU

from address_link import (LinkFailure, address_fields, closed_cfg, decode,
                          image_bytes, image_contains, load_pe, sha)
from fixed_image import ROOT, TARGET, inside, pascal_sets, write_json


def inspect_body(pe,va,chunks,known_entries,handlers=()):
    features=set()
    calls=set()
    unresolved=set()
    instructions=[]
    if len(chunks)!=1 or chunks[0]['start']!=va:
        features.add('multi_span_or_nonentry_start')
    total=sum(part['end']-part['start'] for part in chunks)
    complete=True
    for part in chunks:
        lo,hi=part['start'],part['end']
        try:
            rows=decode(image_bytes(pe,lo,hi-lo),lo)
        except LinkFailure:
            features.add('incomplete_decode')
            complete=False
            continue
        instructions.extend(rows)
        for ins in rows:
            call=ins.group(capstone.CS_GRP_CALL)
            jump=ins.group(capstone.CS_GRP_JUMP)
            direct=bool((call or jump) and len(ins.operands)==1 and ins.operands[0].type==X86_OP_IMM)
            if call:
                features.add('direct_calls' if direct else 'indirect_calls')
            if jump:
                if not direct:
                    features.add('indirect_jumps')
                else:
                    target=ins.operands[0].imm & 0xffffffff
                    if ins.mnemonic!='jmp':
                        features.add('conditional_branches')
                    if lo<=target<=ins.address:
                        features.add('back_edges')
                    if not any(p['start']<=target<p['end'] for p in chunks):
                        features.add('external_tail_edges')
            if direct:
                target=ins.operands[0].imm & 0xffffffff
                if not any(p['start']<=target<p['end'] for p in chunks):
                    (calls if target in known_entries else unresolved).add(target)
            if ins.group(X86_GRP_FPU):
                features.add('x87')
            if ins.mnemonic in ('push','pop','leave'):
                features.add('stack')
            for op in ins.operands:
                if op.type==X86_OP_REG and ins.reg_name(op.reg) in ('esp','ebp'):
                    features.add('stack')
                if op.type==X86_OP_MEM:
                    if ins.reg_name(op.mem.base) in ('esp','ebp'):
                        features.add('stack')
                    if op.mem.segment:
                        features.add('segmented_memory_or_seh')
                    if op.mem.index:
                        features.add('indexed_memory')
                    if not op.mem.base and not op.mem.index:
                        features.add('absolute_memory')
                if (op.type==X86_OP_IMM and not call and not jump
                        and image_contains(pe,op.imm & 0xffffffff)):
                    features.add('image_immediate')
    cfg_status='not_one_contiguous_entry_span'
    if complete and len(chunks)==1 and chunks[0]['start']==va:
        try:
            fields=address_fields(instructions,va,pe)
            if any(not f.relative for f in fields):
                features.add('relocated_image_data')
            closed_cfg(instructions,va,fields,handlers)
            cfg_status='closed_under_supported_static_rules'
        except LinkFailure as error:
            cfg_status=error.reason
    elif not complete:
        cfg_status='incomplete_decode'
    return {'va':va,'declared_bytes':total,'instruction_count':len(instructions),
            'features':sorted(features),'cfg':cfg_status,
            'direct_dependencies':sorted(calls),'unresolved_direct_targets':sorted(unresolved)}


def strongly_connected(graph):
    """Iterative Kosaraju: no recursion-depth limit on the game's call graph."""
    visited=set()
    order=[]
    for root in sorted(graph):
        if root in visited:
            continue
        visited.add(root)
        stack=[(root,iter(sorted(graph[root])))]
        while stack:
            node,edges=stack[-1]
            target=next(edges,None)
            if target is None:
                order.append(node)
                stack.pop()
            elif target not in visited:
                visited.add(target)
                stack.append((target,iter(sorted(graph.get(target,())))))
    reverse=defaultdict(set)
    for node,edges in graph.items():
        for target in edges:
            reverse[target].add(node)
    visited=set()
    components=[]
    for root in reversed(order):
        if root in visited:
            continue
        pending=[root]
        visited.add(root)
        component=[]
        while pending:
            node=pending.pop()
            component.append(node)
            for target in reverse[node]:
                if target not in visited:
                    visited.add(target)
                    pending.append(target)
        components.append(sorted(component))
    return components


def summarize(rows,recovered,stock):
    remaining=[r for r in rows if r['va'] not in recovered and r['va'] not in stock]
    by_va={r['va']:r for r in rows}
    known=set(by_va)
    graph={r['va']:set(r['direct_dependencies']) & known for r in rows}
    reverse=defaultdict(set)
    for va,edges in graph.items():
        for target in edges:
            reverse[target].add(va)
    flags=defaultdict(lambda:{'bodies':0,'declared_bytes':0})
    signatures=defaultdict(lambda:{'bodies':0,'declared_bytes':0,'examples':[]})
    for row in remaining:
        for flag in row['features']:
            flags[flag]['bodies']+=1
            flags[flag]['declared_bytes']+=row['declared_bytes']
        signature=' + '.join(row['features']) or 'plain_register_leaf'
        group=signatures[signature]
        group['bodies']+=1
        group['declared_bytes']+=row['declared_bytes']
        group['examples'].append({'va':row['va'],'bytes':row['declared_bytes']})
    for group in signatures.values():
        group['examples']=sorted(group['examples'],key=lambda r:(-r['bytes'],r['va']))[:5]
    components=strongly_connected(graph)
    recursive=[c for c in components if len(c)>1 or c[0] in graph[c[0]]]
    recursive=sorted(recursive,key=lambda c:-sum(by_va[va]['declared_bytes'] for va in c))
    ready=[r for r in remaining if not (set(r['direct_dependencies'])-recovered-stock)
           and not r['unresolved_direct_targets']
           and not set(r['features']) & {'indirect_calls','indirect_jumps','multi_span_or_nonentry_start','incomplete_decode'}
           and r['cfg']=='closed_under_supported_static_rules']
    ranks=[]
    for row in remaining:
        callers=reverse[row['va']]
        ranks.append({'va':row['va'],'declared_bytes':row['declared_bytes'],
                      'indexed_direct_callers':len(callers),
                      'caller_declared_bytes':sum(by_va[v]['declared_bytes'] for v in callers),
                      'features':row['features'],'cfg':row['cfg']})
    return {'indexed_bodies':len(rows),'indexed_declared_bytes':sum(r['declared_bytes'] for r in rows),
            'remaining_bodies':len(remaining),'remaining_declared_bytes':sum(r['declared_bytes'] for r in remaining),
            'known_pascal_bodies':len(recovered & set(by_va)),'known_stock_dcu_bodies':len(stock & set(by_va)),
            'remaining_cfg_statuses':dict(Counter(r['cfg'] for r in remaining)),
            'overlapping_feature_totals':dict(flags),
            'families_by_declared_bytes':[{'signature':name,**stats} for name,stats in
                                         sorted(signatures.items(),key=lambda item:-item[1]['declared_bytes'])],
            'dependency_frontier':{'bodies':len(ready),'declared_bytes':sum(r['declared_bytes'] for r in ready),
                                   'description':'No unresolved direct callees; NOT source recovered or backend supported',
                                   'examples':sorted(ready,key=lambda r:(-r['declared_bytes'],r['va']))[:30]},
            'highest_dependency_leverage':sorted(ranks,key=lambda r:(-r['caller_declared_bytes'],-r['indexed_direct_callers'],r['va']))[:50],
            'recursive_components':{'count':len(recursive),'largest_by_declared_bytes':[
                {'bodies':len(c),'declared_bytes':sum(by_va[v]['declared_bytes'] for v in c),
                 'members':c[:50],'members_truncated':len(c)>50} for c in recursive[:20]]}}


def run(project,binary,index_path,output):
    if output.exists() or output.with_suffix('.jsonl').exists():
        raise ValueError('Census output exists; preserve it and choose a new report')
    started=time.monotonic()
    data=binary.read_bytes()
    index_data=index_path.read_bytes()
    index=json.loads(index_data)
    manifest_data=(project/'project.json').read_bytes()
    manifest=json.loads(manifest_data)
    if (sha(data)!=TARGET or manifest['original_sha256']!=TARGET or index['snapshot']['sha256']!=TARGET
            or sha(index_data)!=manifest['index_sha256']):
        raise ValueError('Census inputs refer to another image/index')
    recovered,stock=set(),set()
    for settings in pascal_sets(manifest):
        for source in settings['sources']:
            if sha(inside(project,source['path']).read_bytes())!=source['sha256']:
                raise ValueError('Census source pins changed; use a verified snapshot')
        group=stock if settings.get('origin')=='stock_dcu' else recovered
        group.update(r['va'] for r in settings['functions'])
    pe=load_pe(data)
    known={int(va) for va in index['ranges']}
    rows=[]
    for number,(address,row) in enumerate(sorted(index['ranges'].items(),key=lambda item:int(item[0])),1):
        rows.append(inspect_body(pe,int(address),row['chunks'],known))
        if number%2000==0:
            print('Census: %d/%d indexed entries inspected'%(number,len(known)),flush=True)
    report={'schema':1,'reference_sha256':TARGET,'index_sha256':sha(index_data),'project_sha256':sha(manifest_data),
            'seconds':round(time.monotonic()-started,3),**summarize(rows,recovered,stock),
            'claim':'Read-only scheduling census, not source/prototype/equivalence recovery. Declared bytes may '
                    'overlap through shared tails; feature byte totals overlap and are not PE coverage.',
            'recovered_new_bodies':0,'runtime_tested':False}
    output.parent.mkdir(parents=True,exist_ok=True)
    with output.with_suffix('.jsonl').open('w',encoding='utf-8',newline='\n') as stream:
        for row in rows:
            stream.write(json.dumps(row,separators=(',',':'))+'\n')
    report['candidate_rows_sha256']=sha(output.with_suffix('.jsonl').read_bytes())
    write_json(output,report)
    print(json.dumps({k:report[k] for k in ('indexed_bodies','remaining_bodies','known_pascal_bodies','known_stock_dcu_bodies','seconds','remaining_cfg_statuses')},indent=2),flush=True)
    return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'recovered')
    parser.add_argument('--binary',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--output',type=Path,required=True)
    opts=parser.parse_args(args)
    run(opts.project.resolve(),opts.binary.resolve(),opts.index.resolve(),opts.output.resolve())


if __name__=='__main__':
    main()
