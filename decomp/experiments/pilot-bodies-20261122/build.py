"""Fresh Pascal/MAP/CFG/link proof for the 80 accepted-but-uninstalled pilot bodies."""
import importlib.util,json,shutil,sys,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_pilot_bodies_base65',D/'experiments/script-object-api-65/build.py')
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
import prepare
UNIT=prepare.UNIT;MODULE='pilot-bodies-20261122';ENTRY=prepare.ENTRY;IMAGE='PilotBodies.dll'
NATIVE_FINALLY=0x404d1c
ENC=lambda v:(json.dumps(v,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())


def link_proof(q):
    return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})


def run():
    n,index,m,pins=base.base.p.inputs();cfg=base.settings(m)
    cfg.update(source_directory=UNIT,entry_point=ENTRY,output_image=IMAGE)
    archive=ROOT/'.local/pilot-bodies';archive.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive))
    shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
    c=base.base.carrier_compile.compile_carrier(out,cfg)
    text=(out/UNIT/'build/PilotBodies.map').read_text()
    entries=base.base.b.b.b.map_entries(text,c);names={}
    for q in entries:
        assert names.setdefault(q['symbol'],q['address'])==q['address'],q['symbol']
    handler=names['System.@HandleFinally']
    targets=read('targets.json')['targets']
    bindings={handler:NATIVE_FINALLY}
    for k,v in targets.items():
        if k in names:bindings[names[k]]=v
    rows=[]
    for spec in read('selection.json'):
        va=spec['va'];label=spec['unit']+'.'+spec['symbol'];at=names[label]
        symbols=code_symbols(text,c,spec['unit'],allow_methods=True)
        chunks=index['ranges'][str(va)]['chunks'];upper=max(q['end']for q in chunks)
        raw,ng=base.bound(n,va,upper,NATIVE_FINALLY)
        code,cg=base.bound(c,at,symbols[at]['upper_bound'],handler)
        assert len(ng['frames'])==len(cg['frames'])
        patches=base.base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=[NATIVE_FINALLY])
        indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in chunks)
        q=dict(name=spec['symbol'],symbol=label,map_symbol=label,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,
               outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,
               status='full_pascal_exact',bounds='ordinary',compiled_sha256=sha(code),native_sha256=sha(raw),
               instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[handler] if cg['frames'] else [],
               native_chunks=chunks,origin=spec['origin'],origin_sha256=spec['origin_sha256'],mode=spec['mode'])
        assert replay_link(code,at,c,va,link_proof(q))==raw
        rows.append(q);print('MATCH',hex(va),len(raw),flush=True)
    installed={q['va']for q in rows}
    boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,16)),source_credit=0,body_installed=False)
                for k,v in sorted(targets.items())if k in names]
    used={p['native_target']for q in rows for p in q['patches']if p.get('native_target')not in(None,)and not(q['va']<=p['native_target']<q['va']+q['size'])}
    assert used<=({b['native_va']for b in boundaries}|{NATIVE_FINALLY}),sorted(hex(v)for v in used)
    report=dict(schema=1,module=MODULE,functions=rows,native_boundaries=boundaries,finally_runtime=dict(compiled=handler,native=NATIVE_FINALLY),
                pins={k:v for k,v in pins.items()if k!='manifest_sha256'},reused_ledger_intervals=sorted(installed))
    (archive/'last.json').write_bytes(ENC(dict(archive=str(out),report=report)))
    return report,n


if __name__=='__main__':
    report,_=run();print(json.dumps(dict(matched=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']))))
