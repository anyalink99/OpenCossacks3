# Integrating compiled-typeinfo-tails-4-20261202

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s` (HEAD 87fa9ce6b, deliverable 1
installed, then the source revision game-template-bodies-XTopology-20261202 frozen; `.local/wave10/ANONU/tools/mkscratch.py`).
Logs: `.local/wave10/ANONU/evidence/xtop-ctt4-*.log`. The repository, Git state and coordination branch were not
changed and nothing was claimed. The guarded inventory was not run on scratch (it refuses revision layers that the
Git-built record v2 does not hold); discovery read the HEAD inventory with batch 3's 38 B marked owned
(`C:/Temp/anonu/inv4b`, `tools/invmask.py`).

Order: the source revision game-template-bodies-XTopology-20261202 first (its INTEGRATION.md: freeze, commit, record
v2, views), then this family. Without the revision this family selects 0 B. It is independent of batch 3 (other
records, other chunk), but was proved after it.

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.6`, `.8`, `.9` and `.11` are paired by the body's patches (version 1's rule), `.5`, `.7` and `.01` as
their element records, all held to batch 2's whole-record rule; TXNeighbour by version 1's name rule.

## Steps

1. Copy the directory from `.local/wave10/ANONU/proposal/decomp/experiments/compiled-typeinfo-tails-4-20261202/`. All
   files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-4-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-4-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 263, "witnesses": 58, "layers_compiled": 231, "paired": 8, "fields": 60, "bytes": 256,
   "kinds": {"tkRecord": 16, "tkDynArray anonymous": 240}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the
   target and layer counts move with the base; the selection must not; at HEAD 93ef81fe6 after deliverable 1 it
   passed unchanged with `"targets": 243, "witnesses": 56, "layers_compiled": 181`, `evidence/rebase/ctt4-*.log`). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with `python .local/wave10/ANONU/tools/pins.py ROOT compiled-typeinfo-tails-4-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 4: XTopology .5-.11 and TXNeighbour from the XTopology revision (compiled-typeinfo-tails-4-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-4-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-4-20261202/verify.py --install --workers 2
   ```

   Expected (scratch, 38 s): `{"bytes": 256, "kinds": {"tkRecord": 16, "tkDynArray": 240}, "witness": {"layers": 1,
   "records": 8, "placements": 10, "element": 3}}`; one chunk rewrite
   `decomp/recovered/compiled_typeinfo_tails_4_31/chunk_007d1027.asm` (it replaces batch 2's
   `compiled_typeinfo_tails_31/chunk_007d1027.asm` in the manifest; `prior_manifest` restores it).
6. `python decomp/experiments/compiled-typeinfo-tails-4-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU/registration-ANONU-ctt4.py.txt`; the same block as batch 3's with `4`).
8. Fresh guarded inventory. Expected: +256 B (5,583,957 -> 5,584,213 after deliverable 1 on 93ef81fe6; scratch chain
   total 5,584,289 after deliverable 3, `evidence/rebase/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-4-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-4-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-4-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families: the unowned bytes between the new records (the self-pointer
    gaps 0x7D9E41..0x7D9E43 and between records, and 0x7D9F3F..) may become eligible.
11. Documentation: SOURCE_DATA.md (eliminated: XTopology `.5`..`.11` and TXNeighbour's tail now come from the compile
    of the XTopology revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.
