# Source revision: the pak clear routine in its real unit OSWPak

No byte credit. The accepted row 0x89C664 (save-replay-13, 142 B, the C3 save-state view `TPak.Clear`) moves into one
revision layer whose unit is the real OSWPak with its three classes (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWPak-20261202/README.md)). The builder is the
XTopology revision's (round 231's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/142.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.4` (0x89C16C: TOSWPak's file
table) with the native name and unit, which compiled-typeinfo-tails-45-20261204 then owns through the body's patch.

Owner decisions used: V1 (the declared OSWPersistentClasses, META4's copy) and the invented name of the header record
without TypeInfo (2026-12-01). Note for the integrator: like the template revisions, but the revised row comes from a
C3 layer (save-replay-13, pascal-save-state); source revision v1 allows any recovered_pascal layer. Record v2 cannot
tie the row to its original proof (save-replay-13's proof functions name `map_symbol`/`name`, not `symbol`), so the
revision is recorded with record v3 (tools/recovery_source_revision_history_v3.py, owner decision Q-ANONF-3) and
inventories use inventory v5 (source-revision-record-v3-20261204). The layer keeps its other 53 rows and its source
unchanged. Prepared by ANONB (wave 11, `.local/wave11/ANONB/near/`), staged by ANONG, frozen in a clone by ANONH (wave 13); recorded by the integrator.
