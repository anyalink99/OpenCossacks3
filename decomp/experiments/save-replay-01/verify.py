"""Fresh source/MAP/CFG proofs, explicit native contracts and owned fixtures."""
import argparse,copy,json,struct,subprocess,sys
from pathlib import Path
import build
from graph_link import bounded_body,code_symbols
from fixed_image import compile_pascal
from recovery_seh import native_finally_handlers,finally_layout
from rtl_catalog import cfg
from address_link import has_relocation,address_fields
import nested_save_link as nested
p=build.p; EXP=build.EXP; D=build.D; ROOT=build.ROOT

def encoded(value):
    return (json.dumps(value,indent=2,sort_keys=True,default=lambda x:vars(x))+'\n').encode()

def initial_data_slot(pe,at,width):
    rva=at-pe.OPTIONAL_HEADER.ImageBase;section=pe.get_section_by_rva(rva)
    if section is None or not section.Characteristics&0x80000000 or section.Characteristics&0x20:
        raise ValueError('Native slot is not writable PE data')
    offset=rva-section.VirtualAddress
    if offset<0 or offset+width>max(section.Misc_VirtualSize,section.SizeOfRawData):
        raise ValueError('Native slot escapes its PE data section')
    if offset+width<=section.SizeOfRawData:return p.image_bytes(pe,at,width)
    if offset>=section.SizeOfRawData and offset+width<=section.Misc_VirtualSize:
        return bytes(width)  # PE loader zero-fill, including the compiler BSS.
    raise ValueError('Native slot straddles raw/zero-fill storage')

def fixtures(out,settings):
    results=[]
    for stem in ['PackageChecks','APIChecks']:
        cfg=copy.deepcopy(settings);cfg.update(entry_point=stem+'.dpr',output_image=stem+'.exe')
        compile_pascal(out,cfg)
        done=subprocess.run([str(out/'src/build'/(stem+'.exe'))],capture_output=True,text=True,timeout=30)
        if done.returncode:raise ValueError(stem+' failed: '+done.stdout+done.stderr)
        count=int(done.stdout.strip().rsplit(' ',1)[1])
        if count<100:raise ValueError('Fixture did not exercise its checks')
        results.append({'name':stem,'checks':count,'scope':'owned compiler objects and explicit callbacks; no engine process, filesystem save or installed assets'})
    return results

def native_contracts(compiled,native,index,names,bindings,out):
    text=(out/'src/build/APIProbe.map').read_text()
    symbols=code_symbols(text,compiled,'SysUtils',allow_methods=True)
    checked=[]
    for symbol,target in [('SysUtils.Trim',0x40c138),('SysUtils.SameText',0x40be30),('SysUtils.CompareText',0x40bddc),('SysUtils.ExtractFilePath',0x40d0a4)]:
        at=names[symbol];s=symbols[at]
        if symbol=='SysUtils.CompareText':
            # Stock DCU identity only. Its REP CMPSB is intentionally outside
            # the Pascal recovery opcode grammar; do not change that checker.
            # MAP owns the compiled upper bound; trim only unreachable NOP
            # padding and require a complete reference-free existing RTL CFG.
            code=p.image_bytes(compiled,at,s['upper_bound']-at)
            while True:
                complete,refs=cfg(code,at,[])
                if complete and not refs:break
                if not code.endswith(b'\x90'):raise ValueError('Stock CompareText CFG is not closed')
                code=code[:-1]
            chunks=index['ranges'][str(target)]['chunks']
            if len(chunks)!=1 or chunks[0]['start']!=target:raise ValueError('Stock native ownership changed')
            original=p.image_bytes(native,target,chunks[0]['end']-target)
            if code!=original or has_relocation(compiled,at,len(code)):raise ValueError('Stock CompareText identity changed')
            checked.append({'symbol':symbol,'kind':'stock_DCU_literal_complete_CFG_identity','native_va':target,'size':len(code),'native_sha256':p.sha(original),'compiled_sha256':p.sha(code),'source_credit':False})
            continue
        code,_=bounded_body(compiled,at,s['upper_bound'],profile='recovery')
        upper=min(int(k)for k in index['ranges']if int(k)>target)
        original,_=bounded_body(native,target,upper,profile='recovery')
        patches=p.prove_body(code,at,compiled,original,target,native,bindings)
        checked.append({'symbol':symbol,'native_va':target,'size':len(code),'native_sha256':p.sha(original),'compiled_sha256':p.sha(code),'patches':patches,'source_credit':False})
    return checked

