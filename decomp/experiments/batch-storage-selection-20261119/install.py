"""Install selected evidence and independently reproduce it from fresh carriers."""
from copy import deepcopy
from uuid import uuid4
from trial import ROOT, v, forms, read, require, digest


def inventory(here):
    historical=here.parent/'controls-paired-20261119/inputs-sha256.json'
    paths={v.D/p for p in read(historical)}
    paths.update([historical, v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'])
    paths.update(here/p for p in ['verify.py','bindings.py','install.py','forecast.json','tool-inputs.json'])
    for path,expected in read(here/'tool-inputs.json').items():
        require(digest(ROOT/path)==expected,'Changed shared verifier '+path)
    return {p.relative_to(v.D).as_posix():digest(p) for p in paths}


def verify_installation(here, families, family_pass, receipts):
    before=inventory(here)
    proof_file=here/'proof.json'
    pins_file=here/'inputs-sha256.json'
    native,_,manifest,pins=v.s.base.p.inputs()
    seed,=[l for l in manifest['pascal_layers'] if l.get('module')==v.MODULE]
    layer=deepcopy(seed)
    layer.update(module=here.name,claim='Toolbar hook lifecycle and form window state from ComCtrls and Forms.',functions=[])
    existing=[l for l in manifest['pascal_layers'] if l.get('module')==here.name]
    occupied=sorted((f['va'],f['va']+f['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
                    if l.get('module')!=here.name for f in l.get('functions',[]))
    rows=[]
    if receipts:
        require(not existing and not proof_file.exists() and not pins_file.exists(),'Existing installed output')
    else:
        require(read(pins_file)==before,'Verifier inventory differs')
    for i,family in enumerate(families):
        if receipts:
            home=ROOT/'.local/storage-selection'/family['arm']
            path,=[p for p in home.glob('pass-*.json') if digest(p)==receipts[i]]
            result=read(path)
            require(result['arm']==family['arm'] and result['producer']==digest(home/'producer.json') and
                    result['forecast']==digest(here/'forecast.json'),'Receipt inputs differ')
        else:
            result=family_pass(family,ROOT/'.local'/('bs-'+uuid4().hex[:12]),'verify')
        for body in family['bodies']:
            row=result['rows'][body['symbol']]['proof']
            va,size=row['va'],row['size']
            require((va,size)==(body['va'],body['size']) and row['symbol']==body['symbol'],'Unexpected receipt body')
            require(not any(a<va+size and va<b for a,b in occupied),'Overlapping owner')
            occupied.append((va,va+size))
            rows.append(row)
            layer['functions'].append(dict(unit=row['symbol'].partition('.')[0],name=row['name'],
                map_symbol=row['symbol'],va=va,size=size,indexed_bytes=size,instructions=len(row['instruction_sizes']),
                link_proof=v.proof(row),baseline_sha256=row['native_sha256'],
                file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
    total=sum(r['size'] for r in rows)
    report=dict(module=here.name,functions=rows,sources={r['path']:r['sha256'] for r in seed['sources']},
                pins={k:h for k,h in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),
                indexed_bytes=total,full_native_bytes=total,outside_index_bytes=0,
                source_edit_completed=False,runtime_tested=False)
    require(before==inventory(here),'Inputs changed during verification')
    if receipts:
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_file.write_bytes(v.ENC(report))
        pins_file.write_bytes(v.ENC(before))
    else:
        require(existing==[layer] and proof_file.read_bytes()==v.ENC(report),'Fresh evidence differs')
    print(f'{len(rows)} bodies / {total} verified bytes')
