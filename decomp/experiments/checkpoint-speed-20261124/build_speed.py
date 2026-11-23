"""Faster canonical baseline: the unchanged profile_baseline.py with three in-process accelerations.

    python decomp/experiments/checkpoint-speed-20261124/build_speed.py --cache PATH --workers 4 --nonce N

1. Content memo. The input readers hash the same files thousands of times per build
   (cache54 `inputs.files`, the route's `SourceReads`, the compiler inventory built on both). A file's
   SHA-256, and the include directives parsed from it, are reused within this one process while the
   file's identity (path, size, mtime_ns, ctime_ns, inode/file index) is unchanged; any change makes
   the reader read and hash the bytes again. The backend's own "inputs changed during compilation"
   rechecks run through the same readers and still compare whole inventories. Nothing is reused across
   processes.
2. MAP index. `MapBindings` is a pure parse of a MAP text against the image base and sections, already
   keyed by `map_identity` (SHA-256 of the MAP bytes, image base, section table). Parsed indexes are
   stored under that key next to the cache and loaded instead of parsing again.
3. Layer prefetch. Before the installer's sequential loop, compiles of layers whose source roots do not
   overlap any other prefetched layer run on a thread pool (`--workers`). The loop then takes each
   result in its original order; a layer that was not prefetched, or whose prefetch failed, compiles in
   the loop exactly as before. Each worker thread runs with the build's thread-local context.

The whole-image byte and SHA-256 comparison with the pinned original, and every proof replay, still
decide the result.
"""
import concurrent.futures
import hashlib
import os
import pickle
import runpy
import sys
import threading
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = ROOT / 'decomp/experiments'
PROFILE = EXP / 'recovery-iteration-126/profile_baseline.py'
VERSION = 'checkpoint-speed-build-v1'
STATS = dict(memo_hits=0, memo_misses=0, map_hits=0, map_misses=0, prefetched=0, prefetch_failed=0)


def identity(path):
    st = os.stat(path)
    return (st.st_size, st.st_mtime_ns, st.st_ctime_ns, st.st_ino)


class ContentMemo:
    """SHA-256 (and parsed directives) per file, valid while its identity is unchanged."""
    def __init__(self):
        self.entries = {}
        self.lock = threading.Lock()

    def digest(self, path, sha):
        key = str(path)
        ident = identity(path)
        with self.lock:
            hit = self.entries.get(key)
        if hit is not None and hit[0] == ident:
            STATS['memo_hits'] += 1
            return hit[1], None
        raw = Path(path).read_bytes()
        value = sha(raw)
        if identity(path) == ident:  # unchanged while reading
            with self.lock:
                self.entries[key] = (ident, value)
        STATS['memo_misses'] += 1
        return value, raw


MEMO = ContentMemo()


def patch_files(inputs):
    """cache54 inputs.files with the content memo (same walk, checks, ordering and result)."""
    import os as _os
    original = inputs.files

    def files(root, ignore=('build', '__pycache__', '.git', '.local')):
        root = Path(root).resolve()
        result = {}
        if not root.is_dir():
            raise inputs.Unsupported('Missing input directory: ' + str(root))
        for base, dirs, names in _os.walk(root, followlinks=False):
            if any((Path(base) / d).is_symlink() or (Path(base) / d).resolve() != (Path(base) / d).absolute()
                   for d in dirs if d not in ignore):
                raise inputs.Unsupported('Linked input directory')
            dirs[:] = sorted(d for d in dirs if d not in ignore)
            for name in sorted(names):
                path = Path(base) / name
                if path.is_symlink():
                    raise inputs.Unsupported('Symlink input: ' + str(path))
                result[path.relative_to(root).as_posix()] = MEMO.digest(path, inputs.SHA)[0]
        return result
    files.checkpoint_speed = VERSION
    files.original = original
    inputs.files = files