def negative_checks(report,compiled,native,bindings):
    byname={r['name']:r for r in report['functions']};checks=[]
    r=byname['_Stream_WriteInt24'];at=r['compiled_va'];va=r['native_va'];code=p.image_bytes(compiled,at,r['size']);original=p.image_bytes(native,va,r['size'])
    bad=bytearray(code);pos=code.index(bytes.fromhex('b903000000'))+1;bad[pos]=2
    cases=[('changed_count',bytes(bad),va,bindings),('wrong_native_entry',code,va+1,bindings)]
    changed=dict(bindings);callee=next(k for k,v in bindings.items()if v==0x5b4620);changed[callee]=0x5b4621
    cases.append(('wrong_native_call_binding',code,va,changed))
    for name,candidate,target,b in cases:
        try:p.prove_body(candidate,at,compiled,original,target,native,b)
        except ValueError as e:checks.append({'case':name,'rejected':True,'reason':str(e)})
        else:raise ValueError('Negative proof was accepted: '+name)
    r=byname['FUN_00738764'];start,end=r['native_chunks'][0]['start'],r['native_chunks'][-1]['end']
    try:bounded_body(native,start,end,profile='recovery',finally_handlers=native_finally_handlers(native))
    except ValueError as e:checks.append({'case':'missing_finally_tail','rejected':True,'reason':str(e)})
    else:raise ValueError('Truncated path function was accepted')
    return checks

def audit_nested_saves(report,compiled,native,index,bindings,symbols):
    """Record the exact remaining core-checker refusal, without awarding credit.

    The existing outer finally recognizer supplies independent complete
    candidates. This does NOT bypass its unsupported inner exception edge:
    the unchanged full-body linker must still accept the entire CFG.
    """
    native_handlers=native_finally_handlers(native)
    compiled_handlers=tuple(a for a,b in bindings.items()if b in native_handlers)
    results=[]
    for row in report['functions']:
        if not row['name'].startswith('UserProfileSave') or row['name']=='UserProfileSaveMapIndex':continue
        at,symbol=symbols[row['map_symbol']];target=row['native_va']
        upper=min(int(k)for k in index['ranges']if int(k)>target)
        cc=p.image_bytes(compiled,at,symbol['upper_bound']-at)
        nc=p.image_bytes(native,target,upper-target)
        cb=finally_layout(compiled,cc,at,symbol['upper_bound'],compiled_handlers)
        nb=finally_layout(native,nc,target,upper,native_handlers)
        if not cb or not nb:raise ValueError('Expected outer finally ownership changed')
        cc=cc[:cb['end']-at];nc=nc[:nb['end']-target]
        old=p.decode(cc,at);new=p.decode(nc,target)
        cf=address_fields(old,at,compiled);nf=address_fields(new,target,native)
        cdata=bytearray(cc);ndata=bytearray(nc)
        for f in cf:cdata[f.offset:f.offset+f.width]=bytes(f.width)
        for f in nf:ndata[f.offset:f.offset+f.width]=bytes(f.width)
        try:p.prove_body(cc,at,compiled,nc,target,native,bindings,finally_handlers=native_handlers)
        except ValueError as error:reason=str(error)
        else:raise ValueError('Nested candidate now passes; review its scope before changing the whitelist')
        results.append({'va':target,'name':row['name'],'compiled_map_upper':symbol['upper_bound'],
          'native_next_indexed_entry':upper,'compiled_outer_finally':cb,'native_outer_finally':nb,
          'compiled_full_size':len(cc),'native_full_size':len(nc),
          'non_address_bytes_equal':cdata==ndata,'standard_linker_refusal':reason,
          'compiled_code_hex':cc.hex(),'native_code_hex':nc.hex(),'source_credit':False})
    return results

