"""Item kinds of the alignment-fill neighbours, from the declared item type rather than the source path.

`struct` = a Delphi type-information / class record built by a typed-description producer (its first
field is the PPTypeInfo self cell or the record start) or a class/VMT structure of an /asm/ producer;
`code` = installed Pascal; `string` = other source data. The typed producers and the roles that open a
record are listed here; anything else keeps the batch-18 classification.
"""
TYPED_EVIDENCE = (
    'decomp/experiments/editor-type-declarations-20261126/proof.json',
    'decomp/experiments/detached-class-type-headers-20261128/proof.json',
    'decomp/experiments/enum-typeinfo-20261125/proof.json',
    'decomp/experiments/class-metadata-witness-20261130/proof.json',
    'decomp/experiments/class-reflection-tables-20261124/proof.json',
    # batch typed-5 (wave 13): the compiled TypeInfo producers accepted since typed-3 was written. Their records
    # open with the same PPTypeInfo self cell (symbol '<kind>.<name>@<va>.self') and are laid out by the same
    # Delphi 7 compiler, so the witness (code fill before a type-information record) applies unchanged.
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
    # batch typed-6 (wave 13, 2026-12-04): compiled-typeinfo-tails batches accepted after typed-5 (same producer family
    # as above, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-41-20261203/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-42-20261204/proof.json',
    # batch typed-7 (wave 13 round 2, 2026-12-04): compiled-typeinfo-tails batches accepted after typed-6 (same producer
    # family as above, owner decision Q-EXECB-1; batches 43, 47 and 48 were never installed: 43 does not exist, 47/48
    # were absorbed by 46).
    'decomp/experiments/compiled-typeinfo-tails-44-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-45-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-46-20261204/proof.json',
    # batch typed-10 (wave 13 FILLS3, 2026-12-05): TypeInfo producers installed after typed-7 was written. The three
    # TINFO/TINFO2 producers listed by typed-8 (same typed-description model), and the compiled-typeinfo-tails /
    # class-typeinfo-counts batches 49, 66 and counts-3 (same producer families as above, owner decision Q-EXECB-1).
    # Their records open with the same PPTypeInfo self cell, so the witness applies unchanged.
    'decomp/experiments/class-propdata-witness-20261204/proof.json',
    'decomp/experiments/method-typeinfo-tails-2-20261204/proof.json',
    'decomp/experiments/enum-subrange-typeinfo-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-49-20261204/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-66-20261204/proof.json',
    'decomp/experiments/class-typeinfo-counts-3-20261204/proof.json',
    # batch typed-11 (wave 13 FILLS3, 2026-12-05): compiled-typeinfo-tails-55 and class-typeinfo-counts-4, installed after
    # typed-10 (same producer families, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-55-20261204/proof.json',
    'decomp/experiments/class-typeinfo-counts-4-20261205/proof.json',
    # batch typed-12 (wave 13 FILLS3, 2026-12-05): compiled-typeinfo-tails-70, installed after typed-11 (same producer
    # family, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-70-20261205/proof.json',
    # batch typed-13 (wave 14 DATA14W, 2026-12-06): compiled-typeinfo-tails-71, -72 and -73, installed after typed-12
    # (same producer family, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-71-20261205/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-72-20261205/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-73-20261205/proof.json',
    # batch typed-14 (wave 14 DATA14W, 2026-12-06): compiled-typeinfo-tails-74, installed after typed-13 (same producer
    # family, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-74-20261205/proof.json',
    # batch typed-15 (wave 14 DATA14W, 2026-12-07): compiled-typeinfo-tails batches installed after typed-14 (same producer
    # family, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-tails-75-20261206/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-76-20261206/proof.json',
    'decomp/experiments/compiled-typeinfo-tails-77-20261206/proof.json',
    # batch typed-16 (wave 14 DATA14W, 2026-12-07): compiled-typeinfo-library-elements-2 (Variants .20), installed after
    # typed-15 (same producer family as compiled-typeinfo-library-elements, owner decision Q-EXECB-1).
    'decomp/experiments/compiled-typeinfo-library-elements-2-20261207/proof.json',
)
RECORD_START_SUFFIXES = ('.self', ' type information')


def typed(owner):
    return owner.get('kind') == 'source_owned_data' and owner.get('evidence') in TYPED_EVIDENCE


def record_start(owner):
    """The owned item opens a type-information record (self cell / enumeration TypeInfo)."""
    return typed(owner) and (owner.get('symbol') or '').endswith(RECORD_START_SUFFIXES)


def kind(owner):
    if owner.get('kind') == 'installed_pascal':
        return 'code'
    if owner.get('kind') != 'source_owned_data':
        return None
    if typed(owner):
        return 'struct'
    source = owner.get('source') or ''
    return 'struct' if '/asm/' in source or source.startswith('asm/') else 'string'
