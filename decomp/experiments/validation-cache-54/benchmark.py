"""Sequential cold/warm comparisons; no speed claim before measured equality."""
import json,shutil,time
from pathlib import Path
from . import backend,engine,reference,inputs
ROOT=Path(__file__).resolve().parents[3]
def run(workers=2):
 started=time.perf_counter();t=time.perf_counter();cold=engine.history();history_cold_seconds=time.perf_counter()-t
 if cold['reused']:raise ValueError('Benchmark requires a fresh historical cache namespace')
 t=time.perf_counter();warm=engine.history();history_warm_seconds=time.perf_counter()-t
 if not warm['reused']or cold['execution_digest']!=warm['execution_digest']:raise ValueError('Historical reuse differs')
 # The independent unmodified run is a comparison, never a cache seed.
 original=json.loads((ROOT/'.local/reference54/receipt.json').read_bytes())
 event=next(q for q in backend.store().events if q['kind']=='history'and q['mode']=='miss')
 envelope=json.loads((backend.store().root/'entries/history'/event['key']/'receipt.json').read_bytes());measured=envelope['payload']['result']
 for key in ['epoch','tree','source_inputs','expected_commands','all_passed']:
  if original[key]!=measured[key]:raise ValueError('Independent reference differs: '+key)
 if [q['args']for q in original['commands']]!=[q['args']for q in measured['commands']]or any(q['exit_code']for q in original['commands']):raise ValueError('Independent reference command failure')
 workspace=engine.Workspace(backend.store().root/'workspaces/edit')
 with backend.store().lock('workspace','canonical-edit'):
  workspace.prepare();project=workspace.root/'recovered';shutil.copytree(ROOT/'decomp/recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  nasm=project/'tools/nasm.exe';t=time.perf_counter();a=backend.build_project(project,nasm);cold_seconds=time.perf_counter()-t
  t=time.perf_counter();b=backend.build_project(project,nasm);warm_seconds=time.perf_counter()-t
  if a!=b or a['sha256']!=json.loads((project/'project.json').read_bytes())['original_sha256']:raise ValueError('Full baseline comparison differs')
  before=(project/'build/cossacks.exe').read_bytes()
  if inputs.SHA(before)!=a['sha256']:raise ValueError('Cached baseline artifact differs')
 edits=[]
 for script in json.loads((Path(__file__).parent/'edit-pins.json').read_bytes()):
  t=time.perf_counter();row=engine.edit(script);row['seconds']=time.perf_counter()-t;edits.append(row)
 result=dict(schema=1,source_coverage_delta=0,reference_seconds=original['seconds'],reference_commands=len(original['commands']),reference_inputs_equal=True,history_cold=cold,history_warm=warm,history_cold_seconds=history_cold_seconds,history_warm_seconds=history_warm_seconds,baseline_cold_seconds=cold_seconds,baseline_warm_seconds=warm_seconds,baseline_sha256=a['sha256'],edit_results=edits,cache=backend.store().summary(),seconds=time.perf_counter()-started)
 (ROOT/'.local/benchmark54.json').write_text(json.dumps(result,indent=2)+'\n',newline='\n');return result