def patch_source_reads():
    """The route's SourceReads with the content memo; directives still parsed from real bytes once."""
    sys.path.insert(0, str(EXP / 'canonical-input-audit-20261120'))
    import input_reads
    cls = input_reads.SourceReads
    if getattr(cls.__call__, 'checkpoint_speed', None) == VERSION:
        return

    def walk(self, folder):
        folder = folder.resolve()
        if not folder.is_dir():
            raise self.inputs.Unsupported('Missing input directory: ' + str(folder))
        for base, dirs, files in os.walk(folder, followlinks=False):
            parent = Path(base)
            dirs[:] = sorted(d for d in dirs if d not in input_reads.IGNORED)
            for name in dirs:
                path = parent / name
                if path.is_symlink() or path.resolve() != path.absolute():
                    raise self.inputs.Unsupported('Linked input directory')
            for name in sorted(files):
                path = parent / name
                if path.is_symlink():
                    raise self.inputs.Unsupported('Symlink input: ' + str(path))
                yield path.relative_to(folder), path

    def call(self, project, settings):
        resolve = self.inputs.resolve
        project = Path(project).resolve()
        src = resolve(project, settings.get('source_directory', 'pascal'))
        roots = {src}
        roots.update(resolve(project, x) for x in settings.get('unit_directories', []))
        roots.update(resolve(project, x['path']).parent for x in settings.get('sources', []))
        source, visited, referenced = {}, set(), set()
        generated = {(src / settings.get('entry_point', 'Cossacks.dpr')).with_suffix('.drc')}
        while roots - visited:
            folder = min(roots - visited)
            visited.add(folder)
            if not folder.is_relative_to(project):
                raise self.inputs.Unsupported('External compiler source root')
            for rel, path in walk(self, folder):
                digest, raw = MEMO.digest(path, self.inputs.SHA)
                source[path.relative_to(project).as_posix()] = digest
                suffix = path.suffix.lower()
                if suffix == '.pas':
                    generated.add(path.with_suffix('.dcu'))
                elif suffix == '.dpr':
                    generated.add(path.with_suffix('.drc'))
                if suffix not in input_reads.SOURCE_TYPES:
                    continue
                if digest not in self.memo:
                    raw = path.read_bytes() if raw is None else raw
                    if self.inputs.SHA(raw) != digest:
                        raise ValueError('Source changed while reading: ' + str(path))
                for value in self.directives(digest, raw):
                    value = value.strip().strip("'\"").replace('\\', '/')
                    if value in ('+', '-'):
                        continue
                    value = value.replace('*', path.stem)
                    candidates = [(path.parent / value).resolve(), *((root / value).resolve() for root in roots)]
                    existing = [p for p in candidates if p.is_relative_to(project) and p.is_file()]
                    if not existing:
                        raise self.inputs.Unsupported('Uninventoried include/resource ' + value)
                    roots.update(p.parent for p in existing)
                    referenced.update(existing)
        names = {p.name.lower() for p in generated}
        pinned = [resolve(project, q['path']) for q in settings.get('sources', [])]
        pinned.extend(resolve(project, q['path']) for q in settings.get('libraries', []) + settings.get('compiler_support', [])
                      if self.basename(q['path']) in names)
        if any(p in generated for p in pinned) or referenced & generated:
            raise self.inputs.Unsupported('Declared input overlaps a compiler output')
        return {p: h for p, h in source.items() if project / p not in generated}, generated

    call.checkpoint_speed = VERSION
    cls.__call__ = call


def patch_map_index(store_root):
    sys.path.insert(0, str(EXP / 'fixed-map-bindings-127'))
    import map_binding
    folder = Path(store_root) / 'map-index-v1'
    folder.mkdir(parents=True, exist_ok=True)
    cls = map_binding.MapCache
    if getattr(cls.load, 'checkpoint_speed', None) == VERSION:
        return
    original = cls.load

    def load(self, path, image):
        raw = path.read_bytes()
        key = map_binding.map_identity(raw, image)
        if key in self.entries:
            self.entries.move_to_end(key)
            return self.entries[key]
        name = hashlib.sha256(repr((VERSION, key)).encode()).hexdigest()
        stored = folder / (name + '.pickle')
        result = None
        if stored.is_file():
            try:
                tag, value = pickle.loads(stored.read_bytes())
                if tag == (VERSION, key):
                    result = value
                    STATS['map_hits'] += 1
            except Exception:
                result = None
        if result is None:
            result = map_binding.MapBindings(raw.decode('utf-8'), image)
            STATS['map_misses'] += 1
            tmp = stored.with_suffix('.tmp%d' % threading.get_ident())
            tmp.write_bytes(pickle.dumps(((VERSION, key), result), protocol=pickle.HIGHEST_PROTOCOL))
            os.replace(tmp, stored)
        self.entries[key] = result
        if len(self.entries) > 8:
            self.entries.popitem(last=False)
        return result
    load.checkpoint_speed = VERSION
    cls.load = load


