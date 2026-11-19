"""Grade a saved prediction file; keep the accepted proofs outside the predictor."""
import argparse
from pathlib import Path
import sys
from time import perf_counter

from predict import HOME, RECEIPT, ROOT, CASES
from recovery_storage import Archive, EXP, read, sha, json, image_bytes
sys.path.insert(0,str(EXP/'shared-batch-proof-20261118'))
from evidence import v

# Names established by the published independent Controls witnesses. Score only.
CONTROL_NAMES={0x900090:'Controls.DragObject',0x9000ac:'Controls.ActiveDrag',
               0x8f3f14:'Controls.CaptureControl',0x90007e:'Controls.ControlAtom'}


def check(row, report, archive, candidate, native, target):
    ca,va,size=row['compiled_va'],row['va'],row['size']
    code=image_bytes(archive.built,ca,size)
    raw=image_bytes(archive.native,va,size)
    if sha(code)!=row['compiled_sha256'] or sha(raw)!=row['native_sha256']:
        raise ValueError('Body differs from archived carrier')
    bindings={p['compiled_target']:p['native_target'] for p in row['patches']
              if p['evidence']=='pinned_symbol_binding' and p['compiled_target']!=target}
    bindings[candidate]=native
    spans=[dict(rebuilt=s['compiled_va'],native=s['native_va'],size=s['size'])
           for s in report.get('binding_evidence',{}).values() if 'size' in s]
    for s in report.get('binding_evidence',{}).values():
        if 'unique_source_bytes' in s:
            data=bytes.fromhex(s['unique_source_bytes'])
            for pe,at in ((archive.built,s['compiled_va']),(archive.native,s['native_va'])):
                if image_bytes(pe,at,len(data))!=data: raise ValueError('Frozen constant differs')
            spans.append(dict(rebuilt=s['compiled_va'],native=s['native_va'],size=len(data)))
    patches=v.prove_body(code,ca,archive.built,raw,va,archive.native,bindings,spans=spans,
                         finally_handlers=(0x404d1c,))
    if patches!=row['patches'] or v.replay_link(code,ca,archive.built,va,v.proof(dict(row,patches=patches)))!=raw:
        raise ValueError('Strict replay differs')


def grade(prediction):
    pred=read(prediction)
    if [x['consumer'] for x in pred['rows']]!=CASES or pred['producer_sha256']!=RECEIPT:
        raise ValueError('Incomplete or different prediction run')
    archive=Archive(HOME,RECEIPT)
    reports={u:read(EXP/d/'proof.json') for u,d in [('Controls','controls-paired-20261119'),
             ('Forms','forms-hints-20261118'),('Graphics','graphics-dpi-20261118')]}
    originals={r['symbol']:r['probe'] for r in read(EXP/'controls-paired-20261119/preflight.json')['rows']}
    graded=[]
    for p in pred['rows']:
        symbol=p['consumer']
        unit=symbol.partition('.')[0]
        report=reports[unit]
        row,=[r for r in report['functions'] if r['symbol']==symbol]
        ca,va=p['compiled_target'],p['native_target']
        if not any(t['compiled_target']==ca and t['native_target']==va for t in row['patches']):
            raise ValueError('Input pair absent from the scoring oracle')
        if unit=='Controls': expected=CONTROL_NAMES[va]
        elif unit=='Forms':
            expected,=['Forms.'+k for k,val in report['retained_cells'].items() if val==[ca,va]]
        else:
            expected,=[k for k,val in report['binding_evidence'].items()
                       if (val.get('compiled_va'),val.get('native_va'))==(ca,va)]
        old=originals.get(symbol,{})
        old_names=[unit+'.'+s for s in old.get('remaining',[])]
        old_rank=old_names.index(expected)+1 if expected in old_names else None
        new_names=[c['symbol'] for c in p['candidates'] if c['declarations']]
        new_rank=new_names.index(expected)+1 if expected in new_names else None
        result=dict(symbol=symbol,name=expected,old_address=old.get('native_target'),old_rank=old_rank,
                    map_only=p['map_names'],new_rank=new_rank,status=p['status'],
                    other_writer_count=len({w['owner'] for c in p['candidates'] for w in c['other_writers']}),
                    native_readers=len(p['readers']),native_writers=len(p['writers']),strict_attempts=0)
        if p['status']=='corroborated_candidate':
            candidate,=archive.names[2,new_names[0].casefold()]
            t=perf_counter()
            check(row,report,archive,candidate,va,ca)
            result.update(strict_attempts=1,strict_seconds=perf_counter()-t)
            try:
                check(row,report,archive,candidate,va+4,ca)
            except ValueError as exc:
                if not str(exc).startswith('unresolved_address_identity'): raise
                result['wrong_target_control']='rejected'
            else:
                raise ValueError('Conflicting target accepted')
        graded.append(result)
    return dict(prediction_sha256=sha(prediction.read_bytes()),rows=graded)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('prediction',type=Path)
    ap.add_argument('output',type=Path)
    a=ap.parse_args()
    results=grade(a.prediction)
    a.output.write_bytes((json.dumps(results,indent=2)+'\n').encode())
    print('Strictly replayed:',sum(r['strict_attempts'] for r in results['rows']))
