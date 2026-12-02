# Integrating initialized-globals-8-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s` (local main 91d7939b2 with the
LITS families installed before it, inventory inv5; independent of them: new DATA rows only). Nothing in the
repository or Git state was changed, nothing claimed. LF.

Files: initialized-globals-7-20261202's data.py / discover.py / physical.py / verify.py with the batch name, chunk
prefix `initialized_globals_8_01/`, spec names `initialized_globals8_`, scratch dir `C:/Temp/lits/ig8c`; plan.py =
batch 7's with `layers` / `compile_layer` for the base Pascal layer (README.md). It also needs batch 7's files only
as a template (no import of batch 7).

New DATA chunk rows `initialized_globals_8_01/008f4d50.asm` (cBBPlans + cDirPlan, 120 B) and `008fb458.asm`
(cListBegin + cListEnd, 5 B); no existing chunk rewritten.

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/initialized-globals-8-20261202/`.
2. Fresh guarded inventory INV.
3. `python decomp/experiments/initialized-globals-8-20261202/discover.py INV --workers 1 --check` (one compile).
   Proof tree: `{"targets": 6, "layers_compiled": 1, "pointer_bytes_by_rule": {}, "objects": 4, "fields": 4, "bytes": 125, "pointers": 0, "layers": 1, "mismatch_bytes": 0}`.
   If the base moved, run without `--check` and rewrite inputs-sha256.json with `.local/wave11/LITS/tools/pins_ig8.py <root>`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 8: typed constants of the base Pascal layer (initialized-globals-8-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-8-20261202/recovery-targets.json -- python decomp/experiments/initialized-globals-8-20261202/verify.py --install --inventory INV --workers 1
   ```

   Scratch: `{"bytes": 125, "fields": 4, "pointer_bytes": 0, "chunks": 2, "witness": {"layers": 1, "objects": 4, "placements": 0}}`;
   manifest check passed.
5. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-ig8.py.txt`, the
   batch 5/7 block with prefix `initialized_globals_8_01/`).
6. Fresh guarded inventory: +125 B; `verify.py --inventory INV2` must pass.
7. Ledger and documentation (SOURCE_DATA.md next to batches 1-7). Owner check: compile route of the base layer
   (compile_workspace with fixed_image's defaults); no new binding rule; no owner records.

Expected bytes: 0x8F4D50..0x8F4DC8 `00000000 01000000 ... ` (cBBPlans 6x4 Integers, cDirPlan 6 Integers; selection.json),
0x8FB458 `018d4000`, 0x8FB45C `00`.

## Final re-proof (14:20, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 (after round 348, compiled TypeInfo 9/10 and the XDScriptSteamAPP/XPath revisions),
guarded inventory finv0 5,594,577: `discover.py finv0 --check` reproduced every file of this proposal unchanged, pins
matched, `verify.py --install --inventory finv0` passed and the manifest check passed; the installed view
(`verify.py --inventory finv2`) is in `.local/wave11/LITS/evidence/final/chain.log` together with the other LITS
families (`.local/wave11/LITS/tools/chain6.sh`, `chain7.sh`).
