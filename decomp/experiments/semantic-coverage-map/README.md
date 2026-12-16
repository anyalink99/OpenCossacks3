# Cossacks 3 Byte-Attribution Map

The map targets the **primary binary**—the official DRM-free EXE, 5,621,248 bytes (the Steam image without the
SteamStub `.bind` wrapper, [transition](../drm-free-reference-20261127/README.md)). The physical inventory still
accounts for the entire Steam file; `build.py` slices bytes before `.bind` at the same offsets and requires that
`.bind` rows carry no source ownership.

[Open interactive map](index.html). The saved HTML opens directly from disk and holds aggregates by category and
address cell. To update the HTML and [README preview](preview.svg), append
`--snapshot decomp/experiments/semantic-coverage-map/index.html` to the command below; the generator writes both
snapshots side by side. Each tile's area represents its category size in the EXE, and shading from the bottom shows
the recovered-byte share within it.

This local report maps source coverage onto functional regions of the pinned EXE. An HTML toggle switches between
category area and file offsets. The map runs offline from disk, using only the Python standard library, local project
inputs, and Git for revision tagging.

From the repository root with materialized project and reference EXE, run the command below. After pulling new
manifest shards via Git, refresh local `project.json` first with `python tools/project_manifest.py materialize`.

```powershell
python decomp/experiments/semantic-coverage-map/build.py .local/coverage-map
```

Open `.local/coverage-map/map.html`. Alongside it are `ranges.csv` (all intervals), `engine-api.csv` (unique entry
points, names, sources, and registration sites), and `summary.json` aggregates. A valid inventory can be reused via
`--physical PATH`; its input hashes are verified against the working copy. The snapshot reflects local data at
generation time; publication and runtime status are tracked separately in [PROGRESS.md](../../../PROGRESS.md).

Immediately after building the map, the command updates the daily series `.local/coverage-map/history/daily.csv` and
renders `.local/coverage-map/history/progress.svg`. To refresh the README chart, copy both files into
`docs/recovery-progress-history/`. The generator reconciles the series total against the fresh map and requires its
coverage inputs to be committed in Git. Counting rules are in [coverage history](../../../docs/recovery-progress-history/README.md).

At revision `2f43e70af6c9`, three consecutive runs with `--snapshot` took 7.250, 7.321, and 7.276 s (median 7.276 s),
rebuilding the full 5,768,048-byte physical inventory and writing HTML, CSV, and JSON each time. Environment setup time
is excluded.

[Inventory of static AnsiStrings and their references](ANSI_STRINGS.md).

## Map in Full Checkpoint

After verifying the full EXE and ledger, the `iteration126` route runs the generator in a clean snapshot, rebuilds the
physical inventory, and compares HTML map, SVG preview, daily CSV, and SVG chart byte-for-byte against the checked
commit. The HTML embeds the ledger fingerprint; local `map.html` also displays the build revision.

On mismatch, the command exits with error. From `.local/coverage-map/update/` in the validator working tree, copy
`index.html` and `preview.svg` into the map directory, and from `update/history/` copy `daily.csv` and `progress.svg`
into `docs/recovery-progress-history/`, commit them, and rerun the checkpoint. On success, `coverage_map` records file
paths and SHA-256 hashes, ledger SHA-256, EXE size, and covered bytes; map+chart build duration is logged in
`timings.json` as `coverage_map_build`.

## Attribution Basis

- **Engine API** covers registered script handlers and registrars, combining three registration archives, `DWS-native`
  tags in Ghidra exports, and `(declaration string, handler address)` pairs in native registration calls. For two
  additional registrars, every body instruction is verified against registration and sub-registrar call grammar.
  Duplicate registrations stay in CSV while body area counts once. Size comes from all owned intervals, including
  discontiguous fragments; unbounded addresses stay in the registry with zero area.
- **Data** covers file-backed data sections, bounded Delphi metadata records, and declaration strings addressed by
  specific Engine API registration calls (annotated with purpose in CSV). Remaining likely strings form a separate
  category. Resources, import/export tables, relocations, and headers make up the PE row.
- **Subsystems** are assigned within an established body via IDR unit name, agreed RTTI group, source directory, or
  per-body physical-inventory hint, with evidence type stored on each interval. Game groups are broken down where
  evidence exists (e.g., `XCastleGenerator`, `XAIRegion`, `XCameraTrack`; AI region editor belongs to UI). Shared
  implementation routines count once; internal engine helpers are not automatically rolled into Engine API.
