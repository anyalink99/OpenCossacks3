"""Optional paired investigation observations; never a correctness or acceptance oracle."""
import argparse
from collections import Counter
import contextlib
import datetime as dt
import json
import os
from pathlib import Path
import statistics
import sys
import time
import uuid

from candidate_evidence import relative_file
from recovery_attempt import encoded, sha, utc, read_quiescent
from attempt_process import execute

ROOT=Path(__file__).resolve().parents[1]


def local(root,name):
    path=relative_file(root,name)
    path.relative_to((root/'.local').resolve())
    return path


def references(root,names):
    if not names:raise ValueError('At least one concrete evidence/input file required')
    return {n:sha(relative_file(root,n).read_bytes()) for n in names}


def snapshot(journal,kind,raw):
    path=journal.with_suffix('.'+kind+'.json')
    with path.open('xb') as stream:stream.write(raw)
    return dict(file=path.name,sha256=sha(raw))


def saved(journal,ref):
    if Path(ref['file']).name!=ref['file']:raise ValueError('Invalid snapshot name')
    raw=(journal.parent/ref['file']).read_bytes()
    if sha(raw)!=ref['sha256']:raise ValueError('Investigation snapshot changed')
    return json.loads(raw)


def append(journal,rows,event):
    row=dict(event,seq=len(rows),utc=utc(),clock=time.perf_counter())
    if rows and row['utc']<rows[-1]['utc']:raise ValueError('Clock moved backwards')
    if rows and row['clock']<rows[-1]['clock']:raise ValueError('Monotonic clock reset; investigation cannot continue')
    with journal.open('ab') as stream:
        stream.write((json.dumps(row,ensure_ascii=False)+'\n').encode('utf-8'));stream.flush();os.fsync(stream.fileno())
    rows.append(row)


def read(journal):
    rows=[json.loads(line) for line in journal.read_text(encoding='utf-8').splitlines()]
    if not rows or rows[0].get('event')!='start':raise ValueError('Invalid investigation journal')
    for i,row in enumerate(rows):
        if row['seq']!=i or (i and (row['utc']<rows[i-1]['utc'] or row['clock']<rows[i-1]['clock'])):raise ValueError('Invalid investigation sequence')
    return rows


def report(journal,rows):
    start=rows[0]
    plan=saved(journal,start['plan'])
    finish=next((r for r in rows if r['event']=='finish'),None)
    review=next((r for r in rows if r['event']=='review'),None)
    ended=finish['utc'] if finish else utc()
    utc_seconds=(dt.datetime.fromisoformat(ended)-dt.datetime.fromisoformat(start['utc'])).total_seconds()
    seconds=(finish['clock'] if finish else time.perf_counter())-start['clock']
    if seconds<0:raise ValueError('Monotonic clock reset')
    commands=[r for r in rows if r['event']=='tool-end']
    pending=[r['id'] for r in rows if r['event']=='tool-start' and not any(e['id']==r['id'] for e in commands)]
    assessment=saved(journal,review['assessment']) if review else None
    return dict(schema=1,kind='investigation',source_credit=0,id=start['id'],
        started=start['utc'],ended=ended,
        case=start['case'],workload=plan['workload'],plan_sha256=start['plan']['sha256'],
        inputs=start['inputs'],variant=start['variant'],reviewer=start['reviewer'],
        sequence=start['sequence'],position=start['position'],familiarity=start['familiarity'],
        finished=finish is not None,wall_seconds=seconds,utc_wall_seconds=utc_seconds,
        clock_disagreement_seconds=abs(seconds-utc_seconds),clock_consistent=abs(seconds-utc_seconds)<=1.0,
        observed_commands=len(commands),
        failed_commands=sum(c['exit_code']!=0 for c in commands),command_seconds=sum(c['seconds'] for c in commands),
        output_bytes=sum(c['output_bytes'] for c in commands),pending_commands=pending,
        decision=saved(journal,finish['decision']) if finish else None,
        assessment=assessment,assessment_counts=dict(Counter(assessment['ratings'].values())) if assessment else None,
        scope='Wall time includes reading, waiting and pauses. Command count covers wrapped top-level invocations only. Review ratings are supplied judgments, not automatically proved correctness.')


