"""Guarded physical inventory v12: zero-disk-cache multi-process fast inventory.

    python decomp/experiments/source-inventory-v12-20261214/inventory.py --output DIR [--raw-ledger] [--workers N] [--profile]

Executes inventory v10 (SHA-256 pinned, unchanged) with zero weakened checks and zero disk cache:
1. Flat O(N) prefix-indexed storage_adapters() replacing the 409-deep nested composed() closure recursion in
   decomp/experiments/native-index-audit-20261116/physical/inventory.py (with exact adapter.historic_reader() and
   adapter.retain() support).
2. Streaming per-layer manifest splice/hash for project_manifest.encode() / canonical() inside
   pre_revision_files() and pre_absorption_files() (LRU-1 materialized project.json via _AnnotatedBytes).
3. In-process Path.read_bytes + hashlib.sha256 (by immutable bytes identity) + verified read-only JSON sharing
   for project.json and project-manifest/layers/*.json (with post-run on-disk re-hash and mutation checks;
   mutable JSONs like recovery/accepted.json are never zero-copy shared).
4. True multi-process parallelism (ProcessPoolExecutor, 8 independent GILs) for all current-view adapters and
   non-manifest-overridden adapters (including all 59 class-metadata-witness-* DCC32 adapters), overlapped with
   sequential execution of pre-revision manifest adapters in the main process, with deterministic sequential
   result assembly and strict safety fallback if any offloaded adapter requests a view-overridden manifest path.
5. Boundary-event CSV emission (exact byte-for-byte identical physical-ranges.csv and owners.json vs v10).
"""
import argparse
from array import array
from collections import Counter
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
import contextlib
import csv
import hashlib
import importlib.util
import io
import json
import marshal
import os
from pathlib import Path
import re
import sys
import tempfile
import threading
import time
import types
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
V10 = 'decomp/experiments/source-inventory-v10-20261208/inventory.py'
V10_SHA256 = '9a55deb7ad1c51a673e6c3e1952e019ad081cfbb84ed24be8b59e1aefd324dab'
REPORT_V12 = 'source-inventory-v12.json'

