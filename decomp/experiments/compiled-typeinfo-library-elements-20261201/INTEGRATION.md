# Integrating compiled-typeinfo-library-elements-20261201 (optional, owner decision needed)

Rule module of compiled-typeinfo-tails-2-20261201 (ANON3, wave 8). Install only if the owner accepts anonymous
TypeInfo records that installed layers take from the pinned library DCUs (README). It must come after
compiled-typeinfo-tails-2-20261201 (it imports that family's pinned elements.py, and on a base without version 2 it
would select version 2's records too).

Scratch numbers: on `C:/Temp/anon3/s3` (HEAD 31f326b82 plus version 2) the guarded inventory goes 5,576,918 ->
5,577,197 (+279 B, `evidence/s3-inventory-2-library.log`); on `C:/Temp/anon3/s4` (HEAD b7c9a5eed plus the RealUnits
revision and version 2) the module selects and installs the same 279 B (`evidence/s4-lib-*.log`, shipped outputs).

1. Copy the directory (LF; no proof.json).
2. Fresh guarded inventory: `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`;
   refresh `excluded-reservations.json` (active claims of other actors).
3. `python decomp/experiments/compiled-typeinfo-library-elements-20261201/discover.py INV --check --workers 2`.
   Expected `{"paired": 7, "fields": 50, "bytes": 279, "kinds": {"tkEnumeration anonymous": 175, "tkSet": 4,
   "tkArray anonymous": 84, "tkRecord": 16}, "layers": 2, ...}`. If the base moved: rerun without `--check`,
   review, and re-pin with `python .local/wave8/ANON3/tools/pins.py ROOT compiled-typeinfo-library-elements-20261201
   decomp/experiments/compiled-typeinfo-tails-2-20261201/elements.py`.
4. Claim; `python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-library-elements-20261201/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-library-elements-20261201/verify.py --install --workers 2`;
   then `verify.py` (view) and `python tools/project_manifest.py check`.
5. Register (text `.local/wave8/ANON3/registration-ANON3-library.py.txt`) at the very top of `storage_adapters()`,
   above version 2's block.
6. Fresh guarded inventory: +279 B. Ledger row with `--experiment .../proof.json --experiment-verifier
   .../proof.json=.../verify.py` (data/metadata). Documentation as for version 2, naming the library DCU origin.

Composition: system-builtin-typeinfo-20261201 (ANON3, optional) rewrites the same chunk chunk_00401000 after this
module; run this module's check mode before that install (afterwards its direct verify.py stops at "Field outside
opaque reads", while the guarded inventory composes both through the adapters).
