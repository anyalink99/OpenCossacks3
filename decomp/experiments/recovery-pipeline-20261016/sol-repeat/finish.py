"""Archive and independently recheck accepted MAP/CFG/prove_body evidence."""
from run import *
from address_link import load_pe
from recovery_gate import implementation_fingerprint
from collections import Counter
semantics={
0x4ED24C:'Byte at +31 is in inclusive range 13..14; Boolean AL only.',
0x41848C:'Returns HRESULT-shaped constant 80004001 and pops 16 stack bytes; four-slot stdcall wrapper is observational.',
0x62183C:'Stores DL at +24 and clears 32-bit field at +16.',
0x48CDB8:'One-byte RET; observable body is empty, original prototype unknown.',
0x7B257C:'Checks signed index and byte-count bound then loads entry with effective 16-byte stride.',
0x4A3858:'Compares three consecutive 32-bit fields; success AL=1, failure EAX=0.',
0x6BB9F4:'Null pointer returns false; otherwise returns byte at +49 through AL; pops one stack slot.',
0x8A8BA8:'Loads nested integer at object +4 then +8 and divides signed value by two toward zero; ADC native sequence.',
0x8A2E98:'Sets output count; scans until NUL or tab, returns whether terminator is tab; null input false.',
0x50FED0:'Swaps adjacent dwords at +4/+8 for four 12-byte records.',
0x4E3598:'For each pointer, fills [First,Last) using byte immediately preceding First; signed bounds.',
0x82F490:'Zeros two pointer matrices using dimensions at +4 and +8.',
0x68AE98:'Obtains root and nested pool then removes indexed node via three observed direct call targets.',
0x8A6BF4:'Returns zero for empty list, otherwise invokes item getter with last index.',
0x68AA98:'Gets two nodes by handles, checks nonnull and whether either observed find call returns >-1.',
0x81FA78:'Calls setter with field +8 and value; conditionally calls notification with value, object and zero.',
0x6AFC54:'ASM includes relocated image data; ownership retained, recovery backend cannot prove data references.',
0x52E738:'Indirect control transfer prevents supported static body proof.',
0x86EC08:'Indirect control transfer prevents supported static body proof.',
0x8B972C:'Segment/SEH reference prevents supported recovery body proof.',
0x5A5AA0:'Large body contains instruction outside recovery profile; no generated source.',
0x72959C:'Boundary stratum body contains segment/SEH reference; no generated source.',
0x73D864:'Large body contains indirect control flow; no generated source.',
0x40883C:'Six-byte indirect import-style transfer; no generated source.'}
full=pilot.read(OUT/'selection.json');native,index,manifest,pins=pilot.inputs()
assert full['pins']==pins
for r in full['functions']:
 assert sha(b''.join(image_bytes(native,c['start'],c['end']-c['start']) for c in r['chunks']))==r['owned_bytes_sha256']
rounds={}; proposals={}; checks=[]
for name in ['pass1','pass2']:
 shutil.copytree(SCRATCH/name,OUT/name)
 rounds[name]=pilot.read(OUT/name/'report.json')
 proposals[name]={r['name']:r for r in pilot.read(OUT/name/'submissions.json')}
 pe=load_pe((OUT/name/'build/Pilot.dll').read_bytes())
 for row in rounds[name]['rows']:
  if not row['status'].endswith('_exact'): continue
  selected=next(r for r in full['functions'] if r['name']==row['name'])
  verified=pilot.check_compiled(pe,OUT/name,selected,native,proposals[name][row['name']].get('dependencies',[]),row['compiled_unit'])
  assert verified['status']==row['status'] and verified['compiled_sha256']==row['compiled_sha256']
  checks.append({'round':name,'name':row['name'],'compiled_unit':row['compiled_unit'],**verified})
for p in SCRATCH.glob('connection-*.json'): shutil.copy2(p,OUT/p.name)
if (SCRATCH/'recovery-failures.json').exists(): shutil.copy2(SCRATCH/'recovery-failures.json',OUT/'recovery-failures.json')
records=[]; gates=[]; rpc_seconds=0.; collection_seconds=0.; byte_matches=0; dossiers=0; successful_dossiers=0
for r in full['functions']:
 e=pilot.read(OUT/'evidence'/(r['name']+'.json')); gates.append({'name':r['name'],**e['preflight']})
 collection_seconds+=e['collection_seconds']
 if e.get('decompile'):
  dossiers+=1;successful_dossiers+=bool(e['decompile']['response'].get('ok'))
 for call in e.get('bytes',[])+[e[k] for k in ['decompile','cfg'] if k in e]: rpc_seconds+=call['seconds']
 byte_matches+=sum(bool(b['match_reference']) for b in e.get('bytes',[]))
 attempts=[{'round':rn,**a} for rn,rr in rounds.items() for a in rr['rows'] if a['name']==r['name']]
 final=attempts[-1] if attempts else e['preflight']
 records.append({'va':r['va'],'name':r['name'],'group':r['group'],'native_size':r['declared_bytes'],'preflight':e['preflight'], 'semantics_observed':semantics[r['va']], 'original_prototype':'Unproved; candidate declarations are observational ABI wrappers.', 'attempts':attempts, 'source_passes':len(attempts),'status':final['status'],'reason':final.get('reason'), 'accepted':final['status'].endswith('_exact')})
