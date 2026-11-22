"""Admit the combined RegExpr and Delphi data producers at their exact ranges."""
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
BASE = '127f55bb7860e7b536124810a8dbe971f14c106d'
BEFORE = 'a5b7c9e20d16328bab4954569f91032f8a96b1219df37431ffe7374182731ee0'
AFTER = '54db5303ba1eea8741ab8393cb7b8e1f30484998e628ffc6cdcf81dc39e91197'
DATA_BYTES = 2879
OVERLAY_KEYS = {'source_strings', 'source_string_proof', 'source_typed_fields', 'source_typed_proof'}


def digest(rows):
    return hashlib.sha256(json.dumps(rows, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def verify_chunks(before, after):
    if (digest(before), digest(after)) != (BEFORE, AFTER):
        raise ValueError('Unreviewed combined data producer transition')
    for old, new in zip(before, after[:len(before)], strict=True):
        if {k: v for k, v in old.items() if k not in OVERLAY_KEYS} != {
                k: v for k, v in new.items() if k not in OVERLAY_KEYS}:
            raise ValueError('Changed accepted assembly input or placement')
        if not all(field in new.get('source_strings', ()) for field in old.get('source_strings', ())):
            raise ValueError('Removed an accepted source string')
    spans = sorted((row['file_offset'], row['file_offset'] + row['size']) for row in after)
    if any(left[1] > right[0] for left, right in zip(spans, spans[1:])):
        raise ValueError('Overlapping template producers')
