"""Recompile the complete loader, prove all bytes/CFG and execute owned fixtures."""
import argparse,copy,importlib.util,json,subprocess,sys
from pathlib import Path
import build
from address_link import address_fields,image_bytes,load_pe,replay_link,sha
from fixed_image import compile_pascal
EXP=build.EXP;D=build.D;ROOT=build.root

def encoded(x):return (json.dumps(x,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()
def sources():
    rows=[*('pascal-map-loader/'+n for n in ['C3MapLoadNative.pas','LoadMapStream.inc','LoaderProbe.dpr']),
          'pascal-map-io/C3MapNative.pas']
    return {n:sha((D/'recovered'/n).read_bytes())for n in rows}
def link_proof(row):
    return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}
def fixture(out,settings):
    cfg=copy.deepcopy(settings);cfg.update(entry_point='LoaderChecks.dpr',output_image='LoaderChecks.exe')
    compile_pascal(out,cfg)
    result=subprocess.run([str(out/'src/build/LoaderChecks.exe')],capture_output=True,text=True,timeout=40)
    if result.returncode:raise ValueError('Owned loader fixture failed: '+result.stdout+result.stderr)
    checks=int(result.stdout.strip().rsplit(' ',1)[1]);assert checks>200
    return {'checks':checks,'scope':'owned synthetic graphs, memory streams, explicit native callbacks and offscreen VCL bitmaps; no engine process, real assets or natural rendering'}
def negatives(row,c,n,bindings):
    checks=[];code=bytes.fromhex(row['compiled_code']);orig=bytes.fromhex(row['native_code']);at=row['compiled_va'];upper=row['map_bounds']['upper_bound'];runtime=row['compiled_finally_handlers'][0]
    def reject(case,fn):
        try:fn()
        except (ValueError,AssertionError)as e:checks.append({'case':case,'rejected':True,'reason':str(e)})
        else:raise ValueError('Invalid proof accepted: '+case)
    changed=bytearray(code);changed[code.index(b'\xb9\x20\x00\x00\x00')+1]=31
    reject('changed_identity_wire_width',lambda:build.p.prove_body(bytes(changed),at,c,orig,row['va'],n,bindings,finally_handlers=(0x404d1c,)))
    for count in [1,2,3,5]:reject('wrong_frame_count_'+str(count),lambda count=count:build.bounded(c,at,upper,runtime,count))
    reject('wrong_finally_runtime',lambda:build.bounded(c,at,upper,runtime+1,4))
    reject('missing_final_return',lambda:build.bounded(c,at,at+len(code)-1,runtime,4))
    for i,frame in enumerate(row['graph']['frames']):
        clone=load_pe(c.__data__);clone.set_bytes_at_rva(frame['handler']-1-clone.OPTIONAL_HEADER.ImageBase,b'\x90')
        reject('missing_cleanup_return_'+str(i),lambda clone=clone:build.bounded(clone,at,upper,runtime,4))
    reject('baseline_byte_changed',lambda:replay_link(code[:-1]+b'\x90',at,c,row['va'],link_proof(row)))
    field=next(f for f in address_fields(build.p.decode(code,at),at,c)if f.kind=='relative_branch'and not at<=f.target<at+len(code))
    changed=bytearray(code);changed[field.offset]^=1
    reject('edited_native_call_target',lambda:replay_link(bytes(changed),at,c,row['va'],link_proof(row),True))
    return checks

def stock(report,c,n,names,entries):
    sys.path.insert(0,str(EXP.parent/'save-replay-01'))
    from runtime_identity import normalized
    used={q['compiled_target']for r in report['functions']for q in r['patches']};rows=[]
    for name,target in report['bindings'].items():
        if name.startswith('C3')or name not in names or names[name]not in used:continue
        at=names[name];upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
        code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code))
        a,layout=normalized(c,code,at);b,other=normalized(n,original,target)
        if a!=b or layout!=other:raise ValueError('Stock ABI span differs: '+name)
        rows.append({'symbol':name,'native_entry':target,'compiled_map_span':len(code),'native_sha256':sha(original),
                     'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False})
    assert len(rows)>=10
    return rows

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    if not a.freeze:
        for path,h in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
            assert Path(path).suffix.lower() not in ['.dcu','.drc','.dll','.exe','.map','.log','.bin'], 'Generated input is not portable: '+path
            assert sha((EXP/path).read_bytes())==h,path
    r,c,n,index,names,bindings,out,settings,entries=build.run();row=r['functions'][0]
    assert row['status']=='proved'and row['size']==5317
    row['status']='full_pascal_exact';row['indexed_bytes']=sum(x['end']-x['start']for x in row['native_chunks']);row['outside_index_bytes']=row['size']-row['indexed_bytes']
    assert row['indexed_bytes']==3984 and row['outside_index_bytes']==1333
    for va,span in index['ranges'].items():
        if int(va)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in span['chunks'])
    r.update(schema=1,batch=3,accepted_count=1,sources=sources(),stock_abi_spans=stock(r,c,n,names,entries),
             negative_checks=negatives(row,c,n,bindings),fixture=fixture(out,settings))
    used={q['compiled_target']for q in row['patches']};boundaries=[]
    for name,va in r['bindings'].items():
        if not name.startswith('C3')or name not in names or names[name]not in used:continue
        if name in ['C3MapLoadNative.DeltaTime','C3MapLoadNative.PrepareEnabled']:
            sec=n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase);assert sec.Characteristics&0x80000000
            boundaries.append({'symbol':name,'native_va':va,'borrowed_pointer_slot_width':4,'pointee_width':4 if name.endswith('DeltaTime')else 1,'source_credit':False});continue
        chunks=index['ranges'].get(str(va),{}).get('chunks');assert chunks, name
        boundaries.append({'symbol':name,'native_va':va,'native_chunks':chunks,'chunk_hashes':[sha(image_bytes(n,x['start'],x['end']-x['start']))for x in chunks],'source_credit':False})
    r['native_boundaries']=boundaries
    if a.freeze:(EXP/'proof.json').write_bytes(encoded(r))
    else:
        assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh proof differs'
        manifest=json.loads((D/'recovered/project.json').read_bytes());layer=next(l for l in manifest['pascal_layers']if l.get('module')=='save-replay-03')
        assert {q['path']:q['sha256']for q in layer['sources']}==r['sources']
        assert len(layer['functions'])==1 and layer['functions'][0]['va']==row['va']
        assert layer['functions'][0]['link_proof']==link_proof(row)
    print(json.dumps({'status':'passed','accepted':1,'indexed_bytes':3984,'outside_index_bytes':1333,'fixture_checks':r['fixture']['checks'],'negative_checks':len(r['negative_checks'])}))
if __name__=='__main__':main()