accepted=[r for r in records if r['accepted']]; supported=[r for r in records if r['preflight']['status']=='supported']
report={'schema':1,'model':'GPT-6.1 Sol','reasoning':'high','speed':'unknown','service_tier':'unknown','experiment_date':'2026-10-16','seed':20261017,
 'selection_sha256':sha((OUT/'selection.json').read_bytes()),'pins':pins,'implementation':implementation_fingerprint(),
 'counts':{'selected':24,'selected_bytes':full['selected_bytes'],'preflight_supported':len(supported),'preflight_supported_bytes':sum(r['native_size'] for r in supported),'preflight_blocked':24-len(supported),'preflight_blocked_bytes':sum(r['native_size'] for r in records if r not in supported),'dossiers_requested':dossiers,'dossiers_successful':successful_dossiers,'read_byte_chunks_matched':byte_matches,'accepted':len(accepted),'accepted_bytes':sum(r['native_size'] for r in accepted),'final_compiled_rejections':len(supported)-len(accepted),'compiled_candidates_total':sum(r['compiled_candidates'] for r in rounds.values()),'cached_failures_total':sum(r['cached_failures'] for r in rounds.values()),'substantive_source_passes_max':2,'compiler_errors':0},
 'groups':{g:{'selected':4,'selected_bytes':sum(r['native_size'] for r in records if r['group']==g),'accepted':sum(r['accepted'] for r in records if r['group']==g)} for g in full['groups']},
 'timings':{'collection_seconds':collection_seconds,'rpc_seconds':rpc_seconds,'compile_verify_seconds':sum(r['compile_verify_seconds'] for r in rounds.values()),'model_seconds':'unknown; no isolated server latency metric','measurement_start_utc':'2026-10-15T23:39:36Z','artifact_ready_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime())},
 'archive_verification':{'accepted_bodies_rechecked':len(checks),'pins_unchanged':True,'owned_chunk_hashes_unchanged':True,'compiled_unit_source':'report.compiled_unit; never proposal enumeration'},
 'source_compiler_errors':[], 'rpc_limitations':[{'name':'sub_0048CDB8','detail':'decompile returned FunctionNotFound for one-byte RET. Native ASM and body proof establish empty body only.'}],
 'claims':['Exact complete-body proof only; no target game execution or behavior equivalence test.','Dependency stubs and observational prototypes are not credited as recovered callees.','New selection and preflight protocol differ from prior calibration; comparison is descriptive, not causal A/B speedup.','Integer weekly percent delta zero is not free work; tokens must be measured independently from session log.','No primitive recognize/generate_source result used as LLM source.'], 'functions':records}
write_json(OUT/'archive-verification.json',checks);write_json(OUT/'native-checker-preflight.json',gates);write_json(OUT/'report.json',report)
text='''# Sol high repeat calibration — 2026-10-16

Frozen seed 20261017: 24 new functions, 2747 owned bytes, four per stratum. Excluded baseline 890 and prior-selection union 104. Native/index/manifest/checker/gate/ABI pins remained unchanged.

Preflight admitted 16 functions; 8 were diagnosed without Pascal generation or compilation. First pass accepted 9/16; the second and last source pass accepted 2/7 refinements. Final: 11/24 complete bodies accepted, 5 compiled rejections and 8 preflight blocks. Accepted byte count: {accepted_bytes}. No compiler errors. All 11 accepted bodies were rechecked from archived DLL/MAP using their recorded compiled_unit and unchanged CFG/prove_body logic.

The Ghidra dossier request for the one-byte RET returned FunctionNotFound; native ASM and exact compiled empty body support only the empty-body diagnosis. The other 15 admitted dossiers decompiled. Reference ASM is retained for all 24 targets.

Root proof does not recover called functions or original prototypes. No target execution, inline ASM, absolute/external binding, body truncation or checker/toolchain changes. No more than two substantive source passes per target. No prior candidate source was read.

Protocol and selection changed, so comparison with the earlier run is descriptive and cannot identify a causal speedup. Model: GPT-6.1 Sol, high; speed and service tier unknown. Weekly snapshots are stored separately; integer zero delta is not free work and API prices do not imply weekly usage. Parent may obtain token counts from the isolated session log.

See report.json for all 24 diagnoses, sizes, statuses and attempts; selection.json for immutable pools/excluded tail and pins; pass1/pass2 for PAS/DPR/DLL/MAP/compiler logs; evidence for native ASM and supported RPC records. run.py/propose.py/refine.py/finish.py preserve the preparation and evaluation procedure. finish.py refuses to overwrite an existing archive, so use a fresh archive location for replay.
'''.format(accepted_bytes=report['counts']['accepted_bytes'])
(OUT/'report.md').write_text(text,encoding='utf-8')
print(json.dumps(report['counts']));print(json.dumps(report['timings']))
