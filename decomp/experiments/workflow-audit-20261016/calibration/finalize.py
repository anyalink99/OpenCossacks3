"""Package complete calibration decisions and compact reproducibility artifacts."""
import sys,json,time,shutil
from pathlib import Path
from datetime import datetime,timezone
D=Path(__file__).parent
sys.path.insert(0,str(D));import run
def read(p):return json.loads(p.read_text(encoding='utf-8'))
s=read(D/'selection.json');pre={r['name']:r for r in read(D/'native-checker-preflight.json')}
r1=read(run.SCRATCH/'pass1-mechanical1/report.json');r2=read(run.SCRATCH/'pass2-branch/report.json')
attempts={}
for r in r1['rows']:attempts.setdefault(r['name'],[]).append({'source_pass':1,**r})
for r in r2['rows']:attempts.setdefault(r['name'],[]).append({'source_pass':2,**r})
semantic={
'sub_0046B978':'Empty procedure: a single RET instruction. No function object exists in Ghidra; the native index and reference bytes define the body.',
'sub_007D95A0':'Returns signed Integer field +8 divided by zero-extended Word +14; CDQ instruction and signed IDIV. Readable formula: Result := Self.Value div Self.Divisor.',
'sub_0078E450':'Writes Byte from DL to field +9 of the object pointed to by Self+18h.',
'sub_005E9480':'Returns Boolean testing bit 4 of the byte in the parent frame at offset -9; the frame pointer is passed on the stack. The cdecl candidate uses explicit pointer arithmetic.',
'sub_00704738':'Returns element by index when 0 <= Index < Count; otherwise 0. Count and the array belong to two nested objects.',
'sub_0053C32C':'When the index is in range, writes an Integer to field +1Ch of a record of size 24h; otherwise does nothing.',
'sub_005EE31C':'If the table is absent or Index >= Count, returns DefaultValue; otherwise Items[Index+1]. Negative indices are not explicitly rejected.',
'sub_004CC3C0':'Assigns Byte to field +76h only when the value changes.',
'sub_0040EA3A':'Internal decimal parser: input cursor ESI, result EDX, cursor advances; handles sign and stops on a non-decimal character or accumulated value >=500. This is a non-standard interface, not an ordinary Delphi register-ABI Integer function.',
'sub_00768BD4':'Searches for the first object with Key in field +A8h by scanning List forward; returns index or -1.',
'sub_00546B54':'Searches for the last object with Key in field +4 by scanning List backward; returns index or -1.',
'sub_008BB030':'Nested frame helper: counts leading spaces up to a limit plus an extra tab, sets a byte flag at -5. A leading tab immediately returns 1.',
'sub_006844BC':'Stdcall wrapper: obtains script root, traverses fields +4Ch/+6Ch, and passes Email to the procedure at 005B5FF8. Ghidra name: LanPublicServerForgotPassword; dependency prototypes are working hypotheses only.',
'sub_005655A0':'Iterates elements up to Count, compares field Name via direct call 0040BE30, and calls 00565560 on the first match. Comparison and removal semantics depend on external bodies.',
'sub_0068526C':'Obtains the manager and checks it via 005B72C0; if true, re-fetches root and Count of list +7Ch via 005B36B4, otherwise returns 0.',
'sub_005B4170':'Passes a pointer to a local Integer to direct call 005B3FB0 and returns the written result. The local slot is uninitialized, and ECX is preserved via push ecx.',
'sub_0045A8A4':'Byte setter at +17Ch; on change with non-zero field +184h, invokes virtual method VMT+98h.',
'sub_0051641C':'Updates a record with state checks, virtual callbacks, queues, and item transfer; converts Single to Double via FLD/FSTP. The decompiler drops some x87 arguments; not all calls and types are recovered yet.',
'sub_0046DD54':'Invokes an optional method/event in the field pair +270h/+274h, passing Self, a parameter, and a pointer to a local result. Presence check uses Word +272h; exact event model is not claimed without context.',
'sub_00403F98':'REP STOSB/MOVSB fills a 32-byte window: leading zeros of length DL, copy of length DH-DL, trailing zeros of length 20h-DH. Segment ES is not evidence of SEH; the blocker here is the REP instructions.',
'sub_007AD5D8':'Geometry helper: iterates edges/vertices of an object and selects the nearest point/intersection. Direct vector calls and x87 math; decompilation contains unresolved ST0..ST7.',
'sub_00615FB0':'Reads/deserializes object fields from a stream, including string temporaries and Single values. FS:[0] installs an exception handler; has cleanup/finally tails and unreachable owned bytes.',
'sub_00559B8C':'Nested procedure processing a string queue in the parent frame, with nested FS exception handlers and cleanup. Native ownership spans multiple chunks; diagnose only.',
'sub_00739D3C':'Serialization of TerrainMap and modules: TerrainMapBegin/End markers, MergeCamera, MergeModules, nested double loop over cells, many direct and virtual stream-write calls. Strings/relocated image addresses are not supported by the backend.'}
blocked={
'sub_007D95A0':'Strict bounded_body rejects CDQ, and IDIV would then be required. The checker was not expanded; the source formula is clear, and no source pass was run.',
'sub_0040EA3A':'Static CFG is supported, but the Delphi procedure/function ABI cannot simultaneously express ESI input, EDX output, and updated ESI without assembly/adapters. No source pass was run.',
'sub_0045A8A4':'Indirect virtual call [EDX+98h] is not supported by the strict checker.',
'sub_0051641C':'FPU FLD/FSTP, indirect virtual calls, absolute image byte, and CDQ/IDIV fall outside the checker contract.',
'sub_0046DD54':'Indirect event call [EBX+270h] is not supported by the strict checker; the prototype requires separate analysis.',
'sub_00403F98':'REP STOSB and REP MOVSB are absent from the checker INTEGER_OPS; not replaced with an assembly escape.',
'sub_007AD5D8':'518 bytes, CDQ/IDIV, and x87; full-body verification is not possible with the current checker.',
'sub_00615FB0':'FS SEH, cleanup tail, and unreachable body bytes. Neither the original bounds nor the checker were altered.',
'sub_00559B8C':'Multiple owned chunks, FS SEH, and cleanup. No fictitious contiguous body was created; each chunk hash is preserved separately.',
'sub_00739D3C':'739 bytes, indirect virtual calls, and image/string operands; the contract checker rejects them.'}
rows=[]
for r in s['functions']:
    name=r['name'];e=read(D/'evidence'/(name+'.json'));a=attempts.get(name,[])
    if name in ['sub_005E9480','sub_008BB030']:
        a.append({'source_pass':2,'status':'compile_rejected','reason':'Constant expression violates subrange bounds','source':'proposed-source/'+name+'-pass2.pas',
                  'log':'compile/pass2/build/compiler.log' if name=='sub_005E9480' else 'compile/pass2-frame-loop/build/compiler.log'})
    accepted=next((x for x in reversed(a) if x['status'].endswith('_exact')),None)
    status=accepted['status'] if accepted else 'blocked' if name in blocked else 'rejected_after_two_source_passes'
    reason=blocked.get(name)
    if not accepted and not reason:reason='First source pass compiled, but exact proof was rejected: '+a[0]['reason']+'. The second variant with direct negative-offset indexing does not compile in Delphi 7.'
    rows.append({'va':r['va'],'va_hex':'0x%08X'%r['va'],'name':name,'declared_bytes':r['declared_bytes'],'group':r['group'],
      'chunks':r['chunks'],'native_sha256':r['native_sha256'],'owned_bytes_sha256':r['owned_bytes_sha256'],'features':r['features'],
      'evidence':'evidence/'+name+'.json','evidence_bytes_match':all(b['match_reference'] for b in e['bytes']),
      'semantic_understanding':semantic[name],'semantic_claim':'Static interpretation only; target not executed; no behavioral tests',
      'source_pass_count':len(a),'attempts':a,'proof_status':status,'blocked_or_rejected_reason':reason,
      'accepted_proof':accepted,'dependencies_claim':'Dependency stubs supply explicit call bindings only; callees/prototypes are not proved recovered',
      'timing':{'evidence_collection_seconds':e['collection_seconds'],'rpc_transport_seconds':sum(b['seconds'] for b in e['bytes'])+e['decompile']['seconds']+e.get('cfg',{}).get('seconds',0),
                'individual_model_seconds':'unavailable; model reasoning is not separately instrumented'}})
