"""Prove the nested Increment with its enclosing caller and parent-frame layout."""
import argparse
import importlib.util
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
prior = HERE.parent/'variants-array-info-owner-20261121/verify.py'
spec = importlib.util.spec_from_file_location('array_owner_base', prior)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from retention import generate, WRAPPERS

require = base.require
TARGET = 0x419C3C
SLUG = Path(base.SLUG)

def build(work, seed, probe):
    name = 'FrameProbe' if probe else 'FrameControl'
    dpr = SLUG/(name+'.dpr')
    expected = generate(name, WRAPPERS if probe else [])
    require((base.PROJECT/dpr).read_text() == expected, 'Generated DPR differs')
    layer = {k:v for k,v in seed.items() if k not in ('claim','functions','module','skipped')}
    layer.update(entry_point=dpr.name,output_image=name+'.dll',
        sources=[dict(path=p.as_posix(),sha256=base.digest((base.PROJECT/p).read_bytes())) for p in (base.SOURCE,dpr)])
    image,text = base.shared.compile_owned(base.helper,work,layer)
    entries = base.map_entries(text,image)
    return layer,image,base.MapBounds(text,image,entries).for_unit(base.UNIT),base.engine.line_tables(text,image)[base.UNIT]

def frame(image,at,hi):
    import capstone
    dec = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    ins = list(dec.disasm(base.image_bytes(image,at,hi-at),at))
    ops = [i.mnemonic+' '+i.op_str for i in ins]
    def locate(*parts):
        found = [k for k in range(len(ops)-len(parts)+1)
                 if all(o.startswith(p[:-1]) if p.endswith('*') else o==p for o,p in zip(ops[k:],parts))]
        require(len(found)==1, 'Ambiguous or absent parent sequence '+str(parts))
        return found[0]
    callback = locate('mov dword ptr [ebp - 0x308], ecx')
    bounds = locate('lea esi, [ebp - 0x300]', 'mov eax, esi','mov dword ptr [ebp - *')
    cell = ins[bounds+2].op_str.split(',')[0]
    lo = locate('mov eax, '+cell, 'add eax, 4', 'push eax')
    count = locate('sub edx, dword ptr [eax + 4]', 'inc edx','mov eax, '+cell,'mov dword ptr [eax], edx','inc edi','add esi, 8')
    init = locate('lea eax, [ebp - 0x2fc]', 'lea edx, [ebp - 0x100]', 'mov ecx, dword ptr [eax]',
                  'mov dword ptr [edx], ecx','add edx, 4','add eax, 8','dec ebx','jne *')
    require(int(ins[init+7].op_str,16)==ins[init+2].address,'Different coordinate loop')
    dim = locate('push ebp', 'mov ebx, dword ptr [ebp - 0x310]', 'dec ebx','mov eax, ebx','call *','pop ecx','test al, al','je *')
    call = locate('call dword ptr [ebp - 0x308]', 'push ebp','mov eax, ebx','call *','pop ecx','test al, al','jne *')
    require(int(ins[call+6].op_str,16)==ins[dim].address and int(ins[dim+7].op_str,16)==ins[call+1].address,'Different loop edges')
    require(callback<bounds<lo<count<init<dim<call,'Different parent control flow')
    return dict(parent=at,call=ins[call+3].address,target=int(ins[call+3].op_str,16),
                frame_sites=[ins[k].address for k in (callback,bounds,lo,count,init,dim,call)],
                bounds_displacement=-768,low_displacement=-764,point_displacement=-256,point_stride=4,bounds_stride=8)

def child_layout(code,at):
    ops=[i.mnemonic+' '+i.op_str for i in base.decode(code,at)]
    expected={'inc dword ptr [ecx + eax*4 - 0x100]':'ecx',
              'mov ecx, dword ptr [ecx + eax*8 - 0x2fc]':'ecx',
              'add ebx, dword ptr [esi + eax*8 - 0x300]':'esi',
              'cmp ebx, dword ptr [esi + eax*4 - 0x100]':'esi',
              'mov dword ptr [edx + eax*4 - 0x100], ecx':'edx'}
    for op,reg in expected.items():
        require(ops.count(op)==1 and ops[ops.index(op)-1]=='mov '+reg+', dword ptr [ebp + 8]', 'Incorrect static link at '+op)
    k=ops.index('call '+hex(at))
    require(ops[k-3:k]==['mov edx, dword ptr [ebp + 8]','push edx','dec eax'] and ops[k+1]=='pop ecx','Recursive frame ABI differs')
    return list(expected)

