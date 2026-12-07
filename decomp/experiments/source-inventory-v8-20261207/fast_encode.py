"""Byte-identical, memoised replacement for tools/project_manifest.py's encode (inventory v8, PERF15).

    encode(value) == (json.dumps(value, ensure_ascii=True, sort_keys=True, indent=2, allow_nan=False) + '\n').encode()

Why it is identical (CPython's json encoder with indent=2, sort_keys=True, ensure_ascii=True, default separators
(',', ': ') when indent is set):

* a non-empty dict at nesting level L is '{' + '\n' + items + '\n' + 2L spaces + '}', items being, in sorted key
  order, 2(L+1) spaces + the ASCII-escaped key + ': ' + the value's encoding at level L+1, joined by ',\n'; an empty
  dict is '{}'. Lists alike with '[' / ']' and no keys. Scalars do not depend on the level.
* the encoding of any value at level L equals its level-0 encoding with every '\n' replaced by '\n' + 2L spaces:
  every newline the encoder writes is followed by exactly the current indentation, and string contents never hold
  a raw newline (ensure_ascii escapes it).
* so a container may be encoded from its children, and a child's level-0 text may be reused at any level. The memo
  key of a child is the SHA-256 of its canonical compact encoding (C encoder, sort_keys, ensure_ascii), which
  determines the value up to JSON equality, and json.dumps is a function of that equality class for the str-keyed,
  finite JSON data the manifests hold (the composed path is taken only for dicts whose keys are all str and is
  refused, i.e. falls back to json.dumps, otherwise; NaN/Infinity raise exactly as in json.dumps through the
  canonical encoding with allow_nan=False).

Children below SMALL canonical bytes are encoded by json.dumps directly (level 0, then re-indented); larger ones are
composed recursively. The memo lives in this process only (no files): a later process recomputes it.
"""
import hashlib
import json
from json.encoder import encode_basestring_ascii

SMALL = 1 << 18
_MEMO = {}
STATS = {'hits': 0, 'misses': 0, 'composed': 0}


def _std0(value):
    return json.dumps(value, ensure_ascii=True, sort_keys=True, indent=2, allow_nan=False)


def _canonical(value):
    return json.dumps(value, ensure_ascii=True, sort_keys=True, separators=(',', ':'), allow_nan=False)


def _level0(value):
    """Level-0 text of a container value (memoised by the SHA-256 of its canonical encoding)."""
    canonical = _canonical(value)
    key = hashlib.sha256(canonical.encode('ascii')).digest()
    text = _MEMO.get(key)
    if text is not None:
        STATS['hits'] += 1
        return text
    STATS['misses'] += 1
    if len(canonical) <= SMALL or not _composable(value):
        text = _std0(value)
    else:
        STATS['composed'] += 1
        text = _compose(value)
    _MEMO[key] = text
    return text


def _composable(value):
    return (isinstance(value, list) and len(value) > 0) or (
        isinstance(value, dict) and len(value) > 0 and all(type(k) is str for k in value))


def _child(value):
    if isinstance(value, (dict, list)) and value:
        return _level0(value)
    return _std0(value)


def _compose(value):
    """Level-0 text of a non-empty list or str-keyed dict from its children's level-0 texts."""
    pad = '\n  '
    if isinstance(value, dict):
        parts = [encode_basestring_ascii(k) + ': ' + _child(value[k]).replace('\n', pad) for k in sorted(value)]
        return '{' + pad + (',' + pad).join(parts) + '\n}'
    parts = [_child(v).replace('\n', pad) for v in value]
    return '[' + pad + (',' + pad).join(parts) + '\n]'


def encode(value):
    """project_manifest.encode(value), byte for byte."""
    if isinstance(value, (dict, list)) and value:
        return (_level0(value) + '\n').encode('utf-8')
    return (_std0(value) + '\n').encode('utf-8')


def clear():
    _MEMO.clear()
    for k in STATS:
        STATS[k] = 0
