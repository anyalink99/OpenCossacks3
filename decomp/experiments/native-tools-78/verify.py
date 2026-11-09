"""Whole source proofs, corrupt-input refusals and owned normal-path behavior."""
from pathlib import Path
import argparse,copy,json,shutil,sys,subprocess
if sys.flags.optimize:raise RuntimeError('Native tools78 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,fixture
from address_link import sha,decode,replay_link,image_bytes,load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()

def proof(q):
    return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})

def ownership(rows,index):
    spans=sorted((q['va'],q['va']+q['size'])for q in rows)
    for i,(a,b)in enumerate(spans):
        assert a<b and(not i or spans[i-1][1]<=a)
        for key,value in index['ranges'].items():
            if int(key)==a:continue
            assert not any(max(a,x['start'])<min(b,x['end'])for x in value['chunks']),'Foreign indexed owner'
    manifest=json.loads((D/'recovered/project.json').read_bytes())
    for layer in [manifest['pascal']]+manifest.get('pascal_layers',[]):
        if layer.get('module')==build.MODULE:continue
        for q in layer.get('functions',[]):assert not any(max(q['va'],a)<min(q['va']+q['size'],b)for a,b in spans),'Installed overlap'
    for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
        if row['va']in{q['va']for q in rows}:
            assert 'decomp/experiments/native-tools-78/proof.json'in row['proof_sources'];continue
        assert not any(max(x,a)<min(y,b)for x,y in row['ranges']for a,b in spans),'Accepted overlap'

def wire_contract(n,rows,schema=None,mapping=None):
    schema=build.read('wire-schema.json')if schema is None else schema
    mapping=build.read('mappings.json')if mapping is None else mapping
    fountain=next(q for q in rows if q['va']==0x87a0d8);instructions={i.address:i for i in decode(bytes.fromhex(fountain['native']),fountain['va'])}
    expected={'boolean':0x42955c,'integer':0x42a020,'byte':0x42a020,'single':0x429e48,'double_from_single':0x429e48,'raw':0x4294d4}
    for row in schema['fountain']:
        if row['kind']=='state_name_callback':
            ins=instructions[row['native_call']];assert ins.mnemonic=='call'and ins.op_str=='0x87a3dc';continue
        ins=instructions[row['native_read']];assert ins.mnemonic=='call'and ins.op_str==hex(expected[row['kind']])
        ins=instructions[row.get('native_store',row.get('native_buffer_lea'))]
        if row['kind']=='raw':
            assert ins.mnemonic=='lea'and ins.operands[1].mem.disp==row['offset']
            length=instructions[ins.address+ins.size];assert length.mnemonic=='mov'and length.op_str=='ecx, '+hex(row['width'])
        else:
            assert ins.mnemonic in('mov','fstp')and ins.operands[0].size==row['width']and ins.operands[0].mem.disp==row['offset']
    mapping_body=next(q for q in rows if q['va']==0x8a7eb0);ins=decode(bytes.fromhex(mapping_body['native']),mapping_body['va']);actual=[]
    for i,q in enumerate(ins):
        if q.mnemonic!='call'or q.op_str!='0x8a7c28':continue
        mode,push,key,command,receiver=ins[i-5:i]
        assert mode.mnemonic=='mov'and mode.operands[0].size==1 and push.mnemonic=='push'
        assert key.mnemonic==command.mnemonic==receiver.mnemonic=='mov'
        flag=mode.operands[1].mem.disp
        actual.append(dict(first=command.operands[1].imm,second=key.operands[1].imm,flag=flag,value=image_bytes(n,flag,1)[0]))
    assert actual==mapping['rows']and len(actual)==82
    return dict(native_fountain_actions=len(schema['fountain']),native_pair_rows=len(actual))

