# Integrating owned-field-relocations-4-20261201

Proposal by FOLLOW (wave 9), 2026-12-01. Base 60005bf87, inventory `.local/coverage30p15/physical`. Proved on the
scratch ROOT `C:/Temp/claude/ffs` after linker-alignment-fill-22, compiled-literal-pools-2 and
compiled-body-trailers-2 were installed there (independent of them: this family writes only `.reloc`). Nothing in
the repository or Git state changed, nothing claimed. LF.

Scripts = batch 3's with `01d` -> `01e` and `owned-field-relocations-3-20261201` -> `owned-field-relocations-4-20261201`.

## Steps

1. Copy `.local/wave9/FOLLOW/proposal/decomp/experiments/owned-field-relocations-4-20261201/` (no proof.json).
2. If the base moved: fresh guarded inventory INV; excluded-reservations.json = sorted VA pairs of other actors'
   active claims + other uninstalled proposals (proposal: the CODE spans of the three other FOLLOW proposals; no
   `.reloc` overlap); `cd decomp/experiments/owned-field-relocations-4-20261201; python discover.py INV`
   (on 60005bf87: `{"fields": 43, "bytes": 86, "skipped": {"claimed": 0, "mixed_or_unowned_field": 2870}}`),
   then pins: `python .local/wave9/FOLLOW/tools/pins_ofr4.py <ROOT>` (batch 3's 9-pin set, renamed).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Relocation words of owned fields, batch 4 (owned-field-relocations-4-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/owned-field-relocations-4-20261201/recovery-targets.json -- python decomp/experiments/owned-field-relocations-4-20261201/verify.py --install
   ```

   Writes `decomp/recovered/owned_field_relocations_01e/chunk_0090f000.asm` (replacing batch 3's row, old_source
   `owned_field_relocations_01d/chunk_0090f000.asm`), proof.json, packs. On scratch: `{"fields": 43, "groups":
   {"owned_field": 86}, "chunks": 1}`; `python verify.py` (installed view) same; `discover.py INV --check` passed;
   `tools/project_manifest.py check` passed.
4. Register the adapter at the top of `storage_adapters()`: the block of batch 3 in
   `.local/wave8/DATAR/registration-DATAR.py.txt` with module `owned-field-relocations-4-20261201`, prefix
   `owned_field_relocations_01e/chunk_`, message "Different installed owned-field relocation 4 chunks".
5. Fresh guarded inventory: +86 B `source_owned_data` (not run by FOLLOW). 6. Ledger: +86 B.
7. SOURCE_DATA.md (relocation words of 43 more owned fields), PROGRESS.md, RECOVERY_HISTORY.
