from pathlib import Path
import csv, json, hashlib, subprocess, collections, re

ROOT=Path(__file__).resolve().parents[4]
OUT=Path(__file__).resolve().parent

def load(path): return json.loads((ROOT/path).read_bytes())
def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def write(name, rows):
    (OUT/(name+'.json')).write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
    if rows:
        with (OUT/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
            w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n');w.writeheader()
            for row in rows:w.writerow({k:json.dumps(v,ensure_ascii=False) if isinstance(v,(list,dict)) else v for k,v in row.items()})

project=load('decomp/recovered/project.json');ledger=load('recovery/accepted.json');accepted={r['va']:r for r in ledger['functions']}
assert len(accepted)==len(ledger['functions'])
all_layers=[project['pascal']]+project['pascal_layers'];layers=[];units=collections.defaultdict(lambda: {'installed_bodies':0,'installed_full_bytes':0,'accepted_bodies':0,'accepted_indexed_bytes':0,'accepted_full_bytes':0,'layer_ids':set(),'proof_sources':set()}); seen=set()
for i,layer in enumerate(all_layers):
    funcs=layer.get('functions',[]); name=layer.get('module') or layer.get('source_directory') or 'base-pascal'; lid=f'{i:03d}:{name}'
    proofs=set();credit=0;credit_indexed=0;credit_full=0; overlaps=[]
    for f in funcs:
        va=f['va'];assert va not in seen,(lid,va);seen.add(va)
        u=f.get('unit') or f.get('map_symbol','').split('.')[0] or '(unknown)';k=(u,layer.get('origin') or 'legacy_unspecified');q=units[k];q['installed_bodies']+=1;q['installed_full_bytes']+=f['size'];q['layer_ids'].add(lid)
        if va in accepted:
            a=accepted[va];n=sum(hi-lo for lo,hi in a['indexed_ranges']);full=sum(hi-lo for lo,hi in a['ranges']);credit+=1;credit_indexed+=n;credit_full+=full;proofs.update(a['proof_sources']);q['accepted_bodies']+=1;q['accepted_indexed_bytes']+=n;q['accepted_full_bytes']+=full;q['proof_sources'].update(a['proof_sources'])
    dirs=sorted(set(([layer['source_directory']] if layer.get('source_directory') else [])+layer.get('unit_directories',[])))
    guides=[]
    for d in dirs:
        for candidate in (ROOT/'decomp/recovered'/d/'README.md',ROOT/'decomp/recovered'/d/'GUIDE.md'):
            if candidate.is_file():guides.append(candidate.relative_to(ROOT).as_posix())
    for path in proofs:
        if path.startswith('decomp/experiments/'):
            for leaf in ['GUIDE.md','README.md']:
                p=ROOT/Path(path).parent/leaf
                if p.is_file():guides.append(p.relative_to(ROOT).as_posix())
    origin=layer.get('origin') or 'legacy_unspecified'
    layers.append(dict(layer_id=lid,origin=origin,classification=('stock_dcu_no_source_credit' if origin=='stock_dcu' else 'accepted_source_intervals_only'),source_directories=dirs,installed_bodies=len(funcs),installed_full_bytes=sum(f['size'] for f in funcs),accepted_bodies=credit,accepted_indexed_bytes=credit_indexed,accepted_full_bytes=credit_full,accepted_outside_index_bytes=credit_full-credit_indexed,proof_sources=sorted(proofs),guides=sorted(set(guides)),api_status='see linked guides; unknown when absent',source_edit_status='see readiness table; otherwise unknown',runtime_status='see readiness table; otherwise unknown'))
unitrows=[]
for (unit,origin),q in sorted(units.items()):unitrows.append(dict(unit=unit,origin=origin,**{k:sorted(v) if isinstance(v,set) else v for k,v in q.items()}))
write('layers',layers);write('units',unitrows)
tracked=subprocess.check_output(['git','ls-files','-z','--','decomp/reference/delphi7/Source','decomp/reference/delphi7/license.txt','decomp/recovered','decomp/experiments','decomp/source','decomp/game'],cwd=ROOT).decode().split('\0')
files=[];seenpath=set();suffixes={'.pas','.inc','.dpr','.dfm','.res','.rc','.obj','.dcu','.asm'}
for path in sorted(tracked):
    if not path or path in seenpath:continue
    seenpath.add(path);p=ROOT/path
    if not p.is_file():continue
    parts=Path(path).parts;suffix=p.suffix.lower()
    if path.startswith('decomp/reference/delphi7/Source/'):
        role='uninstalled_delphi_reference';family='Delphi7/'+(parts[4] if len(parts)>4 else '(root)')
    elif path=='decomp/reference/delphi7/license.txt':
        role='delphi_reference_license';family='Delphi7/license'
    elif suffix not in suffixes:continue
    elif path.startswith('decomp/recovered/'):
        role='recovered_carrier_or_support';family='recovered/'+parts[2]
    elif path.startswith('decomp/experiments/'):
        role='experiment_or_frozen_snapshot';family='experiment/'+parts[2]
    else:role='available_source_or_support';family='/'.join(parts[:3])
    files.append(dict(path=path,family=family,role=role,extension=suffix,size=p.stat().st_size,sha256=digest(p),installed_carrier_layers=[l['layer_id'] for l in layers if any(path.startswith('decomp/recovered/'+d+'/') for d in l['source_directories'])]))
write('source-files',files)
families=[]
for family in sorted({x['family'] for x in files}):
    rows=[x for x in files if x['family']==family];unique={x['sha256']:x['size'] for x in rows}
    families.append(dict(family=family,role=rows[0]['role'],files=len(rows),pascal_files=sum(x['extension']=='.pas' for x in rows),file_bytes=sum(x['size'] for x in rows),unique_content_files=len(unique),unique_content_bytes=sum(unique.values()),source_credit='not implied by availability',evidence='source-files.json'))
write('source-families',families)
bysha=collections.defaultdict(list)
for f in files:bysha[f['sha256']].append(f['path'])
write('content-dedup',[dict(sha256=h,size=next(x['size'] for x in files if x['sha256']==h),copies=len(paths),paths=paths) for h,paths in sorted(bysha.items())])
readiness=[]
for line in (ROOT/'PROGRESS.md').read_text(encoding='utf-8').splitlines():
    m=re.match(r'^\| \[([^\]]+)\]\(([^)]+)\) \| (.*?) \| (.*?) \|$',line)
    if m:readiness.append(dict(subsystem=m[1],evidence=m[2],evidence_exists=(ROOT/m[2]).is_file(),documented_stage=m[3],documented_remaining=m[4],api_source_edit_runtime='interpret only as explicitly documented; otherwise unknown'))
write('readiness',readiness)
assert all(x['evidence_exists'] for x in readiness)
assert sum(x['accepted_bodies'] for x in layers)==sum(1 for x in seen if x in accepted)
ref=[f for f in files if f['role']=='uninstalled_delphi_reference'];assert sum(x['extension']=='.pas' for x in ref)==695

uninstalled=[]
for va,a in sorted(accepted.items()):
    if va not in seen:
        uninstalled.append(dict(va=va,full_bytes=sum(hi-lo for lo,hi in a['ranges']),indexed_bytes=sum(hi-lo for lo,hi in a['indexed_ranges']),ranges=a['ranges'],proof_sources=a['proof_sources'],status='accepted ledger, no matching installed function entry; inspect proof and installation route'))
write('accepted-not-in-layer-entries',uninstalled)
dependencies=[
 dict(category='source_owned_data',item='EPSILON2 initial Single',status='source-owned 4 bytes only in source-data build route; legacy mixed builder retains opaque bytes',evidence=['decomp/recovered/SOURCE_DATA.md','decomp/recovered/source-data.json','decomp/experiments/source-data-79/verify.py'],next_step='Audit other data and actual runtime writes; do not infer whole subsystem independence'),
 dict(category='source_owned_code',item='Accepted Pascal bodies',status='Only intervals in ledger and installed layer entries; availability of source snapshots alone confers no credit',evidence=['recovery/accepted.json','decomp/recovered/project.json'],next_step='Prove and integrate remaining bodies and connect explicit APIs'),
 dict(category='retained_original_or_unknown',item='Opaque image, ASM fallbacks, stock DCU',status='Mixed build still retains original data and metadata and includes ASM/DCU; counts before replacements overlap source layers',evidence=['decomp/recovered/project.json','PROGRESS.md','decomp/recovered/SOURCE_DATA.md'],next_step='Establish ownership for code/data/metadata/init and remove preserved original inputs'),
 dict(category='metadata_and_initialization',item='VMT, RTTI, globals, initializers and resources',status='Partially retained native; complete inventory and independence unknown',evidence=['PROGRESS.md','decomp/experiments/exe-inventory-20261116/README.md'],next_step='Identify ownership and source-generate with proof'),
 dict(category='external_dependencies',item='OS/system and third-party libraries; game assets',status='Allowed in principle when documented; exact runtime closure remains unknown',evidence=['PROGRESS.md','DEVELOPMENT_DIRECTION.md'],next_step='Identify actual imports, versions, licenses and owned asset/runtime test coverage'),
 dict(category='network_unindexed',item='Named IDR network entries outside frozen index',status='96 names with no indexed start; identity, extents and ownership not yet established',evidence=['decomp/experiments/native-index-audit-20261116/sources/network-unindexed.json'],next_step='Bound with independent evidence, distinguish aliases/tails and audit potential index additions')
]
for d in dependencies:
    assert all((ROOT/x).is_file() for x in d['evidence'])
write('dependencies',dependencies)

summary=dict(schema=1,actor='Niotid',base='b61c80faf730cb66ab979465e9a32f7aeb0764af',purpose='source ownership inventory; not physical EXE partition or new proof',exe_file_bytes=project['original_size'],source_ledger=ledger['source'],installed_layers=len(layers),installed_function_entries=len(seen),installed_accepted_bodies=sum(x['accepted_bodies'] for x in layers),stock_dcu_entries=sum(x['installed_bodies'] for x in layers if x['origin']=='stock_dcu'),asm_reassembled_bytes_before_layer_replacements=project['coverage']['nasm_reassembled_bytes'],opaque_indexed_instruction_bytes_before_layer_replacements=project['coverage']['opaque_indexed_instruction_bytes'],warning='ASM/opaque counters overlap later replacement layers; do not sum as a physical partition. See current whole-file audit.',delphi_reference_files=len(ref),delphi_reference_license_files=sum(f['role']=='delphi_reference_license' for f in files),accepted_not_installed_entries=len(uninstalled),delphi_reference_pascal_files=sum(x['extension']=='.pas' for x in ref),source_file_rows=len(files),source_unique_content=len(bysha),progress_readiness_rows=len(readiness),input_sha256={p:digest(ROOT/p) for p in ['decomp/recovered/project.json','recovery/accepted.json','PROGRESS.md','decomp/recovered/SOURCE_DATA.md','decomp/recovered/source-data.json','decomp/reference/delphi7/manifest.json','decomp/experiments/exe-inventory-20261116/report/summary.json']})
(OUT/'summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print(json.dumps(summary,ensure_ascii=False,indent=2))


