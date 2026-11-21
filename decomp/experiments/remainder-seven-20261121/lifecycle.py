"""Attempt full graph/replay for every section that matched its two startup slots."""
import argparse
from pathlib import Path
from screen import HERE,base,carrier_inventory,SCAN_HASH
from address_link import image_bytes,LinkFailure
from bisect import bisect_right

def verify(scan_file,report):
    if base.digest(scan_file.read_bytes())!=SCAN_HASH: raise ValueError('Different historical report')
    scan=base.read(scan_file)
    project=base.read(base.PROJECT/'project.json')
    inventory,_=carrier_inventory(project,[Path(c['path']) for c in scan['carriers']],set())
    items={item['key']:item for item in inventory}
    native=base.engine.load_image()
    names,owners,spans,starts=base.names_and_bounds()
    out=[]
    for batch in report['results']:
        rows=[r for r in batch['history'] if r['kind']=='source' and r['status']=='explicit_section_with_statement_line'
              and r['compiled_finalizer_match'] and r['native_finalizer_match']]
        if not rows: continue
        image,text,entries=base.engine.read_carrier(items[batch['carrier']])
        bounds=base.MapBounds(text,image,entries)
        known=base.engine.unique_bindings(entries,names)
        handlers=tuple(a for a,b in known.items() if b==0x404d1c)
        for r in rows:
            ca,va=r['ca'],r['va']
            unit=r['symbol'].split('.')[0]
            top=bounds.for_unit(unit)[ca]['upper_bound']
            right=owners.get(va,starts[bisect_right(starts,va)])
            item=dict(va=va,symbol=r['symbol'],compiled=ca,native_index_end=owners.get(va))
            try:
                code,_=base.bounded_body(image,ca,top,profile='recovery',finally_handlers=handlers)
                raw,_=base.bounded_body(native,va,right,profile='recovery',finally_handlers=(0x404d1c,) if handlers else ())
                item.update(compiled_size=len(code),native_size=len(raw))
                item['complete_index_owner']=owners.get(va)==va+len(raw) and not any(a<va+len(raw) and b>va and o!=va for a,b,o in spans)
                patches=base.prove_body(code,ca,image,raw,va,native,known,finally_handlers=(0x404d1c,) if handlers else ())
                proof=dict(schema=1,compiled_va=ca,native_va=va,size=len(code),compiled_sha256=base.digest(code),
                    native_sha256=base.digest(raw),instruction_sizes=[i.size for i in base.decode(code,ca)],patches=patches,compiled_finally_handlers=list(handlers))
                if base.replay_link(code,ca,image,va,proof)!=raw: raise ValueError('Different replay')
                item['status']='replayed'
            except (ValueError,IndexError,KeyError) as exc: item['status']=str(exc)
            out.append(item)
    return out

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',required=True,type=Path)
    args=parser.parse_args()
    result=verify(args.scan,base.read(HERE/'diagnostics.json'))
    (HERE/'lifecycle-results.json').write_bytes(base.encode(result))
    print(result,flush=True)
