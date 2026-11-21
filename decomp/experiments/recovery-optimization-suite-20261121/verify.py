"""Replay concrete Delphi witnesses and deliberately invalidate individual premises."""
import argparse
from collections import Counter
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
import recovery_scan_engine as e
import recovery_scan_strategies as st
from recovery_field_witness import field_pair
from recovery_frontier import verified_graph
from recovery_scan_inputs import PROJECT,carrier_inventory,names_and_bounds,read
from recovery_pe_index import load_indexed_pe
from recovery_scan import atomic_json

def verify(args):
    scan=read(args.scan)
    rows=scan['results']
    plan=read(args.frontier)
    inventory,_=carrier_inventory(read(PROJECT/'project.json'),[Path(c['path']) for c in scan['carriers']],set())
    items={i['key']:i for i in inventory}
    native=e.load_image()
    names,owners,_,starts=names_and_bounds()
    def carrier(k): return e.read_carrier(items[k])
    report={}
    hist=read(HERE.parent/'remainder-seven-20261121/diagnostics.json')
    from recovery_scan_review import Review
    from unittest.mock import patch
    rejects=[]
    for batch in hist['results']:
        subset=[r for r in batch['history'] if r['kind']=='vmt']
        if not subset: continue
        compiled,text,entries=carrier(batch['carrier'])
        with patch.object(e,'NATIVE',native,create=True),patch.object(e,'COMMON',dict(names=names),create=True):
            review=Review(compiled,text,entries,items[batch['carrier']])
        left,right=st.destructor(compiled,'TSynEditMarkList'),st.destructor(native,'TSynEditMarkList')
        for r in subset:
            assert left['destroy']==r['ca'] and right['destroy']!=r['va'] and left['chain']!=right['chain']
            veto=review.reject_class((r['symbol'],r['ca'],r['ca']+4,r['va'],False))
            assert veto and veto['status']=='deferred' and veto['vmt']['slot']==-4
            rejects.append(r['va'])
    assert len(rejects)==20
    report['destructor_negatives']=dict(rows=len(rejects),addresses=sorted(set(rejects)),compiled=left,native=right)
    ctor=[r for r in rows if r.get('constructor_graphs')]
    a=next(r for r in ctor if all('graph' in x for x in r['constructor_graphs']))
    va=a['va']; graph=a['constructor_graphs'][1]['graph']
    runtime=(graph['classcreate'],graph['afterconstruction'])
    assert st.constructor(native,va,graph['end'],runtime)['size']==graph['end']-va
    assert 'refusal' in st.constructor(native,va,graph['end'],(runtime[0]+1,runtime[1]))
    raw=bytearray(native.__data__)
    off=native.get_offset_from_rva(graph['fs_unlink']-native.OPTIONAL_HEADER.ImageBase)
    assert raw[off]==0x64
    raw[off]=0x90
    assert 'refusal' in st.constructor(load_indexed_pe(bytes(raw)),va,graph['end'],runtime)
    report['constructors']=dict(routed=len(ctor),unique=len({r['va'] for r in ctor}),both_graphs=sum(all('graph' in g for g in r['constructor_graphs']) for r in ctor),
        positive=va,rejected=['different allocation runtime','missing FS restore'])
    sw=[r for r in rows if r.get('switch_tables')]
    both=[r for r in sw if all(r['switch_tables'])]
    assert both and all(t['count']==len(t['targets']) for r in both for side in r['switch_tables'] for t in side)
    from recovery_scan_profiles import switch
    from struct import pack_into
    case=both[0]
    va=case['va']
    table=case['switch_tables'][1][0]
    data=bytearray(native.__data__)
    offset=native.get_offset_from_rva(va+table['offset']-native.OPTIONAL_HEADER.ImageBase)
    from bisect import bisect_right
    switch_high=owners.get(va,starts[bisect_right(starts,va)])
    pack_into('<I',data,offset,switch_high+8)
    try: switch.bounded(load_indexed_pe(bytes(data)),va,switch_high,(0x404d1c,))
    except ValueError as exc: assert 'owned_table_target' in str(exc),str(exc)
    else: raise AssertionError('Jump-table target outside owner was accepted')
    report['switches']=dict(routed=len(sw),both=len(both),example=both[0]['va'])
    r=next(r for r in rows if r['va']==0x420a04 and r.get('lifecycle',{}).get('status')=='paired_unit_counter')
    c,text,entries=carrier(r['carrier'])
    ca,va=r['compiled'],r['va'];unit=r['symbol'].split('.')[0]
    pair=st.lifecycle_pair(c,native,entries,names,unit,ca,va)
    assert pair['native']['cell']==0x8ffcdc and pair['compiled']['cell']==0x41a858
    assert st.lifecycle_pair(c,native,entries,names,unit,ca,va+1)['status']=='different_finalizer_slot'
    with verified_graph(args.graph) as db:
        sites=db.execute("SELECT site FROM operand WHERE target=? AND width=4 AND access=3",(pair['native']['cell'],)).fetchall()
    assert {x[0] for x in sites}=={pair['native']['init_site'],pair['native']['fini_site']}
    known=e.unique_bindings(entries,names)
    ctop=e.MapBounds(text,c,entries).for_unit(unit)[ca]['upper_bound']
    from bisect import bisect_right
    nt=owners.get(va,starts[bisect_right(starts,va)])
    handlers=tuple(a for a,v in known.items() if v==0x404d1c)
    code,_=e.bounded_body(c,ca,ctop,profile='recovery',finally_handlers=handlers)
    body,_=e.bounded_body(native,va,nt,profile='recovery',finally_handlers=(0x404d1c,))
    def trial(bindings):
        try: return e.prove_body(code,ca,c,body,va,native,bindings,finally_handlers=(0x404d1c,))
        except ValueError as err: return str(err)
    before=trial(known)
    after=trial(known|{pair['compiled']['cell']:pair['native']['cell']})
    assert isinstance(before,str) and '0041a858 -> 008ffcdc' in before and before!=after
    report['lifecycle']=dict(pair=pair,before=before,after=after,sites=sites)
    methods=('appevnts.tmulticaster.begindispatch','appevnts.tmulticaster.enddispatch')
    for item in inventory:
        if 'appevnts' not in item['units']: continue
        c,text,entries=carrier(item['key'])
        table=e.MapBounds(text,c,entries).for_unit('appevnts')
        sites=[]
        for name in methods:
            native_at,=names[name]
            cas=[a for a,m in table.items() if name=='appevnts.'+m['name'].lower()]
            if len(cas)!=1: break
            ca=cas[0]
            code,_=e.bounded_body(c,ca,table[ca]['upper_bound'],profile='recovery')
            sites.append((ca,ca+len(code),native_at,owners[native_at]))
        if len(sites)!=2: continue
        receipt=field_pair(c,native,'TMultiCaster',sites,60,4)
        if receipt:
            assert not field_pair(c,native,'TMultiCaster',sites,60,2)
            report['field']=receipt
            break
    assert 'field' in report
    nested=st.load('remainder-seven-20261121/retention.py')
    directory=PROJECT/'pascal-variant-source-probe-20261121'
    for name,wrappers in [('FrameControl',[]),('FrameProbe',nested.WRAPPERS)]:
        assert (directory/(name+'.dpr')).read_text()==st.typed_probe(name,'C3StockVariants',wrappers)
    proof=read(HERE.parent/'remainder-seven-20261121/proof.json')['functions'][0]
    accesses=st.frame_accesses(native,proof['va'],proof['size'])
    assert {(-256,4),(-764,8),(-768,8)}<={(disp,scale) for _,disp,scale,_,_ in accesses}
    report['frame']=dict(va=proof['va'],accesses=accesses,sibling=proof['ownership']['rejected_sibling'],
                         retention=proof['ownership']['retention_counts_control_then_probe'])
    import sqlite3
    from recovery_scan_pe_cache import cached_carrier
    db=sqlite3.connect(':memory:')
    db.execute('CREATE TABLE carrier(key TEXT PRIMARY KEY,payload BLOB,checksum TEXT)')
    counts=Counter()
    test_item=items[rows[0]['carrier']]
    c0,_,e0=cached_carrier(db,'test',test_item,counts)
    c1,_,e1=cached_carrier(db,'test',test_item,counts)
    assert e0==e1 and e.relocation_types(c0)==e.relocation_types(c1) and counts['pe_map_hits']==1
    db.execute("UPDATE carrier SET checksum='wrong'")
    try: cached_carrier(db,'test',test_item,counts)
    except ValueError as err: assert 'Damaged PE/MAP index' in str(err)
    else: raise AssertionError('Corrupted PE/MAP index accepted')
    db.close()
    report['cache_negative']='altered PE/MAP receipt refused'
    queues=plan['queues']
    assert sum(map(len,queues.values()))==len({v for vs in queues.values() for v in vs})==len(plan['worklist'])
    assert all(not r['installed'] and not r['proved_body'] for r in plan['worklist'])
    report['frontier']=dict(states=plan['states'],queues={k:len(v) for k,v in queues.items()},neighbors=plan['neighbors'],
      counts=plan['selection_stats'],reverse=sum(bool(r['proved_children']) for r in plan['worklist']),
      frequencies=len(plan['frequencies']),field_pairs=len(plan['field_candidates']),dependencies=plan['dependencies'],
      anchors=dict(Counter(a['via'] for rr in plan['anchored'].values() for a in rr)),profiles=len(plan['profiles_by_unit']))
    report['frontier']['neighbors']={k:len(v) for k,v in plan['neighbors'].items()}
    atomic_json(args.out,report)
    print('Verified',', '.join(report),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for key in ('scan','graph','frontier','out'): p.add_argument('--'+key,required=True,type=Path)
    verify(p.parse_args())