def layer_roots(project, settings, resolve):
    project = Path(project).resolve()
    roots = {resolve(project, settings.get('source_directory', 'pascal'))}
    roots.update(resolve(project, x) for x in settings.get('unit_directories', []))
    roots.update(resolve(project, x['path']).parent for x in settings.get('sources', []))
    return roots


def overlaps(a, b):
    return any(x == y or x.is_relative_to(y) or y.is_relative_to(x) for x in a for y in b)


PREFETCH = dict(workers=4, original=None, backend=None)


def apply_pascal_hook(project, manifest, rebuilt, allow_changes):
    """Installed as install.apply_pascal. The installer rebuilds it with FunctionType(code, namespace),
    so it has no closure and reaches this module through sys.modules."""
    import sys
    return sys.modules['_checkpoint_speed_build'].prefetching_apply(
        apply_pascal.__globals__, project, manifest, rebuilt, allow_changes)


def prefetching_apply(namespace, project, manifest, rebuilt, allow_changes):
    import install
    compile_fn = namespace['compile_pascal']
    backend = PREFETCH['backend']
    settings_list = install.pascal_sets(manifest)
    roots = []
    for s in settings_list:
        try:
            roots.append(layer_roots(project, s, backend.inputs.resolve))
        except Exception:
            roots.append(None)
    independent = [i for i, r in enumerate(roots) if r is not None and not any(
        j != i and (roots[j] is None or overlaps(r, roots[j])) for j in range(len(roots)))]
    local = backend._local
    context, tool_scan = getattr(local, 'context', None), getattr(local, 'tool_scan', None)

    def run(index):
        local.context, local.tool_scan = context, tool_scan
        try:
            return compile_fn(project, settings_list[index])
        finally:
            local.context, local.tool_scan = None, None

    results = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=max(1, PREFETCH['workers'])) as pool:
        futures = {pool.submit(run, i): i for i in independent}
        for future in concurrent.futures.as_completed(futures):
            try:
                results[futures[future]] = future.result()
                STATS['prefetched'] += 1
            except Exception:
                STATS['prefetch_failed'] += 1  # compiled again, in order, by the loop
    order = {id(s): i for i, s in enumerate(settings_list)}

    def prefetched(project_, settings_):
        index = order.get(id(settings_))
        if index in results:
            return results.pop(index)
        return compile_fn(project_, settings_)
    scoped = dict(namespace, compile_pascal=prefetched)
    original = PREFETCH['original']
    return type(original)(original.__code__, scoped)(project, manifest, rebuilt, allow_changes)


def patch_prefetch(workers):
    """Run independent layer compiles ahead of the installer's sequential loop."""
    sys.path.insert(0, str(EXP / 'fixed-map-bindings-127'))
    import install
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    if install.apply_pascal.__code__ is apply_pascal_hook.__code__:
        return
    PREFETCH.update(workers=workers, original=install.apply_pascal, backend=fixed_image_cached.backend)
    sys.modules['_checkpoint_speed_build'] = sys.modules[__name__]
    install.apply_pascal = type(apply_pascal_hook)(apply_pascal_hook.__code__, install.__dict__, 'apply_pascal')


def main():
    args = sys.argv[1:]
    cache = Path(args[args.index('--cache') + 1]) if '--cache' in args else ROOT / '.local/cache310'
    workers = int(args[args.index('--workers') + 1]) if '--workers' in args else 4
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    off = set(os.environ.get('CHECKPOINT_SPEED_OFF', '').split(','))
    if 'memo' not in off:
        patch_files(fixed_image_cached.backend.inputs)
        patch_source_reads()
    if 'map' not in off:
        patch_map_index(cache.resolve().parent / (cache.name + '-derived'))
    if 'prefetch' not in off:
        patch_prefetch(workers)
    sys.argv = [str(PROFILE), *args]
    try:
        runpy.run_path(str(PROFILE), run_name='__main__')
    finally:
        print('checkpoint_speed', VERSION, STATS, flush=True)


if __name__ == '__main__':
    main()
