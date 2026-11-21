"""Bounded owned workers and authenticated, exact-input proof resumption."""
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import shutil
import sys
import threading
import uuid

from common import (ROOT, HERE, ENC, GIT_LOCK, Timings, cache_module, command,
                    driver_inventory, environment_fingerprint, legacy, p, require,
                    sha, working_snapshot)


def ignored_inputs(root):
    names = p.git('ls-files', '--others', '--ignored', '--exclude-standard', '-z', root=root)
    return {name: sha(legacy.old.safe_file(root, name).read_bytes())
            for name in filter(None, names.decode().split('\0'))
            if not name.startswith('.local/')}


def tracked_toolchain(root, tracked, config=None):
    """Cache only the fully inventoried, repository-owned compiler and libraries."""
    project = root / 'decomp/recovered'
    config = config or json.loads((project / 'project.json').read_bytes())['pascal']
    resolve = lambda name: (project / name).resolve()
    compiler, library = resolve(config['compiler']), resolve(config['library_directory'])
    files = {}
    declared = [dict(path=config['compiler'], sha256=config['compiler_sha256']),
                *config.get('libraries', []), *config.get('compiler_support', [])]
    for row in declared:
        path = resolve(row['path'])
        path.relative_to(root)
        relative = path.relative_to(root).as_posix()
        require(relative in tracked and sha(path.read_bytes()) == row['sha256'], 'Untracked/changed compiler dependency')
    for directory in [compiler.parent, library]:
        directory.relative_to(root)
        for path in directory.rglob('*'):
            require(not path.is_symlink(), 'Linked compiler input')
            if path.is_file():
                relative = path.relative_to(root).as_posix()
                require(relative in tracked, 'Untracked compiler-directory input')
                files[relative] = sha(path.read_bytes())
    return dict(compiler=compiler.relative_to(root).as_posix(),
                library=library.relative_to(root).as_posix(), files=files)


def compile_trace(root, toolchain):
    trace = root / '.local/compiler-paths.jsonl'
    require(trace.is_file(), 'No authenticated fresh compiler invocation trace')
    rows = [json.loads(line) for line in trace.read_text().splitlines()]
    require(rows, 'Empty compiler invocation trace')
    for row in rows:
        require(Path(row['before'][0]).resolve() == (root / toolchain['compiler']).resolve(), 'Unsupported compiler path')
        searches = [argument[2:].split(';') for argument in row['before'] if argument.startswith('-U')]
        require(len(searches) == 1 and Path(searches[0][0]).resolve() ==
                (root / toolchain['library']).resolve(), 'Unsupported compiler library path')
        for argument in row['before']:
            if argument[:2] in ('-U', '-I', '-R'):
                for name in argument[2:].split(';'):
                    Path(name).resolve().relative_to(root)
    return rows


def setup_arguments(parent, work):
    # Execute audited parent tooling, never worker code before its input hash.
    return [sys.executable, '-X', 'pycache_prefix=' + str(work / '.local/setup-bytecode'),
            str(parent / 'tools/recovery.py'), '--repo', str(work), 'setup', '--skip-venv']