- **Unknown Region** holds unparsed bytes and bodies lacking a sufficiently specific attribution. Neighborhood hints
  appear in `hint` and `tier` columns. Zero blocks with unclear roles stay unknown.
- **Coverage** inherits the [physical inventory](../native-index-audit-20261116/physical/README.md). Only installed
  Pascal and verified source-data build paths increment the counter. Proven ranges may contain owned tails and local
  tables; finer splits require additional ownership evidence. Subsystem lists and sizes evolve with analysis.
- **BSS and TLS** appear as separate virtual ranges whose sizes equal virtual section size minus file-backed raw size,
  without page rounding.

Interval bounds are half-open. Category sums and total coverage reconcile against the current inventory, and address-map
cell totals match EXE size. Historical reports and the recovery registry are opened read-only.

## Refining the Unknown Region

A quick pass reassigned **77,419 bytes** out of Unknown Region. Unit names `XStretchBrush`, `XMiniMap`, `XArmiesViewer`,
and `XSelectionBrush` were cross-checked against IDR class and method names. For anonymous `_Unit…` modules, the rule
applies only to a specific body with an explicitly listed class and no RTTI candidate; adjacent unnamed bodies in the
same unit keep their prior status.

| Reassigned to | Bytes | Basis |
| --- | ---: | --- |
| Game Logic and Groups | 31,119 | `XStretchBrush` and game-manager / scenario class methods |
| Data | 22,759 | 1,114 names passed to `opengl32.dll!wglGetProcAddress` |
| Game UI and Editors | 18,787 | Minimap, armies viewer, selection brush, and editor-manager method |
| Render, Models, and Effects | 2,370 | Named HDR and water class methods |
| World, Terrain, and Navigation | 1,503 | Map generator, topology, object grid, and terrain data methods |
| Script Compiler and Runtime | 300 | Named DS and TX64 class methods |
| Delphi Libraries and Components | 227 | SynEdit keyboard handler and line wrapping |
| Serialization and Archives | 211 | `TOSWZipWriter` methods |
| Networking and Steam | 143 | `TXLan` methods |

OpenGL attribution reuses the [pinned name-reference proof](../native-index-completion-20261116/regions/README.md): the
generator checks the image hash and each null-terminated name's bytes, leaving zero gaps between names in Unknown. After
this pass, Unknown stood at **1,870,813 bytes (32.43% of EXE)**, including unparsed `.bind` and `CODE` regions.
Reassignment preserves ownership bounds and the total established coverage counter of 1,356,797 bytes.

### TXTerrainBorders

An additional **23,451 bytes** at VA `[0x77CC40, 0x7827DB)`, file range `[0x37C040, 0x381BDB)`, moved into **World,
Terrain and Navigation**. Entry is confirmed by the IDR name and relocated slot `TXTerrainBorders.vmt[38]`. Traversal
from entry covers 6,409 instructions, 229 conditional branches, and 610 direct calls with fallthrough, spanning the range
without gaps or overlaps. The sole exit is `ret 4` at `0x7827D8`. Two bytes before entry and nine between exit and the
next owner remained in Unknown.

Verification ruled out overlaps with the working index and accepted intervals, other RTTI entries, relocated interior
pointers, and visible direct jumps from executable sections. The only call-like match at `0x53E919` proved to be a byte
inside a relocated pointer at `0x53E918`. This covers statically observed references and CFG traversal, not live behavior.

