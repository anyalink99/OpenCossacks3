# Handoff to FG2: finish the niotid branch integration (no publication)

Branch `work/FG/niotid-integration-20261124` = local `main` of FG at 2fb94cab plus this
file. It sits on top of the published `origin/main` a081764d (rounds 60–69) and integrates
`origin/work/niotid/rtl-vcl-scan-20261124` (6ed60e6f):

| Commit | What | Bytes |
|---|---|---:|
| b444b400, 5ce32e31 | branch code: 53 Pascal layers, 41 experiments, 82 bodies | 18,664 |
| 8eae3374 | branch initial-state data: 54 new chunks, 6 data experiments (+3 resource experiments as references), locale initializer (1 body), prefixes in `physical/inventory.py` | 1,030 + 344 |
| 2fb94cab | `niotid-chunk-fields-20261124`: 438 branch string/typed/operand fields composed on the published chunk rows, new top step in the ownership chain | 7,182 |

What already passes on this tree:

- `python tools/recovery.py preflight`: 54 new layers, 83 bodies, 20,099 published bodies preserved;
- `python tools/recovery.py ledger --check`: current (20,182 bodies, 1,990,448 bytes);
- `python tools/project_manifest.py check`;
- ownership inventory: `python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/inv`
  → 3,130,486 / 5,768,048 bytes (54.273%);
- mixed build, exact: `decomp.py mixed build --project recovered` with `C3_NASM` set → SHA-256 1a88936e…
  (whole file byte-identical, 305 chunks);
- 41 of the branch's code verifiers and the locale initializer verifier;
- `python decomp/experiments/niotid-chunk-fields-20261124/verify.py`.

## What is left (light work only; do not run the checkpoint or publish)

### 1. Fresh data verifiers (blocks publication)

Validation (`validation-fast-119`) runs the verifier of every experiment that is new in
`recovery/accepted.json`. Four data experiments from the branch are registered there and fail on
this tree:

- `delphi-resource-array-initial-storage-20261124`
- `delphi-sysutils-and-buttons-initial-arrays-20261124`
- `delphi-sysutils-calendar-file-constants-20261124`
- `delphi-sysutils-pe-initial-state-20261124`

Their `verify.py` (check mode) re-derives `proof.json` and requires `after == project`, where
`after` = project chunks without its own rows + its rows appended last. Two problems:

1. their proofs embed hashes of inputs as they were on the branch (some files differ on this tree);
2. with several such experiments, only the last-installed one can have its rows at the end.

Choose one, and document the choice in each experiment's README (do not weaken any assertion):

- **A (preferred): re-freeze on this tree.** For each experiment in install order: remove its rows
  from the manifest, its `asm/<prefix>*.asm` files and its `proof.json`, run `verify.py --install`,
  then `python tools/project_manifest.py pack`. The check-mode equality then holds only for the
  last one; change the comparison to "the project's rows of this experiment equal the derived ones
  and the remaining rows equal `prior`" (order-insensitive for other experiments' rows) as a new
  version of the check, keeping every other assertion.
- **B: register them as data-only.** They own no ledger functions; their bytes are owned through
  the physical inventory adapters (`physical.py`), which pass. Remove them from
  `recovery/accepted.json` `experiments`/`experiment_verifiers` with `python tools/recovery.py ledger`
  (ledger regeneration), and make sure `preflight` still passes. Only if A is impractical.

Then run all new verifiers (list below) and make sure each prints its success line.

### 2. Resource import tables (optional, about 1.6 KB)

Not integrated: `delphi-sysutils-resource-import-storage`, `delphi-dialog-resource-import-storage`,
`delphi-vcl-caption-and-hint-imports`, `delphi-library-resource-table-storage` (their files are
here only as references). The branch rendered them by rewriting base asm files
(`asm/00_00411001_sysutils_imports.asm`, `…_dialog_resources.asm`, `…_library_resources*.asm`,
`…_vcl_imports.asm`, `…hdr_glsl_library_resources.asm`), while the published chain still pins the
base files under `class_reflection_*`. To add them, compose like `niotid-chunk-fields-20261124`:
three-way merge base asm → branch asm onto the current `asm/class_reflection_<va>.asm` into a NEW
file (`git merge-file`; 4 of these chunks have textual conflicts), a new top step whose
`prior_manifest` maps the new rows back (by row hash), and owners that check the image bytes.

