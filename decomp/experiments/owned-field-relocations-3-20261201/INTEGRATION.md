# Integrating owned-field-relocations-3-20261201

Proposal by DATAR (wave 8), 2026-12-01. Proved on the scratch ROOT `C:/Temp/datar/s` (HEAD f0dc7da75) after the four
DATA7 families and initialized-globals-3-20261201 (`.local/wave8/DATAR/tools/chain_ofr3.sh`; logs
`.local/wave8/DATAR/evidence/chain-ofr3.log`, `ofr3-*.log`, `inventory-R.log`). Nothing in the repository was
changed; nothing was claimed.

**111 words, 222 B** of `.reloc`: 96 words of initialized-globals-3 cells (192 B) and 15 of
compiled-interface-declarations parent/self cells (30 B). Guarded inventory: 5,574,436 (`inventory-G.log`) ->
**5,574,658** (`inventory-R.log`), +222 B `source_owned_data`.

Install after the families that own the fields (it selects only words whose field is owned in the inventory it is
given), and after relocation-block-layout-20261130 (committed): the chunk composes over that family's relocation
chunk. If anonymous-dynarray-typeinfo-2 is installed first, rerun step 3 to include the words of its cells.

## Steps

1. Copy the directory (LF; no proof.json).
2. Fresh guarded inventory INV of the integration base (with the field owners installed and registered).
3. `excluded-reservations.json`: sorted `[lo, hi)` VA pairs of other actors' active claims plus the `.reloc` part
   of every active claim (`[]` on 2026-12-01). `cd decomp/experiments/owned-field-relocations-3-20261201`,
   `python discover.py INV` (or `--check` on the proof base), then pins:
   `python .local/wave8/DATAR/tools/pins_ofr3.py <ROOT>` (batch 2's pin set: this family's producer.py,
   physical.py, selection.json, placement.json, discover.py, excluded-reservations.json;
   reachable-operand-relocations-20261126/producer.py; pascal-operand-relocations-20261124/operands.py; nasm.exe).
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Relocation words of owned fields, batch 3 (owned-field-relocations-3-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/owned-field-relocations-3-20261201/recovery-targets.json -- python decomp/experiments/owned-field-relocations-3-20261201/verify.py --install
   ```

   It writes `decomp/recovered/owned_field_relocations_01d/chunk_0090f000.asm`, replaces the relocation row,
   writes proof.json and packs the manifest. Then `python verify.py` (installed view), `discover.py INV --check`
   and `python tools/project_manifest.py check`.
5. Register the adapter at the top of `storage_adapters()` (text in `.local/wave8/DATAR/registration-DATAR.py.txt`,
   prefix `owned_field_relocations_01d/chunk_`, message "Different installed owned-field relocation 3 chunks").
6. Fresh guarded inventory: +222 B.
7. Ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`; SOURCE_DATA.md
   (relocation words of 111 more owned fields), PROGRESS.md, RECOVERY_HISTORY.
