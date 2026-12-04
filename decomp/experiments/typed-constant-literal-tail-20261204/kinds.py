"""Neighbour kinds of a typed-constant literal block tail gap (checked against a physical inventory).

Preceding item: the terminator field of a typed-constant AnsiString literal, symbol `Table_<cell>[k].terminator`,
owned by editor-typed-ansistrings-20261128; the native Delphi AnsiString object (FF FF FF FF, length L, L non-NUL
payload bytes, NUL) ends exactly at the gap start (literal_end).
Following item: an installed Pascal procedure starting at the gap end.
"""
import re
import struct

LITERAL_EVIDENCE = 'decomp/experiments/editor-typed-ansistrings-20261128/proof.json'
TERMINATOR_SYMBOL = re.compile(r'^Table_[0-9A-F]{8}\[\d+\]\.terminator$')
MAX_LENGTH = 1 << 16


def preceding(owner):
    return (owner.get('kind') == 'source_owned_data' and owner.get('evidence') == LITERAL_EVIDENCE
            and bool(TERMINATOR_SYMBOL.match(owner.get('symbol') or '')))


def following(owner):
    return owner.get('kind') == 'installed_pascal'


def literal_end(image, a):
    """(start, length) of the native AnsiString object ending at file offset a, or None (as literal-pool-zero-fill-6)."""
    if a < 9 or image[a - 1] != 0:
        return None
    for length in range(0, min(MAX_LENGTH, a - 9) + 1):
        start = a - 9 - length
        if length and image[a - 1 - length] == 0:
            return None
        if image[start:start + 4] == b'\xff\xff\xff\xff' and struct.unpack_from('<I', image, start + 4)[0] == length:
            return start, length
    return None