def artifacts(root, reports):
    """Archive complete source/MAP/image/CFG evidence, not a success log alone."""
    import pefile

    def contains_body(image, row):
        rva = row['compiled_va'] - image.OPTIONAL_HEADER.ImageBase
        try:
            data = image.get_data(rva, row['size'])
        except pefile.PEFormatError:
            # A witness DLL need not map the carrier's compiled address.
            return False
        return len(data) == row['size'] and sha(data) == row['compiled_sha256']

    paths = []
    for path in (root / '.local').rglob('*'):
        if path.is_file() and (path.suffix.lower() in ('.pas', '.dpr', '.map', '.dll', '.exe')
                               or path.name == 'compiler.log'):
            paths.append(path)
    require(any(path.suffix.lower() == '.pas' for path in paths), 'No fresh Pascal archive')
    images = []
    for path in paths:
        if path.suffix.lower() in ('.dll', '.exe'):
            try:
                image = pefile.PE(data=path.read_bytes())
            except pefile.PEFormatError:
                continue
            if image.FILE_HEADER.Machine == 0x14c and path.with_suffix('.map').is_file():
                images.append(image)
    require(images, 'No fresh x86 image with full MAP')
    for name in reports:
        path = legacy.old.safe_file(root, name)
        proof = json.loads(path.read_bytes())
        require(proof.get('functions'), 'No frozen function evidence')
        for row in proof['functions']:
            require(all(key in row for key in ('compiled_va', 'size', 'compiled_sha256')),
                    'Legacy proof has no cacheable compiler-body identity')
            require(any(contains_body(image, row) for image in images),
                    'Fresh image does not reproduce the frozen compiled body')
        paths.append(path)
    files, index = {}, {}
    for path in paths:
        relative = path.relative_to(root).as_posix()
        require(path.resolve().is_relative_to(root.resolve()) and not path.is_symlink(), 'Linked artifact')
        data = path.read_bytes()
        identity = sha(data)
        files[identity + '.bin'] = data
        index[relative] = identity
    files['artifacts.json'] = ENC(index)
    return files