The map snapshot uses the [hash and boundary report](terrain-borders-native.json). Re-verify with
[verify_terrain_borders.py](verify_terrain_borders.py) using Capstone 5.0.7 and `pefile` under a claim:

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/verify_terrain_borders.py
```

After this move, Unknown stood at **1,847,362 bytes (32.03% of EXE)**, with established source coverage at **1,356,797 bytes**.

### Batch VMT and RTTI Pass

A batch pass reassigned another **208,323 bytes**, reducing Unknown to **1,639,039 bytes (28.42% of EXE)**. Full
file-interval diffing between maps confirmed every transfer originated in Unknown, source coverage stayed 1,356,797
bytes, and the daily CSV and chart matched byte-for-byte.

- **160,612 bytes → Data.** Covers 139,763 bytes of 3,752 property records, 15,871 bytes of `tkClass` headers, and
  4,978 bytes of dynamic-method tables. Sizes and fields were verified against `TypInfo.pas`, `System.pas`, VMT
  pointers, relocations, and EXE bytes; only previously unknown portions entered the map.
- **47,711 bytes → 286 bodies.** Out of 1,385 VMT entries in unknown `CODE`, bodies passed with consistent category,
  contiguous CFG to `ret`, calls to established owners, and no detected independent interior entries. Largest shares:
  render (22,452 bytes), game logic (13,982), and UI (4,421). Direct calls assume fallthrough. This is static attribution
  with no claim about live path behavior.

[audit_unknown.py](audit_unknown.py) records full range checks and deferral reasons, while compact
[unknown-batch-native.json](unknown-batch-native.json) feeds map generation. Reproduce on the pinned EXE with Capstone
5.0.7 and `pefile`:

```powershell
python decomp/experiments/semantic-coverage-map/build.py .local/unknown-base --omit-native-batch
python tools/recovery.py run --claim CLAIM -- PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/audit_unknown.py .local/unknown-base/ranges.csv .local/unknown-base/audit.json --map-evidence .local/unknown-base/evidence.json
```

The remaining research volume divides into four buckets:

| Volume | Bytes | What closes the gap |
| --- | ---: | --- |
| Undescribed `CODE` intervals | 875,733 | Cross-check saved Ghidra entries, RTTI, IDR, and direct references; verify closed CFGs. For data, use records with verifiable size, field types, and code/metadata references. |
| Bounded `CODE` bodies | 615,930 | Group addresses by VMT and object types; inspect `_Unit313`, `_Unit267`, `_Unit268`, and others at method level, including cross-subsystem calls. |
| `.bind` | 146,800 | Inspect separately as a PE section. Trace file references, readable ranges, and record formats from entry via consumers. Section name and entropy are hints only. |
| Zero `CODE` intervals | 576 | Confirm table format membership or alignment rule from surrounding records. |

Among VMT candidates, 357 need SEH/segment handling, 218 have indirect jumps/calls, 211 need incoming-reference
clarification, 310 lack clear subsystem attribution, and three call unowned addresses. These counts reflect pass
stopping reasons, not confirmed code sizes.

Saved Ghidra analysis for `cossacks.exe-b4b865` was read from a temporary copy without re-analysis.
`functions --with-body` returned 17,146 non-thunk internal functions; none of those entries or contiguous bodies
intersected the remaining undescribed `CODE`. Closing it requires new anchors: direct entries, jump tables, and data
formats, including the largest gaps VA `[0x6FB1E5, 0x703830)` and `[0x6EF016, 0x6F3370)`.

### Local Deep Pass

A local pass across three volumes moved **656,130 bytes** out of Unknown, leaving **982,909 unknown bytes (17.04% of
EXE)**. Installed function bounds and source coverage (1,356,797 bytes) were reconciled against the prior snapshot.

| Refined area | Bytes | Basis |
| --- | ---: | --- |
| Already-bounded `CODE` | 221,747 | Exact IDR addresses, overridden VMT slots, matching `TypeInfo` names/units, installed source layers—including `_Unit313 → XMapGenerator`, `_Unit332 → XCollisionMask`, `_Unit316 → XRecordManager`, and DS/TX64 families. Mixed groups need per-body proof. |
| New `CODE` boundaries | 128,182 | 557 bodies, including 27,060 bytes from `TSteamCallbacksManager` callback table. Direct calls, VMTs, and property pointers gave entries; standard Delphi `finally` reused the verified register/cleanup/continue protocol. Overlaps or interior external refs stay open. |
| `CODE` structures and alignment | 159,401 | 105,513 bytes of Delphi records, 22,313 bytes of Steam/FMOD export-name loader strings, 3,776 bytes for the 471-unit Delphi list, and 27,799 bytes of verified alignment. |
| PE wrapper `.bind` | 146,800 | Header consumers and exact section size confirmed four file ranges; all wrapper code and data map to PE. |

`.bind` VA ranges: service entries `[0x96C000, 0x96C220)`, header `[0x96C220, 0x96C310)`, startup region
`[0x96C310, 0x96EB70)`, and opaque payload `[0x96EB70, 0x98FD70)` (135,680 bytes). Lengths and addresses were verified
against the header-read loop, two copy loops, and startup traversal; opaque payload contents were not interpreted.

[audit_residual.py](audit_residual.py) uses the pinned EXE, prior map, physical inventory, IDR, metadata, and library
witnesses; [residual-native.json](residual-native.json) feeds map generation. Reproduce from original inputs:

```powershell
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/residual-physical
python decomp/experiments/semantic-coverage-map/build.py .local/residual-input --physical .local/residual-physical --omit-residual-audit
PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/audit_residual.py .local/residual-input/ranges.csv .local/residual-physical .local/residual-input/report.json --map-evidence .local/residual-input/evidence.json
```

### Follow-Up Pass on CODE

Another **340,958 bytes** were attributed, bringing Unknown across both local passes from **1,639,039 down to 641,951
bytes** (28.42% → 11.13% of EXE).

| Refined area | Bytes | Basis |
| --- | ---: | --- |
| Already-bounded bodies | 135,754 | Overridden VMT slots, class names/types, multiple consistent source matches for anonymous IDR units, plus 11,226 bytes for the `steamwrap.dll` loader, resolver, and cleanup of all 499 resolved export pointers. |
| New full bodies | 154,412 | 1,203 bodies, including 112 Winsock thunks verified against indices, pointer records, and resolver calls. CFG supports bounded jump tables and additional Delphi SEH forms. |
| Entry basic blocks | 4,787 | 285 entries independently confirmed by call, VMT, or table (including published-method tables); the rest of those functions keeps separate status. |
| JPEG 6b and zlib 1.0.4 `_TEXT` regions | 16,196 | Sizes and SHA-256 match pinned byte-exact C-object proofs; JPEG maps to render, zlib to serialization/archives. |
| Data inside `CODE` | 29,809 | RTTI, strings, values with verified read widths, Winsock export names, and alignment. For 7,814 bytes of `AnsiString`, verified instruction relocation, static `StrRec`, length, and terminator. |

For example, the SynEdit body at VA `[0x8B59C8, 0x8B7E7C)` (9,396 bytes) maps to Delphi Libraries and Components with
nine verified exception frames and four jump tables. For `OSWAnimatedSprite` at VA `[0x7F5474, 0x7F63B8)`, checking
identified false branch-opcode hits inside strings referenced by decoded instructions.

[audit_followup.py](audit_followup.py) and [residual-followup-native.json](residual-followup-native.json) reproduce on
the same physical inventory:

```powershell
python decomp/experiments/semantic-coverage-map/build.py .local/residual-followup-input --physical .local/residual-physical --omit-residual-followup
PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/audit_followup.py .local/residual-followup-input/ranges.csv .local/residual-physical .local/residual-followup-input/report.json --map-evidence .local/residual-followup-input/evidence.json
```

In the full report, `deferred_entries` lists addresses, evidence, and refusal reasons; potential external branches are
recorded as `(instruction address, target address)` pairs. Export the exact Unknown remainder from `ranges.csv` under
category "Unknown Region".

The remainder lies wholly within `CODE`: **258,429 bytes** have established body bounds without confirmed subsystem,
**382,982 bytes** have open code bounds or data format, and **540 bytes** are zero intervals of unknown role.

### Attributing Bounded Bodies

A separate pass attributed **116,309 bytes across 599 bodies**, shrinking Unknown to **525,642 bytes (9.11% of EXE)**.

| Basis | Bytes |
| --- | ---: |
| Class names from verified VMTs, own virtual slots, and constructor references | 44,331 |
| Native imports, typed calls, and relocated strings | 25,540 |
| Passing a specific manager object in `EAX` | 20,644 |
| Numeric instructions and calls to confirmed math routines | 16,540 |
| Delphi Variant dispatchers verified by tag, jump table, and named helper calls | 5,916 |
| Named installed sources | 3,338 |

On `TXProject`, RTTI confirms fields `EditManager` at offset `0x64` and `GameManager` at `0x68`. The audit tracks
receiver propagation through registers across the CFG, verifies receiver-field reads in the callee, and excludes
conflicting types (e.g., VA `0x73C330` → editor, `0x740AB8` → game logic). For `TXGameObjectsGrid` and
`TXCollisionInertia`, raw relocations tie constructor calls to the class and its own destructor slot. Confirmed library
groups include OpenAL and Ogg/Vorbis loaders, Delphi memory allocator, and zlib file-stream wrappers.

```powershell
python decomp/experiments/semantic-coverage-map/build.py .local/bounded-attribution --physical .local/residual-physical --omit-bounded-audit
PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/audit_bounded.py .local/bounded-attribution/ranges.csv .local/residual-physical .local/bounded-attribution/report.json --map-evidence .local/bounded-attribution/evidence.json
```

[Intervals and evidence](residual-bounded-native.json). The full JSON preserves all consistent bases and conflicts.

### Attributing Open Intervals

The next pass assigned another **260,503 bytes**. From that stage's **641,951 bytes (11.13%)**, **265,139 bytes
(4.60% of EXE)** remained.

| Basis | Bytes |
| --- | ---: |
| 954 full bodies, including 17 PE thunks | 144,136 |
| 243 continuations after previously verified entry blocks | 49,470 |
| Delphi strings, OpenAL and Ogg/Vorbis export names, jump tables, scalars, and alignment | 47,913 |
| Additional previously bounded bodies with confirmed attribution | 18,984 |

CFG checking handles `ClassCreate`/`AfterConstruction`, short and long Delphi `finally` jumps, `HandleOnException`
tables, and byte-indexed `case` tables. For two indirect calls, exact fields storing `GetProcAddress` results were
located. New entries are confirmed by VMT/DMT slots, constructor refs, `TMethod` pointer pairs, direct calls, and
standard prologues adjacent to verified objects. Closed CFGs lacking consistent attribution remain in Unknown.

Major resolved bodies include TX64 instruction-descriptor registration, `frmConfig` loading, MD5, and `TXProject`
constructor. Alignment placement is checked against adjacent objects, fill patterns, relocations, and incoming jumps.
In local controls, mutating a saved constructor byte, `case`-map address, typed-`except` target, or import-cell
relocation triggered expected rejection.

For the RTL startup dispatcher, all 14 implementation-selection cells and thunks to named `System`, `SysUtils`, and
`StrUtils` routines were verified; consecutive relocation pairs link each entry to a CPU-specific implementation.
Found entries with closed bounds entered the map.

```powershell
python decomp/experiments/semantic-coverage-map/build.py .local/open-attribution --physical .local/residual-physical --omit-open-audit
PATH_TO_PYTHON decomp/experiments/semantic-coverage-map/audit_open.py .local/open-attribution/ranges.csv .local/residual-physical .local/open-attribution/report.json --map-evidence .local/open-attribution/evidence.json
```

[Intervals and evidence](residual-open-native.json). Remaining **123,136 bytes** belong to bounded bodies, **141,464
bytes** to open `CODE` intervals, and **539 bytes** to unknown zero intervals. The full report records exact addresses
of structurally closed but unattributed bodies and refusal reasons.

### Second Refinement Pass on the Remainder

Out of **265,139 bytes (4.60% of EXE)**, **132,729 bytes** were attributed, leaving **132,410 bytes (2.30% of EXE)**
in Unknown.

| Pass | Assigned |
| --- | ---: |
| Bodies with established bounds | 58,194 bytes |
| Open intervals, continuations, and embedded data | 74,535 bytes |

The first pass attributed 431 bodies: Delphi 7 library code matched immutable instruction bytes with linker-filled
operands masked, while other bodies used exact PE imports, receiver types, and references from registered Engine API
handlers.

The second pass verifies discontiguous fragments of one CFG, nested exceptions with early exit via `TryFinallyExit`,
byte-mapped `case` tables, and computed branches in `FillChar` variants, reconciling spurious incoming-jump hits against
verified operands and embedded data. Recovered boundaries include `TJPEGImage.Compress` continuations, `XStretchBrush`
routines, `XTerrainBorders` height handlers, and FastMM `ReallocMem`. Linked fragments of one body share its original
entry address. UxTheme export names and message strings were verified via native call arguments.

Remainder: **64,745 bytes** bounded, **67,127 bytes** in open `CODE` intervals, and **538 bytes** in zero intervals.
Source coverage is **1,356,797 of 5,768,048 bytes (23.52%)**. CSV verification confirms prior assignments, existing
owner addresses, and source coverage of every interval.

```powershell
$map = 'decomp/experiments/semantic-coverage-map'
$physical = '.local/residual-physical'
$audit = '.local/residual-refinement'
python "$map/build.py" "$audit/base" --physical $physical --omit-refinement-audit
PATH_TO_PYTHON "$map/audit_refinement.py" "$audit/base/ranges.csv" $physical "$audit/bounded.json" --map-evidence "$audit/bounded-evidence.json"
python "$map/build.py" "$audit/with-bounded" --physical $physical --omit-open-refinement
PATH_TO_PYTHON "$map/audit_open_refinement.py" "$audit/with-bounded/ranges.csv" $physical "$audit/open.json" --map-evidence "$audit/open-evidence.json"
```

[Bounded-body bases](residual-refinement-native.json). [Open-pass intervals](residual-open-refinement-native.json).
