"""Faster canonical baseline: the unchanged profile_baseline.py with three in-process accelerations.

    python decomp/experiments/checkpoint-speed-20261124/build_speed.py --cache PATH --workers 4 --nonce N

1. Content memo. The input readers hash the same files thousands of times per build
   (cache54 `inputs.files`, the route's `SourceReads`, the compiler inventory built on both). A file's
   SHA-256, and the include directives parsed from it, are reused within this one process while the
   file's identity (path, size, mtime_ns, ctime_ns) is unchanged; any change makes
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
PROFILE = EXP / 'recovery-iteration-149-20261127/profile_baseline.py'
VERSION = 'checkpoint-speed-build-v3'
STATS = dict(memo_hits=0, memo_misses=0, map_hits=0, map_misses=0, prefetched=0, prefetch_failed=0)


REPARSE = 0x400  # FILE_ATTRIBUTE_REPARSE_POINT: symlinks and junctions


def identity(path, st=None):
    # size, modification and creation/change time: os.scandir's cached stat reports no inode on Windows
    st = os.stat(path) if st is None else st
    return (st.st_size, st.st_mtime_ns, st.st_ctime_ns)


def linked(entry):
    if entry.is_symlink():
        return True
    st = entry.stat(follow_symlinks=False)
    return bool(getattr(st, 'st_file_attributes', 0) & REPARSE)


def scan(folder, ignore, unsupported, dir_message='Linked input directory', file_message='Symlink input: '):
    """os.walk order and checks with os.scandir: entry attributes come with the listing on Windows,
    so each file costs no extra system call. Yields (path, stat) for files."""
    with os.scandir(folder) as it:
        entries = sorted(it, key=lambda e: e.name)
    dirs = [e for e in entries if e.is_dir(follow_symlinks=False) and e.name not in ignore]
    for e in dirs:
        if linked(e):
            raise unsupported(dir_message)
    for e in entries:
        if e.is_dir(follow_symlinks=False):
            continue
        if linked(e):
            raise unsupported(file_message + str(Path(folder) / e.name))
        yield Path(e.path), e.stat(follow_symlinks=False)
    for e in dirs:
        yield from scan(e.path, ignore, unsupported, dir_message, file_message)


class ContentMemo:
    """SHA-256 (and parsed directives) per file, valid while its identity is unchanged."""
    def __init__(self):
        self.entries = {}
        self.lock = threading.Lock()

    def digest(self, path, sha, st=None):
        key = str(path)
        ident = identity(path, st)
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
        for path, st in scan(root, set(ignore), inputs.Unsupported):
            result[path.relative_to(root).as_posix()] = MEMO.digest(path, inputs.SHA, st)[0]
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
        for path, st in scan(folder, input_reads.IGNORED, self.inputs.Unsupported):
            yield path, st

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
            for path, st in walk(self, folder):
                digest, raw = MEMO.digest(path, self.inputs.SHA, st)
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


def patch_resolve():
    """Path.resolve memo for existing paths. The build resolves the same project paths about 980,000
    times (fixed_image.inside, cache54 inputs.resolve), each a Windows final-path query. Only non-strict
    calls are cached, keyed by the path text (and the working directory for a relative path), and only
    when the resolved path exists: Windows returns the on-disk letter case, which can differ from the
    spelling of a path that does not exist yet."""
    import pathlib
    original = pathlib.Path.resolve
    if getattr(original, 'checkpoint_speed', None) == VERSION:
        return
    memo = {}
    lock = threading.Lock()

    def resolve(self, strict=False):
        if strict:
            return original(self, strict)
        text = str(self)
        key = text if self.is_absolute() else (os.getcwd(), text)
        hit = memo.get(key)
        if hit is not None:
            STATS['resolve_hits'] = STATS.get('resolve_hits', 0) + 1
            return hit
        value = original(self, strict)
        if os.path.exists(value):
            with lock:
                memo[key] = value
        return value
    resolve.checkpoint_speed = VERSION
    pathlib.Path.resolve = resolve


def patch_load_pe():
    """address_link.load_pe memo for immutable image bytes, keyed by their SHA-256 (409 full PE parses
    with relocations per build). Mutable buffers are parsed fresh."""
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import address_link
    original = address_link.load_pe
    if getattr(original, 'checkpoint_speed', None) == VERSION:
        return
    memo = {}

    def load_pe(data):
        if not isinstance(data, bytes):
            return original(data)
        key = hashlib.sha256(data).digest()
        hit = memo.get(key)
        if hit is None:
            hit = memo[key] = original(data)
        else:
            STATS['pe_hits'] = STATS.get('pe_hits', 0) + 1
        return hit
    load_pe.checkpoint_speed = VERSION
    address_link.load_pe = load_pe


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
    import types
    # explicit, not sys.modules[__name__]: under cProfile or runpy __main__ is another module
    sys.modules['_checkpoint_speed_build'] = types.SimpleNamespace(prefetching_apply=prefetching_apply)
    install.apply_pascal = type(apply_pascal_hook)(apply_pascal_hook.__code__, install.__dict__, 'apply_pascal')


def main():
    args = sys.argv[1:]
    cache = Path(args[args.index('--cache') + 1]) if '--cache' in args else ROOT / '.local/cache310'
    workers = int(args[args.index('--workers') + 1]) if '--workers' in args else 4
    # The MAP index missed all 519 entries on every run (its key is not stable across builds); off.
    off = set(os.environ.get('CHECKPOINT_SPEED_OFF', 'map').split(','))
    # before any builder module imports load_pe or resolves a path
    if 'resolve' not in off:
        patch_resolve()
    if 'pe' not in off:
        patch_load_pe()
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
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
