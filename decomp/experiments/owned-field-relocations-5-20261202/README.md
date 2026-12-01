# Relocation words of owned fields, batch 5

Producer, physical adapter, discover and verify of [owned-field-relocations-4-20261201](../owned-field-relocations-4-20261201/README.md)
(batch 3's), unchanged except for the chunk prefix `owned_field_relocations_01f/chunk_` (spec/tmp names 01e -> 01f) and
the module name, applied to the four-byte image pointer fields owned since batch 4 ran (wave 10, 2026-12-02: the 77
resourcestring pointer cells of initialized globals 4, the System built-in and library-DCU TypeInfo records).

**112 PE HIGHLOW words, 224 B** of `.reloc` (guarded inventory after linker-alignment-fill-23-20261202): fields of
InitializedGlobals4 77, TypeInfo records 35 (tkArray 8, tkInteger 6, tkEnumeration 4, tkRecord 4, tkInterface 3, others 10).
2,646 words skipped (field mixed or unowned). The chunk composes over batch 4's `owned_field_relocations_01e/chunk_0090f000.asm`.