def nested_negative_checks(report,compiled,native,bindings,out):
    row=next(r for r in report['functions']if r['name']=='UserProfileSaveMap')
    if row['status']!='proved' or row.get('cfg_profile')!=nested.PROFILE:
        raise ValueError('Nested save profile was not proved')
    at=row['compiled_va'];target=row['native_va'];code=p.image_bytes(compiled,at,row['size'])
    original=p.image_bytes(native,target,row['size']);cr=row['compiled_runtimes'];nr=row['native_runtimes']
    desc=nested.shape(compiled,code,at,at+len(code),cr);cases=[]
    changed=bytearray(code);changed[desc['normal_skip']-at+1]^=1
    cases.append(('wrong_normal_exception_skip',bytes(changed),compiled))
    changed=bytearray(code);changed[desc['inner_handler']-at+1]^=1
    cases.append(('wrong_any_except_runtime',bytes(changed),compiled))
    changed=bytearray(code);changed[desc['implicit_resume']-at]=0xe9
    cases.append(('missing_done_except_call',bytes(changed),compiled))
    changed=bytearray(code);changed[desc['outer']['cleanup']-at+4]=2
    cases.append(('wrong_managed_cleanup_count',bytes(changed),compiled))
    cases.append(('unreachable_trailing_byte',code+b'\x90',compiled))
    results=[]
    for name,raw,pe in cases:
        try:nested.shape(pe,raw,at,at+len(raw),cr)
        except ValueError as e:results.append({'case':name,'rejected':True,'reason':str(e)})
        else:raise ValueError('Nested negative case accepted: '+name)
    bad=dict(bindings);root=next(k for k,v in bad.items()if v==0x705944);bad[root]+=1
    try:nested.prove(code,at,compiled,original,target,native,bad,cr,nr)
    except ValueError as e:results.append({'case':'wrong_nested_native_call','rejected':True,'reason':str(e)})
    else:raise ValueError('Wrong nested call identity accepted')
    bad_proof=dict(row,cfg_profile='unsupported-profile')
    try:nested.replay(code,at,compiled,target,bad_proof,native)
    except ValueError as e:results.append({'case':'unknown_replay_profile','rejected':True,'reason':str(e)})
    else:raise ValueError('Unknown replay profile accepted')
    edited=bytearray(code)
    field=next(f for f in address_fields(p.decode(code,at),at,compiled)if bindings.get(f.target)==0x705944)
    edited[field.offset]^=1
    try:nested.replay(bytes(edited),at,compiled,target,row,native,allow_changes=True)
    except ValueError as e:results.append({'case':'edited_unapproved_call_in_replay','rejected':True,'reason':str(e)})
    else:raise ValueError('Edited unapproved replay call accepted')
    changed_native=p.load_pe(native.__data__)
    changed_native.set_bytes_at_rva(nr['any_except']-changed_native.OPTIONAL_HEADER.ImageBase,b'\x90')
    try:nested.replay(code,at,compiled,target,row,changed_native)
    except ValueError as e:results.append({'case':'retained_runtime_modified','rejected':True,'reason':str(e)})
    else:raise ValueError('Modified retained runtime ABI accepted')
    from runtime_identity import verify as verify_runtime
    from library_batch import map_entries
    clone=p.load_pe(compiled.__data__)
    runtime_at=cr['any_except'];raw=p.image_bytes(clone,runtime_at,300)
    pos=raw.index(bytes.fromhex('8b5f04c74704'))+12
    clone.set_bytes_at_rva(runtime_at-clone.OPTIONAL_HEADER.ImageBase+pos,b'\x06')
    entries=map_entries((out/'src/build/APIProbe.map').read_text(),compiled)
    try:verify_runtime(clone,native,entries)
    except ValueError as e:results.append({'case':'wrong_runtime_resume_delta','rejected':True,'reason':str(e)})
    else:raise ValueError('Wrong runtime handler+5 semantics accepted')
    return results

