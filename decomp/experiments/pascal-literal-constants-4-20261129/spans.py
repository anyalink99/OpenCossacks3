"""Native extent of an attested literal (shared by generate.py and physical.py of the fourth literal batch).

A round proof attests a literal in one of four lists:
* float_bindings  {native_va, size, sha256}        x87 constant, extent [va, va + size);
* tconst_bindings {native_va, width, native_bytes} typed constant read by an instruction, [va, va + width);
* pchar_bindings  {native_va, string_sha256}       PChar literal, [va, va + n + 1) up to and including #0;
* literal_object_bindings {native_va, size}        d7_literal_objects: a PChar literal [va, va + size), a WideString
  literal [va - 4, va - 4 + size) (length before the characters, two-byte #0) or a typed constant copied by
  `rep movsd` [va, va + size). The rule bound it only when the whole object is byte-identical in both images.
For literal objects the WideString reading is taken when the four bytes before the target hold the byte length and
the size matches; an extent that both a WideString and a plain reading could explain is ambiguous and refused.
"""
from hashlib import sha256


def digest(data):
    return sha256(data).hexdigest()


def _widestring(read_at, target):
    head = read_at(target - 4, 4)
    if head is None:
        return None
    length = int.from_bytes(head, 'little')
    if not 0 < length < 8192 or length % 2:
        return None
    body = read_at(target, length + 2)
    if body is None or body[-2:] != b'\0\0':
        return None
    return length


def _pchar(read_at, target):
    data = read_at(target, 4096)
    if data is None:
        return None
    end = data.find(b'\0')
    if end <= 0 or any(c < 0x20 and c not in (9, 10, 13) for c in data[:end]):
        return None
    return end + 1


def extent(kind, record, read_at):
    """(start, size, bytes) of the attested native literal, or None when the record does not determine it."""
    va = record['native_va']
    if kind == 'float_bindings':
        data = read_at(va, record['size'])
        return (va, record['size'], data) if data is not None and digest(data) == record['sha256'] else None
    if kind == 'tconst_bindings':
        data = read_at(va, record['width'])
        return (va, record['width'], data) if data is not None and data.hex() == record['native_bytes'] else None
    if kind == 'pchar_bindings':
        n = _pchar(read_at, va)
        if n is None:
            return None
        data = read_at(va, n)
        return (va, n, data) if digest(data) == record['string_sha256'] else None
    if kind == 'literal_object_bindings':
        size = record['size']
        wide = _widestring(read_at, va)
        wide_ok = wide is not None and wide + 6 == size
        plain_ok = _pchar(read_at, va) == size or size % 4 == 0
        if wide_ok and plain_ok:
            return None
        if wide_ok:
            return (va - 4, size, read_at(va - 4, size))
        if plain_ok:
            return (va, size, read_at(va, size))
        return None
    return None


KINDS = ('float_bindings', 'tconst_bindings', 'pchar_bindings', 'literal_object_bindings')