class Workers:
    def __init__(self, root, state, head, base, timings, mode='pool', resume=True,
                 detail=False, pipeline=True):
        require(mode in ('pool', 'fresh'), 'Unknown worker mode')
        self.root, self.state = Path(root), Path(state)
        self.head, self.base, self.timings = head, base, timings
        self.mode, self.resume, self.detail, self.pipeline = mode, resume, detail, pipeline
        self.tracked = p.tree(head, self.root)
        self.ledger = json.loads((self.root / 'recovery/accepted.json').read_bytes())
        self.store = cache_module.Store(self.state / 'certificates')
        with timings.span('runtime_environment_hash'):
            self.environment = environment_fingerprint()
        self.driver = driver_inventory()
        try:
            self.toolchain = tracked_toolchain(self.root, self.tracked)
            self.toolchain_error = None
        except (ValueError, KeyError) as error:
            self.toolchain, self.toolchain_error = None, str(error)
        self.snapshot_lock = threading.Lock()
        self.verified_manifests = {}
        self.verified_blob_ids = {}
        self.before = self.snapshot(self.root, head, self.tracked, 'parent_snapshot_hash')
        self.store_lock = threading.Lock()

    def snapshot(self, work, head, tracked, phase):
        # Concurrent whole-tree scans contend on Windows. Other lanes may
        # compile, set up their checkout or use Git while this scan runs.
        with self.snapshot_lock:
            return working_snapshot(work, head, tracked, self.timings, phase,
                                    self.verified_manifests, self.verified_blob_ids)

    def path(self, index, script):
        name = 'w' + str(index) if self.mode == 'pool' else 'f-' + sha(script.encode())[:12]
        return self.state / name

    def clean_local(self, work):
        local = work / '.local'
        if not local.exists():
            return
        require(local.absolute() == local.resolve() and local.parent == work and
                local.is_relative_to(self.state), 'Unsafe owned output directory')
        for base, dirs, files in os.walk(local):
            for name in dirs + files:
                path = Path(base) / name
                require(not path.is_symlink() and not (getattr(path.lstat(), 'st_file_attributes', 0) & 0x400),
                        'Linked worker output; preserved for inspection')
        shutil.rmtree(local)  # Exact checked owned output root, never user source.

    def prepare(self, work, logdir):
        marker = self.state / (work.name + '.worker.json')
        identity = dict(schema=123, repository=str(self.root.resolve()), path=str(work), owned=True)
        # The initiating snapshot path changes on resume; the common Git directory
        # is the durable repository identity.
        identity['repository'] = p.git('rev-parse', '--path-format=absolute', '--git-common-dir',
                                       root=self.root).decode().strip()
        # run() owns the state-wide session lock; each lane owns its worktree.
        # Checking files / cleaning owned outputs touches only that lane.
        if work.exists():
            require(marker.is_file() and json.loads(marker.read_bytes()) == identity, 'Foreign worker')
            require(not p.git('status', '--porcelain', root=work).strip(), 'Dirty worker preserved')
            old = p.git('rev-parse', 'HEAD', root=work).decode().strip()
            if old != self.head:
                self.snapshot(work, old, p.tree(old, work), 'existing_worker_hash')
            self.clean_local(work)
            if old != self.head:
                generated = work / 'decomp/recovered/project.json'
                if generated.exists():
                    generated.unlink()  # Owned generated file verified against old bundle above.
                with GIT_LOCK, self.timings.span('worker_checkout', worker=work.name):
                    p.git('switch', '--detach', self.head, root=work)
        else:
            require(not marker.exists(), 'Missing registered worker; preserve marker')
            with GIT_LOCK, self.timings.span('worker_create', worker=work.name):
                p.git('worktree', 'add', '--detach', str(work), self.head, root=self.root)
            marker.write_bytes(ENC(identity))
        command(setup_arguments(self.root, work), work, logdir / 'setup.log', self.timings, 'worker_setup')
        require(p.git('rev-parse', 'HEAD', root=work).decode().strip() == self.head, 'Worker HEAD differs')

    def remove(self, work):
        require(work.resolve() == work.absolute() and work.parent == self.state and
                (self.state / (work.name + '.worker.json')).is_file(), 'Unsafe worker removal')
        with GIT_LOCK, self.timings.span('worker_remove', worker=work.name):
            p.git('worktree', 'remove', '--force', str(work), root=self.root)
            (self.state / (work.name + '.worker.json')).unlink()

    def one(self, index, script, nonce):
        work = self.path(index, script)
        pins = legacy.old.pins(self.root, script, self.tracked, set())
        key = dict(schema=123, head=self.head, remote_base=self.base, snapshot=self.before,
                   script=script, pins=pins, driver=self.driver, environment=self.environment,
                   worker_path=str(work), pipeline=self.pipeline, detail_profile=self.detail)
        key['toolchain'] = self.toolchain
        reports = sorted(name for name, verifier in self.ledger['experiment_verifiers'].items()
                         if verifier == script)
        require(reports, 'Verifier not assigned by accepted ledger')
        logdir = self.state / ('logs-' + nonce) / Path(script).parent.name
        eligibility = []

        def produce():
            self.prepare(work, logdir)
            before = self.snapshot(work, self.head, self.tracked, 'worker_inputs_before')
            ignored = ignored_inputs(work)
            require(before == self.before, 'Worker is not the captured parent snapshot')
            before_pins = legacy.old.pins(work, script, self.tracked, set())
            record = work / '.local/pipeline-record.json'
            args = [sys.executable, '-X', 'pycache_prefix=' + str(work / '.local/proof-bytecode'),
                    str(work / 'decomp/experiments/validation-catalog-122/compiler_paths.py')]
            if self.pipeline:
                args += [str(work / 'decomp/experiments/validation-process-123/pipeline.py'),
                         '--verify', script, '--record', str(record)]
                if self.detail:
                    args.append('--detail-profile')
            else:
                args.append(script)
            result = command(args, work, logdir / 'verifier.log', self.timings, 'proof_process')
            require(self.snapshot(work, self.head, self.tracked, 'worker_inputs_after') == before,
                    'Verifier changed snapshot')
            require(legacy.old.pins(work, script, self.tracked, set()) == before_pins, 'Verifier changed pins')
            require(ignored_inputs(work) == ignored, 'Verifier produced unbounded ignored inputs; use fresh legacy route')
            require(not p.git('ls-files', '--others', '--exclude-standard', '-z', root=work).strip(),
                    'Verifier created untracked inputs')
            result.update(script=script, head=self.head, proof_inputs=pins, isolated_snapshot=True,
                          log=str(logdir / 'verifier.log'), source_credit=0)
            with self.timings.span('artifact_archive', script=script):
                try:
                    require(self.toolchain is not None, self.toolchain_error or 'Unsupported toolchain')
                    require(tracked_toolchain(work, self.tracked) == self.toolchain, 'Worker toolchain differs')
                    compile_trace(work, self.toolchain)
                    files = artifacts(work, reports)
                    files['compiler-paths.jsonl'] = (work / '.local/compiler-paths.jsonl').read_bytes()
                except (ValueError, KeyError) as error:
                    # Execution still passed the unchanged verifier. Incomplete
                    # evidence may not become a reusable proof certificate.
                    eligibility.append(str(error))
                    files = {}
                files['verifier.log'] = (logdir / 'verifier.log').read_bytes()
                if record.is_file():
                    files['pipeline.json'] = record.read_bytes()
            result['cache_eligible'] = not eligibility
            if self.mode == 'fresh' and result['cache_eligible']:
                self.remove(work)
            elif self.mode == 'fresh':
                result['retained_worker'] = str(work)
            return result, files

        if self.resume:
            # A noncacheable proof result is never passed to Store.get.
            cache_key = self.store.key('proof123', key)
            with self.store.lock('proof123', cache_key) as folder:
                found = self.store.read(folder, 'proof123', cache_key, key)
            if found is not None:
                result, files = found
                require(result.get('cache_eligible') is True and 'artifacts.json' in files,
                        'Incomplete proof certificate')
                reused = True
            else:
                result, files = produce()
                reused = False
                if result['cache_eligible']:
                    result, files, reused = self.store.get('proof123', key, lambda: (result, files))
        else:
            result, files = produce()
            reused = False
        archive = logdir / 'certificate-artifacts.json'
        archive.parent.mkdir(parents=True, exist_ok=True)
        archive.write_bytes(files.get('artifacts.json', b'{}'))
        if not self.resume or not result.get('cache_eligible'):
            raw = logdir / 'artifacts'
            raw.mkdir(exist_ok=True)
            for name, data in files.items():
                require(Path(name).name == name, 'Unsafe archive entry')
                (raw / name).write_bytes(data)
        (logdir / 'verifier.log').write_bytes(files['verifier.log'])
        if 'pipeline.json' in files:
            (logdir / 'pipeline.json').write_bytes(files['pipeline.json'])
        result = dict(result, head=self.head, log=str(logdir / 'verifier.log'),
                      execution_mode='reused-exact-input-certificate' if reused else 'fresh',
                      freshly_executed=not reused, certificate_key=self.store.key('proof123', key),
                      cache_root=str(self.store.root), artifact_inventory=str(archive))
        if 'pipeline.json' in files:
            result['pipeline_record'] = str(logdir / 'pipeline.json')
        if eligibility:
            result['cache_refusal'] = eligibility
        return result

    def run(self, scripts, workers, nonce):
        require(1 <= workers <= 4 and len(scripts) == len(set(scripts)), 'Invalid proof worker request')
        buckets = [[] for _ in range(workers)]
        for ordinal, script in enumerate(scripts):
            buckets[ordinal % workers].append(script)
        if self.mode == 'fresh':
            paths = {self.path(i, script) for i, script in enumerate(scripts)}
            require(len(paths) == len(scripts), 'Fresh worker path collision')

        def lane(index):
            return [self.one(index, script, nonce) for script in buckets[index]]
        # Serialize sessions over this owned worker state, not over independent lanes.
        with self.store.lock('session123', 'workers'):
            with ThreadPoolExecutor(max_workers=workers) as pool:
                rows = [row for batch in pool.map(lane, range(workers)) for row in batch]
        by_script = {row['script']: row for row in rows}
        require(self.snapshot(self.root, self.head, self.tracked, 'parent_snapshot_after') == self.before,
                'Parent inputs changed')
        return [by_script[script] for script in scripts]
