"""Unchanged fast119 checkpoint with explicit preparation of JPEG compiler outputs.

The historical conservative cache inventory sees inactive Linux .o directives
in jpeg.pas and cannot classify that carrier's generated files. Prepare those
three files with the pinned compiler at the canonical path before its inventory
is captured. They remain zero-credit outputs, and the original before/after
inventory, fresh build, whole-image and publication checks all still execute.
"""
import argparse
import importlib.util
import json
import shutil
import sys
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SCRIPT = HERE.relative_to(ROOT).as_posix() + '/checkpoint.py'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


runner = load('_network_fast119', ROOT / 'decomp/experiments/validation-fast-119/runner.py')


def prepare(cache):
    baseline = load('_network_baseline95', ROOT / runner.BASELINE)
    baseline.backend.configure(cache)
    services = baseline.services
    source = ROOT / 'decomp/recovered'
    manifest = json.loads((source / 'project.json').read_bytes())
    config, = [q for q in manifest['pascal_layers'] if q.get('module') == 'fast-script-98aa']
    folder = config['source_directory']
    outputs = [folder + '/' + q for q in ('JConsts.dcu', 'jpeg.dcu', 'ScriptProbe98aa.drc')]
    before = services.inputs.files(source)
    assert all(q not in before for q in outputs), 'Preparation requires a clean snapshot'
    with services.store().lock('workspace', 'canonical-edit'):
        workspace = baseline.engine.Workspace(services.store().root / 'workspaces/edit')
        workspace.prepare()
        project = workspace.root / 'recovered'
        shutil.copytree(source, project, ignore=shutil.ignore_patterns('build', '__pycache__', '.git', '.local'))
        assert services.inputs.files(project) == before
        services.legacy.compile_pascal(project, config)
        after = services.inputs.files(project)
        assert {p for p in after if p not in before} == set(outputs)
        assert all(after[p] == h for p, h in before.items()), 'JPEG compile changed an input'
        for name in outputs:
            shutil.copyfile(project / name, source / name)
        assert services.inputs.files(source) == after
    evidence = dict(reason='Inactive Linux OBJ directives prevent conservative JPEG output classification',
                    compiler=config['compiler_sha256'], outputs={p: after[p] for p in outputs},
                    source_inputs_unchanged=True, source_credit=0)
    path = ROOT / '.local/network-jpeg-preparation.json'
    path.parent.mkdir(exist_ok=True)
    path.write_bytes(runner.enc(evidence))
    print(json.dumps(dict(passed=True, prepared=len(outputs), source_inputs_unchanged=True)))


def validate(claim, storage, cache, workers):
    sys.path.insert(0, str(ROOT / 'tools'))
    from recovery_coordination import Repository
    repo = Repository(ROOT)
    _, base, _ = repo.current(claim)
    head, nonce = repo.rev(), uuid.uuid4().hex
    original = repo.local
    token = repo.token_path(claim).read_bytes()
    try:
        repo.local = storage
        target = repo.token_path(claim)
        runner.require(not target.exists() or target.read_bytes() == token, 'Foreign claim owner')
        target.write_bytes(token)
        commands = [
            [sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'],
            [sys.executable, SCRIPT, 'prepare', '--cache', str(cache)],
            [sys.executable, runner.SCRIPT, 'execute', '--base', base, '--head', head,
             '--nonce', nonce, '--storage', str(storage), '--cache', str(cache), '--workers', str(workers)],
        ]
        receipt = repo.validate(claim, commands)
        result = json.loads((Path(receipt['worktree']) / '.local/fast119' / ('execution-' + nonce + '.json')).read_bytes())
        runner.require(receipt['head'] == head and receipt['remote_base'] == base, 'Guard changed HEAD/base')
        runner.require(result.get('passed') is True and result.get('complete') is True and result.get('head') == head
                       and result.get('remote_base') == base and result.get('nonce') == nonce, 'Wrong execution receipt')
        runner.require([r['script'] for r in result['new_executions']] == result['audit']['new'], 'Missing new obligation')
        (original / (claim + '.validation.json')).write_bytes(runner.enc(receipt))
        print(json.dumps(dict(passed=True, head=head, worktree=receipt['worktree'], route='fast119-with-explicit-JPEG-preparation')))
    finally:
        repo.local = original


if __name__ == '__main__':
    runner.require(not sys.flags.optimize, 'Enabled assertions required')
    runner.p.raw_git_environment()
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=('prepare', 'validate'))
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--storage', type=Path)
    parser.add_argument('--claim')
    parser.add_argument('--workers', type=int, default=2, choices=range(1, 5))
    args = parser.parse_args()
    if args.action == 'prepare':
        prepare(args.cache.resolve())
    else:
        runner.require(args.claim and args.storage, 'Claim and owned short storage required')
        validate(args.claim, runner.p.owned_storage(args.storage), args.cache.resolve(), args.workers)
