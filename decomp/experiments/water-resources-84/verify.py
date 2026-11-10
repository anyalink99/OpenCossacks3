"""Complete proofs, ownership, native ABI, source layouts and corrupt refusals."""
from pathlib import Path
import argparse,bisect,copy,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Water84 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
contracts=build.load('_water84_contracts_verify',EXP/'water84_contracts.py')
from address_link import sha,decode,replay_link,image_bytes,load_pe,relocation_types
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def proof(q):
    return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})

def ownership(rows,index):
    intervals=sorted((q['va'],q['va']+q['size'])for q in rows);starts=[a for a,b in intervals]
    for i,(a,b)in enumerate(intervals):assert a<b and(not i or intervals[i-1][1]<=a)
    def overlaps(lo,hi):
        j=max(0,bisect.bisect_right(starts,lo)-1)
        while j<len(intervals)and intervals[j][0]<hi:
            a,b=intervals[j]
            if lo<b:yield a
            j+=1
    for key,value in index['ranges'].items():
        for chunk in value['chunks']:
            for at in overlaps(chunk['start'],chunk['end']):assert at==int(key),'Foreign indexed owner'
    manifest=json.loads((D/'recovered/project.json').read_bytes())
    for layer in [manifest['pascal']]+manifest.get('pascal_layers',[]):
        if layer.get('module')==build.MODULE:continue
        for row in layer.get('functions',[]):assert not list(overlaps(row['va'],row['va']+row['size'])),'Installed overlap'
    for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
        if row['va']in starts:
            assert 'decomp/experiments/water-resources-84/proof.json'in row['proof_sources'];continue
        for lo,hi in row['ranges']:assert not list(overlaps(lo,hi)),'Accepted overlap'

def prepare(report,c,n,index,names):
    rows=report['functions'];ownership(rows,index)
    for q in rows:
        code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native'])
        q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),
                 instruction_sizes=[i.size for i in decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']]if q['graph']['frames']else[],
                 native_chunks=[dict(start=q['va'],end=q['va']+q['size'])])
        assert replay_link(code,q['compiled_va'],c,q['va'],proof(q))==raw
    assert len(rows)==build.COUNT and sum(q['indexed_bytes']for q in rows)==build.INDEXED
    assert sum(q['size']for q in rows)==build.FULL and sum(q['outside_index_bytes']for q in rows)==build.OUTSIDE
    report['ABI']=contracts.abi(n,index,rows)

def mutate(pe,at,value):
    raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))

class MissingRelocation:
    def __init__(self,pe,at):
        self.pe=pe;self._c3_relocation_types=dict(relocation_types(pe));self._c3_relocation_types.pop(at,None)
    def __getattr__(self,name):return getattr(self.pe,name)

