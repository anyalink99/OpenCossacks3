"""Pool-end literal of literal-pool-zero-fill v3 (owner question Q-EXECD-1, wave 13 round 2).

Versions 1/2 (rule.py, unchanged and SHA-pinned) declare the preceding literal [prev, a) of a tail gap [a, b) and
require the reader's link-proof patch to reach it; their discovery took prev from the single owned item ending at a.
When the pool's last AnsiString literal is owned as several items by different accepted families (refcount,
length, payload, terminator), the item ending at a is only the terminator. Version 3 declares prev = the start of
the whole literal object instead. It is a Delphi AnsiString literal exactly when the native bytes are
FF FF FF FF, length L (dword), L non-NUL payload bytes and one NUL, ending at a; the decomposition is unique
(a header inside a NUL-free payload is impossible, its length dword contains NUL bytes for L < 2**24).
The reader patch must target the payload start prev + 8 exactly (discover.py), and the inventory check requires
every byte of [prev, a) to be source-owned with an item boundary at prev (verify.py --inventory).
"""
import struct

MAX_LENGTH = 1 << 16


def ansi_literal(image, a):
    """Return (start, length) of the AnsiString literal object ending at file offset a, or None."""
    if a < 9 or image[a - 1] != 0:
        return None
    for length in range(0, min(MAX_LENGTH, a - 9) + 1):
        start = a - 9 - length
        if length and image[a - 1 - length] == 0:
            return None  # payload byte a-1-length is NUL: no literal of this or a greater length ends at a
        if image[start:start + 4] == b'\xff\xff\xff\xff' and struct.unpack_from('<I', image, start + 4)[0] == length:
            return start, length
    return None
