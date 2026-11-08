"""Fresh complete Pascal/MAP/CFG/SEH/HIGHLOW proofs for group contact queries."""
import copy,json,sys,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('GroupProducer74 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_profile64_base58',D/'experiments/script-api-58/build.py');base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
from address_link import image_bytes,sha,decode,relocation_types
from graph_link import code_symbols
sys.path.append(str(D/'experiments/regex-62'));import bitset_finally
sys.path.append(str(D/'experiments/render-settings-62'));import native_bounds
UNIT='pascal-group-producer-74';MODULE='group-producer-74'
read=lambda name:json.loads((EXP/name).read_bytes())


def settings(m):
    cfg=copy.deepcopy(m['pascal'])
    for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries','compiler_support']:
        for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='Probe64.dpr',output_image='Probe64.dll')
    return cfg


def bound(pe,at,upper,handler):
    return bitset_finally.bounded(pe,at,upper,handler)


def native_upper(n,va,index):
    return native_bounds.upper(n,va,index,0x404d1c)


def globals_proof(c,n,names,bindings):
    result=[]
    for row in read('globals.json'):
        value=dict(row);symbol=row['symbol'];at=names[symbol];width=row['width']
        assert width in (8,16,24)
        if row['kind']=='retained_live_reference_cell':
            cells=[a for a,t in relocation_types(c).items()if t==3 and int.from_bytes(image_bytes(c,a,4),'little')==at and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
            assert len(cells)==1 and relocation_types(n).get(row['native_cell'])==3
            assert int.from_bytes(image_bytes(n,row['native_cell'],4),'little')==row['native_variable']
            bindings[cells[0]]=row['native_cell'];bindings[at]=row['native_variable'];value.update(compiled_cell=cells[0],compiled_variable=at)
        else:
            assert row['kind']=='retained_live_global';bindings[at]=row['native_va'];value['compiled_variable']=at
        section=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
        assert section is not None and not section.Characteristics&0x20000000
        assert at+width<=c.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
        value['native_initial_sha256']=sha(image_bytes(n,row.get('native_va',row.get('native_variable')),width))
        value['source_data_installed']=False
        result.append(value)
    return result


def class_reference(c,n,ref,bindings):
    cv,=base.meta.vmts(c,ref['class_name']);cell=ref['native_cell'];nv=int.from_bytes(image_bytes(n,cell,4),'little')
    assert nv-cell==76 and relocation_types(n).get(cell)==3 and relocation_types(c).get(cv-76)==3
    assert int.from_bytes(image_bytes(c,cv-76,4),'little')==cv
    assert int.from_bytes(image_bytes(n,nv-40,4),'little')==ref['native_owning_extent']
    name=int.from_bytes(image_bytes(n,nv-44,4),'little');length=image_bytes(n,name,1)[0]
    assert image_bytes(n,name+1,length).decode('ascii')==ref['native_class']
    assert int.from_bytes(image_bytes(c,cv-40,4),'little')==ref['source_borrowed_prefix']<=ref['native_owning_extent']
    bindings[cv-76]=cell;bindings[cv]=nv
    return dict(ref,compiled_cell=cv-76,compiled_vmt=cv,native_vmt=nv,source_vmt_installed=False)


def clock_proof(c,n,names,bindings):
    cell=0x8fc414;value=0x8fa508;source=names['GroupProducer74.ClockCell']
    assert relocation_types(n).get(cell)==3
    assert int.from_bytes(image_bytes(n,cell,4),'little')==value
    section=c.get_section_by_rva(source-c.OPTIONAL_HEADER.ImageBase)
    assert section is not None and not section.Characteristics&0x20000000
    assert source+4<=c.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
    assert bindings[source]==cell
    return dict(symbol='GroupProducer74.ClockCell',compiled_cell=source,native_cell=cell,native_initial_value=value,width=4,source_data_installed=False,native_variable=value,native_variable_initial_sha256=sha(image_bytes(n,value,4)))


def run():
    n,index,m,pins=base.p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-producer74-'))
    shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
    c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/Probe64.map').read_text();entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};symbols={}
    for unit in read('units.json'):symbols.update(code_symbols(text,c,unit,allow_methods=True))
    targets=read('targets.json');bindings={names[k]:v for k,v in targets.items()if k in names};globals=globals_proof(c,n,names,bindings);rows=[]
    globals.append(clock_proof(c,n,names,bindings))
    class_refs=[class_reference(c,n,ref,bindings)for ref in read('class-refs.json')]
    for spec in read('api.json')+read('reused.json'):
        label,va=spec['symbol'],spec['va'];at=names[label]
        upper=native_upper(n,va,index)if spec['native_has_finally']else next(q['end']for q in index['snapshot']['functions']if q['ea']==va)
        raw,ng=bound(n,va,upper,0x404d1c);code,cg=bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
        if not spec['native_has_finally']:assert not ng['frames']and not cg['frames']
        patches=base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=[0x404d1c]);chunks=index['ranges'][str(va)]['chunks'];indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
        rows.append(dict(symbol=label,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='MATCH',bounds='ordinary'))
    reused=[dict(q,status='reused_pascal_exact_no_credit',source_credit=0,body_installed=False)for q in rows if q['va']in {r['va']for r in read('reused.json')}];rows=[q for q in rows if q['va']not in {r['va']for r in reused}]
    layouts=[]
    for row in read('layouts.json'):
        if row.get('kind')=='record':continue
        cv,=base.meta.vmts(c,row['class_name']);extent=int.from_bytes(image_bytes(c,cv-40,4),'little');assert extent==row['extent']
        layouts.append(dict(row,compiled_vmt=cv,source_view_extent=extent,source_VMT_installed=False,native_owning_lifetime_verified=False))
        if row.get('native_class'):
            nv,=base.meta.vmts(n,row['native_class'])
            assert nv==row['native_vmt']
            assert int.from_bytes(image_bytes(n,nv-40,4),'little')==row['native_extent']
            assert extent<=row['native_extent']
    boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,16)),source_credit=0,body_installed=False)for k,v in sorted(targets.items())if k in names and v not in {q['va']for q in rows}]
    report=dict(functions=rows,reused_functions=reused,classes=layouts,globals=globals,class_refs=class_refs,native_boundaries=boundaries,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
    print('producer74',len(rows),'indexed',sum(q['indexed_bytes']for q in rows),'owned',sum(q['size']for q in rows),flush=True)
    return report,c,n,index,names,bindings,out,cfg


if __name__=='__main__':
    report,*_=run();(ROOT/'.local/producer74-draft.json').write_bytes((json.dumps(report,indent=2,default=vars)+'\n').encode())
