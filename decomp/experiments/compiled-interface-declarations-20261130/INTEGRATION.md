# Integrating compiled-interface-declarations-20261130

## Wave 8 rebase (DATAR, 2026-12-01): current base

Re-proved on the scratch ROOT `C:/Temp/datar/s`: manifest and `recovery/` of the committed HEAD f0dc7da75
(origin/main bd75a9cf9 + coverage map, rounds 327-329, alignment fill batch 21, compiled literal pools), with the DATA7 families installed in the order witness-3,
interface declarations, sub-table placement, thunk targets (`.local/wave8/DATAR/tools/chain_d7.sh`, logs in
`.local/wave8/DATAR/evidence/`). DATA6's families are committed on this base, so the DATA6 steps below are already
done. **430 B**; guarded inventory 5,573,426 -> 5,573,856 (`inventory-I.log`). Same 9 interfaces, 72 fields as on the wave-7 base; selection unchanged, 802 pins (`pins_rule.py`). `discover --check` reproduces the selection after the install, and
the installed view verify passes. No byte of this family lies on a mixed-build route producer (EPSILON2 0x8F4BD8+4,
ComCtrls.DownMessage 0x8F39F0+8): all its rows are outside DATA.


Proposal by DATA7 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d7/s` only (manifest of HEAD
d80890d93, DATA6's three families and class-metadata-witness-3 installed first). Nothing in the repository, Git
state or coordination branch was changed; nothing was claimed.

## What it adds (scratch)

9 interface TypeInfo records, 72 fields, **430 B**: IFilterGraph, IGraphBuilder, IMediaControl, IMediaPosition,
IBasicVideo, IVideoWindow (declared DirectShow9), IShellFolder, IAutoComplete (official ShlObj), IDesignerNotify
(official Classes). Roles: GUID 144, unit name 94, name 81, parent 36, self cell 24, method counts 36, flags 9,
kind 6. 3 affected chunks (`decomp/recovered/compiled_interface_declarations_30/`). No mismatch, no refusal.
Not paired: IInterface/IDispatch (System), IDSDebugger (installed under another unit name).

## Steps (integrator, under the normal claim)

1. Install DATA6's families (and, if accepted, class-metadata-witness-3; this family does not depend on it). Copy
   the directory from the proposal (LF; keep `declarations/`, `witness/`; no proof.json). It needs
   `compiled-typeinfo-tails-20261130/{describe,plan}.py` (installed with DATA6 family 1).
2. Fresh guarded inventory INV.
3. `set C3_CLASS_WITNESS_STORAGE=<short existing dir>` and
   `python decomp/experiments/compiled-interface-declarations-20261130/discover.py INV --check` (one compile, a few
   seconds). If the base moved, run it without `--check`, review, and regenerate the pins with
   `python .local/wave7/DATA7/tools/pins_rule.py ROOT compiled-interface-declarations-20261130 decomp/reference/delphi7/Source/Rtl/Win/ShlObj.pas decomp/reference/delphi7/Source/Rtl/Common/HelpIntfs.pas decomp/reference/delphi7/Source/Rtl/Common/Classes.pas decomp/reference/delphi7/manifest.json`
   (this family's files with subdirectories, except verify.py/README/INTEGRATION/proof/targets/tests; the upstream
   candidates; compiled-typeinfo-tails' describe.py and plan.py; and the non-family keys of compiled-typeinfo-tails'
   inputs-sha256.json: editor-type-declarations producer/physical/verify, carrier compilers, DCC32, Delphi 7
   library, NASM).
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Interface TypeInfo declarations (compiled-interface-declarations-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-interface-declarations-20261130/recovery-targets.json -- python decomp/experiments/compiled-interface-declarations-20261130/verify.py --install
   ```

   Then the installed view `verify.py` and `python tools/project_manifest.py check`.
5. Register the adapter above the class-metadata-witness-3 block (text in
   `.local/wave7/DATA7/registration-DATA7.py.txt`, prefix `compiled_interface_declarations_30/chunk_`, message
   "Different installed compiled interface chunks").
6. Fresh guarded inventory: +430 B (scratch: `inventory-W.log` 5,540,925 -> `inventory-I.log`).
7. Ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`; SOURCE_DATA.md
   (new description: DirectShow9 declaration unit; official ShlObj/Classes interface declarations compiled from the
   reference source), PROGRESS.md, RECOVERY_HISTORY.

## Scratch evidence (`.local/wave7/DATA7/evidence/`)

`ci-discover.log`, `ci-pins.log`, `ci-install.log`, `ci-view.log`, `ci-discover-check.log`, `ci-edit-tests.log`:
editing DirectShow9.pas is refused until declarations.json records it; with the pin, an added method changes
exactly IMediaControl's method count (9 -> 10, no longer native) and a changed IID exactly IGraphBuilder's GUID.
Note: `discover.py --check` first failed after the install (it imported compiled-typeinfo-tails' physical.py
instead of its own to peel the installed chunks); the fix loads this family's physical.py by path, the pins were
regenerated and the installed view and `--check` then passed (`my-chain2.log`).

## Review points

* DirectShow9.pas is a transcription of the DirectShow SDK definitions, not a file of the game's sources. The image
  checks name, unit, parent, IID, flags and method count; the parameter lists are not evidenced (no method RTTI).
* Official units are compiled from `decomp/reference/delphi7/Source` (provenance `upstream`, the reference
  manifest pins them). Classes.pas is recompiled inside the witness only; its DCU is not used there.
* Pending: full EXE checkpoint, source-edit build and runtime.
