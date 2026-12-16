# Cossacks 3: Verifiable Delphi Recovery

A standalone matching-decompilation project inside `cossacks-deep`.
The goal is source code that compiles into the reference `cossacks.exe`.
**Currently this is tooling and a partial reconstruction, not a fully recovered game.**

## Navigation: Building and Research

This is the main recovery directory. The overall [project layout](../PROJECT_LAYOUT.md)
separates build inputs, research, and separate deliverables.

- [recovered/](recovered/README.md) — current portable mixed project of the entire game:
  Pascal + ASM + pinned binary remainders.
- [source/](source/README.md) — partial Pascal modules of the matching workbench;
  this is not a complete game project.
- `toolchain/` and `decomp.py` — recovery build and verification tools.
- `reference/`, `game/`, `probes/` — reference facts and research inputs.
- `experiments/` — reproducible modifications and their proofs.
- [Camera Presets](experiments/camera-presets-20261016/README.md) — 30 exact Pascal
  bodies, 309 scenario checks, and an A/B check of a source edit in the real engine;
  a standalone experiment, not yet a `recovered/` layer.
- [mixed/](mixed/README.md) — previous frozen checkpoint, not the current snapshot.
- `.local/` — local dependencies, working copies, and outputs; not everything in this
  directory is a disposable cache.
- [../decompiled/](../decompiled/README.md) — reference Ghidra pseudocode;
  **not buildable source**, and the `recovered` builder does not read it.

Standard rebuild from the repository root:

```powershell
python -m pip install -r decomp/requirements.txt
python decomp/decomp.py mixed build --project recovered
```

Output: `recovered/build/cossacks.exe`. Python dependencies are listed in
`requirements.txt`; Delphi/DCU/NASM are bundled in the private snapshot. This build
does not require Ghidra, Rust/MSVC, or an installed game. Running the EXE requires
game data. Additional dependencies below apply to further research and the matching
workbench, not to ordinary snapshot rebuilds.

**`decomp.py build` builds the partial workbench, not a playable game.**
A matching mixed EXE also does not mean all code has been recovered into Delphi.

## Mixed Buildable EXE

Added a bulk low-level path: `python decomp.py mixed export`, `mixed pascal`,
`mixed build`. The reference EXE matched the original in full SHA-256 and size
(5,768,048 bytes). In the current snapshot, 809,833 instructions are reassembled by
NASM; 4,925 verified bodies compile from Pascal in the current `recovered/` snapshot;
separately, 94 bodies link from stock DCUs. Residual binary blocks are accounted for
explicitly; **this is not complete recovery of Delphi source**. Map loading and brief
simulation advancement were natively verified; a long stable run is not yet confirmed.
Replays were not tested in that native check. Batch pipeline commands, CPU tests,
relocating grown functions, and limitations: [docs/batch-automation.md](docs/batch-automation.md).
Initial checkpoint: [docs/mixed-build.md](docs/mixed-build.md).

## What Has Been Verified

