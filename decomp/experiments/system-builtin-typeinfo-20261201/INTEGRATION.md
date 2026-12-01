# Integrating system-builtin-typeinfo-20261201 (optional, owner decision needed)

Proposal by ANON3 (wave 8), 2026-12-01. Independent of the other ANON3 families (other records), but it rewrites the
chunk chunk_00401000 that compiled-typeinfo-library-elements-20261201 also rewrites: install it last, and run the
earlier families' check modes before it (afterwards their direct `verify.py` sees the newer rewrite; the guarded
inventory composes all of them).

Scratch numbers:
* `C:/Temp/anon3/s3` (HEAD 31f326b82 plus compiled-typeinfo-tails-2 and the library module): guarded inventory
  5,577,197 -> 5,577,632 (+435 B, `evidence/s3-inventory-3-system.log`).
* `C:/Temp/anon3/s4` (HEAD b7c9a5eed plus the RealUnits revision, compiled-typeinfo-tails-2 and the library module):
  the same 435 B install and check (`evidence/s4-sys-*.log`).

1. Copy the directory (LF, with `witness/`; no proof.json).
2. Fresh guarded inventory `INV`; refresh `excluded-reservations.json` (active claims of other actors).
3. `python decomp/experiments/system-builtin-typeinfo-20261201/discover.py INV --check` (one System compile, a few
   seconds). Expected `{"records": 18, "fields": 113, "bytes": 435, "refused": [], "mismatches": []}`. If the base
   moved, rerun without `--check` and re-pin: `python .local/wave8/ANON3/tools/pins.py ROOT system-builtin-typeinfo-20261201`.
4. Claim; `python tools/recovery.py run --claim ID --batch decomp/experiments/system-builtin-typeinfo-20261201/recovery-targets.json -- python decomp/experiments/system-builtin-typeinfo-20261201/verify.py --install`;
   then `verify.py` and `python tools/project_manifest.py check`. One chunk rewrite:
   `decomp/recovered/system_builtin_typeinfo_31/chunk_00401000.asm`.
5. Register (text `.local/wave8/ANON3/registration-ANON3-system.py.txt`) at the very top of `storage_adapters()`.
6. Fresh guarded inventory: +435 B. Ledger row (`--experiment .../proof.json --experiment-verifier
   .../proof.json=.../verify.py`, data/metadata). Documentation: SOURCE_DATA.md (the System unit's built-in TypeInfo
   comes from a witness compile of the accepted System.pas), PROGRESS.md, RECOVERY_HISTORY.
