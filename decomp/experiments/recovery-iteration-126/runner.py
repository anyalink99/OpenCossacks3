"""Validate frozen inputs, the canonical whole image and all new proofs."""
from concurrent.futures import ThreadPoolExecutor
import importlib.util
import json
from pathlib import Path
import sys

from timing import Timings
from proof_queue import run_proofs
import coverage_map

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PERFORMANCE = HERE.parent / 'checkpoint-performance-20261120'
perf_spec = importlib.util.spec_from_file_location('_checkpoint_audit', PERFORMANCE / 'audit.py')
perf_audit = importlib.util.module_from_spec(perf_spec)
perf_spec.loader.exec_module(perf_audit)
spec = importlib.util.spec_from_file_location('_growth125',
    ROOT / 'decomp/experiments/validation-catalog-growth-125/runner.py')
growth = importlib.util.module_from_spec(spec)
spec.loader.exec_module(growth)
process = growth.tooling.process
legacy = process.legacy
DATA_TRANSITION = HERE.parent / 'checkpoint-string-operands-20261122'
data_spec = importlib.util.spec_from_file_location('_checkpoint_data_transition', DATA_TRANSITION / 'transition.py')
data_transition = importlib.util.module_from_spec(data_spec)
data_spec.loader.exec_module(data_transition)
pins_spec = importlib.util.spec_from_file_location('_string_operand_proof_pins', DATA_TRANSITION / 'proof_pins.py')
proof_pins = importlib.util.module_from_spec(pins_spec)
pins_spec.loader.exec_module(proof_pins)
legacy.old.pins = proof_pins.extend(legacy.old.pins, legacy.old.safe_file, process.sha, process.require)
SYSUTILS_TRANSITION = HERE.parent / 'delphi-sysutils-calendar-exception-20261122'
growth.tooling.INVENTORY = DATA_TRANSITION / 'reviewed-inputs.json'
catalog_spec = importlib.util.spec_from_file_location('_sysutils_catalog', SYSUTILS_TRANSITION / 'catalog.py')
sysutils_catalog = importlib.util.module_from_spec(catalog_spec)
catalog_spec.loader.exec_module(sysutils_catalog)
legacy.verify_catalog = sysutils_catalog.extend_verify(legacy.verify_catalog, process.p)
data_metadata = data_transition.extend_metadata(process.p.metadata)


def checkpoint_metadata(old_project, project, old_ledger, ledger):
    from recovery_sysutils_transition import normalize_previous

    return data_metadata(normalize_previous(old_project, project), project, old_ledger, ledger)


process.p.metadata = checkpoint_metadata


def compare_checkpoint_inputs(previous, current):
    return coverage_map.compare_inputs(previous, current, growth.tooling, ROOT, legacy.compare)


legacy.old.compare = compare_checkpoint_inputs
SCRIPT = HERE.relative_to(ROOT).as_posix() + '/runner.py'
process.SCRIPT = legacy.old.SCRIPT = SCRIPT
OLD_CATALOG_TEST = 'decomp/experiments/validation-catalog-growth-125/test_catalog_growth.py'
CATALOG_HISTORY = (SYSUTILS_TRANSITION / 'test_catalog_history.py').relative_to(ROOT).as_posix()
legacy.TESTS = tuple(CATALOG_HISTORY if test == OLD_CATALOG_TEST else test for test in legacy.TESTS)
EARLY = ('tools/test_native_catalog_cli.py', CATALOG_HISTORY,
         'decomp/experiments/action-family-acceptance-20261118/test_serialization.py',
         'decomp/experiments/fixed-map-bindings-127/test_map_binding.py')
TEST_SYSUTILS_TRANSITION = (SYSUTILS_TRANSITION / 'test_transition.py').relative_to(ROOT).as_posix()