- Steam 2.0.0.1199 reference: 5,768,048 bytes; SHA-256 pinned in `project.toml`.
  The final `.bind` section (146,800 bytes, PE entry point `0x96C310`) is the SteamStub
  wrapper (Valve DRM) applied by Steamworks tooling after Delphi compilation; details
  in [docs/mixed-build.md](docs/mixed-build.md#the-bind-section-steamstub).
- Exported 21,059 functions from the existing Ghidra database. Export is read-only with
  no reanalysis; the database SHA must match the binary SHA.
- Added 1,295 small function entries from concrete RTTI method pointers, including
  bounded linear bodies with calls. Counting separately reviewed ranges, the index now
  holds 22,368 entries. These are not recovered sources. For 844 bodies, missing Ghidra
  `finally`/epilogue tails (10,341 bytes) were supplemented strictly by handler
  registration pattern, relocations, and jumps.
- `undelphi` extracted 1,308 classes, 14 forms, 471 PACKAGEINFO unit names, and 28,205
  entry-point facts. That last number does NOT mean that many distinct functions:
  multiple classes may point to one implementation.
- Compiler family is Delphi 7: VCL sizes and the 211-byte `System` initialization
  signature match D7. Exact RTL/DCU revision is still being checked.
- The Rust toolchain builds on Windows; 59 unit tests pass. Another 8 Python tests
  check binary-proof acceptance constraints, and 11 check conditional declaration
  selection, body/relocation bounds, and limits of literal and structural library probe
  matching. The compiler test also passed separately: incremental build, diagnostic
  error, fix, immediate rollback, and reuse.
- First function `0x004CC5C8` recovered and rebuilt: 14/14 bytes matched literally.
  This is one function's progress, NOT 100% EXE recovery.
- Intermediate workbench result: 163 of 164 recovered bodies match after address-reference
  verification: 14,289 bytes. Includes constructors, copying, deletion, item lookup,
  class registration, and full serialization with nested `finally`. `MoveTo` still
  differs in comparison operand order and conditional jump. This is not the full game
  project. `OSWCollection` initialization and finalization are verified along with all
  bodies. The generator preserves dynamic method declaration order regardless of
  implementation order and retains class VMTs in intermediate builds. Full confirmation
  of both classes' tables is not yet complete.
  In `OSWPersistentClasses`, 34 exact bodies (1,849 bytes) are verified: base
  reader/writer constructors, `TPersistentObject`, copying via `TStringStream`, cloning,
  non-refcounted COM methods, stream/string/file save and load operations, reading tags,
  integers, `Boolean`, and `Extended`, and writing packed integers and list markers.
  `LoadFromStream` is verified with nested `finally` and the signature-error resource.
  `ReaderError`, string reading/writing, `WriteBoolean`, and `CreateFileStream` from
  `OSWApplicationFileIO` remain unknown; exact caller bodies do not prove those
  dependencies or a finished unit. Stock `SysUtils.Exception` is imported as ABI, not
  recovered code. The generator preserves public/private `resourcestring`; the matcher
  verifies the 8-byte descriptor, relocation to `System.HInstance`, text, and all PE
  resource languages. Resource IDs may differ in an intermediate build; full-file
  equivalence still requires strict SHA-256 verification. The generator now preserves
  implemented interfaces and explicitly tracks hidden pointers at verified offsets
  without duplicating them as regular fields. GUID, offset, and all five thunks of the
  `IPersistentObject` table are verified separately. This does not prove all
  `TPersistentObject` tables or all bodies targeted by other virtual methods.
  Added 64 vector/matrix implementations (6,307 bytes) and 24 geometric-volume bodies
  (3,326 bytes), including initialization/finalization. Rebuilt both 410-byte AABB
  transforms, matrix transforms, intersections, angles, point clamping, and sphere
  operations. The 3DNow branch in `VectorTransform4` is preserved alongside the x87
  branch, and the `vSIMD` byte address is checked as declared storage. This is not
  recovered CPU-detection initialization. Predicate `BSphereContainsAABB` intentionally
  preserves the native comparison against 7 rather than fixing it to 8. Also verified
  are the 694-byte ray-volume intersection and its 344-byte ray-triangle intersection
  dependency. In the matrix group, 4x4-to-3x3 conversion, determinant, scaling,
  translation, transposition, and quaternion multiplication are recovered. Verified
  related implementations of 4x4 determinant, adjoint matrix, general and
  angle-preserving matrix inversion, normalization, and quaternion-to-matrix conversion
  along with called vector primitives. Reference checking accounts for `EPSILON`,
  identity matrix/quaternion, and both SIMD/FPU branches. Recovered the related
  closest-point/distance group for points, lines, and segments, including the 633-byte
  `SegmentSegmentClosestPoint`. Point projections preserve native `Double`
  intermediates; segment parameter clamping is inlined rather than replaced by a
  `Single` `ClampValue` call from another version. Also verified `RayCastPlaneIntersect`,
  `RayCastSphereIntersect`, and `IntersectLinePlane` with dependencies. Bit-pattern sign
  checks on `Single` in sphere intersection are not replaced with ordinary float
  comparisons, and homogeneous projection/distance overloads preserve native ignoring of
  W. Names and unit assignments of new functions to `OSWGeometry`/`OSWGeometryBB` are
  semantic reconstructions, not proved original spellings. Separately, 70 standard
  library bodies (2,980 bytes) matched literally after linking stock DCUs. This is not
  rebuilding the RTL from source. The union of confirmed native ranges is 17,269 bytes
  without double-counting overlaps. This is not a completion percentage for the whole
  game.

## Running the Research Matching Loop

The commands below run from `decomp/` and set up additional tools for further recovery.
For ordinary rebuilding of the portable snapshot, use the commands in the "Navigation"
section above; this stage is not needed for it.

Requires Python 3.10+, Rust and MSVC Build Tools, and 7-Zip for a full ISO.
By owner permission, the compiler and game materials are bundled in the private
`mixed/` and `recovered/` snapshots; public redistribution is not permitted.
Use a licensed Delphi 7 installation:

```powershell
python -m pip install -r requirements.txt
cargo build --locked --release --bin decomp
python decomp.py setup --compiler-dir 'C:\Borland\Delphi7' --library-dir 'C:\Borland\Delphi7\Lib'
python decomp.py metadata
python decomp.py facts
python decomp.py index
python decomp.py inventory
python decomp.py fingerprint
python decomp.py supplement
python decomp.py rtl
python decomp.py seh
python decomp.py reviewed
python decomp.py facts
python decomp.py check
python decomp.py match TOSWBaseBehaviour_OwnerBaseSceneObject --details
python decomp.py progress
python -m unittest discover -s toolchain/c3 -p test_recovery.py -v
python -m unittest discover -s toolchain/c3 -p test_geometry_catalog.py -v
```

Before running, place your copy of the reference `cossacks.exe` into `game/`.
`setup --media-ranges` extracts only compiler files from archive media without running
the installer or modifying the registry. It records SHAs of individual files rather than
claiming a verified full-ISO SHA. `setup --download-only` downloads the full media and
verifies the archive SHA-1. Possessing the media does not replace a license.

## Artifacts and Integrity

`reference/delphi_metadata.json` — raw RTTI/VMT/DFM/PACKAGEINFO facts.
`reference/native_ranges.json` — functions and addresses from Ghidra with separately
tagged RTTI supplements and EH tail ownership.
`reference/compiler_fingerprints.json` — IDR library match candidates, NOT proof of
rebuilding. `source/` — the Pascal code being recovered.
`reference/metadata_links.json` links RTTI facts to Ghidra functions: 7,008 unique
addresses; `facts` refreshes the linkage. 798 addresses have multiple candidate units
due to inheritance or shared implementations; ambiguity is preserved.
`.local/` — instructions, compiler, build cache, logs, and match outputs.

`reference/library_matches.json`: `matches` contains only literal full-body matches with
closed CFGs and no address references. `identities` holds separately identified symbols
(80 currently): they help resolve calls but are NOT counted as matched bodies. `types`
confirms only sizes, parent class, and virtual slot count, not full class recovery.

`progress` freshly rebuilds and compares all recovered bodies, checks stock library
bytes and compiler-probe freshness, then writes `.local/progress.json`. `progress --json`
emits the same report for automation. Metadata, source, library matches, and full-file
equality are reported separately. Stale single-function reports do not serve as proof.
The sum of confirmed ranges accounts for overlaps but does NOT mean a finished EXE.
`python toolchain/c3/geometry_catalog.py --upstream PATH` compiles a local historical
GLScene probe without executing it and searches for literal matches of complete
independent bodies. Probe sizes come from reachable CFG and MAP bounds, never from the
expected native function size. For the current checkout, see `UPSTREAM.md`. Conditional
declarations are selected only for the verified D7 profile; unknown conditions are
rejected. `.local/geometry_candidates.json` records input SHAs, duplicate candidates,
and ambiguity. The 121 found candidates (68 single-address) are never automatically
added to sources or the RTL catalog: byte equality does not by itself prove a signature,
original name, or ownership of an entire unit. Candidate counts are not game recovery
progress. The `--structural` flag additionally searches address-normalized candidates:
219 symbols, 140 single-address; 98 still contain unverified references. Every masked
field and its target are recorded in the report. Numeric constants, registers,
instructions, and internal jump offsets are never masked; data references require a PE
relocation. Structural similarity does not prove equivalence of called functions or data
and never automatically becomes exact. Source line endings are pinned to LF in
`.gitattributes`: Git sync must not alter byte hashes of compiler inputs. Tests support
CRLF as well.

`@addr` binds a declaration to an address; `@routine`/`@end` marks body ownership.
`check` verifies syntax and annotations, not machine-code matching. `match` compares
rebuilt functions; unknown references are never counted as exact. `verify` must require
full-EXE equality. A playable game EXE cannot be built from the current matching
workbench alone: the main block, most units, and `.bind` are not yet recovered. Ghidra C
pseudocode does not count as ready Delphi source. That restriction applies to
`decomp.py build`; `mixed build` separately preserves original address layout and opaque
code while checking the full output SHA.

Do not use legacy IDA commands (`sync`, direct Rust `index`) yet: our read-only Ghidra
adapter runs via `python decomp.py index`. `vmt` and `signatures` also still use IDA;
for VMT facts see `reference/delphi_metadata.json`. After `index`, re-run `supplement`
and `seh`: the base export intentionally omits those additions. Then re-run `reviewed`:
it applies independently reviewed SHA-256-pinned ranges from
`reference/reviewed_ranges.json`, including nested EH tails. Ranges are never derived
from rebuilt function sizes and do not prove equivalence of sources, callees, or the
entire EXE. The `native-*.tsv` tables in the upstream directory belong to Space Rangers;
their addresses must not be applied to Cossacks. Provenance and licenses —
[UPSTREAM.md](UPSTREAM.md).

For the current two progress axes and active assignments, see the
[root README](../README.md), [CONTRIBUTING](../CONTRIBUTING.md), and
`python tools/recovery.py status` from the repository root. Shared source-only ledger:
`recovery/accepted.json`; historical reports below do not override current dedup/state.


Batch37 adds25 complete save/replay dependency bodies:1,306 indexed +14
outside-index =1,320 full native bytes. Unique Pascal coverage is now
251,860 /2,997,258 =8.403013688%; the main build contains2,157 bodies /247,034
indexed bytes. The module-stage axis records an integrated CPU-tested increment,
not complete save/replay formats.19 game functions /5,915 indexed bytes remain in
the known tail; four stock/empty entries are excluded from source coverage.
[API, ownership and limits](recovered/pascal-save-tail/README.md),
[complete evidence](experiments/save-replay-37/proof.json).


Batch38 adds13 complete bodies /3,391 indexed +100 outside-index =3,491 full
native bytes in the main recovered project. Unique coverage is
255,251 /2,997,258 =8.516150428%; main source contains2,170 bodies /250,425
indexed /256,262 full bytes.397 owned CPU checks and an isolated water-default
edit100->101 verify the documented source-to-full-EXE path. No game is launched.

The subsystem remains incomplete:6 /2,524 indexed bytes of the explicit known
tail still do not match, and the bounded table-aware audit exposes35 retained
direct serialization boundaries /17,237 indexed bytes plus unresolved indirect
calls. These figures do not define the entire remaining format scope.
[API and limitations](recovered/pascal-save-closure/README.md),
[complete evidence](experiments/save-replay-38/proof.json),
[closure audit](experiments/save-replay-38/closure-audit.json).


Batch39 adds the complete group Load/Save pair:2 bodies /4,124 indexed +28
outside-index =4,152 full bytes. Unique Pascal coverage is259,375 /2,997,258
=8.653742854%; the main source build contains2,172 bodies /254,549 indexed
/260,414 full bytes.385 owned CPU checks,16 rejected mutations and a complete
EXE optional-formation edit with409 checks establish the documented editing
path. Native child formats and natural game files remain untested.

The fresh bounded audit decodes252 installed serialization roots and reports
six unmatched known candidates /2,524 indexed bytes,38 retained direct child
serializers /14,427 indexed bytes, and unresolved virtual dispatch. This is
not global format closure. Historical proofs and denominator stay unchanged.
[API and limits](recovered/pascal-group-streams/README.md),
[complete evidence](experiments/save-replay-39/proof.json),
[closure audit](experiments/save-replay-39/closure-audit.json).


Fresh validation DAG maintenance (4 November 2026): no new source coverage. The immutable historical archive retains all48 verification obligations through32 standalone roots; unchanged verifier36 freshly checks20..35, reducing that chain from153 to17 executions. Original checkers, Pascal and frozen reports remain unchanged. Sequential same-commit archive measurements: 4131.050 s -> 976.291 s (4.231x); new scheduler additionally passes38 rejection tests and8 real corrupted-input trials with positive controls before/after. No cross-run execution cache, game launch or new packages. [Runner, quality checks and scope](experiments/validation-dag-01/README.md).

Child streams, batch40:16 complete production bodies /3,391 indexed +42 outside-index bytes. Main source:2,188 bodies /257,940 indexed /263,847 full; unique source union:2,268 bodies /262,766 indexed /268,673 full, **8.766879595%** of the unchanged2,997,258-byte index. The standalone fresh verifier runs93 negative trials and4,414 CPU assertions; the actual Pascal flag-selector edit reaches a full edited EXE differing at exactly one mask immediate byte. All256 flag combinations observe the changed encoding. Borrowed views, RTTI, native helpers, fixture limitations and remaining format scope are explicit in the [module guide](recovered/pascal-child-streams/README.md), [proof](experiments/save-replay-40/proof.json), [source edit](experiments/save-replay-40/edit-demo.json) and [frontier](experiments/save-replay-40/frontier.json). No earlier verifier/checker or frozen artifact is changed.

State/library children, batch41:20 complete production bodies /9,110 indexed +69 outside-index =9,179 full bytes. Main source:2,208 bodies /267,050 indexed /273,026 full; unique source union:2,288 bodies /271,876 indexed /277,852 full, **9.070824067%** of the unchanged2,997,258-byte index. The standalone fresh verifier executes129 negative trials, three Python -O refusals and1,870 owned CPU assertions. Actual TReader buffer source editing reaches a complete EXE differing at exactly one PUSH immediate byte; owned real TReader/TWriter tests observe8 KiB for the changed reader and16 KiB for its unchanged pair. Borrowed managed gaps, terrain RTTI, versioned point state, typed globals and remaining boundaries are explicit in the [module guide](recovered/pascal-state-children/README.md), [proof](experiments/save-replay-41/proof.json), [source edit](experiments/save-replay-41/edit-demo.json) and [frontier](experiments/save-replay-41/frontier.json). Historical source/checkers/frozen evidence are unchanged.

Object writer/camera collections, batch42:3 complete production bodies /3,356 indexed +14 outside-index =3,370 full bytes. Main source:2,211 bodies /270,406 indexed /276,396 full; unique union:2,291 bodies /275,232 indexed /281,222 full, **9.182793073%** of the unchanged2,997,258-byte index. The standalone verifier executes25 rejection trials, three Python -O refusals,3,860 owned CPU assertions and105 additional fresh camera layout checks. A controlled writer version-tag edit changes one MOV immediate byte in the complete EXE and is independently decoded in root/nested fixture streams; new-version compatibility with native readers is not claimed. The [module guide](recovered/pascal-object-writer/README.md), [proof](experiments/save-replay-42/proof.json), [source edit](experiments/save-replay-42/edit-demo.json) and [frontier](experiments/save-replay-42/frontier.json) document borrowed/native boundaries. The earlier named direct-child list is exhausted, but six difficult original functions, unknown virtual dispatch and natural lifecycle/files remain. Previous frozen artifacts/checkers are unchanged.


Batch43 deferred the six difficult original save/replay/schema/profile functions with zero source credit: full byte/CFG mismatches remain and the shared claim was released. Research prototypes remain ignored; saves/replays/maps are still incomplete.

GLScene-derived bitmap/colors, batch44: **11 complete production bodies /1,496 indexed native bytes**. Main source:2,222 bodies /271,902 indexed /277,892 full; unique union:2,302 bodies /276,728 indexed /282,718 full, **9.232705359%** of the unchanged2,997,258-byte index. The native `TOSWBitmap32` has24bytes, while the source prefix has20; the unmodeled native tail is preserved and source VMTs/helpers are not installed. Full MAP/CFG/address proof,115 rejection trials, three Python -O refusals and33,582,040 owned CPU assertions cover the increment, including all RGB combinations for two alpha operations, independent brightness/gamma LUTs and all25 color-vector imports. An actual alpha-divisor edit changes one byte of a complete EXE and the exhaustive fixture observes it. Image-file decoders, rendering and native bitmap lifetime remain untested. [API/ownership](recovered/pascal-bitmap-cpu/README.md), [proof](experiments/glscene-bitmap-44/proof.json), [source edit](experiments/glscene-bitmap-44/edit-demo.json). No old checker/frozen report, denominator, installed game or dependency changed.


Bitmap export, batch45: **1 complete production body /231 indexed native bytes** at004C25FC. Main source:2,223 bodies /272,133 indexed /278,123 full; unique union:2,303 bodies /276,959 indexed /282,949 full, **9.240412404%** of the unchanged2,997,258-byte index. Full Pascal/MAP/CFG proof, actual borrowed20/native24 bitmap extents, real D7 TBitmap60/TGraphic40 metadata and seven complete stock spans accompany16,218 owned CPU/VCL assertions,17 corruptions, one rejected layout edit with a restored positive control, and three Python -O refusals. Tests cover new/provided bitmap ownership, BGRA/vertical/alpha semantics, source/canary preservation, actual memory BMP RGB roundtrips and scanline faults. An actual alpha-source edit changes one memory displacement byte of the full EXE and exports green as alpha. Native import004C2528 and unindexed alpha routines remain deferred with zero credit; natural game assets/rendering/native lifetime are not validated. [API/ownership](recovered/pascal-bitmap-exchange/README.md), [proof](experiments/bitmap-exchange-45/proof.json), [source edit](experiments/bitmap-exchange-45/edit-demo.json). Previous frozen reports/checkers, the denominator, installed game and dependencies remain unchanged.


Mesh geometry, batch46: **56 complete production bodies /9,822 indexed bytes** plus40 complete inline case-table bytes,9,862 full bytes. Main source:2,279 bodies /281,955 indexed /287,985 full; unique Pascal union:2,359 bodies /286,781 indexed /292,811 full, **9.568111921%** of the unchanged2,997,258-byte index. Complete MAP/CFG/constructor/case/relocation proofs retain all original checkers. The ABI contract checks11 class extents,20 installed virtual slots,10 imports and the native captured-normal-helper frame.7,951 owned CPU/model checks cover normals, five face-group modes, scatter/tangent geometry, bounds, primitive state and child faults, extra-UV quirks, morph/skin/cache dispatch and GL-call/expanded-buffer traces;240 corruptions are rejected, plus three Python -O refusals. A controlled default primary-UV edit reaches the complete EXE as exactly one immediate byte. Translate004F7544, helper004F7554 and delayed-finally list extraction004FB3F0 remain uncredited; the general renderer, child/native services, dynamic skeleton class and natural asset/save/replay/rendered behavior remain boundaries. No carrier VMT or fixture model is installed. This is a usable source/proof/edit increment, not closure of the full mesh subsystem. [API/ownership](recovered/pascal-mesh-geometry/README.md), [proof](experiments/mesh-geometry-46/proof.json), [source edit](experiments/mesh-geometry-46/edit-demo.json).

3DS support, batch47: **45 complete production bodies / 8,451 indexed bytes** plus 402 complete case-table/finally bytes, 8,853 full bytes. Main source: 2,324 bodies / 290,406 indexed / 296,838 full; unique Pascal union: 2,404 bodies / 295,232 indexed / 301,664 full, **9.850069630%** of the unchanged 2,997,258-byte index. Complete MAP/CFG/constructor/case/SEH/relocation proofs reuse all existing strict checkers. Five class layouts/parents, five installed virtual slots, recursive managed material/mesh/node descriptors and four imported defaults match native metadata. 67,294 owned CPU assertions cover all16-bit node tags, primitive/key reads, cache ownership/release, modeled parent graphs and synthetic nested/XDATA streams; 220 corruptions and three Python -O runs are rejected. An actual database material-dirty default edit changes exactly one byte of the complete EXE and passes the revised fixtures. All45 support candidates are recovered, while the payload decoder, OSW import/conversion, utilities, file-factory/destructor lifetime and natural/rendered assets remain native or untested. Source VMTs and fixture models are not installed. [API/ownership](recovered/pascal-3ds-support/README.md), [proof](experiments/3ds-support-47/proof.json), [source edit](experiments/3ds-support-47/edit-demo.json).

3DS payloads, batch48: **2 complete production bodies / 8,635 indexed bytes** plus 398 independently owned case-table/finally bytes, 9,033 full bytes. Main source: 2,326 bodies / 299,041 indexed / 305,871 full; unique Pascal union: 2,406 bodies / 303,867 indexed / 310,697 full, **10.138166284%** of the unchanged 2,997,258-byte index. Complete decoder0054C79C and raw release00547C2C now compile from Pascal. A separate strict case/copy/finally profile admits only canonical A5/F3A5 and pins frame zeroing and managed cleanup during edits; all old checkers and frozen inputs remain unchanged. 3,582 owned CPU assertions,37 corrupted-evidence refusals, five compatibility mutations and four Python -O refusals cover the stated scope. An actual box-map loop edit reaches a complete EXE as one changed byte and passes revised fixtures. All old ledger obligations run freshly in an exact batch47 archive, separately from the current full build/source/edit proof. Native VMTs, helpers, factory/destructor policy and OSW3DS conversion remain native. The original raw release does not finalize managed payload strings; this behavior is preserved and documented. Natural assets, game rendering and malformed-input robustness are untested. [API/ownership](recovered/pascal-3ds-payload/README.md), [proof](experiments/3ds-payload-48/proof.json), [source edit](experiments/3ds-payload-48/edit-demo.json).

OSW3DS import, batch49: **3 complete production bodies /1,998 indexed bytes** plus46 independently owned finally bytes,2,044 full bytes. Main source:2,329 bodies /301,039 indexed /307,915 full; unique Pascal union:2,409 bodies /305,865 indexed /312,741 full, **10.204827212%** of the unchanged2,997,258-byte index. Import0054F314, captured DuplicateVertex0054F230 and capabilities0054EFD8 compile from real Pascal. Source/native20-byte reader views,96-byte mesh and36-byte group factories, managed resource name, virtual slots0x10/0x20, exact captured frame and two ordinary finally frames are checked.133,945 owned CPU assertions,84 corruptions,39 retained native pins and three Python -O refusals accompany a one-byte full-EXE orientation edit with revised normal expectations. Existing backend, old checkers, source and frozen proofs remain unchanged. Material typed-except0054EFE4 and four ASM bit services stay native; extraction/factory/vector/material implementations in CPU fixtures are explicit uninstalled models. Natural assets, texture loading, rendering, native lifetime and hostile-input/allocation-failure behavior remain unverified. [API/ownership](recovered/pascal-3ds-import/README.md), [proof](experiments/3ds-import-49/proof.json), [source edit](experiments/3ds-import-49/edit-demo.json).

3DS materials, batch50: **45 complete production bodies /5,619 indexed bytes**
plus421 independently owned table/handler/finally bytes,6,040 full bytes.
Main source:2,374 bodies /306,658 indexed /313,955 full; unique Pascal union:
2,454 bodies /311,484 indexed /318,781 full, **10.392298561%** of the unchanged
2,997,258-byte index. Material helper0054EFE4, MAT_ENTRY00548A18, bitmap parser,
initializers and CPU texture/library state now compile from Pascal. The separate
strict typed-except profile preserves all older checkers and admits one explicit
backend dispatch; old obligations execute freshly in an exact batch49 archive.
7,374 owned CPU assertions,207 corruptions,three compatibility mutations and four
Python -O refusals accompany an actual one-byte full-EXE material-mode edit.
Native factories/VMTs, naming, decoding/extraction wrappers, image codecs,
notifications/rendering and74 provisional candidates remain boundaries. Natural
assets, native lifetime, GPU and allocation-failure behavior are unverified.
[API/ownership](recovered/pascal-3ds-material/README.md),
[proof](experiments/3ds-material-50/proof.json),
[source edit](experiments/3ds-material-50/edit-demo.json).


3DS mesh extraction batch51 (5 November 2026): **32 complete Pascal bodies /
6,410 indexed +112 outside-index =6,522 full bytes** are installed in the main
recovered project. Mesh counts/extraction, vertices/faces/UV/vertex flags,
smoothing, material groups, matrix/boxmap/mapping/procedural data and object
flags are connected to the existing reader. Chunk ordering/search/list updates,
exact error helpers and mesh/material/light/camera/motion releases are included.

Main source:2,406 bodies /313,068 indexed /320,477 full; unique Pascal union:
2,486 bodies /317,894 indexed /325,303 full, **10.606160698%** of the unchanged
2,997,258-byte index. Outside-index source totals7,409 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

67,936 owned CPU assertions and211 negative trials accompany complete native/
MAP/CFG proofs,17 semantic imported-slot contracts and the explicit incoming
EDX aggregate-result ABI. A supported map-scale edit changes exactly one byte
in the full EXE and passes revised CPU expectations. Existing sources/checkers/
frozen reports and historical verifier routing remain unchanged. Original raw
managed-name cleanup limitations remain explicit; no natural-asset, rendering,
hostile-input, allocation-failure or complete3DS-subsystem claim is made.

[API and ownership](recovered/pascal-3ds-mesh/README.md),
[proof](experiments/3ds-mesh-51/proof.json),
[source edit](experiments/3ds-mesh-51/edit-demo.json).


MD2 frame import and morph ownership batch52 (5 November 2026): **23 complete
Pascal bodies /1,439 indexed +860 outside-index =2,299 full bytes** are installed.
The reader owns one contiguous model allocation; the importer creates decimal-
named frame targets, reverses triangles, converts UV, rebuilds normals and
selects pose0. Morph target/list/mesh lifecycle, primitive serialization, owner
repair, translation, clearing and pose copying are included. The154-byte Lerp
entry remains native after unmatched register allocation; no source credit.

Main source:2,429 bodies /314,507 indexed /322,776 full; unique Pascal union:
2,509 bodies /319,333 indexed /327,602 full, **10.654171246%** of the unchanged
2,997,258-byte index. Outside-index source totals8,269 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

5,771 owned CPU assertions and130 negative trials accompany full native/MAP/CFG,
class/managed-field/virtual-slot evidence and two uncredited stock RTL ABI spans.
The source UV edit V=-T to V=Abs(T) changes exactly three bytes in a complete
EXE and passes revised CPU expectations. Source VMTs/service models are not
installed. Natural assets, actor scheduling, rendering, malformed-input safety
and native engine lifetime remain unverified.

A bounded audit accounts for all38 indexed Utils3DS entries and their complete
bodies/alignment/literal pools. Historical high-level light/camera/keyframer
getters add no indexed candidate there; raw decoding was already accepted in
batch48. This is not a completeness claim for the whole EXE. Historical sources,
checkers, evidence and verifier routing remain unchanged.

[API and ownership](recovered/pascal-md2-model/README.md),
[proof](experiments/md2-model-52/proof.json),
[source edit](experiments/md2-model-52/edit-demo.json),
[bounded3DS audit](experiments/md2-model-52/3ds-frontier.json).

## Model formats53: LWO graph/mesh import and OBJ/MTL text

108 new complete Pascal bodies /11,666 full native bytes:9,920 indexed and1,746
outside-index bytes. Installed in `recovered/project.json`; original VMTs and
retained material/math/allocation boundaries stay native. LWO graph ownership,
normals and per-corner UV import, OBJ buffered lines/errors and MTL
normalization/property/default-vector lookup are editable source increments.
23 class contracts,74 selected virtual bindings,504 negative cases and4,506
owned CPU checks pass. A real LWO path-policy edit changes one immediate byte
in the full EXE and passes revised fixtures. MTL constant-pool edits remain
rejected by the existing builder. Old checkers/reports remain unchanged.

Main source:2,537 bodies /324,427 indexed /334,442 full; unique Pascal union:
2,617 bodies /329,253 indexed /339,268 full, **10.985140418%** of the unchanged
2,997,258-byte index. Outside-index source totals10,015 bytes. Experimental80
bodies /4,826 indexed and DCU94 /4,115 remain separate and unchanged.
Natural assets, engine lifetime, GPU, texture loading, malformed-input safety and
allocation failure are not claimed. OBJ mesh loading/export and LWO material
services remain native. See [module API/ownership guide](recovered/pascal-lwo-model/README.md).

## Validation cache54

Opt-in cached compilation, a common exact baseline, an authenticated historical
epoch and isolated bounded fresh verifiers reduce repeated validation work.
Original source/checkers/frozen reports and the default CLI remain unchanged.
The complete input and obligation contract is documented in
[validation-cache-54](experiments/validation-cache-54/README.md).
This is maintenance with zero recovered-byte credit. Unique indexed Pascal
coverage remains329,253 /2,997,258 = **10.985140418%**.

Measured history: cold 8271.6s, warm 26.4s; complete baseline: cold 310.8s, warm 44.1s. The independent original12-command comparison took 9605.4s. These are stage timings, excluding additional fresh module checks; see the benchmark measurement note.

## Model assets55

55 complete OBJ/actor-state bodies add7,943 indexed /9,062 full bytes to the
main project.16 managed/class-layout contracts,10 virtual bindings,283 negative
cases and1,948 CPU checks pass. The complete EXE remains byte-exact; a real
one-byte actor edit passes revised fixtures. Unique Pascal source union:
337,196 /2,997,258 = **11.250149303%**, with11,134 outside-index bytes separate.
Scene/material/skeleton services and the large OSM/LOD/animation paths remain
native. See [proof](experiments/model-assets-55/README.md) and
[API/ownership/edit commands](recovered/pascal-model-assets/README.md).


## Typed list operations56

25 new Pascal bodies /1,011 full/indexed bytes add base-list resizing/reset,
mutation and typed affine/homogeneous/texpoint/integer/Single operations.
At checkpoint56, unique source coverage was338,207 /2,997,258 = **11.283880133%**.
Seven layout contracts,99 corruption rejections and15,379 CPU checks pass.
A separate source edit rebuilds the complete EXE with exactly one changed
ADD-to-SUB byte at004AA6E2 and revised oracle behavior. Native ownership/search
services remain explicit boundaries; no engine-lifetime claim.
[API](recovered/pascal-vector-lists/README.md),
[proof and edit verification](experiments/geometry-math-56/README.md).

## OpenGL loader/context helpers57

117 new complete Pascal bodies add30,091 full bytes:28,891 indexed +1,200
outside-index. Unique source union:2,814 bodies /367,098 indexed /379,432 full
bytes = **12.247794484%**. Main source:2,734 bodies /362,272 indexed /374,606
full bytes = **12.086780651%**. Outside-index total12,334; denominator2,997,258
is unchanged. This is a partial integrated GL API, not complete rendering recovery.

Named GL/WGL lookup and249 flags, cached driver queries, texture-coordinate
routes and selected context/handle/shader/manager helpers are editable.15 class
contracts,12 virtual bindings,426 negative cases and6,938 owned CPU checks pass.
The large loader has a separate exact named grammar; old graph/SEH checkers and
frozen proofs are unchanged. The complete baseline is byte-exact. A renderer-digit
source edit changes one CMP immediate in the full EXE and passes revised fixtures.
Original driver/import/lifetime boundaries and all engine VMTs remain explicit;
no game, natural GPU context, rendered frame or real driver validation is claimed.
[API/ownership](recovered/pascal-opengl/README.md), [proof/edit obligations](experiments/opengl-loader-57/README.md).

## Gameplay script API registration58

13 complete production Pascal bodies add **61,985 full=indexed bytes**, zero
outside-index. Unique source union: **2,827 bodies /429,083 indexed /441,417 full
bytes =14.315851355%**. Main source: **2,747 bodies /424,257 indexed /436,591 full
bytes =14.154837521%**. The fixed denominator remains2,997,258 indexed bytes;
12,334 outside-index bytes remain separate. Experimental source and stock DCU
counts are unchanged.

The shipped increment registers3,639 exact script declarations for objects,
groups, environment, map values, players, calendar, GUI, triggers, user values,
behaviours, query machinery and parsers. Named bindings retain3,637 original
native handler entries; their implementations and the compiler/VM are not
recovered or counted by this batch. Borrowed dispatch prefix and slot30 are
proven; no full owning VM object layout or callback ABI is claimed.

Complete MAP/CFG/relocation proofs and366 rejection tests supplement39,017 owned
CPU assertions against independently decoded native registration traces. The
baseline complete EXE is byte-exact. A real environment-registration return-status
edit changes exactly two opcode bytes in the complete EXE and passes the revised
CPU expectations. Game/VM execution remains outside this fixture evidence.
No older checker, frozen report or validation cache policy is changed.

[API/ownership](recovered/pascal-script-api/README.md),
[proof and edit obligations](experiments/script-api-58/README.md).

## Script gameplay API59

**2,079 actual handler bodies /75,905 indexed bytes** plus **five registration
bodies /18,363 indexed +15 outside-index bytes** are installed in the main
project. Total increment: **2,084 bodies /94,268 indexed /94,283 full bytes**.
Unique source union: **4,911 bodies /523,351 indexed /535,700 full bytes
=17.460992681%**. Main source: **4,831 bodies /518,525 indexed /530,874 full
bytes =17.299978847%**. The denominator remains2,997,258 indexed bytes;
12,349 outside-index bytes remain separate. Experimental/DCU counts are unchanged.

Typed source entry points expose object/group/GUI/world/player/calendar,
map/network/file, state/behaviour, query/parser, audio and editor access and
native-method adapters. The remaining registrars preserve873 function entries,
36 variable bindings and56 type/constant declarations. Recovered callbacks
refer to actual Pascal entries. VM/compiler, opaque native engine helpers,
variable factories and native owners remain separate boundaries, with zero
source credit for their models, linkage identities or VMTs.

All bodies pass full MAP/CFG/relocation proof; the network finally uses the old
strict checker unchanged. Independent ABI parsing checks every public interface
and25 byref arguments.16,306 owned CPU assertions cover layouts, representative
real field/string/virtual/reference APIs and all965 original registrar events;
11,036 malformed inputs are rejected. The complete baseline EXE is exact.
A real missing-object fallback edit changes exactly two opcode bytes in the
complete EXE and passes revised CPU expectations. VM/game/network/rendered
behavior is not claimed by these fixture tests.

[API/ownership and supported edits](recovered/pascal-script-gameplay/README.md),
[independent proof/edit obligations](experiments/script-gameplay-59/README.md).


## Numeric Script ABI and Group Formation Geometry — Stage 60

**94 new complete production Pascal bodies / 5,558 indexed and full bytes**: 88 numeric
script APIs and six real group geometry kernels. Unique source union: **5,005 bodies /
528,909 indexed / 541,258 full bytes = 17.646428836%**. Main build: **4,925 bodies /
524,083 indexed / 536,432 full bytes = 17.485415003%**. The 2,997,258 denominator and
12,349 outside-index bytes are unchanged; experimental Pascal and stock DCUs remain
separate. Duplicate APIs, linkage shims, and models are not credited.

Four corners, first/last row centers, primary/fallback direction selection, and
asymmetric formation scales are available as typed editable kernels behind installed
APIs. Scalar defaults, object/group/GUI/map/world values, and 12-byte record results
are integrated into `recovered/project.json`. Borrowed 332-byte group and 76-byte
formation prefixes confer no owning lifetime. Two float queries preserve stack arguments
across an intermediate getter; discarded results keep their original evaluation order.

Full Pascal/MAP/index/CFG/relocation proofs reuse the existing bounds/SEH checkers.
39,189 owned CPU assertions exercise all 94 real bodies; 572 negative cases reject
corrupted proofs, bounds, code, returns, ABI, and serialized PEs. A real source edit to
direction selection changes exactly one conditional opcode in the full EXE and passes
revised CPU expectations. Native service/math models are explicit and uninstalled. VM,
game frames, rendering, native allocation/lifetime, zero vectors, and special numeric
values are not verified.

During dependency checking, three old `set0` vector implementations with inline asm
were found classified as Pascal by the earlier ledger. Metrics above follow that
ledger; fixing the original baseline requires a separate audit/cache epoch. The new
increment contains no inline asm and does not re-credit those dependencies.

A smaller coherent scope was delivered than the requested 100–200 KB. The frontier of
remaining 1,777 script bodies / 182,440 bytes yielded 307 compiled candidates and 94
exact APIs (six camera-event bindings excluded). Three additionally surveyed large
native methods contain 72,276 indexed bytes and complex movement/frame/geometry
boundaries. Crediting unproved bodies or weakening old checkers would not yield a
usable module. Claims on all uninstalled candidates were released; the exact 94-body
claim is retained for local handoff. Scripting and group movement remain incomplete
subsystems.

[API, ownership, and edits](recovered/pascal-script-numeric/README.md),
[fresh proofs and limitations](experiments/script-numeric-60/README.md).

## Script Values, Managed Strings, and Native Views — Stage 61

Installed **816 new complete bodies / 50,261 indexed + 86 outside-index = 50,347 full
bytes**: 755 script APIs and 61 related native value services. Unique Pascal:
**5,821 bodies / 579,170 indexed / 591,605 full bytes = 19.323328189%**. Main build:
**5,741 bodies / 574,344 indexed / 586,779 full bytes = 19.162314355%**. Increment:
**1.676899353 percentage points**; the fixed 2,997,258 denominator is preserved.

Fresh real Pascal/MAP/CFG/SEH/relocation proofs are accompanied by **4,952 rejected
mutations** and **1,777 owned Win32 checks**, including 1,270 field-layout checks.
Source declarations of the 755 APIs are checked independently of the byte proof. The
existing stock RTL/DCU getter `425DDC` is excluded from the increment and main overlap.

The `GetLightPatternID` guard is edited in Pascal: `Input0<0` → `Input0<=0`. Two full
EXEs differ by one `JL` → `JLE`; baseline is byte-exact. From both images, all 101
bytes of the getter are actually executed in owned processes with five explicit
callbacks: 540 baseline / 492 edited checks, 48 → 32 item lookups. The selected body
contains no absolute relocations and stays unmodified in memory; the game PE entry is
not invoked. Native VM/compiler, owning objects, and natural frames/rendering remain
native/untested. Old frozen artifacts and checkers are untouched; source commits stay
local and `main` is not affected.

[API, types, and boundaries](recovered/pascal-script-values/README.md),
[full evidence and limitations](experiments/script-values-61/README.md).


## Regex compiler/parser ? increment62

Installed37 complete Pascal bodies /8,255 unique indexed /8,340 owned bytes.
The85 additional bytes are57 cleanup/code bytes and28 dense-case table bytes.
Current total: **5,858 bodies /587,425 indexed /599,945 owned bytes =19.598746588%**;
main: **5,778 bodies /582,599 indexed =19.437732754%**. The fixed denominator
2,997,258 stays unchanged.

Fresh source/MAP/CFG/SEH/relocation proof includes complete typed bit-set/META
identities and native/source class sizes336/20.173 rejected mutations and650
owned source integration checks accompany a real Pascal edit: the complete
baseline EXE is byte-exact and the edited EXE changes only004ACC43. Each full
image's actual72-byte HexDig runs16,166 checks, including all256 byte inputs,
hidden static link, error108 callback, stack and saved registers; no image code
is patched and the PE entry is not executed. Uninstalled support methods and
native construction/matcher/lifetime remain explicit boundaries. This is a
compiler/property increment, not completion of the whole regular-expression
engine. Old frozen reports and checkers are unchanged.

[API and ownership](recovered/pascal-regex/README.md),
[proof and behavioral limits](experiments/regex-62/README.md).


## Environment colours62

Current total: **5,864 bodies /600,701 indexed /613,249 owned bytes =20.041684767%**;
main: **5,784 bodies /595,875 indexed /608,423 owned =19.880670933%**.
Six new source bodies contribute13,276 indexed and28 outside-index cleanup bytes.
Both progress axes advance: actual source integration and a demonstrated edit to
24-hour defaults, with borrowed native layouts and retained lifetime/VFS/rendering
boundaries documented. Strict fresh proof,31 refused corruptions,3,355 source
checks and14,325 mapped checks per complete baseline/edited EXE passed. One Pascal
edit changes exactly one EXE byte. Only external LStrClr is an explicit owned
callback; installed bodies and the installed game remain untouched in memory/disk.

[Usable API/ownership](recovered/pascal-environment-colours/README.md),
[evidence and limitations](experiments/environment-colours-62/README.md).


## FMOD loader62

Current total: **5,866 bodies /604,622 indexed /617,170 owned bytes =20.172504336%**;
main: **5,786 bodies /599,796 indexed /612,344 owned =20.011490502%**.
Two new actual Pascal bodies add3,921 indexed bytes. The226-entry loading API is
installed, with twelve unknown export call signatures explicitly opaque and
external DLL/real audio semantics retained.239 negative controls and466 source
checks accompany a real full-EXE source edit and286,144 mapped checks per image.
Only three retained DLL boundaries use owned callbacks. No old checker or frozen
report is modified, and no installed game, Steam files, audio library or device runs.

[API and ownership](recovered/pascal-audio-loader/README.md),
[evidence and scope](experiments/audio-loader-62/README.md).


## Render settings62

Current total: **5,872 bodies /609,256 indexed /621,844 owned bytes =20.327112314%**;
main: **5,792 bodies /604,430 indexed /617,018 owned =20.166098481%**.
Six real Pascal methods add4,634 indexed /40 outside-index cleanup bytes.
Shader paths/caches, HDR scalar/colour and river properties expose borrowed
views and explicit retained native boundaries.48 negative controls,3,605 source
checks and253,520 mapped checks per complete EXE passed.
[API](recovered/pascal-render-settings/README.md),
[evidence and limits](experiments/render-settings-62/README.md).


## Scene profiles62

Current total: **5,883 bodies /615,729 indexed /628,385 owned bytes =20.543076372%**;
main: **5,803 bodies /610,903 indexed /623,559 owned =20.382062538%**.
Eleven actual Pascal readers contribute6,473 indexed /68 outside-index cleanup
bytes.104 negative controls,297,792 source CPU checks and411,095 mapped checks
per complete baseline/edited EXE passed. The edit changes one fallback-field
offset byte. Read-only native flag data and parser/state/list/conversion services
remain explicit boundaries. No installed function or old checker is patched.
[API and limits](recovered/pascal-scene-profiles/README.md),
[evidence](experiments/scene-profiles-62/README.md).


## Scene resource parameters62

Current total: **5,894 bodies /629,576 indexed /642,360 owned bytes =21.005065296%**;
main: **5,814 bodies /624,750 indexed /637,534 owned =20.844051463%**.
Eleven actual Pascal bodies add13,847 indexed /128 outside-index cleanup bytes.
The task62 total is73 functions /50,406 new indexed /50,755 owned /349 outside.
94 negative controls and151,070 owned source checks passed. A genuine Pascal
default-field edit changes one complete-EXE byte; each mapped image passes
508,213 checks of the whole6235-byte reader.112 explicit service/RTL callbacks
and four global-cell redirections model retained dependencies; the selected
target body is unchanged. No old checker/frozen report or installed game changes.
[API and boundaries](recovered/pascal-scene-resource-parameters/README.md),
[evidence and limitations](experiments/scene-resource-parameters-62/README.md).

The earlier render/profile main-owned byte lines had an arithmetic typo of40
bytes; they are corrected above to617,018 and623,559. Evidence and coverage are
unchanged by that documentation correction.


## Validation flow63 maintenance

Zero source credit;5894 bodies /629576 unique indexed bytes =21.005065296% unchanged.
Versioned opt-in orchestration preserves old source/checkers/evidence and every
required obligation. It bounds discovery, records phases, scopes edit workspaces,
shares only authenticated artifacts and one immutable archive, and removes each
independent verifier snapshot immediately. Original53 remains unchanged; separate epoch62 certification requires a complete fresh graph.
See [workflow](../RECOVERY_WORKFLOW.md) and [audit](experiments/validation-flow-63/README.md).


Validation flow63 v2 adds append compatibility without changing v1 evidence.
The unchanged v1 verifier is freshly replayed at its immutable checkpoint; the
current prefix is audited independently. Use [v2](experiments/validation-flow-63-v2/README.md).
Coverage remains21.005065296% /629576 indexed bytes /5894 bodies, zero new credit.


## Typed profile readers64

Eight new installed source bodies /2,975 indexed +60 outside-index =3,035 owned
bytes. Current total: **5,902 bodies /632,551 indexed /645,395 owned =21.104322684%**;
main: **5,822 bodies /627,725 indexed /640,569 owned =20.943308851%**.
The eight readers have fresh complete Pascal/MAP/CFG/SEH/relocation proofs,
corruption refusals and owned source CPU tests. Actual source edit -> full EXE
-> mapped behavior is demonstrated for SeasonalTextures only. Native parser,
setter internals, object lifetimes and game behavior remain explicit boundaries.
The rejected camera-preset helper has zero credit. Smaller delivery is intentional:
measured yield did not support scaling to the requested byte checkpoint.
[API](recovered/pascal-scene-profile-readers/README.md),
[reproduction and limitations](experiments/scene-profile-readers-64/README.md).


## Script object PFX/state API65

Eleven complete callbacks add1,477 unique indexed/owned bytes, with no new
outside-index credit. Total: **5,913 bodies /634,028 indexed /646,872 owned =21.153601058%**.
Main build: **5,833 bodies /629,202 indexed /642,046 owned =20.992587225%**.
Typed stdcall PFX lookup/scaling, direction snapshots and byte-sized state tags
are integrated.83 negatives and21,594,770 source checks passed. A Pascal guard
edit changes one complete-EXE byte; each image executes24,576 PFX lookup calls
and22,880,743 mapped checks with14 explicit service models. Other callbacks have
source CPU tests and strict complete-body proofs. Native engine/PFX creation,
rendering, owning lifetimes and exceptional scaling inputs remain boundaries.
The smaller increment stops before20–50k because measured family yield did not
justify scaling; the refused visual-transition body has zero credit.
[API](recovered/pascal-script-object-api-65/README.md),
[evidence and limitations](experiments/script-object-api-65/README.md).


## Project options66

Six complete callbacks add4,359 unique indexed /4,420 owned /61 outside-index
bytes. Current total: **5,919 bodies /638,387 indexed /651,292 owned =21.299033984%**.
Main build: **5,839 bodies /633,561 indexed /646,466 owned =21.138020150%**.
The 31-key string dispatcher and four remaining conversion wrappers expose
borrowed typed views and explicit retained graphics/audio/resource boundaries.
Fresh strict Pascal/MAP/CFG/SEH/relocation and negative checks are mandatory.
A Pascal DOF fallback edit changes exactly two bytes of the complete EXE;
baseline and edited images execute both complete dispatch callbacks in owned
mapped fixtures with explicit entry models and stack/FS/nonvolatile guards.
Only DOF/SSAO/FXAA, unknown-key paths and source conversion wrappers have the
stated behavior checks. Native graphics/audio services and owning lifetimes
remain unexecuted boundaries. The smaller coherent API closes before20–50k;
accepted siblings and native boundaries receive no new source credit.
[API](recovered/pascal-project-options-66/README.md), [evidence](experiments/project-options-66/README.md).


### Archive file-loading template transfer (batch70)

Nineteen complete filename-loading methods add **1,874 indexed /2,007 owned bytes**,
including133 separately owned finally-epilogue bytes. Total: **5,938 bodies /
640,261 indexed /653,299 owned =21.361557797%**. Main build: **5,858 bodies /
635,435 indexed /648,473 owned =21.200543964%**. The fixed denominator is unchanged.
Address-qualified borrowed views expose the exact managed filename fields and
retained class-specific stream loaders; native class names and owning types remain
unresolved. Views cannot be allocated, copied or destroyed as native objects.
No facade bodies, source VMTs or identity data are installed or credited.

All nineteen complete source/MAP/CFG/SEH/HIGHLOW proofs,157 corrupt-input refusals
and29,013 source CPU checks pass. An actual Pascal open-mode edit changes one byte
in the complete EXE; each owned mapped image passes256,092 checks across all nineteen
wrappers. Native filesystem/decoder/owning lifetime and mapped exception unwinding
are outside this behavior claim; source fixtures separately check open/load exceptions.
This is the full small template family, not a20–50k mass-recovery claim.
[API and ownership](recovered/pascal-archive-loaders-70/README.md),
[proofs and limits](experiments/archive-loaders-70/README.md).


### Additional Script API declaration catalogs (batch71)

Two complete registration bodies add **5,543 unique indexed/owned Pascal bytes**
and expose325 ordered declarations. Total: **5,940 bodies /645,804 indexed /
658,842 owned =21.546493495%**. Main build: **5,860 bodies /640,978 indexed /
654,016 owned =21.385479662%**. No outside-index increment; the denominator remains fixed.
The increment recovers declaration registration only. All325 retained native
handlers, linkage cells, source registrar VMTs and fixture code remain uninstalled
and receive zero source credit. Existing registrar ABI and native callback boundaries
are explicit; script declarations do not establish native callback signatures.

Complete Pascal/MAP/CFG/HIGHLOW proofs,58 corruption refusals, an independent
native argument/CALL oracle and3,275 actual source CPU checks pass. Source fixtures
check exact declarations/handler identities/order/status and first/last registration
abort propagation. A real Pascal completion-status edit changes two full-EXE bytes;
both full images pass247271 mapped checks across all325 registrations.
The only receiver is an owned recording registrar VMT. Native callbacks, VM,
platform/Steam/camera APIs, native owning lifetime, PE entry and game are not executed.
This completes the selected bounded catalog family, not the Script API implementation.
[API and ownership](recovered/pascal-script-registry-71/README.md),
[proofs and behavior limits](experiments/script-registry-71/README.md).


### XGroup cached contact queries (batch73)

The connected table-reader and selector family adds **23 complete source bodies /
1,479 unique indexed and owned bytes**. Total **5,963 bodies /647,283 indexed /
660,321 owned =21.595838596%**; main build **5,883 bodies /642,457 indexed /
655,495 owned =21.434824763%**. The fixed denominator and outside-index total are unchanged.
One existing 47-byte friend-handle method is freshly re-proved as a zero-credit
alias and is not installed twice. TXGroup native identity and borrowed prefix
extents are checked; source VMTs and owning lifetime remain native boundaries.

All 23 full Pascal/MAP/CFG/relocation proofs pass, with89 negative checks and
303,271 owned source CPU assertions. A freshly compiled nested-if
equivalent is refused for register-byte differences: the accepted combined `and`
form reproduces native allocation without register normalization. A real Pascal
distance-fallback edit changes exactly three complete-EXE bytes; both owned images
pass698,876 mapped assertions on actual installed functions, with no entry patches
or service models. Stack/FS/four nonvolatile registers are checked around all ten
selectors. Finite stable buffer fixtures do not establish negative-index safety,
nonfinite behavior, native production/geometry, owning lifetime or game execution.
This completes the selected pure cached-contact API, not the whole XGroup subsystem.
[API and ownership](recovered/pascal-group-contacts-73/README.md),
[proof and behavior scope](experiments/group-contacts-73/README.md).


### XGroup enemy/friend contact production (batch74)

Three complete Pascal bodies add **922 unique indexed and owned bytes**: enemy
producer390, nested player visitor360 and friend producer172. Total **5,966 bodies /
648,205 indexed /661,243 owned =21.626600046%**; main build **5,886 bodies /643,379
indexed /656,417 owned =21.465586212%**. The denominator and outside-index total are
unchanged. Two existing20-byte count helpers are freshly proved zero-credit aliases.
The large24432-byte state updater is separate and contributes no credit here.

The increment integrates editable table production with typed borrowed layouts,
timestamp caching, first-minimum ordering, raw distance/quarter lanes and explicit
native player/geometry/container boundaries. The nested Pascal visitor has its own
MAP/CFG/body proof and real parent static-link context. Full strict proofs,
29 negative cases and176,449 source checks pass. Retained clock-cell identity and
HIGHLOW controls are fresh; a compiled packed-lane mutation is refused for changed
stack offsets. Historical checkers and frozen evidence are preserved.

A real Pascal enemy-threshold edit (`<=` to `<`) changes one complete-EXE byte;
both owned images pass240 table/cache/guard/ABI scenarios (419,426/419,309 assertions).
All three installed bodies execute; no installed source entry is replaced.
There are twelve explicit native service models (eleven entry callbacks and one
owned virtual Clear) and one owned clock-cell redirect. Native geometry/discovery,
collection allocation, owning lifetime, nonfinite inputs, native exception
unwinding, PE entry and game execution are not established. This closes the selected
contact production family, not the full XGroup updater or subsystem.
[API and ownership](recovered/pascal-group-producer-74/README.md),
[proof and behavior scope](experiments/group-producer-74/README.md).


### Group contact distance and real native geometry pilot (batch75)

One complete Pascal body adds **514 unique indexed and owned bytes**. Total
**5,967 bodies /648,719 indexed /661,757 owned =21.643749053%**; main build
**5,887 bodies /643,893 indexed /656,931 owned =21.482735220%**. Four existing232-byte
corners are freshly re-proved zero-credit dependencies. The denominator and13,038
outside-index bytes are unchanged. Quarter298 and plane77 remain deferred for
strict stack-frame mismatches; no unproved body or placeholder receives credit.

The distance API reuses existing typed borrowed views, with fresh size/offset,
native TXGroup432-byte ownership-boundary, full Pascal/MAP/CFG/SEH/HIGHLOW and
10 negative controls. Fresh source CPU passes970 finite scenarios /1,363,382
assertions using eight source-only bridges to real native helpers, no geometry
result models. Owned full-image execution patches no function entry or clock cell.
A real Pascal overlap-class edit changes exactly two complete EXE bytes; the
altitude-overlap result changes0→5. Both complete images pass970 scenarios.

This is a bounded real-native pilot, not whole-subsystem completion: only scalar,
finite, precomputed/zero-grid frames are established. Active grid recomputation,
owning lifetime, nonfinite/degenerate inputs, exception unwinding, natural frames,
PE entry and installed game execution are excluded. Prior producer tests retain
their explicitly documented service models.
[API/ownership/commands](recovered/pascal-contact-geometry-75/README.md),
[proof and exact behavior scope](experiments/contact-geometry-75/README.md).


### Sequential serializers and persistent-list fixups (batch76)

26 complete Pascal methods add **3,842 unique indexed and owned bytes**. Total
**5,993 bodies /652,561 indexed /665,599 owned =21.771932880%**; main build
**5,913 bodies /647,735 indexed /660,773 owned =21.610919047%**. The fixed denominator
and13,038 outside-index bytes are unchanged. Two exact empty base filer methods
are fresh zero-credit dependencies. No aliases, unproved helpers or placeholders
earn source credit.

This sequential mixed queue delivers list owner-reference fixups, face material
versions and index-mode extension, movement/state/physical serializers, an animated
sprite writer, decal-child export and particle-effect scale. Fresh full
Pascal/MAP/CFG/SEH/HIGHLOW proofs and119 negative controls pass. Source CPU passes
114 scenarios /273,408 assertions using real pinned RTL streams
and31 explicit retained object/accessor/error/factory/registry boundary models.
Additional virtual filer/capacity/index-list callbacks are explicit owned models.
The selected26 source entries are never replaced by models in mapped execution.

Actual Pascal `Count>0`→`Count>=0` changes exactly one full EXE byte at004A9591.
Both images pass114 scenarios; empty records gain one zero-byte raw read while
positive payloads and other serializers retain expected wire behavior. Baseline
matches the pinned complete EXE SHA. These are owned-buffer tests, not natural
engine/lifetime/factory semantics, full native exception unwinding, rendered game
frames or PE-entry execution.

The39-member reserved queue was reviewed;13 methods /8,857 bytes remain deferred
for native global/RTTI identity, nested owning factories/child layouts or two-frame
finally ownership. Per-VA reasons are recorded without accepting those bodies.
This bounded increment does not complete the corresponding subsystems.
[API/types/ownership/edit commands](recovered/pascal-recovery-queue-76/README.md),
[proof scope and deferred queue](experiments/sequential-recovery-76/README.md).
### Validation checkpoint76 (opt-in)

See [commands, certification and preservation scope](experiments/validation-cutoff-77/README.md).
Same-HEAD execution:2976.714s explicit certification ->349.682s authenticated reuse
(8.513x), with the existing warm artifact cache in both. The historical verifier
set becomes57; the maintenance audit and all newly appended obligations stay
fresh. Outer guarded setup/check/worktree time is additional. Coverage unchanged.


### Default editor keys and live-manager readers (batch78)

Three complete Pascal bodies add **2,666 unique indexed=owned bytes**. Total
**5,996 bodies /655,227 indexed /668,265 owned =21.860880845%**; main build
**5,916 bodies /650,401 indexed /663,439 owned =21.699867012%**. The fixed denominator
and13,038 outside-index bytes remain unchanged. Carrier stubs/VMTs, runtime
aliases, models, DCUs and other unproved library candidates earn no source credit.

This bounded source increment supplies82 default editor command/key/modifier
entries and the FireFX/FountainFX manager-rebinding readers. Complete fresh
Pascal/MAP/CFG/finally/relocation proofs and34 corrupt-input refusals pass.
Source CPU checks129 scenarios /255,641 assertions. The actual Pascal first-key
edit changes one byte at008A7EC2; both complete EXEs pass129 mapped scenarios /
255,799 assertions. Baseline equals the pinned full EXE SHA.

Borrowed Fire/Fountain prefixes are24/48 and260/296 bytes. The manager reference
is the proved pointer-to-live-variable8FBFA0 ->8F4D4C, published by native
constructor76072C. Native lookup/kind/base/setter/completion/collection behavior
remains explicit retained boundaries; fixtures use owned models for them and real
Delphi streams. No PE entry, game, Steam, real helper lifecycle, native game
exception unwinding or rendered frames are tested. This is an integrated source
increment, not completion of these subsystems or their owning data/lifecycle.
[API/types/edit scope](recovered/pascal-native-tools78/README.md),
[proof and behavior scope](experiments/native-tools-78/README.md).


### Selected SynEdit 2.0.6 source (batch78)

**169 complete Pascal entries /14,648 new unique indexed bytes /14,840 full
bytes** are installed in the main build. The192 outside-index bytes are separate;
the fixed2,997,258-byte denominator is unchanged. Combined with the three
native-tools entries, this source task adds172 bodies /17,314 indexed bytes.
Total **6,165 bodies /669,875 indexed /683,105 full =22.349594196%**; main build
**6,085 bodies /665,049 indexed /678,279 full =22.188580362%**. Total outside-index
ownership is13,230bytes. Stock DCUs, aliases, imports, VMTs and models earn no
source credit; the shared coordinate alias is counted once.

Official upstream source supplies selected coordinate/tab/text-buffer/undo,
word-wrap, highlighter/search and editor/caret/selection/scroll methods. A minimal
fresh ABI closure replaces the broad discovery survey in routine validation;
old experiment build/verify entry points are not nested. Complete strict
Pascal/MAP/CFG/SEH/case-table/HIGHLOW proof and corrupt-input controls remain
mandatory. Native static character-table ownership has an independent unit-root
and full writer proof plus compiler BSS extents.

The real Pascal tab-policy edit changes one byte at008A30B5. Both complete EXEs
pass66,101 owned scenarios each, with explicit stack/FS/EBX/ESI/EDI/EBP checks,
guarded data and an unchanged complete CODE section; no selected or dependency
entry is patched. Full baseline SHA remains pinned. Native editor objects,
framework lifetime and initialization remain native. Interactive editor windows,
gameplay and exception unwinding are untested: this does not complete SynEdit.
[Installed API, ownership and edit scope](recovered/pascal-synedit78/README.md),
[proof and behavior evidence](experiments/synedit-78/README.md).


## Script API state/property callbacks, batch80

502 complete callbacks are installed in
[`recovered/pascal-script-state-80`](recovered/pascal-script-state-80/README.md):
50,560 indexed /50,965 full bytes, including405 outside-index continuation bytes.
Objects201 /21,288 indexed bytes; groups76 /6,378; players/armies91 /11,782;
GUI79 /8,494; scalar/vector/string/stream/regex utilities55 /2,618.

Unique Pascal source union: **6,667 bodies /720,435 indexed /734,070 full =
24.036469333%**. Main build: **6,587 bodies /715,609 indexed /729,244 full =
23.875455500%**. Outside-index total13,635; fixed denominator2,997,258 unchanged.

Whole bodies use existing strict native/MAP/CFG/SEH/HIGHLOW and class/global
checkers. Two fresh qualification compiles agreed.163 actual-source layout
assertions and2,285 corruptions pass; the exact full baseline and one-byte Pascal
edit execute12 selected installed callbacks in owned fixtures,4,626 calls and
387,265 checks per image. Context/Resolve are explicit models. No natural GUI,
VM/compiler, native owning lifetime or game execution is claimed. SynEdit79 and
unmatched methods remain deferred, with zero added credit.

[Proof and editing commands](experiments/script-state-80/README.md).


## Map, track, terrain and region source increment 81

308 complete installed Pascal bodies: **50,112 indexed /50,453 full bytes**,
including341 separately owned outside-index continuation bytes.168 registered
stdcall callbacks and140 native methods/helpers cover connected graph paths,
height/tile/pattern grids, water, AI regions, profile catalogs and resource APIs.
The existing catalog was overlaid with accepted/claimed intervals; no global
rescan, checker weakening, partial-body credit or denominator change was used.

Current unique Pascal union: **6,975 bodies /770,547 indexed /784,523 full bytes
= 25.708397475%**. Main build: **6,895 bodies /765,721 indexed /779,697 full bytes
= 25.547383642%**. Outside-index total13,976 bytes, separate from the fixed
2,997,258-byte denominator. This is an editable increment, not subsystem closure.

Two fresh source qualification compiles agree. Full native/MAP/CFG/SEH/HIGHLOW
proof, 1403 corrupt-input refusals and 117 real-source layout tests
accompany the exact full baseline and one-byte Pascal edit. Both full images
execute twelve installed bodies in owned CPU fixtures (4,424 calls and
293,787 checks per image). Context/lookups/math/string/range helpers are explicit
models; natural game/VM/GUI, driver calls and native owning lifetimes remain
untested. Fresh camera_contract also passed105 actual layout checks.

[API, types, ownership and editing](recovered/pascal-script-map-81/README.md)
and [proof scope](experiments/script-map-81/README.md). Unmatched methods
and SynEdit79 remain native/deferred with zero added credit. No source push.


### Asset Resources 88 — November 11, 2026

[Editable module](recovered/pascal-assets-88/README.md) and
[full proof](experiments/asset-resources-88/README.md): 190 bodies,
25,539 new indexed bytes. Unique total 26.760525787%; current two progress axes
and remaining native dependencies are documented in [PROGRESS](../PROGRESS.md).