dest=D/'compile';dest.mkdir(exist_ok=True)
for rnd in ['pass1','pass1-mechanical1','pass2','pass2-branch','pass2-frame-loop']:
    src=run.SCRATCH/rnd
    for p in src.rglob('*'):
        if p.is_file() and (p.suffix.lower() in ['.pas','.dpr','.json','.dll','.map','.log']):
            out=dest/rnd/p.relative_to(src);out.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,out)
for p in run.SCRATCH.glob('connection-*.json'):shutil.copy2(p,D/p.name)
accepted=[r for r in rows if r['accepted_proof']]
now=datetime.now(timezone.utc)
start=datetime.fromisoformat(read(D/'usage-before.json')['utc'].replace('Z','+00:00'))
selection_names={r['name'] for r in s['functions']}
assert len(rows)==24 and len(selection_names)==24
assert all(r['evidence_bytes_match'] for r in rows)
assert run.pilot.inputs()[3]==s['pins']
timing={'start_utc':start.isoformat(),'artifact_report_utc':now.isoformat(),'wall_seconds_until_report':(now-start).total_seconds(),
 'rpc_transport_evidence_seconds':sum(r['timing']['rpc_transport_seconds'] for r in rows),
 'connection_rpc_seconds':sum(v['seconds'] for p in D.glob('connection-*.json') for v in read(p).values()),
 'successful_batch_compile_and_verify_seconds':r1['compile_verify_seconds']+r2['compile_verify_seconds'],
 'model_reasoning_seconds':'not measured separately; do not equate residual wall time to model compute',
 'budget':'Approximately 20-minute maximum effort; stopped after all 24 diagnoses and at most 2 substantive passes; unused time not artificially filled'}
