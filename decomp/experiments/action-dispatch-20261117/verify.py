"""Fresh official TBasicAction callback dispatch, layout, ownership and replay."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile
import time

if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent
D=EXP.parents[1];ROOT=D.parent
UNIT='pascal-action-dispatch';SHARED='pascal-fast-classes-103';MODULE='action-dispatch-20261117'
LOCAL=ROOT/'.local/action-dispatch-20261117'
TARGETS=[(0x42EDAC,'Classes.TBasicAction.Execute','OnExecute',64),
         (0x42EDC8,'Classes.TBasicAction.Update','OnUpdate',72)]
spec=importlib.util.spec_from_file_location('_action_classes103',D/'experiments/fast-classes-103/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
sys.path.insert(0,str(ROOT/'tools'))
from recovery_attempt import record_failure
from address_link import image_bytes,sha,prove_body,replay_link,decode
from graph_link import code_symbols


def read(p):return json.loads(p.read_bytes())
def save(p,value):p.write_bytes(b.ENC(value))
def ptr(pe,at):return int.from_bytes(image_bytes(pe,at,4),'little')
def short(pe,at):
    n=image_bytes(pe,at,1)[0]
    return image_bytes(pe,at+1,n).decode('ascii'),at+1+n


def properties(pe,vmt):
    # Delphi 7 TTypeInfo/tkClass/TPropInfo, independently read from each image.
    ti=ptr(pe,vmt-60);assert image_bytes(pe,ti,1)==b'\x07'
    name,q=short(pe,ti+1);assert ptr(pe,q)==vmt
    unit,p=short(pe,q+10);count=int.from_bytes(image_bytes(pe,p,2),'little');p+=2
    result={}
    for _ in range(count):
        prop,end=short(pe,p+26);typ=ptr(pe,ptr(pe,p));kind=image_bytes(pe,typ,1)[0]
        typename,_=short(pe,typ+1)
        result[prop]=dict(address=p,get=ptr(pe,p+4),kind=kind,type=typename)
        p=end
    return result


def source_files():
    return {f'{UNIT}/ActionDispatch.dpr':sha((D/'recovered'/UNIT/'ActionDispatch.dpr').read_bytes()),
            f'{SHARED}/Classes.pas':sha((D/'recovered'/SHARED/'Classes.pas').read_bytes())}


def inputs():
    paths={EXP/'verify.py',D/'reference/native_ranges.json',D/'reference/delphi_metadata.json',
           D/'game/cossacks.exe',D/'recovered'/SHARED/'upstream.json'}
    paths.update(D/'recovered'/p for p in source_files())
    for module in list(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if name:
            p=Path(name).resolve()
            if p.suffix=='.py' and (p.is_relative_to(D) or p.is_relative_to(ROOT/'tools')):paths.add(p)
    return {p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(paths)}


def layout(c,n,names):
    cv,nv=b.prior.class_identity(c,n,'TBasicAction')
    assert ptr(c,cv-40)==ptr(n,nv-40)==84
    # The probe merely republishes inherited event properties. D7 rounds this
    # descendant to 88 bytes; that fixture padding is not the native base extent.
    lv,=b.base.meta.vmts(c,'TActionLayout');av,=b.base.meta.vmts(n,'TAction')
    assert ptr(c,lv-40)==88
    cp,np=properties(c,lv),properties(n,av)
    metadata=read(D/'reference/delphi_metadata.json')
    assert metadata['input_sha256']==sha(bytes(n.__data__))
    native_class=next(x for x in metadata['classes'] if x['name']=='TBasicAction')
    assert native_class['vmt']==nv and native_class['size']==84
    assert next(x['address'] for x in native_class['dynamic_methods'] if x['index']==-17)==0x42EDAC
    assert ptr(n,nv+68)==0x42EDC8 and ptr(c,cv+68)==names['Classes.TBasicAction.Update']
    # Check the native and compiled dynamic tables directly, not only saved metadata.
    for pe,vmt,target in [(c,cv,names['Classes.TBasicAction.Execute']),(n,nv,0x42EDAC)]:
        table=ptr(pe,vmt-48);count=int.from_bytes(image_bytes(pe,table,2),'little')
        ids=[int.from_bytes(image_bytes(pe,table+2+2*i,2),'little',signed=True) for i in range(count)]
        assert ids.count(-17)==1 and ptr(pe,table+2+2*count+4*ids.index(-17))==target
    for _,_,event,offset in TARGETS:
        assert cp[event]['get']==np[event]['get']==0xFF000000|offset
        assert cp[event]['kind']==np[event]['kind']==8
        assert cp[event]['type']==np[event]['type']=='TNotifyEvent'
    return dict(class_name='TBasicAction',instance_size=84,layout_probe_instance_size=88,compiled_vmt=cv,native_vmt=nv,
        events={event:dict(offset=offset,width=8,code_offset=offset,data_offset=offset+4,
                          compiled_property=cp[event],native_property=np[event]) for _,_,event,offset in TARGETS},
        dispatch=dict(Execute='dynamic index -17',Update='virtual offset 68'),
        abi='Delphi register: action Self in EAX; callback receiver in EAX, Sender in EDX; Boolean result in AL.',
        ownership='Events are borrowed Code/Data method pointers; no callback target ownership, allocation or lifetime extension is inferred.')


def ownership(rows,index,manifest):
    selected={r['va'] for r in rows};spans=sorted((r['va'],r['va']+r['size']) for r in rows)
    assert len(selected)==2 and all(b<=c for (_,b),(c,_) in zip(spans,spans[1:]))
    overlaps=lambda a,b:any(a<hi and lo<b for lo,hi in spans)
    for va,value in index['ranges'].items():
        if int(va) not in selected:
            assert not any(overlaps(r['start'],r['end']) for r in value['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer.get('functions',[]))
    for row in read(ROOT/'recovery/accepted.json')['functions']:
        if row['va'] in selected:assert 'decomp/experiments/action-dispatch-20261117/proof.json' in row['proof_sources']
        else:assert not any(overlaps(a,b) for a,b in row['ranges'])


def produce():
    native,index,manifest,pins=b.base.p.inputs();cfg=b.settings(manifest)
    cfg.update(source_directory=UNIT,entry_point='ActionDispatch.dpr',output_image='ActionDispatch.dll')
    LOCAL.mkdir(parents=True,exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=LOCAL))
    for directory in (UNIT,SHARED):
        shutil.copytree(D/'recovered'/directory,out/directory,ignore=shutil.ignore_patterns('build','__pycache__'))
    before=inputs();started=time.perf_counter()
    carrier=b.base.carrier_compile.compile_carrier(out,cfg);compiled=time.perf_counter()
    text=(out/UNIT/'build/ActionDispatch.map').read_text()
    entries=b.base.b.b.b.map_entries(text,carrier);names={r['symbol']:r['address'] for r in entries}
    bounds=code_symbols(text,carrier,'Classes',allow_methods=True)
    contract=layout(carrier,native,names)
    source=(D/'recovered'/SHARED/'Classes.pas').read_text()
    assert source_files()[SHARED+'/Classes.pas']==read(D/'recovered'/SHARED/'upstream.json')['source_sha256']
    rows=[]
    for va,symbol,event,offset in TARGETS:
        at=names[symbol];chunks=index['ranges'][str(va)]['chunks'];upper=max(r['end'] for r in chunks)
        assert chunks==[dict(start=va,end=va+26)]
        code,cg=b.prior.managed.bounded(carrier,at,bounds[at]['upper_bound'],names['System.@HandleFinally'])
        raw,ng=b.prior.managed.bounded(native,va,upper,0x404D1C)
        try:
            assert len(code)==len(raw)==26
            # No invented direct-callee binding: this pair only has a borrowed callback.
            patches=prove_body(code,at,carrier,raw,va,native,{},finally_handlers=(0x404D1C,))
        except (AssertionError,ValueError) as error:
            record_failure(out/'failure.json',va=va,symbol=symbol,error=error,pins=pins,compiled_va=at,
                           code=code,native=raw,graph=cg,native_graph=ng)
            raise
        method=symbol.split('.',1)[1]
        body=re.search(r'function '+re.escape(method)+r': Boolean;\s*begin(.*?)\nend;',source,re.S)[0]
        assert event.replace('On','FOn') in body and not re.search(r'\b(asm|assembler|external)\b',body,re.I)
        instructions=list(decode(code,at))
        # The complete matching body must test Code, pass Sender, load receiver Data,
        # dispatch through Code and return a Boolean without callee stack arguments.
        from capstone.x86_const import X86_OP_MEM
        calls=[i for i in instructions if i.mnemonic=='call'];assert len(calls)==1
        assert calls[0].operands[0].type==X86_OP_MEM and calls[0].operands[0].mem.disp==offset
        assert [(i.mnemonic,i.op_str) for i in instructions[3:5]]==[('mov','ebx, eax'),('mov','edx, eax')]
        assert any(i.mnemonic=='mov' and i.op_str==f'eax, dword ptr [ebx + 0x{offset+4:x}]' for i in instructions)
        row=dict(va=va,name=method,symbol=symbol,map_symbol=symbol,compiled_va=at,size=26,indexed_bytes=26,
            outside_index_bytes=0,status='full_pascal_exact',code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,
            patches=patches,compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in instructions],
            compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=chunks,
            source_path=SHARED+'/Classes.pas',source_body_sha256=sha(body.encode()),
            source_lines=[source[:source.index(body)].count('\n')+1,source[:source.index(body)+len(body)].count('\n')+1])
        assert replay_link(code,at,carrier,va,b.proof(row))==raw
        rows.append(row)
    ownership(rows,index,manifest);assert inputs()==before
    report=dict(schema=1,module=MODULE,functions=rows,layout=contract,sources=source_files(),
        pins={k:v for k,v in pins.items() if k!='manifest_sha256'},accepted_count=2,indexed_bytes=52,full_native_bytes=52,
        outside_index_bytes=0,source_edit_completed=False,runtime_tested=False,full_image_tested=False)
    save(out/'proof.json',report)
    artifacts={p.relative_to(out).as_posix():sha(p.read_bytes()) for p in out.rglob('*')
               if p.is_file() and p.suffix.lower() in ('.dll','.map','.pas','.dpr','.log')}
    save(LOCAL/'latest.json',dict(archive=out.relative_to(ROOT).as_posix(),compiler_seconds=compiled-started,
        proof_seconds=time.perf_counter()-compiled,inputs=before,report_sha256=sha(b.ENC(report)),artifacts=artifacts))
    return report,native,manifest


def install(report,native,manifest,update):
    layer=copy.deepcopy(manifest['pascal']);layer.pop('skipped',None)
    layer.update(module=MODULE,origin='recovered_pascal',source_directory=UNIT,entry_point='ActionDispatch.dpr',
        output_image='ActionDispatch.dll',compiler_profile=b.base.carrier_compile.PROFILE,
        claim='Two official TBasicAction event dispatch bodies; borrowed event ABI verified against native RTTI',
        sources=[dict(path=p,sha256=h) for p,h in sorted(report['sources'].items())],
        functions=[dict(name=r['name'],map_symbol=r['symbol'],unit='Classes',va=r['va'],size=r['size'],indexed_bytes=26,
            file_offset=native.get_offset_from_rva(r['va']-manifest['image_base']),baseline_sha256=r['native_sha256'],
            instructions=len(r['instruction_sizes']),link_proof=b.proof(r)) for r in report['functions']])
    old=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if update:
        assert not old;manifest['pascal_layers'].append(layer);save(D/'recovered/project.json',manifest)
    else:assert old==[layer]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true')
    args=ap.parse_args();before=inputs()
    if not args.freeze:assert before==read(EXP/'inputs-sha256.json')
    report,native,manifest=produce();assert inputs()==before
    install(report,native,manifest,args.install)
    if args.freeze:
        assert not (EXP/'proof.json').exists();save(EXP/'proof.json',report);save(EXP/'inputs-sha256.json',before)
    else:assert read(EXP/'proof.json')==report
    print(json.dumps(dict(passed=True,bodies=2,source_bytes=52,runtime='pending')))


if __name__=='__main__':main()