def prepare(report,c,n,index,names):
    rows=report['functions'];ownership(rows,index);report['wire_contract']=wire_contract(n,rows)
    for q in rows:
        code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);frames=q['graph'].get('frames',[])
        q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),
                 instruction_sizes=[i.size for i in decode(code,q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']]if frames else[],native_chunks=[dict(start=q['va'],end=q['va']+q['size'])])
        assert replay_link(code,q['compiled_va'],c,q['va'],proof(q))==raw
    assert len(rows)==3 and sum(q['indexed_bytes']for q in rows)==sum(q['size']for q in rows)==2666

def mutate(pe,at,value):
    raw=bytearray(pe.__data__);offset=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[offset:offset+len(value)]=value;return load_pe(bytes(raw))

class MissingRelocation:
    def __init__(self,pe,at):
        self.pe=pe;self._c3_relocation_types=dict(build.relocation_types(pe));self._c3_relocation_types.pop(at,None)
    def __getattr__(self,name):return getattr(self.pe,name)

def negatives(c,n,report,names,bindings,index):
    checks=[]
    def reject(label,action):
        try:action()
        except(ValueError,AssertionError,KeyError,StopIteration):checks.append(dict(case=label,rejected=True))
        else:raise AssertionError('Corrupt input accepted: '+label)
    for q in report['functions']:
        code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);at=q['compiled_va'];label=q['symbol']
        reject('truncation_'+label,lambda q=q,code=code:replay_link(code[:-1],q['compiled_va'],c,q['va'],proof(q)))
        reject('opcode_'+label,lambda q=q,code=code:replay_link(bytes([code[0]^1])+code[1:],q['compiled_va'],c,q['va'],proof(q)))
        wrong=dict(bindings);call=next(p for p in q['patches']if p['kind']=='relative_branch'and p['compiled_target']in wrong);wrong[call['compiled_target']]^=4
        reject('callee_identity_'+label,lambda q=q,code=code,raw=raw,wrong=wrong:build.base.p.prove_body(code,q['compiled_va'],c,raw,q['va'],n,wrong,finally_handlers=(0x404d1c,)))
        reject('MAP_cutoff_'+label,lambda q=q:build.bound(c,q['compiled_va'],q['compiled_va']+1,names['System.@HandleFinally'],q['size']>1024))
        for frame in q['graph'].get('frames',[]):
            at=frame['handler'];bad=mutate(c,at,b'\xc3')
            reject('SEH_handler_'+label,lambda q=q,bad=bad:build.bound(bad,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally']))
    source=names['LiveManagerReaders78.RegistryReference']
    reject('source_live_reference_marker',lambda:build.registry_contract(mutate(c,source,bytes(4)),n,names))
    reject('outer_reference_points_elsewhere',lambda:build.registry_contract(c,mutate(n,0x8fbfa0,(0x8f4d50).to_bytes(4,'little')),names))
    reject('inner_live_initial_value',lambda:build.registry_contract(c,mutate(n,0x8f4d4c,b'\x01\0\0\0'),names))
    reject('constructor_publishes_wrong_register',lambda:build.registry_contract(c,mutate(n,0x760795,bytes.fromhex('8938')),names))
    for at in [0x8fbfa0,0x760791]:
        reject('registry_missing_HIGHLOW_'+hex(at),lambda at=at:build.registry_contract(c,MissingRelocation(n,at),names))
    for row in report['borrowed_layouts']:
        bad=mutate(c,row['compiled_vmt']-40,(row['borrowed_prefix']+4).to_bytes(4,'little'))
        reject('borrowed_extent_'+row['name'],lambda bad=bad:build.layout_contracts(bad,n))
        if row.get('native_vmt'):
            bad=mutate(n,row['native_vmt']-40,(row['native_extent']+4).to_bytes(4,'little'))
            reject('native_owning_extent_'+row['name'],lambda bad=bad:build.layout_contracts(c,bad))
    schema=copy.deepcopy(build.read('wire-schema.json'));schema['fountain'][0]['offset']+=1
    reject('wire_field_offset',lambda:wire_contract(n,report['functions'],schema=schema))
    mapping=copy.deepcopy(build.read('mappings.json'));mapping['rows'][0]['value']^=1
    reject('wire_key_modifiers',lambda:wire_contract(n,report['functions'],mapping=mapping))
    bad=copy.deepcopy(index);q=report['functions'][0];bad['ranges']['1']={'chunks':[dict(start=q['va'],end=q['va']+1)]}
    reject('foreign_index_owner',lambda:ownership(report['functions'],bad))
    for filename in ['build.py','verify.py','edit_demo.py']:
        if not(EXP/filename).exists():continue
        result=subprocess.run([sys.executable,'-O',str(EXP/filename)],capture_output=True,text=True,timeout=15)
        assert result.returncode!=0 and 'Native tools78 requires enabled assertions'in result.stderr
        checks.append(dict(case='Python_O_'+filename,rejected=True))
    return checks

def sources():
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in('.pas','.dpr')}

def inputs():
    paths=set(EXP.glob('*.py'))|{EXP/x for x in ['api.json','targets.json','mappings.json','wire-schema.json','edit-demo.json']if(EXP/x).exists()}
    paths.update(D/'recovered'/x for x in sources())
    paths.add(D/'experiments/scene-profiles-62/mapped_fixture.py')
    for module in list(sys.modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            p=Path(value).resolve()
            if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
    return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def install(report,n,update):
    path=D/'recovered/project.json';m=json.loads(path.read_bytes())
    functions=[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=proof(q))for q in report['functions']]
    layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='PluginProbe.dpr',output_image='PluginProbe.dll',functions=functions,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
    old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
    if update:
        assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
    else:assert old==[json.loads(ENC(layer))]

def produce():
    report,c,n,index,names,bindings,out,cfg=build.run()
    try:
        prepare(report,c,n,index,names)
        report.update(schema=1,module=build.MODULE,accepted_count=3,indexed_bytes=2666,full_native_bytes=2666,outside_index_bytes=0,sources=sources(),
                      negative_checks=negatives(c,n,report,names,bindings,index),fixture=fixture.run(out,cfg,build.base.carrier_compile.compile_carrier,n),
                      source_edit_demonstration=build.read('edit-demo.json')if(EXP/'edit-demo.json').exists()else None)
        return report,n
    finally:shutil.rmtree(out)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--install',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    if not(a.draft or a.freeze):assert build.read('inputs-sha256.json')==inputs()
    report,n=produce()
    if a.draft:
        (ROOT/'.local/native-tools78-draft.json').write_bytes(ENC(report))
        if a.install:install(report,n,True)
        return
    assert report['source_edit_demonstration']is not None;install(report,n,False)
    if a.freeze:
        assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else:assert build.read('proof.json')==json.loads(ENC(report))
    print(json.dumps(dict(functions=3,indexed_bytes=2666,negative_checks=len(report['negative_checks']),source_CPU=report['fixture'])),flush=True)
if __name__=='__main__':main()
