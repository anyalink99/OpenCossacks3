"""Batch proof/integration of linked stock DCUs, separately from recovered source."""
import argparse
from collections import Counter, defaultdict
import copy
import json
from pathlib import Path
import re
import time

from address_link import LinkFailure, decode, image_bytes, load_pe, prove_body, sha
from batch_recovery import checkpoint, fresh_sources, job_lock
from fixed_image import ROOT, TARGET, compile_pascal, pascal_sets
from rtl_catalog import canonical


def map_entries(text, pe):
    code=next(s for s in pe.sections if s.Characteristics & 0x20)
    data=next(s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'data',b'.data'))
    bases={1:pe.OPTIONAL_HEADER.ImageBase+code.VirtualAddress,
           2:pe.OPTIONAL_HEADER.ImageBase+data.VirtualAddress}
    contributions,publics=[],set()
    for line in text.splitlines():
        match=re.match(r'\s*000([12]):([0-9a-fA-F]{8})\s+(.*)',line)
        if not match:
            continue
        segment,offset,words=int(match[1]),int(match[2],16),match[3].split()
        if len(words)>1 and any(w.startswith('M=') for w in words):
            owner=next(w[2:] for w in words if w.startswith('M='))
            contributions.append((segment,offset,offset+int(words[0],16),owner))
        elif len(words)==1:
            publics.add((segment,offset,words[0]))
    result=[]
    for segment,offset,name in sorted(publics):
        if name.startswith('.'):
            continue  # anonymous unit counters need separate ownership proof
        owners={owner for section,lo,hi,owner in contributions if section==segment and lo<=offset<hi}
        if len(owners)!=1:
            continue
        owner=next(iter(owners))
        if not name.lower().startswith(owner.lower()+'.'):
            name=owner+'.'+name
        result.append({'symbol':name,'address':bases[segment]+offset,'segment':segment})
    return result


def unique_names(rows):
    grouped=defaultdict(set)
    for row in rows:
        grouped[canonical(row['symbol'])].add(row['address'])
    return {name:next(iter(addresses)) for name,addresses in grouped.items() if len(addresses)==1}