def compare(items):
    if len({i['id'] for i in items})!=len(items):raise ValueError('Duplicate investigation run')
    if len({i.get('plan_sha256') for i in items})>1:raise ValueError('Do not pool different case plans')
    grouped={}
    for item in items:
        if item.get('kind')!='investigation' or not item.get('finished') or not item.get('assessment') or item['pending_commands'] or not item.get('clock_consistent'):
            raise ValueError('Comparison needs finished, reviewed investigations without pending commands')
        if item['wall_seconds']<=0:raise ValueError('Positive elapsed time required')
        key=(item['case'],item['reviewer'])
        group=grouped.setdefault(key,{})
        if item['variant'] in group:raise ValueError('Repeated case/variant for the same reviewer')
        group[item['variant']]=item
    pairs=[]
    for (case,reviewer),group in grouped.items():
        if set(group)!= {'old','new'}:raise ValueError('Each case/reviewer needs one old and one new run')
        old,new=group['old'],group['new']
        for key in ('workload','plan_sha256','inputs','sequence'):
            if old[key]!=new[key]:raise ValueError('Incompatible investigation '+key)
        for item in (old,new):
            if item['position'] not in (1,2) or item['sequence'] not in ('old-new','new-old'):
                raise ValueError('Invalid sequence/position')
            if item['sequence'].split('-')[item['position']-1]!=item['variant']:
                raise ValueError('Recorded position disagrees with sequence')
        first,second=sorted((old,new),key=lambda i:i['position'])
        if first['ended']>second['started']:raise ValueError('Investigations overlap or actual order disagrees')
        pairs.append(dict(case=case,reviewer=reviewer,sequence=old['sequence'],
            old={k:old[k] for k in ('wall_seconds','observed_commands','failed_commands','output_bytes','familiarity','assessment_counts')},
            new={k:new[k] for k in ('wall_seconds','observed_commands','failed_commands','output_bytes','familiarity','assessment_counts')}))
    if not pairs:raise ValueError('At least one complete pair required')
    return dict(schema=1,pairs=pairs,counterbalanced_orders_present={p['sequence'] for p in pairs}=={'old-new','new-old'},
        median_old_seconds=statistics.median(p['old']['wall_seconds'] for p in pairs),
        median_new_seconds=statistics.median(p['new']['wall_seconds'] for p in pairs),
        caveat='Descriptive only. Inspect wrong/unresolved judgments, familiarity and order before interpreting time. No automatic recovery-speedup or model-token claim.')