def execute(base, head, storage, cache, workers, nonce, mode='pool', resume=True):
    timings = Timings()
    state = process.owned_state(storage / 'process-state', process.common_root(ROOT))
    logs = state / ('logs-' + nonce)
    logs.mkdir(parents=True, exist_ok=True)
    (logs / 'environment.json').write_bytes(process.ENC(process.environment_inventory()))
    destination = ROOT / '.local/fast119' / ('execution-' + nonce + '.json')

    def test(script):
        return process.command([sys.executable, script], ROOT, logs / (Path(script).stem+'.log'),
                               timings, 'tooling_test')

    def perform():
        suites = (*legacy.TESTS, EARLY[-1], 'decomp/experiments/validation-process-123/test_process.py',
                  HERE.relative_to(ROOT).as_posix() + '/test_iteration.py',
                  HERE.relative_to(ROOT).as_posix() + '/test_proof_queue.py', 'tools/test_recovery_knowledge.py',
                  'decomp/experiments/validation-phase-timings/test_phases.py',
                  'decomp/experiments/snapshot-audit-711/test_audit.py',
                  'decomp/experiments/checkpoint-coverage-map/test_coverage_map.py',
                  'decomp/experiments/compiler-inventory-20261120/test_inventory.py',
                  'decomp/experiments/canonical-pe-cache-20261120/test_pe_cache.py',
                  'decomp/experiments/canonical-input-audit-20261120/test_readers.py',
                  (PERFORMANCE / 'test_performance.py').relative_to(ROOT).as_posix(),
                  (DATA_TRANSITION / 'test_transition.py').relative_to(ROOT).as_posix(),
                 'tools/test_recovery_scan.py', 'tools/test_recovery_batch_merge.py',
                  'tools/test_diagnostics_workflow.py', TEST_SYSUTILS_TRANSITION)
        process.require(set(EARLY) <= set(suites) and len(set(suites)) == len(suites), 'Suite assignment')
        tests = [test(script) for script in EARLY]
        before = process.preflight.run(ROOT, base, head, state, timings)
        actual = []
        if before['audit']['new']:
            with timings.span('new_proofs'):
                pool = process.Workers(ROOT, state, head, base, timings, mode, resume)
                actual = run_proofs(pool, before['audit']['new'], workers, nonce, logs, timings)
        # The remaining suites use their own fixtures, including Git clones.
        with ThreadPoolExecutor(max_workers=1) as executor:
            late = executor.submit(lambda: [test(script) for script in suites if script not in EARLY])
            process.command([sys.executable, str(HERE/'profile_baseline.py'), '--cache', str(cache),
                             '--workers', str(workers), '--nonce', nonce],
                            ROOT, logs/'baseline.log', timings, 'canonical_whole_exe')
            tests.extend(late.result())
        evidence = json.loads((ROOT/'.local/baseline95/current.json').read_bytes())
        audit = before['audit']
        process.require(evidence.get('route') == 'canonical-cache95' and evidence.get('request_nonce') == nonce
                and evidence.get('whole_file_byte_exact') is True and evidence.get('sha256') == audit['binary_sha256'],
                'Missing complete current baseline')
        image = (ROOT/'decomp/recovered/build/cossacks.exe').read_bytes()
        process.require(process.sha(image) == audit['binary_sha256'] and len(image) == audit['original_size'],
                        'Whole image differs')
        legacy.old.roles.generated_output(ROOT)
        ledger = process.command([sys.executable, 'tools/recovery.py', 'ledger', '--check'], ROOT,
                                 logs/'ledger.log', timings, 'ledger')
        coverage = coverage_map.verify(ROOT, head, len(image), ROOT/'.local/coverage-map',
                                       logs/'coverage-map.log', timings, process, accepted_base=base)
        with timings.span('final_input_audit'):
            process.require(legacy.audit(ROOT, base, head) == audit, 'Checkpoint inputs changed')
        return dict(schema=126, route='iteration126', passed=True, complete=True, head=head,
                    remote_base=base, nonce=nonce, audit=audit, preflight=before['compiler_smoke'],
                    historical=dict(mode='accepted-input-preservation', scripts=audit['historical'],
                                    historical_scripts_executed=False, authenticated_execution_certificate=False),
                    tooling_tests=tests, new_executions=actual, current_baseline=evidence,
                    full_EXE_sha256=process.sha(image), ledger=ledger, coverage_map=coverage,
                    runtime_tested=False, workers=workers,
                    fresh_proof_executions=sum(r['freshly_executed'] for r in actual),
                    reused_proof_certificates=sum(not r['freshly_executed'] for r in actual),
                    worker_mode=mode, timing_file=str(logs/'timings.json'))

    try:
        with perf_audit.committed_inputs(growth.tooling, ROOT, base, head):
            return legacy.old.finish(destination, perform)
    finally:
        timings.write(logs/'timings.json')


process.execute = execute

if __name__ == '__main__':
    from recovery_coordination import Refusal
    try:
        process.main()
    except Refusal as error:
        # The guard preserves the failed detached worktree and returns its path.
        if error.code == 'validation_failed' and str(error).endswith(' (logs preserved)'):
            work = Path(str(error).removesuffix(' (logs preserved)'))
            replacement = work / '.local/coverage-map/update/index.html'
            if replacement.is_file():
                raise SystemExit(coverage_map.update_message(replacement)) from error
        raise
