"""Neighbour kinds of a typed-constant literal block gap (checked against a physical inventory).

Following item: the refcount field of a typed-constant AnsiString literal, symbol `Table_<cell>[k].references`,
owned by editor-typed-ansistrings-20261128, opening a native literal object (literal.py).
Preceding item: data that DCC32 emits before the block and that is not one of the block's literals: a type-information
record (the typed producers of linker-alignment-fill-typed-7-20261204/typed.py, copied here as an explicit list), a
published-property (PropInfo) record of a class TypeInfo, or a VMT/class structure of an /asm/ producer.
"""
import re

LITERAL_EVIDENCE = 'decomp/experiments/editor-typed-ansistrings-20261128/proof.json'
LITERAL_SYMBOL = re.compile(r'^Table_[0-9A-F]{8}\[\d+\]\.references$')
TYPED_EVIDENCE = (
    'decomp/experiments/editor-type-declarations-20261126/proof.json',
    'decomp/experiments/detached-class-type-headers-20261128/proof.json',
    'decomp/experiments/enum-typeinfo-20261125/proof.json',
    'decomp/experiments/class-metadata-witness-20261130/proof.json',
    'decomp/experiments/class-reflection-tables-20261124/proof.json',
    'decomp/experiments/anonymous-dynarray-typeinfo-2-20261130/proof.json',
    'decomp/experiments/anonymous-dynarray-typeinfo-20261130/proof.json',
    'decomp/experiments/anonymous-dynarray-typeinfo-3-20261201/proof.json',
    'decomp/experiments/class-typeinfo-counts-20261130/proof.json',
    'decomp/experiments/compiled-interface-declarations-20261130/proof.json',
    'decomp/experiments/compiled-typeinfo-library-elements-20261201/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-10-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-11-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-12-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-13-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-14-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-15-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-17-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-18-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-2-20261201/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-20-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-20261130/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-21-20261203/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-22-20261203/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-25-20261203/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-3-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-4-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-5-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-6-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-7-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-8-20261202/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-9-20261202/proof.json',
    'decomp/experiments/system-builtin-typeinfo-20261201/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-41-20261203/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-42-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-44-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-45-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-46-20261204/proof.json',
)
# published-property records (PropInfo: PropType, Get/Set/Stored, Index, Default, NameIndex, Name) of class TypeInfo
PROPINFO_EVIDENCE = (
    'decomp/experiments/editor-published-schema-20261126/proof.json',
    'decomp/experiments/detached-class-property-schema-20261127/proof.json',
)


def following(owner):
    return (owner.get('kind') == 'source_owned_data' and owner.get('evidence') == LITERAL_EVIDENCE
            and bool(LITERAL_SYMBOL.match(owner.get('symbol') or '')))


def preceding(owner):
    """'struct' for type information / PropInfo / VMT data, None otherwise (literals, code, unowned)."""
    if owner.get('kind') != 'source_owned_data':
        return None
    if owner.get('evidence') in TYPED_EVIDENCE or owner.get('evidence') in PROPINFO_EVIDENCE:
        return 'struct'
    source = owner.get('source') or ''
    return 'struct' if '/asm/' in source or source.startswith('asm/') else None


def literal_at(image, b):
    """Length of the native Delphi AnsiString object (FF FF FF FF, length, payload, NUL) at file offset b, or None."""
    import struct
    if image[b:b + 4] != b'\xff\xff\xff\xff':
        return None
    length = struct.unpack_from('<I', image, b + 4)[0]
    payload = image[b + 8:b + 8 + length]
    if len(payload) != length or 0 in payload or image[b + 8 + length:b + 9 + length] != b'\x00':
        return None
    return length