_ORIG_SHA256 = hashlib.sha256
_ORIG_JSON_LOADS = json.loads
_ORIG_PATH_READ_BYTES = Path.read_bytes


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load_pinned(path, digest, name):
    """The module at `path` executed from its verified bytes (refused unless SHA-256 `digest`)."""
    data = _ORIG_PATH_READ_BYTES(ROOT / path)
    require(_ORIG_SHA256(data).hexdigest() == digest, 'Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


_STARTSWITH_COND_RE = re.compile(
    r"^any\(row\['source'\]\.startswith\('([^']+)'\) for row in manifest\['chunks'\]\)$"
)


def parse_peel_specs(inv_text):
    """Extract ordered (var_name, exp_name, prefix_or_None, top_dir_or_None, cond_code) from storage_adapters()."""
    start = inv_text.index('def storage_adapters(manifest, read):')
    end = inv_text.index('    extension = None', start)
    body = inv_text[start:end]
    pat = re.compile(
        r"^    (\w+)\s*=\s*'([a-z0-9][a-z0-9-]*-2026\d{4})'\s*\n"
        r"    if ([^\n]+):\s*\n"
        r"        adapter = load_storage_adapter\(\1, read\)\s*\n"
        r"        prior = adapter\.prior_manifest\(read, manifest\)",
        re.M,
    )
    specs = []
    for m in pat.finditer(body):
        var_name, exp_name, cond_expr = m.group(1), m.group(2), m.group(3)
        sm = _STARTSWITH_COND_RE.match(cond_expr.strip())
        if sm:
            prefix = sm.group(1)
            top_dir = prefix.split('/', 1)[0] + '/' if '/' in prefix else None
            specs.append((var_name, exp_name, prefix, top_dir, None))
        else:
            code = compile(cond_expr, f'<storage_adapter:{exp_name}>', 'eval')
            specs.append((var_name, exp_name, None, None, code))
    all_loads = re.findall(r'load_storage_adapter\(\s*(\w+)\s*,', body)
    require(len(specs) == len(all_loads),
            f'storage_adapters() parse mismatch: parsed {len(specs)} vs {len(all_loads)} loads')
    return specs


class _CachedSha256:
    """Drop-in hashlib.sha256 handle for a strongly-pinned immutable bytes object whose digest is already computed."""
    __slots__ = ('_raw', '_digest', '_hex', '_real')
    digest_size = 32
    block_size = 64
    name = 'sha256'

    def __init__(self, raw, digest_bytes, hex_str):
        self._raw = raw
        self._digest = digest_bytes
        self._hex = hex_str
        self._real = None

    def digest(self):
        return self._digest if self._real is None else self._real.digest()

    def hexdigest(self):
        return self._hex if self._real is None else self._real.hexdigest()

    def update(self, data):
        if self._real is None:
            self._real = _ORIG_SHA256(self._raw)
        self._real.update(data)

    def copy(self):
        return _ORIG_SHA256(self._raw) if self._real is None else self._real.copy()


class _AnnotatedBytes(bytes):
    """Immutable bytes subclass carrying cached SHA-256 and optional read-only parsed JSON (zero id() race)."""

    def __new__(cls, data: bytes, sha32: bytes = None, hex64: str = None, parsed=None):
        obj = super().__new__(cls, data)
        obj._sha32 = sha32
        obj._hex64 = hex64
        obj._parsed = parsed
        return obj


class InProcessSharing:
    """In-process sharing for repo reads, SHA-256 of pinned bytes, and verified read-only manifest JSONs."""

    _READONLY_JSON_SUFFIXES = (
        'project-manifest.json',
        'project-manifest\\base.json',
        'project-manifest/base.json',
        'project.json',
    )

    def __init__(self, root: Path, excluded=()):
        norm = lambda p: os.path.join(os.path.normcase(os.path.abspath(p)), '')
        self.root_prefix = norm(root)
        self.excluded_prefixes = tuple(norm(x) for x in excluded)
        self.lock = threading.RLock()
        self.files: dict[str, tuple[bytes, bytes, str, Path]] = {}
        self.sha_by_id: dict[int, tuple[bytes, str]] = {}
        self.cacheable_json_ids: set[int] = set()
        self.json_by_id: dict[int, object] = {}
        self.json_fingerprints: list[tuple[str, object, bytes]] = []
        self.stats = dict(
            path_reads=0, path_read_hits=0,
            sha_hits=0, sha_misses=0,
            json_hits=0, json_misses=0,
            verified_files=0, verified_jsons=0,
        )

    @classmethod
    def _is_readonly_json_path(cls, norm_key: str) -> bool:
        if not norm_key.endswith('.json'):
            return False
        if 'project-manifest\\layers\\' in norm_key or 'project-manifest/layers/' in norm_key:
            return True
        return norm_key.endswith(cls._READONLY_JSON_SUFFIXES)

    def register_readonly_json(self, raw_bytes: bytes, obj, label: str, track_marshal: bool = True):
        fp = _ORIG_SHA256(marshal.dumps(obj)).digest() if track_marshal else None
        with self.lock:
            bid = id(raw_bytes)
            self.cacheable_json_ids.add(bid)
            self.json_by_id[bid] = obj
            if fp is not None:
                self.json_fingerprints.append((label, obj, fp))

    def read_bytes(self, path_obj: Path) -> bytes:
        key = os.path.normcase(os.path.abspath(path_obj))
        if not key.startswith(self.root_prefix) or any(key.startswith(x) for x in self.excluded_prefixes):
            return _ORIG_PATH_READ_BYTES(path_obj)
        hit = self.files.get(key)
        if hit is not None:
            self.stats['path_reads'] += 1
            self.stats['path_read_hits'] += 1
            return hit[0]
        data = _ORIG_PATH_READ_BYTES(path_obj)
        raw32 = _ORIG_SHA256(data).digest()
        hex64 = raw32.hex()
        is_ro_json = self._is_readonly_json_path(key)
        with self.lock:
            self.stats['path_reads'] += 1
            existing = self.files.get(key)
            if existing is not None:
                self.stats['path_read_hits'] += 1
                return existing[0]
            self.files[key] = (data, raw32, hex64, path_obj)
            bid = id(data)
            self.sha_by_id[bid] = (raw32, hex64)
            if is_ro_json:
                self.cacheable_json_ids.add(bid)
            return data

    def sha256(self, data=b'', *, usedforsecurity=True):
        if isinstance(data, _AnnotatedBytes) and data._sha32 is not None:
            self.stats['sha_hits'] += 1
            return _CachedSha256(data, data._sha32, data._hex64)
        if type(data) is bytes:
            hit = self.sha_by_id.get(id(data))
            if hit is not None:
                self.stats['sha_hits'] += 1
                return _CachedSha256(data, hit[0], hit[1])
            self.stats['sha_misses'] += 1
        return _ORIG_SHA256(data, usedforsecurity=usedforsecurity)

    def json_loads(self, s, *args, **kwargs):
        if not args and not kwargs:
            if isinstance(s, _AnnotatedBytes) and s._parsed is not None:
                self.stats['json_hits'] += 1
                return s._parsed
            if type(s) is bytes:
                bid = id(s)
                hit = self.json_by_id.get(bid)
                if hit is not None:
                    self.stats['json_hits'] += 1
                    return hit
                if bid in self.cacheable_json_ids:
                    val = _ORIG_JSON_LOADS(s)
                    track = not (isinstance(val, dict) and 'pascal_layers' in val and 'original_size' in val)
                    fp = _ORIG_SHA256(marshal.dumps(val)).digest() if track else None
                    with self.lock:
                        self.stats['json_misses'] += 1
                        existing = self.json_by_id.get(bid)
                        if existing is not None:
                            return existing
                        self.json_by_id[bid] = val
                        if fp is not None:
                            self.json_fingerprints.append((f'json_{len(s)}', val, fp))
                    return val
        return _ORIG_JSON_LOADS(s, *args, **kwargs)

    @contextlib.contextmanager
    def installed(self):
        rb = self.read_bytes
        Path.read_bytes = lambda path_obj: rb(path_obj)
        hashlib.sha256 = self.sha256
        json.loads = self.json_loads
        try:
            yield
        finally:
            Path.read_bytes = _ORIG_PATH_READ_BYTES
            hashlib.sha256 = _ORIG_SHA256
            json.loads = _ORIG_JSON_LOADS

    def verify(self, workers: int = 8):
        """Re-read every shared repository file from disk and verify every shared JSON stayed unmutated."""
        items = list(self.files.values())

        def check_one(item):
            _, expected_digest, _, path_obj = item
            now = _ORIG_PATH_READ_BYTES(path_obj)
            if _ORIG_SHA256(now).digest() != expected_digest:
                raise ValueError('A shared input changed during the inventory: ' + str(path_obj))

        if workers > 1 and len(items) > 32:
            with ThreadPoolExecutor(max_workers=workers) as ex:
                for _ in ex.map(check_one, items):
                    pass
        else:
            for it in items:
                check_one(it)
        self.stats['verified_files'] = len(items)

        def check_json(item):
            label, obj, expected_fp = item
            now_fp = _ORIG_SHA256(marshal.dumps(obj)).digest()
            require(now_fp == expected_fp, 'Shared read-only JSON object was mutated: ' + label)

        if workers > 1 and len(self.json_fingerprints) > 16:
            with ThreadPoolExecutor(max_workers=workers) as ex:
                for _ in ex.map(check_json, self.json_fingerprints):
                    pass
        else:
            for item in self.json_fingerprints:
                check_json(item)
        self.stats['verified_jsons'] = len(self.json_fingerprints)


class StreamingManifestEncoder:
    """Byte-for-byte exact encoder/hasher for project.json dicts using per-layer in-memory caching."""

    def __init__(self, orig_encode, orig_canonical):
        self.orig_encode = orig_encode
        self.orig_canonical = orig_canonical
        self._canon_layer: dict[int, bytes] = {}
        self._indent_layer: dict[int, bytes] = {}
        self._pinned_layers: list[dict] = []
        self._last_mat_key = None
        self._last_mat_bytes: bytes | None = None
        self.stats = {'canon_layer_hits': 0, 'canon_layer_misses': 0,
                      'indent_layer_hits': 0, 'indent_layer_misses': 0,
                      'stream_hashes': 0, 'splice_encodes': 0}

    @staticmethod
    def is_manifest(value):
        return isinstance(value, dict) and 'pascal_layers' in value and isinstance(value['pascal_layers'], list) and len(value['pascal_layers']) >= 50

    def _get_canon_layer(self, layer: dict) -> bytes:
        lid = id(layer)
        cached = self._canon_layer.get(lid)
        if cached is not None:
            self.stats['canon_layer_hits'] += 1
            return cached
        raw = self.orig_canonical(layer)
        self.stats['canon_layer_misses'] += 1
        self._pinned_layers.append(layer)
        self._canon_layer[lid] = raw
        return raw

    def _get_indent_layer(self, layer: dict) -> bytes:
        lid = id(layer)
        cached = self._indent_layer.get(lid)
        if cached is not None:
            self.stats['indent_layer_hits'] += 1
            return cached
        raw = json.dumps(layer, ensure_ascii=True, sort_keys=True, indent=2, allow_nan=False)
        indented = ('    ' + raw.replace('\n', '\n    ')).encode('utf-8')
        self.stats['indent_layer_misses'] += 1
        self._pinned_layers.append(layer)
        self._indent_layer[lid] = indented
        return indented

    def sha_canonical(self, value: dict) -> str:
        if not self.is_manifest(value):
            return _ORIG_SHA256(self.orig_canonical(value)).hexdigest()
        self.stats['stream_hashes'] += 1
        h = _ORIG_SHA256()
        h.update(b'{')
        keys = sorted(value.keys())
        for idx, k in enumerate(keys):
            if idx:
                h.update(b',')
            h.update(self.orig_canonical(k))
            h.update(b':')
            if k == 'pascal_layers':
                h.update(b'[')
                layers = value['pascal_layers']
                for j, layer in enumerate(layers):
                    if j:
                        h.update(b',')
                    h.update(self._get_canon_layer(layer))
                h.update(b']')
            else:
                h.update(self.orig_canonical(value[k]))
        h.update(b'}')
        return h.hexdigest()

    def encode_manifest(self, value: dict) -> bytes:
        if not self.is_manifest(value):
            return self.orig_encode(value)
        self.stats['splice_encodes'] += 1
        parts = [b'{\n']
        keys = sorted(value.keys())
        last_idx = len(keys) - 1
        for idx, k in enumerate(keys):
            comma = b',\n' if idx < last_idx else b'\n'
            key_prefix = f'  {json.dumps(k, ensure_ascii=True)}: '.encode('utf-8')
            parts.append(key_prefix)
            if k == 'pascal_layers':
                layers = value['pascal_layers']
                if not layers:
                    parts.append(b'[]')
                else:
                    parts.append(b'[\n')
                    last_l = len(layers) - 1
                    for j, layer in enumerate(layers):
                        parts.append(self._get_indent_layer(layer))
                        parts.append(b',\n' if j < last_l else b'\n')
                    parts.append(b'  ]')
                parts.append(comma)
            else:
                raw = json.dumps(value[k], ensure_ascii=True, sort_keys=True, indent=2, allow_nan=False)
                indented = raw.replace('\n', '\n  ').encode('utf-8')
                parts.append(indented)
                parts.append(comma)
        parts.append(b'}\n')
        return b''.join(parts)

    def verify_exact_parity(self):
        sample = {
            'chunks': [{'a': 1, 'b': 'x'}],
            'original_size': 123,
            'pascal_layers': [{'module': f'm{i}', 'functions': [{'va': i, 'name': 'f'}]} for i in range(60)],
            'z_tail': {'nested': [1, 2, 3]},
        }
        require(self.encode_manifest(sample) == self.orig_encode(sample), 'Splice encode parity self-test failed')
        require(self.sha_canonical(sample) == _ORIG_SHA256(self.orig_canonical(sample)).hexdigest(),
                'Streaming canonical SHA parity self-test failed')
        self._canon_layer.clear()
        self._indent_layer.clear()
        self._pinned_layers.clear()

    def make_materialized_thunk(self, expanded: dict):
        key = (id(expanded['pascal_layers']), tuple(id(l) for l in expanded['pascal_layers']), id(expanded['chunks']))

        def materialized():
            if self._last_mat_key == key and self._last_mat_bytes is not None:
                return self._last_mat_bytes
            raw = self.encode_manifest(expanded)
            raw32 = _ORIG_SHA256(raw).digest()
            hex64 = raw32.hex()
            annotated = _AnnotatedBytes(raw, raw32, hex64, expanded)
            self._last_mat_key = key
            self._last_mat_bytes = annotated
            return annotated

        return materialized


# ---- Multi-process worker state (Windows spawn-safe, independent GIL per process!) ----

_W_ROOT: Path = None
_W_BLOB: bytes = None
_W_BASE_CHUNKS: list = None
_W_MANIFEST_SHELL: dict = None
_W_FULL_MANIFEST: dict = None
_W_SHARING: InProcessSharing = None
_W_SERVED_ACCEPTED: bytes = None
_W_SERVED_TARGET: str = None


class _WorkerNeedsMainView(Exception):
    """Raised if an offloaded adapter unexpectedly requests a view-overridden manifest file."""


class _LazyManifest(dict):
    """Manifest dict carrying step chunks + lightweight metadata; loads full pascal_layers only on demand."""

    def __init__(self, shell: dict, chunks: list, forbid_manifest_layers: bool):
        super().__init__(shell)
        self['chunks'] = chunks
        self._forbid = forbid_manifest_layers

    def __getitem__(self, key):
        if key == 'pascal_layers' and 'pascal_layers' not in self:
            if self._forbid:
                raise _WorkerNeedsMainView('pascal_layers')
            global _W_FULL_MANIFEST
            if _W_FULL_MANIFEST is None:
                _W_FULL_MANIFEST = _ORIG_JSON_LOADS((_W_ROOT / 'decomp/recovered/project.json').read_bytes())
            self['pascal_layers'] = _W_FULL_MANIFEST['pascal_layers']
        return super().__getitem__(key)

    def get(self, key, default=None):
        if key == 'pascal_layers' and 'pascal_layers' not in self:
            return self['pascal_layers']
        return super().get(key, default)


def _worker_init(root_str: str, manifest_shell: dict, base_chunks: list, served_accepted: bytes):
    global _W_ROOT, _W_BLOB, _W_BASE_CHUNKS, _W_MANIFEST_SHELL, _W_SHARING, _W_SERVED_ACCEPTED, _W_SERVED_TARGET
    _W_ROOT = Path(root_str)
    _W_MANIFEST_SHELL = manifest_shell
    _W_BASE_CHUNKS = base_chunks
    _W_SERVED_ACCEPTED = served_accepted
    _W_SERVED_TARGET = os.path.normcase(os.path.abspath(_W_ROOT / 'recovery/accepted.json'))
    _W_SHARING = InProcessSharing(_W_ROOT, excluded=(_W_ROOT / '.local',))
    # Install worker-local read/SHA/JSON sharing + served('recovery/accepted.json') override
    rb = _W_SHARING.read_bytes

    def worker_path_read_bytes(path_obj):
        if _W_SERVED_ACCEPTED is not None and os.path.normcase(os.path.abspath(path_obj)) == _W_SERVED_TARGET:
            return _W_SERVED_ACCEPTED
        return rb(path_obj)

    Path.read_bytes = worker_path_read_bytes
    hashlib.sha256 = _W_SHARING.sha256
    json.loads = _W_SHARING.json_loads
    _W_BLOB = (_W_ROOT / 'decomp/game/cossacks.exe').read_bytes()


def _reconstruct_chunks(base_chunks: list, target_len: int, patches: list) -> list:
    out = list(base_chunks[:target_len])
    if len(out) < target_len:
        out.extend([None] * (target_len - len(out)))
    for idx, row in patches:
        out[idx] = row
    return out


def _diff_chunks(base_chunks: list, step_chunks: list):
    n = len(step_chunks)
    m = len(base_chunks)
    patches = []
    for i, row in enumerate(step_chunks):
        if i >= m or base_chunks[i] != row:
            patches.append((i, row))
    return n, patches


def _worker_run_adapter(task):
    exp_name, chunk_len, chunk_patches, forbid_manifest_paths = task
    t0 = time.perf_counter()
    recorded_inputs = {}
    local_cache = {}

    def w_read(path):
        if forbid_manifest_paths and (
            path == 'decomp/recovered/project.json'
            or path == 'decomp/recovered/project-manifest.json'
            or path.startswith('decomp/recovered/project-manifest/')
        ):
            raise _WorkerNeedsMainView(path)
        hit = local_cache.get(path)
        if hit is not None:
            return hit
        data = (_W_ROOT / path).read_bytes()
        recorded_inputs[path] = hashlib.sha256(data).hexdigest()
        local_cache[path] = data
        return data

    try:
        adapter_rel = f'decomp/experiments/{exp_name}/physical.py'
        w_read(adapter_rel)
        spec = importlib.util.spec_from_file_location('_w_ad_' + exp_name.replace('-', '_'), _W_ROOT / adapter_rel)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        step_chunks = _reconstruct_chunks(_W_BASE_CHUNKS, chunk_len, chunk_patches)
        cur_manifest = _LazyManifest(_W_MANIFEST_SHELL, step_chunks, forbid_manifest_layers=forbid_manifest_paths)
        items = list(mod.owners(w_read, cur_manifest, _W_BLOB))
        return (True, exp_name, items, recorded_inputs, time.perf_counter() - t0)
    except _WorkerNeedsMainView as fallback:
        return (False, exp_name, str(fallback), {}, time.perf_counter() - t0)


def install_fast_inventory(v10, sharing: InProcessSharing, workers: int, profile: bool = False):
    """Install flat O(N) peel, streaming manifest splice/hash, multi-process parallel adapters, and boundary CSV."""
    if str(ROOT / 'tools') not in sys.path:
        sys.path.insert(0, str(ROOT / 'tools'))
    import project_manifest as storage
    import recovery_source_revision_history as rev_v1

    timings = {'workers': workers}
    encoder = StreamingManifestEncoder(storage.encode, storage.canonical)
    encoder.verify_exact_parity()
    views_holder = []

    def fast_pre_revision_files(read, manifest, record, first=0):
        layers, origins = rev_v1._undo(manifest, record, first)
        prefix = 'decomp/recovered/'
        index_bytes = read(prefix + storage.INDEX)
        index = storage.parse(index_bytes)
        require(len(index['pascal_layers']) == len(manifest['pascal_layers']), 'Manifest bundle and project.json differ')
        files, refs = {}, []
        for view, origin in zip(layers, origins):
            ref = index['pascal_layers'][origin]
            if view is manifest['pascal_layers'][origin]:
                refs.append(ref)
                continue
            raw = read(prefix + ref['path'])
            require(rev_v1.sha(raw) == ref['sha256'], 'Manifest part hash mismatch: ' + ref['path'])
            stored = storage.parse(raw)
            plain = lambda layer: {k: v for k, v in layer.items() if k not in (*storage.SHARED, 'functions', rev_v1.revision.FIELD)}
            require(plain(stored) == plain(manifest['pascal_layers'][origin]) == plain(view)
                    and stored['functions'] == manifest['pascal_layers'][origin]['functions'],
                    'Manifest bundle and project.json differ at ' + ref['path'])
            stored = {k: v for k, v in stored.items() if k != rev_v1.revision.FIELD or k in view}
            part_obj = dict(stored, functions=view['functions'])
            raw_part = storage.encode(part_obj)
            raw32 = _ORIG_SHA256(raw_part).digest()
            hex64 = raw32.hex()
            files[prefix + ref['path']] = _AnnotatedBytes(raw_part, raw32, hex64, part_obj)
            refs.append({'path': ref['path'], 'sha256': hex64})
        expanded = dict(manifest, pascal_layers=layers)
        bundle_cache = {}

        def bundle():
            if 'index' not in bundle_cache:
                b_obj = dict(index, pascal_layers=refs, expanded_sha256=encoder.sha_canonical(expanded))
                b_raw = storage.encode(b_obj)
                b32 = _ORIG_SHA256(b_raw).digest()
                bundle_cache['index'] = _AnnotatedBytes(b_raw, b32, b32.hex(), b_obj)
            return bundle_cache['index']

        files[prefix + storage.INDEX] = bundle
        files[prefix + storage.LEGACY] = encoder.make_materialized_thunk(expanded)
        return files

    def make_fast_pre_absorption_files(v5a):
        def fast_pre_absorption_files(read, manifest, start):
            layers, origins = v5a.undo(manifest, start)
            index = storage.parse(read(v5a.PREFIX + storage.INDEX))
            require(len(index['pascal_layers']) == len(manifest['pascal_layers']), 'Manifest bundle and project.json differ')
            files, refs = {}, []
            for view, origin in zip(layers, origins):
                ref = index['pascal_layers'][origin]
                current = manifest['pascal_layers'][origin]
                if view is current:
                    refs.append(ref)
                    continue
                raw = read(v5a.PREFIX + ref['path'])
                require(v5a.sha(raw) == ref['sha256'], 'Manifest part hash mismatch: ' + ref['path'])
                stored = storage.parse(raw)
                plain = lambda layer: {k: v for k, v in layer.items() if k not in (*storage.SHARED, 'functions', v5a.FIELD)}
                require(plain(stored) == plain(current) == plain(view) and stored['functions'] == current['functions'],
                        'Manifest bundle and project.json differ at ' + ref['path'])
                stored = {k: v for k, v in stored.items() if k != v5a.FIELD or k in view}
                part_obj = dict(stored, functions=view['functions'])
                raw_part = storage.encode(part_obj)
                raw32 = _ORIG_SHA256(raw_part).digest()
                hex64 = raw32.hex()
                files[v5a.PREFIX + ref['path']] = _AnnotatedBytes(raw_part, raw32, hex64, part_obj)
                refs.append({'path': ref['path'], 'sha256': hex64})
            expanded = dict(manifest, pascal_layers=layers)
            bundle_cache = {}

            def bundle():
                if 'index' not in bundle_cache:
                    b_obj = dict(index, pascal_layers=refs, expanded_sha256=encoder.sha_canonical(expanded))
                    b_raw = storage.encode(b_obj)
                    b32 = _ORIG_SHA256(b_raw).digest()
                    bundle_cache['index'] = _AnnotatedBytes(b_raw, b32, b32.hex(), b_obj)
                return bundle_cache['index']

            files[v5a.PREFIX + storage.INDEX] = bundle
            files[v5a.PREFIX + storage.LEGACY] = encoder.make_materialized_thunk(expanded)
            return layers, files
        return fast_pre_absorption_files

    def patch_frozen_module(module, views_obj):
        inv_text = (ROOT / 'decomp/experiments/native-index-audit-20261116/physical/inventory.py').read_text(encoding='utf-8')
        peel_specs = parse_peel_specs(inv_text)
        orig_tail_storage = module._storage_adapters

        def fast_storage_adapters(manifest, read):
            t_peel0 = time.perf_counter()
            root_chunks = manifest['chunks']
            cur = manifest
            cur_read = read
            peeled_stack = []
            retainers = []
            n = len(peel_specs)

            def index_chunks(m):
                srcs = [row['source'] for row in m['chunks']]
                dirs = {s.split('/', 1)[0] + '/' for s in srcs if '/' in s}
                return srcs, dirs

            chunk_sources, top_dirs = index_chunks(cur)
            idx = 0
            while idx < n:
                var_name, exp_name, prefix, top_dir, cond_code = peel_specs[idx]
                if prefix is not None:
                    matched = (top_dir is None or top_dir in top_dirs) and any(s.startswith(prefix) for s in chunk_sources)
                else:
                    matched = bool(eval(cond_code, {'__builtins__': {'any': any}, 'manifest': cur, var_name: exp_name}))
                if matched:
                    adapter = module.load_storage_adapter(exp_name, cur_read)
                    prior = adapter.prior_manifest(cur_read, cur)
                    peeled_stack.append((exp_name, adapter, cur['chunks'], cur_read, list(retainers)))
                    if hasattr(adapter, 'retain'):
                        retainers.append((adapter, cur_read))
                    if hasattr(adapter, 'historic_reader'):
                        cur_read = adapter.historic_reader(cur_read)
                    cur = prior
                    chunk_sources, top_dirs = index_chunks(cur)
                    idx = 0
                    continue
                idx += 1

            base_chunks = cur['chunks']
            base_read = cur_read
            base_retainers = list(retainers)
            extension = None
            if any(row['source'].startswith('asm/class_reflection_') for row in base_chunks) and (
                    b'from zlib104_source_install import mixed_main' in base_read('decomp/decomp.py')):
                path = 'decomp/experiments/delphi-wave2-checkpoint-20261124/mixed_extension.py'
                base_read(path)
                spec = importlib.util.spec_from_file_location('_source_storage_zlib_transition', ROOT / path)
                extension = importlib.util.module_from_spec(spec)
                spec.loader.exec_module(extension)

            timings['peel_seconds'] = round(time.perf_counter() - t_peel0, 3)
            timings['peeled_adapters'] = len(peeled_stack)

            def apply_retainers(name, items, rets):
                for ret_adapter, ret_read in reversed(rets):
                    items = ret_adapter.retain(ret_read, name, items)
                return items

            for name, adapter in orig_tail_storage(cur, base_read):
                if extension is not None and name in extension.AFFECTED:
                    def base_historic(reader, current, blob, original=adapter.owners, bc=base_chunks,
                                      rc=root_chunks, br=base_read, rets=base_retainers, nm=name):
                        require(current['chunks'] is rc or current['chunks'] == rc, 'Different installed chunks')
                        return apply_retainers(nm, original(extension.historic_reader(br), dict(current, chunks=bc), blob), rets)
                    yield name, SimpleNamespace(owners=base_historic, _can_offload=False)
                else:
                    def base_bound(reader, current, blob, original=adapter.owners, bc=base_chunks,
                                   rc=root_chunks, br=base_read, rets=base_retainers, nm=name):
                        require(current['chunks'] is rc or current['chunks'] == rc, 'Different installed chunks')
                        return apply_retainers(nm, original(br, dict(current, chunks=bc), blob), rets)
                    yield name, SimpleNamespace(owners=base_bound, _can_offload=False)

            while peeled_stack:
                exp_name, adapter, step_chunks, step_read, step_rets = peeled_stack.pop()
                def step_bound(reader, current, blob, original=adapter.owners, sc=step_chunks,
                               rc=root_chunks, sr=step_read, rets=step_rets, nm=exp_name):
                    require(current['chunks'] is rc or current['chunks'] == rc, 'Different installed chunks')
                    return apply_retainers(nm, original(sr, dict(current, chunks=sc), blob), rets)
                yield exp_name, SimpleNamespace(
                    owners=step_bound,
                    _can_offload=(step_read is read),
                    _step_chunks=step_chunks,
                    _step_read=step_read,
                    _step_rets=step_rets,
                    _apply_retainers=apply_retainers,
                )

        def fast_main():
            t_all0 = time.perf_counter()
            parser = argparse.ArgumentParser(description=module.__doc__)
            parser.add_argument('--output', type=Path, default=module.HERE / 'report')
            args = parser.parse_args()
            inputs = {}
            read_cache = {}
            read_stats = {'hits': 0, 'misses': 0}

            def read(path):
                if path == 'recovery/accepted.json':
                    data = (ROOT / path).read_bytes()
                    inputs[path] = hashlib.sha256(data).hexdigest()
                    return data
                cached = read_cache.get(path)
                if cached is not None:
                    read_stats['hits'] += 1
                    inputs[path] = cached[1]
                    return cached[0]
                read_stats['misses'] += 1
                data = (ROOT / path).read_bytes()
                digest = hashlib.sha256(data).hexdigest()
                read_cache[path] = (data, digest)
                inputs[path] = digest
                return data

            served_accepted_bytes = (ROOT / 'recovery/accepted.json').read_bytes()
            ledger = json.loads(read('recovery/accepted.json'))
            manifest_bytes = read('decomp/recovered/project.json')
            manifest = json.loads(manifest_bytes)
            sharing.register_readonly_json(manifest_bytes, manifest, 'project.json', track_marshal=False)
            manifest_sha_before = encoder.sha_canonical(manifest)

            index_bytes = read('decomp/reference/native_ranges.json')
            index = json.loads(index_bytes)

            blob = read('decomp/game/cossacks.exe')
            require(hashlib.sha256(blob).hexdigest() == ledger['binary_sha256'] == manifest['original_sha256'],
                    'Wrong reference binary')
            size = len(blob)
            require(size == manifest['original_size'], 'Wrong image size')

            t_prior0 = time.perf_counter()
            old_path = ROOT / 'decomp/experiments/exe-inventory-20261116/inventory.py'
            spec = importlib.util.spec_from_file_location('_prior_inventory', old_path)
            prior = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(prior)

            boundaries = {0, size}
            with tempfile.TemporaryDirectory(prefix='c3-full-inventory-') as temporary:
                temporary = Path(temporary)
                previous_argv = sys.argv
                try:
                    sys.argv = [str(old_path), '--output', str(temporary), '--ranges']
                    with contextlib.redirect_stdout(io.StringIO()):
                        prior.main()
                finally:
                    sys.argv = previous_argv
                base = json.loads((temporary / 'summary.json').read_bytes())
                inputs.update(base['input_sha256'])
                kind, system, confidence = bytearray(size), bytearray(size), bytearray(size)
                cursor = 0
                kinds_idx = {k: i for i, k in enumerate(prior.KINDS)}
                sys_idx = {k: i for i, k in enumerate(prior.SYSTEMS)}
                with (temporary / 'physical-ranges.csv').open(encoding='utf-8', newline='') as stream:
                    for row in csv.DictReader(stream):
                        lo, hi = int(row['file_start'], 16), int(row['file_end'], 16)
                        require(lo == cursor < hi <= size, 'Prior classifier gap/overlap')
                        kind[lo:hi] = bytes([kinds_idx[row['kind']]]) * (hi - lo)
                        system[lo:hi] = bytes([sys_idx[row['system']]]) * (hi - lo)
                        confidence[lo:hi] = bytes([int(row['attribution_tier'])]) * (hi - lo)
                        boundaries.add(lo)
                        boundaries.add(hi)
                        cursor = hi
                require(cursor == size, 'Prior classifier incomplete')
            timings['prior_classifier_seconds'] = round(time.perf_counter() - t_prior0, 3)

            sections = base['sections']
            section_ids = bytearray(size)
            for number, section in enumerate(sections, 1):
                lo, hi = section['raw_offset'], section['raw_offset'] + section['raw_size']
                section_ids[lo:hi] = bytes([number]) * (hi - lo)
                boundaries.add(lo)
                boundaries.add(hi)

            min_raw = min(s['raw_offset'] for s in sections if s['raw_size'])
            headers = manifest['image_base'], manifest['image_base'] + min_raw

            def offsets(lo, hi):
                require(lo < hi, 'Empty ownership interval')
                for section in sections:
                    if section['va'] <= lo < hi <= section['va'] + section['raw_size']:
                        return (section['raw_offset'] + lo - section['va'],
                                section['raw_offset'] + hi - section['va'])
                if headers[0] <= lo < hi <= headers[1]:
                    return lo - headers[0], hi - headers[0]
                raise ValueError(f'Ownership outside file-backed sections: {lo:08X}:{hi:08X}')

            t_code0 = time.perf_counter()
            origin, available = bytearray(size), bytearray(size)
            owner_ids = array('I', [0]) * size
            owners = [dict(kind='retained_original_or_unassigned')]
            for row in index['ranges'].values():
                for part in row['chunks']:
                    lo, hi = offsets(part['start'], part['end'])
                    require(not any(origin[lo:hi]), 'Overlapping historical index')
                    origin[lo:hi] = bytes([1]) * (hi - lo)
                    boundaries.add(lo)
                    boundaries.add(hi)
            for chunk in manifest['chunks']:
                for fallback in chunk['fallbacks']:
                    lo, hi = offsets(fallback['va'], fallback['va'] + fallback['size'])
                    require(all(value == 1 for value in origin[lo:hi]), 'Fallback outside indexed ASM')
                    origin[lo:hi] = bytes([2]) * (hi - lo)
                    boundaries.add(lo)
                    boundaries.add(hi)

            accepted = {row['va']: row for row in ledger['functions']}
            installed = {}
            for layer_number, layer in enumerate([manifest['pascal'], *manifest['pascal_layers']]):
                for row in layer['functions']:
                    va, length = row['va'], row['size']
                    lo, hi = offsets(va, va + length)
                    require(not any(owner_ids[lo:hi]), 'Overlapping installed function ownership')
                    require(_ORIG_SHA256(blob[lo:hi]).hexdigest() == row['baseline_sha256'], 'Installed native hash mismatch')
                    is_source = va in accepted
                    if is_source:
                        owned = accepted[va]['ranges']
                        require(sum(b - a for a, b in owned) == length and owned[0][0] == va
                                and owned[-1][1] == va + length, 'Installed/accepted extent disagreement')
                    installed[va] = row
                    owners.append(dict(kind='installed_pascal' if is_source else 'stock_dcu',
                                       va=va, size=length, module=layer.get('module', f'legacy-layer-{layer_number}'),
                                       name=row['name'], source_directory=layer.get('source_directory'),
                                       proof_sources=accepted[va]['proof_sources'] if is_source else [],
                                       baseline_sha256=row['baseline_sha256']))
                    owner_ids[lo:hi] = array('I', [len(owners) - 1]) * length
                    origin[lo:hi] = bytes([4 if is_source else 3]) * length
                    if is_source:
                        available[lo:hi] = bytes([1]) * length
                    boundaries.add(lo)
                    boundaries.add(hi)
            for va, row in accepted.items():
                if va in installed:
                    continue
                owners.append(dict(kind='proved_pascal_not_installed', va=va,
                                   ranges=row['ranges'], proof_sources=row['proof_sources']))
                for start, end in row['ranges']:
                    lo, hi = offsets(start, end)
                    require(not any(owner_ids[lo:hi]), 'Experimental source overlaps installed source')
                    owner_ids[lo:hi] = array('I', [len(owners) - 1]) * (hi - lo)
                    available[lo:hi] = bytes([2]) * (hi - lo)
                    boundaries.add(lo)
                    boundaries.add(hi)

            data = json.loads(read('decomp/recovered/source-data.json'))
            evidence = json.loads(read('decomp/experiments/source-data-79/proof.json'))
            emitted = evidence['emitted']
            source = f"decomp/recovered/{data['source_directory']}/{data['unit']}.pas"
            require(hashlib.sha256(read(source)).hexdigest() == emitted['source_sha256'], 'Source-data proof source changed')
            require(data['va'] == emitted['va'] and data['size'] == emitted['size'] == 4,
                    'Source-data proof extent changed')
            lo, hi = offsets(data['va'], data['va'] + data['size'])
            require(lo == data['file_offset'] and blob[lo:hi].hex() == emitted['emitted_bytes'],
                    'Source DATA does not match image')
            require(not any(owner_ids[lo:hi]) and not any(origin[lo:hi]), 'Source-data overlap')
            owners.append(dict(kind='source_owned_data', va=data['va'], size=4,
                               symbol=emitted['symbol'], source=source,
                               route='tools/recovery_data.py',
                               evidence='decomp/experiments/source-data-79/proof.json'))
            owner_ids[lo:hi] = array('I', [len(owners) - 1]) * 4
            origin[lo:hi], available[lo:hi] = bytes([5]) * 4, bytes([3]) * 4
            boundaries.add(lo)
            boundaries.add(hi)
            timings['code_and_index_seconds'] = round(time.perf_counter() - t_code0, 3)

            adapter_list = list(module.storage_adapters(manifest, read))
            t_ad0 = time.perf_counter()

            # Classify adapters: offload pure current-view + all CMW adapters to multi-process pool (independent GILs!),
            # while running pre-revision manifest adapters sequentially in the main process AT THE SAME TIME!
            manifest_shell = {k: v for k, v in manifest.items() if k not in ('chunks', 'pascal_layers')}
            base_chunks = manifest['chunks']
            offload_indices = []
            local_indices = []
            offload_tasks = {}

            _NON_MANIFEST_FAMILIES = (
                'class-metadata-witness-',
            )
            if workers > 1 and views_obj is not None:
                # Ensure views_obj metadata is loaded once so we know exactly which adapters have view overrides!
                views_obj.load(read, manifest)
                chron_set = {k for k, v in (getattr(views_obj, 'plan', {}) or {}).items() if v}
                rev_cut = {k for k, v in (getattr(views_obj, 'cut', {}) or {}).items() if v is not None}
                abs_cut = {k for k, v in (getattr(views_obj, 'absorption_cut', {}) or {}).items() if v is not None}
                has_view_override = chron_set | rev_cut | abs_cut
                for idx, (exp_name, ad) in enumerate(adapter_list):
                    if not getattr(ad, '_can_offload', False):
                        local_indices.append(idx)
                        continue
                    in_override = exp_name in has_view_override
                    if (not in_override) or exp_name.startswith(_NON_MANIFEST_FAMILIES):
                        # Register adapter in views_obj so v10 post-checks see every adapter identically!
                        views_obj.view(exp_name, ad._step_read, dict(manifest, chunks=ad._step_chunks))
                        clen, cpatches = _diff_chunks(base_chunks, ad._step_chunks)
                        offload_indices.append(idx)
                        offload_tasks[idx] = (exp_name, clen, cpatches, in_override)
                    else:
                        local_indices.append(idx)
            else:
                local_indices = list(range(len(adapter_list)))

            if profile:
                print(f"[v12-mp] peel={timings['peel_seconds']}s total={len(adapter_list)} "
                      f"offload={len(offload_indices)} (procs={workers}) local={len(local_indices)}",
                      file=sys.stderr, flush=True)

            results_by_idx = {}
            fallbacks = []

            if offload_indices:
                with ProcessPoolExecutor(
                    max_workers=workers,
                    initializer=_worker_init,
                    initargs=(str(ROOT), manifest_shell, base_chunks, served_accepted_bytes),
                ) as pool:
                    # Submit heaviest (CMW) adapters first for optimal load balancing!
                    sorted_offload = sorted(
                        offload_indices,
                        key=lambda i: (0 if adapter_list[i][0].startswith('class-metadata-witness-') else 1, -i),
                    )
                    fut_map = {pool.submit(_worker_run_adapter, offload_tasks[i]): i for i in sorted_offload}

                    # Overlap: run local pre-revision adapters sequentially in main process while workers run!
                    t_loc0 = time.perf_counter()
                    for k_loc, idx in enumerate(local_indices, 1):
                        exp_name, ad = adapter_list[idx]
                        ta = time.perf_counter()
                        items = list(ad.owners(read, manifest, blob))
                        dt = time.perf_counter() - ta
                        results_by_idx[idx] = (exp_name, items, dt)
                        if profile and (k_loc % 40 == 0 or dt >= 4.0 or k_loc == len(local_indices)):
                            print(f"[v12-local] {k_loc}/{len(local_indices)} wall={time.perf_counter()-t_ad0:.1f}s "
                                  f"{exp_name} dt={dt:.2f}s", file=sys.stderr, flush=True)
                    timings['local_adapters_seconds'] = round(time.perf_counter() - t_loc0, 3)

                    # Collect multi-process worker results
                    t_join0 = time.perf_counter()
                    for fut, idx in fut_map.items():
                        ok, exp_name, payload, rec_inputs, dt = fut.result()
                        if ok:
                            inputs.update(rec_inputs)
                            ad = adapter_list[idx][1]
                            items = ad._apply_retainers(exp_name, payload, ad._step_rets)
                            results_by_idx[idx] = (exp_name, items, dt)
                        else:
                            fallbacks.append((idx, exp_name, payload))
                    timings['worker_join_wait_seconds'] = round(time.perf_counter() - t_join0, 3)
            else:
                for idx in local_indices:
                    exp_name, ad = adapter_list[idx]
                    ta = time.perf_counter()
                    items = list(ad.owners(read, manifest, blob))
                    results_by_idx[idx] = (exp_name, items, time.perf_counter() - ta)

            # Safe fallback if any offloaded adapter unexpectedly requested a view-overridden manifest path
            for idx, exp_name, reason in fallbacks:
                _, ad = adapter_list[idx]
                ta = time.perf_counter()
                items = list(ad.owners(read, manifest, blob))
                results_by_idx[idx] = (exp_name, items, time.perf_counter() - ta)

            # Apply in exact deterministic sequential order 0..N-1 (bit-for-bit identical owners.json & CSV!)
            source_storage = {}
            slowest = []
            for idx in range(len(adapter_list)):
                experiment, items, dt = results_by_idx[idx]
                emitted_n = 0
                for item in items:
                    lo, hi = offsets(item['va'], item['va'] + item['size'])
                    require(lo == item['file_offset'] and not any(owner_ids[lo:hi])
                            and not any(origin[lo:hi]), 'Overlapping source-owned storage')
                    owners.append(item)
                    owner_ids[lo:hi] = array('I', [len(owners) - 1]) * (hi - lo)
                    origin[lo:hi], available[lo:hi] = bytes([5]) * (hi - lo), bytes([3]) * (hi - lo)
                    boundaries.add(lo)
                    boundaries.add(hi)
                    emitted_n += hi - lo
                source_storage[experiment] = emitted_n
                if dt >= 0.5:
                    slowest.append((round(dt, 3), experiment))

            require(encoder.sha_canonical(manifest) == manifest_sha_before,
                    'Shared project.json manifest dict was mutated during adapter execution')

            timings['adapters_wall_seconds'] = round(time.perf_counter() - t_ad0, 3)
            timings['offloaded_adapters'] = len(offload_indices)
            timings['offload_fallbacks'] = len(fallbacks)
            timings['local_adapters'] = len(local_indices)
            timings['read_cache'] = read_stats
            timings['sharing_stats'] = dict(sharing.stats)
            timings['encoder_stats'] = encoder.stats
            timings['slowest_adapters'] = sorted(slowest, reverse=True)[:15]
            mixed_data_bytes = sum(source_storage.values())

            t_csv0 = time.perf_counter()
            origins, availability = Counter(origin), Counter(available)
            require(sum(origins.values()) == sum(availability.values()) == size, 'Whole-image accounting mismatch')
            proved = availability[1] + availability[2]
            require(proved == ledger['source']['full_proved_bytes'], 'Full source union mismatch')
            require(sum(owner['kind'] == 'installed_pascal' for owner in owners) == len(set(installed) & set(accepted)),
                    'Installed body count mismatch')

            args.output.mkdir(parents=True, exist_ok=True)
            cross = Counter()
            count = 0
            sorted_bounds = sorted(boundaries)
            with (args.output / 'physical-ranges.csv').open('w', encoding='utf-8', newline='') as stream:
                writer = csv.writer(stream)
                writer.writerow(['file_start', 'file_end', 'bytes', 'va_start', 'section',
                                 'physical_kind', 'build_origin', 'source_availability',
                                 'system_hint', 'attribution_tier', 'owner_id'])
                run_start = 0
                run_end = sorted_bounds[1]
                run_state = (kind[0], system[0], confidence[0], origin[0], available[0], owner_ids[0], section_ids[0])
                for i in range(1, len(sorted_bounds) - 1):
                    b0 = sorted_bounds[i]
                    b1 = sorted_bounds[i + 1]
                    st = (kind[b0], system[b0], confidence[b0], origin[b0], available[b0], owner_ids[b0], section_ids[b0])
                    if st == run_state:
                        run_end = b1
                        continue
                    length = run_end - run_start
                    sec_id = run_state[6]
                    section = sections[sec_id - 1] if sec_id else None
                    va = section['va'] + run_start - section['raw_offset'] if section else None
                    writer.writerow([hex(run_start), hex(run_end), length, hex(va) if va is not None else '',
                                     section['name'] if section else 'headers_or_unmapped',
                                     prior.KINDS[run_state[0]], module.ORIGINS[run_state[3]], module.AVAILABILITY[run_state[4]],
                                     prior.SYSTEMS[run_state[1]], run_state[2], run_state[5]])
                    cross[(prior.KINDS[run_state[0]], module.ORIGINS[run_state[3]], module.AVAILABILITY[run_state[4]])] += length
                    count += 1
                    run_start, run_end, run_state = b0, b1, st
                length = run_end - run_start
                sec_id = run_state[6]
                section = sections[sec_id - 1] if sec_id else None
                va = section['va'] + run_start - section['raw_offset'] if section else None
                writer.writerow([hex(run_start), hex(run_end), length, hex(va) if va is not None else '',
                                 section['name'] if section else 'headers_or_unmapped',
                                 prior.KINDS[run_state[0]], module.ORIGINS[run_state[3]], module.AVAILABILITY[run_state[4]],
                                 prior.SYSTEMS[run_state[1]], run_state[2], run_state[5]])
                cross[(prior.KINDS[run_state[0]], module.ORIGINS[run_state[3]], module.AVAILABILITY[run_state[4]])] += length
                count += 1
            require(run_end == size and sum(cross.values()) == size, 'Output partition incomplete')
            timings['csv_and_dump_seconds'] = round(time.perf_counter() - t_csv0, 3)

            inv_path = Path(module.__file__).resolve().relative_to(ROOT).as_posix()
            inputs[inv_path] = hashlib.sha256(Path(module.__file__).read_bytes()).hexdigest()
            report = dict(schema=1, actor='Niotid', binary_sha256=hashlib.sha256(blob).hexdigest(), file_bytes=size,
                          status='complete_physical_accounting_partial_semantic_identification',
                          input_sha256=inputs, physical_ranges=count, sections=sections,
                          memory_only_bytes=base['memory_only_bytes'],
                          source_data_route=dict(command='tools/recovery_data.py', historical_proof_reused=True,
                                                 fresh_build_executed=False, bytes=4 + mixed_data_bytes, installed_routes=source_storage),
                          primary_metric=dict(name='file_bytes_generated_from_installed_pascal_and_source_data',
                                              numerator=availability[1] + availability[3], denominator=size,
                                              percentage=(availability[1] + availability[3]) / size * 100,
                                              meaning='File ownership coverage, not gameplay/subsystem readiness'),
                          legacy_mixed_source_bytes=availability[1] + mixed_data_bytes,
                          source_availability={module.AVAILABILITY[k]: v for k, v in sorted(availability.items())},
                          build_origin={module.ORIGINS[k]: v for k, v in sorted(origins.items())},
                          physical_classes={prior.KINDS[k]: v for k, v in sorted(Counter(kind).items())},
                          cross=[dict(physical_kind=k[0], build_origin=k[1], source_availability=k[2], bytes=v)
                                 for k, v in sorted(cross.items())],
                          caveats=['Accounting every byte does not identify its semantics.',
                                   'Retained ASM, DCU, heuristic strings and raw blobs earn no recovered Pascal credit.',
                                   'The historical index is an evidence input, not the primary progress denominator.',
                                   'Subsystem neighbourhood hints remain hypotheses, not proven ownership.',
                                   'Four DATA bytes require the documented source-data route; legacy mixed retains them.'])
            module.dump(args.output / 'summary.json', report)
            module.dump(args.output / 'owners.json', owners)
            timings['total_inventory_seconds'] = round(time.perf_counter() - t_all0, 3)
            print(json.dumps(dict(passed=True, file_bytes=size, physical_ranges=count,
                                 primary_metric=report['primary_metric'], source_availability=report['source_availability'])))

        module.storage_adapters = fast_storage_adapters
        module.main = fast_main
        return module

    orig_v10_compose = v10.compose

    def fast_compose():
        v5, v5a, v4, views_class = orig_v10_compose()
        rev_v1.pre_revision_files = fast_pre_revision_files
        v4.history.pre_revision_files = fast_pre_revision_files
        v4.v3.history.pre_revision_files = fast_pre_revision_files
        v5.history.pre_revision_files = fast_pre_revision_files
        v5a.pre_absorption_files = make_fast_pre_absorption_files(v5a)
        v10.revisions_v1.pre_revision_files = fast_pre_revision_files

        v2_mod = v4.v3.v2
        orig_frozen = v2_mod.frozen_inventory

        def wrapped_frozen_inventory(views):
            views_holder.append(views)
            mod = orig_frozen(views)
            return patch_frozen_module(mod, views)

        v2_mod.frozen_inventory = wrapped_frozen_inventory
        v4.v3.frozen_inventory = wrapped_frozen_inventory
        v4.PINNED = (*v4.PINNED, SELF, V10)
        v5.PINNED = v4.PINNED
        return v5, v5a, v4, views_class

    v10.v6.compose = fast_compose
    return timings


v10 = None


def run(output, raw_ledger=False, workers=None, profile=False):
    global v10
    if v10 is None:
        v10 = load_pinned(V10, V10_SHA256, '_inventory_v10_for_v12')
    if workers is None:
        workers = min(8, os.cpu_count() or 1)
    sharing = InProcessSharing(ROOT, excluded=(ROOT / '.local', output))
    timings = install_fast_inventory(v10, sharing, workers=workers, profile=profile)
    t_run0 = time.perf_counter()
    with sharing.installed():
        report, absorption = v10.run(output, raw_ledger)
    t_ver0 = time.perf_counter()
    sharing.verify(workers=workers)
    timings['post_verify_seconds'] = round(time.perf_counter() - t_ver0, 3)
    timings['wall_total_seconds'] = round(time.perf_counter() - t_run0, 3)
    timings['sharing_stats'] = dict(sharing.stats)
    summary = _ORIG_JSON_LOADS((output / 'summary.json').read_bytes())
    for path in (SELF, V10):
        require(path in summary['input_sha256'], 'Unpinned inventory v12 input ' + path)
    require(summary['input_sha256'][V10] == V10_SHA256, 'The inventory ran another v10')
    extra = dict(schema=1, inventory_v10=V10,
                 input_sha256={p: summary['input_sha256'][p] for p in (SELF, V10)},
                 primary_metric=report['primary_metric'],
                 timings=timings)
    (output / REPORT_V12).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption, timings


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v12/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    parser.add_argument('--workers', type=int, default=min(8, os.cpu_count() or 1),
                        help='parallel worker processes (default: min(8, cpu_count))')
    parser.add_argument('--profile', action='store_true', help='print per-phase timing breakdown')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != ROOT / 'decomp/experiments/native-index-audit-20261116/physical/report',
            'Refusing to overwrite the frozen tracked report')
    report, absorption, timings = run(output, args.raw_ledger, args.workers, args.profile)
    out = dict(passed=True, primary_metric=report['primary_metric'], timings=timings)
    print(json.dumps(out, indent=1 if args.profile else None), flush=True)


if __name__ == '__main__':
    main()
