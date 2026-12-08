"""In-process read and parse sharing for inventory v11 (PERF15); results equal to the unshared calls.

The frozen inventory chain reads the same repository files again and again (one v7 run on 1775a20ba: 226,377
Path.read_bytes calls for 16,754 distinct files, 117 s) and parses the same large JSON documents again for every
storage adapter (2,478 json.loads calls of >= 1 MB inputs, 86 s; the 433 MB project.json views alone 35 calls, 49 s).

* read_bytes(path), for files under the repository root outside the excluded directories (the output directory and
  .local; files outside the root, e.g. the prior classifier's temporary directory, are never shared): the first read of a path stores its bytes (immutable) and SHA-256; later reads return the same
  bytes object. verify() re-reads every shared path at the end of the run and requires the same SHA-256, so a file that
  changed during the run fails the inventory instead of being served stale (the frozen chain already assumes an
  unchanged tree: views.json, the record and every pinned input are hashed once into input_sha256).
* loads(s) for an input of at least LARGE bytes and no keyword arguments: the result of the first parse is kept as a
  marshal image (taken before the object is returned to the caller); a later parse of identical input (same SHA-256)
  returns marshal.loads of that image: a new, independent object tree equal to json.loads(s) in every value and type
  and in dict key order (marshal keeps dicts, lists, str, int, float bit patterns, bool and None and their insertion
  order). Mutations by one caller are therefore never seen by another, exactly as with separate parses. The images
  are kept in an LRU bounded by BUDGET bytes. JSON input whose parse yields other types cannot occur (json.loads
  produces only those types) and floats such as NaN are parsed as json.loads parses them before the image is taken.
Only json.loads calls whose first argument is str/bytes/bytearray without extra arguments are shared; every other
call is passed through unchanged.
"""
from collections import OrderedDict
import hashlib
import json
import marshal
import os
from pathlib import Path

LARGE = 1 << 20
BUDGET = 3 << 30
_json_loads = json.loads
_read_bytes = Path.read_bytes
_files = {}
_scope = []  # (root prefix, excluded prefixes), normcase'd
_images = OrderedDict()
_image_bytes = [0]
STATS = dict(reads=0, read_hits=0, loads=0, load_hits=0, verified=0)
INSTALLED = []


def read_bytes(self):
    key = os.path.normcase(os.path.abspath(self))
    root, excluded = _scope[0]
    if not key.startswith(root) or any(key.startswith(x) for x in excluded):
        return _read_bytes(self)  # outside the repository tree or in an output/scratch directory: never shared
    STATS['reads'] += 1
    hit = _files.get(key)
    if hit is not None:
        STATS['read_hits'] += 1
        return hit[0]
    data = _read_bytes(self)
    _files[key] = (data, hashlib.sha256(data).digest(), self)
    return data


def loads(s, *args, **kwargs):
    if args or kwargs or not isinstance(s, (str, bytes, bytearray)) or len(s) < LARGE:
        return _json_loads(s, *args, **kwargs)
    STATS['loads'] += 1
    key = hashlib.sha256(s.encode('utf-8', 'surrogatepass') if isinstance(s, str) else bytes(s)).digest()
    key = (type(s) is str, key)
    image = _images.get(key)
    if image is not None:
        STATS['load_hits'] += 1
        _images.move_to_end(key)
        return marshal.loads(image)
    value = _json_loads(s)
    image = marshal.dumps(value)
    _images[key] = image
    _image_bytes[0] += len(image)
    while _image_bytes[0] > BUDGET and len(_images) > 1:
        _, old = _images.popitem(last=False)
        _image_bytes[0] -= len(old)
    return value


def install(root, excluded=()):
    """Bind the shared read and parse (once per process) for files under `root`, except the `excluded` directories."""
    if INSTALLED:
        return
    norm = lambda p: os.path.join(os.path.normcase(os.path.abspath(p)), '')
    _scope.append((norm(root), tuple(norm(x) for x in excluded)))
    Path.read_bytes = read_bytes
    json.loads = loads
    INSTALLED.append(True)


def verify():
    """Every shared file still has the bytes it was first read with (else ValueError)."""
    for key, (data, digest, path) in _files.items():
        now = _read_bytes(path)
        if hashlib.sha256(now).digest() != digest:
            raise ValueError('A shared input changed during the inventory: ' + str(path))
        STATS['verified'] += 1