def verify(work,install):
    native=base.engine.load_image()
    manifest=base.read(base.PROJECT/'project.json')
    layers=[manifest['pascal'],*manifest['pascal_layers']]
    seed,=[s for s in layers if s.get('module')==base.SEED]
    require((base.PROJECT/base.SOURCE).read_bytes()==base.STOCK.read_bytes().replace(b'unit Variants;',b'unit C3StockVariants;',1),'Different source')
    _,_,control,_=build(work/'control',seed,False)
    layer,compiled,bounds,lines=build(work/'probe',seed,True)
    retained={}
    for name in ('vararraydimcount','varisarray','increment','vararraycopyforeach','varcopynoind','getvardataarrayinfo'):
        retained[name]=[sum(r['name'].lower()==name for r in table.values()) for table in (control,bounds)]
    require(retained['varisarray'][1]==2 and retained['increment'][1]==2 and
        any(a<b for a,b in retained.values()),'Retention control failed: '+str(retained))
    names,owners,spans,_=base.names_and_bounds()
    pn,=names['variants.vararraycopyforeach']
    pc,=[at for at,r in bounds.items() if r['name'].lower()=='vararraycopyforeach']
    cf=frame(compiled,pc,bounds[pc]['upper_bound'])
    nf=frame(native,pn,owners[pn])
    ca,va=cf['target'],nf['target']
    require(va==TARGET and bounds[ca]['name'].lower()=='increment','Different child')
    parsed=base.engine.declarations.source_index(work/'probe'/base.SOURCE)
    src=(base.PROJECT/base.SOURCE).read_text(encoding='latin1').splitlines()
    line=max((pos,n) for pos,n in lines if pc<=pos<=cf['call'])[1]
    require(src[line-1].strip()=='until not Increment(LDimCount - 1);','Unexpected caller line')
    code,cg=base.graph(compiled,ca,bounds[ca]['upper_bound'])
    raw,ng=base.graph(native,va,owners[va])
    require(len(code)==len(raw)==owners[va]-va,'Incomplete owned interval')
    access=child_layout(code,ca)
    require(child_layout(raw,va)==access,'Different child ABI')
    def owner(at,size):
        return base.engine.declarations.source_owner(parsed,lines,base.UNIT+'.'+bounds[at]['name'].lower(),at,size)
    source=owner(ca,len(code))
    declaration=owner(pc,cf['call']+5-pc)['declaration']
    require(source['parent']==declaration,'Mismatched nesting')
    sibling,=[a for a,r in bounds.items() if a!=ca and r['name'].lower()=='increment']
    sibling_code,_=base.graph(compiled,sibling,bounds[sibling]['upper_bound'])
    base.prove_body(sibling_code,sibling,compiled,raw,va,native,{})
    sibling_parent=owner(sibling,len(sibling_code))['parent']
    require(sibling_parent!=declaration and sibling!=cf['target'],'Sibling was not distinguished')
    ref=(HERE/'proof.json').relative_to(base.ROOT).as_posix()
    occupied=[(a,b) for r in base.read(base.ROOT/'recovery/accepted.json')['functions'] if ref not in r['proof_sources'] for a,b in r['ranges']]
    occupied.extend((f['va'],f['va']+f['size']) for l in layers if l.get('module')!=HERE.name for f in l['functions'])
    require(not any(a<va+len(raw) and b>va for a,b in occupied),'Already installed')
    require(not any(a<va+len(raw) and b>va and o!=va for a,b,o in spans),'Overlapping owner')
    patches=base.prove_body(code,ca,compiled,raw,va,native,{})
    proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=base.digest(code),native_sha256=base.digest(raw),
               instruction_sizes=[i.size for i in base.decode(code,ca)],compiled_finally_handlers=[],patches=patches)
    require(base.replay_link(code,ca,compiled,va,proof)==raw,'Replay failed')
    witness=dict(caller=declaration,native=nf,compiled=cf,source_line=line,static_link_accesses=access,
                 rejected_sibling=dict(entry=sibling,parent=sibling_parent),retention_counts_control_then_probe=retained)
    symbol='C3StockVariants.Increment'
    row=dict(proof,va=va,symbol=symbol,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,ownership=witness,
             source=dict(source,path=base.SOURCE.as_posix()),native_chunks=[dict(start=va,end=va+len(raw))],
             profile='ordinary',status='full_pascal_exact',indexed_bytes=len(raw),outside_index_bytes=0)
    layer.update(module=HERE.name,claim='Nested editable RTL with verified parent frame, static link and exact replay.',
        functions=[dict(unit='C3StockVariants',name='Increment',va=va,size=len(raw),indexed_bytes=len(raw),baseline_sha256=base.digest(raw),
            file_offset=native.get_offset_from_rva(va-manifest['image_base']),instructions=len(proof['instruction_sizes']),link_proof=proof)])
    report=dict(module=HERE.name,functions=[row],accepted_count=1,full_native_bytes=len(raw),indexed_bytes=len(raw),outside_index_bytes=0,
                pins=dict(binary_sha256=base.BASELINE,index_sha256=base.digest((base.ROOT/'decomp/reference/native_ranges.json').read_bytes())),
                sources={s['path']:s['sha256'] for s in layer['sources']},source_edit_completed=False,runtime_tested=False)
    hashes=base.read(prior.parent/'inputs-sha256.json')
    for p in (prior,Path(__file__),HERE/'retention.py',*(base.PROJECT/SLUG/(n+'.dpr') for n in ('FrameControl','FrameProbe'))):
        hashes[p.relative_to(base.ROOT).as_posix()]=base.digest(p.read_bytes())
    present=[l for l in layers if l.get('module')==HERE.name]
    if install:
        require(not present and not (HERE/'proof.json').exists(),'Already staged')
        manifest['pascal_layers'].append(layer)
        (base.PROJECT/'project.json').write_bytes(base.v.ENC(manifest))
        (HERE/'proof.json').write_bytes(base.encode(report))
        (HERE/'inputs-sha256.json').write_bytes(base.encode(hashes))
    else:
        require(present==[layer] and base.read(HERE/'proof.json')==report and base.read(HERE/'inputs-sha256.json')==hashes,'Fresh proof differs')
    print('Verified',hex(va),len(raw),'bytes',retained,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='variant-frame-') as t:
        verify(Path(t),args.install)
