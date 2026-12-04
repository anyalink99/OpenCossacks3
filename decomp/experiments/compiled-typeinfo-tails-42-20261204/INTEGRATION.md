# ANONG (wave 13) integration notes

## Record v3 tool (Q-ANONF-3) and why inventory v5 / data checks v5 come with it (clone C:/Temp/w13-ANONG, b22966cbe)

Files: tools/recovery_source_revision_history_v3.py, tools/test_recovery_source_revision_history_v3.py (12 tests,
pass), decomp/experiments/source-revision-record-v3-20261204/{inventory.py, check_data.py, README.md}.

Why the two wrappers are strictly needed (not a new rule): the guarded inventory v4
(source-revision-views-20261201/inventory.py) and data checks v4 (same dir, check_data.py) import
tools/recovery_source_revision_history_v2.py by name and call its check_record on the record. Record v2's check_record
refuses any recorded revision of a C3 layer ("Unexpected original proof" for save-replay-20-storage, KeyError
'symbol' for save-replay-13) - that refusal is exactly what Q-ANONF-3 fixes in v3. So once such a revision
(XTopZone, OSWPak; NOT the XRecordPackage revision) is recorded, inventory v4 cannot run on the tree at all. The only
way to use record v3 without editing pinned files is a wrapper that executes the pinned v4 unchanged and rebinds its
`history` name to record v3. The wrappers contain no check of their own and relax nothing:
- inventory v5 executes inventory v4 from its verified bytes (SHA-256 170facca...f950ed pinned in the file; refuses
  on mismatch), rebinds only `history` (v4's and v3's) to record v3, and ADDS the v3 tool and itself to the inputs
  pinned in every inventory's input_sha256 (more pins, none removed); all views/adapter/frozen-inventory checks are
  v4's/v3's/v2's code unchanged;
- data checks v5 executes data checks v4 from its verified bytes (SHA-256 efd3598a...f705b pinned), rebinding only the
  v2 sequence's HERE (to inventory v5) and `history` (to record v3), as v4 itself did over v3.
- Record v3 pins tools/recovery_source_revision_history_v2.py by SHA-256 (932e5172...1a25; v2 pins v1's code); its
  check_record is v2's with exactly the two approved changes (proof path must be an experiment proof named by the
  row's ledger entry, proof module = its directory; symbol|map_symbol|name); on the current tree it returns v2's
  summary exactly (test). No old file (v1/v2 tools, inventory v2/v3/v4, data checks v2/v3/v4, record files, views
  files) is modified.
- Task 1 (XRecordPackage revision + its tails batch) does NOT need v3 or v5: it is a template-round row; inventory v4
  is used there. v3/v5 are needed only for the C3-layer revisions (XTopology .2/.3, OSWPak .4, later XWorld .2,
  XPathTypes .1/.2, XDMScript ...).
- Pending (not done): route publication history inventory and route runner counterparts (see the v3 README).

## ANONG-1: XRecordPackage source revision (0 B) + compiled-typeinfo-tails-42-20261204 (+39 B) (task Q-ANONF-1)

Proved in C:/Temp/w13-ANONG, branch work/anong2, on main ceedcd620 (ctt41 installed), WITHOUT claims; record v2 tool
and inventory v4 (no record v3 needed: the revised row is a template-round row). Logs in this directory
(rev-xrecordpackage2.log, record-xrp.log, ctt42-*.log, inv logs C:/Temp/w13-ANONG-inv/).

Clone commits (in order): 6d69d6870 + c53219771 (sources + READMEs, new files only:
decomp/experiments/game-template-bodies-XRecordPackage-20261204/, decomp/recovered/pascal-game-template-bodies-XRecordPackage-20261204/),
dae860b03 (freeze), 4d01cdc44 (record v2, 33 joined), 4fd6c3c28 (views v2), df5302e94 (batch 42 experiment),
1c7591b6f (clone-only install, REVERTED by the following revert commit; do not cherry-pick). 5198911c6 is the record v3
tool (separate deliverable ANONG-2; independent of ANONG-1).

Claims (INTEG6 from main):
| Step | Command |
| --- | --- |
| A | `python tools/recovery.py claim --actor FG --task "Source revision: TXPackage.Destroy in its real unit XRecordPackage (1 accepted body)" --resource source-revision-XRecordPackage-FG` |
| B | `python tools/recovery.py claim --actor FG --task "Compiled TypeInfo batch 42: XRecordPackage .3 from its revision (compiled-typeinfo-tails-42-20261204)" --ownership "Compiled TypeInfo batch 42: XRecordPackage .3, compiled-typeinfo-tails-42-20261204" --range 5b3c1c:5b3c43` (0x5B3C1C..0x5B3C43 end-exclusive, 39 B) |

Steps on main (as ANONF's INTEGRATION.md, one revision):
1. cherry-pick 6d69d6870, c53219771; freeze under claim A (`recovery.py run --claim A --maintenance -- python
   decomp/experiments/game-template-bodies-XRecordPackage-20261204/verify.py --freeze`, then verify, audit_inputs,
   check_frozen, project_manifest pack/check, ledger, native-index generate, preflight). Expected: 1 fn / 51 B
   (0x5B3DA0 from round 96), audit 1 layer 0 refused, ledger unique 27,779 / full 3,810,023 unchanged, preflight passed.
2. record v2 build + check (v2 tool), views v2 (`views.py ROOT N N-1 game-template-bodies-XRecordPackage-20261204
   BASIS`; on the clone base the new group was compiled-typeinfo-tails-41-20261203; on main it also lists whatever
   was registered after ctt41, e.g. class-metadata-witness-12); guarded inventory v4 unchanged (clone: 5,601,496).
3. batch 42: `git checkout <clone revert commit> -- decomp/experiments/compiled-typeinfo-tails-42-20261204`; tests.py
   (5); discover.py INV --check --workers 1 (clone: targets 157, paired 1, fields 8, bytes 39, 0 mismatches; re-pin
   with .local/wave10/ANONU2/tools/pins.py if "Different"); install under claim B:
   `recovery.py run --claim B --batch decomp/experiments/compiled-typeinfo-tails-42-20261204/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-42-20261204/verify.py --install --workers 1`
   (expected `{"bytes": 39, "kinds": {"tkDynArray": 39}, "witness": {"layers": 1, "records": 1, "placements": 2}}`,
   1 chunk under decomp/recovered/compiled_typeinfo_tails_42_31/); verify.py; project_manifest check; register
   `registration-ANONG-ctt42.py.txt` at the top of storage_adapters(); guarded inventory +39 B.
Owner decisions used: Q-ANONF-1 (EXPackageRead from sibling builds; VAs in the experiment README), V1-free.
Full EXE checkpoint, source-edit and runtime stages pending.
