"""Fresh full-source proofs, independent ownership and owned map IO fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from address_link import address_fields,ansi_literal,image_bytes,load_pe,replay_link,sha
from finally_bounds import bounded
from fixed_image import compile_pascal
from recovery_seh import native_finally_handlers

EXP=build.EXP;ROOT=build.root;D=build.D
SOURCE_NAMES=['C3MapIO.pas','C3MapNative.pas','C3MapTags.pas','MapProbe.dpr']
SHARED_NAMES=['C3ReplayNative.pas','C3ReplayPackages.pas']

def encoded(value):
    return (json.dumps(value,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()

def sources():
    return {('pascal-map-io/'+n):sha((D/'recovered/pascal-map-io'/n).read_bytes())for n in SOURCE_NAMES}|{
            ('pascal-save-replay/'+n):sha((D/'recovered/pascal-save-replay'/n).read_bytes())for n in SHARED_NAMES}

def link_proof(row):
    return {k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':row['va']}

def negative_checks(report,compiled,native,bindings):
    rows={r['name']:r for r in report['functions']};checks=[]
    def reject(name,action):
        try:action()
        except (ValueError,AssertionError)as error:checks.append({'case':name,'rejected':True,'reason':str(error)})
        else:raise ValueError('Negative proof was accepted: '+name)
    row=rows['SaveMapState'];code=bytes.fromhex(row['compiled_code']);original=bytes.fromhex(row['native_code'])
    changed=bytearray(code);at=code.index(bytes.fromhex('c745f820000000'))+3;changed[at]=31
    reject('changed_wire_count',lambda:build.p.prove_body(bytes(changed),row['compiled_va'],compiled,original,row['va'],native,bindings,finally_handlers=native_finally_handlers(native)))
    row=rows['SaveMapFile'];proof=link_proof(row);code=bytes.fromhex(row['compiled_code']);at=row['compiled_va'];frames=2
    reject('baseline_code_changed',lambda:replay_link(code[:-1]+b'\x90',at,compiled,row['va'],proof))
    runtime=proof['compiled_finally_handlers'][0]
    reject('wrong_frame_count',lambda:bounded(compiled,at,row['map_bounds']['upper_bound'],runtime,1))
    reject('wrong_finally_runtime',lambda:bounded(compiled,at,row['map_bounds']['upper_bound'],runtime+1,frames))
    reject('truncated_cleanup_tail',lambda:bounded(compiled,at,at+len(code)-1,runtime,frames))
    reject('wrong_source_entry',lambda:bounded(compiled,at+1,row['map_bounds']['upper_bound'],runtime,frames))
    def mutation(case,offset,value):
        clone=load_pe(compiled.__data__);clone.set_bytes_at_rva(at-clone.OPTIONAL_HEADER.ImageBase+offset,value)
        reject(case,lambda:bounded(clone,at,row['map_bounds']['upper_bound'],runtime,frames))
    frame=row['graph']['frames'][1]
    mutation('wrong_unlink_continuation',frame['unlink']+9-at,(frame['continuation']+1).to_bytes(4,'little'))
    mutation('missing_cleanup_return',frame['handler']-1-at,b'\x90')
    mutation('foreign_segment',frame['registration']+8-at,b'\x65')
    field=next(f for f in address_fields(build.p.decode(code,at),at,compiled)if f.kind=='relative_branch' and not at<=f.target<at+len(code))
    changed=bytearray(code);changed[field.offset]^=1
    reject('edited_call_target',lambda:replay_link(bytes(changed),at,compiled,row['va'],proof,True))
    row=rows['WriteReplayContainer'];dep=next(p['dependency']for p in row['patches']if p['evidence'].startswith('typed_symbol_span_'))
    clone=load_pe(compiled.__data__);clone.set_bytes_at_rva(dep['va']-clone.OPTIONAL_HEADER.ImageBase,b'X')
    reject('changed_borrowed_tag_data',lambda:replay_link(bytes.fromhex(row['compiled_code']),row['compiled_va'],clone,row['va'],link_proof(row),True))
    clone=load_pe(compiled.__data__);clone.set_bytes_at_rva(dep['va']+dep['size']-1-clone.OPTIONAL_HEADER.ImageBase,b'X')
    reject('changed_borrowed_tag_terminator',lambda:replay_link(bytes.fromhex(row['compiled_code']),row['compiled_va'],clone,row['va'],link_proof(row),True))
    return checks

def fixture(out,settings):
    cfg=copy.deepcopy(settings);cfg.update(entry_point='MapChecks.dpr',output_image='MapChecks.exe')
    compile_pascal(out,cfg)
    result=subprocess.run([str(out/'src/build/MapChecks.exe')],capture_output=True,text=True,timeout=45)
    if result.returncode:raise ValueError('Owned map fixture failed: '+result.stdout+result.stderr)
    count=int(result.stdout.strip().rsplit(' ',1)[1])
    if count<1000:raise ValueError('Owned fixture checks did not execute')
    return {'checks':count,'scope':'owned memory streams, explicit callbacks and offscreen VCL bitmap previews; no engine process or installed assets'}

def contracts(native,index,compiled,names,bindings):
    result=[]
    for name,va in bindings.items():
        chunks=index['ranges'].get(str(va),{}).get('chunks')
        if chunks:
            result.append({'symbol':name,'native_va':va,'native_chunks':chunks,
                           'native_chunk_hashes':[sha(image_bytes(native,c['start'],c['end']-c['start']))for c in chunks],
                           'source_credit':False,'kind':'explicit typed native ABI boundary; retained callee code'})
        elif name=='C3MapIO.TXMapIOView.Progress':
            # Independent indexed callers contain this relocated method pointer
            # together with their Self argument. This is a callback identity,
            # never a recovered/installed body or a fabricated index entry.
            uses=[]
            for root in [0x71228c,0x714270]:
                chunks=index['ranges'][str(root)]['chunks']
                for c in chunks:
                    for ins in build.p.decode(image_bytes(native,c['start'],c['end']-c['start']),c['start']):
                        if ins.mnemonic=='push' and len(ins.operands)==1 and ins.operands[0].imm==va:uses.append(ins.address)
            if len(uses)!=2:raise ValueError('Native progress callback reference changed')
            result.append({'symbol':name,'native_va':va,'relocated_method_pointer_uses':uses,'source_credit':False,'kind':'borrowed retained callback identity; no function-body ownership claim'})
        elif name=='C3MapIO.EngineBuild':
            section=native.get_section_by_rva(va-native.OPTIONAL_HEADER.ImageBase)
            if not section or not section.Characteristics&0x80000000:raise ValueError('Build string slot is not writable native data')
            result.append({'symbol':name,'native_va':va,'width':4,'source_credit':False,'kind':'retained managed AnsiString slot, native initialization and ownership'})
        else:raise ValueError('Missing independent native boundary: '+name)
    metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
    expected=[('TOSWProgressStream',16,'TStream'),('TBitmap',60,'TGraphic'),('TStringList',48,'TStrings'),('TXProject',468,'TComponent'),('TXRecordManager',332,'TXLanManager')]
    classes=[]
    for name,size,parent in expected:
        found=[r for r in metadata['classes']if r['name']==name]
        if len(found)!=1 or found[0]['size']!=size or found[0]['parent_name']!=parent:raise ValueError('Native class metadata changed: '+name)
        classes.append({'name':name,'native_vmt':found[0]['vmt'],'native_instance_size':size,'parent':parent,'source_credit':False})
    literal=ansi_literal(native,0x714910)
    if literal!=bytes.fromhex('ffffffff12000000')+b'GameMapRecordBegin\x00':raise ValueError('Native managed literal/header changed')
    return {'native_calls':result,'native_classes':classes,'metadata_sha256':sha((D/'reference/delphi_metadata.json').read_bytes()),
            'borrowed_tag':{'native_pointer':0x714910,'native_immortal_header_and_data_sha256':sha(literal),'scope':'raw compiler tag data is equal byte-for-byte; native relocation targets this complete immortal AnsiString, as required by the retained managed callee'}}

def stock_abi_spans(report,compiled,native,names,entries):
    # Reuse the already versioned address normalization for ABI identities.
    # Internal branches/labels and every non-address byte remain exact. These
    # named MAP spans are not callee source proofs and earn no source credit.
    sys.path.insert(0,str(EXP.parent/'save-replay-01'))
    from runtime_identity import normalized
    used={p['compiled_target']for row in report['functions']for p in row['patches']}
    results=[]
    for name,target in report['bindings'].items():
        if name.startswith('C3') or name not in names or names[name]not in used:continue
        at=names[name];upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
        code=image_bytes(compiled,at,upper-at);original=image_bytes(native,target,len(code))
        left,layout=normalized(compiled,code,at);right,native_layout=normalized(native,original,target)
        if left!=right or layout!=native_layout:raise ValueError('Stock ABI span identity differs: '+name)
        results.append({'symbol':name,'native_entry':target,'compiled_map_span':upper-at,'native_sha256':sha(original),
                        'compiled_sha256':sha(code),'normalized_sha256':sha(left),'source_credit':False,
                        'scope':'named stock ABI span identity; external references retained, helper implementation not installed or counted'})
    if len(results)<10:raise ValueError('Stock helper identity checks did not execute')
    return results

def installed(report):
    manifest=json.loads((D/'recovered/project.json').read_bytes());layers=[r for r in manifest['pascal_layers']if r.get('module')=='save-replay-02']
    if len(layers)!=1:raise ValueError('Expected one installed map IO layer')
    layer=layers[0]
    if {r['path']:r['sha256']for r in layer['sources']}!=report['sources']:raise ValueError('Installed source hashes differ')
    accepted={r['va']:r for r in report['functions']}
    if {r['va']for r in layer['functions']}!=set(accepted):raise ValueError('Installed whitelist differs')
    for row in layer['functions']:
        proof=accepted[row['va']]
        if row['link_proof']!=link_proof(proof) or row['map_symbol']!=proof['map_symbol'] or row['size']!=proof['size'] or row['baseline_sha256']!=proof['native_sha256']:raise ValueError('Installed proof differs')

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
    if not args.freeze:
        for name,digest in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
            if sha((EXP/name).read_bytes())!=digest:raise ValueError('Pinned input changed: '+name)
    report,compiled,native,index,names,bindings,out,settings,entries=build.run()
    if len(report['functions'])!=11 or any(r['status']!='proved'for r in report['functions']):raise ValueError('Every installed body needs a complete exact proof')
    for row in report['functions']:
        va,end=row['va'],row['va']+row['size'];row['status']='full_pascal_exact'
        for other,chunks in index['ranges'].items():
            if int(other)!=va and any(c['start']<end and va<c['end']for c in chunks['chunks']):raise ValueError('Native ownership overlaps another indexed body')
        row['indexed_bytes']=sum(c['end']-c['start']for c in row['native_chunks'])
        if any(c['start']<va or c['end']>end for c in row['native_chunks']):raise ValueError('Incomplete indexed body proof')
        row['outside_index_bytes']=row['size']-row['indexed_bytes']
    report.update(schema=1,batch=2,selected_roots=6,selected_dependencies=6,accepted_count=11,sources=sources(),
                  bounds_checker_sha256=sha((EXP/'finally_bounds.py').read_bytes()))
    report['contracts']=contracts(native,index,compiled,names,report['bindings'])
    report['stock_abi_spans']=stock_abi_spans(report,compiled,native,names,entries)
    report['negative_checks']=negative_checks(report,compiled,native,bindings)
    report['fixture']=fixture(out,settings)
    report['remaining_native']=[{'va':va,'native_chunks':index['ranges'][str(va)]['chunks'],
        'indexed_chunk_hashes':[sha(image_bytes(native,c['start'],c['end']-c['start']))for c in index['ranges'][str(va)]['chunks']],
        'reason':reason,'source_credit':False}for va,reason in [(0x714940,'Full map loader: object/scene/UI reconstruction and compatibility branches remain native; the frozen index omits large EH continuation ranges')]]
    va=0x714940;upper=min(int(k)for k in index['ranges']if int(k)>va)
    loader_code,loader_graph=bounded(native,va,upper,native_finally_handlers(native)[0],4)
    report['remaining_native'][0]['native_bounds']={'full_size':len(loader_code),'sha256':sha(loader_code),'graph':loader_graph,
        'indexed_bytes':3984,'outside_index_bytes':len(loader_code)-3984,'source_credit':False,
        'scope':'Independent native bounds and complete CFG only. No Pascal body is installed or counted.'}
    if args.freeze:(EXP/'proof.json').write_bytes(encoded(report))
    else:
        if json.loads((EXP/'proof.json').read_bytes())!=json.loads(encoded(report)):raise ValueError('Fresh proof differs from frozen evidence')
        installed(report)
    print(json.dumps({'status':'passed','accepted':11,'indexed_bytes':sum(r['indexed_bytes']for r in report['functions']),
          'outside_index_bytes':sum(r['outside_index_bytes']for r in report['functions']),
          'fixture_checks':report['fixture']['checks'],'negative_checks':len(report['negative_checks'])}))
if __name__=='__main__':main()
