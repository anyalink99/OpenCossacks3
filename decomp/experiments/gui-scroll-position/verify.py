"""Full unmodified checkers, ownership, negative cases and real-source fixtures."""
import argparse,copy,json,shutil,tempfile
from pathlib import Path
import build,fixture
from address_link import sha,replay_link,image_bytes,decode
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC

def sources():
    return {p.name:sha(p.read_bytes()) for p in sorted((D/'recovered'/build.UNIT).iterdir()) if p.suffix in ('.pas','.dpr')}

def inputs():
    paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
    if (EXP/'edit-demo.json').exists():paths.add(EXP/'edit-demo.json')
    paths.update(D/'recovered'/build.UNIT/p for p in sources())
    for module in list(__import__('sys').modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            p=Path(value).resolve()
            if p.suffix=='.py' and p.is_relative_to(D.resolve()):paths.add(p)
    return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def ownership(rows,index):
    spans=[(q['va'],q['va']+q['size']) for q in rows]
    assert spans==[(0x5a8c14,0x5a8c6e),(0x5a8c70,0x5a8d16)]
    def overlaps(lo,hi):return any(lo<b and a<hi for a,b in spans)
    for key,value in index['ranges'].items():
        for part in value['chunks']:
            if overlaps(part['start'],part['end']):assert int(key) in {a for a,b in spans}
    manifest=json.loads((D/'recovered/project.json').read_bytes())
    for layer in [manifest['pascal']]+manifest['pascal_layers']:
        if layer.get('module')!=build.MODULE:
            for row in layer.get('functions',[]):assert not overlaps(row['va'],row['va']+row['size'])
    for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
        if row['va'] in {a for a,b in spans}:
            assert 'decomp/experiments/gui-scroll-position/proof.json' in row['proof_sources']
        else:
            for lo,hi in row['ranges']:assert not overlaps(lo,hi)

def negatives(report,c,n,names,bindings,index):
    checks=[]
    def reject(label,fn):
        try:fn()
        except (ValueError,AssertionError,KeyError):checks.append(dict(case=label,rejected=True))
        else:raise AssertionError('Corrupt input accepted: '+label)
    for row in report['functions']:
        code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);at=row['compiled_va'];va=row['va'];pr=build.proof(row)
        prefix=row['symbol']
        reject(prefix+'_truncation',lambda:replay_link(code[:-1],at,c,va,pr))
        reject(prefix+'_opcode',lambda:replay_link(bytes([code[0]^1])+code[1:],at,c,va,pr))
        ins=next(i for i in decode(code,at) if any(o.type==3 and o.mem.disp==0x290 for o in i.operands))
        wrong=bytearray(code);wrong[ins.address-at+ins.disp_offset]^=4
        reject(prefix+'_field_offset',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings))
        branch=next(i for i in decode(code,at) if i.mnemonic=='je')
        wrong=bytearray(code);wrong[branch.address-at]^=1
        reject(prefix+'_orientation_branch',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings))
        reject(prefix+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
        reject(prefix+'_wrong_placement',lambda:replay_link(code,at,c,va+1,pr))
    setter=report['functions'][1];patch=next(p for p in setter['patches'] if p['literal_read'])
    bad=copy.deepcopy(c);off=c.get_offset_from_rva(patch['compiled_target']-c.OPTIONAL_HEADER.ImageBase)
    bad.set_bytes_at_offset(off,b'\x00\x00\x80\x3f')
    reject('changed_zero_literal',lambda:build.base.p.prove_body(bytes.fromhex(setter['code']),setter['compiled_va'],bad,bytes.fromhex(setter['native']),setter['va'],n,bindings))
    reject('replay_changed_zero_literal',lambda:replay_link(bytes.fromhex(setter['code']),setter['compiled_va'],bad,setter['va'],build.proof(setter)))
    wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=0x5a8c14,end=0x5a8c15)]}
    reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
    return checks

def install(report,n,update):
    p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
    for q in report['functions']:
        functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='ScrollPosition',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
            file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
    layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,
        source_directory=build.UNIT,entry_point='ScrollPositionProbe.dpr',output_image='ScrollPositionProbe.dll',functions=functions,
        sources=[dict(path=build.UNIT+'/'+k,sha256=v) for k,v in sorted(report['sources'].items())])
    layer.pop('skipped',None)
    layer['claim']='Two scalar Pascal bodies; borrowed GUI view, no owning lifetime or rendering claim'
    old=[q for q in m['pascal_layers'] if q.get('module')==build.MODULE]
    if update:
        assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers'] if q.get('module')!=build.MODULE]+[layer]
        p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
    else:assert old==[json.loads(ENC(layer))]

def produce():
    report,c,n,index,names,bindings,out,cfg=build.run()
    try:
        ownership(report['functions'],index)
        for row in report['functions']:
            assert not row['graph']['frames'] and not row['native_graph']['frames']
            assert all(i.mnemonic!='call' for i in decode(bytes.fromhex(row['native']),row['va']))
        patches=[p for p in report['functions'][1]['patches'] if p['literal_read']]
        assert len(patches)==2 and {p['native_target'] for p in patches}=={0x5a8d18}
        assert all(p['access_width']==4 and p['literal_read'] and p['evidence'].startswith('readonly_literal_') for p in patches)
        assert image_bytes(n,0x5a8d18,4)==bytes(4)
        report.update(schema=1,module=build.MODULE,accepted_count=2,indexed_bytes=256,full_native_bytes=256,outside_index_bytes=0,
            sources=sources(),negative_checks=negatives(report,c,n,names,bindings,index),
            native_calls=0,retained_data=[dict(va=0x5a8d18,size=4,kind='readonly_single_zero',sha256=sha(bytes(4)),source_credit=0)],
            real_source_layout_and_behavior=fixture.run(out,cfg,[('source','0')]),
            source_edit_demonstration='decomp/experiments/gui-scroll-position/edit-demo.json')
        archive=ROOT/'.local/gui-scroll-position/proof-archive';archive.mkdir(parents=True,exist_ok=True)
        saved=Path(tempfile.mkdtemp(prefix='proof-',dir=archive))
        shutil.copytree(out/build.UNIT,saved/build.UNIT)
        (saved/'proof.json').write_bytes(ENC(report))
        return report,n
    finally:build.cleanup(out)

def main():
    p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args()
    if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
    before=inputs();report,n=produce();assert inputs()==before
    if a.draft:
        folder=ROOT/'.local/gui-scroll-position';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
        if a.install:install(report,n,True)
    elif a.freeze:
        install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else:
        install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
    print(json.dumps(dict(passed=True,functions=2,indexed_bytes=256,negatives=len(report['negative_checks']),source_CPU=report['real_source_layout_and_behavior']['results'])),flush=True)
if __name__=='__main__':main()
