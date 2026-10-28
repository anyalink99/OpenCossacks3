"""Fresh exact source proof for the six-body OSW search/copy increment."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
from address_link import image_bytes,replay_link,sha
from fixed_image import compile_pascal
EXP=build.EXP;D=build.D
sys.path.insert(0,str(EXP.parent/'save-replay-01'))
from runtime_identity import normalized

def encoded(value):return (json.dumps(value,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()

def sources():
    paths=['pascal-osw-search/'+x for x in ['C3OSWSearch.pas','SearchProbe.dpr','SearchChecks.dpr']]+['pascal-osw-graph/C3OSWGraph.pas']
    return {p:sha((D/'recovered'/p).read_bytes())for p in paths}

def link_proof(row):
    return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}

def fixture(out,settings):
    cfg=copy.deepcopy(settings);cfg.update(entry_point='SearchChecks.dpr',output_image='SearchChecks.exe')
    compile_pascal(out,cfg)
    result=subprocess.run([str(out/'src/build/SearchChecks.exe')],capture_output=True,text=True,timeout=35)
    if result.returncode:raise ValueError('Owned fixture failed: '+result.stdout+result.stderr)
    count=int(result.stdout.strip().rsplit(' ',1)[1]);assert count==347
    return {'checks':count,'scope':'owned ANSI character search, enabled enum selection, extended child paths, recursive copy and binary roundtrip; conventional bracket syntax uses an explicit index-parser callback; retained list storage uses the previous compiler model; no engine execution'}

def dependencies(report,c,n,index,names,entries):
    """Account for every external pinned call; all stock callees get full ABI spans."""
    selected={r['compiled_va']for r in report['functions']}
    used={p['compiled_target']:p['native_target']for r in report['functions']for p in r['patches']if p['evidence']=='pinned_symbol_binding'}
    stock=[];native=[]
    for at,target in sorted(used.items()):
        aliases=sorted(k for k,v in names.items()if v==at)
        assert aliases,hex(at)
        if at in selected:continue
        stock_names=[k for k in aliases if k.startswith(('System.','SysUtils.','Classes.'))]
        if stock_names:
            name=stock_names[0]
            upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
            code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code))
            a,layout=normalized(c,code,at);b,nlayout=normalized(n,original,target)
            assert a==b and layout==nlayout,name
            stock.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'native_sha256':sha(original),'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False,'bounds':'complete named compiler MAP span'})
        else:
            assert any(k.startswith('C3')for k in aliases),aliases
            native.append({'symbols':aliases,'native_va':target,'indexed_chunks':index['ranges'].get(str(target),{}).get('chunks',[]),'entry_prefix_bytes':32,'entry_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False})
    expected={'SysUtils.SameText','SysUtils.Trim','System.@LStrAddRef','System.@LStrLAsg','System.@LStrLen','System.@LStrPos','System.@LStrCopy','System.@LStrArrayClr','System.@LStrClr','System.@HandleFinally','System.@LStrAsg','System.@LStrCmp','System.@LStrToPChar'}
    assert {r['symbol']for r in stock}==expected
    assert len(stock)+len(native)+len(selected.intersection(used))==len(used)
    metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
    for row in report['classes']:
        original=next(r for r in metadata['classes']if r['name']==row['name'])
        assert row['size']==original['size']and row['parent']==original['parent_name']
        row['native_vmt_header_sha256']=sha(image_bytes(n,row['native_header'],76))
        row['native_managed_fields']=original['managed_fields']
    return {'stock_abi_spans':stock,'retained_static_calls':native,'all_external_pinned_calls_accounted':True,'compiler_only_facades_and_vmt_never_installed':True}

def outside_owners(report):
    """The fixed index stops before the independently registered cleanup tail."""
    rows=[]
    for r in report['functions']:
        if not r['outside_index_bytes']:continue
        assert r['va']==0x895b5c and r['size']==498 and r['indexed_bytes']==482
        frame=r['native_graph']['frames'][0]
        assert len(r['native_graph']['frames'])==1 and frame['handler']==0x895d3e and frame['continuation']==0x895d45
        assert r['native_graph']['end']==0x895d4e
        rows.append({'va':r['va'],'outside_bytes':16,'basis':'original entry/index ownership plus FS-registered cleanup thunk, complete native CFG, compiler MAP and closed CFG','handler':frame['handler'],'continuation':frame['continuation'],'end':r['native_graph']['end']})
    assert len(rows)==1
    return rows

def negatives(report,c,n,bindings):
    rows=[]
    def reject(case,fn):
        try:fn()
        except (ValueError,AssertionError)as e:rows.append({'case':case,'rejected':True,'reason':str(e)})
        else:raise ValueError('Invalid proof accepted: '+case)
    for r in report['functions']:
        code=bytes.fromhex(r['compiled_code']);at=r['compiled_va']
        reject('truncated_'+format(r['va'],'08x'),lambda r=r,code=code,at=at:replay_link(code[:-1],at,c,r['va'],link_proof(r)))
        reject('changed_opcode_'+format(r['va'],'08x'),lambda r=r,code=code,at=at:build.p.prove_body(b'\x90'+code[1:],at,c,bytes.fromhex(r['native_code']),r['va'],n,bindings,finally_handlers=(0x404d1c,)))
        external=[p for p in r['patches']if p['compiled_target']in bindings]
        assert external
        bad=dict(bindings);bad[external[0]['compiled_target']]+=1
        reject('wrong_named_binding_'+format(r['va'],'08x'),lambda r=r,code=code,at=at,bad=bad:build.p.prove_body(code,at,c,bytes.fromhex(r['native_code']),r['va'],n,bad,finally_handlers=(0x404d1c,)))
    r=next(r for r in report['functions']if r['va']==0x895b5c);at=r['compiled_va'];upper=r['map_bounds']['upper_bound'];rt=r['compiled_finally_handlers'][0]
    reject('wrong_finally_runtime',lambda:build.bounded(c,at,upper,rt+1,1))
    reject('wrong_frame_count',lambda:build.bounded(c,at,upper,rt,2))
    reject('missing_cleanup_return',lambda:build.bounded(c,at,at+r['size']-1,rt,1))
    wrong=copy.deepcopy(report);next(r for r in wrong['functions']if r['va']==0x895b5c)['native_graph']['frames'][0]['handler']+=1
    reject('outside_owner_handler_changed',lambda:outside_owners(wrong))
    assert len(rows)==22
    return rows

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    if not a.freeze:
        for path,digest in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
            assert Path(path).suffix.lower()not in {'.dll','.exe','.dcu','.drc','.map','.log','.bin'}
            assert sha((EXP/path).read_bytes())==digest,path
    report,c,n,index,names,bindings,out,settings,entries=build.run()
    assert len(report['functions'])==6 and all(r['status']=='proved'for r in report['functions'])
    for row in report['functions']:
        row.update(name=row['map_symbol'].split('.',1)[1],status='full_pascal_exact',indexed_bytes=sum(x['end']-x['start']for x in row['native_chunks']))
        row['outside_index_bytes']=row['size']-row['indexed_bytes']
        for va,span in index['ranges'].items():
            if int(va)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in span['chunks'])
    report.update(schema=1,batch=6,accepted_count=6,deferred=json.loads((EXP/'selection.json').read_bytes())['deferred'],sources=sources(),dependencies=dependencies(report,c,n,index,names,entries),outside_index_owners=outside_owners(report),negative_checks=negatives(report,c,n,bindings),fixture=fixture(out,settings))
    if a.freeze:(EXP/'proof.json').write_bytes(encoded(report))
    else:
        assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(report)),'Fresh complete proof differs'
        manifest=json.loads((D/'recovered/project.json').read_bytes());layer=next(r for r in manifest['pascal_layers']if r.get('module')=='object-graph-06')
        assert len(layer['functions'])==6
        assert {r['path']:r['sha256']for r in layer['sources']}==report['sources']
        for row in report['functions']:assert next(r for r in layer['functions']if r['va']==row['va'])['link_proof']==link_proof(row)
    print(json.dumps({'status':'passed','accepted':6,'indexed_bytes':sum(r['indexed_bytes']for r in report['functions']),'full_bytes':sum(r['size']for r in report['functions']),'fixture':report['fixture'],'negative_checks':len(report['negative_checks']),'full_stock_abi_spans':len(report['dependencies']['stock_abi_spans'])}))
if __name__=='__main__':main()
