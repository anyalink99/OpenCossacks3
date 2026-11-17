"""Catalog122: exact derived discovery overlay; unchanged Pascal/CFG/image checkers."""
import argparse
import importlib.util
import json
from pathlib import Path
import sys
import subprocess

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest as manifest

spec = importlib.util.spec_from_file_location(
    '_manifest121_fast119', ROOT / 'decomp/experiments/validation-fast-119/runner.py')
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
p, require, sha = old.p, old.require, old.sha
SCRIPT = 'decomp/experiments/validation-catalog-122/runner.py'
LEGACY = 'decomp/recovered/project.json'
INDEX = 'decomp/recovered/' + manifest.INDEX
PREFIX = 'decomp/recovered/' + manifest.DIRECTORY + '/'
MIGRATION = frozenset({
    '.gitignore', '.gitattributes', 'decomp/decomp.py',
    'tools/recovery.py', 'tools/recovery_setup.py', 'tools/recovery_data.py',
    'tools/recovery_coordination.py', 'tools/recovery_preflight.py',
    'tools/recovery_fast_validate.py', 'tools/project_manifest.py',
    'tools/test_project_manifest.py',
})
TESTS = ('tools/test_project_manifest.py', 'tools/test_recovery_coordination.py',
         'tools/test_recovery_preflight.py', 'tools/test_recovery_setup.py',
         'tools/test_recovery_transport.py',
         'decomp/experiments/validation-manifest-121/test_baseline.py',
         'decomp/experiments/validation-manifest-121/test_runner.py',
         'decomp/experiments/validation-catalog-122/test_catalog.py',
         'decomp/experiments/validation-catalog-122/test_paths.py')
original_compare, original_load, original_audit = old.compare, p.load_json, old.audit
original_command = p.command
COMPILE_SCRIPTS = set()


def command(args, root, log):
    if len(args) > 1 and args[1] in COMPILE_SCRIPTS:
        args = [args[0], str(ROOT / 'decomp/experiments/validation-catalog-122/compiler_paths.py'),
                *args[1:]]
    return original_command(args, root, log)


CATALOG = 'decomp/reference/native_index_v2.json'
GENERATOR = 'decomp/experiments/native-index-integration-20261116/generate.py'


def verify_catalog(root, base, head):
    previous, current = p.tree(base, root), p.tree(head, root)
    require(CATALOG in previous and CATALOG in current, 'Discovery catalog missing')
    require(previous.get(GENERATOR) == current.get(GENERATOR), 'Discovery generator changed')
    if previous[CATALOG] != current[CATALOG]:
        # A changed pinned proof input needs re-attestation, never a metadata exemption.
        scan = subprocess.run(['git', 'grep', '-l', '-F', 'reference/native_index_v2.json',
                               base, '--', '**/inputs-sha256.json'], cwd=root,
                              capture_output=True, check=False)
        require(scan.returncode in (0, 1), 'Cannot inspect historical proof pins')
        for line in scan.stdout.decode().splitlines():
            name = line.split(':', 1)[1]
            pins = original_load(base, name, root)
            require(not any(k.removeprefix('decomp/') == CATALOG.removeprefix('decomp/')
                            for k in pins), 'Historical proof pins changed catalog: ' + name)
    spec = importlib.util.spec_from_file_location('_catalog122_generator', Path(root) / GENERATOR)
    generator = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(generator)
    data = (Path(root) / CATALOG).read_bytes()
    require(data == generator.ENC(generator.generate()), 'Discovery catalog differs from exact generation')
    return dict(path=CATALOG, sha256=sha(data), generator=GENERATOR,
                generator_blob=current[GENERATOR], source_credit=0)


def storage_path(name):
    return name in {LEGACY, INDEX} or name.startswith(PREFIX)


INHERITED = Path(__file__).with_name('inherited-additions.json')
INHERITED_SHA256 = 'e2b2c48099eedc47b7547c598e088e46a8a8384e11a703a05d7e2f9a29ec4239'


def inherited_additions(previous, current):
    raw = INHERITED.read_bytes()
    require(sha(raw) == INHERITED_SHA256, 'Inherited inventory changed')
    files = json.loads(raw)['files']
    for name, identity in files.items():
        require(name not in previous, 'Inherited exemption overlaps historical input: ' + name)
        require(current.get(name) == identity, 'Inherited auxiliary input changed: ' + name)
    return files


def compare(previous, current):
    inherited = inherited_additions(previous, current)
    require(INDEX in current and LEGACY not in current, 'Track the bundle, not generated project.json')
    require(MIGRATION <= current.keys(), 'Missing manifest migration input')
    # Only the named tooling surface and storage representation may change.
    # The original metadata contract below still compares every expanded value.
    keep = lambda name: name not in inherited and name != CATALOG and name not in MIGRATION and not storage_path(name)
    original_compare({k: v for k, v in previous.items() if keep(k)},
                     {k: v for k, v in current.items() if keep(k)})


