# Relocation words of owned fields, batch 6

Producer, physical adapter, discover and verify of [owned-field-relocations-5-20261202](../owned-field-relocations-5-20261202/README.md)
(batch 3's), unchanged except for the chunk prefix `owned_field_relocations_01g/chunk_` (spec/tmp names 01f -> 01g) and
the module name, applied to the four-byte image pointer fields owned since batch 5 ran (wave 10, 2026-12-02: compiled
pool pointer tables, rounds 339-347, compiled TypeInfo tails 3-8, class-metadata witnesses 6/7, initialized globals 5/6).

**457 PE HIGHLOW words, 914 B** of `.reloc` (guarded inventory of route 16 at b9b849314): pointer cells of the compiled
literal-pool tables 306, operands of installed bodies 79 (cossacks main block 38, ParseStatement 18,
GetProcessDpiAwareness 8, Compile 5, ReplaceDialogReplaceAllStates 5, others 5), TypeInfo records 33 (tkDynArray 32,
tkRecord 1), named DATA objects of initialized globals 5/6 36, class metadata 3 (TPersistentObject IntfTable,
TMainForm TypeInfo class_type/parent_info). 1,732 bytes of words skipped (field mixed or unowned).
The chunk composes over batch 5's `owned_field_relocations_01f/chunk_0090f000.asm`.
