"""Controlled capture and saved-case summary validation; no native compiler/game execution."""
import argparse
import contextlib
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import sys
import unittest

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
import recovery_attempt as capture
from candidate_evidence import Packet,summary_text
from proof_diagnostics import text_report


def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--output',required=True)
    args=parser.parse_args();out=(ROOT/args.output).resolve();out.relative_to((ROOT/'.local').resolve())
    out.mkdir(parents=True,exist_ok=False)
    rel=out.relative_to(ROOT).as_posix()
    (out/'draft.pas').write_bytes(b'{ synthetic fixture, never compiled }')
    (out/'native.fixture').write_bytes(b'synthetic native identity')
    spec=dict(schema=1,inputs=[dict(role='source',path=rel+'/draft.pas'),dict(role='native_image',path=rel+'/native.fixture')],
        outputs=[dict(role='compiled_image',path=rel+'/probe.fixture'),dict(role='map',path=rel+'/probe.map'),
                 dict(role='report',path=rel+'/failure.json')],compiler_context=dict(unresolved=['synthetic-only fixture']))
    (out/'capture.json').write_bytes(capture.encoded(spec))
    producer="""import hashlib,sys
from pathlib import Path
sys.path.insert(0,'tools')
from recovery_attempt import record_failure
out=Path(sys.argv[1])
(out/'probe.fixture').write_bytes(b'synthetic compiled identity')
(out/'probe.map').write_bytes(b'synthetic map')
record_failure(out/'failure.json',va=0x1000,symbol='SyntheticOnly',error=ValueError('body_size_differs'),
 pins={'binary_sha256':hashlib.sha256((out/'native.fixture').read_bytes()).hexdigest()},
 compiled_va=0x2000,code=bytes.fromhex('b801000000c3'),native=bytes.fromhex('b80200000090c3'),
 graph={'instructions':[[0,5],[5,1]]},native_graph={'instructions':[[0,5],[5,1],[6,1]]})
print('controlled proof rejection; no native code executed')
raise SystemExit(7)
"""
    (out/'producer.py').write_text(producer,encoding='utf-8')
    result,path=capture.capture(ROOT,rel+'/capture.json',[sys.executable,rel+'/producer.py',rel])
    assert result['exit_code']==7 and result['capture_status']=='declared_files_captured'
    diagnostic=capture.diagnose_attempt(ROOT,path,0x1000)
    assert diagnostic['original']['error']=='body_size_differs' and diagnostic['differences']
    assert diagnostic['sides']['compiled']['cfg'] and diagnostic['sides']['native']['cfg']
    (out/'diagnostic.txt').write_text(text_report(diagnostic),encoding='utf-8')
    (out/'probe.fixture').write_bytes(b'later output')
    assert capture.diagnose_attempt(ROOT,path,0x1000)==diagnostic
    packet=Packet(ROOT);packet.add_attempts(['decomp/experiments/3ds-import-49/proof.json'])
    cases=[0x54EFD8,0x54EFE4,0x41848C,0x401229,0x403490,0x8C11E4]
    reports=[packet.query(va=v) for v in cases]
    volumes=[]
    for va,report in zip(cases,reports):
        full=json.dumps(report,ensure_ascii=False,indent=2)+'\n'
        summary=summary_text(report,rel+f'/{va:08X}.json')+'\n'
        (out/f'{va:08X}.json').write_bytes(full.encode('utf-8'))
        (out/f'{va:08X}.txt').write_bytes(summary.encode('utf-8'))
        volumes.append(dict(va=va,full_utf8_bytes=len(full.encode('utf-8')),summary_utf8_bytes=len(summary.encode('utf-8'))))
    test_files=['tools/test_recovery_attempt.py','tools/test_candidate_evidence.py','tools/test_proof_diagnostics.py',
        'tools/test_native_catalog_cli.py','tools/test_recovery_investigation.py',
        'decomp/experiments/recovery-measurement-20261117/test_recovery_measure.py']
    tests={}
    for i,name in enumerate(test_files):
        sys.path.insert(0,str((ROOT/name).parent))
        spec=importlib.util.spec_from_file_location('workflow_test_'+str(i),ROOT/name)
        module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        stream=io.StringIO()
        with contextlib.redirect_stdout(io.StringIO()):
            tested=unittest.TextTestRunner(stream=stream).run(unittest.defaultTestLoader.loadTestsFromModule(module))
        tests[name]=dict(tests=tested.testsRun,failures=len(tested.failures),errors=len(tested.errors),skipped=len(tested.skipped))
        if not tested.wasSuccessful():
            (out/'test-failure.txt').write_text(stream.getvalue(),encoding='utf-8');raise AssertionError('See local test-failure.txt')
    sources=['tools/recovery_attempt.py','tools/attempt_process.py','tools/recovery_investigation.py',
             'tools/candidate_evidence.py','tools/native_index.py','tools/proof_diagnostics.py','tools/recovery.py',
             'decomp/experiments/recovery-measurement-20261117/recovery_measure.py',
             'decomp/experiments/attempt-workflow-20261117/pilot.py',*test_files]
    output=dict(schema=1,source_credit=0,tests=tests,summary_cases=volumes,
        full_utf8_bytes=sum(r['full_utf8_bytes'] for r in volumes),summary_utf8_bytes=sum(r['summary_utf8_bytes'] for r in volumes),
        synthetic_capture=dict(exit_code=result['exit_code'],status=result['capture_status'],
            diagnostic_status=diagnostic['diagnostic_status'],differences=len(diagnostic['differences']),
            preserved_after_overwrite=True,producer_seconds=result['producer_seconds'],total_seconds=result['total_seconds'],
            captured_object_bytes=result['captured_object_bytes']),
        tool_sha256={p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in sources},
        packet_inputs=packet.inputs,
        scope='Synthetic producer capture plus six previously selected saved candidate cases. Output bytes, not reading time or tokens. No native compilation, full proof, actual investigation study or recovery throughput measured.')
    (out/'results.json').write_bytes(capture.encoded(output))
    print(json.dumps({k:output[k] for k in ('full_utf8_bytes','summary_utf8_bytes','synthetic_capture','tests')},indent=2))


if __name__=='__main__':main()