report={'schema':1,'model':'GPT-6.1 Sol','reasoning':'high','speed':'unknown','service_tier':'unknown','selection_sha256':run.sha((D/'selection.json').read_bytes()),'pins':s['pins'],
 'count':24,'selected_bytes':s['selected_bytes'],'submitted_functions':len(r1['rows']),'accepted_count':len(accepted),
 'accepted_bytes':sum(r['declared_bytes'] for r in accepted),'literal_exact_count':sum(r['proof_status']=='literal_exact' for r in rows),
 'address_resolved_exact_count':sum(r['proof_status']=='address_resolved_exact' for r in rows),
 'blocked_count':sum(r['proof_status']=='blocked' for r in rows),'rejected_count':sum(r['proof_status']=='rejected_after_two_source_passes' for r in rows),
 'mechanical_events':[{'round':'pass1','error':'Helper declarations not exported by unit interface; corrected once without changing candidate body semantics'},
  {'round':'pass2','error':'Negative constant array index rejected at compile time; no valid binary; branch candidate recompiled separately unchanged'},
  {'round':'pass2-frame-loop','error':'Same negative-index compiler constraint confirmed for loop candidate separately'}],
 'guardrails':{'reference_checker_manifest_pins_unchanged':True,'target_executed':False,'recognizer_used':False,'prior_solved_source_read':False,'committed_or_pushed':False,
  'sample_replacements':0,'source_escape_hatches':False,'strict_checker_modified':False},'timing':timing,'functions':rows}
run.write_json(D/'report.json',report)
run.write_json(D/'timing.json',timing)
table='\n'.join('| %s | %s | %d | %d | %s |'%(r['va_hex'],r['group'],r['declared_bytes'],r['source_pass_count'],r['proof_status']) for r in rows)
readme=f'''# Calibration: GPT-6.1 Sol / high, October 16, 2026

Bounded real first pass on **24 new functions / {s['selected_bytes']} owned bytes**. Accepted by the strict checker: **{len(accepted)} / 24**, **{sum(r['declared_bytes'] for r in accepted)} bytes** (2 literal exact, 10 address-resolved exact). Prepared 14 Pascal candidates; 10 functions were diagnosed without compilation, and 2 remained rejected. This is neither full EXE recovery nor behavioral testing. Dependencies are bound to direct calls; their bodies and prototypes are not claimed as recovered.

Model: GPT-6.1 Sol, reasoning high. Speed/service tier: unknown. Start UTC: {start.isoformat()}. Intermediate artifact completion timestamp: {now.isoformat()}; elapsed {(now-start).total_seconds():.1f} s. Final usage snapshots and total duration are added separately after packaging. Integer usage percentages must not be interpreted as zero-cost work when unchanged.

Selection was frozen before reading target source/decompile: seed 20261016, random.Random, four VAs from each VA-sorted stratum. Precedence: boundary/nonclosed CFG/size>500; hard data/indirect/FPU/SEH; direct calls; loops; branches; simple. Excluded baseline 890 (796 Pascal + 94 stock DCU), union of prior selections 80. All six discovered selection files (experiments + .local) are pinned. Under the cap <=1200, 21,120 functions remained; tail >1200 excluded: 278 / 735,814 bytes. No candidate replacement occurred after failures. Pool counts/bytes and full tail are in selection.json.

Native chunks were hashed separately; sub_00559B8C is not represented as contiguous. Harness compilation-subset.json contains only the 14 actually proposed contiguous functions, while the full frozen selection remains 24. Disassembly and byte matches exist for all 24, decompile for 23; the empty RET is absent from the Ghidra function catalog. CFG was requested only for loops/boundaries. Checker and reference pins matched after the run. Production/source/recovered/reference were untouched, target was not executed, and nothing was committed or pushed.

Evidence RPC transport: {timing['rpc_transport_evidence_seconds']:.3f} s, connection RPC: {timing['connection_rpc_seconds']:.3f} s. Successful batch compile + verify: {timing['successful_batch_compile_and_verify_seconds']:.3f} s. Model time was not measured separately; residual wall-clock time must not be reported as pure model compute.

| VA | Group | Bytes | Source passes | Proof |
|---|---|---:|---:|---|
{table}

In report.json for each function: semantic reading, blocker/mismatch reasons, both source passes, exact accepted proof and bindings, evidence, and timings. Static semantic understanding is not equivalent to behavioral verification. Hard cases include CDQ/IDIV, x87, indirect events/VMT, REP, and FS SEH; the checker was not expanded.

Reproducibility: run.py performs select/collect/prepare/evaluate; candidates.py generates hand-written Pascal proposals, and pass2.py runs the bounded second pass. Do not overwrite the existing frozen selection; re-runs require fresh output/scratch directories. compile/ stores actual PAS/DPR/MAP/DLL/log/report files and failed compile logs. Scratch: decomp/.local/sol-calibration-20261016. Usage-before/after/settled are sanitized: accountId is not stored.
'''
(D/'README.md').write_text(readme,encoding='utf-8')
print(json.dumps({k:report[k] for k in ['count','selected_bytes','accepted_count','accepted_bytes','blocked_count','rejected_count','timing']},indent=2))