def negatives(c,n,index,report,names,bindings):
    checks=[]
    def reject(label,action):
        try:action()
        except(ValueError,AssertionError,KeyError,StopIteration):checks.append(dict(case=label,rejected=True))
        else:raise AssertionError('Corrupt input accepted: '+label)
    for q in report['functions']:
        code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);label=q['symbol']
        reject('truncation_'+label,lambda q=q,code=code:replay_link(code[:-1],q['compiled_va'],c,q['va'],proof(q)))
        reject('opcode_'+label,lambda q=q,code=code:replay_link(bytes([code[0]^1])+code[1:],q['compiled_va'],c,q['va'],proof(q)))
        reject('MAP_cutoff_'+label,lambda q=q:build.prior.bound(c,q['compiled_va'],q['compiled_va']+q['size']-1,names['System.@HandleFinally']))
        call=next((p for p in q['patches']if p['kind']=='relative_branch'and p['compiled_target']in bindings),None)
        if call:
            wrong=dict(bindings);wrong[call['compiled_target']]^=4
            reject('callee_identity_'+label,lambda q=q,code=code,raw=raw,wrong=wrong:build.base.p.prove_body(code,q['compiled_va'],c,raw,q['va'],n,wrong,spans=[],finally_handlers=(0x404d1c,)))
        for frame in q['graph']['frames']:
            bad=mutate(c,frame['handler'],b'\xc3')
            reject('SEH_handler_'+label,lambda q=q,bad=bad:build.prior.bound(bad,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally']))
        for p in q['patches']:
            if p['kind']!='image_memory':continue
            missing=MissingRelocation(c,q['compiled_va']+p['offset'])
            reject('HIGHLOW_'+label+'_'+str(p['offset']),lambda q=q,code=code,raw=raw,missing=missing:build.base.p.prove_body(code,q['compiled_va'],missing,raw,q['va'],n,bindings,spans=[],finally_handlers=(0x404d1c,)))
    for ref in build.read('class-refs.json'):
        cv,=build.base.meta.vmts(c,ref['class_name']);cell=ref['native_cell'];label=ref['class_name']
        reject('class_cell_'+label,lambda ref=ref,cell=cell:build.prior.class_reference(c,mutate(n,cell,bytes(4)),ref,dict(bindings)))
        reject('class_HIGHLOW_'+label,lambda ref=ref,cell=cell:build.prior.class_reference(c,MissingRelocation(n,cell),ref,dict(bindings)))
        reject('borrowed_prefix_'+label,lambda ref=ref,cv=cv:build.prior.class_reference(mutate(c,cv-40,(ref['source_borrowed_prefix']+4).to_bytes(4,'little')),n,ref,dict(bindings)))
    for row in report['globals']:
        cell=row['native_cell'];label=row['symbol']
        reject('global_referent_'+label,lambda cell=cell:build.global_contracts(c,mutate(n,cell,(int.from_bytes(image_bytes(n,cell,4),'little')+4).to_bytes(4,'little')),names,dict(bindings)))
        reject('global_HIGHLOW_'+label,lambda cell=cell:build.global_contracts(c,MissingRelocation(n,cell),names,dict(bindings)))
    for row in report['scalars']:
        for side,pe,at in [('source',c,row['compiled_va']),('native',n,row['native_va'])]:
            bad=mutate(pe,at,bytes(4))
            reject('typed_scalar_payload_'+side,lambda bad=bad,side=side:build.load('_water84_scalar_negative',EXP/'scalar_contracts.py').pin(bad if side=='source'else c,bad if side=='native'else n,names,index,dict(bindings),build.read('scalar-constants.json')))
        wrong=copy.deepcopy(build.read('scalar-constants.json'));wrong[0]['width']=8
        reject('typed_scalar_width',lambda:build.load('_water84_scalar_width',EXP/'scalar_contracts.py').pin(c,n,names,index,dict(bindings),wrong))
        wrongindex=copy.deepcopy(index);wrongindex['ranges']['1']={'chunks':[dict(start=row['native_va'],end=row['native_va']+4)]}
        reject('typed_scalar_foreign_instruction_owner',lambda:build.load('_water84_scalar_owner',EXP/'scalar_contracts.py').pin(c,n,names,wrongindex,dict(bindings),build.read('scalar-constants.json')))
        section=n.get_section_by_rva(row['native_va']-n.OPTIONAL_HEADER.ImageBase);data=bytearray(n.__data__);off=section.get_file_offset()+36;data[off:off+4]=(section.Characteristics|0x80000000).to_bytes(4,'little');writable=load_pe(bytes(data))
        reject('typed_scalar_writable_native',lambda:build.load('_water84_scalar_writable',EXP/'scalar_contracts.py').pin(c,writable,names,index,dict(bindings),build.read('scalar-constants.json')))
        wrongbindings=dict(bindings);wrongbindings[row['compiled_va']]=row['native_va']+4
        reject('typed_scalar_conflicting_binding',lambda:build.load('_water84_scalar_binding',EXP/'scalar_contracts.py').pin(c,n,names,index,wrongbindings,build.read('scalar-constants.json')))
    bad=copy.deepcopy(index);q=report['functions'][0];bad['ranges']['1']={'chunks':[dict(start=q['va'],end=q['va']+1)]}
    reject('foreign_index_owner',lambda:ownership(report['functions'],bad))
    guard=build.load('_water84_fixture_negative',D/'experiments/asset-libraries-83/fixture_contracts.py');selected=build.read('api.json');first=selected[0]['va']
    program='procedure PatchEntry;begin Check(RVA+5<ImageSize);end;PatchEntry($'+format(first-0x400000,'X')+',@Model);'
    reject('fixture_overlapping_installed_body',lambda:guard.protect(program,ROOT,selected))
    reject('fixture_cannot_model_selected_body',lambda:guard.protect(program,ROOT,selected,modeled=[first]))
    for name in ['build.py','verify.py','edit_demo.py']:
        if not(EXP/name).exists():continue
        value=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
        assert value.returncode!=0 and 'Water84 requires enabled assertions'in value.stderr
        checks.append(dict(case='Python_O_'+name,rejected=True))
    return checks

def sources():
    paths=[p for p in(D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr')]+[D/'recovered'/name for name in build.read('shared-sources.json')]
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}

def inputs():
    paths=set(EXP.glob('*.py'))|{p for p in EXP.glob('*.json')if p.name not in('proof.json','inputs-sha256.json')}
    paths.update([EXP/'README.md',D/'recovered'/build.UNIT/'README.md'])
    paths.update(D/'recovered'/p for p in sources())
    paths.update([D/'experiments/scene-profiles-62/mapped_fixture.py',D/'experiments/asset-libraries-83/fixture_contracts.py'])
    for module in list(sys.modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            p=Path(value).resolve()
            if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
    return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def install(report,n,update):
    path=D/'recovered/project.json';m=json.loads(path.read_bytes())
    functions=[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
                    file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=proof(q))for q in report['functions']]
    layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,
               entry_point='AssetProbe84.dpr',output_image='AssetProbe84.dll',unit_directories=['pascal-scene-profiles','pascal-scene-resource-parameters'],functions=functions,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
    old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
    if update:
        assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
    else:assert old==[json.loads(ENC(layer))]

def cleanup(out):
    target=out.resolve();assert target.parent==Path(tempfile.gettempdir()).resolve()and target.name.startswith('c3-water84-proof-');shutil.rmtree(target)

def produce():
    report,c,n,index,names,bindings,out,cfg=build.run()
    try:
        prepare(report,c,n,index,names)
        report.update(schema=1,module=build.MODULE,accepted_count=build.COUNT,indexed_bytes=build.INDEXED,full_native_bytes=build.FULL,outside_index_bytes=build.OUTSIDE,sources=sources(),
                      negative_checks=negatives(c,n,index,report,names,bindings),real_source_layouts=contracts.layouts(out,cfg),
                      source_edit_demonstration=build.read('edit-demo.json')if(EXP/'edit-demo.json').exists()else None)
        return report,n
    finally:cleanup(out)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--install',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    initial_inputs=inputs()
    if not(a.draft or a.freeze):assert build.read('inputs-sha256.json')==initial_inputs
    report,n=produce()
    assert inputs()==initial_inputs,'Checker dependency closure changed during proof'
    if a.draft:
        (ROOT/'.local/water84-draft-proof.json').write_bytes(ENC(report))
        if a.install:install(report,n,True)
        print(json.dumps(dict(stage='draft',functions=build.COUNT,indexed_bytes=build.INDEXED,negative_checks=len(report['negative_checks']))),flush=True);return
    assert report['source_edit_demonstration']is not None;install(report,n,False)
    if a.freeze:
        assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else:assert build.read('proof.json')==json.loads(ENC(report))
    print(json.dumps(dict(functions=build.COUNT,indexed_bytes=build.INDEXED,full_bytes=build.FULL,negative_checks=len(report['negative_checks']),layouts=report['real_source_layouts']['checks'])),flush=True)
if __name__=='__main__':main()