def run(project, binary, index_path, session_path, workbench, retry=False):
    started=time.monotonic()
    with job_lock(project):
        path=project/'project.json'
        manifest=json.loads(path.read_text(encoding='utf-8'))
        native_data,original_build=binary.read_bytes(),workbench.read_bytes()
        index=json.loads(index_path.read_text(encoding='utf-8'))
        session=json.loads(session_path.read_text(encoding='utf-8'))
        catalog=json.loads((ROOT/'reference/library_matches.json').read_text(encoding='utf-8'))
        if (sha(native_data)!=TARGET or manifest['original_sha256']!=TARGET or
                index['snapshot']['sha256']!=TARGET or session['reference_sha256']!=TARGET or
                catalog['input_sha256']!=TARGET or sha(original_build)!=session['rebuilt_sha256']):
            raise ValueError('Library proof inputs changed or belong to another game')
        fresh_sources(session)
        directory=project/'pascal-stock-rtl'
        previous=next((s for s in manifest.get('pascal_layers',[]) if s.get('source_directory')=='pascal-stock-rtl'),None)
        if directory.exists() and (not retry or previous is None):
            raise ValueError('Stock library layer exists; refusing to overwrite it')
        directory.mkdir(exist_ok=True)
        source=ROOT/'probes/LibraryProbe.dpr'
        destination=directory/source.name
        if previous:
            for item in previous['sources']:
                if sha((project/item['path']).read_bytes())!=item['sha256']:
                    raise ValueError('Stock library sources changed; no automatic overwrite')
            settings=copy.deepcopy(previous)
        else:
            destination.write_bytes(source.read_bytes())
            settings=copy.deepcopy(manifest['pascal'])
            settings.update(source_directory='pascal-stock-rtl',entry_point='LibraryProbe.dpr',
                        output_image='LibraryProbe.exe',origin='stock_dcu',functions=[],skipped=[],
                        sources=[{'path':'pascal-stock-rtl/LibraryProbe.dpr','sha256':sha(destination.read_bytes())}],
                        claim='Stock DCUs freshly linked, not RTL/VCL rebuilt from recovered Pascal source')
        report_path=project/'build/stock-rtl-report.json'
        checkpoint(report_path,{'status':'compiling','runtime_tested':False})
        try:
            compiled=compile_pascal(project,settings)
        except (OSError,RuntimeError,ValueError) as error:
            checkpoint(report_path,{'status':'compile_failed','detail':str(error),'runtime_tested':False})
            raise
        native=load_pe(native_data)
        original_pe=load_pe(original_build)
        old_rows=map_entries(workbench.with_suffix('.map').read_text(encoding='utf-8'),original_pe)
        new_rows=map_entries((directory/'build/LibraryProbe.map').read_text(encoding='utf-8'),compiled)
        old_names,new_names=unique_names(old_rows),unique_names(new_rows)
        pinned={r['rebuilt']:r['native'] for r in session['linked_addresses']}
        bindings={new_names[name]:pinned[address] for name,address in old_names.items()
                  if name in new_names and address in pinned}
        # Same uniquely identified stock symbol is a call/ABI binding, not a
        # callee-body proof. Each candidate body still requires exact fresh
        # linking independently below; unverified callees stay in the native EXE.
        candidates={canonical(r['symbol']):r for r in catalog['matches']+catalog['identities']}
        for name,row in candidates.items():
            if name in new_names:
                bindings[new_names[name]]=int(row['address'],16)
        spans=[]
        by_old={address:name for name,address in old_names.items()}
        for span in session.get('linked_spans',[]):
            name=by_old.get(span['rebuilt'])
            if name in new_names:
                spans.append({**span,'rebuilt':new_names[name]})
        handlers={int(r['address'],16) for r in candidates.values() if r['symbol'].lower()=='system.@handlefinally'}
        existing={r['va'] for s in pascal_sets(manifest) if s is not previous for r in s['functions']}
        accepted,blocked=[],[]
        for name,row in sorted(candidates.items()):
            va=int(row['address'],16)
            if va in existing or name not in new_names:
                continue
            try:
                chunks=index['ranges'].get(str(va),{}).get('chunks',[])
                if len(chunks)!=1 or chunks[0]['start']!=va:
                    raise LinkFailure('native_ownership_not_one_complete_span')
                size=chunks[0]['end']-va
                target=new_names[name]
                raw=image_bytes(native,va,size)
                code=image_bytes(compiled,target,size)
                patches=prove_body(code,target,compiled,raw,va,native,bindings,spans,handlers)
                proof={'schema':1,'compiled_va':target,'native_va':va,'size':size,'compiled_sha256':sha(code),
                       'native_sha256':sha(raw),'instruction_sizes':[i.size for i in decode(code,target)],
                       'patches':patches,'compiled_finally_handlers':[a for a,b in bindings.items() if b in handlers]}
                accepted.append({'name':row['symbol'],'unit':row['unit'],'va':va,'size':size,
                                 'file_offset':native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase),
                                 'baseline_sha256':sha(raw),'instructions':len(proof['instruction_sizes']),
                                 'link_proof':proof,'map_symbol':row['symbol'],'origin':'stock_dcu'})
            except (ValueError,LinkFailure) as error:
                blocked.append({'name':row['symbol'],'va':va,'reason':getattr(error,'reason','library_error'),
                                'detail':str(error)})
        settings['functions'],settings['skipped']=accepted,blocked
        if previous:
            manifest['pascal_layers'][manifest['pascal_layers'].index(previous)]=settings
        else:
            manifest.setdefault('pascal_layers',[]).append(settings)
        report={'schema':1,'seconds':round(time.monotonic()-started,3),'status':'verified_candidates',
                'linked_identity_bindings':len(bindings),'candidates':len(accepted)+len(blocked),
                'stock_dcu_linked_bodies':len(accepted),'stock_dcu_linked_bytes':sum(r['size'] for r in accepted),
                'blocked_reasons':dict(Counter(r['reason'] for r in blocked)),
                'accepted':accepted,'blocked':blocked,'runtime_tested':False,'claim':settings['claim']}
        checkpoint(path,manifest)
        checkpoint(project/'build/stock-rtl-report.json',report)
        print(json.dumps({k:v for k,v in report.items() if k not in ('accepted','blocked')},indent=2),flush=True)
        return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'.local/automation')
    parser.add_argument('--binary',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--session',type=Path,default=ROOT/'.local/match/session.json')
    parser.add_argument('--workbench',type=Path,default=ROOT/'.local/build/project/Cossacks.exe')
    parser.add_argument('--retry',action='store_true',help='Refresh proofs without changing pinned layer sources')
    opts=parser.parse_args(args)
    run(opts.project.resolve(),opts.binary.resolve(),opts.index.resolve(),opts.session.resolve(),opts.workbench.resolve(),opts.retry)


if __name__=='__main__':
    main()