def audited_report(report,native,index):
    rows=copy.deepcopy(report['functions']);present={r['native_va']for r in rows}
    reasons={
      0x71228c:'File/map writer wrapper: nested cleanup and native map serializer; complete editable source is not restored.',
      0x7128a4:'Map-state writer: object/state-machine serializers and tag ownership remain native; no substitute body is installed.',
      0x714270:'Map/container load wrapper: nested native cleanup/exception path and owned loader types are not restored.',
      0x714660:'Replay/map splice writer: source-map header, bitmap snapshot and nested cleanup remain native.',
      0x714940:'Full map loader: 3984 indexed bytes, native object graph reconstruction and version-dependent sections remain unresolved.'}
    selection=json.loads((EXP/'selection.json').read_bytes())['functions']
    if len(selection)!=66 or len({r['va']for r in selection})!=66:raise ValueError('Frozen scope changed')
    for r in selection:
        va=int(r['va'],16)
        if va not in present:
            chunks=index['ranges'][str(va)]['chunks']
            rows.append({'name':r['name'],'native_va':va,'status':'not_restored','reason':reasons[va],
                         'native_chunks':chunks,'native_size':sum(c['end']-c['start']for c in chunks),
                         'native_chunk_hashes':[p.sha(p.image_bytes(native,c['start'],c['end']-c['start']))for c in chunks]})
    for row in rows:
        row['va']=row['native_va']
        chunks=index['ranges'][str(row['va'])]['chunks']
        row.setdefault('native_chunks',chunks)
        row.setdefault('native_size',sum(c['end']-c['start']for c in chunks))
        row['indexed_chunk_hashes']=[p.sha(p.image_bytes(native,c['start'],c['end']-c['start']))for c in chunks]
        if row['status']=='proved':row['status']='full_pascal_exact'
    rows.sort(key=lambda r:r['va'])
    pins={k:v for k,v in report['input_pins'].items()if k!='manifest_sha256'}
    return {'schema':1,'batch':1,'selected_count':66,'functions':rows,'pins':pins,
            'accepted_count':sum(r['status']=='full_pascal_exact'for r in rows),
            'claim':'Complete fresh Pascal bodies only. Native call facades, fixtures, stock RTL identities, deferred sources and metadata earn no source credit.'}

