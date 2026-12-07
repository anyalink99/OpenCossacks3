"""Neighbour kinds of a typed-constant literal zero-tail gap, version 2 (checked against a physical inventory).

Version 1 (typed-constant-literal-tail-20261204, Q-EXECD-4) knew one preceding kind and one following kind. Version 2
(wave 14 POOL17, COORDINATOR 2026-12-08) keeps them unchanged and adds the kinds that witness.py measures with the
pinned DCC32 (each with 1-, 2- and 3-byte zero tails):

Preceding item (`preceding` returns the kind or None); in every kind the owner's range ends exactly at the gap start:
* `terminator` (v1): `Table_<cell>[k].terminator` of editor-typed-ansistrings-20261128; the native AnsiString object
  (FF FF FF FF, length L, L non-NUL bytes, NUL) ends at the gap start (literal_end).
* `record_literal`: the AnsiString literal of a string member of a typed-constant record array, owned by
  synedit-command-name-storage-20261122 as `SynEditKeyCmds.EditorCommandStrs`; the owner range is exactly one native
  AnsiString object (literal_end, object start = owner start).
* `string_constant`: the literal object of a typed AnsiString constant (`<Unit>.<Name>.literal (whole field: ...)`,
  typed-constant-string-objects-1-20261205); the owner range is exactly one native AnsiString object.
* `pchar_constant`: the PChar text of a typed-constant record field (`source_operand_fields:PAnsiChar:<text>`,
  niotid-chunk-fields-20261124); the owner range is exactly <text> #0 (pchar_end), and the image holds exactly one
  dword equal to the text's VA, inside DATA (the typed constant's field; pchar_cells).
Following item (`following` returns the kind or None):
* `procedure` (v1): an installed Pascal procedure starting at the gap end.
* `vmt`: the self-pointer cell `C3_class_<Name>_<vmt>_vmtSelfPtr` of source-vmt-header-fields-20261124 starting at the
  gap end, whose VMT is the gap end + $4C and whose native dword is that VMT (vmt_start).
"""
import re
import struct

LITERAL_EVIDENCE = 'decomp/experiments/editor-typed-ansistrings-20261128/proof.json'
TERMINATOR_SYMBOL = re.compile(r'^Table_[0-9A-F]{8}\[\d+\]\.terminator$')
RECORD_EVIDENCE = 'decomp/experiments/synedit-command-name-storage-20261122/proof.json'
RECORD_SYMBOLS = ('SynEditKeyCmds.EditorCommandStrs',)
STRING_EVIDENCE = 'decomp/experiments/typed-constant-string-objects-1-20261205/proof.json'
STRING_SYMBOL = re.compile(r'^[A-Za-z_]\w*\.[A-Za-z_]\w*\.literal \(whole field: dd -1, \d+ / db .*\)$')
PCHAR_EVIDENCE = 'decomp/experiments/niotid-chunk-fields-20261124/proof.json'
PCHAR_SYMBOL = re.compile(r'^source_operand_fields:PAnsiChar:(.+)$', re.S)
VMT_EVIDENCE = 'decomp/experiments/source-vmt-header-fields-20261124/proof.json'
VMT_SYMBOL = re.compile(r'^C3_class_\w+_([0-9a-f]{6,8})_vmtSelfPtr$')
MAX_LENGTH = 1 << 16
VMT_SELF = 0x4C  # vmtSelfPtr = -76


def preceding(owner):
    if owner.get('kind') != 'source_owned_data':
        return None
    symbol, evidence = owner.get('symbol') or '', owner.get('evidence')
    if evidence == LITERAL_EVIDENCE and TERMINATOR_SYMBOL.match(symbol):
        return 'terminator'
    if evidence == RECORD_EVIDENCE and symbol in RECORD_SYMBOLS:
        return 'record_literal'
    if evidence == STRING_EVIDENCE and STRING_SYMBOL.match(symbol):
        return 'string_constant'
    if evidence == PCHAR_EVIDENCE and PCHAR_SYMBOL.match(symbol):
        return 'pchar_constant'
    return None


def following(owner):
    if owner.get('kind') == 'installed_pascal':
        return 'procedure'
    if (owner.get('kind') == 'source_owned_data' and owner.get('evidence') == VMT_EVIDENCE
            and VMT_SYMBOL.match(owner.get('symbol') or '')):
        return 'vmt'
    return None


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


def pchar_end(image, start, a, text):
    """True when image[start:a] is exactly the non-empty text without NUL followed by #0."""
    data = text.encode('latin-1')
    return bool(data) and b'\x00' not in data and a - start == len(data) + 1 and image[start:a] == data + b'\x00'


def pchar_cells(image, va, sections):
    """File offsets of the dwords equal to va, each with the name of its section ({name: (file_start, file_end)})."""
    out, pat, i = [], struct.pack('<I', va), image.find(struct.pack('<I', va))
    while i >= 0:
        out.append((i, next((n for n, (x, y) in sections.items() if x <= i and i + 4 <= y), None)))
        i = image.find(pat, i + 1)
    return out


def vmt_start(image, b, va_b, symbol):
    """True when the self-pointer cell at file offset b (VA va_b) names the VMT va_b + $4C in its symbol and holds it."""
    m = VMT_SYMBOL.match(symbol or '')
    return (m is not None and int(m.group(1), 16) == va_b + VMT_SELF and b + 4 <= len(image)
            and struct.unpack_from('<I', image, b)[0] == va_b + VMT_SELF)


def preceding_ok(kind, owner, image, start, a, sections, va_of):
    """Native check of the preceding item of `kind` owning [start, a)."""
    if kind == 'terminator':
        return literal_end(image, a) is not None
    if kind in ('record_literal', 'string_constant'):
        lit = literal_end(image, a)
        return lit is not None and lit[0] == start
    if kind == 'pchar_constant':
        text = PCHAR_SYMBOL.match(owner['symbol']).group(1)
        cells = pchar_cells(image, va_of(start), sections)
        return pchar_end(image, start, a, text) and len(cells) == 1 and cells[0][1] == 'DATA'
    return False


def sections(image):
    """{name: (raw start, raw end)} of a PE image."""
    pe = struct.unpack_from('<I', image, 0x3C)[0]
    count, opt = struct.unpack_from('<H', image, pe + 6)[0], struct.unpack_from('<H', image, pe + 20)[0]
    out = {}
    for k in range(count):
        name, _, _, raw_size, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt + 40 * k)
        out[name.rstrip(b'\x00').decode('latin-1')] = (raw, raw + raw_size)
    return out
