"""Rebuild and independently verify the four Controls families as one installed layer."""
import argparse
from copy import deepcopy
from pathlib import Path
from uuid import uuid4

from trial import (BASE, HERE, ROOT, boundary_evidence, forms, prepare, read, require,
                   strict, symbols, v)
from witnesses import extra


def inventory():
    historical=forms.HERE/'inputs-sha256.json'
    files={v.D/p for p in read(historical)}
    files.update((historical,forms.FROZEN,forms.IDR))
    files.update(HERE/name for name in ['verify.py','trial.py','witnesses.py','forecast.json'])
    shared=HERE.parent/'shared-batch-proof-20261118'
    files.update(shared/name for name in ['run.py','evidence.py','call_bindings.py','carrier_context.py'])
    files.add(HERE.parent/'win32-value-helpers-20261118/proof.json')
    return {p.relative_to(v.D).as_posix():v.sha(p.read_bytes()) for p in files}


def observed(families):
    result=[]
    for f in families:
        found={}
        for stage in ['first','retry','targeted','last']:
            path=BASE/str(f['rank'])/(stage+'.json')
            if not path.exists(): continue
            for row in read(path)['rows']:
                if 'proof' in row: found[row['symbol']]=row['proof']
        result.extend(found[b['symbol']] for b in f['bodies'])
    return result


def fresh(families, native,index,manifest,seed,ledger):
    folder=ROOT/'.local'/('pc-'+uuid4().hex[:12])
    sources={r['path']:r['sha256'] for r in seed['sources']}
    built,entries,bounds,_=prepare(folder,manifest,sources,True)
    mapped,idr=symbols(entries)
    source=v.source_entries()
    rows=[]
    frozen=read(forms.FROZEN)
    from trial import re
    for f in families:
        args=(f,(built,native),entries,mapped,idr,frozen)
        pairs,_=boundary_evidence(*args)
        for ca,(va,_) in extra(f,(built,native),mapped,idr,index).items():
            require(pairs.get(ca,va)==va,'Conflicting evidence')
            pairs[ca]=va
        for row in f['bodies']:
            impl=[s for s in source[row['symbol'].lower()] if not re.search(r'\bforward\s*;',s,re.I)]
            require(len(impl)==1 and not re.search(r'\basm\b|\bassembler\b',impl[0],re.I),'Pascal source differs')
            rows.append(strict(row,(built,native),index,bounds,mapped,idr,pairs,ledger))
    return rows


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--install-new',action='store_true')
    args=parser.parse_args()
    proof=HERE/'proof.json'
    pins_file=HERE/'inputs-sha256.json'
    before=inventory()
    families=read(HERE/'forecast.json')['families']
    native,index,m,pins=v.s.base.p.inputs()
    ledger=read(ROOT/'recovery/accepted.json')['functions']
    seed,=[l for l in m['pascal_layers'] if l.get('module')==v.MODULE]
    if args.install_new:
        require(not proof.exists() and not pins_file.exists(),'Existing frozen output')
        rows=observed(families)
    else:
        require(read(pins_file)==before,'Verifier input changed')
        rows=fresh(families,native,index,m,seed,ledger)
    total=sum(r['size'] for r in rows)
    report=dict(module=HERE.name,functions=rows,sources={r['path']:r['sha256'] for r in seed['sources']},
                pins={k:h for k,h in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),
                indexed_bytes=total,full_native_bytes=total,outside_index_bytes=0,source_edit_completed=False,runtime_tested=False)
    layer=deepcopy(seed)
    layer.update(module=HERE.name,claim='Controls capture, drag/drop and window-atom management from the original Pascal unit.',functions=[])
    occupied=sorted((f['va'],f['va']+f['size']) for l in [m['pascal'],*m['pascal_layers']]
                    if l.get('module')!=HERE.name for f in l.get('functions',[]))
    for r in rows:
        at,size=r['va'],r['size']
        require(not any(a<at+size and at<b for a,b in occupied),'Overlapping installed owner')
        occupied.append((at,at+size))
        layer['functions'].append(dict(unit='Controls',name=r['name'],map_symbol=r['symbol'],va=at,size=size,
            indexed_bytes=size,instructions=len(r['instruction_sizes']),link_proof=v.proof(r),
            baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(at-m['image_base'])))
    same=[l for l in m['pascal_layers'] if l.get('module')==HERE.name]
    require(inventory()==before,'Inputs changed during verification')
    if args.install_new:
        require(not same,'Already installed')
        m['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(m))
        proof.write_bytes(v.ENC(report))
        pins_file.write_bytes(v.ENC(before))
    else:
        require(same==[layer] and proof.read_bytes()==v.ENC(report),'Installed proof differs')
    print(f'{len(rows)} Controls bodies / {total} verified bytes')


if __name__=='__main__':
    main()
