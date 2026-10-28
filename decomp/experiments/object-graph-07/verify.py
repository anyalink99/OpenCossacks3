"""Complete fresh Pascal/ABI/metadata/CFG proof for native OSW index parsing."""
import argparse,copy,json,subprocess,sys
from pathlib import Path
import build
from address_link import image_bytes,replay_link,sha,load_pe
from fixed_image import compile_pascal
EXP=build.EXP;D=build.D
sys.path.insert(0,str(EXP.parent/'save-replay-01'))
from runtime_identity import normalized

def encoded(value):return (json.dumps(value,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()
def sources():
    paths=['pascal-osw-indices/'+x for x in ['C3OSWIndices.pas','IndicesProbe.dpr','IndicesChecks.dpr']]+['pascal-osw-graph/C3OSWGraph.pas','pascal-osw-search/C3OSWSearch.pas']
    return {p:sha((D/'recovered'/p).read_bytes())for p in paths}
def link_proof(row):
    return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}

def fixture(out,settings):
    cfg=copy.deepcopy(settings);cfg.update(entry_point='IndicesChecks.dpr',output_image='IndicesChecks.exe');pe=compile_pascal(out,cfg)
    text=(out/'src/build/IndicesChecks.map').read_text();entries=build.map_entries(text,pe)
    at=next(r['address']for r in entries if r['symbol']=='SysUtils.AnsiExtractQuotedStr')
    upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
    model,graph=build.bounded_body(pe,at,upper,profile='recovery');assert len(model)==253
    result=subprocess.run([str(out/'src/build/IndicesChecks.exe')],capture_output=True,text=True,timeout=35)
    if result.returncode:raise ValueError('Owned indices fixture failed: '+result.stdout+result.stderr)
    count=int(result.stdout.strip().rsplit(' ',1)[1]);assert count==166
    return {'checks':count,'quote_model':{'symbol':'SysUtils.AnsiExtractQuotedStr','complete_size':len(model),'complete_sha256':sha(model),'complete_code':model.hex(),'complete_cfg':graph,'native_identity':False,'source_credit':False,'installed':False},'scope':'owned whitespace/delimited token cases, source bracket/comma extraction and canonical remainder, signed integer limits/defaults, and integration with preceding source node lookup; quoted extraction uses an explicit D7 callback model, not a proof of native quote semantics; retained list storage uses its compiler fixture; no engine execution'}

def dependencies(report,c,n,index,names,entries):
    selected={r['compiled_va']for r in report['functions']};used={p['compiled_target']:p['native_target']for r in report['functions']for p in r['patches']if p['evidence']=='pinned_symbol_binding'}
    stock=[];native=[];data=[]
    array=report['integer_array_identity'];assert array['compiled']['unit']=='C3OSWIndices'and array['native']['unit']=='OSWUtils'
    for at,target in sorted(used.items()):
        if at in selected:continue
        if at==array['compiled']['holder']:
            assert target==array['native']['holder'];data.append({'compiled':array['compiled'],'native':array['native'],'basis':'independently checked complete dynamic array metadata, signed 32-bit ordinal element, size/management/variant/name/unit','source_credit':False});continue
        aliases=sorted(k for k,v in names.items()if v==at);assert aliases,hex(at)
        stock_names=[k for k in aliases if k.startswith(('System.','SysUtils.','Classes.'))]
        if stock_names:
            name=stock_names[0];upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
            assert name!='SysUtils.AnsiExtractQuotedStr','D7 quote helper is not a native identity'
            bounds={'basis':'complete named compiler MAP span'}
            code=image_bytes(c,at,upper-at);original=image_bytes(n,target,len(code))
            a,layout=normalized(c,code,at);b,other=normalized(n,original,target)
            assert a==b and layout==other,name
            stock.append({'symbol':name,'native_entry':target,'compiled_map_span':upper-at,'complete_body_bytes':len(code),'native_sha256':sha(original),'compiled_sha256':sha(code),'normalized_sha256':sha(a),'source_credit':False,'bounds':bounds})
        else:
            assert any(k.startswith('C3')for k in aliases)
            boundary={'symbols':aliases,'native_va':target,'indexed_chunks':index['ranges'].get(str(target),{}).get('chunks',[]),'entry_prefix_bytes':32,'entry_prefix_sha256':sha(image_bytes(n,target,32)),'source_credit':False}
            if target==0x40c38c:
                assert 'C3OSWIndices.ReadQuotedToken'in aliases
                nu=min(int(v)for v in index['ranges']if int(v)>target);code,graph=build.bounded_body(n,target,nu,profile='recovery');assert len(code)==274
                boundary.update(native_complete_code=code.hex(),native_complete_sha256=sha(code),native_complete_cfg=graph,abi='EAX points to mutable PChar; DL quote byte; ECX managed AnsiString result',fixture='explicit D7 AnsiExtractQuotedStr model only; its 253-byte body differs, is never an identity or installed, and earns no source credit')
            native.append(boundary)
    expected={'System.@LStrToPChar','System.@LStrFromPCharLen','System.@LStrClr','System.@LStrAsg','System.@HandleFinally','System.@DynArrayLength','System.@DynArraySetLength','System.@DynArrayClear','System.@LStrLAsg','System.@LStrCatN','System.@LStrArrayClr','SysUtils.StringReplace','SysUtils.Trim','SysUtils.StrToIntDef','SysUtils.IntToStr(Integer)'}
    assert {r['symbol']for r in stock}==expected,sorted(r['symbol']for r in stock)
    assert len(data)==1 and len(stock)+len(native)+len(data)+len(selected.intersection(used))==len(used)
    metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
    for row in report['classes']:
        original=next(r for r in metadata['classes']if r['name']==row['name']);assert row['size']==original['size']and row['parent']==original['parent_name'];row['native_vmt_header_sha256']=sha(image_bytes(n,row['native_header'],76));row['native_managed_fields']=original['managed_fields']
    return {'stock_abi_spans':stock,'retained_static_calls':native,'data_identities':data,'all_external_pinned_calls_accounted':True,'compiler_only_facades_vmt_and_metadata_never_installed':True}

OWNERS={0x89afc0:(248,231,0x89b0a7,0x89b0ae),0x89b0b8:(297,281,0x89b1d1,0x89b1d8),0x89b208:(738,722,0x89b4da,0x89b4e1)}
def outside_owners(report):
    rows=[]
    for r in report['functions']:
        size,indexed,handler,continuation=OWNERS[r['va']];assert(r['size'],r['indexed_bytes'])==(size,indexed)
        frames=r['native_finally_ownership']['frames'];assert len(frames)==1 and frames[0]['handler']==handler and frames[0]['continuation']==continuation
        assert r['native_finally_ownership']['end']==r['va']+size
        rows.append({'va':r['va'],'outside_bytes':size-indexed,'handler':handler,'continuation':continuation,'end':r['va']+size,'basis':'original indexed entry plus independent FS registration/thunk/cleanup continuation and complete native/compiler closed CFG'})
    assert len(rows)==3
    return rows

def negatives(report,c,n,bindings):
    rows=[]
    def reject(case,fn):
        try:fn()
        except (ValueError,AssertionError)as e:rows.append({'case':case,'rejected':True,'reason':str(e)})
        else:raise ValueError('Invalid proof accepted: '+case)
    for r in report['functions']:
        code=bytes.fromhex(r['compiled_code']);at=r['compiled_va'];upper=r['map_bounds']['upper_bound'];rt=r['compiled_finally_handlers'][0];tag=format(r['va'],'08x')
        reject('truncated_'+tag,lambda r=r,code=code,at=at:replay_link(code[:-1],at,c,r['va'],link_proof(r)))
        reject('changed_opcode_'+tag,lambda r=r,code=code,at=at:build.p.prove_body(b'\x90'+code[1:],at,c,bytes.fromhex(r['native_code']),r['va'],n,bindings,finally_handlers=(0x404d1c,)))
        external=[p for p in r['patches']if p['compiled_target']in bindings];assert external;bad=dict(bindings);bad[external[0]['compiled_target']]+=1
        reject('wrong_named_binding_'+tag,lambda r=r,code=code,at=at,bad=bad:build.p.prove_body(code,at,c,bytes.fromhex(r['native_code']),r['va'],n,bad,finally_handlers=(0x404d1c,)))
        reject('wrong_finally_runtime_'+tag,lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt+1,1))
        reject('wrong_frame_count_'+tag,lambda at=at,upper=upper,rt=rt:build.bounded(c,at,upper,rt,2))
        reject('missing_cleanup_return_'+tag,lambda r=r,at=at,rt=rt:build.bounded(c,at,at+r['size']-1,rt,1))
        wrong=copy.deepcopy(report);next(q for q in wrong['functions']if q['va']==r['va'])['native_finally_ownership']['frames'][0]['handler']+=1
        reject('outside_owner_handler_'+tag,lambda wrong=wrong:outside_owners(wrong))
    def changed(pe,va,value):
        raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))
    a=report['integer_array_identity']['compiled'];info=a['info'];payload=info+2+len(a['name'])
    for label,va,value in [('kind',info,b'\x12'),('name',info+2,b'X'),('element_size',payload,build.struct.pack('<I',8)),('managed_element',payload+4,build.struct.pack('<I',1)),('variant_type',payload+8,build.struct.pack('<I',8)),('unit',payload+17,b'X')]:
        bad=changed(c,va,value);reject('array_metadata_'+label,lambda bad=bad:build.integer_array(bad,a['holder'],'TIntArray','C3OSWIndices'))
    holder=build.struct.unpack('<I',image_bytes(c,payload+12,4))[0];elem=build.struct.unpack('<I',image_bytes(c,holder,4))[0];eh=image_bytes(c,elem,2)
    for label,va,value in [('element_kind',elem,b'\x03'),('ordinal_type',elem+2+eh[1],b'\x00'),('minimum',elem+3+eh[1],build.struct.pack('<i',0))]:
        bad=changed(c,va,value);reject('array_metadata_'+label,lambda bad=bad:build.integer_array(bad,a['holder'],'TIntArray','C3OSWIndices'))
    assert len(rows)==30
    return rows

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    if not a.freeze:
        for path,digest in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
            assert Path(path).suffix.lower()not in {'.dll','.exe','.dcu','.drc','.map','.log','.bin'};assert sha((EXP/path).read_bytes())==digest,path
    r,c,n,index,names,bindings,out,settings,entries=build.run();assert len(r['functions'])==3 and all(q['status']=='proved'for q in r['functions'])
    for row in r['functions']:
        row.update(name=row['map_symbol'].split('.',1)[1],status='full_pascal_exact',indexed_bytes=sum(x['end']-x['start']for x in row['native_chunks']));row['outside_index_bytes']=row['size']-row['indexed_bytes']
        # Independently replay exact FS registration/cleanup grammar even when
        # the ordinary body checker already returned a complete CFG.
        nu=min(int(v)for v in index['ranges']if int(v)>row['va'])
        native_code,native_frame=build.bounded(n,row['va'],nu,0x404d1c,1)
        compiled_code,compiled_frame=build.bounded(c,row['compiled_va'],row['map_bounds']['upper_bound'],row['compiled_finally_handlers'][0],1)
        assert native_code.hex()==row['native_code']and compiled_code.hex()==row['compiled_code']
        row['native_finally_ownership']=native_frame;row['compiled_finally_ownership']=compiled_frame
        for va,span in index['ranges'].items():
            if int(va)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in span['chunks'])
    r.update(schema=1,batch=7,accepted_count=3,deferred=json.loads((EXP/'selection.json').read_bytes())['deferred'],sources=sources(),dependencies=dependencies(r,c,n,index,names,entries),outside_index_owners=outside_owners(r),negative_checks=negatives(r,c,n,bindings),fixture=fixture(out,settings))
    if a.freeze:(EXP/'proof.json').write_bytes(encoded(r))
    else:
        assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r)),'Fresh complete proof differs'
        layer=next(q for q in json.loads((D/'recovered/project.json').read_bytes())['pascal_layers']if q.get('module')=='object-graph-07');assert len(layer['functions'])==3 and {q['path']:q['sha256']for q in layer['sources']}==r['sources']
        for row in r['functions']:assert next(q for q in layer['functions']if q['va']==row['va'])['link_proof']==link_proof(row)
    print(json.dumps({'status':'passed','accepted':3,'indexed_bytes':sum(q['indexed_bytes']for q in r['functions']),'full_bytes':sum(q['size']for q in r['functions']),'fixture_checks':r['fixture']['checks'],'quote_model_bytes':r['fixture']['quote_model']['complete_size'],'native_quote_identity':False,'negative_checks':len(r['negative_checks']),'full_stock_abi_spans':len(r['dependencies']['stock_abi_spans'])}))
if __name__=='__main__':main()
