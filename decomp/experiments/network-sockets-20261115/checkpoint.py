"""Unchanged fast119 checks with a typed archive for JPEG compiler sidecars.

The historical conservative cache inventory sees inactive Linux .o directives
in jpeg.pas and cannot classify that carrier's generated files. After compiling
at the canonical path, archive/remove only the three typed generated outputs after checking every source byte. The original
before/after inventory, fresh build, whole-image and publication checks execute.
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


OUTPUTS = ('JConsts.dcu', 'jpeg.dcu', 'ScriptProbe98aa.drc')


def clean_generated(source, before, archive, services):
    after = services.inputs.files(source)
    assert set(after) - set(before) == set(OUTPUTS), 'Unexpected JPEG output set'
    assert all(after.get(p) == h for p, h in before.items()), 'JPEG compiler changed an input'
    archive.mkdir(parents=True, exist_ok=False)
    for name in OUTPUTS:
        path = source / name
        assert not path.is_symlink() and path.resolve().parent == source.resolve()
        shutil.copyfile(path, archive / name)
    for name in OUTPUTS:
        (source / name).unlink()
    assert services.inputs.files(source) == before, 'JPEG source inventory was not preserved'
    return {p: after[p] for p in OUTPUTS}


def baseline(cache, workers, nonce):
    original = load('_network_baseline95', ROOT / runner.BASELINE)
    services = original.services
    original_functions, original_context = services.functions, services.context
    original_compile = services.compile_pascal
    archive_root = ROOT / '.local/network-jpeg-generated'
    def compile_and_archive(project, config):
        if config.get('module') != 'fast-script-98aa':
            return original_compile(project, config)
        source = Path(project) / config['source_directory']
        before = services.inputs.files(source)
        assert not set(OUTPUTS) & set(before), 'Unexpected pre-existing JPEG output'
        result = original_compile(project, config)
        outputs = clean_generated(source, before, archive_root / uuid.uuid4().hex, services)
        evidence = dict(generated_outputs=outputs, inputs_unchanged=True, source_credit=0,
                        compiler=config['compiler_sha256'])
        (archive_root / 'current.json').write_bytes(runner.enc(evidence))
        return result
    def functions(context=None):
        old_build, old_apply = original_functions(context)
        namespace = dict(old_build.__globals__)
        namespace['compile_pascal'] = compile_and_archive
        apply = services.clone(services.legacy.apply_pascal, namespace)
        namespace['apply_pascal'] = apply
        build = services.clone(services.legacy.build_project, namespace)
        assert apply.__code__ is old_apply.__code__ is services.legacy.apply_pascal.__code__
        assert build.__code__ is old_build.__code__ is services.legacy.build_project.__code__
        return build, apply
    def context():
        return dict(original_context(), network_generated_output_service=dict(
            script=SCRIPT, sha256=runner.sha(Path(__file__).read_bytes()), outputs=OUTPUTS))
    # Only the compiler service manages its three generated sidecars. Original
    # build/apply/proof code and both complete input inventories stay unchanged.
    services.functions, services.context = functions, context
    try:
        # Meaningful negative controls: source mutation and an unexpected file
        # must be refused without deleting or hiding either file.
        import tempfile
        with tempfile.TemporaryDirectory(prefix='net-output-check-') as directory:
            test = Path(directory)
            for index, problem in enumerate(('source-change', 'extra-output')):
                source = test / str(index)
                source.mkdir()
                (source / 'jpeg.pas').write_bytes(b'original source')
                before = services.inputs.files(source)
                for name in OUTPUTS:
                    (source / name).write_bytes(b'generated')
                if problem == 'source-change':
                    (source / 'jpeg.pas').write_bytes(b'changed source')
                else:
                    (source / 'unclassified.bin').write_bytes(b'unexpected')
                try:
                    clean_generated(source, before, test / ('archive-' + str(index)), services)
                except AssertionError:
                    pass
                else:
                    raise AssertionError('Generated-output negative control accepted ' + problem)
                assert all((source / name).is_file() for name in OUTPUTS)
        return original.build(ROOT / 'decomp/recovered', cache, workers=workers, nonce=nonce)
    finally:
        services.functions, services.context = original_functions, original_context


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
            [sys.executable, SCRIPT, 'execute', '--base', base, '--head', head,
             '--nonce', nonce, '--storage', str(storage), '--cache', str(cache), '--workers', str(workers)],
        ]
        receipt = repo.validate(claim, commands)
        result = json.loads((Path(receipt['worktree']) / '.local/fast119' / ('execution-' + nonce + '.json')).read_bytes())
        runner.require(receipt['head'] == head and receipt['remote_base'] == base, 'Guard changed HEAD/base')
        runner.require(result.get('passed') is True and result.get('complete') is True and result.get('head') == head
                       and result.get('remote_base') == base and result.get('nonce') == nonce, 'Wrong execution receipt')
        runner.require([r['script'] for r in result['new_executions']] == result['audit']['new'], 'Missing new obligation')
        (original / (claim + '.validation.json')).write_bytes(runner.enc(receipt))
        print(json.dumps(dict(passed=True, head=head, worktree=receipt['worktree'], route='fast119-with-typed-JPEG-output-archive')))
    finally:
        repo.local = original


if __name__ == '__main__':
    runner.require(not sys.flags.optimize, 'Enabled assertions required')
    runner.p.raw_git_environment()
    parser = argparse.ArgumentParser()
    parser.add_argument('action', nargs='?', default='baseline', choices=('baseline', 'execute', 'validate'))
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--storage', type=Path)
    parser.add_argument('--claim')
    parser.add_argument('--base')
    parser.add_argument('--head')
    parser.add_argument('--nonce', default='')
    parser.add_argument('--workers', type=int, default=2, choices=range(1, 5))
    args = parser.parse_args()
    if args.action == 'baseline':
        print(json.dumps(baseline(args.cache.resolve(), args.workers, args.nonce)))
    elif args.action == 'execute':
        runner.require(args.base and args.head and len(args.nonce) == 32, 'Captured checkpoint identity required')
        runner.BASELINE = SCRIPT
        result = runner.execute(args.base, args.head, runner.p.owned_storage(args.storage),
                                args.cache.resolve(), args.workers, args.nonce)
        print(json.dumps(dict(passed=True, head=result['head'], executed=len(result['new_executions']))))
    else:
        runner.require(args.claim and args.storage, 'Claim and owned short storage required')
        validate(args.claim, runner.p.owned_storage(args.storage), args.cache.resolve(), args.workers)
