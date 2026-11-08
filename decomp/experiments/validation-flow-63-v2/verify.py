"""Fresh current-prefix compatibility audit; v1 evidence is replayed unchanged."""
import importlib.util,json,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
import common,checks
flow=common.flow;ROOT=common.ROOT;EXP=common.EXP

def produce():
    spec=importlib.util.spec_from_file_location('_v1_checks_preserved',common.V1/'checks.py')
    old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
    legacy=old.run();current=checks.run()
    config=json.loads((ROOT/'.local/recovery-config.json').read_bytes())
    flow.fixed_image_cached.configure(config.get('validation_cache')or ROOT/'.local/flow63-audit-cache')
    common.audit_v1()
    project=json.loads((ROOT/'decomp/recovered/project.json').read_bytes());pilot=json.loads((common.V1/'pilot.json').read_bytes())
    common.pilot_project(pilot,project,flow.git('show',flow.BASE+':decomp/recovered/project.json'))
    preservation=common.epoch62.preservation();ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
    return dict(schema=1,module='validation-flow-63-v2',functions=[],pins={k:ledger[k]for k in ['binary_sha256','index_sha256']},
                legacy_regressions=legacy,compatibility_regressions=current,epoch62_preservation=preservation,
                v1_checkpoint=common.HEAD,v1_inputs_sha256=flow.digest(common.V1/'inputs-sha256.json'),
                unchanged_orchestration_code=True,append_only_project_supported=True,
                scope='Versioned append compatibility. Original v1 checker/proof/code unchanged and freshly replayed at original checkpoint; current old-source/project/ledger prefix remains independently protected. New obligations remain fresh. Zero source credit.')

def main():
    freeze=sys.argv[1:]==['--freeze']
    if sys.argv[1:]not in [[],['--freeze']]:raise ValueError('Unknown arguments')
    if not freeze:
        common.audit();common.assignments(json.loads((ROOT/'recovery/accepted.json').read_bytes()))
    result=produce()
    if freeze:
        if(EXP/'proof.json').exists():raise ValueError('Frozen v2 already exists')
        (EXP/'proof.json').write_bytes(flow.ENC(result));(EXP/'inputs-sha256.json').write_bytes(flow.ENC(common.inputs()))
    elif json.loads((EXP/'proof.json').read_bytes())!=result:raise ValueError('v2 frozen proof differs')
    print(json.dumps(dict(passed=True,legacy_tests=result['legacy_regressions']['tests'],v2_tests=result['compatibility_regressions']['tests'],coverage_credit=0)))

if __name__=='__main__':main()
