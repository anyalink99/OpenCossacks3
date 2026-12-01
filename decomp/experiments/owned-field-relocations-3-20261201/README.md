# Relocation words of source-owned pointer fields (batch 3)

PE HIGHLOW words of the `.reloc` table whose relocated four-byte field became source-owned through the wave-8 DATAR
families: the 96 pointer cells of [initialized-globals-3-20261201](../initialized-globals-3-20261201/README.md)
(192 B of words) and 15 relocated cells (parent/self) of the interface TypeInfo records of
[compiled-interface-declarations-20261130](../compiled-interface-declarations-20261130/README.md) (30 B).

The rule, producer, compose and replay are those of
[owned-field-relocations-2-20261130](../owned-field-relocations-2-20261130/README.md) (and batch 1), unchanged apart
from the chunk prefix `owned_field_relocations_01d/`: a word is `dw (3 << 12) | (FIELD & 0xfff)`, selected when
both of its bytes are unowned in the guarded inventory and its field's four bytes have one owner of availability
`installed_pascal` or `source_owned_data`. The original relocation catalog only places the word
([placement.json](placement.json), re-walked by the physical adapter). The chunk composes over the relocation
chunk that relocation-block-layout-20261130 installed (generic `reachable-operand-relocations` compose; the
prior chunk's `opaque` lines are split around the new words).

Selection on the scratch inventory `invG` (after the DATA7 families and initialized-globals-3): 111 words, 222 B.
Words of fields that other proposals will own (anonymous-dynarray-typeinfo-2's self/elType cells, after its
revisions are committed) are not in this batch; rerun `discover.py` on a fresh inventory for them.
