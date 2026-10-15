"""Archive independent control reports without reading REA-side evidence."""
from datetime import datetime,timezone
import hashlib,json
from pathlib import Path
P=Path(__file__).resolve().parent
L=P.parents[1]/'.local'/'rea-pilot-20261012'
reports=[]
for round_name in ['control-round1','control-round2']:
 report=json.loads((L/round_name/'report.json').read_text())
 reports.append(report)
 dest=P/(round_name+'-report.json')
 assert not dest.exists()
 dest.write_text(json.dumps(report,indent=2)+'\n')
 log=(L/round_name/'build/compiler.log').read_text(errors='replace')
 (P/(round_name+'-compiler.json')).write_text(json.dumps({'round':round_name,'compiler_log':log},indent=2)+'\n')
accepted={r['name']:r for report in reports for r in report['rows'] if r['status']!='rejected'}
started=datetime.fromtimestamp((P/'control-propose.py').stat().st_ctime,timezone.utc)
ended=datetime.now(timezone.utc)
summary={'schema':1,'branch':'independent control without REA','count':10,'passes':2,
 'accepted':len(accepted),'accepted_bytes':sum(r['native_size'] for r in accepted.values()),
 'accepted_names':list(accepted),'accepted_by_round':[{r['round']:r['accepted']} for r in reports],
 'compile_verify_seconds':sum(r['compile_verify_seconds'] for r in reports),
 'compile_failures':0,
 'first_source_artifact_created_utc':started.isoformat(),'finished_utc':ended.isoformat(),
 'recorded_artifact_to_finish_seconds':(ended-started).total_seconds(),
 'analysis_start_utc':None,
 'timing_caveat':'Analysis before first source artifact was not independently timestamped; artifact-to-finish span is a lower bound, not total work time.',
 'evidence_access':'Only frozen selection, baseline sources and prior ghidra-rpc-medium reports; no REA or fresh Ghidra requests or evidence read.',
 'acceptance':'Unchanged compiler and complete-body byte checker with pinned dependency bindings. No assembly or bytes injected.',
 'prototype_caveat':'sub_004E11A4 accepted source uses two additional register formal parameters overwritten or ignored to test compiler allocation. This byte proof does not establish the original source-level prototype or recover callees.',
 'submission_sha256':{r['round']:hashlib.sha256((P/(r['round']+'-submissions.json')).read_bytes()).hexdigest() for r in reports}}
(P/'control-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({k:v for k,v in summary.items() if k in ['accepted','accepted_bytes','compile_verify_seconds','recorded_artifact_to_finish_seconds','finished_utc']}))
