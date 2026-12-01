# Relocation words of owned fields, batch 4

Producer, physical adapter, discover and verify of [owned-field-relocations-3-20261201](../owned-field-relocations-3-20261201/README.md),
unchanged except for the chunk prefix `owned_field_relocations_01e/chunk_` (spec/tmp names 01d -> 01e) and the
module name, applied to the four-byte image pointer fields owned since batch 3 ran (the wave-8 TypeInfo/metadata
families of route 14: ANON3-2 dynamic-array TypeInfo, META2, witness cells, compiled interface/method records).

**43 PE HIGHLOW words, 86 B** of `.reloc` (base 60005bf87, inventory `.local/coverage30p15/physical`): fields of
tkDynArray 15, tkMethod 9, tkEnumeration 8, tkSet 4, tkClass 4, tkArray 2, tkRecord 1 records. 2,870 words skipped
(field mixed or unowned). The chunk composes over batch 3's `owned_field_relocations_01d/chunk_0090f000.asm`.
