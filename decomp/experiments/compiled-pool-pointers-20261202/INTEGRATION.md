# Integrating compiled-pool-pointers-20261202

Proposal by POOLS (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/pools/s`: manifest and `recovery/` of
local main 4db42f7f6 ("Round 345") expanded by `git archive`, a real copy of HEAD's `tools/`, real copies of the
mutable files, junctions to HEAD-tracked entries elsewhere (`.local/wave10/POOLS/tools/mkscratch.py`, chain
`.local/wave10/POOLS/tools/chain.sh`). Nothing in the repository, Git state or coordination branch was changed and
nothing was claimed. All files are LF. Logs: `.local/wave10/POOLS/evidence/final/`.

Rules used: owner decision B6 (resourcestring content binding) for the `resstring` and `resstring_cell` bindings;
otherwise only accepted correspondences (link-proof patches, installed entries, MAP publics of the fresh compile,
owned typed constants with identical extent/bytes). See README.md.

## What it adds (scratch)

**37 rows, 1,472 B** of CODE literal pools in 10 pieces read by 6 layers (FRAG's "pointer tables in pools"):

| piece | bytes | owned | reader layer / function |
| --- | ---: | ---: | --- |
| 00412CB9 | 239 | 239 | pascal-fast-rtl-123 Initialization (SysUtils `_InitResStrings` table) |
| 00412DA8 | 484 | 476 | pascal-fast-rtl-123 Initialization |
| 00440F9C | 102 | 80 | pascal-vcl-window-graphics Initialization |
| 00445DE8 | 380 | 376 | pascal-vcl-window-graphics Initialization (descriptor table) |
| 00448F6E | 126 | 92 | pascal-vcl-window-graphics Initialization |
| 0047DE0D | 19 | 11 | pascal-vcl-window-graphics Initialization |
| 00485FE4 | 148 | 144 | pascal-fast-vcl-129 Initialization |
| 005B136E | 78 | 42 | pascal-network-indy-20261115 Initialization |
| 008921EB | 13 | 8 | pascal-game-template-bodies-277 GB00892270_G6 |
| 008DFD41 | 95 | 4 | pascal-game-template-bodies-300 GB008DFDA0_OUT3 |

297 pointer cells (1,188 B) by rule: `object` 120 cells / 480 B (SysUtils.ExceptMap, ErrorMap, FormatErrorStrs,
ExtCtrls.ColorToPretyName, Menus.MenuKeyCaps, Dialogs.ButtonCaptions, IdComponent.IdStati), `resstring_cell` 87 /
348 B, `resstring` 46 / 184 B, `object_patch` 34 / 136 B (SysUtils.DefCalendarNames), `patch` 10 / 40 B; plus
284 B of count dwords and fill reproduced by the compile. Left native (240 B, `refused.json`): 51 cells whose
target is not owned (import cells of Indy/VCL resourcestrings not yet owned, HintWindowClass, template targets),
1 descriptor with a non-unique text, 1 cell across a piece end, 6 B of differing fill lead-ins, and two small
template pieces (005413AE: relocated cells differ between the images; 00848566: the compiled piece lies outside the compiled image).

Guarded inventory v4 on the scratch: 5,588,862 -> **5,590,334 (+1,472 B)**, `current_view_adapters` 14 -> 15.

## Independence

Own chunk prefix `compiled_pool_pointers_32/chunk_`, own adapter; rows are CODE literal-pool bytes only, disjoint
from compiled-literal-pools-20261201 / -2- (those take pieces the compile reproduces exactly; this family takes only
pieces that hold a relocated dword and differ). No row overlaps a mixed-build route producer: discover.py removes
EPSILON2 and ComCtrls.DownMessage (`route_producers`, as initialized-globals-4-20261201 census) and verify.py
refuses any row over them. Owners consulted (pinned evidence proofs): delphi-sysutils-and-buttons-initial-arrays-20261124,
delphi-resource-array-initial-storage-20261124, delphi-extctrls-color-storage-20261122,
linked-resource-descriptors-20261128, initialized-globals-4-20261201. If one of them is retired or re-proved, rerun
step 3 (the recorded owners and pins change).

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/compiled-pool-pointers-20261202/` from `.local/wave10/POOLS/proposal/` (LF). Do not copy
   a proof.json; the install writes it.
2. Fresh guarded inventory INV of the base:
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
3. If the base moved past 4db42f7f6: refresh `excluded-reservations.json` (VA spans `[start, end)` of active claims
   of other actors and of other uninstalled proposals; `[]` on the proof base), then

   ```
   set C3_TMP=<short scratch dir>
   python decomp/experiments/compiled-pool-pointers-20261202/discover.py INV --workers 2 --report <dir>/refused.json
   python .local/wave10/POOLS/tools/pins.py .
   ```

   (7 layer compiles with MAP, about 2 minutes uncached; `--cache DIR` keeps them.) On the proof base this prints
   `{"layers_compiled": 8, "rows": 37, "bytes": 1472, "layers": 6, "cells_by_rule": {"object": 480, "resstring_cell": 348, "patch": 40, "object_patch": 136, "resstring": 184}, "refused_bytes": 240, "exact_piece_bytes": 0}`
   and reproduces the proposal's selection.json, bindings.json, layers.json, recovery-targets.json and
   inputs-sha256.json byte for byte (`discover.py INV --check` passes). pins.py hashes compiled-literal-pools-2's pin
   set (with this directory's files instead of its own), the literal-pools discover.py, setdown_data.py,
   source-data.json and every `evidence` proof of bindings.json.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Literal-pool pointer tables (compiled-pool-pointers-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-pool-pointers-20261202/recovery-targets.json -- python decomp/experiments/compiled-pool-pointers-20261202/verify.py --install --inventory INV --workers 2
   ```

   Expected output (scratch): `{"fields": 37, "groups": {"literal": 1472}, "chunks": 8}` and
   `{"bytes": 1472, "witness": {"layers": 6, "rows": 37, "cells_by_rule": {"object": 480, "resstring_cell": 348, "patch": 40, "object_patch": 136, "resstring": 184}}}`.
   Rewritten chunks (new sources `compiled_pool_pointers_32/chunk_<va>.asm`): 00411001 (was compiled_body_heads_31),
   00431002 and 008d1034 (compiled_interface_declarations_30), 00441002, 00471002, 00481002 (compiled_typeinfo_tails_31),
   005b1012 (compiled_typeinfo_tails_30), 00891032 (vmt_method_slots_31a). If another family installed before this
   one rewrote one of these chunks, the install composes on top of it (peeling); rerun steps 2-4 in that order.
   `python tools/project_manifest.py check` must pass; `verify.py` without arguments (the ledger verifier) passes.
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text in
   `.local/wave10/POOLS/registration-POOLS.py.txt`):

   ```python
       compiled_pool_pointers_20261202 = 'compiled-pool-pointers-20261202'
       if any(r['source'].startswith('compiled_pool_pointers_32/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_pool_pointers_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled pool-pointer chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_pool_pointers_20261202, adapter
           return
   ```

6. Fresh guarded inventory: expected the base numerator + 1,472 B, 37 rows with evidence
   `decomp/experiments/compiled-pool-pointers-20261202/proof.json`; `current_view_adapters` + 1 (no source revision
   involved). On the scratch: 5,588,862 -> 5,590,334.
7. Ledger (`--experiment decomp/experiments/compiled-pool-pointers-20261202/proof.json --experiment-verifier
   decomp/experiments/compiled-pool-pointers-20261202/proof.json=decomp/experiments/compiled-pool-pointers-20261202/verify.py`).
8. Documentation: SOURCE_DATA.md (eliminated: these pool bytes no longer come from the original image; remaining:
   the refused cells and pieces listed in README "Not covered"; pending: full EXE checkpoint, source-edit build,
   runtime), PROGRESS.md, RECOVERY_HISTORY.

## Negative tests (scratch, `.local/wave10/POOLS/tools/negtests.py`, re-pinned tampering)

Each test tampers a family input consistently, re-pins (so the refusal comes from the semantic check, not the
pins), runs `verify.py` and restores the files. 9/9 refused (`.local/wave10/POOLS/evidence/final/negtests.txt`):

| tamper | refusal |
| --- | --- |
| object cell target + 4 (unrecorded address) | Unrecorded ownership query |
| object cell given another owned object's target | Binding not re-derived (offset differs) |
| two resourcestring import cells swapped | Binding not re-derived (descriptor texts differ) |
| descriptor cell moved to the next descriptor | Unrecorded ownership query |
| patch cell retargeted | Binding not re-derived (patch binds C elsewhere) |
| a count byte changed | Row not reproduced by the fresh compile and bindings |
| a cell dropped from bindings.json | Unbound or extra pointer cells |
| recorded owner size changed (`--inventory`) | Owner differs in the inventory |
| an owner evidence proof unpinned | Owner evidence is not pinned |

After the tests `verify.py` passes again on the installed scratch (`recheck-after-tests.log`); `verify.py
--inventory` with the after-install inventory passes too (`recheck-inv1.log`).

## Scratch note

The v4 inventory resolves its ROOT through `Path(__file__).resolve()`: on a junction scratch,
`index-split-views-20261201` must be a real copy (like `source-revision-views-*`), otherwise the inventory reads the
main checkout. The base inventory 5,588,862 was taken before that fix (it read the main checkout at HEAD 4db42f7f6);
the after-install inventory ran fully on the scratch and equals it + 1,472.
Likewise discover.py takes the manifest from compiled-literal-pools-20261201's `manifest_view()` (its ROOT; in the
repository the repository itself, peeling that family's chunk rewrites, which only merges opaque reads around bytes
the inventory already marks as owned). On the scratch that read the main checkout at HEAD 4db42f7f6 before any
working-tree change; verify.py reads the manifest of its own ROOT, and the install, recheck and after-inventory
ran on the scratch manifest.