def check_installed(result,native):
    manifest=json.loads((D/'recovered/project.json').read_bytes())
    layers=[s for s in manifest['pascal_layers']if s.get('module')=='save-replay-01']
    if len(layers)!=1:raise ValueError('Expected one installed save/replay layer')
    layer=layers[0]
    if (layer['source_directory'],layer['entry_point'],layer['output_image'])!=('pascal-save-replay','APIProbe.dpr','APIProbe.dll'):
        raise ValueError('Installed source carrier changed')
    for key in ['compiler','compiler_sha256','library_directory','libraries','compiler_support']:
        if layer.get(key)!=manifest['pascal'].get(key):raise ValueError('Installed pinned compiler setting differs: '+key)
    for src in layer['sources']:
        if p.sha((D/'recovered'/src['path']).read_bytes())!=src['sha256']:raise ValueError('Installed source hash differs')
    accepted={r['va']:r for r in result['functions']if r['status']=='full_pascal_exact'}
    if {r['va']for r in layer['functions']}!=set(accepted):raise ValueError('Installed whitelist differs from full proofs')
    for row in layer['functions']:
        fresh=accepted[row['va']]
        if row['map_symbol']!=fresh['map_symbol']or row['size']!=fresh['size']or row['baseline_sha256']!=fresh['native_sha256']:
            raise ValueError('Installed body binding differs')
        if row['file_offset']!=native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase):raise ValueError('Installed file placement differs')
        for key in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','cfg_profile','compiled_runtimes','native_runtimes','runtime_native_spans']:
            if row['link_proof'].get(key)!=fresh.get(key):raise ValueError('Installed proof differs: '+key)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    if not a.freeze:
        for path,digest in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
            if p.sha((EXP/path).read_bytes())!=digest:raise ValueError('Pinned evidence changed: '+path)
    report,compiled,native,index,names,bindings,symbols,out,settings=build.run()
    result=audited_report(report,native,index)
    result['native_rtl_contracts']=native_contracts(compiled,native,index,names,bindings,out)
    result['negative_checks']=negative_checks(report,compiled,native,bindings)
    result['nested_seh_audit']=audit_nested_saves(report,compiled,native,index,bindings,symbols)
    result['nested_negative_checks']=nested_negative_checks(report,compiled,native,bindings,out)
    result['nested_runtime_identities']=report['runtime_identities']
    result['nested_checker_sha256']=p.sha((D/'toolchain/c3/nested_save_link.py').read_bytes())
    result['fixtures']=fixtures(out,settings)
    result['native_metadata_sha256']=p.sha((D/'reference/delphi_metadata.json').read_bytes())
    metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
    if metadata['input_sha256']!=result['pins']['binary_sha256']:raise ValueError('Native metadata targets another binary')
    layouts=[]
    for name,size in [('TXPackage',24),('TXPackageWriter',24),('TXRecordManager',332),('TXUserProfile',36)]:
        classes=[c for c in metadata['classes']if c['name']==name]
        if len(classes)!=1 or classes[0]['size']!=size:raise ValueError('Native class ownership/size changed: '+name)
        layouts.append({'native_class':name,'native_vmt':classes[0]['vmt'],'native_instance_size':size,
                        'scope':'borrowed view; complete field ownership/allocation is not inferred'})
    result['native_layout_contracts']=layouts
    # Preserve explicit native edge identity and bounds. These are call contracts,
    # never permission to install the compiler facade body or its class VMT.
    edge=[]
    for name,va in json.loads((EXP/'bindings.json').read_bytes()).items():
        chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        if chunks:
            edge.append({'symbol':name,'native_va':va,'native_chunks':chunks,'native_chunk_hashes':[p.sha(p.image_bytes(native,c['start'],c['end']-c['start']))for c in chunks],'source_credit':False})
        elif name=='C3ReplayNative.CustomDirectory':
            initial=initial_data_slot(native,va,4)
            native_pointer=struct.unpack('<I',initial)[0]
            compiled_pointer=struct.unpack('<I',initial_data_slot(compiled,names[name],4))[0]
            from address_link import ansi_literal
            literal=ansi_literal(native,native_pointer)
            if literal is None or ansi_literal(compiled,compiled_pointer)!=literal:
                raise ValueError('Native AnsiString slot initial literal differs')
            edge.append({'symbol':name,'native_va':va,'type':'native AnsiString slot','width':4,
                         'initial_literal_sha256':p.sha(literal),'source_credit':False})
        elif name=='System.@DoneExcept':
            identity=next(r for r in report['runtime_identities']if r['symbol']==name)
            edge.append({'symbol':name,'native_va':va,'kind':'unique named stock runtime span and return ABI identity',
                         'native_span_sha256':identity['native_span_sha256'],'source_credit':False})
        else:raise ValueError('Native call boundary has no independent entry: '+name)
    result['native_call_contracts']=edge
    if a.freeze:
        (EXP/'proof.json').write_bytes(encoded(result))
    elif json.loads((EXP/'proof.json').read_bytes())!=json.loads(encoded(result)):
        raise ValueError('Fresh proof or ownership/fixture result differs from frozen evidence')
    if not a.freeze:check_installed(result,native)
    print(json.dumps({'status':'passed','selected':66,'accepted':result['accepted_count'],
          'fixture_checks':sum(r['checks']for r in result['fixtures']),
          'negative_checks':len(result['negative_checks'])+len(result['nested_negative_checks'])}))
if __name__=='__main__':main()