def main(argv=None,root=ROOT):
    root=Path(root).resolve()
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--journal')
    sub=parser.add_subparsers(dest='action',required=True)
    start=sub.add_parser('start')
    for arg in ('plan','case','reviewer'):start.add_argument('--'+arg,required=True)
    start.add_argument('--variant',choices=('old','new'),required=True)
    start.add_argument('--sequence',choices=('old-new','new-old'),required=True)
    start.add_argument('--position',type=int,choices=(1,2),required=True)
    start.add_argument('--familiarity',choices=('unseen','seen','expert'),required=True)
    tool=sub.add_parser('tool');tool.add_argument('command',nargs=argparse.REMAINDER)
    sub.add_parser('finish').add_argument('--decision',required=True)
    sub.add_parser('review').add_argument('--assessment',required=True)
    sub.add_parser('report')
    sub.add_parser('compare').add_argument('--report',action='append',required=True)
    args=parser.parse_args(argv)
    if args.action=='compare':
        print(json.dumps(compare([json.loads(relative_file(root,p).read_bytes()) for p in args.report]),indent=2));return 0
    if not args.journal:parser.error('--journal is required')
    journal=local(root,args.journal);journal.parent.mkdir(parents=True,exist_ok=True)
    lock=journal.with_suffix('.lock')
    with lock.open('xb'):pass
    try:
        rows=[] if args.action=='start' else read(journal)
        if args.action=='start':
            if journal.exists():raise ValueError('Investigation already exists')
            raw=relative_file(root,args.plan).read_bytes();plan=json.loads(raw)
            if plan.get('schema')!=1 or not plan.get('workload'):raise ValueError('Invalid case plan')
            cases=[c for c in plan['cases'] if c['id']==args.case]
            if len(cases)!=1:raise ValueError('Case must be unique in plan')
            case=cases[0];questions=case['questions']
            if not questions or len({q['id'] for q in questions})!=len(questions):raise ValueError('Unique questions required')
            if args.sequence.split('-')[args.position-1]!=args.variant:raise ValueError('Variant disagrees with planned order')
            inputs=references(root,case['inputs'])
            append(journal,rows,dict(event='start',id=uuid.uuid4().hex,case=args.case,variant=args.variant,
                reviewer=args.reviewer,sequence=args.sequence,position=args.position,familiarity=args.familiarity,
                plan=snapshot(journal,'plan',raw),inputs=inputs))
            return 0
        finish=next((r for r in rows if r['event']=='finish'),None)
        if args.action=='report':print(json.dumps(report(journal,rows),indent=2));return 0
        if args.action=='review':
            if not finish or any(r['event']=='review' for r in rows):raise ValueError('Review needs finished, unreviewed investigation')
            raw=relative_file(root,args.assessment).read_bytes();review=json.loads(raw)
            decision=saved(journal,finish['decision'])
            if set(review['ratings'])!=set(decision['answers']) or any(v not in ('correct','incorrect','unresolved') for v in review['ratings'].values()):
                raise ValueError('Rate every recorded question as correct/incorrect/unresolved')
            review['evidence_sha256']=references(root,review['evidence'])
            append(journal,rows,dict(event='review',assessment=snapshot(journal,'assessment',encoded(review))))
            return 0
        if finish:raise ValueError('Investigation already finished')
        if references(root,list(rows[0]['inputs']))!=rows[0]['inputs']:raise ValueError('Case inputs changed during investigation')
        if args.action=='tool':
            command=args.command[1:] if args.command[:1]==['--'] else args.command
            if not command:raise ValueError('Inspection command required')
            if command[0].lower() in ('python','python.exe'):command[0]=sys.executable
            identity=uuid.uuid4().hex
            log_path=journal.with_suffix('.'+identity+'.log')
            append(journal,rows,dict(event='tool-start',id=identity,command_sha256=sha(encoded(command))))
            began=time.perf_counter()
            with log_path.open('xb') as log:
                try:code,status=execute(command,root,log)
                except OSError as error:
                    code,status=127,'launch_failed';log.write(str(error).encode('utf-8'))
            raw=read_quiescent(log_path)
            append(journal,rows,dict(event='tool-end',id=identity,exit_code=code,status=status,
                seconds=time.perf_counter()-began,output_bytes=len(raw),output_sha256=sha(raw),output_file=log_path.name))
            print(raw.decode('utf-8',errors='replace'),end='');return code
        if report(journal,rows)['pending_commands']:raise ValueError('Unfinished inspection command remains')
        raw=relative_file(root,args.decision).read_bytes();decision=json.loads(raw)
        plan=saved(journal,rows[0]['plan']);case=next(c for c in plan['cases'] if c['id']==rows[0]['case'])
        if set(decision['answers'])!={q['id'] for q in case['questions']} or any(not isinstance(v,str) or not v.strip() for v in decision['answers'].values()):
            raise ValueError('Answer every planned question; state unresolved when necessary')
        decision['evidence_sha256']=references(root,decision['evidence'])
        append(journal,rows,dict(event='finish',decision=snapshot(journal,'decision',encoded(decision))))
        return 0
    finally:lock.unlink()


if __name__=='__main__':raise SystemExit(main())