### 3. Re-check and commit locally

```
python tools/project_manifest.py check
python tools/recovery.py ledger --check
python tools/recovery.py preflight
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/inv
C3_NASM=decomp/recovered/tools/nasm.exe python decomp/decomp.py mixed build --project recovered
git checkout -- decomp/recovered/build decomp/recovered/pascal-camera-*/build   # build rewrites tracked artifacts
```

Commit on this branch. Do not publish, do not push to `main`; FG integrates and publishes.

## Environment notes

- Verifiers pin `derived/cossacks_idr.map` by its committed bytes; the working copy has CRLF
  (autocrlf). Before running verifiers: `git show HEAD:derived/cossacks_idr.map > derived/cossacks_idr.map`,
  afterwards `git checkout -- derived/cossacks_idr.map`.
- The build needs Borland C++ 5.0 for zlib: `.local/tools/bc50` (pinned hashes; a matching copy
  existed in `.local/delphi-library-control-series/zlib-isolated/bc50`) or `COSSACKS_BC50_ROOT`.
- Verifier list files written on Windows have CRLF: strip `\r` before `while read`.
- New experiments to verify (names): see `git diff --name-only origin/main -- recovery/accepted.json`
  and `python -c` over `recovery/accepted.json` `experiments` minus those in `origin/main`.

## Result from FG2 (local commit, not pushed)

Task 1 done with option A; task 2 (resource import tables) not started.

- The four data verifiers failed only because their rows were not last in the manifest. Their
  input hashes matched this tree. Each check is now version `own-rows-v2` (field `check` in
  `proof.json`): the experiment's own rows must equal the derived rows and the remaining rows
  must equal `prior`. Every other assertion is unchanged. Each README records the choice.
- Re-freeze in install order: remove own rows, `asm/<prefix>*.asm` and `proof.json`, run
  `verify.py --install`, assert that the re-derived rows and asm are byte-identical, and put the rows
  back at their original position. `project.json` and the packed manifest stay byte-identical, so
  `pack` was not needed. In the proofs only the `verify.py` input hashes and `check` changed.
- Cascade of pinned hashes: `delphi-vcl-initial-window-storage` and
  `delphi-vcl-ordinal-and-initial-state` pin `delphi-resource-array-…/verify.py` (it is imported
  as a library). Both were re-frozen the same way; only that input hash changed.
  `delphi-sysutils-locale-initializer/inputs-sha256.json` pins the pe-initial-state proof: that hash
  was updated, and its check recomputes every pin and passes.
- Not changed: `delphi-rtl-vcl-procedure-literals` (reference only, not in the ledger) pins the
  vcl-initial proof. Its verifier already failed on this tree before these changes
  (`install_plan`: `key not in before`). `delphi-vcl-initial-window-storage` check mode still has
  the old "rows last" form; it is not in the ledger, and inventory checks it through `physical.py`.

Checks on this tree: all 47 new verifiers (46 from the ledger plus `niotid-chunk-fields`) pass;
`project_manifest.py check` passes; `ledger --check` reports current (20,182 bodies, 1,990,448
bytes); `preflight` passes (54 layers, 83 bodies, 20,099 preserved); inventory passes with
3,130,486 / 5,768,048 bytes (54.273%).

Mixed build (`C3_NASM` set) passes with whole-file byte exactness: SHA-256 1a88936e…, 5,768,048
bytes, 305 chunks, the same hash as `decomp/game/cossacks.exe`. The build-rewritten tracked
artifacts were restored afterwards. Compilers: Borland C++ 5.0 from the pinned
`earthsiege2/borland-cpp-ide` archive (archive SHA-256 matches; extracted with `extract_tools`
into `.local/tools/bc50`), and BCC32 5.6 from `bcb_6_ent_en_disk1.iso` (Embarcadero; ISO SHA-256
93a7052c…, `bcc32.exe` b6132ef6… matches the pin) under `.local/tools/bcb6/…/CBuilder6/{Bin,Include}`.
Environment note: with a long worktree path, DCC32 crashes (0xC0000005, no output) on the Dialogs
carrier because of its search paths. This tree was moved to `C:\ni24`.
