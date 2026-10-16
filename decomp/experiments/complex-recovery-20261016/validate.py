"""Replay archived exact-body proofs; --compile also builds fresh pinned Pascal."""
import argparse
import json
from pathlib import Path
import shutil
import sys
import time

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
sys.path.insert(0, str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from fixed_image import compile_pascal
from recovery_gate import compiler_context, implementation_fingerprint, preflight


def replay_previous(native, pins):
    """Old frozen pins are retained; only stable inputs must equal today's."""
    results = []
    for folder, count in [('workflow-audit-20261016/calibration', 12),
                          ('recovery-pipeline-20261016/sol-repeat', 11)]:
        cal = OUT.parent/folder
        selection = pilot.read(cal/'selection.json')
        report = pilot.read(cal/'report.json')
        assert report['pins'] == selection['pins']
        for key in ('binary_sha256','index_sha256','manifest_sha256'):
            assert report['pins'][key] == pins[key]
        assert pilot.sha((cal/'selection.json').read_bytes()) == report['selection_sha256']
        rows = {r['name']:r for r in selection['functions']}
        accepted = {r['name']:r for r in report['functions']
                    if r.get('accepted') or r.get('proof_status','').endswith('_exact')}
        checked = {}
        paths = sorted((cal/'compile').glob('*/report.json')) if count == 12 else [cal/'pass1/report.json',cal/'pass2/report.json']
        for path in paths:
            directory = path.parent
            pe = pilot.load_pe((directory/'build/Pilot.dll').read_bytes())
            submissions = pilot.read(directory/'submissions.json')
            attempts = {r['name']:r for r in pilot.read(path)['rows']}
            for n, proposal in enumerate(submissions, 1):
                name = proposal['name']; attempt = attempts[name]
                if name not in accepted or not attempt['status'].endswith('_exact'):
                    continue
                row = rows[name]
                for chunk in row['chunk_pins']:
                    assert pilot.sha(pilot.image_bytes(native,chunk['start'],chunk['end']-chunk['start'])) == chunk['sha256']
                unit = attempt.get('compiled_unit','PilotUnit%02d' % n)
                assert (directory/(unit+'.pas')).read_text(encoding='utf-8') == proposal['source'].replace('PilotUnit',unit)
                proof = pilot.check_compiled(pe,directory,row,native,proposal.get('dependencies',[]),unit)
                assert proof['compiled_sha256'] == attempt['compiled_sha256']
                assert proof['status'] == attempt['status']
                checked[name] = {'status':proof['status'],'bytes':row['declared_bytes']}
        assert set(checked) == set(accepted) and len(checked) == count
        results.append({'archive':folder,'original_pins':report['pins'],'accepted':len(checked),
                        'bytes':sum(r['bytes'] for r in checked.values()),'rows':checked})
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compile', action='store_true')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    native,index,manifest,pins = pilot.inputs()
    archive = pilot.read(OUT/'archive.json')
    for key in ('binary_sha256','index_sha256','manifest_sha256'):
        assert archive['pins'][key] == pins[key]
    for path, expected in archive['artifact_sha256'].items():
        assert pilot.sha((OUT/path).read_bytes()) == expected, path
    scratch = ROOT/'.local'/('complex-replay-'+str(time.time_ns()))
    scratch.mkdir(parents=True)
    proofs = []
    for candidate in archive['candidates']:
        directory = OUT/candidate['label']; row = candidate['row']
        dependencies = candidate.get('dependencies',[])
        assert preflight(native,index,row['va'])['status'] == 'supported'
        pe = pilot.load_pe((directory/'build/Pilot.dll').read_bytes())
        proof = pilot.check_compiled(pe,directory,row,native,dependencies)
        for key in ('compiled_sha256','native_sha256','status'):
            assert proof[key] == candidate['proof'][key]
        result = {'name':row['name'],'bytes':row['declared_bytes'],'archived':proof}
        if args.compile:
            fresh = scratch/candidate['label']; fresh.mkdir()
            for name in ('PilotUnit.pas','Pilot.dpr'):
                shutil.copyfile(directory/name,fresh/name)
            settings = pilot.settings_for(manifest,candidate['label'])
            compiler_context(scratch,settings)
            compiled = compile_pascal(scratch,settings)
            fresh_proof = pilot.check_compiled(compiled,fresh,row,native,dependencies)
            assert fresh_proof['native_sha256'] == proof['native_sha256']
            assert fresh_proof['status'] == proof['status']
            result['fresh_compile'] = fresh_proof
        proofs.append(result)
    old = replay_previous(native,pins)
    result = {'pins':pins,'original_probe_pins':archive['pins'],
              'implementation':implementation_fingerprint(),'fresh_compilation':args.compile,
              'accepted':len(proofs),'bytes':sum(r['bytes'] for r in proofs),
              'proofs':proofs,'previous_positive_regression':old,
              'scope':'Complete exact body proof only; runtime/callee sources and behavior not proved'}
    target = args.output or scratch/'validation.json'
    target.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'accepted':result['accepted'],'bytes':result['bytes'],
                      'previous_accepted':sum(r['accepted'] for r in old),
                      'previous_bytes':sum(r['bytes'] for r in old),'report':str(target)}))


if __name__ == '__main__':
    main()