def load_json(head, name, root=ROOT):
    if name == LEGACY:
        return manifest.load_git(root, head)
    return original_load(head, name, root)


def audit(root, base, head):
    project = Path(root) / 'decomp/recovered'
    # Do not silently regenerate while validating: stale/local edits must fail.
    storage = manifest.check(project)
    require(manifest.canonical(manifest.load(project)) ==
            manifest.canonical(manifest.load_git(root, head)), 'Working bundle differs from committed HEAD')
    catalog = verify_catalog(root, base, head)
    result = original_audit(root, base, head)
    result['derived_catalog'] = catalog
    result['manifest_storage'] = storage
    return result


old.compare, p.load_json, old.audit, old.SCRIPT = compare, load_json, audit, SCRIPT
p.command = command


def execute(base, head, storage, cache, workers, nonce):
    destination = ROOT / '.local/fast119' / ('execution-' + nonce + '.json')

    def perform():
        before = audit(ROOT, base, head)
        COMPILE_SCRIPTS.update(before['new'])
        COMPILE_SCRIPTS.add('decomp/experiments/validation-manifest-121/baseline.py')
        logs = ROOT / '.local/fast119' / nonce
        tooling = [p.command([sys.executable, script], ROOT, logs / (Path(script).stem + '.log'))
                   for script in TESTS]
        actual = old.run_new(before['new'],
                             lambda script: old.new_verifier(script, head, base, storage, nonce), workers)
        p.command([sys.executable, 'decomp/experiments/validation-manifest-121/baseline.py',
                   '--cache', str(cache), '--workers', str(workers),
                   '--nonce', nonce], ROOT, logs / 'baseline.log')
        evidence = json.loads((ROOT / '.local/baseline95/current.json').read_bytes())
        require(evidence.get('route') == 'canonical-cache95' and evidence.get('request_nonce') == nonce
                and evidence.get('whole_file_byte_exact') is True
                and evidence.get('sha256') == before['binary_sha256'], 'Missing whole-image evidence')
        image = (ROOT / 'decomp/recovered/build/cossacks.exe').read_bytes()
        require(sha(image) == before['binary_sha256'] and len(image) == before['original_size'],
                'Whole image differs')
        old.roles.generated_output(ROOT)
        ledger = p.command([sys.executable, 'tools/recovery.py', 'ledger', '--check'],
                           ROOT, logs / 'ledger.log')
        require(audit(ROOT, base, head) == before, 'Checkpoint inputs changed during execution')
        return dict(schema=1, route='catalog122', passed=True, complete=True, head=head,
                    remote_base=base, nonce=nonce, audit=before,
                    historical=dict(mode='accepted-input-preservation', scripts=before['historical'],
                                    historical_scripts_executed=False,
                                    authenticated_execution_certificate=False),
                    tooling_tests=tooling, new_executions=actual, current_baseline=evidence,
                    full_EXE_sha256=sha(image), ledger=ledger, runtime_tested=False, workers=workers)

    return old.finish(destination, perform)


def main():
    require(not sys.flags.optimize, 'Enabled assertions required')
    p.raw_git_environment()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['audit', 'execute', 'validate'])
    parser.add_argument('--claim')
    parser.add_argument('--cache', type=Path)
    parser.add_argument('--storage', type=Path)
    parser.add_argument('--workers', type=int, default=4, choices=range(1, 5))
    parser.add_argument('--base')
    parser.add_argument('--head')
    parser.add_argument('--nonce')
    args = parser.parse_args()
    base = p.git('rev-parse', args.base or 'origin/main').decode().strip()
    head = p.git('rev-parse', args.head or 'HEAD').decode().strip()
    if args.action == 'audit':
        print(json.dumps(audit(ROOT, base, head), indent=2))
        return
    require(args.cache is not None, 'Cache required')
    default = ROOT / '.local/c122'
    storage = p.owned_storage(args.storage or default)
    cache = args.cache.resolve()
    if args.action == 'execute':
        require(args.base and args.head and args.nonce and len(args.nonce) == 32
                and all(c in '0123456789abcdef' for c in args.nonce), 'Captured base/head and UUID nonce required')
        result = execute(base, head, storage, cache, args.workers, args.nonce)
        print(json.dumps(dict(passed=True, route='catalog122', head=result['head'],
                              executed=len(result['new_executions']))))
    else:
        require(args.claim, 'Claim required')
        from recovery_coordination import Repository
        receipt = old.guarded(Repository(ROOT), args.claim, storage, cache, args.workers)
        print(json.dumps(dict(passed=True, route='catalog122', head=receipt['head'], worktree=receipt['worktree'])))


if __name__ == '__main__':
    main()
