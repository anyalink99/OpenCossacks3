"""Attach an actual guarded producer attempt to a prior archived review decision."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from time import time_ns
from uuid import uuid4

from recovery_attempt import capture, read_attempt


def run(root, report_id, symbol, change, command, capture_spec=None):
    if not command:
        raise ValueError('Missing producer command')
    folder=root/'.local/refusal-review'
    reason=None
    if any((report_id,symbol,change)):
        if not re.fullmatch('[0-9a-f]{64}',report_id or '') or not (change or '').strip():
            raise ValueError('A linked trial requires its saved review, body and changed fact')
        raw=(folder/'reports'/(report_id+'.json')).read_bytes()
        if hashlib.sha256(raw).hexdigest()!=report_id:
            raise ValueError('Prior review integrity check failed')
        report=json.loads(raw)
        reasons = {r['symbol']:r['next_check'] for r in report['cases']}
        for family in report.get('archive_reviews',{}).values():
            for name,row in family['bodies'].items():
                reasons[name]=row.get('reason') or row.get('action') or 'confirm the strict proof on changed inputs'
        if symbol not in reasons:
            raise ValueError('Selected body absent from prior review')
        reason=reasons[symbol]
    elif not capture_spec:
        raise ValueError('Unlinked producer trial requires a capture specification')
    trial=folder/'journal'/uuid4().hex
    trial.mkdir(parents=True)
    event=dict(symbol=symbol,previous=report_id,reason=reason,changed_fact=change,capture_spec=capture_spec,started_ns=time_ns(),
               command_sha256=hashlib.sha256(json.dumps(command).encode()).hexdigest())
    (trial/'started.json').write_text(json.dumps(event,indent=2),encoding='utf-8')
    result=dict(compiler_launches=None,body_outcome='unobserved')
    try:
        if capture_spec:
            _,path=capture(root,capture_spec,command)
            attempt=read_attempt(root,path)
            result.update(attempt=path,exit_code=attempt['exit_code'],capture_status=attempt['capture_status'],
                          gaps=attempt['gaps'],source_credit=0)
            receipts=[]
            body_evidence=[]
            for item in attempt['outputs']:
                if item.get('freshness')!='created_or_changed_during_invocation' or item['role'] not in ('report','compiler_receipt'):
                    continue
                payload=(root/item['archive_path']).read_bytes()
                if hashlib.sha256(payload).hexdigest()!=item['sha256']:
                    raise ValueError('Captured trial evidence changed')
                try:
                    data=json.loads(payload)
                except (ValueError,UnicodeError):
                    continue
                if not isinstance(data,dict):
                    continue
                if item['role']=='compiler_receipt':
                    launches=data.get('compiler_launches')
                    if isinstance(launches,(list,int)) and not isinstance(launches,bool):
                        count=len(launches) if isinstance(launches,list) else launches
                        if count>=0:
                            receipts.append((count,item['sha256']))
                elif symbol:
                    def named(key):
                        rows=data.get(key)
                        return [r for r in rows if isinstance(r,dict) and r.get('symbol')==symbol] if isinstance(rows,list) else []
                    rows,refused=named('functions'),named('deferred')
                    if len(rows)+len(refused)==1:
                        body_evidence.append(((rows or refused)[0].get('status','deferred' if refused else 'reported'),item['sha256']))
            if len(body_evidence)==1:
                result['body_outcome'],result['body_evidence']=body_evidence[0]
            if len(receipts)==1:
                result['compiler_launches'],result['producer_receipt']=receipts[0]
        else:
            result['exit_code']=subprocess.run(command,cwd=root).returncode
        return result
    finally:
        result.update(finished_ns=time_ns(),trial=trial.relative_to(root).as_posix())
        tmp=trial/'finished.tmp'
        tmp.write_text(json.dumps(result,indent=2),encoding='utf-8')
        tmp.replace(trial/'finished.json')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo',type=Path,required=True)
    parser.add_argument('--report')
    parser.add_argument('--symbol')
    parser.add_argument('--change')
    parser.add_argument('--spec')
    parser.add_argument('command',nargs=argparse.REMAINDER)
    args=parser.parse_args()
    result=run(args.repo.resolve(),args.report,args.symbol,args.change,args.command[1:] if args.command[:1]==['--'] else args.command,args.spec)
    print(json.dumps(result))
    sys.exit(result['exit_code'])
