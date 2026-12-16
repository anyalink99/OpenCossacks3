> **Historical Act 1 Archive:** This document is preserved for historical reference; current repository layout and documentation live in the root [README.md](../../README.md) and [docs/](../../docs/).

# Recovery Progress

## Act 2 — Engine Modernization and Porting (`src/`, Win64, `engine_ext/`)

After completing **Act 1** (`100.000%`, `5,621,248 / 5,621,248` bytes of DRM-free `cossacks.exe`, `0` bytes remaining), development moved into **Act 2**: a clean standalone-compilable project in [`src/`](src/), a port to modern 64-bit Free Pascal (`x86_64-win64`, eliminating the 2 GB memory limit and 2002 Delphi 7 lock-in), and modern engine enhancement modules ([`src/engine_ext/`](src/engine_ext/)).

| Act 2 Track | Tools / Modules | Status | Key Facts |
| --- | --- | --- | --- |
| **Standalone Win32 Build (`src/`)** | [`tools/build_standalone.py`](tools/build_standalone.py), [`src/engine.dpr`](src/engine.dpr) | **Ready** | Clean `DCC32.EXE` rebuild in **~7.2 s**, **11/11** PE checks against `decomp/game-g/cossacks.exe` (LAA `0x0020`, stack `0x1000000`/`0xF00000`, AMD/NVIDIA GPU exports, sections and imports) + isolated live runtime smoke test. |
| **64-bit Windows Port (`x86_64-win64`)** | [`tools/build_win64.py`](tools/build_win64.py), [`src/compat/`](src/compat/), [`src/vendor/`](src/vendor/) | **Compiled, linked, and launching!** | Local toolchain **FPC 3.2.2 + Lazarus 3.8 LCL** (`.local/fpc64`); **358 units -> native PE32+ `AMD64` `cossacks64.exe` (`10.35 MiB`, `0` errors, `20/20` System32 imports, 0 SDL/Wine/Docker)**; all **230+ inline `asm` blocks** ported to 64-bit Pascal (`0` regressions across 357 units); **live launch on Windows opened the `Cossacks III` window and brought up a native 64-bit OpenGL context without crashes**; 12 Win64 compat shims in `src/compat/` (including `XLCLFormCompat` 14/14 `.dfm` and `XSteamStub64`). |
| **Modern Extensions (`src/engine_ext/`)** | [`src/engine_ext/`](src/engine_ext/), [`c3ai/bridge_client.py`](c3ai/bridge_client.py), [`tools/bench_engine.py`](tools/bench_engine.py) | **22/22 PASS (Win64 + Win32)** | All **22** dual-compiler modules compile with 0 errors and pass live autotests/benchmarks in **FPC Win64 and Delphi 7**: `XReplayScrubber` (**0.25–0.32 ms** bidirectional scrubbing, `5.48×` LZ+RLE), `XReplayHudController` (`121/121`), `XFastBoot` (`50k` cache in `8.76 ms`, `607.9 MiB/s` MT), `XHardwareScaler` (`Potato..Ultra` auto-tuner), `XBatchRenderer` (**20k units in `0.791 ms`**, `201×` fewer draw calls), `XFastFowTerrain` (`0.260 ms` FoW + `5.3 µs` chunk), `XSpatialGridFast` (**20k units in `0.121 ms`**, `63.5×`), `XScriptBytecodeVM` (**`173.92M` opcodes/s**), `XEngineExtHub` (`0` bytes leaked), `XCameraModern`, `XPathfindMT` (**19.58×**), `XModBridgeAPI`, `XCrashGuard`, `XDisplayModern`, `XAssetCache` (`3.64M ops/s`), `XDesyncInspector`, `XAudioModern`, `XInputModern`, `XPerfProfiler`, `XModManager`, `XScriptHandleTable`, `XScriptWin64FFI`. |
| **Engine Wiring and Win64 Fixes** | `engine.dpr`, `WinMain.pas`, `OSWApplicationFileIO.pas`, `OSWPersistentClasses.pas`, `OSWOpenGLTokens.pas`, `XLan.pas`, `XCamera.pas`, `XPath.pas`, `steamwrap.pas` | **Wired and verified** | Wired in `XCrashGuard`, `XLCLFormCompat`, `XDisplayModern` (PMv2 DPI + `-borderless`), `-fastboot`/`-nosplash`, `XSteamStub64`, 128 OpenAL Soft voices, 1 GiB zero-copy `XAssetCache` in VFS, `XCameraModern` + `XPathfindMT`, `CRITICAL-1..4` binary serialization fixes (1B `TValueType`, 10B x87 `Extended` byte-for-byte == Win32, 32-bit script `TypeSize`, `XTopology`), OpenGL ABI/MSAA fixes, removed 100%-CPU busy-wait in `XLan.pas`, and fixed the `rmsaStackString` bug. |
| **Docs, CI, Sandbox, and Regression** | [`tools/test_engine_suite.py`](tools/test_engine_suite.py), [`tools/run_win64_sandbox.py`](tools/run_win64_sandbox.py), [`tools/configure_engine.py`](tools/configure_engine.py), [`docs/PERFORMANCE_AND_FEATURES.md`](docs/PERFORMANCE_AND_FEATURES.md) | **Ready (`ALL PASS`)** | Safe NTFS-junction sandbox (`run_win64_sandbox.py`), 6 `configure_engine.py` presets, `bench_engine.py` benchmark suite (`22/22` in `24.8 s`), GitHub Actions CI, full audits (`WIN64_SERIALIZATION_AUDIT.md`, `SCRIPT_VM_X64_AUDIT.md`, `OPENGL_MODERNIZATION_PLAN.md`, `NETCODE_MODERNIZATION_PLAN.md`, `LCL_DFM_COMPAT.md`, `WIN64_RUNTIME_DLLS.md`). |

### Act 2 Milestones

- [x] **Full linking of 64-bit `cossacks64.exe`**: `src/engine.dpr` (358 units) cleanly compiles and links into PE32+ `AMD64` `cossacks64.exe` (`0` errors, `20/20` native Windows imports) and opens a live `Cossacks III` window with an OpenGL context.
- [ ] **Full gameplay run on 64-bit runtime**: integrate `XLCLFormCompat` + `XSteamStub64` + 64-bit OpenAL/Ogg/Vorbis into the game loop and bring `cossacks64.exe` to loading a full skirmish match.
- [ ] **Launch 64-bit Script VM / x64 JIT**: connect `XScriptHandleTable.pas` + `XScriptWin64FFI.pas` (already ready and verified across 4,854 ABI signatures) to `dsCompiler`/`XDMScript` per `docs/SCRIPT_VM_X64_AUDIT.md`.
- [ ] **Integrate `src/engine_ext/` into the game loop**: connect 13 ready modules into `WinMain` / `TXProject` / `TXWorld` / `TXCamera` / `XLanManager` behind configuration flags and verify in live matches.

---

## Act 1 — Reference Binary Recovery History (100.000% Complete)

15 December 2026, Niotid (waves 3–4, `data-layers`). Code sources and data descriptions cover **5,621,248 / 5,621,248 bytes (100.000000000%)** of the primary DRM-free EXE (**+1,659 bytes** after the published 5,619,589; **0 bytes remaining** across PE headers, `CODE`, `DATA`, `.idata`, `.edata`, `.rdata`, `.reloc`, and `.rsrc`; historical full Steam file metric including the `.bind` wrapper is 5,621,248 / 5,768,048 = 97.454944896%). Added 12 conflict-free layers in `decomp/recovered/project-manifest/data-layers/*.json` (451 entries, 0 overlaps): 190 `vmtInstanceSize` classes (`cmw-data-layer-wave3-20261215` + `wave4-cmw-part1..6-20261215`, 760 bytes), 33 class metadata blocks (`ClassName`, `InitTable`, 4 `DMT`, `TXDebugLinesManager` `FieldTable`/`ClassTable`, 434 bytes), all 12 remaining `DATA` entries and 7 `CODE` entries (`wave4-data-misc-20261215`, 100 bytes — `DownMessage`, `HintWindowClass`, `OSMFrameName`, `ZHmgPoint`, `SysInit.Module`, `GlobalNameSpace`, `InitImports`, `InitResStringImports`, `TOSWOSMVectorFile` VMT slot, interface thunks), 30 Delphi 7 alignment gaps (`align-fill-data-layer-20261215` + `wave4-align-final-20261215`, 55 bytes), and 134 `.reloc` entries (`reloc-data-layer-20261215` + `wave4-reloc-final-20261215`, 310 bytes). All layers are verified by fresh `DCC32.EXE` compilation, end-to-end `source-inventory-v13` (`0.50 s`), and byte-exact `delta_exe_build` with `poisoned_replay` (`0.39 s`, SHA-256 `1a88936e...`). The second axis — editable modules, in-game behavior verification, and standalone building without original fragments — continues.

14 December 2026, Niotid (publication route 20). Code sources and data descriptions cover **5,619,589 / 5,621,248 bytes (99.970486981%)** of the primary DRM-free EXE: +236 bytes after the published 5,619,353 (route 19); 1,659 bytes remaining. Added 4 data batches without changing the code ledger (27,784 bodies / 3,813,214 bytes): the two remaining `vmtIntfTable` pointers (`Variants.TCustomVariantType`, `frmDWSDebugger.TFormDWSDebugger`, 8 bytes — 100% of `vmtIntfTable` closed), the initialized `DATA` section slot `FastcodeUpperCaseIA32` and its binding cell (`0x8F2C9C`, `0x8FC01C`, 8 bytes — 100% of `DATA` section closed), and two Delphi 7 class metadata witness routes (`class-metadata-witness-201-20261214`: 24 classes / 112 bytes; `class-metadata-witness-202-20261214`: 27 classes / 108 bytes). Accounting uses inventory v10. The second axis — module stages — did not change: source edits and in-game behavior verification are pending. [Publication route](decomp/experiments/run-20261214-publication-20/README.md).

9 December 2026, wave 14 (publication route 19). Code sources and data descriptions cover **5,619,353 / 5,621,248 bytes (99.966288625%)** of the primary DRM-free EXE: +3,666 bytes after the published 5,615,687 (route 18); 1,895 bytes remaining. Code: ledger has 27,784 bodies and 3,813,214 proved bytes (+3 bodies, +1,175 bytes; template rounds 357, 358, and CustomDirectoryCell). Fresh code verifiers: 41, of which 39 are zero-credit source revisions (OSW/GLScene, XClouds, XCameraTrack, XSpacePartition, XAnimation, DelphiScript, SynEdit, frmDWSDebugger, etc.). Data — 84 batches: 28 class metadata witnesses (InstanceSize and related fields), 12 initialized globals, TypeInfo tails, relocation words and relocation blocks, linker alignments, literal pools. Accounting uses inventory v10 (order of revisions and absorptions follows their history). The second axis — module stages — did not change: source edits of new bodies and in-game verification are pending. [Publication route](decomp/experiments/run-20261209-publication-19/README.md).

6 December 2026, Niotid. Four batches accepted 106 unique bytes: 16 bytes of Delphi tables, 8 bytes of class sizes, 50 bytes of HIGHLOW words, and 32 bytes of relocation block length and alignment. Total **5,615,687 / 5,621,248 bytes (99.901071790%)**. 2,751 bytes remain to 99.95%. In-game behavior verification stage is pending. [Interval check](decomp/experiments/relocation-block-layout-10-20261206/coverage.json).

6 December 2026, Niotid. Locally accepted 25 HIGHLOW words (50 bytes). Placement verification against the previous revision's inventory gives **5,615,655 / 5,621,248 bytes (99.900502522%)**. 2,783 bytes remain to the 99.95% goal. In-game behavior verification is pending. [Unique delta proof](decomp/experiments/owned-field-relocations-19-20261206/inventory-delta.json).

6 December 2026, local Niotid batch atop route 17. Independent inventory v7 confirmed 5,615,605 of 5,621,248 bytes of the primary EXE (99.899613040%). 2,833 bytes remain to 99.95%. [Inventory summary](decomp/experiments/stock-tables-20261206/inventory-check.json). Two verifiers added 24 bytes of data: the first four words of `Variants.CRangeToType` and eight bytes of `Controls.ModeMap` (16 bytes), plus the `InstanceSize` fields of `System.TInterfacedObject` and `Variants.TCustomVariantType` (8 bytes). For the tables, two address bindings and controlled Pascal edits were verified. For the classes, two full RTL compilations and interface block placements were verified. All four regions pass builds with inverted original bytes. In-game behavior verification is pending. [Tables](decomp/experiments/stock-tables-20261206/README.md) · [Class sizes](decomp/experiments/stock-class-sizes-20261206/README.md).

5–6 December 2026, waves 12 and 13 (publication route 17). Code sources and data descriptions cover **5,615,581 / 5,621,248 bytes (99.899186088%)** of the primary DRM-free EXE: +19,399 bytes after the published 5,596,182 (wave 12 to 5,601,244, wave 13 another 14,337); 5,667 bytes remaining. Code: template rounds 349–356 — natural form 00723E48 (2,355 bytes), LoadNewStyle 0x8A1C88 (1,050 bytes, profile delphi71-xpvm), InternalRender 0x86CC80 (659 bytes), removing DCU slot 00420784, absorbing fragments from earlier rounds into whole procedures (source absorption v1, rounds 353–355), System TInterfacedObject; ledger has 27,781 bodies and 3,812,039 proved bytes (+4,562); fresh code verifiers: 91. Of these, 82 are zero-credit source revisions (anonymous TypeInfo, XTerrainData, OSW/GLScene, real OSWSound unit); they uncovered TypeInfo tails. Data (class metadata, initialized globals, literal pools, alignments, relocation words) — 133 batches. The second axis — module stages — did not change: source edits of new bodies and in-game verification are pending. [Publication route](decomp/experiments/run-20261205-publication-17/README.md).

Niotid batch of 28 November 2026 added 7 Pascal functions (3,696 bytes) and 44,164 bytes of data. Total installed **5,285,149 / 5,621,248 bytes (94.020918486%)**. Source edits with subsequent in-game verification are pending. [Batch composition and checks](decomp/experiments/niotid-coverage-20261128/README.md).

27 November 2026. **Primary binary switched to the official DRM-free release** `decomp/game-g/cossacks.exe` (5,621,248 bytes):
the Steam image without the `.bind` section (SteamStub wrapper, 146,800 bytes, not game code). All nine sections match byte-for-byte,
the header differs in 19 bytes; `setup` derives the file from the pinned reference, and
[the transition check](decomp/experiments/drm-free-reference-20261127/README.md) proves that the full build
reproduces it. The current primary metric is **5,285,149 / 5,621,248 bytes (94.020918486%)**; the full Steam file metric
(5,768,048 bytes) is preserved as historical, and the Steam reference remains an input to accepted proofs.

28 November 2026, night. Another 1,206 procedures, 154,038 bytes of Pascal (template rounds 149–168): agent waves 36–39 across index pools and outside-index entries, rounds under new builder iteration 149 profiles (case with record copy, case with `cmc`, near `finally`), and 763 import thunks (`external` declarations, profile d7-import-thunk-v1). Rule-verified data — 23,821 bytes: 3,896 zero alignment gaps before data, 915 VMT header pointers, 1,066 data-field relocation words, 166 static AnsiStrings, 1,808 operand relocation words, 131 VMT slots, and 1,329 code alignment gaps. Source edits and in-game verification are pending. [Publication route](decomp/experiments/run-20261128-publication-10/README.md).

27 November 2026, day and evening. Another 882 game and library procedures, 471,164 bytes of Pascal (template rounds 113–148: agent waves 26–35 across index pools and outside-index procedures, retries of near-matching drafts, rounds under accepted case-v1, except-v1, and except-v2 profiles) and 52,358 bytes of rule-verified data: 1,178 static AnsiStrings, 2,980 relocation words, 1,557 alignment gaps, 44 literals, and 4,782 VMT slots (inherited, class-declared, and standard negative-offset slots) bound to installed Pascal methods. Primary metric: **5,237,289 / 5,621,248 = 93.169506131%** (Steam file: 87.714769364%). Source edits with subsequent in-game verification are pending. [Publication](decomp/experiments/run-20261127-publication-9/README.md).

Niotid batch of 27 November 2026 added 16 Pascal functions (32,920 bytes) and 62,462 bytes of data. Total installed **4,530,481 / 5,768,048 bytes (78.544439991%)**. Source edits with subsequent in-game verification are pending. [Batch composition and checks](decomp/experiments/niotid-coverage-20261127/README.md).

27 November 2026. The published build has **4,435,099 of 5,768,048 bytes (76.890812975%)** installed. Since 72.882992652%, 216,635 bytes of code and 14,538 bytes of data descriptions were added. Procedure 0073DC30 of 2,582 bytes remained a candidate. [Coverage map](decomp/experiments/semantic-coverage-map/index.html) · [Daily progression](docs/recovery-progress-history/daily.csv).

26 November 2026, day. Another 2,284 game-code procedures, 231,915 bytes of Pascal (rounds 82–95): agent waves 13–21 using dcc32 codegen rules derived from compiler experiments (function result instead of var parameter, frame slot ordering), a search-based translator for near-matching drafts, case jump tables under the strict d7-guarded-dense-case-v1 profile, nested procedures, and outside-index procedures (working-index candidates and new entries from relocated addresses and call targets). Total installed **4,203,926 of 5,768,048 bytes (72.882992652%)**. Source edits with subsequent in-game verification are pending. [Publication](decomp/experiments/run-20261126-publication-5/README.md).

RTTI relocations batch of 26 November 2026 added 7,196 bytes of relocation table entries for pointers in Delphi type and property descriptions. Total installed **3,972,011 / 5,768,048 bytes (68.862308358%)**. Source edits with subsequent in-game verification are pending. [Batch composition and checks](decomp/experiments/niotid-rtti-linker-20261126/README.md).

Niotid batch of 26 November 2026 added 26 Pascal functions (10,493 bytes) and 228,777 bytes of data. Total installed **3,964,815 / 5,768,048 bytes (68.737552115%)**. Source edits with subsequent in-game verification are pending. [Batch composition and checks](decomp/experiments/niotid-coverage-20261126/README.md).

25–26 November 2026, night. Another 893 game-code procedures, 168,283 bytes of Pascal (rounds 77–81). Round 77: seventh agent wave, ten drafts differing only in register allocation (finished by inserting `X := X;` — dcc32 counts such references when choosing register variables without emitting code for them), and four drafts after binding PChar, WideString, and set-constant literal objects. Round 78: 91 floating-point-heavy procedures skipped by earlier waves; agents wrote them from `dlift.py` output (pseudo-Pascal from machine code) and dcc32 codegen rules derived from compiler experiments. Rounds 79–81: 729 small and medium procedures (111,397 bytes) from agent waves 9–12, started from `dlift.py` and the same rules. Plus 1,361 bytes of data under accepted rules (fourth layers of relocation words and alignment). Ledger has 21,863 bodies and 2,469,733 proved bytes. Total installed **3,725,545 of 5,768,048 bytes (64.589355012%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261125-publication-4/README.md).

25 November 2026, evening. Another 215 game-code procedures (291–1,929 bytes), 143,614 bytes of Pascal in rounds 73–76: fourth, fifth, and sixth agent waves (6, 6, and 4 agents), three try/except bodies from earlier waves, and 22 constructors and try-frames proved after fixing frame boundaries (`d7_frames_bounds_v2`: `movsd` record copy inside constructors and try-frames). Plus 14,662 bytes of data under already-accepted rules: operand relocation words of 723 new bodies and data fields (12,554 bytes) and linker alignment adjacent to new bodies (2,108 bytes). Ledger has 20,970 bodies and 2,301,450 proved bytes. Total installed **3,555,901 of 5,768,048 bytes (61.648256048%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261125-publication-3/README.md).

Niotid batch of 25 November 2026 added 222 Pascal functions (47,854 bytes) and 32,247 bytes of data. Total installed **3,397,625 / 5,768,048 bytes (58.904242822%)**. Source edits with subsequent in-game verification are pending. [Batch composition and checks](decomp/experiments/niotid-coverage-20261125/README.md).

25 November 2026, third publication. 351 medium-sized game-code procedures (256–494 bytes), 119,534 bytes of Pascal in three rounds (70–72). Bodies were hand-written by agents working in parallel from disassembly (a pilot and three waves of 4, 6, and 8 agents) and proved via the same strict path: fresh compilation, byte-for-byte comparison, CFG, ABI, and relocation. Ledger has 20,533 bodies and 2,109,982 proved bytes. Total installed **3,317,524 of 5,768,048 bytes (57.515540786%)**. Editing and in-game execution are pending. [Round 70](decomp/experiments/game-template-bodies-70-20261123/README.md), [71](decomp/experiments/game-template-bodies-71-20261123/README.md), [72](decomp/experiments/game-template-bodies-72-20261123/README.md).

25 November 2026, second publication. Integrated the batch from the second rtl-vcl-scan agent: 83 RTL, VCL, SynEdit, Indy, TNT, and Variants bodies (19,008 bytes in ledger), 54 initial-state chunks from six data experiments, and 417 string fields (6,729 bytes) atop the day's first publication overlays. Ledger has 20,182 bodies and 1,990,448 proved bytes. Total installed **3,197,990 of 5,768,048 bytes (55.443193261%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261125-publication-2/README.md).

25 November 2026. Another 67,957 bytes of data that the build now generates by verifiable rules from already-installed code, without new bodies. Delphi linker alignment between source-built elements (30,046 bytes: `90`/`8B C0`/`8D 40 00` padding before code, zeroes before strings); relocation table words for operands of bodies accepted since the previous sweep, for pointer fields in source-built data, and for absolute fixups of C layers (23,788 bytes); type info for 110 game enumerations from Pascal declarations matching Delphi 7 compiler output (10,867 bytes); literals read by installed bodies, verified by compiled literal hashes from link proofs (3,256 bytes). Total installed **3,171,223 of 5,768,048 bytes (54.979136789%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261125-publication/README.md).

24 November 2026, evening. Another 169 template game-code procedures, 15,859 bytes of Pascal, across ten batches (rounds 60–69). The lifter recognizes simple procedures without Self, object function results, field addresses inside objects, fields passed by address, nested try/finally, set union with typed constants, `as`, zeroing Double and Int64 fields, `Result := X; Exit`, stack locals, and byte parameters in `ebx`. New verifiable ownership rule TRYCONT (round 60): code after try/finally not included in the index entry belongs to the procedure if the procedure itself pushes the continuation address, the tail decodes through `ret`, and no index entry begins inside it. Ledger has 20,099 bodies and 1,971,440 proved bytes. Total installed **3,103,266 of 5,768,048 bytes (53.800973917%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261124-publication-2/README.md) · [lifter](tools/d7_lifter/README.md).

24 November 2026. The main build generates **3,087,407 of 5,768,048 EXE bytes (53.526028216%)** from sources. The 19,930 accounted bodies comprise 1,847,761 bytes of Pascal and 107,820 bytes of C. Data descriptions provide another 1,131,826 bytes. Relative to the previous batch, sources added 30,685 bytes of Pascal from Steam, 35,080 bytes of C from zlib, and 121,783 bytes of Delphi data. Compilation of new bodies, bindings, and data restoration after poisoning original bytes were verified. Editing and in-game behavior of the new Steam modules await verification. [Composition and reproduction](decomp/experiments/delphi-wave2-checkpoint-20261124/README.md).

24 November 2026. Another 1,409 template game-code procedures, 103,243 bytes, across 21 batches (rounds 39–59; 59,858 bytes outside the fixed index). Lifter [`tools/d7_lifter`](tools/d7_lifter/README.md) extended: object-path typing, destructors, finalization/initialization sections, `with TX(Source) do`, `var` parameters (strings and dwords), event handler calls, procedure addresses, typed constants in code, `setCC` comparisons, stack arguments of subsequent calls, Single and Boolean fields written via simple moves, `Length`. New verifiable rules in round `build.py`: TypeInfo(AnsiString) cells (round 41), literals in exception paths (round 48), typed constants in the code section (round 54). Ledger has 19,735 bodies and 1,889,260 proved bytes. Total installed **2,581,431 of 5,768,048 bytes (44.753979162%)**. Editing and in-game execution are pending. [Publication](decomp/experiments/run-20261124-publication/README.md).

23 November 2026. Another 907 template game-code procedures, 60,029 bytes, across nine batches (rounds 30–38; `try/except` in a separate layer). The Delphi 7 lifter was moved to [`tools/d7_lifter`](tools/d7_lifter/README.md) and extended: `{$G+}` imported data cells, stack frames and parameters in slots, x87 (Single/Double/Extended), `if A or B` and chains with calls between checks, optimizer fall-through jumps, `is` operator, `downto` loops, `try/except` and `try/finally` with handler tails, multi-fragment index procedures, and procedures outside the fixed index called from VMT or named by IDR (384 bodies, 23,971 outside-index bytes). New strict binding rules: `{$G+}` cell to native cell, x87 constant in code with identical bytes, `vmtSelfPtr` of class `TC<slot>` for `is`; finally-handler tails outside the index entry are accepted only on exact decoding, and `try/except` bodies are proved under the accepted `d7-except-complete-multiframe-v1` profile. Ledger has 18,326 bodies and 1,786,017 proved bytes. Total installed **2,478,188 of 5,768,048 bytes (42.964066873%)**. Editing and in-game execution are pending. Rounds [30](decomp/experiments/game-template-bodies-30-20261123/README.md) · [31](decomp/experiments/game-template-bodies-31-20261123/README.md) · [32](decomp/experiments/game-template-bodies-32-20261123/README.md) · [33](decomp/experiments/game-template-bodies-33-20261123/README.md) · [34](decomp/experiments/game-template-bodies-34-20261123/README.md) · [35](decomp/experiments/game-template-bodies-35-20261123/README.md) · [36](decomp/experiments/game-template-bodies-36-20261123/README.md) · [37](decomp/experiments/game-template-bodies-37-20261123/README.md) · [38](decomp/experiments/game-template-bodies-38-20261123/README.md).

23 November 2026. The IJG JPEG 6b C core from Delphi 7 `jpeg.pas` builds from sources: 43 objects compiled by Borland C++ 5.6 (C++Builder 6), OMF FIXUPP records reproduced at native addresses, 290 rows across index entries, 72,740 bytes of code, mixed build is byte-exact. Another 2,117 template game-code procedures, 79,708 bytes, across 23 batches: properties with RTTI types, bodies with branches, `for` loops, try/finally with string locals, constructors and destructors, `Result` in both branches. Discovered Delphi 7 rules (in the knowledge base): a value reused from `eax`/`ecx`/`edx` was a local variable; `Pointer(A) = Pointer(B)` copies both operands into registers whereas class comparison without casting or via `TObject` does not; a single-use string slot is a temporary variable of a nested call; an object local before `try` is zeroed explicitly; a `Boolean` field occupies one byte. zlib 1.0.4 with BCC 5.6 differs only in instruction scheduling: Borland C++ 5.0 is needed. Ledger has 17,419 bodies and 1,725,988 proved bytes. Total installed **2,418,159 of 5,768,048 bytes (41.923350846%)**. Editing and in-game execution are pending. [JPEG](decomp/experiments/c-jpeg6b-core-20261123/README.md) · [rounds 7](decomp/experiments/game-template-bodies-7-20261123/README.md)–[29](decomp/experiments/game-template-bodies-29-20261123/README.md) · [zlib and BCC 5.6](decomp/experiments/zlib-104-bcc56-20261123/README.md).

23 November 2026. Another 277 template game-code procedures, 6,683 bytes, across five batches. New forms: static calls preserving Self and an argument in `ebx`/`esi`, list membership via IndexOf/Add, nil-checked field chains, `Single` parameters on the stack, `stdcall` wrappers, flag-bit setting, call sequences, and medium-sized methods. Discovered rule: if a field is compared in memory (`cmp [ebx+N], 0`) and read again for a call, it is an `AnsiString` field — Delphi 7 does not keep managed fields in registers. This reproduced 17 "two-field guards" from the first batch plus 17 more procedures. Each body was freshly compiled and strictly proved; calls into unrecovered code are declared boundaries with zero credit. Ledger has 15,012 bodies and 1,573,540 proved bytes. Total installed **2,265,711 of 5,768,048 bytes (39.280377001%)**. Editing and in-game execution are pending. [Round 2](decomp/experiments/game-template-bodies-2-20261123/README.md) · [3](decomp/experiments/game-template-bodies-3-20261123/README.md) · [4](decomp/experiments/game-template-bodies-4-20261123/README.md) · [5](decomp/experiments/game-template-bodies-5-20261123/README.md) · [6](decomp/experiments/game-template-bodies-6-20261123/README.md). A progress metrics table was added to the coverage map page.

23 November 2026. 212 small game-code procedures (`XGameObject`, `XBehaviours`, `XPlayer`, `XGui`, `XSound`, etc.), 4,299 bytes. Pascal written from instruction-shape templates: field access via records, nil-checked calls and getters as borrowed-class methods, string getters via `System.@LStrAsg`, constructors with `inherited Create`. Each body was freshly compiled and strictly proved; calls into unrecovered code are 207 declared boundaries with zero credit. Discovered Delphi 7 codegen rule: Self and index are saved in `ebx`/`esi` only when the result is a class and a static method of the same class is called. Ledger has 14,735 bodies and 1,566,857 proved bytes. Total installed **2,259,028 of 5,768,048 bytes (39.164514581%)**. Editing and in-game execution are pending. [Proofs](decomp/experiments/game-template-bodies-20261123/README.md).

23 November 2026. Nine GLScene bodies (1,355 bytes, 1,316 indexed) previously deferred by the scanner due to anonymous native entry names (`sub_…` or `_unitNN` in IDR). Each was proved via fresh compilation of its installed layer, D7 frame boundaries, and exact replay; calls to unnamed native procedures are declared boundaries with zero credit. Two guards against similar bodies: each compiled procedure is proved at exactly one VA, and each called address maps to exactly one target (thus `004CFD7C` turned out to be `RemoveLights`, not `AddLights`). Ledger has 14,523 bodies and 1,562,558 proved bytes. Total installed **2,254,729 of 5,768,048 bytes (39.089983301%)**. Editing and in-game execution are pending. [Proofs](decomp/experiments/glscene-unnamed-bodies-20261122/README.md).

22 November 2026. Installed 80 bodies from October pilots (4,826 bytes) that the ledger already credited but whose sources were not in the manifest. The sources are the pilot units themselves (only the `unit` header was renamed); each body was re-proved via fresh compilation under the current profile, complete CFG, exact replay, and interval ownership; calls into unrecovered code go through 77 declared native boundaries. No new credit: the ledger still has 14,514 bodies and 1,561,203 proved bytes; the 4,826-byte discrepancy between ledger and installed code is resolved. Total installed **2,253,374 of 5,768,048 bytes (39.066491818%)**. Preflight and the catalog (generator v2) allow only adding new layer labels and a new verifier experiment on an accepted entry. Editing and in-game execution are pending. [Proofs](decomp/experiments/pilot-bodies-20261122/README.md) · [Catalog v2](decomp/experiments/native-index-integration-20261122/README.md).

22 November 2026. Variants, DCU, and GLScene constructor batches: 12,456 bytes of source coverage. 29 Delphi `Variants` bodies (11,940 bytes, including the `_VarOp`/`SimpleVarOp`/`AnyOp` chain proved jointly as a call cycle), 9 `Variants` slots from stock DCU replaced with Pascal under the general rule (261 bytes), and 3 GLScene constructors (255 bytes). New verifiable profiles: Delphi 7 frame boundaries (`d7-frames-bounds-v1`) and exceptions with two-level case tables (`d7-except-sparse-case-v6`, wired into the canonical builder). Total installed **2,248,548 of 5,768,048 bytes (38.982823999%)**. Ledger contains 14,514 bodies and 1,561,203 proved Pascal bytes. Editing and in-game execution are pending. [Variants](decomp/experiments/variants-pascal-remainder-20261122/README.md) · [DCU](decomp/experiments/variants-dcu-slots-20261122/README.md) · [Constructors](decomp/experiments/osw-frame-constructors-20261122/README.md).

22 November 2026. Merged RegExpr, GLScene, and Delphi RTL/VCL batches. Connected 62 Pascal bodies totaling 10,544 bytes and 2,879 bytes of data from sources. Installed **2,236,092 / 5,768,048 bytes (38.766875726%)**. Ledger contains 14,473 bodies and 1,548,747 proved Pascal bytes. In-game behavior checks for this batch are pending. [Batch and verification route](decomp/experiments/combined-publication-20261122/README.md).

22 November 2026. Connected 19 PsAPI strings and 23 SynEdit strings from proved Delphi operands, 942 unique data bytes. Installed **2,222,669 / 5,768,048 bytes (38.534162684%)**. Building two blocks restored the reference after poisoning all 942 bytes. Refusal on text modification was verified for both string forms. [Proofs](decomp/experiments/pascal-string-operand-storage-20261122/README.md).

22 November 2026. Installed 547 bytes of Pascal from Delphi 7 PsAPI, including the loader, `GetProcessMemoryInfo`, and a pair of startup slots. Of these, 8 bytes are outside the historical index. Installed **2,221,727 / 5,768,048 bytes (38.517831336%)**. Ledger contains 14,411 bodies and 1,538,203 proved Pascal bytes. Fresh Delphi, MAP, complete CFG, ABI, and exact replay verified. [Proofs](decomp/experiments/delphi-psapi-20261122/README.md).

22 November 2026. Installed 38 Delphi RTL, VCL, SynEdit, and Indy strings, 548 unique bytes across seven blocks. Installed **2,221,180 / 5,768,048 bytes (38.508348058%)**. Fresh Delphi, MAP, and replay confirmed the source operands. Poisoning 548 bytes in opaque input and rebuilding seven blocks restored the full reference image. [Proofs](decomp/experiments/library-ansi-storage-20261122/README.md).

22 November 2026. One hundred and one SynEdit command-name strings added 2,056 unique data bytes. Installed **2,220,632 / 5,768,048 bytes (38.498847444%)**. Fresh compilation and MAP confirmed the objects and array pointers. Poisoning all 2,056 bytes in opaque input and building the affected block restored the original image. [Proofs](decomp/experiments/synedit-command-name-storage-20261122/README.md).

22 November 2026. Nine pairs of TNT, SynEdit, and Indy startup slots added 486 unique Pascal bytes, of which 302 are outside the historical index. Installed **2,218,576 / 5,768,048 bytes (38.463202803%)**. Ledger contains 14,407 bodies and 1,537,656 proved Pascal bytes. Counter ownership, MAP, complete CFG, ABI, and exact replay verified. [Proofs](decomp/experiments/paired-library-counters-20261122/README.md).

22 November 2026. SynEdit, SynHighlighterPas, and TntClasses finalizers added 138 unique Pascal bytes. Installed **2,218,090 / 5,768,048 bytes (38.454777075%)**. Ledger contains 14,389 bodies and 1,537,170 proved Pascal bytes. Paired startup slots, MAP, complete CFG, ABI, and exact replay verified. [Proofs](decomp/experiments/synedit-tnt-counter-finalization-20261122/README.md).

22 November 2026. Finalizer for SynEdit's `EditorCommandStrs` command-name array added 69 unique Pascal bytes outside the historical index. Installed **2,217,952 / 5,768,048 bytes (38.452384585%)**. Ledger contains 14,386 bodies and 1,537,032 proved Pascal bytes. Fresh compilation, MAP, all 101 entries, ABI, CFG, and exact replay verified. Editing and execution are pending. [Proofs](decomp/experiments/synedit-keycmds-finalization-20261122/README.md).

22 November 2026. Finalizer for Delphi `ExtCtrls` color table added 69 unique Pascal bytes outside the historical index. Installed **2,217,883 / 5,768,048 bytes (38.451188340%)**. Ledger contains 14,385 bodies and 1,536,963 proved Pascal bytes. Fresh compilation, MAP, complete CFG, ABI, relocations, and exact replay verified. Table editing and in-game execution are pending. [Proofs](decomp/experiments/delphi-extctrls-record-finalization-20261122/README.md).

22 November 2026. Compiler-generated unit lifecycle for Delphi `IniFiles` and `TypInfo` added 164 unique Pascal bytes outside the historical index. Installed **2,217,814 / 5,768,048 bytes (38.449992094%)**. Ledger contains 14,384 bodies and 1,536,894 proved Pascal bytes. Fresh compilation, MAP, CFG, managed string ABI, and exact replay verified. Data editing and in-game execution are pending. [Proofs](decomp/experiments/delphi-ini-typinfo-lifecycle-20261122/README.md).

22 November 2026. Delphi `Registry.CloseKey` and two unit lifecycle bodies added 123 unique Pascal bytes, of which 77 are outside the historical index. Installed **2,217,650 / 5,768,048 bytes (38.447148845%)**. Ledger contains 14,380 bodies and 1,536,730 proved Pascal bytes. Fresh Delphi 7, MAP, complete CFG, ABI, relocations, and exact replay verified. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-registry-close-lifecycle-20261122/README.md).

22 November 2026. Two Delphi `SysUtils` bodies replaced stock DCU entries and added 184 bytes of source coverage. Total installed **2,217,527 of 5,768,048 bytes (38.445016408%)**. Ledger contains 14,377 bodies and 1,536,607 proved Pascal bytes. Fresh MAP, CFG, and exact replay for both functions verified. Trial edit and in-game execution are pending. [Proofs and verification procedure](decomp/experiments/delphi-sysutils-calendar-exception-20261122/README.md).

22 November 2026. After merging local and published recovery, 2,217,343 of 5,768,048 bytes (38.441826420%) are installed. Of 748 local bodies, 230 already had published owners. 518 additional bodies totaling 101,992 bytes were installed. The history of both lines is listed below.

22 November 2026, initialized data. The regular build restored another **25,628 of 43,744** inversion-tested DATA bytes from sources. 18,116 bytes of the section still depend on the template. Physical EXE coverage grew to **2,206,447 / 5,768,048 (38.252923693%)**. Changing a single character in Pascal affected the single expected byte of the built EXE. [Sources, proofs, and remainder map](decomp/experiments/data-section-20261122/README.md).

22 November 2026, Windows resources. Of the last 68,479 bytes of the `.rsrc` section, the build reproduces another 68,463 bytes from editable images and descriptions. Inverting all 128,000 bytes of the section leaves exactly 16 bytes of DVCLAL. Overall physical metric is **2,180,819 / 5,768,048 (37.808613937%)**. [Template poisoning and image edit check](decomp/experiments/resource-section-20261122/README.md).

22 November 2026, local audit of the entire `opaque.bin` remainder. Pascal declarations, RTTI, named imports, and three tables added 44,325 unique data bytes. Mixed EXE dependency on the template dropped from 2,012,565 to 1,968,240 bytes. Overall physical metric is **2,112,356 / 5,768,048 (36.621678599%)**. [Proofs and remaining matches](decomp/experiments/opaque-source-audit-20261122/README.md).

21 November 2026, AIX editor and script debugger form layouts without bitmaps. Installed 17,024 physical bytes. Full inventory gives **2,068,031 / 5,768,048 (35.853221055%)**. [Sources and checks](decomp/experiments/editor-form-layout-20261121/README.md).

21 November 2026, editor forms and Windows string tables. Installed 42,497 physical bytes. Full inventory gives **2,051,007 / 5,768,048 (35.558077880%)**. [Sources and checks](decomp/experiments/editor-resource-sources-20261121/README.md).

21 November 2026, building settings, resource, and OpenGL strings from 11 Pascal units. 1,288 strings added 31,053 physical bytes. Full inventory gives **2,008,510 / 5,768,048 (34.821312167%)**. All 23 blocks rebuilt with old strings poisoned. [Sources and verification](decomp/experiments/pascal-constant-storage-20261121/README.md).

21 November 2026, text of 4,837 script API declarations installed from Pascal registration calls. Physically added 388,260 bytes across 16 blocks. Full inventory gives **1,977,457 / 5,768,048 (34.282949795%)**. Three DLLs freshly compiled, each block built with original strings poisoned. [Intervals, boundaries, and checks](decomp/experiments/script-declaration-storage-20261121/README.md).

21 November 2026, GLSL sources in the shared build. Installed 68,492 bytes across 40 intervals, including 68,132 bytes of shader text. Full physical inventory gives **1,589,197 / 5,768,048 (27.551729805%)**. Both blocks verified with original data poisoned and source editing. [Intervals and verification](decomp/experiments/hdr-glsl-storage-20261121/README.md).

21 November 2026, local batch of HDR shader source selectors. Verified 40 bodies, added 2,080 unique bytes. Whole image: **1,520,705 / 5,768,048 (26.364291698%)**. Full checkpoint and runtime for this batch await a separate run. [Sources and proofs](decomp/experiments/hdr-shader-sources-20261121/README.md).

21 November 2026, local batch of stock Variant operators. Verified 12 bodies, added 450 unique bytes. Whole image: **1,518,625 / 5,768,048 (26.328230972%)**. Full checkpoint and runtime for this batch await a separate run. [Sources and proofs](decomp/experiments/stock-variant-operators-20261121/README.md).

21 November 2026, local batch of effect renderer subscriptions. Verified 24 bodies, added 718 unique bytes. Whole image: **1,518,175 / 5,768,048 (26.320429372%)**. Full checkpoint and runtime for this batch await a separate run. [Sources and proofs](decomp/experiments/effect-renderer-subscriptions-20261121/README.md).

21 November 2026, local batch of cadencer subscriptions. Verified 9 bodies, added 387 unique bytes. Whole image: **1,517,457 / 5,768,048 (26.307981487%)**. Full checkpoint and runtime for this batch await a separate run. [Sources and proofs](decomp/experiments/cadencer-subscriber-properties-20261121/README.md).

21 November 2026, separate experimental clone. Installed GetVarDataArrayInfo for 67 bytes. Clone tree coverage **1,516,959 / 5,768,048 bytes of whole EXE (26.299347717%)**. Ledger has 14,173 bodies and 1,521,781 proved Pascal bytes. Editing and in-game execution are pending. [Verification](decomp/experiments/variants-array-info-owner-20261121/README.md).

21 November 2026, local `main`. Delphi socket status and error callback. Installed 1 body for 183 bytes. Coverage **1,516,892 / 5,768,048 bytes of whole EXE (26.298186145%)**. Ledger has 14,172 bodies and 1,521,714 proved Pascal bytes, of which 210,891 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-socket-error-callback-20261121/README.md).

21 November 2026, experimental clone. Three short Delphi virtual methods added 12 unique bytes. Installed **1,517,070 / 5,768,048 bytes of whole EXE (26.301272111%)**. Ledger accounts for 14,179 bodies and 1,521,892 Pascal bytes. Full build of this state and behavior-change verification await a separate checkpoint. [Measurements and proofs](decomp/experiments/recovery-optimization-suite-20261121/README.md).

21 November 2026, experimental clone. Named scan added 4 bytes of Controls.TControl.GetParentComponent. Installed **1,517,058 / 5,768,048 bytes of whole EXE (26.301064069%)**. Ledger accounts for 14,176 bodies and 1,521,880 Pascal bytes. [Threshold measurement and proof](decomp/experiments/named-size-sensitivity-20261121/README.md).

21 November 2026, separate experimental clone. Nested Variants.Increment and AppEvnts.TMultiCaster.BeginDispatch added 95 installed bytes. Clone tree **1,517,054 / 5,768,048 bytes of whole EXE (26.300994721%)**. Ledger has 14,175 bodies and 1,521,876 proved Pascal bytes. Source editing and in-game behavior await verification. [Seven remainder checks](decomp/experiments/remainder-seven-20261121/README.md).

21 November 2026, local `main`. Delphi thread entry and cleanup. Installed 1 body for 165 bytes. Coverage **1,516,709 / 5,768,048 bytes of whole EXE (26.295013495%)**. Ledger has 14,171 bodies and 1,521,531 proved Pascal bytes, of which 210,876 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-thread-entry-20261121/README.md).

21 November 2026, local `main`. Delphi toolbar button positioning. Installed 1 body for 325 bytes. Coverage **1,516,544 / 5,768,048 bytes of whole EXE (26.292152909%)**. Ledger has 14,171 bodies and 1,521,531 proved Pascal bytes, of which 210,876 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-toolbar-button-index-20261121/README.md).

21 November 2026, local `main`. Delphi startup and teardown slots. Installed 5 bodies for 389 bytes. Coverage **1,516,219 / 5,768,048 bytes of whole EXE (26.286518420%)**. Ledger has 14,169 bodies and 1,521,041 proved Pascal bytes, of which 210,840 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-wide-unit-lifecycle-20261121/README.md).

21 November 2026, local `main`. ComboBoxEx collection notification. Installed 1 body for 110 bytes. Coverage **1,515,830 / 5,768,048 bytes of whole EXE (26.279774371%)**. Ledger has 14,169 bodies and 1,521,041 proved Pascal bytes, of which 210,840 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-collection-notify-20261121/README.md).

21 November 2026, local `main`. SynEdit word-wrap display coordinates. Installed 1 body for 177 bytes. Coverage **1,515,720 / 5,768,048 bytes of whole EXE (26.277867313%)**. Ledger has 14,163 bodies and 1,520,542 proved Pascal bytes, of which 210,341 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-wide-bindings-20261121/README.md).

21 November 2026, local `main`. GLScene render state and resource lifecycle. Installed 3 bodies for 156 bytes. Coverage **1,515,543 / 5,768,048 bytes of whole EXE (26.274798684%)**. Ledger has 14,162 bodies and 1,520,365 proved Pascal bytes, of which 210,164 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-render-context-20261121/README.md).

21 November 2026, local `main`. GLScene native persistent collection and vector list serialization. Installed 7 bodies for 962 bytes. Coverage **1,515,387 / 5,768,048 bytes of whole EXE (26.272094130%)**. Ledger has 14,159 bodies and 1,520,209 proved Pascal bytes, of which 210,103 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-native-collections-20261121/README.md).

21 November 2026, local `main`. GLScene scene object lifecycle, bounds and archive accessors. Installed 15 bodies for 735 bytes. Coverage **1,514,425 / 5,768,048 bytes of whole EXE (26.255416044%)**. Ledger has 14,152 bodies and 1,519,247 proved Pascal bytes, of which 209,767 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-scene-lifecycle-20261121/README.md).

21 November 2026, local `main`. GLScene native scene object serialization and sphere geometry. Installed 10 bodies for 1,248 bytes. Coverage **1,513,690 / 5,768,048 bytes of whole EXE (26.242673431%)**. Ledger has 14,137 bodies and 1,518,512 proved Pascal bytes, of which 209,563 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-scene-objects-20261121/README.md).

21 November 2026, local `main`. GLScene texture dispatch, cube map switch and scene child methods. Installed 15 bodies for 937 bytes. Coverage **1,512,442 / 5,768,048 bytes of whole EXE (26.221036996%)**. Ledger has 14,127 bodies and 1,517,264 proved Pascal bytes, of which 208,945 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-texture-dispatch-20261121/README.md).

21 November 2026, local `main`. GLScene material library archive readers, writers, and collection helpers. Installed 6 bodies for 2,537 bytes. Coverage **1,511,505 / 5,768,048 bytes of whole EXE (26.204792332%)**. Ledger has 14,112 bodies and 1,516,327 proved Pascal bytes, of which 208,147 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-material-filers-20261121/README.md).

21 November 2026, local `main`. GLScene native coordinate layout, filer methods, and inertia progress. Installed 5 bodies for 686 bytes. Coverage **1,508,968 / 5,768,048 bytes of whole EXE (26.160808648%)**. Ledger has 14,106 bodies and 1,513,790 proved Pascal bytes, of which 207,910 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-coordinate-layout-20261121/README.md).

21 November 2026, local `main`. GLScene behaviour and particle serialization and nested damping. Installed 4 bodies for 451 bytes. Coverage **1,508,282 / 5,768,048 bytes of whole EXE (26.148915543%)**. Ledger has 14,101 bodies and 1,513,104 proved Pascal bytes, of which 207,365 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-filers-20261121/README.md).

21 November 2026, local `main`. GLScene bitmap conversion, picture cache, and texture methods. Installed 7 bodies for 657 bytes. Coverage **1,507,831 / 5,768,048 bytes of whole EXE (26.141096607%)**. Ledger has 14,097 bodies and 1,512,653 proved Pascal bytes, of which 207,051 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-graphics-20261121/README.md).

21 November 2026, local `main`. Delphi System file records, memory manager, and module callbacks. Installed 21 bodies for 821 bytes. Coverage **1,507,174 / 5,768,048 bytes of whole EXE (26.129706272%)**. Ledger has 14,090 bodies and 1,511,996 proved Pascal bytes, of which 206,565 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-file-allocator-20261121/README.md).

21 November 2026, local `main`. Cadencer and FireFX, OSW subscribers and virtual notifications. Installed 10 bodies for 444 bytes. Coverage **1,506,353 / 5,768,048 bytes of whole EXE (26.115472687%)**. Ledger has 14,069 bodies and 1,511,175 proved Pascal bytes, of which 206,450 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-cadencer-20261121/README.md).

21 November 2026, local `main`. Material name helpers and nested OSW path parsing. Installed 2 bodies for 290 bytes. Coverage **1,505,909 / 5,768,048 bytes of whole EXE (26.107775109%)**. Ledger has 14,059 bodies and 1,510,731 proved Pascal bytes, of which 206,279 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-material-helpers-20261121/README.md).

21 November 2026, local `main`. OSW material fields and notifications, name and texture path list. Installed 6 bodies for 918 bytes. Coverage **1,505,619 / 5,768,048 bytes of whole EXE (26.102747411%)**. Ledger has 14,057 bodies and 1,510,441 proved Pascal bytes, of which 206,114 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-material-entrypoints-20261121/README.md).

21 November 2026, local `main`. OSW binary reader string reading and UTF-8 table bindings. Installed 2 bodies for 410 bytes. Coverage **1,504,701 / 5,768,048 bytes of whole EXE (26.086832148%)**. Ledger has 14,051 bodies and 1,509,523 proved Pascal bytes, of which 205,837 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-filer-string-20261121/README.md).

21 November 2026, local `main`. Sound format registration, table creation, and OSW sound library lookup. Installed 5 bodies for 357 bytes. Coverage **1,504,291 / 5,768,048 bytes of whole EXE (26.079724024%)**. Ledger has 14,049 bodies and 1,509,113 proved Pascal bytes, of which 205,615 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-sound-registration-20261121/README.md).

21 November 2026, local `main`. Fields, dynamic slots, and destructors of GLScene and OSW classes. Installed 13 bodies for 1,087 bytes. Coverage **1,503,934 / 5,768,048 bytes of whole EXE (26.073534756%)**. Ledger has 14,044 bodies and 1,508,756 proved Pascal bytes, of which 205,599 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-method-layouts-20261121/README.md).

21 November 2026, local `main`. Source GLScene entry points for behaviours, particles, text, and sound formats. Installed 6 bodies for 337 bytes. Coverage **1,502,847 / 5,768,048 bytes of whole EXE (26.054689559%)**. Ledger has 14,031 bodies and 1,507,669 proved Pascal bytes, of which 204,858 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/glscene-osw-named-entrypoints-20261121/README.md).

21 November 2026, local `main`. Typed memory manager and Variant wrappers in System. Installed 3 bodies for 80 bytes. Coverage **1,502,510 / 5,768,048 bytes of whole EXE (26.048847028%)**. Ledger has 14,025 bodies and 1,507,332 proved Pascal bytes, of which 204,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-memory-and-variant-delegates-20261121/proof.json).

21 November 2026, local `main`. Error dispatch and typed invocation of the System text output handler. Installed 2 bodies for 201 bytes. Coverage **1,502,430 / 5,768,048 bytes of whole EXE (26.047460077%)**. Ledger has 14,022 bodies and 1,507,252 proved Pascal bytes, of which 204,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-report-callbacks-20261121/proof.json).

21 November 2026, local `main`. Text file closing, diagnostic message output, and System exit code. Installed 4 bodies for 199 bytes. Coverage **1,502,229 / 5,768,048 bytes of whole EXE (26.043975362%)**. Ledger has 14,020 bodies and 1,507,051 proved Pascal bytes, of which 204,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-file-and-error-20261121/proof.json).

21 November 2026, local `main`. Allocator operations, thread state, and System global data. Installed 8 bodies for 520 bytes. Coverage **1,502,030 / 5,768,048 bytes of whole EXE (26.040525322%)**. Ledger has 14,016 bodies and 1,506,852 proved Pascal bytes, of which 204,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-allocator-state-20261121/proof.json).

21 November 2026, local `main`. Editable Delphi System, conversions, and memory allocation. Installed 7 bodies for 587 bytes. Coverage **1,501,510 / 5,768,048 bytes of whole EXE (26.031510140%)**. Ledger has 14,008 bodies and 1,506,332 proved Pascal bytes, of which 204,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-system-editable-runtime-20261121/proof.json).

21 November 2026, local `main`. Vector list reading and null vector check. Installed 2 bodies for 87 bytes. Coverage **1,500,923 / 5,768,048 bytes of whole EXE (26.021333387%)**. Ledger has 14,001 bodies and 1,505,745 proved Pascal bytes, of which 204,347 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vector-reader-and-null-predicate-20261121/proof.json).

21 November 2026, local `main`. GLScene vector lists and Win32 Common Controls queries. Installed 7 bodies for 516 bytes. Coverage **1,500,836 / 5,768,048 bytes of whole EXE (26.019825078%)**. Ledger has 13,999 bodies and 1,505,658 proved Pascal bytes, of which 204,260 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vector-lists-and-win32-queries-20261121/proof.json).

21 November 2026, local `main`. Nested except in the Indy thread constructor. Installed 1 body for 149 bytes. Coverage **1,500,320 / 5,768,048 bytes of whole EXE (26.010879244%)**. Ledger has 13,992 bodies and 1,505,142 proved Pascal bytes, of which 203,823 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-indy-thread-constructor-catch-20261121/proof.json).

21 November 2026, local `main`. List item reading, window handler removal, and receive thread. Installed 3 bodies for 712 bytes. Coverage **1,500,171 / 5,768,048 bytes of whole EXE (26.008296047%)**. Ledger has 13,991 bodies and 1,504,993 proved Pascal bytes, of which 203,797 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-list-stream-and-window-hooks-20261121/proof.json).

21 November 2026, local `main`. Horizontal button layout and Delphi era formatting. Installed 2 bodies for 902 bytes. Coverage **1,499,459 / 5,768,048 bytes of whole EXE (25.995952183%)**. Ledger has 13,988 bodies and 1,504,281 proved Pascal bytes, of which 203,288 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-toolbar-wrap-and-locale-era-20261121/proof.json).

21 November 2026, local `main`. Toolbar layout, exception constructor, Indy, and CommCtrl. Installed 4 bodies for 387 bytes. Coverage **1,498,557 / 5,768,048 bytes of whole EXE (25.980314311%)**. Ledger has 13,986 bodies and 1,503,379 proved Pascal bytes, of which 203,275 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-toolbar-rtl-and-control-abi-20261121/proof.json).

21 November 2026, local `main`. SynEdit bookmarks and Windows common controls initialization. Installed 5 bodies for 386 bytes. Coverage **1,498,170 / 5,768,048 bytes of whole EXE (25.973604935%)**. Ledger has 13,982 bodies and 1,502,992 proved Pascal bytes, of which 203,262 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-bookmarks-and-rtl-20261121/proof.json).

21 November 2026, local `main`. VCL modal form and four nested finally blocks. Installed 1 body for 728 bytes. Coverage **1,497,784 / 5,768,048 bytes of whole EXE (25.966912897%)**. Ledger has 13,977 bodies and 1,502,606 proved Pascal bytes, of which 203,262 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-forms-modal-frame-20261121/README.md).

21 November 2026, local `main`. SynEdit search, replace, and nested range check. Installed 2 bodies for 1,455 bytes. Coverage **1,497,056 / 5,768,048 bytes of whole EXE (25.954291643%)**. Ledger has 13,977 bodies and 1,502,606 proved Pascal bytes, of which 203,262 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-search-and-range-20261121/README.md).

21 November 2026, local `main`. SynEdit constructors and managed Indy SendTo frame. Installed 3 bodies for 403 bytes. Coverage **1,495,601 / 5,768,048 bytes of whole EXE (25.929066471%)**. Ledger has 13,974 bodies and 1,500,423 proved Pascal bytes, of which 202,996 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-construction-and-indy-send-20261121/README.md).

21 November 2026, local `main`. SysUtils path operations and two ImageList.Draw overloads. Installed 4 bodies for 189 bytes. Coverage **1,495,198 / 5,768,048 bytes of whole EXE (25.922079705%)**. Ledger has 13,971 bodies and 1,500,020 proved Pascal bytes, of which 202,982 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-path-and-imagelist-overloads-20261121/README.md).

21 November 2026, local `main`. ListView serialization and complete notification and window message handlers. Installed 3 bodies for 5,675 bytes. Coverage **1,495,009 / 5,768,048 bytes of whole EXE (25.918803034%)**. Ledger has 13,967 bodies and 1,499,831 proved Pascal bytes, of which 202,958 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-list-and-window-dispatch-20261121/README.md).

21 November 2026, local `main`. Complete DIB reading with compression format condition. Installed 1 body for 1,387 bytes. Coverage **1,489,334 / 5,768,048 bytes of whole EXE (25.820416196%)**. Ledger has 13,964 bodies and 1,494,156 proved Pascal bytes, of which 198,925 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-bitmap-read-dib-compression-20261121/README.md).

21 November 2026, local `main`. TWideStrings collection and eight-byte Delphi WSDL record. Installed 6 bodies for 340 bytes. Coverage **1,487,947 / 5,768,048 bytes of whole EXE (25.796369933%)**. Ledger has 13,963 bodies and 1,492,769 proved Pascal bytes, of which 198,597 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-wsdl-wide-string-record-20261121/README.md).

21 November 2026, local `main`. Nested SynEdit registry settings handler. Installed 1 body for 171 bytes. Coverage **1,487,607 / 5,768,048 bytes of whole EXE (25.790475391%)**. Ledger has 13,957 bodies and 1,492,429 proved Pascal bytes, of which 198,597 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-registry-handler-20261121/README.md).

21 November 2026, local `main`. ListBox styles, THintAction creation, and Clipboard initialization. Installed 3 bodies for 389 bytes. Coverage **1,487,436 / 5,768,048 bytes of whole EXE (25.787510784%)**. Ledger has 13,956 bodies and 1,492,258 proved Pascal bytes, of which 198,426 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-listbox-hint-clipboard-20261121/README.md).

21 November 2026, local `main`. Form and ComboBox reading, fallback free-space calculation. Installed 3 bodies for 845 bytes. Coverage **1,487,047 / 5,768,048 bytes of whole EXE (25.780766734%)**. Ledger has 13,953 bodies and 1,491,869 proved Pascal bytes, of which 198,377 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-guards-and-disk-space-20261121/README.md).

21 November 2026, local `main`. Large VCL constructors and FlipChildren. Installed 5 bodies for 2,026 bytes. Coverage **1,486,202 / 5,768,048 bytes of whole EXE (25.766117064%)**. Ledger has 13,950 bodies and 1,491,024 proved Pascal bytes, of which 197,532 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-large-vcl-constructors-and-flip-20261121/README.md).

21 November 2026, local `main`. Nested Forms procedures, SynEdit callbacks, and Int64 minimum. Installed 6 bodies for 755 bytes. Coverage **1,484,176 / 5,768,048 bytes of whole EXE (25.730992530%)**. Ledger has 13,945 bodies and 1,488,998 proved Pascal bytes, of which 196,906 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-lexical-callbacks-and-longint64-20261121/README.md).

21 November 2026, local `main`. Managed ComCtrls and TNT lifecycle. Installed 4 bodies for 447 bytes. Coverage **1,483,421 / 5,768,048 bytes of whole EXE (25.717903180%)**. Ledger has 13,939 bodies and 1,488,243 proved Pascal bytes, of which 196,781 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-and-tnt-managed-lifecycle-20261121/README.md).

21 November 2026, local `main`. SysUtils finalizer and typed RTL cleanup. Installed 1 body for 382 bytes. Coverage **1,482,974 / 5,768,048 bytes of whole EXE (25.710153591%)**. Ledger has 13,935 bodies and 1,487,796 proved Pascal bytes, of which 196,561 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-sysutils-shutdown-20261121/README.md).

21 November 2026, local `main`. SynEdit constructors, images, and keys. Installed 7 bodies for 1,532 bytes. Coverage **1,482,592 / 5,768,048 bytes of whole EXE (25.703530900%)**. Ledger has 13,935 bodies and 1,487,796 proved Pascal bytes, of which 196,561 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-stable-constructors-and-helpers-20261121/README.md).

21 November 2026, local `main`. Indy stack and global data initialization. Installed 5 bodies for 713 bytes. Coverage **1,481,060 / 5,768,048 bytes of whole EXE (25.676970788%)**. Ledger has 13,927 bodies and 1,485,882 proved Pascal bytes, of which 196,049 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-indy-stack-global-lifecycle-20261121/README.md).

21 November 2026, local `main`. VCL and Indy constructors. Installed 9 bodies for 1,505 bytes. Coverage **1,480,347 / 5,768,048 bytes of whole EXE (25.664609587%)**. Ledger has 13,922 bodies and 1,485,169 proved Pascal bytes, of which 195,402 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-window-component-constructors-batch-20261121/README.md).

21 November 2026, local `main`. Winsock: loading, dispatcher, and lifecycle. Installed 6 bodies for 530 bytes. Coverage **1,478,842 / 5,768,048 bytes of whole EXE (25.638517571%)**. Ledger has 13,913 bodies and 1,483,664 proved Pascal bytes, of which 194,864 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-winsock-lifecycle-batch-20261121/README.md).

21 November 2026, local `main`. Nested DoClick body in VCL Menus. Installed 1 body for 337 bytes. Coverage **1,478,312 / 5,768,048 bytes of whole EXE (25.629329021%)**. Ledger has 13,907 bodies and 1,483,134 proved Pascal bytes, of which 194,765 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-menu-shortcut-nested-20261121/README.md).

21 November 2026, local `main`. Recovered SysUtils startup and import table checks. Installed 1 body for 113 bytes. Coverage **1,477,975 / 5,768,048 bytes of whole EXE (25.623486490%)**. Ledger has 13,906 bodies and 1,482,797 proved Pascal bytes, of which 194,735 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-sysutils-bootstrap-20261121/README.md).

21 November 2026, local `main`. Recovered guarded lifecycle of Controls and WinHelpViewer. Installed 4 bodies for 457 bytes. Coverage **1,477,862 / 5,768,048 bytes of whole EXE (25.621527421%)**. Ledger has 13,905 bodies and 1,482,684 proved Pascal bytes, of which 194,622 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-bootstrap-frames-20261121/README.md).

21 November 2026, local `main`. Recovered VCL and Indy with typed indirect calls. Installed 3 bodies for 476 bytes. Coverage **1,477,405 / 5,768,048 bytes of whole EXE (25.613604464%)**. Ledger has 13,901 bodies and 1,482,227 proved Pascal bytes, of which 194,375 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-indirect-api-and-fetch-20261121/README.md).

21 November 2026, local `main`. Recovered Graphics, Menus, and Themes lifecycle via Delphi RTTI. Installed 4 bodies for 638 bytes. Coverage **1,476,929 / 5,768,048 bytes of whole EXE (25.605352105%)**. Ledger has 13,898 bodies and 1,481,751 proved Pascal bytes, of which 194,114 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-unit-managed-storage-20261121/README.md).

21 November 2026, local `main`. Recovered DragDone and ImageList saving. Installed 2 bodies for 991 bytes. Coverage **1,476,291 / 5,768,048 bytes of whole EXE (25.594291171%)**. Ledger has 13,894 bodies and 1,481,113 proved Pascal bytes, of which 193,476 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-private-runtime-slots-20261121/README.md).

21 November 2026, local `main`. Recovered narrow and wide Win32 window wrappers. Installed 2 bodies for 172 bytes. Coverage **1,475,300 / 5,768,048 bytes of whole EXE (25.577110315%)**. Ledger has 13,894 bodies and 1,481,113 proved Pascal bytes, of which 193,476 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-win32-window-abi-20261121/README.md).

21 November 2026, local `main`. Recovered Delphi MultiMon package and shared Win32 API loader. Installed 9 bodies for 1,490 bytes. Coverage **1,475,128 / 5,768,048 bytes of whole EXE (25.574128371%)**. Ledger has 13,890 bodies and 1,479,950 proved Pascal bytes, of which 193,092 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-monitor-dispatch-20261121/README.md).

21 November 2026, local `main`. Recovered VCL batch across multiple execution graphs. Installed 11 bodies for 2,358 bytes. Coverage **1,473,638 / 5,768,048 bytes of whole EXE (25.548296408%)**. Ledger has 13,881 bodies and 1,478,460 proved Pascal bytes, of which 191,911 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-multi-unit-body-batch-20261121/README.md).

21 November 2026, local `main`. Recovered Delphi initializers with import tables. Installed 6 bodies for 364 bytes. Coverage **1,471,280 / 5,768,048 bytes of whole EXE (25.507416027%)**. Ledger has 13,870 bodies and 1,476,102 proved Pascal bytes, of which 190,874 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-unit-import-tables-20261121/README.md).

21 November 2026, local `main`. Recovered Indy service lookup by name and port. Installed 2 bodies for 483 bytes. Coverage **1,470,916 / 5,768,048 bytes of whole EXE (25.501105400%)**. Ledger has 13,864 bodies and 1,475,738 proved Pascal bytes, of which 190,510 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-indy-service-lookups-20261121/README.md).

21 November 2026, local `main`. Explicit initialization and finalization sections of Delphi units. Installed 18 bodies for 915 bytes. Coverage **1,470,433 / 5,768,048 bytes of whole EXE (25.492731683%)**. Ledger has 13,862 bodies and 1,475,255 proved Pascal bytes, of which 190,161 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-unit-lifecycle-20261121/README.md).

21 November 2026, local `main`. Themes overloads and SynEdit scroll handlers. Installed 5 bodies for 3,014 bytes. Coverage **1,469,518 / 5,768,048 bytes of whole EXE (25.476868431%)**. Ledger has 13,844 bodies and 1,474,340 proved Pascal bytes, of which 189,521 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-theme-overloads-and-scroll-20261121/README.md).

21 November 2026, local `main`. Delphi handler tails in JPEG, TNT, and VCL. Installed 5 bodies for 3,084 bytes. Coverage **1,466,504 / 5,768,048 bytes of whole EXE (25.424615052%)**. Ledger has 13,839 bodies and 1,471,326 proved Pascal bytes, of which 187,533 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-compiler-exception-tails-20261121/README.md).

21 November 2026, local `main`. Delphi CopyBitmap and related methods with early exit through finally. Installed 3 bodies for 2,566 bytes. Coverage **1,463,420 / 5,768,048 bytes of whole EXE (25.371148090%)**. Ledger has 13,834 bodies and 1,468,242 proved Pascal bytes, of which 185,384 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-early-finally-unwind-20261121/README.md).

21 November 2026, local `main`. Large VCL jump tables in toolbar and window handlers. Installed 4 bodies for 4,225 bytes. Coverage **1,460,854 / 5,768,048 bytes of whole EXE (25.326661637%)**. Ledger has 13,831 bodies and 1,465,676 proved Pascal bytes, of which 184,623 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-switch-dispatch-20261121/README.md).

21 November 2026, local `main`. Streams, JPEG, and Delphi bitmap initialization. Installed 6 bodies for 1,744 bytes. Coverage **1,456,629 / 5,768,048 bytes of whole EXE (25.253413286%)**. Ledger has 13,827 bodies and 1,461,451 proved Pascal bytes, of which 181,514 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-stream-jpeg-and-bitmap-20261121/README.md).

21 November 2026, local `main`. Window handlers and bodies checking Delphi exception stacks. Installed 8 bodies for 2,379 bytes. Coverage **1,454,885 / 5,768,048 bytes of whole EXE (25.223177754%)**. Ledger has 13,821 bodies and 1,459,707 proved Pascal bytes, of which 180,942 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-except-frame-stacks-20261121/README.md).

21 November 2026, local `main`. Both branches of Delphi menu drawing with Windows themes. Installed 2 bodies for 4,688 bytes. Coverage **1,452,506 / 5,768,048 bytes of whole EXE (25.181933299%)**. Ledger has 13,813 bodies and 1,457,328 proved Pascal bytes, of which 180,059 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-themed-menu-draw-20261121/README.md).

21 November 2026, local `main`. Delphi file and window methods with shared data bindings. Installed 16 bodies for 5,291 bytes. Coverage **1,447,818 / 5,768,048 bytes of whole EXE (25.100657970%)**. Ledger has 13,811 bodies and 1,452,640 proved Pascal bytes, of which 180,019 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-exception-data-bindings-20261121/README.md).

21 November 2026, local `main`. Standard Delphi handlers with try/except. Installed 26 bodies for 5,204 bytes. Coverage **1,442,527 / 5,768,048 bytes of whole EXE (25.008928497%)**. Ledger has 13,795 bodies and 1,447,349 proved Pascal bytes, of which 176,640 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-except-multiframe-20261121/README.md).

21 November 2026, local `main`. Calls from the SynEdit dispatcher. Installed 2 bodies for 229 bytes. Coverage **1,437,323 / 5,768,048 bytes of whole EXE (24.918707334%)**. Ledger has 13,769 bodies and 1,442,145 proved Pascal bytes, of which 174,866 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-editor-dispatcher-callees-20261121/proof.json).

21 November 2026, local `main`. SynEdit jump tables and handlers. Installed 5 bodies for 14,414 bytes. Coverage **1,437,094 / 5,768,048 bytes of whole EXE (24.914737187%)**. Ledger has 13,767 bodies and 1,441,916 proved Pascal bytes, of which 174,866 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-switch-tables-20261121/README.md).

21 November 2026, local `main`. VCL window focus, keyboard shortcuts, and cursor positioning. Installed 3 bodies for 2,890 bytes. Coverage **1,422,680 / 5,768,048 bytes of whole EXE (24.664843288%)**. Ledger has 13,762 bodies and 1,427,502 proved Pascal bytes, of which 164,993 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-form-and-lead-byte-20261121/README.md).

21 November 2026, local `main`. Popup menus, keyboard shortcuts, and VCL help contents. Installed 3 bodies for 2,044 bytes. Coverage **1,419,790 / 5,768,048 bytes of whole EXE (24.614739683%)**. Ledger has 13,759 bodies and 1,424,612 proved Pascal bytes, of which 163,868 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-popup-window-and-help-20261121/README.md).

21 November 2026, local `main`. Graphics resource managers, grid, and VCL toolbars. Installed 7 bodies for 2,456 bytes. Coverage **1,417,746 / 5,768,048 bytes of whole EXE (24.579303085%)**. Ledger has 13,756 bodies and 1,422,568 proved Pascal bytes, of which 163,046 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-brushes-grid-and-toolbar-20261121/README.md).

21 November 2026, local `main`. Drag-and-drop and SynEdit undo block exit. Installed 2 bodies for 954 bytes. Coverage **1,415,290 / 5,768,048 bytes of whole EXE (24.536723689%)**. Ledger has 13,749 bodies and 1,420,112 proved Pascal bytes, of which 161,392 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-drag-and-undo-20261121/README.md).

21 November 2026, local `main`. SynEdit gutter, gradients, and word selection. Installed 6 bodies for 3,821 bytes. Coverage **1,414,336 / 5,768,048 bytes of whole EXE (24.520184298%)**. Ledger has 13,747 bodies and 1,419,158 proved Pascal bytes, of which 160,465 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-gutter-and-word-selection-20261121/README.md).

21 November 2026, local `main`. Button glyphs and transparent blitting in VCL. Installed 2 bodies for 2,153 bytes. Coverage **1,410,515 / 5,768,048 bytes of whole EXE (24.453940050%)**. Ledger has 13,741 bodies and 1,415,337 proved Pascal bytes, of which 158,364 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-glyph-cache-and-mask-blit-20261121/README.md).

21 November 2026, local `main`. Bitmap drawing, window messages, and Delphi finally completion. Installed 10 bodies for 2,856 bytes. Coverage **1,408,362 / 5,768,048 bytes of whole EXE (24.416613731%)**. Ledger has 13,739 bodies and 1,413,184 proved Pascal bytes, of which 158,270 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-vcl-drawing-and-window-finally-20261121/README.md).

21 November 2026, local `main`. VCL icons, SynEdit fonts, JPEG settings, and Indy strings. Installed 6 bodies for 1,320 bytes. Coverage **1,405,506 / 5,768,048 bytes of whole EXE (24.367099580%)**. Ledger has 13,729 bodies and 1,410,328 proved Pascal bytes, of which 156,802 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-icon-font-and-indy-initializers-20261121/README.md).

21 November 2026, local `main`. SynEdit tabbing, indentation, and command redo. Installed 5 bodies for 2,976 bytes. Coverage **1,404,186 / 5,768,048 bytes of whole EXE (24.344214889%)**. Ledger has 13,723 bodies and 1,409,008 proved Pascal bytes, of which 156,097 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-tab-indent-redo-20261121/README.md).

21 November 2026, local `main`. Indy socket error code translation table. Installed 1 body for 1,031 bytes. Coverage **1,401,210 / 5,768,048 bytes of whole EXE (24.292620311%)**. Ledger has 13,718 bodies and 1,406,032 proved Pascal bytes, of which 155,662 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-indy-socket-error-cases-20261121/README.md).

21 November 2026, local `main`. Text and line insertion with SynEdit mark updates. Installed 4 bodies for 1,876 bytes. Coverage **1,400,179 / 5,768,048 bytes of whole EXE (24.274745980%)**. Ledger has 13,717 bodies and 1,405,001 proved Pascal bytes, of which 155,397 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-insertion-closure-20261121/README.md).

21 November 2026, local `main`. SynEdit scrolling and mark updates, Indy socket lists. Installed 4 bodies for 790 bytes. Coverage **1,398,303 / 5,768,048 bytes of whole EXE (24.242221979%)**. Ledger has 13,713 bodies and 1,403,125 proved Pascal bytes, of which 155,364 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-editor-marks-and-socket-lists-20261121/README.md).

21 November 2026, local `main`. SynEdit mark methods and TNT wide lists. Installed 2 bodies for 266 bytes. Coverage **1,397,513 / 5,768,048 bytes of whole EXE (24.228525838%)**. Ledger has 13,709 bodies and 1,402,335 proved Pascal bytes, of which 155,149 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-editor-and-wide-collection-slots-20261121/README.md).

21 November 2026, local `main`. Recovered dialog constructor, SynEdit caret, and IsNan for Single. Installed 4 bodies for 768 bytes. Coverage **1,397,247 / 5,768,048 bytes of whole EXE (24.223914225%)**. Ledger has 13,707 bodies and 1,402,069 proved Pascal bytes, of which 154,883 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-construction-caret-and-float-20261121/README.md).

21 November 2026, local `main`. Recovered TNT wide-string copying and Indy file helper. Installed 3 bodies for 826 bytes. Coverage **1,396,479 / 5,768,048 bytes of whole EXE (24.210599496%)**. Ledger has 13,703 bodies and 1,401,301 proved Pascal bytes, of which 154,274 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-wide-assign-and-file-20261121/README.md).

21 November 2026, local `main`. Recovered line rendering, gutter marks, and highlighter settings in SynEdit. Installed 12 bodies for 4,268 bytes. Coverage **1,395,653 / 5,768,048 bytes of whole EXE (24.196279227%)**. Ledger has 13,700 bodies and 1,400,475 proved Pascal bytes, of which 153,448 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-render-and-registry-20261121/README.md).

21 November 2026, local `main`. Recovered SynEdit editor constructor, scrolling, and key bindings. Installed 4 bodies for 1,606 bytes. Coverage **1,391,385 / 5,768,048 bytes of whole EXE (24.122285390%)**. Ledger has 13,688 bodies and 1,396,207 proved Pascal bytes, of which 152,057 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-synedit-construction-and-input-20261121/README.md).

21 November 2026, local `main`. Recovered Math overloads, registry constructors, and TWideStrings operations. Installed 14 bodies for 788 bytes. Coverage **1,389,779 / 5,768,048 bytes of whole EXE (24.094442349%)**. Ledger has 13,684 bodies and 1,394,601 proved Pascal bytes, of which 152,057 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-wide-strings-and-math-20261121/README.md).

21 November 2026, local `main`. Recovered ComboBoxEx window initialization and WinHelp/AppEvnts constructors. Installed 3 bodies for 946 bytes. Coverage **1,388,991 / 5,768,048 bytes of whole EXE (24.080780881%)**. Ledger has 13,670 bodies and 1,393,813 proved Pascal bytes, of which 152,057 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-combo-and-event-lifetimes-20261121/README.md).

21 November 2026, local `main`. Recovered dialog forms, TCanvas operations, and cursor setting. Installed 7 bodies for 3,166 bytes. Coverage **1,388,045 / 5,768,048 bytes of whole EXE (24.064380185%)**. Ledger has 13,667 bodies and 1,392,867 proved Pascal bytes, of which 151,183 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-dialog-and-canvas-20261121/README.md).

21 November 2026, local `main`. Delphi ScktComp server thread constructor. Installed 1 body for 117 bytes. Coverage **1,384,879 / 5,768,048 bytes of whole EXE (24.009491599%)**. Ledger has 13,660 bodies and 1,389,701 proved Pascal bytes, of which 150,906 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-variant-manager-and-stream-writer-20261121/proof.json).

21 November 2026, local `main`. Installed case graphs for window, dialog, and Grids scrolling. Installed 3 bodies for 1,091 bytes. Coverage **1,384,762 / 5,768,048 bytes of whole EXE (24.007463183%)**. Ledger has 13,659 bodies and 1,389,584 proved Pascal bytes, of which 150,906 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-window-dispatch-cases-20261121/proof.json).

21 November 2026, local `main`. Installed Menus, Variants, and VCL virtual methods via independent slots. Installed 13 bodies for 2,189 bytes. Coverage **1,383,671 / 5,768,048 bytes of whole EXE (23.988548639%)**. Ledger has 13,656 bodies and 1,388,493 proved Pascal bytes, of which 150,529 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-menus-variants-and-visuals-20261121/proof.json).

21 November 2026, local `main`. Installed docking serialization, layout enumeration, and VCL/TNT list constructors. Installed 4 bodies for 1,232 bytes. Coverage **1,381,482 / 5,768,048 bytes of whole EXE (23.950598192%)**. Ledger has 13,643 bodies and 1,386,304 proved Pascal bytes, of which 149,524 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-typed-stream-and-controls-20261121/proof.json).

21 November 2026, local `main`. Installed VCL, SynEdit, and TNT batch with proved class and address bindings. Installed 21 bodies for 3,802 bytes. Coverage **1,380,250 / 5,768,048 bytes of whole EXE (23.929239146%)**. Ledger has 13,639 bodies and 1,385,072 proved Pascal bytes, of which 149,085 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-local-bindings-20261121/proof.json).

21 November 2026, local `main`. Installed Delphi VCL jump tables and the next GetPropInfo overload. Installed 5 bodies for 1,893 bytes. Coverage **1,376,448 / 5,768,048 bytes of whole EXE (23.863324300%)**. Ledger has 13,618 bodies and 1,381,270 proved Pascal bytes, of which 147,510 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-dense-and-nested-20261121/proof.json).

21 November 2026, local `main`. Installed Delphi VCL and RTL batch for graphics, windows, controls, and RTTI. Installed 31 bodies for 6,657 bytes. Coverage **1,374,555 / 5,768,048 bytes of whole EXE (23.830505571%)**. Ledger has 13,613 bodies and 1,379,377 proved Pascal bytes, of which 147,211 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/delphi-local-batch-20261121/proof.json).

21 November 2026, local `main`. Recovered two Delphi Exception constructors with formatting. Installed 2 bodies for 275 bytes. Coverage **1,367,898 / 5,768,048 bytes of whole EXE (23.715093910%)**. Ledger has 13,582 bodies and 1,372,720 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-exception-formats-20261121/README.md).

21 November 2026, local `main`. Recovered Delphi string resource lookup via LoadStr. Installed 1 body for 115 bytes. Coverage **1,367,623 / 5,768,048 bytes of whole EXE (23.710326266%)**. Ledger has 13,580 bodies and 1,372,445 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-resource-lookup-20261121/README.md).

21 November 2026, local `main`. Recovered StrFmt overload for a caller-supplied ANSI buffer. Installed 1 body for 73 bytes. Coverage **1,367,508 / 5,768,048 bytes of whole EXE (23.708332524%)**. Ledger has 13,579 bodies and 1,372,330 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-strfmt-20261121/README.md).

21 November 2026, local `main`. Recovered date encoding and decoding with the verified MonthDays table. Installed 2 bodies for 541 bytes. Coverage **1,367,435 / 5,768,048 bytes of whole EXE (23.707066931%)**. Ledger has 13,578 bodies and 1,372,257 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-date-tables-20261121/README.md).

21 November 2026, local `main`. Recovered last-character pointer, delimiter lookup, and ANSI buffer copy. Installed 3 bodies for 186 bytes. Coverage **1,366,894 / 5,768,048 bytes of whole EXE (23.697687675%)**. Ledger has 13,576 bodies and 1,371,716 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-ansi-copy-delimiters-20261121/README.md).

21 November 2026, local `main`. Recovered wide Trim overload and three ANSI buffer functions. Installed 4 bodies for 208 bytes. Coverage **1,366,708 / 5,768,048 bytes of whole EXE (23.694463014%)**. Ledger has 13,573 bodies and 1,371,530 proved Pascal bytes, of which 145,105 are outside the index. Trial edit and in-game execution are pending. [Proofs](decomp/experiments/rtl-string-buffers-20261121/README.md).

20 November 2026, local `main`. Installed nested path helper `SysUtils.ExtractFilePathNoDrive` for 100 bytes. Installed **1,366,500 / 5,768,048 bytes of whole EXE (23.690856942%)**. Ledger has 13,569 bodies and 1,371,322 proved Pascal bytes, of which 145,105 are outside the index. Shared checkpoint, trial edit, and in-game execution are pending. [Proof](decomp/experiments/rtl-relative-path-20261121/README.md).

20 November 2026, local `main`. One fresh `RTLProbe123` compilation checked 91 `Classes` and `SysUtils` addresses. Installed 10 bodies for 2,602 bytes, including 2,143 bytes outside the fixed index. Installed **1,366,400 / 5,768,048 bytes of whole EXE (23.689123253%)**. Ledger has 13,568 bodies and 1,371,222 proved Pascal bytes, of which 145,105 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/rtl-probe123-batch-20261120/README.md).

20 November 2026, local `main`. Installed five `Contnrs` and `SyncObjs` constructors for 341 bytes. Installed **1,363,798 / 5,768,048 bytes of whole EXE (23.644012671%)**. Ledger has 13,558 bodies and 1,368,620 proved Pascal bytes, of which 142,962 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/rtl-container-event-constructors-20261120/README.md).

20 November 2026, local `main`. Installed `Forms` keyboard overload and two local `Grids` axis calculation functions for 380 bytes. Installed **1,363,457 / 5,768,048 bytes of whole EXE (23.638100793%)**. Ledger has 13,553 bodies and 1,368,279 proved Pascal bytes, of which 142,962 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/vcl-stock-overloads-20261120/README.md).

20 November 2026, local `main`. Installed full `TFileStream` constructor, `TCollection.Assign`, two `TStrings.Error` overloads, and `SysUtils.Abort`. The batch added 651 bytes, including 48 bytes outside the fixed index. Installed **1,363,077 / 5,768,048 bytes of whole EXE (23.631512775%)**. Ledger has 13,550 bodies and 1,367,899 proved Pascal bytes, of which 142,962 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/rtl-managed-file-and-collections-20261120/README.md).

20 November 2026, local `main`. Installed `FileCreate`, `TList.Error`, and `TFileStream.Create` overloads for 122 bytes. Installed **1,362,426 / 5,768,048 bytes of whole EXE (23.620226461%)**. Ledger has 13,545 bodies and 1,367,248 proved Pascal bytes, of which 142,914 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/rtl-file-and-list-overloads-20261120/README.md).

20 November 2026, local `main`. Installed `Forms.SetAnimation` and `Forms.UpdateScrollProperties` for 302 bytes. Installed **1,362,304 / 5,768,048 bytes of whole EXE (23.618111361%)**. Ledger has 13,542 bodies and 1,367,126 proved Pascal bytes, of which 142,914 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/vcl-scroll-animation-20261120/README.md).

20 November 2026, local `main`. Installed TThread priority reading and synchronization methods for 95 bytes. Installed **1,362,002 / 5,768,048 bytes of whole EXE (23.612875621%)**. Ledger has 13,540 bodies and 1,366,824 proved Pascal bytes, of which 142,914 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/rtl-thread-methods-20261120/README.md).

20 November 2026, local `main`. Installed five VCL constructors for Graphics, Grids, and ExtCtrls for 451 bytes. Installed **1,361,907 / 5,768,048 bytes of whole EXE (23.611228617%)**. Ledger has 13,538 bodies and 1,366,729 proved Pascal bytes, of which 142,914 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/vcl-component-constructors-20261120/README.md).

20 November 2026, local `main`. Installed six VCL list and file-dialog constructors for 1,243 bytes. Installed **1,361,456 / 5,768,048 bytes of whole EXE (23.603409680%)**. Ledger has 13,533 bodies and 1,366,278 proved Pascal bytes, of which 142,914 are outside the index. Shared checkpoint, trial edits, and in-game execution are pending. [Proofs](decomp/experiments/vcl-constructors-20261120/README.md).

20 November 2026, local `main`. Installed two RTL stream file methods and eight VCL dialog methods for 1,020 bytes, including 32 bytes of `finally` continuations outside the fixed index. Installed **1,360,213 / 5,768,048 bytes of whole EXE (23.581859929%)**. Ledger has 13,527 bodies and 1,365,035 proved Pascal bytes, of which 142,914 are outside the index. Full checkpoint, trial edits, and behavior verification are pending. [Proofs](decomp/experiments/delphi-file-dialog-20261120/README.md).

20 November 2026, local `main`. Installed Delphi 7 `TypInfo.GetEnumValue` for 98 unique bytes. Installed **1,359,193 / 5,768,048 bytes of whole EXE (23.564176304%)**. Ledger has 13,517 bodies and 1,364,015 proved Pascal bytes, of which 142,882 are outside the index. Full checkpoint, trial edit, and in-game execution are pending. [Proofs](decomp/experiments/typinfo-enum-value-20261120/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,429,609 / 5,768,048 bytes of whole EXE (24.784970583%)**. Ledger has 13,857 bodies and 1,434,431 proved Pascal bytes, of which 172,143 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-lens-progress-20261121](decomp/experiments/library-glscene-lens-progress-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,429,582 / 5,768,048 bytes of whole EXE (24.784502487%)**. Ledger has 13,856 bodies and 1,434,404 proved Pascal bytes, of which 172,143 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-texture-load-20261121](decomp/experiments/library-glscene-texture-load-20261121/README.md), [library-glscene-scene-name-20261121](decomp/experiments/library-glscene-scene-name-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,429,441 / 5,768,048 bytes of whole EXE (24.782057986%)**. Ledger has 13,854 bodies and 1,434,263 proved Pascal bytes, of which 172,089 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-paint-text-20261121](decomp/experiments/library-synedit-paint-text-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,428,706 / 5,768,048 bytes of whole EXE (24.769315373%)**. Ledger has 13,853 bodies and 1,433,528 proved Pascal bytes, of which 171,354 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-coordinate-filers-20261121](decomp/experiments/library-glscene-coordinate-filers-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,428,531 / 5,768,048 bytes of whole EXE (24.766281418%)**. Ledger has 13,849 bodies and 1,433,353 proved Pascal bytes, of which 171,320 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-inertia-filers-20261121](decomp/experiments/library-glscene-inertia-filers-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,428,287 / 5,768,048 bytes of whole EXE (24.762051217%)**. Ledger has 13,847 bodies and 1,433,109 proved Pascal bytes, of which 171,076 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-lens-lifetimes-20261121](decomp/experiments/library-glscene-lens-lifetimes-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,428,060 / 5,768,048 bytes of whole EXE (24.758115744%)**. Ledger has 13,844 bodies and 1,432,882 proved Pascal bytes, of which 170,849 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-combo-ex-constructor-20261121](decomp/experiments/library-vcl-combo-ex-constructor-20261121/README.md), [library-glscene-lifetimes-20261121](decomp/experiments/library-glscene-lifetimes-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,427,492 / 5,768,048 bytes of whole EXE (24.748268392%)**. Ledger has 13,839 bodies and 1,432,314 proved Pascal bytes, of which 170,390 are outside the index. Full checkpoint and behavior verification are pending. [library-indy-startup-20261121](decomp/experiments/library-indy-startup-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,426,969 / 5,768,048 bytes of whole EXE (24.739201199%)**. Ledger has 13,836 bodies and 1,431,791 proved Pascal bytes, of which 170,167 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-menu-shortcut-20261121](decomp/experiments/library-vcl-menu-shortcut-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,426,685 / 5,768,048 bytes of whole EXE (24.734277523%)**. Ledger has 13,835 bodies and 1,431,507 proved Pascal bytes, of which 169,883 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-imagelist-write-20261121](decomp/experiments/library-vcl-imagelist-write-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,426,422 / 5,768,048 bytes of whole EXE (24.729717922%)**. Ledger has 13,834 bodies and 1,431,244 proved Pascal bytes, of which 169,620 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-bevel-paint-20261121](decomp/experiments/library-vcl-bevel-paint-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,425,775 / 5,768,048 bytes of whole EXE (24.718500956%)**. Ledger has 13,833 bodies and 1,430,597 proved Pascal bytes, of which 169,220 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-vector-format-lookup-20261121](decomp/experiments/library-glscene-vector-format-lookup-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,425,555 / 5,768,048 bytes of whole EXE (24.714686840%)**. Ledger has 13,832 bodies and 1,430,377 proved Pascal bytes, of which 169,205 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-vector-formats-20261121](decomp/experiments/library-glscene-vector-formats-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,425,346 / 5,768,048 bytes of whole EXE (24.711063431%)**. Ledger has 13,829 bodies and 1,430,168 proved Pascal bytes, of which 169,205 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-persistent-destructors-20261121](decomp/experiments/library-glscene-persistent-destructors-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,425,038 / 5,768,048 bytes of whole EXE (24.705723669%)**. Ledger has 13,823 bodies and 1,429,860 proved Pascal bytes, of which 168,934 are outside the index. Full checkpoint and behavior verification are pending. [library-regexpr-defaults-20261121](decomp/experiments/library-regexpr-defaults-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,424,737 / 5,768,048 bytes of whole EXE (24.700505266%)**. Ledger has 13,821 bodies and 1,429,559 proved Pascal bytes, of which 168,903 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-redo-20261121](decomp/experiments/library-synedit-redo-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,424,243 / 5,768,048 bytes of whole EXE (24.691940844%)**. Ledger has 13,820 bodies and 1,429,065 proved Pascal bytes, of which 168,889 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-command-bulk-20261121](decomp/experiments/library-synedit-command-bulk-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,421,995 / 5,768,048 bytes of whole EXE (24.652967520%)**. Ledger has 13,818 bodies and 1,426,817 proved Pascal bytes, of which 168,642 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-command-20261121](decomp/experiments/library-synedit-command-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,421,633 / 5,768,048 bytes of whole EXE (24.646691567%)**. Ledger has 13,815 bodies and 1,426,455 proved Pascal bytes, of which 168,461 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-gutter-paint-20261121](decomp/experiments/library-synedit-gutter-paint-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,419,045 / 5,768,048 bytes of whole EXE (24.601823702%)**. Ledger has 13,813 bodies and 1,423,867 proved Pascal bytes, of which 166,394 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-mark-gutter-20261121](decomp/experiments/library-synedit-mark-gutter-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,418,645 / 5,768,048 bytes of whole EXE (24.594888947%)**. Ledger has 13,811 bodies and 1,423,467 proved Pascal bytes, of which 166,394 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-vertex-lock-20261121](decomp/experiments/library-glscene-vertex-lock-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,418,498 / 5,768,048 bytes of whole EXE (24.592340424%)**. Ledger has 13,809 bodies and 1,423,320 proved Pascal bytes, of which 166,394 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-shader-fire-surface-20261121](decomp/experiments/library-glscene-shader-fire-surface-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,418,444 / 5,768,048 bytes of whole EXE (24.591404232%)**. Ledger has 13,807 bodies and 1,423,266 proved Pascal bytes, of which 166,394 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-texture-notification-20261121](decomp/experiments/library-glscene-texture-notification-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,418,100 / 5,768,048 bytes of whole EXE (24.585440343%)**. Ledger has 13,805 bodies and 1,422,922 proved Pascal bytes, of which 166,387 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-renderpoint-events-20261121](decomp/experiments/library-glscene-renderpoint-events-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,417,984 / 5,768,048 bytes of whole EXE (24.583429264%)**. Ledger has 13,802 bodies and 1,422,806 proved Pascal bytes, of which 166,334 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-renderpoint-arrays-20261121](decomp/experiments/library-glscene-renderpoint-arrays-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,417,523 / 5,768,048 bytes of whole EXE (24.575436959%)**. Ledger has 13,799 bodies and 1,422,345 proved Pascal bytes, of which 166,334 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-lens-construction-20261121](decomp/experiments/library-glscene-lens-construction-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,416,822 / 5,768,048 bytes of whole EXE (24.563283801%)**. Ledger has 13,796 bodies and 1,421,644 proved Pascal bytes, of which 166,334 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-quaternion-list-20261121](decomp/experiments/library-glscene-quaternion-list-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,416,663 / 5,768,048 bytes of whole EXE (24.560527236%)**. Ledger has 13,794 bodies and 1,421,485 proved Pascal bytes, of which 166,237 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-drag-and-undock-20261121](decomp/experiments/library-vcl-drag-and-undock-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,415,935 / 5,768,048 bytes of whole EXE (24.547905981%)**. Ledger has 13,793 bodies and 1,420,757 proved Pascal bytes, of which 166,116 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-picture-image-methods-20261121](decomp/experiments/library-glscene-picture-image-methods-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,415,644 / 5,768,048 bytes of whole EXE (24.542860947%)**. Ledger has 13,791 bodies and 1,420,466 proved Pascal bytes, of which 165,996 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-picture-callbacks-20261121](decomp/experiments/library-glscene-picture-callbacks-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,415,586 / 5,768,048 bytes of whole EXE (24.541855408%)**. Ledger has 13,787 bodies and 1,420,408 proved Pascal bytes, of which 165,938 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-texture-paths-20261121](decomp/experiments/library-glscene-texture-paths-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,415,269 / 5,768,048 bytes of whole EXE (24.536359614%)**. Ledger has 13,785 bodies and 1,420,091 proved Pascal bytes, of which 165,621 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-collection-paths-20261121](decomp/experiments/library-glscene-collection-paths-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,414,775 / 5,768,048 bytes of whole EXE (24.527795192%)**. Ledger has 13,782 bodies and 1,419,597 proved Pascal bytes, of which 165,127 are outside the index. Full checkpoint and behavior verification are pending. [library-typinfo-property-overloads-20261121](decomp/experiments/library-typinfo-property-overloads-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,414,713 / 5,768,048 bytes of whole EXE (24.526720305%)**. Ledger has 13,780 bodies and 1,419,535 proved Pascal bytes, of which 165,127 are outside the index. Full checkpoint and behavior verification are pending. [library-registry-rtti-overloads-20261121](decomp/experiments/library-registry-rtti-overloads-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,414,586 / 5,768,048 bytes of whole EXE (24.524518520%)**. Ledger has 13,778 bodies and 1,419,408 proved Pascal bytes, of which 165,127 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-binary-reader-20261121](decomp/experiments/library-glscene-binary-reader-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,414,176 / 5,768,048 bytes of whole EXE (24.517410396%)**. Ledger has 13,776 bodies and 1,418,998 proved Pascal bytes, of which 164,905 are outside the index. Full checkpoint and behavior verification are pending. [library-indy-winsock-exception-20261121](decomp/experiments/library-indy-winsock-exception-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,413,975 / 5,768,048 bytes of whole EXE (24.513925682%)**. Ledger has 13,775 bodies and 1,418,797 proved Pascal bytes, of which 164,864 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-texture-matrix-20261121](decomp/experiments/library-glscene-texture-matrix-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,413,877 / 5,768,048 bytes of whole EXE (24.512226667%)**. Ledger has 13,773 bodies and 1,418,699 proved Pascal bytes, of which 164,858 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-texture-exitem-20261121](decomp/experiments/library-glscene-texture-exitem-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,413,699 / 5,768,048 bytes of whole EXE (24.509140701%)**. Ledger has 13,772 bodies and 1,418,521 proved Pascal bytes, of which 164,680 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-cadencer-subscription-20261121](decomp/experiments/library-glscene-cadencer-subscription-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,413,458 / 5,768,048 bytes of whole EXE (24.504962511%)**. Ledger has 13,767 bodies and 1,418,280 proved Pascal bytes, of which 164,680 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-image-constructors-20261121](decomp/experiments/library-glscene-image-constructors-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,413,299 / 5,768,048 bytes of whole EXE (24.502205946%)**. Ledger has 13,764 bodies and 1,418,121 proved Pascal bytes, of which 164,627 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-shader-notify-20261121](decomp/experiments/library-glscene-shader-notify-20261121/README.md), [library-glscene-fire-restart-20261121](decomp/experiments/library-glscene-fire-restart-20261121/README.md), [library-glscene-behaviour-lifetime-20261121](decomp/experiments/library-glscene-behaviour-lifetime-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,966 / 5,768,048 bytes of whole EXE (24.496432762%)**. Ledger has 13,760 bodies and 1,417,788 proved Pascal bytes, of which 164,559 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-silhouette-clear-20261121](decomp/experiments/library-glscene-silhouette-clear-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,800 / 5,768,048 bytes of whole EXE (24.493554839%)**. Ledger has 13,757 bodies and 1,417,622 proved Pascal bytes, of which 164,505 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-behaviour-ctors-20261121](decomp/experiments/library-glscene-behaviour-ctors-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,624 / 5,768,048 bytes of whole EXE (24.490503546%)**. Ledger has 13,755 bodies and 1,417,446 proved Pascal bytes, of which 164,505 are outside the index. Full checkpoint and behavior verification are pending. [library-glscene-persistent-lifetime-20261121](decomp/experiments/library-glscene-persistent-lifetime-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,481 / 5,768,048 bytes of whole EXE (24.488024372%)**. Ledger has 13,753 bodies and 1,417,303 proved Pascal bytes, of which 164,460 are outside the index. Full checkpoint and behavior verification are pending. [library-sysutils-exit-callback-20261121](decomp/experiments/library-sysutils-exit-callback-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,428 / 5,768,048 bytes of whole EXE (24.487105516%)**. Ledger has 13,752 bodies and 1,417,250 proved Pascal bytes, of which 164,407 are outside the index. Full checkpoint and behavior verification are pending. [library-sysutils-exit-chain-20261121](decomp/experiments/library-sysutils-exit-chain-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,358 / 5,768,048 bytes of whole EXE (24.485891934%)**. Ledger has 13,751 bodies and 1,417,180 proved Pascal bytes, of which 164,407 are outside the index. Full checkpoint and behavior verification are pending. [library-delphi-wide-cleanup-20261121](decomp/experiments/library-delphi-wide-cleanup-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,412,201 / 5,768,048 bytes of whole EXE (24.483170043%)**. Ledger has 13,748 bodies and 1,417,023 proved Pascal bytes, of which 164,407 are outside the index. Full checkpoint and behavior verification are pending. [library-delphi-web-actions-20261121](decomp/experiments/library-delphi-web-actions-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,411,931 / 5,768,048 bytes of whole EXE (24.478489083%)**. Ledger has 13,743 bodies and 1,416,753 proved Pascal bytes, of which 164,407 are outside the index. Full checkpoint and behavior verification are pending. [library-tnt-wide-assign-20261121](decomp/experiments/library-tnt-wide-assign-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,411,302 / 5,768,048 bytes of whole EXE (24.467584181%)**. Ledger has 13,741 bodies and 1,416,124 proved Pascal bytes, of which 163,778 are outside the index. Full checkpoint and behavior verification are pending. [library-gl-material-unique-name-20261121](decomp/experiments/library-gl-material-unique-name-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,411,177 / 5,768,048 bytes of whole EXE (24.465417070%)**. Ledger has 13,740 bodies and 1,415,999 proved Pascal bytes, of which 163,778 are outside the index. Full checkpoint and behavior verification are pending. [library-frame-glscene-20261121](decomp/experiments/library-frame-glscene-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,411,011 / 5,768,048 bytes of whole EXE (24.462539147%)**. Ledger has 13,739 bodies and 1,415,833 proved Pascal bytes, of which 163,778 are outside the index. Full checkpoint and behavior verification are pending. [library-glsound-library-access-20261121](decomp/experiments/library-glsound-library-access-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,410,845 / 5,768,048 bytes of whole EXE (24.459661223%)**. Ledger has 13,737 bodies and 1,415,667 proved Pascal bytes, of which 163,778 are outside the index. Full checkpoint and behavior verification are pending. [library-wide-layout-collection-20261121](decomp/experiments/library-wide-layout-collection-20261121/README.md), [library-wide-layout-sound-20261121](decomp/experiments/library-wide-layout-sound-20261121/README.md), [library-wide-layout-cadencer-20261121](decomp/experiments/library-wide-layout-cadencer-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,410,596 / 5,768,048 bytes of whole EXE (24.455344338%)**. Ledger has 13,734 bodies and 1,415,418 proved Pascal bytes, of which 163,673 are outside the index. Full checkpoint and behavior verification are pending. [library-wide-fast-effects-153-20261121](decomp/experiments/library-wide-fast-effects-153-20261121/README.md), [library-wide-fast-sound-159-20261121](decomp/experiments/library-wide-fast-sound-159-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,410,538 / 5,768,048 bytes of whole EXE (24.454338799%)**. Ledger has 13,732 bodies and 1,415,360 proved Pascal bytes, of which 163,673 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-notify-event-constructor-20261121](decomp/experiments/library-synedit-notify-event-constructor-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,410,478 / 5,768,048 bytes of whole EXE (24.453298586%)**. Ledger has 13,731 bodies and 1,415,300 proved Pascal bytes, of which 163,673 are outside the index. Full checkpoint and behavior verification are pending. [library-mdi-lexical-helpers-20261121](decomp/experiments/library-mdi-lexical-helpers-20261121/README.md), [library-synedit-highlighter-ctor-20261121](decomp/experiments/library-synedit-highlighter-ctor-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,410,266 / 5,768,048 bytes of whole EXE (24.449623165%)**. Ledger has 13,729 bodies and 1,415,088 proved Pascal bytes, of which 163,673 are outside the index. Full checkpoint and behavior verification are pending. [library-mdi-client-window-20261121](decomp/experiments/library-mdi-client-window-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,409,786 / 5,768,048 bytes of whole EXE (24.441301459%)**. Ledger has 13,728 bodies and 1,414,608 proved Pascal bytes, of which 163,193 are outside the index. Full checkpoint and behavior verification are pending. [library-incoming-prefix-official-vcl-142-20261121](decomp/experiments/library-incoming-prefix-official-vcl-142-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,409,428 / 5,768,048 bytes of whole EXE (24.435094854%)**. Ledger has 13,727 bodies and 1,414,250 proved Pascal bytes, of which 162,835 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-caret-coordinate-20261121](decomp/experiments/library-synedit-caret-coordinate-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,408,853 / 5,768,048 bytes of whole EXE (24.425126143%)**. Ledger has 13,726 bodies and 1,413,675 proved Pascal bytes, of which 162,260 are outside the index. Full checkpoint and behavior verification are pending. [library-multimon-display-20261121](decomp/experiments/library-multimon-display-20261121/README.md), [library-prefix-owner-synedit-78-20261121](decomp/experiments/library-prefix-owner-synedit-78-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,408,279 / 5,768,048 bytes of whole EXE (24.415174770%)**. Ledger has 13,722 bodies and 1,413,101 proved Pascal bytes, of which 161,686 are outside the index. Full checkpoint and behavior verification are pending. [library-prefix-owner-fast-lens-137-20261121](decomp/experiments/library-prefix-owner-fast-lens-137-20261121/README.md), [library-prefix-owner-library-frame-vcl-fn-20261121-20261121](decomp/experiments/library-prefix-owner-library-frame-vcl-fn-20261121-20261121/README.md), [library-prefix-owner-library-vmt-fast-behaviours-156-20261121-20261121](decomp/experiments/library-prefix-owner-library-vmt-fast-behaviours-156-20261121-20261121/README.md), [library-prefix-owner-fast-script-98ae-20261121](decomp/experiments/library-prefix-owner-fast-script-98ae-20261121/README.md), [library-prefix-owner-glscene-datafile-lifetime-20261120-20261121](decomp/experiments/library-prefix-owner-glscene-datafile-lifetime-20261120-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,407,807 / 5,768,048 bytes of whole EXE (24.406991759%)**. Ledger has 13,713 bodies and 1,412,629 proved Pascal bytes, of which 161,251 are outside the index. Full checkpoint and behavior verification are pending. [library-record-copy-fast-vcl-109-20261121](decomp/experiments/library-record-copy-fast-vcl-109-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,407,412 / 5,768,048 bytes of whole EXE (24.400143688%)**. Ledger has 13,712 bodies and 1,412,234 proved Pascal bytes, of which 161,150 are outside the index. Full checkpoint and behavior verification are pending. [library-record-copy-official-vcl-107-20261121](decomp/experiments/library-record-copy-official-vcl-107-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,407,061 / 5,768,048 bytes of whole EXE (24.394058441%)**. Ledger has 13,711 bodies and 1,411,883 proved Pascal bytes, of which 161,126 are outside the index. Full checkpoint and behavior verification are pending. [library-wordwrap-interface-20261121](decomp/experiments/library-wordwrap-interface-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,406,884 / 5,768,048 bytes of whole EXE (24.390989811%)**. Ledger has 13,710 bodies and 1,411,706 proved Pascal bytes, of which 160,949 are outside the index. Full checkpoint and behavior verification are pending. [library-caller-8a0804-20261121](decomp/experiments/library-caller-8a0804-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,406,816 / 5,768,048 bytes of whole EXE (24.389810903%)**. Ledger has 13,709 bodies and 1,411,638 proved Pascal bytes, of which 160,949 are outside the index. Full checkpoint and behavior verification are pending. [library-multimon-init-20261121](decomp/experiments/library-multimon-init-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,406,610 / 5,768,048 bytes of whole EXE (24.386239504%)**. Ledger has 13,708 bodies and 1,411,432 proved Pascal bytes, of which 160,934 are outside the index. Full checkpoint and behavior verification are pending. [library-frame-vcl-fn-20261121](decomp/experiments/library-frame-vcl-fn-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,405,974 / 5,768,048 bytes of whole EXE (24.375213244%)**. Ledger has 13,704 bodies and 1,410,796 proved Pascal bytes, of which 160,416 are outside the index. Full checkpoint and behavior verification are pending. [library-frame-images-20261121](decomp/experiments/library-frame-images-20261121/README.md), [library-frame-help-20261121](decomp/experiments/library-frame-help-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,405,292 / 5,768,048 bytes of whole EXE (24.363389486%)**. Ledger has 13,702 bodies and 1,410,114 proved Pascal bytes, of which 160,319 are outside the index. Full checkpoint and behavior verification are pending. [library-synedit-scroll-closure-20261121](decomp/experiments/library-synedit-scroll-closure-20261121/README.md), [library-toolbar-handle-20261121](decomp/experiments/library-toolbar-handle-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,403,827 / 5,768,048 bytes of whole EXE (24.337990946%)**. Ledger has 13,700 bodies and 1,408,649 proved Pascal bytes, of which 159,152 are outside the index. Full checkpoint and behavior verification are pending. [library-combo-guid-20261121](decomp/experiments/library-combo-guid-20261121/README.md), [library-palette-stretch-20261121](decomp/experiments/library-palette-stretch-20261121/README.md), [library-form-taskbar-20261121](decomp/experiments/library-form-taskbar-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,401,299 / 5,768,048 bytes of whole EXE (24.294163294%)**. Ledger has 13,697 bodies and 1,406,121 proved Pascal bytes, of which 157,257 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-frame-profile-20261121](decomp/experiments/library-vcl-frame-profile-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,399,888 / 5,768,048 bytes of whole EXE (24.269700946%)**. Ledger has 13,693 bodies and 1,404,710 proved Pascal bytes, of which 157,163 are outside the index. Full checkpoint and behavior verification are pending. [library-preview-math-20261121](decomp/experiments/library-preview-math-20261121/README.md), [library-indy-exception-layout-20261121](decomp/experiments/library-indy-exception-layout-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,399,056 / 5,768,048 bytes of whole EXE (24.255276655%)**. Ledger has 13,690 bodies and 1,403,878 proved Pascal bytes, of which 156,331 are outside the index. Full checkpoint and behavior verification are pending. [library-dispatch-finally-fast-vcl-117-20261121](decomp/experiments/library-dispatch-finally-fast-vcl-117-20261121/README.md), [library-dispatch-finally-official-vcl-107-20261121](decomp/experiments/library-dispatch-finally-official-vcl-107-20261121/README.md), [library-dispatch-finally-official-vcl-121-20261121](decomp/experiments/library-dispatch-finally-official-vcl-121-20261121/README.md), [library-rtl-ieee-20261121](decomp/experiments/library-rtl-ieee-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,395,561 / 5,768,048 bytes of whole EXE (24.194684233%)**. Ledger has 13,681 bodies and 1,400,383 proved Pascal bytes, of which 154,099 are outside the index. Full checkpoint and behavior verification are pending. [library-witness-dispatch-case-synedit-78-20261121](decomp/experiments/library-witness-dispatch-case-synedit-78-20261121/README.md), [library-witness-expanded-finally-official-vcl-107-20261121](decomp/experiments/library-witness-expanded-finally-official-vcl-107-20261121/README.md), [library-witness-vmt-fast-script-98ac-20261121](decomp/experiments/library-witness-vmt-fast-script-98ac-20261121/README.md), [library-witness-vmt-fast-tnt-112-20261121](decomp/experiments/library-witness-vmt-fast-tnt-112-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,394,628 / 5,768,048 bytes of whole EXE (24.178508917%)**. Ledger has 13,676 bodies and 1,399,450 proved Pascal bytes, of which 153,283 are outside the index. Full checkpoint and behavior verification are pending. [library-vcl-style-owners-20261121](decomp/experiments/library-vcl-style-owners-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,394,100 / 5,768,048 bytes of whole EXE (24.169355040%)**. Ledger has 13,675 bodies and 1,398,922 proved Pascal bytes, of which 153,108 are outside the index. Full checkpoint and behavior verification are pending. [library-expanded-finally-fast-script-98ab-20261121](decomp/experiments/library-expanded-finally-fast-script-98ab-20261121/README.md), [library-expanded-finally-fast-vcl-117-20261121](decomp/experiments/library-expanded-finally-fast-vcl-117-20261121/README.md), [library-expanded-finally-fast-vcl-120-20261121](decomp/experiments/library-expanded-finally-fast-vcl-120-20261121/README.md), [library-expanded-finally-official-vcl-107-20261121](decomp/experiments/library-expanded-finally-official-vcl-107-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,391,488 / 5,768,048 bytes of whole EXE (24.124071090%)**. Ledger has 13,668 bodies and 1,396,310 proved Pascal bytes, of which 152,803 are outside the index. Full checkpoint and behavior verification are pending. [library-dispatch-case-fast-vcl-120-20261121](decomp/experiments/library-dispatch-case-fast-vcl-120-20261121/README.md), [library-dispatch-case-fast-script-98ab-20261121](decomp/experiments/library-dispatch-case-fast-script-98ab-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,390,204 / 5,768,048 bytes of whole EXE (24.101810526%)**. Ledger has 13,666 bodies and 1,395,026 proved Pascal bytes, of which 152,285 are outside the index. Full checkpoint and behavior verification are pending. [library-dock-nested-20261121](decomp/experiments/library-dock-nested-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,389,877 / 5,768,048 bytes of whole EXE (24.096141364%)**. Ledger has 13,665 bodies and 1,394,699 proved Pascal bytes, of which 151,958 are outside the index. Full checkpoint and behavior verification are pending. [library-registry-dependencies-20261121](decomp/experiments/library-registry-dependencies-20261121/README.md), [library-case-fast-vcl-109-20261121](decomp/experiments/library-case-fast-vcl-109-20261121/README.md), [library-case-fast-vcl-120-20261121](decomp/experiments/library-case-fast-vcl-120-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,387,749 / 5,768,048 bytes of whole EXE (24.059248467%)**. Ledger has 13,659 bodies and 1,392,571 proved Pascal bytes, of which 151,259 are outside the index. Full checkpoint and behavior verification are pending. [library-vmt-fast-behaviours-156-20261121](decomp/experiments/library-vmt-fast-behaviours-156-20261121/README.md), [library-vmt-fast-script-98ae-20261121](decomp/experiments/library-vmt-fast-script-98ae-20261121/README.md), [library-vmt-glscene-scene-svn-2004-06-30-GLObjects-20261121](decomp/experiments/library-vmt-glscene-scene-svn-2004-06-30-GLObjects-20261121/README.md), [library-vmt-official-vcl-127-20261121](decomp/experiments/library-vmt-official-vcl-127-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,387,209 / 5,768,048 bytes of whole EXE (24.049886547%)**. Ledger has 13,652 bodies and 1,392,031 proved Pascal bytes, of which 150,719 are outside the index. Full checkpoint and behavior verification are pending. [library-vmt-fast-script-98ac-20261121](decomp/experiments/library-vmt-fast-script-98ac-20261121/README.md), [library-vmt-fast-vcl-109-20261121](decomp/experiments/library-vmt-fast-vcl-109-20261121/README.md), [library-vmt-fast-vcl-117-20261121](decomp/experiments/library-vmt-fast-vcl-117-20261121/README.md), [library-vmt-fast-vcl-120-20261121](decomp/experiments/library-vmt-fast-vcl-120-20261121/README.md), [library-vmt-official-vcl-107-20261121](decomp/experiments/library-vmt-official-vcl-107-20261121/README.md), [library-vmt-official-vcl-121-20261121](decomp/experiments/library-vmt-official-vcl-121-20261121/README.md), [library-vmt-synedit-78-20261121](decomp/experiments/library-vmt-synedit-78-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,383,373 / 5,768,048 bytes of whole EXE (23.983382246%)**. Ledger has 13,629 bodies and 1,388,195 proved Pascal bytes, of which 147,417 are outside the index. Full checkpoint and behavior verification are pending. [library-retained-vcl-20261121](decomp/experiments/library-retained-vcl-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,382,447 / 5,768,048 bytes of whole EXE (23.967328289%)**. Ledger has 13,624 bodies and 1,387,269 proved Pascal bytes, of which 147,339 are outside the index. Full checkpoint and behavior verification are pending. [library-bounded-fast-script-98ae-20261121](decomp/experiments/library-bounded-fast-script-98ae-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,382,381 / 5,768,048 bytes of whole EXE (23.966184054%)**. Ledger has 13,623 bodies and 1,387,203 proved Pascal bytes, of which 147,339 are outside the index. Full checkpoint and behavior verification are pending. [library-dialog-tables-20261121](decomp/experiments/library-dialog-tables-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,380,972 / 5,768,048 bytes of whole EXE (23.941756379%)**. Ledger has 13,622 bodies and 1,385,794 proved Pascal bytes, of which 147,322 are outside the index. Full checkpoint and behavior verification are pending. [library-stock-vcl-20261121](decomp/experiments/library-stock-vcl-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,380,179 / 5,768,048 bytes of whole EXE (23.928008227%)**. Ledger has 13,621 bodies and 1,385,001 proved Pascal bytes, of which 147,263 are outside the index. Full checkpoint and behavior verification are pending. [library-stock-rtl-20261121](decomp/experiments/library-stock-rtl-20261121/README.md).

21 November 2026. Accepted Pascal batches with full proof and fresh Delphi 7 compilation. Installed **1,379,717 / 5,768,048 bytes of whole EXE (23.919998585%)**. Ledger has 13,612 bodies and 1,384,539 proved Pascal bytes, of which 147,263 are outside the index. Full checkpoint and behavior verification are pending. [library-dispatch-fast-script-98ac-20261121](decomp/experiments/library-dispatch-fast-script-98ac-20261121/README.md), [library-dispatch-regex-62-20261121](decomp/experiments/library-dispatch-regex-62-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,379,602 / 5,768,048 bytes of whole EXE (23.918004843%)**. Ledger has 13,610 bodies and 1,384,424 proved Pascal bytes, of which 147,148 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/library-tnt-event-owners-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,379,356 / 5,768,048 bytes of whole EXE (23.913739969%)**. Ledger has 13,608 bodies and 1,384,178 proved Pascal bytes, of which 147,148 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/library-menu-hotkeys-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,378,040 / 5,768,048 bytes of whole EXE (23.890924625%)**. Ledger has 13,606 bodies and 1,382,862 proved Pascal bytes, of which 147,124 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/library-indy-strings-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,377,660 / 5,768,048 bytes of whole EXE (23.884336607%)**. Ledger has 13,604 bodies and 1,382,482 proved Pascal bytes, of which 147,108 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-mask-keys-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,377,039 / 5,768,048 bytes of whole EXE (23.873570400%)**. Ledger has 13,603 bodies and 1,381,861 proved Pascal bytes, of which 147,076 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-synedit-retained-image-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,376,752 / 5,768,048 bytes of whole EXE (23.868594713%)**. Ledger has 13,601 bodies and 1,381,574 proved Pascal bytes, of which 147,076 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-menu-pending-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,376,596 / 5,768,048 bytes of whole EXE (23.865890159%)**. Ledger has 13,600 bodies and 1,381,418 proved Pascal bytes, of which 147,076 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-fast-vcl-120-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,376,414 / 5,768,048 bytes of whole EXE (23.862734845%)**. Ledger has 13,598 bodies and 1,381,236 proved Pascal bytes, of which 147,076 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-fast-tnt-112-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,376,342 / 5,768,048 bytes of whole EXE (23.861486590%)**. Ledger has 13,597 bodies and 1,381,164 proved Pascal bytes, of which 147,076 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-storage-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,375,901 / 5,768,048 bytes of whole EXE (23.853841022%)**. Ledger has 13,596 bodies and 1,380,723 proved Pascal bytes, of which 147,055 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-glscene-2003-layout-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,375,827 / 5,768,048 bytes of whole EXE (23.852558092%)**. Ledger has 13,595 bodies and 1,380,649 proved Pascal bytes, of which 147,055 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-glscene-effects-layout-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,375,432 / 5,768,048 bytes of whole EXE (23.845710022%)**. Ledger has 13,591 bodies and 1,380,254 proved Pascal bytes, of which 147,055 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-fast-vcl-117-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,375,114 / 5,768,048 bytes of whole EXE (23.840196892%)**. Ledger has 13,589 bodies and 1,379,936 proved Pascal bytes, of which 147,019 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-loadres-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,374,125 / 5,768,048 bytes of whole EXE (23.823050710%)**. Ledger has 13,587 bodies and 1,378,947 proved Pascal bytes, of which 146,944 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-literal-donors-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,371,596 / 5,768,048 bytes of whole EXE (23.779205721%)**. Ledger has 13,584 bodies and 1,376,418 proved Pascal bytes, of which 146,739 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-network-indy-20261115-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,371,431 / 5,768,048 bytes of whole EXE (23.776345134%)**. Ledger has 13,582 bodies and 1,376,253 proved Pascal bytes, of which 146,739 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-synedit78-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,371,283 / 5,768,048 bytes of whole EXE (23.773779275%)**. Ledger has 13,581 bodies and 1,376,105 proved Pascal bytes, of which 146,739 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-fast-vcl-129-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,371,162 / 5,768,048 bytes of whole EXE (23.771681512%)**. Ledger has 13,580 bodies and 1,375,984 proved Pascal bytes, of which 146,739 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-fenced-vcl142-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,369,534 / 5,768,048 bytes of whole EXE (23.743457059%)**. Ledger has 13,574 bodies and 1,374,356 proved Pascal bytes, of which 146,608 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-boundaries-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,367,327 / 5,768,048 bytes of whole EXE (23.705194548%)**. Ledger has 13,567 bodies and 1,372,149 proved Pascal bytes, of which 146,028 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl-managed-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,366,294 / 5,768,048 bytes of whole EXE (23.687285543%)**. Ledger has 13,564 bodies and 1,371,116 proved Pascal bytes, of which 145,741 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-glscene-mesh-20261121/README.md).

21 November 2026. Batch of editable Delphi 7 library bodies accepted after fresh compilation and byte-exact verification. Installed **1,366,150 / 5,768,048 bytes of whole EXE (23.684789031%)**. Ledger has 13,562 bodies and 1,370,972 proved Pascal bytes, of which 145,741 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/bulk-vcl142-20261121/README.md).

21 November 2026. GLScene SetElevation method connected from editable Pascal. Installed **1,366,025 / 5,768,048 bytes of whole EXE (23.682621920%)**. Ledger has 13,560 bodies and 1,370,847 proved Pascal bytes, of which 145,741 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/glscene-corona-elevation-20261121/README.md).

21 November 2026. Two VCL lifecycle methods of TDragObject. Installed **1,365,962 / 5,768,048 bytes of whole EXE (23.681529696%)**. Ledger has 13,559 bodies and 1,370,784 proved Pascal bytes, of which 145,741 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-drag-object-hooks-20261121/README.md).

21 November 2026. Accepted SynEdit hint window creation via the existing VCL class. Installed **1,365,936 / 5,768,048 bytes of whole EXE (23.681078937%)**. Ledger has 13,557 bodies and 1,370,758 proved Pascal bytes, of which 145,715 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-scroll-hint-20261121/README.md).

21 November 2026. Accepted VCL graphic property serialization decision. Installed **1,365,896 / 5,768,048 bytes of whole EXE (23.680385461%)**. Ledger has 13,556 bodies and 1,370,718 proved Pascal bytes, of which 145,715 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-graphic-stream-filter-20261121/README.md).

21 November 2026. Accepted OLE conversion and release of custom Variant type. Installed **1,365,809 / 5,768,048 bytes of whole EXE (23.678877152%)**. Ledger has 13,555 bodies and 1,370,631 proved Pascal bytes, of which 145,715 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/variants-custom-type-20261121/README.md).

21 November 2026. Accepted Variant array and conversion error paths. Installed **1,365,614 / 5,768,048 bytes of whole EXE (23.675496459%)**. Ledger has 13,553 bodies and 1,370,436 proved Pascal bytes, of which 145,520 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/variants-error-paths-20261121/README.md).

21 November 2026. Accepted GLScene format assignment and sample release operations. Installed **1,365,398 / 5,768,048 bytes of whole EXE (23.671751691%)**. Ledger has 13,551 bodies and 1,370,220 proved Pascal bytes, of which 145,388 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/glscene-sound-sampling-20261121/README.md).

21 November 2026. Accepted program attribute lookup through verified ARB slot. Installed **1,365,303 / 5,768,048 bytes of whole EXE (23.670104687%)**. Ledger has 13,549 bodies and 1,370,125 proved Pascal bytes, of which 145,293 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/opengl-shader-attribute-20261121/README.md).

21 November 2026. Accepted switching Second and Dual texture modes and complementing an arbitrary mask. Installed **1,365,273 / 5,768,048 bytes of whole EXE (23.669584580%)**. Ledger has 13,548 bodies and 1,370,095 proved Pascal bytes, of which 145,293 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/opengl-texcoord-modes-20261121/README.md).

21 November 2026. Accepted resource loading and shared SynEdit image cache entries. Installed **1,364,842 / 5,768,048 bytes of whole EXE (23.662112382%)**. Ledger has 13,545 bodies and 1,369,664 proved Pascal bytes, of which 145,293 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-internal-bitmap-20261121/README.md).

21 November 2026. Accepted saving SynEdit highlighter color and style. Installed **1,364,582 / 5,768,048 bytes of whole EXE (23.657604791%)**. Ledger has 13,544 bodies and 1,369,404 proved Pascal bytes, of which 145,277 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-attribute-registry-20261121/README.md).

21 November 2026. Accepted mouse-down handling with verified call boundaries. Installed **1,364,401 / 5,768,048 bytes of whole EXE (23.654466814%)**. Ledger has 13,543 bodies and 1,369,223 proved Pascal bytes, of which 145,096 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-mousedown-20261121/README.md).

21 November 2026. Accepted single-column tab replacement in SynEdit lines. Installed **1,364,251 / 5,768,048 bytes of whole EXE (23.651866281%)**. Ledger has 13,542 bodies and 1,369,073 proved Pascal bytes, of which 145,089 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-width-one-tabs-20261121/README.md).

21 November 2026. Accepted inherited component resource loading with verified ABI. Installed **1,364,172 / 5,768,048 bytes of whole EXE (23.650496667%)**. Ledger has 13,541 bodies and 1,368,994 proved Pascal bytes, of which 145,010 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-inherited-component-init-20261121/README.md).

21 November 2026. Accepted active and disabled VCL image drawing. Installed **1,364,007 / 5,768,048 bytes of whole EXE (23.647636081%)**. Ledger has 13,540 bodies and 1,368,829 proved Pascal bytes, of which 144,995 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-imagelist-draw-20261121/README.md).

21 November 2026. Accepted highlighter registration call with verified list lifetime. Installed **1,363,539 / 5,768,048 bytes of whole EXE (23.639522417%)**. Ledger has 13,539 bodies and 1,368,361 proved Pascal bytes, of which 144,995 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-highlighter-registration-20261121/README.md).

21 November 2026. Accepted copying castle wall block properties and its child collection. Installed **1,363,500 / 5,768,048 bytes of whole EXE (23.638846279%)**. Ledger has 13,538 bodies and 1,368,322 proved Pascal bytes, of which 144,995 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/castle-wall-block-assign-20261121/README.md).

21 November 2026. Added visual line length check and source error resource. Installed **1,363,437 / 5,768,048 bytes of whole EXE (23.637754055%)**. Ledger has 13,537 bodies and 1,368,259 proved Pascal bytes, of which 144,932 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-wordwrap-length-20261121/README.md).

21 November 2026. Accepted selection deletion and Shift+Tab sources with undo boundaries. Installed **1,363,323 / 5,768,048 bytes of whole EXE (23.635777650%)**. Ledger has 13,536 bodies and 1,368,145 proved Pascal bytes, of which 144,818 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-shift-tab-and-delete-20261121/README.md).

21 November 2026. Accepted word-wrap updates after width change, deletion, and editing. Installed **1,362,581 / 5,768,048 bytes of whole EXE (23.622913679%)**. Ledger has 13,534 bodies and 1,367,403 proved Pascal bytes, of which 144,792 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-wordwrap-updates-20261121/README.md).

21 November 2026. Added exact native variants of reading SynEdit Pascal settings and sample text. Installed **1,362,371 / 5,768,048 bytes of whole EXE (23.619272933%)**. Ledger has 13,531 bodies and 1,367,193 proved Pascal bytes, of which 144,582 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-native-registry-20261121/README.md).

21 November 2026. Pascal highlighter gained seven methods for construction, recognition, and settings loading. Installed **1,361,872 / 5,768,048 bytes of whole EXE (23.610621826%)**. Ledger has 13,527 bodies and 1,366,694 proved Pascal bytes, of which 144,100 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-highlighter-construction-20261121/README.md).

21 November 2026. SynEdit buffer gained four editable methods for line insertion, loading, and saving. Installed **1,360,029 / 5,768,048 bytes of whole EXE (23.578669942%)**. Ledger has 13,520 bodies and 1,364,851 proved Pascal bytes, of which 143,180 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-buffer-io-20261121/README.md).

20 November 2026, local `main`. Eight script-editor methods totaling 896 unique bytes restored from archival SynEdit 2.0.3. Installed **1,359,095 / 5,768,048 bytes of whole EXE (23.562477289%)**. Ledger has 13,516 bodies and 1,363,917 proved Pascal bytes, of which 142,882 are outside the index. Standard Delphi compilation, MAP, CFG, ABI, relocation, and replay confirmed. Full-image, edit, and behavior checks are pending. [Proofs](decomp/experiments/synedit79-restored-20261120/README.md).

20 November 2026, local `main`. Installed nine methods of library/sample cache and XSound emitter control for 318 unique bytes. Installed **1,358,199 / 5,768,048 bytes of whole EXE (23.546943437%)**. Ledger has 13,508 bodies and 1,363,021 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/xsound-controls-20261120/README.md).

20 November 2026, local `main`. Installed three XSound methods for getting/setting the sound library and reading the sound name, 66 unique bytes. Installed **1,357,881 / 5,768,048 bytes of whole EXE (23.541430307%)**. Ledger has 13,499 bodies and 1,362,703 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/xsound-library-20261120/README.md).

20 November 2026, local `main`. Installed seven sound emitter state methods for 135 unique bytes. Installed **1,357,815 / 5,768,048 bytes of whole EXE (23.540286073%)**. Ledger has 13,496 bodies and 1,362,637 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/xsound-state-20261120/README.md).

20 November 2026, local `main`. Installed 11 sound-source parameter setters for 297 unique bytes; calls are linked to already-accepted methods. Installed **1,357,680 / 5,768,048 bytes of whole EXE (23.537945593%)**. Ledger has 13,489 bodies and 1,362,502 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/xsound-set-20261120/README.md).

20 November 2026, local `main`. Installed nine sound-source parameter getters for 183 unique bytes. Installed **1,357,383 / 5,768,048 bytes of whole EXE (23.532796537%)**. Ledger has 13,478 bodies and 1,362,205 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs and native quirk](decomp/experiments/xsound-more-20261120/README.md).

20 November 2026, local `main`. Installed three sound-volume getters for 61 unique bytes. Installed **1,357,200 / 5,768,048 bytes of whole EXE (23.529623887%)**. Ledger has 13,469 bodies and 1,362,022 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/xsound-view-20261120/README.md).

20 November 2026, local `main`. Installed `TScreen.Create` constructor: 342 unique bytes. Installed **1,357,139 / 5,768,048 bytes of whole EXE (23.528566336%)**. Ledger has 13,466 bodies and 1,361,961 proved Pascal bytes, of which 142,868 are outside the index. Shared checkpoint and edit/behavior checks are pending. [Proofs](decomp/experiments/vcl-screen-constructor-20261120/README.md).

20 November 2026, local branch `work/FG/synedit`. One Delphi 7 run reproduced all 206 bodies from MAP for buffer, search, and Pascal highlighting. An isolated EXE copy recovered 16,789 bytes, including 19 new source bodies totaling 4,443 bytes, six initialization/finalization procedures, and three unit-table entries. The copy matched the reference byte-for-byte. Standard integration, full metadata and remaining units, edit demonstration, and runtime are pending. [Proofs](decomp/experiments/synedit-module-20261120/README.md).

20 November 2026, local `main`. Added 16 ZLib stream bodies totaling 1,444 bytes to the manifest, including 444 outside the fixed index. Installed **1,356,797 / 5,768,048 bytes of whole EXE (23.522637121%)**. Ledger has 13,465 bodies and 1,361,619 proved Pascal bytes, of which 142,868 are outside the index. Fresh layer compilation confirmed the saved proof. Shared checkpoint and in-game stream checks are pending. [Stream layer](decomp/recovered/pascal-zlib-104/README.md).

Across six VCL/RTL families from updated upstream, fresh builds confirmed 19 bodies and 1,635 bytes in 17.8 s. Git config preserves LF on two pinned MAP files on Windows. Isolated builds matched 43 JPEG objects and nine zlib objects. Six JPEG scenarios and 16 zlib scenarios passed in both the original variant and after a trial C edit. Using both C cores in the standard build remains a native dependency. [JPEG](decomp/experiments/jpeg-6b/README.md) · [zlib](decomp/experiments/zlib-104/README.md).

20 November 2026, local branch `work/FG/jpeg`. JPEG 6b sources from Delphi 7 reproduced 43 BCC32 5.6 objects. Verified substitution of 75,088 bytes of code and data into a byte-exact EXE copy, six Delphi scenarios, and the outcome of a trial quality edit. Standard build and installed coverage remain unchanged. [Proofs](decomp/experiments/jpeg-6b/README.md).

20 November 2026, local branch `work/FG/zlib-104`. All nine C-core objects reproduce from sources. Local substitution of 36,820 file bytes and initialization of 6,532 virtual `.bss` bytes are proved. A separate Delphi program verified streams and the observable result of a C edit. The standard build still uses native slots; ledger source coverage is unchanged. [Proofs](decomp/experiments/zlib-104/README.md).

20 November 2026, local branch `work/FG/zlib-104`. Metadata of nine Indy objects and comparison with the EXE established Borland C++ 5.0 for the zlib core. Building public C sources with this compiler and a trial Delphi reconstruction confirmed only `adler32` and four tables. Source coverage did not change. [Origin and rebuild](decomp/experiments/zlib-104/README.md).

20 November 2026, local branch `work/FG/zlib-104`. Fresh build of zlib 1.0.4 from C passed stock standalone tests. Out of 25 candidates, `adler32` (567 bytes) gave an exact match. Four tables matched across all 488 bytes. The core remains a native dependency; installed coverage delta is zero. [C build comparison](decomp/experiments/zlib-104/README.md).

20 November 2026, local branch `work/FG/zlib-104`. Installed 16 ZLib stream bodies totaling 1,444 bytes from Delphi 7 sources, including 444 outside the fixed index. The standard layer installer restored all 16 slots after poisoning their bytes. Nine C-core bodies and four tables matched stock `ZLIB.DCU`; table values also matched zlib 1.0.4 sources. Shared checkpoint, edit demonstration, and runtime are pending. [Proofs](decomp/experiments/zlib-104/README.md).

20 November 2026. SynEdit Pascal version selection. Installed **1,355,353 / 5,768,048 bytes of whole EXE (23.497602655%)**. Ledger has 13,449 bodies and 1,360,175 proved Pascal bytes, of which 142,424 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-pascal-version-property-20261120/README.md).

20 November 2026. 3DS importer destruction and material ownership. Installed **1,355,306 / 5,768,048 bytes of whole EXE (23.496787821%)**. Ledger has 13,448 bodies and 1,360,128 proved Pascal bytes, of which 142,377 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/file3ds-owned-destructors-20261120/README.md).

20 November 2026. SynEdit scrolling and buffer notifications. Installed **1,355,034 / 5,768,048 bytes of whole EXE (23.492072188%)**. Ledger has 13,444 bodies and 1,359,856 proved Pascal bytes, of which 142,105 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-buffer-and-editor-callbacks-20261120/README.md).

20 November 2026. SynEdit Pascal token scanning. Installed **1,354,134 / 5,768,048 bytes of whole EXE (23.476468989%)**. Ledger has 13,438 bodies and 1,358,956 proved Pascal bytes, of which 141,205 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-pascal-token-dispatch-20261120/README.md).

20 November 2026. SynEdit Pascal keyword recognition. Installed **1,353,221 / 5,768,048 bytes of whole EXE (23.460640411%)**. Ledger has 13,423 bodies and 1,358,043 proved Pascal bytes, of which 140,292 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-pascal-keyword-dispatch-20261120/README.md).

20 November 2026. TNT WideString action property writes. Installed **1,350,367 / 5,768,048 bytes of whole EXE (23.411160933%)**. Ledger has 13,353 bodies and 1,355,189 proved Pascal bytes, of which 137,438 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-action-property-setters-20261120/README.md).

20 November 2026. RTL resource callbacks and time formatting. Installed **1,350,349 / 5,768,048 bytes of whole EXE (23.410848869%)**. Ledger has 13,350 bodies and 1,355,171 proved Pascal bytes, of which 137,438 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-rtl-resources-20261120/README.md).

20 November 2026. Delphi clipboard ANSI text write. Installed **1,350,220 / 5,768,048 bytes of whole EXE (23.408612411%)**. Ledger has 13,346 bodies and 1,355,042 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-clipboard-text-20261120/README.md).

20 November 2026. Delphi menu item merge. Installed **1,350,182 / 5,768,048 bytes of whole EXE (23.407953609%)**. Ledger has 13,345 bodies and 1,355,004 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-menu-merge-20261120/README.md).

20 November 2026. Delphi class registration. Installed **1,349,921 / 5,768,048 bytes of whole EXE (23.403428682%)**. Ledger has 13,344 bodies and 1,354,743 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-class-registration-20261120/README.md).

20 November 2026. VCL drag parent-window search. Installed **1,349,810 / 5,768,048 bytes of whole EXE (23.401504287%)**. Ledger has 13,343 bodies and 1,354,632 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-vcl-drag-window-20261120/README.md).

20 November 2026. VCL captions, combo selection, and graphics formats. Installed **1,349,766 / 5,768,048 bytes of whole EXE (23.400741464%)**. Ledger has 13,342 bodies and 1,354,588 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-vcl-dialogs-20261120/README.md).

20 November 2026. SynEdit font selection and registry dispatch. Installed **1,348,714 / 5,768,048 bytes of whole EXE (23.382503058%)**. Ledger has 13,331 bodies and 1,353,536 proved Pascal bytes, of which 137,344 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-font-selection-and-highlighter-registry-20261120/README.md).

20 November 2026. Direct Delphi RTL properties. Installed **1,348,161 / 5,768,048 bytes of whole EXE (23.372915759%)**. Ledger has 13,325 bodies and 1,352,983 proved Pascal bytes, of which 137,108 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-rtl-properties-20261120/README.md).

20 November 2026. Accepted Delphi methods from Contnrs, ToolWin, Registry, Clipbrd, and SyncObjs. Installed **1,347,758 / 5,768,048 bytes of whole EXE (23.365928994%)**. Ledger has 13,316 bodies and 1,352,580 proved Pascal bytes, of which 136,840 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/delphi-stock-support-units-20261120/README.md).

20 November 2026. Accepted WinHelp topic formatting, text normalization, and VCL resource cleanup. Installed **1,345,140 / 5,768,048 bytes of whole EXE (23.320541022%)**. Ledger has 13,271 bodies and 1,349,962 proved Pascal bytes, of which 136,181 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-help-memo-and-resource-cleanup-20261120/README.md).

20 November 2026. Accepted pointer handlers and font/image release in SynEdit. Installed **1,344,623 / 5,768,048 bytes of whole EXE (23.311577851%)**. Ledger has 13,264 bodies and 1,349,445 proved Pascal bytes, of which 136,155 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-mouse-and-renderer-cleanup-20261120/README.md).

20 November 2026. Accepted Delphi window-instance creation/freeing methods and enum formatting. Installed **1,343,682 / 5,768,048 bytes of whole EXE (23.295263840%)**. Ledger has 13,251 bodies and 1,348,504 proved Pascal bytes, of which 135,684 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-window-instance-lifetime-20261120/README.md).

20 November 2026. Accepted GLScene file lifecycle completion and capabilities queries. Installed **1,343,135 / 5,768,048 bytes of whole EXE (23.285780562%)**. Ledger has 13,247 bodies and 1,347,957 proved Pascal bytes, of which 135,684 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/glscene-datafile-lifetime-20261120/README.md).

20 November 2026. Accepted normal, column, and line selection deletion in SynEdit. Installed **1,343,092 / 5,768,048 bytes of whole EXE (23.285035076%)**. Ledger has 13,245 bodies and 1,347,914 proved Pascal bytes, of which 135,684 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-selection-deletion-20261120/README.md).

20 November 2026. Accepted VCL help, list-item, and mask methods. Installed **1,342,231 / 5,768,048 bytes of whole EXE (23.270108016%)**. Ledger has 13,244 bodies and 1,347,053 proved Pascal bytes, of which 135,670 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-help-list-and-mask-20261120/README.md).

20 November 2026. Accepted silhouette construction and GLScene list methods. Installed **1,342,016 / 5,768,048 bytes of whole EXE (23.266380585%)**. Ledger has 13,239 bodies and 1,346,838 proved Pascal bytes, of which 135,556 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/glscene-silhouette-and-byte-list-20261120/README.md).

20 November 2026. Accepted VCL resource destructors and two Controls virtual methods. Installed **1,341,319 / 5,768,048 bytes of whole EXE (23.254296774%)**. Ledger has 13,236 bodies and 1,346,141 proved Pascal bytes, of which 134,859 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-graphics-resource-destruction-20261120/README.md).

20 November 2026. Accepted SynEdit font methods, highlighter data, and search settings. Installed **1,341,193 / 5,768,048 bytes of whole EXE (23.252112326%)**. Ledger has 13,231 bodies and 1,346,015 proved Pascal bytes, of which 134,745 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-font-and-highlighter-data-20261120/README.md).

20 November 2026. Accepted typed list assignment, string writing, and GLScene freeing. Installed **1,340,215 / 5,768,048 bytes of whole EXE (23.235156850%)**. Ledger has 13,218 bodies and 1,345,037 proved Pascal bytes, of which 133,967 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/glscene-vector-list-assignment-20261120/README.md).

20 November 2026. Accepted word motion, bracket matching, painting, and MBCS scanners in SynEdit. Installed **1,339,699 / 5,768,048 bytes of whole EXE (23.226211016%)**. Ledger has 13,211 bodies and 1,344,521 proved Pascal bytes, of which 133,451 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-word-motion-and-paint-20261120/README.md).

20 November 2026. Accepted Indy virtual methods for socket options, errors, and thread termination. Installed **1,336,977 / 5,768,048 bytes of whole EXE (23.179020008%)**. Ledger has 13,201 bodies and 1,341,799 proved Pascal bytes, of which 131,590 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/indy-virtual-socket-options-and-errors-20261120/README.md).

20 November 2026. Accepted JPEG methods for image ownership, progress reporting, and width checks. Installed **1,336,621 / 5,768,048 bytes of whole EXE (23.172848076%)**. Ledger has 13,197 bodies and 1,341,443 proved Pascal bytes, of which 131,455 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/jpeg-ownership-and-image-size-20261120/README.md).

20 November 2026. Accepted SynEdit virtual methods for text drawing, events, and resource release. Installed **1,336,007 / 5,768,048 bytes of whole EXE (23.162203227%)**. Ledger has 13,190 bodies and 1,340,829 proved Pascal bytes, of which 130,841 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-virtual-drawers-and-events-20261120/README.md).

20 November 2026. Accepted Delphi helper methods for interfaces and component reading. Installed **1,335,240 / 5,768,048 bytes of whole EXE (23.148905834%)**. Ledger has 13,168 bodies and 1,340,062 proved Pascal bytes, of which 130,288 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-rtti-and-component-reader-helpers-20261120/README.md).

20 November 2026. Accepted Indy methods for Winsock, UDP, and thread management. Installed **1,334,807 / 5,768,048 bytes of whole EXE (23.141398962%)**. Ledger has 13,165 bodies and 1,339,629 proved Pascal bytes, of which 130,108 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/indy-stack-and-udp-lifecycle-20261120/README.md).

20 November 2026. Accepted SynEdit selection string primitives and caret-visibility wrapper. Installed **1,332,528 / 5,768,048 bytes of whole EXE (23.101888195%)**. Ledger has 13,139 bodies and 1,337,350 proved Pascal bytes, of which 127,950 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-selection-primitives-20261120/README.md).

20 November 2026. Accepted SynEdit cut, paste, and set-selection methods. Installed **1,332,236 / 5,768,048 bytes of whole EXE (23.096825824%)**. Ledger has 13,136 bodies and 1,337,058 proved Pascal bytes, of which 127,907 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-clipboard-and-selection-20261120/README.md).

20 November 2026. Recovered SynEdit keystroke streams and grouped undo. Installed **1,330,387 / 5,768,048 bytes of whole EXE (23.064769919%)**. Ledger has 13,133 bodies and 1,335,209 proved Pascal bytes, of which 127,687 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-keystroke-streams-and-undo-20261120/README.md).

20 November 2026. Recovered SynEdit input dispatchers and selection/command helpers. Installed **1,328,968 / 5,768,048 bytes of whole EXE (23.040168875%)**. Ledger has 13,128 bodies and 1,333,790 proved Pascal bytes, of which 126,981 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-dispatch-and-editor-helpers-20261120/README.md).

20 November 2026. Recovered SynEdit editing commands, message handlers, and keystroke serialization. Installed **1,327,951 / 5,768,048 bytes of whole EXE (23.022537260%)**. Ledger has 13,116 bodies and 1,332,773 proved Pascal bytes, of which 126,946 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-edit-actions-and-key-filer-20261120/README.md).

20 November 2026. Recovered SynEdit keyboard, mouse, drag-and-drop, and command mapping. Installed **1,327,152 / 5,768,048 bytes of whole EXE (23.008685087%)**. Ledger has 13,108 bodies and 1,331,974 proved Pascal bytes, of which 126,181 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-keyboard-and-drag-events-20261120/README.md).

20 November 2026. Recovered SynEdit line buffers, highlighting, and lifecycle methods. Installed **1,326,098 / 5,768,048 bytes of whole EXE (22.990412008%)**. Ledger has 13,102 bodies and 1,330,920 proved Pascal bytes, of which 125,127 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/synedit-buffer-and-highlighter-lifecycle-20261120/README.md).

20 November 2026. Recovered VCL ImgList assignment, serialization, and notifications. Installed **1,324,478 / 5,768,048 bytes of whole EXE (22.962326250%)**. Ledger has 13,086 bodies and 1,329,300 proved Pascal bytes, of which 123,544 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/imagelist-assignment-and-streaming-20261120/README.md).

20 November 2026. Recovered Delphi ScktComp address resolution, modes, and error handling. Installed **1,323,742 / 5,768,048 bytes of whole EXE (22.949566300%)**. Ledger has 13,079 bodies and 1,328,564 proved Pascal bytes, of which 122,898 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/scktcomp-lookup-and-error-routing-20261120/README.md).

20 November 2026. Recovered Delphi ScktComp activation, events, and lifecycle. Installed **1,322,535 / 5,768,048 bytes of whole EXE (22.928640677%)**. Ledger has 13,068 bodies and 1,327,357 proved Pascal bytes, of which 121,915 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/scktcomp-activation-and-events-20261120/README.md).

20 November 2026. Recovered thread synchronization and global component registry in Delphi Classes. Installed **1,321,349 / 5,768,048 bytes of whole EXE (22.908079128%)**. Ledger has 13,044 bodies and 1,326,171 proved Pascal bytes, of which 120,867 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-threads-and-global-components-20261120/README.md).

20 November 2026. Recovered Classes RTTI properties, component reading, and memory-stream growth. Installed **1,320,963 / 5,768,048 bytes of whole EXE (22.901387090%)**. Ledger has 13,037 bodies and 1,325,785 proved Pascal bytes, of which 120,867 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-property-and-reader-20261120/README.md).

20 November 2026. Recovered TStringList operations, TStrings file streams, and filer routines. Installed **1,319,210 / 5,768,048 bytes of whole EXE (22.870995526%)**. Ledger has 13,026 bodies and 1,324,032 proved Pascal bytes, of which 120,284 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-string-list-and-filer-20261120/README.md).

20 November 2026. Recovered streams, property reading/writing, containers, and lifecycle methods of Delphi Classes. Installed **1,318,140 / 5,768,048 bytes of whole EXE (22.852445056%)**. Ledger has 13,009 bodies and 1,322,962 proved Pascal bytes, of which 119,927 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/classes-streams-readers-and-lifetime-20261120/README.md).

20 November 2026. Recovered Windows exception creation and I/O errors in Delphi SysUtils. Installed **1,316,571 / 5,768,048 bytes of whole EXE (22.825243479%)**. Ledger has 12,973 bodies and 1,321,393 proved Pascal bytes, of which 118,358 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/sysutils-exception-resource-maps-20261120/README.md).

20 November 2026. Recovered Boolean conversions and exception display in Delphi SysUtils. Installed **1,316,276 / 5,768,048 bytes of whole EXE (22.820129097%)**. Ledger has 12,971 bodies and 1,321,098 proved Pascal bytes, of which 118,157 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/sysutils-bool-and-exception-display-20261120/README.md).

20 November 2026. Recovered SysUtils exception handlers, Variant formatting, and drive handler selection. Installed **1,315,779 / 5,768,048 bytes of whole EXE (22.811512664%)**. Ledger has 12,967 bodies and 1,320,601 proved Pascal bytes, of which 118,157 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/sysutils-exception-and-runtime-slots-20261120/README.md).

20 November 2026. Recovered SysUtils locale initialization, month and day names, and calendar eras. Installed **1,315,356 / 5,768,048 bytes of whole EXE (22.804179161%)**. Ledger has 12,960 bodies and 1,320,178 proved Pascal bytes, of which 118,133 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/sysutils-locale-settings-20261120/README.md).

20 November 2026. Recovered SysUtils lock methods, exception handlers, and file/formatting routines. Installed **1,313,900 / 5,768,048 bytes of whole EXE (22.778936652%)**. Ledger has 12,953 bodies and 1,318,722 proved Pascal bytes, of which 117,932 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/sysutils-sync-file-and-format-20261120/README.md).

20 November 2026. Recovered Variant Any numeric conversions, casting, and deep copying. Installed **1,313,350 / 5,768,048 bytes of whole EXE (22.769401364%)**. Ledger has 12,944 bodies and 1,318,172 proved Pascal bytes, of which 117,627 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/variants-any-numeric-and-copy-20261120/README.md).

20 November 2026. Recovered Variant conversions via OleAut32, Any, and custom types. Installed **1,312,249 / 5,768,048 bytes of whole EXE (22.750313451%)**. Ledger has 12,935 bodies and 1,317,071 proved Pascal bytes, of which 117,522 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/variants-typed-conversion-paths-20261120/README.md).

20 November 2026. Delphi string Variant conversions. Installed **1,310,949 / 5,768,048 bytes of whole EXE (22.727775497%)**. Ledger has 12,924 bodies and 1,315,771 proved Pascal bytes, of which 117,379 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/variants-stock-string-conversions-20261120/README.md).

20 November 2026. ComObj unit initialization and finalization. Installed **1,309,626 / 5,768,048 bytes of whole EXE (22.704838795%)**. Ledger has 12,917 bodies and 1,314,448 proved Pascal bytes, of which 117,286 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-unit-lifecycle-20261120/README.md).

20 November 2026. Delphi OLE Automation dispatch. Installed **1,309,414 / 5,768,048 bytes of whole EXE (22.701163375%)**. Ledger has 12,915 bodies and 1,314,236 proved Pascal bytes, of which 117,074 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-automation-dispatch-20261120/README.md).

20 November 2026. Delphi thread COM initialization. Installed **1,308,324 / 5,768,048 bytes of whole EXE (22.682266167%)**. Ledger has 12,909 bodies and 1,313,146 proved Pascal bytes, of which 117,023 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-thread-initialization-20261120/README.md).

20 November 2026. Delphi Ole32 loading and exception constructors. Installed **1,308,206 / 5,768,048 bytes of whole EXE (22.680220414%)**. Ledger has 12,908 bodies and 1,313,028 proved Pascal bytes, of which 116,905 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-loader-and-exceptions-20261120/README.md).

20 November 2026. Delphi remote COM activation. Installed **1,307,654 / 5,768,048 bytes of whole EXE (22.670650452%)**. Ledger has 12,904 bodies and 1,312,476 proved Pascal bytes, of which 116,864 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-remote-activation-20261120/README.md).

20 November 2026. Delphi COM errors and ProgID conversion. Installed **1,307,316 / 5,768,048 bytes of whole EXE (22.664790584%)**. Ledger has 12,903 bodies and 1,312,138 proved Pascal bytes, of which 116,850 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-hresult-and-progid-20261120/README.md).

20 November 2026. Delphi COM object creation and identifier conversion. Installed **1,307,177 / 5,768,048 bytes of whole EXE (22.662380757%)**. Ledger has 12,900 bodies and 1,311,999 proved Pascal bytes, of which 116,850 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/comobj-activation-and-id-20261120/README.md).

20 November 2026. TNT Unicode messages and action forwarding. Installed **1,307,056 / 5,768,048 bytes of whole EXE (22.660282993%)**. Ledger has 12,897 bodies and 1,311,878 proved Pascal bytes, of which 116,850 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-control-and-action-wrappers-20261120/README.md).

20 November 2026. VCL button state and trackbar orientation. Installed **1,306,888 / 5,768,048 bytes of whole EXE (22.657370396%)**. Ledger has 12,893 bodies and 1,311,710 proved Pascal bytes, of which 116,709 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-button-and-trackbar-state-20261120/README.md).

20 November 2026. VCL event interface and OLE server selection. Installed **1,306,612 / 5,768,048 bytes of whole EXE (22.652585415%)**. Ledger has 12,889 bodies and 1,311,434 proved Pascal bytes, of which 116,433 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-ole-interface-and-server-20261120/README.md).

20 November 2026. VCL popup menus and hotkeys. Installed **1,306,185 / 5,768,048 bytes of whole EXE (22.645182564%)**. Ledger has 12,887 bodies and 1,311,007 proved Pascal bytes, of which 116,006 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-popup-menu-and-hotkeys-20261120/README.md).

20 November 2026. TStringGrid sparse storage and destruction. Installed **1,305,614 / 5,768,048 bytes of whole EXE (22.635283202%)**. Ledger has 12,882 bodies and 1,310,436 proved Pascal bytes, of which 115,725 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-grid-storage-and-destruction-20261120/README.md).

20 November 2026. VCL property storage selectors. Installed **1,305,410 / 5,768,048 bytes of whole EXE (22.631746476%)**. Ledger has 12,880 bodies and 1,310,232 proved Pascal bytes, of which 115,521 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-property-storage-selectors-20261120/README.md).

20 November 2026. Window enumeration and WinHelp Viewer shutdown. Installed **1,305,386 / 5,768,048 bytes of whole EXE (22.631330391%)**. Ledger has 12,876 bodies and 1,310,208 proved Pascal bytes, of which 115,497 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-winhelp-window-enumeration-20261120/README.md).

20 November 2026. VCL Forms window callbacks. Installed **1,305,184 / 5,768,048 bytes of whole EXE (22.627828340%)**. Ledger has 12,873 bodies and 1,310,006 proved Pascal bytes, of which 115,295 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-form-window-callbacks-20261120/README.md).

20 November 2026. Common control styles and action link classes. Installed **1,304,795 / 5,768,048 bytes of whole EXE (22.621084291%)**. Ledger has 12,869 bodies and 1,309,617 proved Pascal bytes, of which 114,906 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-common-controls-styles-and-links-20261120/README.md).

20 November 2026. Controls initialization and window atoms. Installed **1,304,376 / 5,768,048 bytes of whole EXE (22.613820135%)**. Ledger has 12,860 bodies and 1,309,198 proved Pascal bytes, of which 114,511 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-unicor-controls-init-20261120/README.md).

20 November 2026. Property writes and identifier conversion. Installed **1,303,988 / 5,768,048 bytes of whole EXE (22.607093422%)**. Ledger has 12,859 bodies and 1,308,810 proved Pascal bytes, of which 114,499 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-property-writes-and-identifiers-20261120/README.md).

20 November 2026. File formats and stock Graphics descriptors. Installed **1,303,802 / 5,768,048 bytes of whole EXE (22.603868761%)**. Ledger has 12,852 bodies and 1,308,624 proved Pascal bytes, of which 114,313 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-graphics-formats-and-stock-20261120/README.md).

20 November 2026. Control rendering, property storage, and cleanup. Installed **1,303,154 / 5,768,048 bytes of whole EXE (22.592634458%)**. Ledger has 12,846 bodies and 1,307,976 proved Pascal bytes, of which 114,048 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-control-render-and-cleanup-20261120/README.md).

20 November 2026. Reading key names via TRegistry. Installed **1,302,072 / 5,768,048 bytes of whole EXE (22.573875946%)**. Ledger has 12,817 bodies and 1,306,894 proved Pascal bytes, of which 112,966 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-registry-key-enumeration-20261120/README.md).

20 November 2026. Dragging and docking controls. Installed **1,301,830 / 5,768,048 bytes of whole EXE (22.569680419%)**. Ledger has 12,815 bodies and 1,306,652 proved Pascal bytes, of which 112,908 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-drag-object-lifetime-20261120/README.md).

20 November 2026. Standard control styles and TMemo line deletion. Installed **1,301,328 / 5,768,048 bytes of whole EXE (22.560977301%)**. Ledger has 12,805 bodies and 1,306,150 proved Pascal bytes, of which 112,406 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-standard-control-styles-20261120/README.md).

20 November 2026. System metrics and TScreen lifetime. Installed **1,300,687 / 5,768,048 bytes of whole EXE (22.549864356%)**. Ledger has 12,794 bodies and 1,305,509 proved Pascal bytes, of which 111,771 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-screen-metrics-lifetime-20261120/README.md).

20 November 2026. Toolbar window. Installed **1,300,056 / 5,768,048 bytes of whole EXE (22.538924780%)**. Ledger has 12,789 bodies and 1,304,878 proved Pascal bytes, of which 111,465 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-toolbar-window-20261120/README.md).

20 November 2026. Unicode messages and TNT tab docking. Installed **1,299,772 / 5,768,048 bytes of whole EXE (22.534001104%)**. Ledger has 12,782 bodies and 1,304,594 proved Pascal bytes, of which 111,193 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-page-control-docking-20261120/README.md).

20 November 2026. File selection and find dialogs. Installed **1,299,170 / 5,768,048 bytes of whole EXE (22.523564298%)**. Ledger has 12,780 bodies and 1,303,992 proved Pascal bytes, of which 110,591 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-file-find-dialogs-20261120/README.md).

20 November 2026. COM Automation event dispatch. Installed **1,297,890 / 5,768,048 bytes of whole EXE (22.501373082%)**. Ledger has 12,773 bodies and 1,302,712 proved Pascal bytes, of which 110,000 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-ole-event-dispatch-20261120/README.md).

20 November 2026. TListView window and list data conversion. Installed **1,297,301 / 5,768,048 bytes of whole EXE (22.491161655%)**. Ledger has 12,766 bodies and 1,302,123 proved Pascal bytes, of which 109,446 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-list-view-window-20261120/README.md).

20 November 2026. Application shutdown and exception handling. Installed **1,296,216 / 5,768,048 bytes of whole EXE (22.472351132%)**. Ledger has 12,755 bodies and 1,301,038 proved Pascal bytes, of which 108,361 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-application-lifecycle-20261120/README.md).

20 November 2026. Form freeing and property persistence. Installed **1,295,613 / 5,768,048 bytes of whole EXE (22.461896988%)**. Ledger has 12,750 bodies and 1,300,435 proved Pascal bytes, of which 107,951 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-form-lifecycle-persistence-20261120/README.md).

20 November 2026. Clipboard graphics operations. Installed **1,294,855 / 5,768,048 bytes of whole EXE (22.448755628%)**. Ledger has 12,741 bodies and 1,299,677 proved Pascal bytes, of which 107,522 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-clipboard-graphics-20261120/README.md).

20 November 2026. Image storage and metafile dimensions. Installed **1,294,224 / 5,768,048 bytes of whole EXE (22.437816051%)**. Ledger has 12,735 bodies and 1,299,046 proved Pascal bytes, of which 106,891 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-graphics-image-lifetime-20261120/README.md).

20 November 2026. Menu item measurement and drawing. Installed **1,293,127 / 5,768,048 bytes of whole EXE (22.418797486%)**. Ledger has 12,717 bodies and 1,297,949 proved Pascal bytes, of which 105,794 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-menu-item-rendering-20261120/README.md).

20 November 2026. ComboBoxEx window and string enumeration. Installed **1,291,119 / 5,768,048 bytes of whole EXE (22.383985015%)**. Ledger has 12,708 bodies and 1,295,941 proved Pascal bytes, of which 105,355 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-combo-ex-dispatch-20261120/README.md).

20 November 2026. Saving TListView items and columns. Installed **1,290,297 / 5,768,048 bytes of whole EXE (22.369734094%)**. Ledger has 12,696 bodies and 1,295,119 proved Pascal bytes, of which 104,557 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-list-view-persistence-20261120/README.md).

20 November 2026. Help viewer routing and registration. Installed **1,289,585 / 5,768,048 bytes of whole EXE (22.357390230%)**. Ledger has 12,684 bodies and 1,294,407 proved Pascal bytes, of which 103,845 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-help-manager-20261120/README.md).

20 November 2026. WinHelp viewer queries and dispatch. Installed **1,287,771 / 5,768,048 bytes of whole EXE (22.325941116%)**. Ledger has 12,676 bodies and 1,292,593 proved Pascal bytes, of which 102,760 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-winhelp-viewer-20261120/README.md).

20 November 2026. Docking and splitter window messages. Installed **1,286,428 / 5,768,048 bytes of whole EXE (22.302657676%)**. Ledger has 12,666 bodies and 1,291,250 proved Pascal bytes, of which 101,804 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-dock-splitter-dispatch-20261120/README.md).

20 November 2026. Application command and event multicasting. Installed **1,284,664 / 5,768,048 bytes of whole EXE (22.272075406%)**. Ledger has 12,653 bodies and 1,289,486 proved Pascal bytes, of which 100,381 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-app-multicast-20261120/README.md).

20 November 2026. ComboBox and ListBox window handlers. Installed **1,283,286 / 5,768,048 bytes of whole EXE (22.248185175%)**. Ledger has 12,644 bodies and 1,288,108 proved Pascal bytes, of which 99,178 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-combo-list-window-20261120/README.md).

20 November 2026. Installed nested caret functions and navigation forwarding for the grid editor. Installed **1,282,280 / 5,768,048 bytes of whole EXE (22.230744266%)**. Ledger has 12,639 bodies and 1,287,102 proved Pascal bytes, of which 98,178 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-grid-navigation-20261120/README.md).

20 November 2026. Installed VCL form actions, creation, visibility, and painting. Installed **1,282,011 / 5,768,048 bytes of whole EXE (22.226080643%)**. Ledger has 12,635 bodies and 1,286,833 proved Pascal bytes, of which 97,909 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-form-dispatch-20261120/README.md).

20 November 2026. Installed tab text reading/insertion, tab window creation, and page selection. Installed **1,281,112 / 5,768,048 bytes of whole EXE (22.210494781%)**. Ledger has 12,628 bodies and 1,285,934 proved Pascal bytes, of which 97,126 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-tab-text-window-20261120/README.md).

20 November 2026. Installed VCL panel painting, label layout, and label drawing. Installed **1,280,346 / 5,768,048 bytes of whole EXE (22.197214725%)**. Ledger has 12,624 bodies and 1,285,168 proved Pascal bytes, of which 96,360 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-label-panel-20261120/README.md).

20 November 2026. Installed ListView notifications, item assignment, column order, and work-area updates. Installed **1,279,381 / 5,768,048 bytes of whole EXE (22.180484628%)**. Ledger has 12,619 bodies and 1,284,203 proved Pascal bytes, of which 95,395 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-listview-notify-20261120/README.md).

20 November 2026. Installed docking outline, manager creation, and VCL window ordering. Installed **1,278,250 / 5,768,048 bytes of whole EXE (22.160876609%)**. Ledger has 12,614 bodies and 1,283,072 proved Pascal bytes, of which 94,264 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-dock-window-20261120/README.md).

20 November 2026. Installed keyboard handling, editor movement, and VCL grid window creation. Installed **1,277,753 / 5,768,048 bytes of whole EXE (22.152260175%)**. Ledger has 12,611 bodies and 1,282,575 proved Pascal bytes, of which 93,767 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-grid-edit-20261120/README.md).

20 November 2026. Installed object accessors for VCL tab, list, and combobox items. Installed **1,276,959 / 5,768,048 bytes of whole EXE (22.138494687%)**. Ledger has 12,607 bodies and 1,281,781 proved Pascal bytes, of which 92,973 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-item-objects-20261120/README.md).

20 November 2026. Installed complete VCL grid and groupbox painting methods. Installed **1,276,379 / 5,768,048 bytes of whole EXE (22.128439292%)**. Ledger has 12,603 bodies and 1,281,201 proved Pascal bytes, of which 92,639 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-grid-group-paint-20261120/README.md).

20 November 2026. Installed VCL docking-zone insertion/placement and recursive stream writing. Installed **1,274,173 / 5,768,048 bytes of whole EXE (22.090194118%)**. Ledger has 12,601 bodies and 1,278,995 proved Pascal bytes, of which 91,363 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-dock-tree-20261120/README.md).

20 November 2026. Installed HDC window painting, hint border, and WM_PRINT handler. Installed **1,273,086 / 5,768,048 bytes of whole EXE (22.071348921%)**. Ledger has 12,598 bodies and 1,277,908 proved Pascal bytes, of which 90,464 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-window-paint-20261120/README.md).

20 November 2026. Installed virtual entry point and shared helper for TNT edit control creation. Installed **1,272,604 / 5,768,048 bytes of whole EXE (22.062992541%)**. Ledger has 12,595 bodies and 1,277,426 proved Pascal bytes, of which 90,322 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-edit-window-20261120/README.md).

20 November 2026. Installed VCL help system entry and clipboard opening. Installed **1,272,464 / 5,768,048 bytes of whole EXE (22.060565377%)**. Ledger has 12,593 bodies and 1,277,286 proved Pascal bytes, of which 90,322 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-help-clipboard-20261120/README.md).

20 November 2026. The mixed builder receives both elements of `ComCtrls.DownMessage` from Pascal. On the `SetDown` layer, poisoning the eight original bytes produced an identical image, while swapping the constants changed the table. The merged tree has 12,591 bodies; installing the table adds zero code delta. Full EXE with this change and in-game behavior remain to be verified. [Build input check](decomp/experiments/setdown-mixed-data-20261120/README.md).

19 November 2026. Installed popup menu item selection window handler and TNT Unicode hints. Installed **1,272,305 / 5,768,048 bytes of whole EXE (22.057808812%)**. Ledger has 12,591 bodies and 1,277,127 proved Pascal bytes, of which 90,322 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-popup-dispatch-20261119/README.md).

19 November 2026. Installed TNT action assignment and Unicode property propagation to menus. Installed **1,271,966 / 5,768,048 bytes of whole EXE (22.051931607%)**. Ledger has 12,590 bodies and 1,276,788 proved Pascal bytes, of which 89,983 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-action-propagation-20261119/README.md).

19 November 2026. Installed idle handler, message-queue callback, and TNT application thread hook setup. Installed **1,271,460 / 5,768,048 bytes of whole EXE (22.043159142%)**. Ledger has 12,588 bodies and 1,276,282 proved Pascal bytes, of which 89,772 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-application-message-20261119/README.md).

19 November 2026. Installed Unicode title, window handler, and shutdown method of TNT application. Installed **1,271,260 / 5,768,048 bytes of whole EXE (22.039691764%)**. Ledger has 12,584 bodies and 1,276,082 proved Pascal bytes, of which 89,705 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-application-title-20261119/README.md).

19 November 2026. Installed Unicode list string reading/insertion and hint resize handler. Installed **1,270,476 / 5,768,048 bytes of whole EXE (22.026099644%)**. Ledger has 12,579 bodies and 1,275,298 proved Pascal bytes, of which 89,114 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-list-box-access-20261119/README.md).

19 November 2026. Installed Unicode property storage handlers, action link selection, and TNT hint window. Installed **1,269,825 / 5,768,048 bytes of whole EXE (22.014813330%)**. Ledger has 12,576 bodies and 1,274,647 proved Pascal bytes, of which 88,754 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-stored-hint-20261119/README.md).

19 November 2026. Recovered TNT action captions and hints. Installed **1,268,948 / 5,768,048 bytes of whole EXE (21.999608880%)**. Ledger has 12,555 bodies and 1,273,770 proved Pascal bytes, of which 88,198 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-action-text-20261119/README.md).

19 November 2026. Recovered string exchange and TNT component adapters. Installed **1,268,286 / 5,768,048 bytes of whole EXE (21.988131860%)**. Ledger has 12,549 bodies and 1,273,108 proved Pascal bytes, of which 87,536 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-text-adapters-20261119/README.md).

19 November 2026. Recovered TNT Unicode menu drawing and measurement. Installed **1,267,567 / 5,768,048 bytes of whole EXE (21.975666638%)**. Ledger has 12,545 bodies and 1,272,389 proved Pascal bytes, of which 86,930 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-menu-draw-measure-20261119/README.md).

19 November 2026. Recovered TNT string-list Unicode properties and stream writing. Installed **1,265,553 / 5,768,048 bytes of whole EXE (21.940750146%)**. Ledger has 12,538 bodies and 1,270,375 proved Pascal bytes, of which 85,056 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-string-properties-20261119/README.md).

19 November 2026. Recovered TNT combo box Unicode autocomplete, selection, and notifications. Installed **1,264,263 / 5,768,048 bytes of whole EXE (21.918385561%)**. Ledger has 12,531 bodies and 1,269,085 proved Pascal bytes, of which 84,095 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-combo-keyboard-20261119/README.md).

19 November 2026. Recovered text input and rendering operations in TNT Unicode controls. Installed **1,262,616 / 5,768,048 bytes of whole EXE (21.889831707%)**. Ledger has 12,519 bodies and 1,267,438 proved Pascal bytes, of which 83,224 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-unicode-text-controls-20261119/README.md).

19 November 2026. Recovered BOM reading, resource loading, and code-page handling in TNT. Installed **1,261,472 / 5,768,048 bytes of whole EXE (21.869998308%)**. Ledger has 12,511 bodies and 1,266,294 proved Pascal bytes, of which 82,258 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-stream-resource-20261119/README.md).

19 November 2026. Recovered TNT string-list operations and file-stream destruction. Installed **1,260,610 / 5,768,048 bytes of whole EXE (21.855053911%)**. Ledger has 12,505 bodies and 1,265,432 proved Pascal bytes, of which 81,736 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-string-list-20261119/README.md).

19 November 2026. Recovered complete `TSpeedButton.Paint` in VCL. Installed **1,259,800 / 5,768,048 bytes of whole EXE (21.841011032%)**. Ledger has 12,494 bodies and 1,264,622 proved Pascal bytes, of which 81,163 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-speed-button-paint-20261119/README.md).

19 November 2026. Recovered sizing, glyphs, and drawing of TNT buttons. Installed **1,258,720 / 5,768,048 bytes of whole EXE (21.822287193%)**. Ledger has 12,493 bodies and 1,263,542 proved Pascal bytes, of which 81,149 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-glyph-layout-20261119/README.md).

19 November 2026. Recovered VCL dialog, column-stream, and window-state routines. Installed **1,257,047 / 5,768,048 bytes of whole EXE (21.793282580%)**. Ledger has 12,486 bodies and 1,261,869 proved Pascal bytes, of which 80,095 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-dialog-control-20261119/README.md).

19 November 2026. Recovered IME initialization and VCL edit control methods. Installed **1,256,601 / 5,768,048 bytes of whole EXE (21.785550328%)**. Ledger has 12,481 bodies and 1,261,423 proved Pascal bytes, of which 80,088 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-ime-edit-20261119/README.md).

19 November 2026. Recovered painting, handle creation, and popup dispatch in VCL `Menus`. Installed **1,255,828 / 5,768,048 bytes of whole EXE (21.772148914%)**. Ledger has 12,477 bodies and 1,260,650 proved Pascal bytes, of which 80,081 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-menu-drawing-dispatch-20261119/README.md).

19 November 2026. Recovered TNT Unicode path handling and file errors. Installed **1,254,430 / 5,768,048 bytes of whole EXE (21.747911945%)**. Ledger has 12,462 bodies and 1,259,252 proved Pascal bytes, of which 80,081 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-file-helpers-20261119/README.md).

19 November 2026. Recovered two UTF-16 primitives and TNT file-stream constructor. Installed **1,253,214 / 5,768,048 bytes of whole EXE (21.726830290%)**. Ledger has 12,454 bodies and 1,258,036 proved Pascal bytes, of which 80,030 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-file-primitives-20261119/README.md).

19 November 2026. Recovered text conversion and file operations of `TWideStrings`. Installed **1,252,755 / 5,768,048 bytes of whole EXE (21.718872658%)**. Ledger has 12,451 bodies and 1,257,577 proved Pascal bytes, of which 79,990 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-wide-text-20261119/README.md).

19 November 2026. Installed registration and reading of the TWideStrings stream property for 406 bytes. Installed **1,252,003 / 5,768,048 bytes of whole EXE (21.705835319%)**. Ledger has 12,444 bodies and 1,256,825 proved Pascal bytes, of which 79,307 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-wide-stream-20261119/README.md).

19 November 2026. Installed three Win32 atom initialization procedures in TNT for 253 bytes, including 12 bytes outside the index. Total installed **1,251,597 / 5,768,048 bytes of whole EXE (21.698796543%)**. Ledger contains 12,442 bodies and 1,256,419 proved Pascal bytes, of which 78,959 are outside the index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/tnt-atom-init-20261119/README.md).

19 November 2026. Added `TWinControlTrap.Create` constructor and `IsUnicodeCreationControl` check for 178 unique bytes to the build. Installed **1,251,344 / 5,768,048 bytes of whole EXE (21.694410310%)**. Ledger contains 12,439 bodies and 1,256,166 proved Pascal bytes, of which 78,947 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-trap-creation-20261119/README.md).

19 November 2026. Added two WNDPROCs and TNT notification format handling for 468 unique bytes to the build, of which 420 are outside the fixed index. Installed **1,251,166 / 5,768,048 bytes of whole EXE (21.691324344%)**. Ledger contains 12,437 bodies and 1,255,988 proved Pascal bytes, of which 78,947 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-win32-procedures-20261119/README.md).

19 November 2026. Added four TNT window routing and freeing methods for 495 unique bytes to the build, including 157 bytes outside the fixed index. Installed **1,250,698 / 5,768,048 bytes of whole EXE (21.683210681%)**. Ledger contains 12,434 bodies and 1,255,520 proved Pascal bytes, of which 78,527 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-window-dispatch-20261119/README.md).

19 November 2026. Added four TNT window trap procedures for 355 unique bytes to the build. Installed **1,250,203 / 5,768,048 bytes of whole EXE (21.674628921%)**. Ledger contains 12,430 bodies and 1,255,025 proved Pascal bytes, of which 78,370 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-window-traps-20261119/README.md).

19 November 2026. Added three TNT Unicode window registration and initial processing procedures for 615 unique bytes to the build, of which 245 are outside the fixed index. Installed **1,249,848 / 5,768,048 bytes of whole EXE (21.668474326%)**. Ledger contains 12,426 bodies and 1,254,670 proved Pascal bytes, of which 78,370 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-unicode-registration-20261119/README.md).

19 November 2026. Added eight TNT window creation methods for 567 unique bytes to the build, including 37 bytes of two branches outside the fixed index. Installed **1,249,233 / 5,768,048 bytes of whole EXE (21.657812140%)**. Ledger contains 12,423 bodies and 1,254,055 proved Pascal bytes, of which 78,125 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/tnt-unicode-window-20261119/README.md).

19 November 2026. Added `TSpeedButton.ActionChange` and nested procedure `CopyImage` for 300 unique bytes to the build. Installed **1,248,666 / 5,768,048 bytes of whole EXE (21.647982125%)**. Ledger contains 12,415 bodies and 1,253,488 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-speed-button-action-image-20261119/README.md).

19 November 2026. Added `TGraphic.SaveToFile` for 86 unique bytes to the build. Installed **1,248,366 / 5,768,048 bytes of whole EXE (21.642781059%)**. Ledger contains 12,413 bodies and 1,253,188 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-graphic-save-file-20261119/README.md).

19 November 2026. Added `TCustomApplicationEvents.DoException` for 47 unique bytes to the build. Installed **1,248,280 / 5,768,048 bytes of whole EXE (21.641290086%)**. Ledger contains 12,412 bodies and 1,253,102 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-app-events-exception-20261119/README.md).

19 November 2026. Added three VCL Forms initialization and settings handling methods for 212 unique bytes to the build. Installed **1,248,233 / 5,768,048 bytes of whole EXE (21.640475253%)**. Ledger contains 12,411 bodies and 1,253,055 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-forms-window-startup-20261119/README.md).

19 November 2026. Added `TListBoxStrings.Get` for 210 unique bytes to the build. Installed **1,248,021 / 5,768,048 bytes of whole EXE (21.636799832%)**. Ledger contains 12,408 bodies and 1,252,843 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-listbox-text-20261119/README.md).

19 November 2026. Added `TCustomComboBoxEx.SetStyleEx` and `UpdateAutoComplete` for 357 unique bytes to the build. Installed **1,247,811 / 5,768,048 bytes of whole EXE (21.633159086%)**. Ledger contains 12,407 bodies and 1,252,633 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-combo-ex-options-20261119/README.md).

19 November 2026. Added three VCL window text handling methods for 251 unique bytes to the build. Installed **1,247,454 / 5,768,048 bytes of whole EXE (21.626969817%)**. Ledger contains 12,405 bodies and 1,252,276 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-window-empty-text-20261119/README.md).

19 November 2026. Added four VCL Registry methods for 365 unique bytes to the build. Installed **1,247,203 / 5,768,048 bytes of whole EXE (21.622618258%)**. Ledger contains 12,402 bodies and 1,252,025 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-registry-data-contract-20261119/README.md).

19 November 2026. Added two VCL menu callback bodies for 237 unique bytes to the build. Installed **1,246,838 / 5,768,048 bytes of whole EXE (21.616290294%)**. Ledger contains 12,398 bodies and 1,251,660 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-callback-bodies-20261119/README.md).

19 November 2026. Added `TMenuItem.MergeWith`, `Insert`, and `Delete` for 351 unique bytes to the build. Installed **1,246,601 / 5,768,048 bytes of whole EXE (21.612181452%)**. Ledger contains 12,396 bodies and 1,251,423 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-item-ownership-20261119/README.md).

19 November 2026. Added `TMenuItem.Loaded` and `RebuildHandle` for 266 unique bytes to the build. Installed **1,246,250 / 5,768,048 bytes of whole EXE (21.606096204%)**. Ledger contains 12,393 bodies and 1,251,072 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-handle-rebuild-20261119/README.md).

19 November 2026. Added `TMenu.FindItem` and `GetHelpContext` for 156 unique bytes to the build. Installed **1,245,984 / 5,768,048 bytes of whole EXE (21.601484592%)**. Ledger contains 12,391 bodies and 1,250,806 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-lookup-context-20261119/README.md).

19 November 2026. Added three VCL Menus methods for 171 unique bytes to the build. Installed **1,245,828 / 5,768,048 bytes of whole EXE (21.598780038%)**. Ledger contains 12,389 bodies and 1,250,650 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-resource-errors-20261119/README.md).

19 November 2026. Added four VCL Menus methods for 424 unique bytes to the build. Installed **1,245,657 / 5,768,048 bytes of whole EXE (21.595815430%)**. Ledger contains 12,386 bodies and 1,250,479 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-inherited-flags-20261119/README.md).

19 November 2026. Added `TTabSheet.WMNCPaint` for 279 unique bytes to the build. Installed **1,245,233 / 5,768,048 bytes of whole EXE (21.588464590%)**. Ledger contains 12,382 bodies and 1,250,055 proved Pascal bytes, of which 78,088 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-themed-tab-paint-20261119/README.md).

19 November 2026. Added DIB color-table update, pattern freeing, and dock-control name reading to the build. Installed **1,244,954 / 5,768,048 bytes of whole EXE (21.583627598%)**. Ledger contains 12,381 bodies and 1,249,776 proved Pascal bytes, of which 78,071 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-named-finally-20261119/README.md).

19 November 2026. Added `TMetafile.WriteWMFStream` for 328 unique bytes to the build. Of these, 39 bytes outside the fixed index are verified by nested cleanup branches. Installed **1,244,518 / 5,768,048 bytes of whole EXE (21.576068715%)**. Ledger contains 12,378 bodies and 1,249,340 proved Pascal bytes, of which 78,027 bytes are outside the fixed index. Full checkpoint and behavior verification are pending. [Proofs](decomp/experiments/vcl-metafile-wmf-20261119/README.md).

19 November 2026. Added `TBitmap.WriteData` and `TBitmap.SaveToStream` for 16 unique bytes to the build. Installed **1,244,190 / 5,768,048 bytes of whole EXE (21.570382216%)**. Ledger contains 12,377 bodies and 1,249,012 proved Pascal bytes, of which 77,988 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-bitmap-assign-stream-20261119/README.md).

19 November 2026. Added complete `TBitmap.SetPixelFormat` for 358 unique bytes to the build, including 18 bytes of `finally` handler outside the fixed index. Installed **1,244,174 / 5,768,048 bytes of whole EXE (21.570104826%)**. Ledger contains 12,375 bodies and 1,248,996 proved Pascal bytes, of which 77,988 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-bitmap-set-format-20261119/README.md).

19 November 2026. Added `TBitmap.GetScanLine` and `TBitmap.LoadFromResourceName` for 197 unique bytes to the build. Installed **1,243,816 / 5,768,048 bytes of whole EXE (21.563898220%)**. Ledger contains 12,374 bodies and 1,248,638 proved Pascal bytes, of which 77,970 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-bitmap-dib-transfer-20261119/README.md).

19 November 2026. Added `TBitmap.GetPixelFormat` for 129 unique bytes to the build. Installed **1,243,619 / 5,768,048 bytes of whole EXE (21.560482853%)**. Ledger contains 12,372 bodies and 1,248,441 proved Pascal bytes, of which 77,970 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-bitmap-pixel-format-20261119/README.md).

19 November 2026. Added `TMenu.ParentBiDiModeChanged` overload with argument for 42 unique bytes to the build. Installed **1,243,490 / 5,768,048 bytes of whole EXE (21.558246395%)**. Ledger contains 12,371 bodies and 1,248,312 proved Pascal bytes, of which 77,970 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-control-bidi-20261119/README.md).

19 November 2026. Added `TMenu.ParentBiDiModeChanged` parameterless overload for 37 unique bytes to the build. Installed **1,243,448 / 5,768,048 bytes of whole EXE (21.557518245%)**. Ledger contains 12,370 bodies and 1,248,270 proved Pascal bytes, of which 77,970 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-bidi-handler-20261119/README.md).

19 November 2026. Added `TMenu.SetParentBiDiMode` for 14 unique bytes to the build. Installed **1,243,411 / 5,768,048 bytes of whole EXE (21.556876780%)**. Ledger contains 12,369 bodies and 1,248,233 proved Pascal bytes, of which 77,970 bytes are outside the fixed index. Full checkpoint and behavior checks are pending. [Proofs](decomp/experiments/vcl-menu-bidi-20261119/README.md).

19 November 2026. Added three SynEdit methods for active line color, font, and hide-selection for 307 unique bytes to the build. Installed **1,243,397 / 5,768,048 bytes of whole EXE (21.556634064%)**. Ledger contains 12,368 bodies and 1,248,219 proved Pascal bytes, of which 77,956 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/synedit-archived-property-calls-20261119/README.md).

19 November 2026. Added six SynEdit methods for margins, caret, scrollbars, undo history, and right edge line for 243 unique bytes to the build. Installed **1,243,090 / 5,768,048 bytes of whole EXE (21.551311640%)**. Ledger contains 12,365 bodies and 1,247,912 proved Pascal bytes, of which 77,649 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/synedit-property-helper-closure-20261119/README.md).

19 November 2026. Added nine VCL methods for menu item flags, images, and automatic hotkeys for 426 unique bytes to the build. Installed **1,242,847 / 5,768,048 bytes of whole EXE (21.547098776%)**. Ledger contains 12,359 bodies and 1,247,669 proved Pascal bytes, of which 77,406 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-menu-property-data-20261119/README.md).

19 November 2026. Installed one hundred published property methods of SynEdit, VCL controls, and menus for 2,985 unique bytes outside the fixed index. Installed **1,241,459 / 5,768,048 bytes of whole EXE (21.523035176%)**. Ledger contains 12,340 bodies and 1,246,281 proved Pascal bytes, of which 76,417 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [SynEdit](decomp/experiments/synedit-published-accessors-20261119/README.md) · [Controls](decomp/experiments/vcl-published-accessors-20261119/README.md) · [Menus](decomp/experiments/vcl-menu-published-accessors-20261119/README.md).

19 November 2026. Added outside-index body `TApplication.HandleException` for 142 unique bytes to the local build. Installed **1,238,474 / 5,768,048 bytes of whole EXE (21.471284566%)**. Ledger contains 12,240 bodies and 1,243,296 proved Pascal bytes, of which 73,432 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-application-exception-20261119/README.md).

19 November 2026. Added two bodies for drag handling and color-name lookup for 251 unique bytes to the local build. Installed **1,238,332 / 5,768,048 bytes of whole EXE (21.468822728%)**. Ledger contains 12,239 bodies and 1,243,154 proved Pascal bytes, of which 73,290 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-drag-colors-20261119/README.md).

19 November 2026. Added three methods for system-palette swapping and sparse-list modification for 428 unique bytes to the local build. Installed **1,238,081 / 5,768,048 bytes of whole EXE (21.464471169%)**. Ledger contains 12,237 bodies and 1,242,903 proved Pascal bytes, of which 73,052 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-palette-sparse-list-20261119/README.md).

19 November 2026. Added column reading, ComboBox shutdown, and WinHelp setup to the local build, three bodies for 362 unique bytes. Installed **1,237,653 / 5,768,048 bytes of whole EXE (21.457050982%)**. Ledger contains 12,234 bodies and 1,242,475 proved Pascal bytes, of which 73,045 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-control-retained-calls-20261119/README.md).

19 November 2026. Added resource error handling, timer updating, button image reset, and directional list-item lookup to the local build. Four bodies added 393 unique bytes. Installed **1,237,291 / 5,768,048 bytes of whole EXE (21.450775028%)**. Ledger contains 12,231 bodies and 1,242,113 proved Pascal bytes, of which 73,005 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-control-utilities-20261119/README.md).

19 November 2026. Added window creation, hint dispatch, and Windows pen handle setting to the local build, four bodies for 757 unique bytes. Installed **1,236,898 / 5,768,048 bytes of whole EXE (21.443961631%)**. Ledger contains 12,227 bodies and 1,241,720 proved Pascal bytes, of which 72,902 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Windows and hints](decomp/experiments/vcl-window-creation-hints-20261119/README.md) · [Pen](decomp/experiments/vcl-pen-handle-owner-20261119/README.md).

19 November 2026. Added five methods for pen and brush resources, grid lines, and form menus for 1,146 unique bytes to the local build. Installed **1,236,141 / 5,768,048 bytes of whole EXE (21.430837607%)**. Ledger contains 12,223 bodies and 1,240,963 proved Pascal bytes, of which 72,875 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-graphics-form-owners-20261119/README.md).

19 November 2026. Added list painting and manual control docking to the local build, two bodies for 828 unique bytes. Installed **1,234,995 / 5,768,048 bytes of whole EXE (21.410969534%)**. Ledger contains 12,218 bodies and 1,239,817 proved Pascal bytes, of which 72,861 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-geometry-callers-20261119/README.md).

19 November 2026. Added complete `TJPEGImage.ReadStream` body for 322 unique bytes to the local build. Installed **1,234,167 / 5,768,048 bytes of whole EXE (21.396614591%)**. Ledger contains 12,216 bodies and 1,238,989 proved Pascal bytes, of which 72,504 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-jpeg-stream-storage-20261119/README.md).

19 November 2026. Added three methods for button image, tab image list, and form menu for 182 unique bytes to the local build. Installed **1,233,845 / 5,768,048 bytes of whole EXE (21.391032113%)**. Ledger contains 12,215 bodies and 1,238,667 proved Pascal bytes, of which 72,497 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-notification-callers-20261119/README.md).

19 November 2026. Added Common Controls version reading and three JPEG methods to the local build. Four bodies added 202 unique bytes. Installed **1,233,663 / 5,768,048 bytes of whole EXE (21.387876800%)**. Ledger contains 12,212 bodies and 1,238,485 proved Pascal bytes, of which 72,459 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Common Controls version](decomp/experiments/vcl-common-controls-version-20261119/README.md) · [JPEG](decomp/experiments/vcl-jpeg-native-callers-20261119/README.md).

19 November 2026. Added button image setting, menu key check, and two mask formatting operations to the local build. Four bodies added 1,355 unique bytes. Installed **1,233,461 / 5,768,048 bytes of whole EXE (21.384374749%)**. Ledger contains 12,208 bodies and 1,238,283 proved Pascal bytes, of which 72,419 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Button](decomp/experiments/vcl-button-glyph-caller-20261119/README.md) · [Menus and masks](decomp/experiments/vcl-mask-menu-caller-20261119/README.md).

19 November 2026. Added four outside-index Indy dispatch methods for 203 unique bytes to the local build. Installed **1,232,106 / 5,768,048 bytes of whole EXE (21.360883266%)**. Ledger contains 12,204 bodies and 1,236,928 proved Pascal bytes, of which 72,253 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/indy-component-udp-dispatch-off-index-20261119/README.md).

19 November 2026. Added five ComCtrls, StdCtrls, and Forms methods for 774 unique bytes to the local build. Installed **1,231,903 / 5,768,048 bytes of whole EXE (21.357363878%)**. Ledger contains 12,200 bodies and 1,236,725 proved Pascal bytes, of which 72,050 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-direct-call-frontier-20261119/README.md).

19 November 2026. Added grid write control and `ViewerName` reading to the local build, three bodies for 73 unique bytes. Installed **1,231,129 / 5,768,048 bytes of whole EXE (21.343945127%)**. Ledger contains 12,195 bodies and 1,235,951 proved Pascal bytes, of which 71,987 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-managed-storage-20261119/README.md).

19 November 2026. Added two outside-index Classes methods and SynEdit stream saving to the local build, 603 unique bytes total. Installed **1,231,056 / 5,768,048 bytes of whole EXE (21.342679534%)**. Ledger contains 12,192 bodies and 1,235,878 proved Pascal bytes, of which 71,987 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Classes](decomp/experiments/rtl-classes-slot-ownership-off-index-20261119/README.md) · [SynEdit](decomp/experiments/synedit-stream-dispatch-off-index-20261119/README.md).

19 November 2026. Added seven outside-index TJPEGImage methods to the local build, 425 unique bytes. Installed **1,230,453 / 5,768,048 bytes of whole EXE (21.332225391%)**. Ledger contains 12,189 bodies and 1,235,275 proved Pascal bytes, of which 71,384 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-jpeg-vmt-off-index-20261119/README.md).

19 November 2026. Added 27 VCL helper bodies with verified direct calls to the local build, 5,031 unique bytes. Installed **1,230,028 / 5,768,048 bytes of whole EXE (21.324857213%)**. Ledger contains 12,182 bodies and 1,234,850 proved Pascal bytes, of which 70,959 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-direct-call-closure-20261119/README.md).

19 November 2026. Added ten outside-index menu, toolbar, and clipboard methods to the local build, 524 unique bytes. Installed **1,224,997 / 5,768,048 bytes of whole EXE (21.237635332%)**. Ledger contains 12,155 bodies and 1,229,819 proved Pascal bytes, of which 69,330 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-menu-toolwin-dispatch-off-index-20261119/README.md).

19 November 2026. Added 28 full VCL bodies to the local build, 4,481 unique bytes, including 2,341 bytes outside the fixed index. Installed **1,224,473 / 5,768,048 bytes of whole EXE (21.228550803%)**. Ledger contains 12,145 bodies and 1,229,295 proved Pascal bytes, of which 68,806 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-extended-dispatch-20261119/README.md).

19 November 2026. Added 17 outside-index bodies for window events, input masks, and auxiliary controls to the local build, 1,801 unique bytes. Installed **1,219,992 / 5,768,048 bytes of whole EXE (21.150864209%)**. Ledger contains 12,117 bodies and 1,224,814 proved Pascal bytes, of which 66,465 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-auxiliary-controls-off-index-20261119/README.md).

19 November 2026. Added 26 outside-index Graphics and Grids bodies to the local build, 2,030 unique bytes. Installed **1,218,191 / 5,768,048 bytes of whole EXE (21.119640475%)**. Ledger contains 12,100 bodies and 1,223,013 proved Pascal bytes, of which 64,664 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-graphics-grids-off-index-20261119/README.md).

19 November 2026. Added 29 outside-index Forms methods to the local build, 2,876 unique bytes. Installed **1,216,161 / 5,768,048 bytes of whole EXE (21.084446593%)**. Ledger contains 12,074 bodies and 1,220,983 proved Pascal bytes, of which 62,634 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-form-dispatch-off-index-20261119/README.md).

19 November 2026. Added 31 outside-index ComCtrls methods to the local build, 3,056 unique bytes. Installed **1,213,285 / 5,768,048 bytes of whole EXE (21.034585704%)**. Ledger contains 12,045 bodies and 1,218,107 proved Pascal bytes, of which 59,758 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-common-dispatch-off-index-20261119/README.md).

19 November 2026. Added 34 outside-index StdCtrls bodies to the local build, 3,077 unique bytes. Installed **1,210,229 / 5,768,048 bytes of whole EXE (20.981604175%)**. Ledger contains 12,014 bodies and 1,215,051 proved Pascal bytes, of which 56,702 bytes are outside the fixed index. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-standard-dispatch-off-index-20261119/README.md).

19 November 2026. Added two previously deferred bodies for find dialog and window class to the local build, 329 unique bytes. Installed **1,207,152 / 5,768,048 bytes of whole EXE (20.928258572%)**. Ledger contains 11,980 bodies and 1,211,974 proved Pascal bytes. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/vcl-dialog-flags-main-instance-20261119/README.md).

19 November 2026. Added five Math and Classes bodies for angles, rounding mode, and collections to the local build, 209 unique bytes. Installed **1,206,823 / 5,768,048 bytes of whole EXE (20.922554736%)**. Ledger contains 11,978 bodies and 1,211,645 proved Pascal bytes. Full checkpoint and edit checks are pending. [Proofs](decomp/experiments/rtl-math-collections-20261119/README.md).

19 November 2026. Added three VCL scroll and help methods to the local build, 667 unique bytes. Installed **1,206,614 / 5,768,048 bytes of whole EXE (20.918931327%)**. Ledger contains 11,973 bodies and 1,211,436 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-scroll-help-lifecycle-20261119/README.md).

19 November 2026. Added six VCL bodies for palette writing, grids, and resource operations to the local build, 1,354 unique bytes. Installed **1,205,947 / 5,768,048 bytes of whole EXE (20.907367622%)**. Ledger contains 11,970 bodies and 1,210,769 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-resource-palette-controls-20261119/README.md).

19 November 2026. Added six Controls bodies for docking, mouse capture, and window messages to the local build, 1,022 unique bytes. Installed **1,204,593 / 5,768,048 bytes of whole EXE (20.883893477%)**. Ledger contains 11,964 bodies and 1,209,415 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-docking-capture-messages-20261119/README.md).

19 November 2026. Added two VCL button and glyph drawing methods to the local build, 996 unique bytes. Installed **1,203,571 / 5,768,048 bytes of whole EXE (20.866175177%)**. Ledger contains 11,958 bodies and 1,208,393 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-themed-button-paint-20261119/README.md).

19 November 2026. Added three TJPEGImage methods to the local build, 113 unique bytes. Installed **1,202,575 / 5,768,048 bytes of whole EXE (20.848907637%)**. Ledger contains 11,956 bodies and 1,207,397 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-jpeg-image-methods-20261119/README.md).

19 November 2026. Added 14 VCL bodies for themes, windows, and IME to the local build, 1,843 unique bytes. Installed **1,202,462 / 5,768,048 bytes of whole EXE (20.846948569%)**. Ledger contains 11,953 bodies and 1,207,284 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-retained-window-storage-20261119/README.md).

19 November 2026. Added 16 VCL methods for menus, registry, and clipboard to the local build, 1,395 unique bytes. Installed **1,200,619 / 5,768,048 bytes of whole EXE (20.814996685%)**. Ledger contains 11,939 bodies and 1,205,441 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-menu-routing-registry-20261119/README.md).

19 November 2026. Added 47 control and event-dispatch bodies on the shared VCL142 carrier to the local build, 5,301 unique bytes. Installed **1,199,224 / 5,768,048 bytes of whole EXE (20.790811727%)**. Ledger contains 11,923 bodies and 1,204,046 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-shared-controls-events-20261119/README.md).

19 November 2026. Added ComCtrls.ToolMenuGetMsgHook handler to the local build, 724 unique bytes. Installed **1,193,923 / 5,768,048 bytes of whole EXE (20.698908886%)**. Ledger contains 11,876 bodies and 1,198,745 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proof](decomp/experiments/comctrls-toolbar-message-hook-20261119/README.md).

19 November 2026. Added five VCL menu methods and two focus handlers to the local build, 269 unique bytes. Installed **1,193,199 / 5,768,048 bytes of whole EXE (20.686356979%)**. Ledger contains 11,875 bodies and 1,198,021 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-menu-focus-dispatch-20261119/README.md).

19 November 2026. Added 22 VCL functions for application events, grid notifications, and OLE to the local build, 497 unique bytes. Installed **1,192,930 / 5,768,048 bytes of whole EXE (20.681693356%)**. Ledger contains 11,868 bodies and 1,197,752 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-event-and-grid-dispatch-20261119/README.md).

19 November 2026. After new Mouse initialization evidence, added Controls.TControl.BeginDrag to the local build, 194 unique bytes. Installed **1,192,433 / 5,768,048 bytes of whole EXE (20.673076923%)**. Ledger contains 11,846 bodies and 1,197,255 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proof](decomp/experiments/controls-begin-drag-20261119/README.md).

19 November 2026. Added four VCL functions for Memo, visibility, monitor, and drag state to the local build, 248 unique bytes. Installed **1,192,239 / 5,768,048 bytes of whole EXE (20.669713567%)**. Ledger contains 11,845 bodies and 1,197,061 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/vcl-window-control-tables-20261119/README.md).

19 November 2026. Added three ComCtrls menu lifecycle and button lookup functions to the local build, 283 unique bytes. Installed **1,191,991 / 5,768,048 bytes of whole EXE (20.665414019%)**. Ledger contains 11,841 bodies and 1,196,813 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/comctrls-hook-lifecycle-20261119/README.md).

19 November 2026. Installed three Graphics format and palette functions in the local build, 83 unique bytes. Installed **1,191,708 / 5,768,048 bytes of whole EXE (20.660507680%)**. Ledger contains 11,838 bodies and 1,196,530 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proofs](decomp/experiments/graphics-format-storage-20261119/README.md).

19 November 2026. Added seven Forms focus and window callback functions to the local build, 263 unique bytes. Installed **1,191,625 / 5,768,048 bytes of whole EXE (20.659068718%)**. Ledger contains 11,835 bodies and 1,196,447 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Bindings and proofs](decomp/experiments/forms-focus-callbacks-20261119/README.md).

19 November 2026. Added six Dialogs and Controls functions to the local Pascal project, 519 unique bytes. Installed **1,191,362 / 5,768,048 bytes of whole EXE (20.654509116%)**. Ledger contains 11,828 bodies and 1,196,184 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Shared carrier and proofs](decomp/experiments/vcl-dialogs-window-lookup-20261119/README.md).

19 November 2026. Installed two ComCtrls toolbar menu methods in the local Pascal project, 258 unique bytes. Installed **1,190,843 / 5,768,048 bytes of whole EXE (20.645511272%)**. Ledger contains 11,822 bodies and 1,195,665 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Menu bindings](decomp/experiments/comctrls-toolbar-menu-20261119/README.md).

19 November 2026. Locally included three Controls window methods, 351 unique bytes. Installed **1,190,585 / 5,768,048 bytes of whole EXE (20.641038355%)**. Ledger contains 11,820 bodies and 1,195,407 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Bindings and proofs](decomp/experiments/controls-window-dispatch-20261119/README.md).

19 November 2026. Added Controls dock-site registration and lookup to the local Pascal project, 2 functions and 438 unique bytes. Installed **1,190,234 / 5,768,048 bytes of whole EXE (20.634953107%)**. Ledger contains 11,817 bodies and 1,195,056 proved Pascal bytes. Full checkpoint, edit check, and GUI are pending. [Proof and boundaries](decomp/experiments/controls-dock-sites-20261119/README.md).

19 November 2026. Locally installed and independently re-verified three ComCtrls and Forms functions, another 134 unique bytes. Installed **1,189,796 / 5,768,048 bytes of whole EXE (20.627359550%)**. Ledger contains 11,815 bodies and 1,194,618 proved Pascal bytes. Full EXE of the new tree, edit check, and GUI await separate runs. [Families and dependencies](decomp/experiments/batch-storage-selection-20261119/README.md).

19 November 2026. Installed the Controls layer in the main project. All 14 functions / 2,226 unique bytes passed strict acceptance. Installed **1,189,662 / 5,768,048 bytes of whole EXE (20.625036407%)**. Ledger contains 11,812 bodies and 1,194,484 proved Pascal bytes. Source-edit and GUI behavior await verification. [Results, API, and ownership boundaries](decomp/experiments/controls-paired-20261119/README.md).

18 November 2026. Locally merged 711 bodies from `origin/main` and 9 bodies from the Click, SetDown, Forms, and Graphics batches. Installed **1,187,436 / 5,768,048 bytes of whole EXE (20.586444496%)**. Ledger has 11,798 bodies and 1,192,258 proved Pascal bytes, including 53,625 outside the old index. Shared checkpoint of the merged tree awaits a separate run.

18 November, [batch selection and Graphics.ScreenLogPixels](decomp/experiments/graphics-dpi-20261118/README.md).
The first of 47 families in the selection yielded all 232 forecast bytes across three bodies.
Locally installed 1,139,164 / 5,768,048 bytes of whole EXE (19.749558256%).
Ledger has 11,087 bodies and 1,143,986 full proved bytes. Fresh MAP/CFG and exact
replay passed for DPI initialization, font parameters, and the TFont constructor.
Global data and palette remain in original storage. Shared checkpoint,
source-edit, and behavior verification for this batch await separate runs.

18 November, [Forms and BSS query](decomp/experiments/forms-hints-20261118/README.md).
Three hint-handling functions added 272 unique bytes. Locally installed
1,138,932 / 5,768,048 bytes of whole EXE (19.745536098%). Ledger has 11,084 bodies and
1,143,754 full proved bytes. Fresh compilation, MAP, full CFG, system call
bindings, and byte-exact replay passed for all three bodies. Four handler
variables still use original-image storage. Shared checkpoint,
source-edit, and hint behavior verification await separate runs.

18 November, [TToolButton.SetDown](decomp/experiments/vcl-setdown-20261118/README.md).
Installed another 94 unique bytes in the main Pascal project. Local total
1,138,660 / 5,768,048 bytes of whole EXE (19.740820465%). Ledger contains
11,081 bodies and 1,143,482 full proved bytes. Fresh Pascal/MAP/CFG, four calls,
bounded table read, and exact replay are confirmed for the setter.
The table uses original storage. Shared checkpoint, source-edit
verification, and in-game button behavior await separate checks.

18 November, [VCL Click](decomp/experiments/vcl-click-20261118/README.md): locally installed
two overrides from the original Buttons.pas and ComCtrls.pas, +12 unique bytes.
Batch total 1,138,566 / 5,768,048 = 19.739190797%. Ledger has 11,080 bodies,
1,143,388 full bytes. Fresh compilation, MAP, dynamic slot, full CFG,
relocation/replay, ownership, and re-verification of the installed layer passed.
Shared EXE checkpoint awaits the integrator window. Source-edit and runtime pending.

18 November, local: [Screen form realignment](decomp/experiments/vcl-screen-realign-20261118/README.md).
Batch added 1 body and 8 unique bytes, including 8 outside the index.
Installed **1,186,826 / 5,768,048 = 20.575868994%** of whole EXE.
Ledger contains 11,789 bodies and 1,191,648 full bytes, of which 53,625 are outside the index.
Verified TScreen width, full body, register call AlignForm, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Work-area form alignment dispatch](decomp/experiments/vcl-screen-alignment-dispatch-20261118/README.md).
Batch added 3 bodies and 190 unique bytes, including 190 outside the index.
Installed **1,186,818 / 5,768,048 = 20.575730299%** of whole EXE.
Ledger contains 11,788 bodies and 1,191,640 full bytes, of which 53,617 are outside the index.
Verified DMT -48, Screen, SystemParametersInfoA, Realign call ABI, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Screen form alignment core](decomp/experiments/vcl-screen-alignment-core-20261118/README.md).
Batch added 3 bodies and 472 unique bytes, including 472 outside the index.
Installed **1,186,628 / 5,768,048 = 20.572436290%** of whole EXE.
Ledger contains 11,785 bodies and 1,191,450 full bytes, of which 53,427 are outside the index.
Verified complete outside-index boundaries, TList, accepted helper methods, and finally cleanup.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [MDI palette forwarding](decomp/experiments/vcl-mdi-palette-20261118/README.md).
Batch added 1 body and 158 unique bytes, including 158 outside the index.
Installed **1,186,156 / 5,768,048 = 20.564253279%** of whole EXE.
Ledger contains 11,782 bodies and 1,190,978 full bytes, of which 52,955 are outside the index.
Verified DMT -47, accepted MDI accessors, parent ABI, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Theme details for buttons and toolbar](decomp/experiments/vcl-theme-detail-conversions-20261118/README.md).
Batch added 2 bodies and 284 unique bytes.
Installed **1,185,998 / 5,768,048 = 20.561514051%** of whole EXE.
Ledger contains 11,781 bodies and 1,190,820 full bytes, of which 52,797 are outside the index.
Verified result discriminators, typed 12-byte ABI, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL window borders and edit theme](decomp/experiments/vcl-nonclient-border-20261118/README.md).
Batch added 3 bodies and 1,098 unique bytes, including 14 outside the index.
Installed **1,185,714 / 5,768,048 = 20.556590375%** of whole EXE.
Ledger contains 11,779 bodies and 1,190,536 full bytes, of which 52,797 are outside the index.
Verified DMT, four flag tables, two finally thunks, GDI, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL composite drag cursor](decomp/experiments/vcl-drag-cursor-20261118/README.md).
Batch added 1 body and 204 unique bytes, including 7 outside the index.
Installed **1,184,616 / 5,768,048 = 20.537554473%** of whole EXE.
Ledger contains 11,776 bodies and 1,189,438 full bytes, of which 52,783 are outside the index.
Verified separate MultiMon.GetSystemMetrics and Forms.Screen cells, retained HCURSOR ABI, Common Controls, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL alignment and anchors](decomp/experiments/vcl-control-alignment-20261118/README.md).
Batch added 4 bodies and 582 unique bytes, including 14 outside the index.
Installed **1,184,412 / 5,768,048 = 20.534017747%** of whole EXE.
Ledger contains 11,775 bodies and 1,189,234 full bytes, of which 52,776 are outside the index.
Verified RTTI and VMT, seven AnchorAlign elements, two finally thunks, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ImgList D3 stream reading](decomp/experiments/imagelist-d3-stream-20261118/README.md).
Batch added 1 body and 454 unique bytes, including 358 outside the index.
Installed **1,183,830 / 5,768,048 = 20.523927679%** of whole EXE.
Ledger contains 11,771 bodies and 1,188,652 full bytes, of which 52,762 are outside the index.
Verified separate and two nested finally frames, all relocation targets, IStream ABI, and SImageReadFail resource.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ImgList copy and D2 stream reading](decomp/experiments/imagelist-copy-and-stream-20261118/README.md).
Batch added 4 bodies and 1,316 unique bytes, including 201 outside the index.
Installed **1,183,376 / 5,768,048 = 20.516056732%** of whole EXE.
Ledger contains 11,770 bodies and 1,188,198 full bytes, of which 52,404 are outside the index.
Verified complete CFGs, two or three nested finally frames, tail ownership, typed dependencies, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TNT Unicode action-link selection](decomp/experiments/tnt-action-link-selection-20261118/README.md).
Batch added 7 bodies and 408 unique bytes, including 149 outside the index.
Installed **1,182,060 / 5,768,048 = 20.493241388%** of whole EXE.
Ledger contains 11,766 bodies and 1,186,882 full bytes, of which 52,203 are outside the index.
Verified 12 VMT cells and typed SysInit.PtrToNil binding, parent DMTs, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL list text, docking, and drag finish](decomp/experiments/vcl-list-and-docking-dispatch-20261118/README.md).
Batch added 6 bodies and 706 unique bytes, including 526 outside the index.
Installed **1,181,652 / 5,768,048 = 20.486167938%** of whole EXE.
Ledger contains 11,759 bodies and 1,186,474 full bytes, of which 52,054 are outside the index.
Verified VMT and DMT, full CFGs, StrCopy, TabVisible, and exact imports. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TNT Unicode list and ComboBox handlers](decomp/experiments/tnt-list-control-dispatch-20261118/README.md).
Batch added 8 bodies and 800 unique bytes, including 584 outside the index.
Installed **1,180,946 / 5,768,048 = 20.473928095%** of whole EXE.
Ledger contains 11,753 bodies and 1,185,768 full bytes, of which 51,528 are outside the index.
Confirmed VMT and DMT, source getters, WideString, ANSI import, and window procedure pool. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL edit, button, and window events](decomp/experiments/vcl-edit-button-and-window-events-20261118/README.md).
Batch added 18 bodies and 1,344 unique bytes, including 1,187 outside the index.
Installed **1,180,146 / 5,768,048 = 20.460058585%** of whole EXE.
Ledger contains 11,745 bodies and 1,184,968 full bytes, of which 50,944 are outside the index.
Confirmed VMT and DMT, full CFGs, and imports. Byte-exact replay passed for 157 indexed and 1,187 outside-index bytes.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ImgList lifecycle and drag finish](decomp/experiments/imagelist-lifecycle-20261118/README.md).
Batch added 7 bodies and 516 unique bytes.
Installed **1,178,802 / 5,768,048 = 20.436757808%** of whole EXE.
Ledger contains 11,727 bodies and 1,183,624 full bytes, of which 49,757 are outside the index.
Pinned VMT slots, destructor ABI, error string, and imports. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Actions, toolbar, and mouse-wheel handlers](decomp/experiments/vcl-actions-toolbar-dispatch-20261118/README.md).
Batch added 6 bodies and 581 unique bytes, including 581 outside the index.
Installed **1,178,286 / 5,768,048 = 20.427811974%** of whole EXE.
Ledger contains 11,720 bodies and 1,183,108 full bytes, of which 49,757 are outside the index.
Confirmed DMT, complete managed and ordinary CFGs, imports, and 581 outside-index bytes. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ImgList creation, dimensions, and deletion](decomp/experiments/imagelist-construction-20261118/README.md).
Batch added 7 bodies and 656 unique bytes, including 132 outside the index.
Installed **1,177,705 / 5,768,048 = 20.417739242%** of whole EXE.
Ledger contains 11,714 bodies and 1,182,527 full bytes, of which 49,176 are outside the index.
Verified VMT and RTTI, CFG, mask, three resource strings, and HInstance binding. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ImgList handles and drag images](decomp/experiments/vcl-listview-drag-images-20261118/README.md).
Batch added 7 bodies and 679 unique bytes, including 244 outside the index.
Installed **1,177,049 / 5,768,048 = 20.406366244%** of whole EXE.
Ledger contains 11,707 bodies and 1,181,871 full bytes, of which 49,044 are outside the index.
Confirmed DMT, Win32 signatures, complete CFGs, and 35 outside-index bytes of InitBitmap. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListView work-area painting](decomp/experiments/vcl-listview-workarea-paint-20261118/README.md).
Batch added 3 bodies and 460 unique bytes, including 395 outside the index.
Installed **1,176,370 / 5,768,048 = 20.394594497%** of whole EXE.
Ledger contains 11,700 bodies and 1,181,192 full bytes, of which 48,800 are outside the index.
Confirmed DMT, finally, setter RTTI, and exact GDI binding. Byte-exact replay passed for 65 indexed and 395 outside-index bytes.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Context menu, docking, and hint dispatch](decomp/experiments/vcl-context-dispatch-20261118/README.md).
Batch added 4 bodies and 777 unique bytes, including 777 outside the index.
Installed **1,175,910 / 5,768,048 = 20.386619529%** of whole EXE.
Ledger contains 11,697 bodies and 1,180,732 full bytes, of which 48,405 are outside the index.
DMT selectors, inheritance, InvalidPoint overload, string and exception handling confirmed. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Classes geometry functions](decomp/experiments/classes-geometry-20261118/README.md).
Batch added 5 bodies and 135 unique bytes, including 59 outside the index.
Installed **1,175,133 / 5,768,048 = 20.373148767%** of whole EXE.
Ledger contains 11,693 bodies and 1,179,955 full bytes, of which 47,628 are outside the index.
Pinned arguments and types, confirmed Types calls and three outside-index bodies, passed byte-exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListView queries and image-list handles](decomp/experiments/vcl-listview-query-and-images-20261118/README.md).
Batch added 10 bodies and 793 unique bytes, including 188 outside the index.
Installed **1,174,998 / 5,768,048 = 20.370808287%** of whole EXE.
Ledger contains 11,688 bodies and 1,179,820 full bytes, of which 47,569 are outside the index.
Confirmed direct calls and DMT, typed DisplayRect table, exact APIs, and Pascal bodies. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Win32 geometry and queries](decomp/experiments/win32-geometry-and-query-20261118/README.md).
Batch added 9 bodies and 596 unique bytes, including 121 outside the index.
Installed **1,174,205 / 5,768,048 = 20.357060135%** of whole EXE.
Ledger contains 11,678 bodies and 1,179,027 full bytes, of which 47,381 are outside the index.
Confirmed direct-call boundaries, preserved original ListView messages, verified FPU and string constants. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Win32 operations and control messages](decomp/experiments/win32-control-helpers-20261118/README.md).
Batch added 23 bodies and 369 unique bytes.
Installed **1,173,609 / 5,768,048 = 20.346727350%** of whole EXE.
Ledger contains 11,669 bodies and 1,178,431 full bytes, of which 47,260 are outside the index.
Confirmed full CFGs, DLL exports, and RTL boundaries. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListView modes, layout, and columns](decomp/experiments/vcl-listview-layout-20261118/README.md).
Batch added 3 bodies and 499 unique bytes.
Installed **1,173,240 / 5,768,048 = 20.340330039%** of whole EXE.
Ledger contains 11,646 bodies and 1,178,062 full bytes, of which 47,260 are outside the index.
Proved three typed tables, their references, and full CFGs. Byte-exact replay passed.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Windows and Types value conversions](decomp/experiments/win32-value-helpers-20261118/README.md).
Batch added 5 bodies and 108 unique bytes.
Installed **1,172,741 / 5,768,048 = 20.331678932%** of whole EXE.
Ledger contains 11,643 bodies and 1,177,563 full bytes, of which 47,260 are outside the index.
Verified value and returned-record ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListView messages in Delphi CommCtrl](decomp/experiments/commctrl-listview-methods-20261118/README.md).
Batch added 27 bodies and 666 unique bytes.
Installed **1,172,633 / 5,768,048 = 20.329806548%** of whole EXE.
Ledger contains 11,638 bodies and 1,177,455 full bytes, of which 47,260 are outside the index.
Verified full CFGs, exact SendMessageA import, argument widths, and byte-exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Static list action collection constructors](decomp/experiments/list-action-ownership-20261118/README.md).
Batch added 3 bodies and 231 unique bytes, including 95 outside the index.
Installed **1,171,967 / 5,768,048 = 20.318260181%** of whole EXE.
Ledger contains 11,611 bodies and 1,176,789 full bytes, of which 47,260 are outside the index.
Verified Pascal constructor frames, inheritance, allocation calls, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [SynEdit buffer, commands, search, and highlighting](decomp/experiments/synedit-source-methods-20261118/README.md).
Batch added 46 bodies and 2,968 unique bytes, including 2,968 outside the index.
Installed **1,171,736 / 5,768,048 = 20.314255360%** of whole EXE.
Ledger contains 11,608 bodies and 1,176,558 full bytes, of which 47,165 are outside the index.
Verified VMT and DMT of source classes, string and event ABIs, full CFGs, imports, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Delphi dialog events](decomp/experiments/vcl-dialog-messages-20261118/README.md).
Batch added 7 bodies and 176 unique bytes, including 176 outside the index.
Installed **1,168,768 / 5,768,048 = 20.262799477%** of whole EXE.
Ledger contains 11,562 bodies and 1,173,590 full bytes, of which 44,197 are outside the index.
Verified DMT tables, event ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL bitmap resources and canvas](decomp/experiments/vcl-bitmap-canvas-methods-20261118/README.md).
Batch added 9 bodies and 256 unique bytes, including 256 outside the index.
Installed **1,168,592 / 5,768,048 = 20.259748185%** of whole EXE.
Ledger contains 11,555 bodies and 1,173,414 full bytes, of which 44,021 are outside the index.
Verified VMT, stream and resource contracts, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ANSI menu caption comparison](decomp/experiments/ansi-menu-comparison-20261118/README.md).
Batch added 2 bodies and 158 unique bytes, including 15 outside the index.
Installed **1,168,336 / 5,768,048 = 20.255309942%** of whole EXE.
Ledger contains 11,546 bodies and 1,173,158 full bytes, of which 43,765 are outside the index.
Verified all 54 normalized instructions of retained StripHotkey, locale types, full CFGs, and exact replay of installed methods.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL published properties and named methods](decomp/experiments/vcl-property-and-named-methods-20261118/README.md).
Batch added 37 bodies and 1,485 unique bytes, including 476 outside the index.
Installed **1,168,178 / 5,768,048 = 20.252570714%** of whole EXE.
Ledger contains 11,544 bodies and 1,173,000 full bytes, of which 43,750 are outside the index.
Verified RTTI types and pointers, IDR intervals and names, MAP, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ActnList initialization](decomp/experiments/actnlist-unit-registration-20261118/README.md).
Batch added 1 body and 42 unique bytes, including 42 outside the index.
Installed **1,166,693 / 5,768,048 = 20.226825436%** of whole EXE.
Ledger contains 11,507 bodies and 1,171,515 full bytes, of which 43,274 are outside the index.
Proved both roles of the startup table, private BSS counter, full CFGs, and byte-exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Delphi Classes collections, streams, and actions](decomp/experiments/rtl-class-collection-methods-20261118/README.md).
Batch added 14 bodies and 789 unique bytes, including 777 outside the index.
Installed **1,166,651 / 5,768,048 = 20.226097286%** of whole EXE.
Ledger contains 11,506 bodies and 1,171,473 full bytes, of which 43,232 are outside the index.
Verified VMT and DMT, string and stream ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TNT Unicode collections and controls](decomp/experiments/tnt-wide-controls-and-classes-20261118/README.md).
Batch added 26 bodies and 1,612 unique bytes, including 1,447 outside the index.
Installed **1,165,862 / 5,768,048 = 20.212418482%** of whole EXE.
Ledger contains 11,492 bodies and 1,170,684 full bytes, of which 42,455 are outside the index.
Verified VMT and DMT, string ABIs, VCL links, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [VCL window, graphics, and input methods](decomp/experiments/vcl-winapi-dispatch-20261118/README.md).
Batch added 23 bodies and 1,964 unique bytes, including 1,737 outside the index.
Installed **1,164,250 / 5,768,048 = 20.184471419%** of whole EXE.
Ledger contains 11,466 bodies and 1,169,072 full bytes, of which 41,008 are outside the index.
Verified VMT and DMT tables, exact Win32 export names, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Grids messages with Win32](decomp/experiments/vcl-grid-winapi-messages-20261118/README.md).
Batch added 3 bodies and 727 unique bytes, including 727 outside the index.
Installed **1,162,286 / 5,768,048 = 20.150421772%** of whole EXE.
Ledger contains 11,443 bodies and 1,167,108 full bytes, of which 39,271 are outside the index.
Verified DMT selectors, Win32 export names, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Controls window messages and Win32 bindings](decomp/experiments/vcl-control-winapi-messages-20261118/README.md).
Batch added 5 bodies and 742 unique bytes, including 541 outside the index.
Installed **1,161,559 / 5,768,048 = 20.137817854%** of whole EXE.
Ledger contains 11,440 bodies and 1,166,381 full bytes, of which 38,544 are outside the index.
Verified DMT selectors, exact Win32 export names, import tables, full CFGs, and replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Forms window lifecycle](decomp/experiments/vcl-window-lifecycle-20261118/README.md).
Batch added 7 bodies and 383 unique bytes, including 383 outside the index.
Installed **1,160,817 / 5,768,048 = 20.124953884%** of whole EXE.
Ledger contains 11,435 bodies and 1,165,639 full bytes, of which 38,003 are outside the index.
Verified VMT slots, window-class dependencies, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ExtCtrls layout](decomp/experiments/vcl-extended-control-layout-20261118/README.md).
Batch added 9 bodies and 571 unique bytes, including 571 outside the index.
Installed **1,160,434 / 5,768,048 = 20.118313856%** of whole EXE.
Ledger contains 11,428 bodies and 1,165,256 full bytes, of which 37,620 are outside the index.
Verified VMT, sizing and event ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Forms messages and activation](decomp/experiments/vcl-form-messages-20261118/README.md).
Batch added 15 bodies and 785 unique bytes, including 785 outside the index.
Installed **1,159,863 / 5,768,048 = 20.108414493%** of whole EXE.
Ledger contains 11,419 bodies and 1,164,685 full bytes, of which 37,049 are outside the index.
Verified DMT tables, message and callback ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Grids messages and editor](decomp/experiments/vcl-grid-messages-20261118/README.md).
Batch added 18 bodies and 909 unique bytes, including 890 outside the index.
Installed **1,159,078 / 5,768,048 = 20.094805036%** of whole EXE.
Ledger contains 11,404 bodies and 1,163,900 full bytes, of which 36,264 are outside the index.
Verified DMT selectors, handler ABIs, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ComCtrls messages](decomp/experiments/vcl-common-control-messages-20261118/README.md).
Batch added 33 bodies and 1,541 unique bytes, including 1,495 outside the index.
Installed **1,158,169 / 5,768,048 = 20.079045805%** of whole EXE.
Ledger contains 11,386 bodies and 1,162,991 full bytes, of which 35,374 are outside the index.
Verified both DMT tables, notification bindings and call order, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Standard control messages](decomp/experiments/vcl-standard-control-messages-20261118/README.md).
Batch added 28 bodies and 1,655 unique bytes, including 1,444 outside the index.
Installed **1,156,628 / 5,768,048 = 20.052329662%** of whole EXE.
Ledger contains 11,353 bodies and 1,161,450 full bytes, of which 33,879 are outside the index.
Verified DMT selectors, window message ABIs, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Controls dynamic handlers](decomp/experiments/vcl-control-message-dispatch-20261118/README.md)
added 42 bodies / 2,163 unique bytes, including 1,912 outside the index.
Installed **1,154,973 / 5,768,048 = 20.023637113%** of whole EXE.
Ledger contains 11,325 bodies / 1,159,795 full bytes, of which 32,435 are outside the index.
Verified signed selectors and DMT pointers, message ABIs, full CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Grids editor and collections](decomp/experiments/vcl-grid-collection-methods-20261118/README.md)
added 12 bodies / 751 unique bytes, including 556 outside the index.
Installed **1,152,810 / 5,768,048 = 19.986137425%** of whole EXE.
Ledger contains 11,283 bodies / 1,157,632 full bytes, of which 30,523 are outside the index.
Verified VMT, temporary editor strings, sparse storage, CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Standard control methods](decomp/experiments/vcl-standard-control-methods-20261118/README.md)
added 20 bodies / 822 unique bytes, including 737 outside the index.
Installed **1,152,059 / 5,768,048 = 19.973117422%** of whole EXE.
Ledger contains 11,271 bodies / 1,156,881 full bytes, of which 29,967 are outside the index.
Verified VMT, collection and window method bindings, full CFGs, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Controls properties and routing](decomp/experiments/vcl-control-dispatch-20261118/README.md)
added 14 bodies / 774 unique bytes, including 441 outside the index.
Installed **1,151,237 / 5,768,048 = 19.958866500%** of whole EXE.
Ledger contains 11,251 bodies / 1,156,059 full bytes, of which 29,230 are outside the index.
Verified VMT, linked-action call, canvas ownership, CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ComCtrls pages, lists, and toolbars](decomp/experiments/vcl-common-controls-methods-20261118/README.md)
added 16 bodies / 1,204 unique bytes, including 1,155 outside the index.
Installed **1,150,463 / 5,768,048 = 19.945447749%** of whole EXE.
Ledger contains 11,237 bodies / 1,155,285 full bytes, of which 28,789 are outside the index.
Verified VMT, tab stream reading, toolbar callbacks, build, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ComboBoxEx items and strings](decomp/experiments/vcl-comboboxex-methods-20261118/README.md)
added 10 bodies / 883 unique bytes outside the historical index.
Installed **1,149,259 / 5,768,048 = 19.924574137%** of whole EXE.
Ledger contains 11,221 bodies / 1,154,081 full bytes, of which 27,634 are outside the index.
Verified collection classes, string ABIs, exception cleanup, window destruction, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListView selection, data, and painting](decomp/experiments/vcl-listview-methods-20261118/README.md)
added 15 bodies / 1,114 unique bytes, including 926 outside the index.
Installed **1,148,376 / 5,768,048 = 19.909265665%** of whole EXE.
Ledger contains 11,211 bodies / 1,153,198 full bytes, of which 26,751 are outside the index.
Verified VMT, owner-data and painting handlers, dependency ABIs, CFG, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Item insertion via ComCtrls](decomp/experiments/list-control-action-insertion-20261118/README.md)
added 4 bodies / 334 unique bytes outside the historical index.
Installed **1,147,262 / 5,768,048 = 19.889952372%** of whole EXE.
Ledger contains 11,196 bodies / 1,152,084 full bytes, of which 25,825 are outside the index.
Verified overload slots, data-pointer ABI, string lifetime, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ListActns collection notifications](decomp/experiments/static-list-notifications-20261118/README.md)
added 2 bodies / 685 unique bytes, including 404 outside the index.
Installed **1,146,928 / 5,768,048 = 19.884161852%** of whole EXE.
Ledger contains 11,192 bodies / 1,151,750 full bytes, of which 25,491 are outside the index.
Verified Notify and Update slots, ListView and ComboBoxEx bindings, and full replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [List action collections](decomp/experiments/list-action-collections-20261118/README.md)
added 14 bodies / 985 unique bytes, including 974 outside the index.
Installed **1,146,243 / 5,768,048 = 19.872286084%** of whole EXE.
Ledger contains 11,190 bodies / 1,151,065 full bytes, of which 25,087 are outside the index.
Verified comparison and sorting, VMT, RTTI, callback, constructor, exception handling, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TNT Unicode menu captions](decomp/experiments/unicode-menu-captions-20261118/README.md)
added 3 bodies / 807 unique bytes, including 27 outside the index.
Installed **1,145,258 / 5,768,048 = 19.855209249%** of whole EXE.
Ledger contains 11,176 bodies / 1,150,080 full bytes, of which 24,113 are outside the index.
Proved published WideString accessors, RTL ABI, bindings, and full CFGs.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TNT Unicode action links](decomp/experiments/unicode-action-links-20261118/README.md)
added 20 bodies / 1,198 unique source bytes, including 318 outside the index.
Installed **1,144,451 / 5,768,048 = 19.841218381%** of whole EXE.
Ledger contains 11,173 bodies / 1,149,273 full bytes, of which 24,086 are outside the index.
Verified VMT, RTTI, string ABI, seven calls of each shared helper,
complete finally blocks, and exact replay. Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Controls hints and notifications](decomp/experiments/control-action-hints-20261118/README.md)
added 5 bodies / 333 unique bytes outside the historical index.
Installed **1,143,253 / 5,768,048 = 19.820448790%** of whole EXE.
Ledger contains 11,153 bodies / 1,148,075 full bytes, of which 23,768 are outside the index.
VMT/DMT entries, RTTI and callback, format string, `Application`, full CFGs,
and exact replay verified. Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Button and control action links](decomp/experiments/widget-action-links-20261118/README.md)
added 21 bodies / 883 unique bytes outside the historical index.
Installed **1,142,920 / 5,768,048 = 19.814675606%** of whole EXE.
Ledger contains 11,148 bodies / 1,147,742 full bytes, of which 23,435 are outside the index.
Proved VMT, hierarchy and ABI, full CFGs, relocation, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Menu action links](decomp/experiments/menu-action-links-20261118/README.md)
added 16 bodies / 1,008 unique bytes, including 724 bytes outside the index.
Installed **1,142,037 / 5,768,048 = 19.799367134%** of whole EXE.
Ledger contains 11,127 bodies / 1,146,859 full bytes, of which 22,552 are outside the index.
Proved VMT/DMT, published setter and callback, layout, full CFGs,
relocation, and exact replay. Source edit, behavior, and shared checkpoint are pending.

18 November, local: [Menus and ActnList shortcuts](decomp/experiments/action-shortcuts-20261118/README.md)
added 7 bodies / 997 unique bytes, including 154 bytes outside the historical index.
Installed **1,141,029 / 5,768,048 = 19.781891552%** of whole EXE.
Ledger contains 11,111 bodies / 1,145,851 full bytes, of which 21,828 are outside the index.
Proved binding of 18 `MenuKeyCaps` cells, full CFGs with two finally tails,
ABI, relocation, and exact replay. Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ActnList properties](decomp/experiments/action-properties-20261118/README.md)
added 8 bodies / 499 unique bytes outside the historical index.
Installed **1,140,032 / 5,768,048 = 19.764606675%** of whole EXE.
Ledger contains 11,104 bodies / 1,144,854 full bytes, of which 21,674 are outside the index.
Proved ABI, RTTI/VMT/DMT, full CFGs, relocation, and exact replay.
Source edit, behavior, and shared checkpoint are pending.

18 November, local: [TCustomActionList lifecycle](decomp/experiments/action-list-lifecycle-20261118/README.md)
added 6 bodies / 477 unique bytes outside the historical index.
Installed **1,139,533 / 5,768,048 = 19.755955568%** of whole EXE.
Ledger contains 11,096 bodies / 1,144,355 full bytes, of which 21,175 are outside the index.
Confirmed ABI, VMT/DMT, RTTI setter, callback binding, constructor boundaries,
full CFGs, and exact replay. Source edit, behavior, and shared checkpoint are pending.

18 November, local: [ActnList routing](decomp/experiments/action-routing-20261118/README.md)
added 5 bodies / 324 unique bytes outside the historical index.
Installed **1,139,056 / 5,768,048 = 19.747685872%** of whole EXE.
Ledger contains 11,090 bodies / 1,143,878 full bytes, of which 20,698 are outside the index.
Verified VMT/DMT, callback ABIs, `Forms.Application` binding, full CFGs,
relocation, and exact replay. Source edit, behavior verification, and shared
checkpoint are pending.

18 November, local: [TContainedAction parenting methods](decomp/experiments/contained-action-parenting-20261118/README.md)
added 3 bodies / 72 unique bytes outside the historical index.
Installed **1,138,732 / 5,768,048 = 19.742068721%** of whole EXE.
Ledger contains 11,085 bodies / 1,143,554 full bytes, of which 20,374 are outside the index.
Proved dynamic dispatch tables, range ownership,
layout, full CFGs, and exact replay. Source edit, behavior verification,
and shared checkpoint are pending.

18 November, local: [TContainedAction.ReadState](decomp/experiments/contained-action-streaming-20261118/README.md)
added 1 body / 49 unique bytes from the historical index.
Installed **1,138,660 / 5,768,048 = 19.740820465%** of whole EXE.
Ledger contains 11,082 bodies / 1,143,482 full bytes, of which 1,123,180 are in the index.
Confirmed virtual slot, ABI, parent offset in `TReader`, full CFGs, and
exact replay. Source-edit verification, behavior, and shared checkpoint are pending.

18 November, local: [TActionLink property predicates](decomp/experiments/action-link-20261118/README.md)
added 3 bodies / 57 unique bytes from the historical index.
Installed **1,138,611 / 5,768,048 = 19.739970957%** of whole EXE.
Ledger contains 11,081 bodies / 1,143,433 full bytes, of which 1,123,131 are in the index.
Fresh compilation, MAP, full CFGs, ABI, relocation/replay, and ownership verified.
Source-edit verification, behavior, and shared checkpoint for this batch are pending.

18 November, [recovery cycle speedup](decomp/experiments/recovery-throughput-20261118/README.md).
On one accepted group of 15 methods, the median ordinary guarded run with fresh
compilation and verification dropped from 14.44 to 8.69 s. Manifest preparation,
fetching six cards, and fresh verification inside a single run took
7.83 s instead of 16.93 s. Comparisons were performed separately, three runs
per version. Shared local checkpoint `ca6fdd01` passed 19 test
suites, two fresh proofs, and byte-exact verification of the 5,768,048-byte EXE.
Source-byte gain for this stage is 0. Recovery speed of new
methods from selection to installation was not measured in this comparison.

18 November, local: [connected action-family milestone](decomp/experiments/action-family-20261118/README.md)
adds 15 bodies / 718 unique source bytes across three groups: clients/routing/lifetime.
Installed **1,138,554 / 5,768,048 = 19.738982755%** of whole EXE.
Ledger: **11,078 bodies / 1,143,376 full bytes**, of which 1,123,074 are indexed and 20,302 outside the index.
Fresh Pascal/MAP/full CFGs, ABI/layout, strict replay, and ownership passed.
Source-edit/CPU fixture/engine-runtime pending; original metadata and callback consumers remain.
Shared checkpoint on `fbff0421` passed: 169 tooling tests, two fresh affected proofs,
historical input preservation, and full EXE byte-exact to baseline.
[Results and measurements](decomp/experiments/action-family-20261118/RESULTS.md): 37m57s,
including errors and fixes; causal speedup not established.

18 November, tooling: implemented [fresh carrier observation and finalization preflight](decomp/experiments/batch-finalization-20261118/RESULTS.md).
16 focused tests passed. The TBasicAction pair passed a fresh unchanged proof
after layout observation with a single compilation; no new source credit added.
Read-only finalization audit on `9887e392` passed in 85.84s without building the EXE.
Use full preflight selectively: the ordinary checkpoint already verifies inputs.
Recovery speedup on new batches has not yet been measured.

18 November, tooling: implemented [preparation preflight for small library batches](decomp/experiments/batch-preparation-20261118/README.md).
17 tests and 8 replay trials passed; known path errors, helper pins, and checkpoint
pin contract violations are detected before compilation. Median successful check 0.540s;
no new source credit or proved recovery speedup. Layout evidence from the
carrier and finalization preflight were implemented in the separate stage above.

18 November, local: [TBasicAction event dispatch](decomp/recovered/pascal-action-dispatch/README.md)
adds 2 bodies / 52 full indexed bytes to the main mixed project.
Current installed volume: **1,137,836 / 5,768,048 = 19.726534869%**.
Ledger: 11,063 bodies / 1,142,658 full bytes; 1,122,641 indexed and 20,017 outside the index.
Fresh Pascal/MAP/full CFG, callback ABI/layout, relocation/replay, and ownership
proofs completed. Both methods use existing native entry points;
class metadata and callback-receiver lifetimes remain original boundaries.
Source-edit, CPU fixture, and engine-runtime for this pair are pending; the subsystem is not complete.
Full EXE passed guarded checkpoint on `923d0d5c`: byte-exact match of the entire
image, fresh proof of the pair, and 164 tooling tests. [Results and measurements](decomp/experiments/action-dispatch-results-20261118/README.md).
[Measured batch and selected next optimization](decomp/experiments/action-dispatch-20261117/README.md).

17 November, published ds/TDS and TX64 stage (`6ab2d40a`): installed another
55 bodies / 4,166 full source bytes: [fixups/linker passes](decomp/recovered/pascal-tx64-linker/README.md),
[token consumption/factory](decomp/recovered/pascal-ds-token-consumption/README.md)
[executable-buffer ownership](decomp/recovered/pascal-ds-code-buffer/README.md)
[prepared x86 encoding state](decomp/recovered/pascal-tx64-encoding/README.md)
[stream growth with complete catch tail](decomp/recovered/pascal-ds-stream-growth/README.md)
[nested block frame allocation](decomp/recovered/pascal-tx64-frames/README.md)
[operand normalization](decomp/recovered/pascal-tx64-operands/README.md)
[width/address support](decomp/recovered/pascal-tx64-widths/README.md)
[command-buffer ownership/copy](decomp/recovered/pascal-tx64-command-buffer/README.md)
[mnemonic-name groups](decomp/recovered/pascal-tx64-mnemonics/README.md)
[managed group construction](decomp/recovered/pascal-tx64-mnemonic-lifetime/README.md)
[once-only program markers](decomp/recovered/pascal-tx64-command-markers/README.md)
[watcher construction](decomp/recovered/pascal-ds-watcher-construction/README.md)
[nested block lifetime](decomp/recovered/pascal-ds-block-scope/README.md)
[array construction](decomp/recovered/pascal-ds-array-construction/README.md)
[block declarations](decomp/recovered/pascal-ds-block-declarations/README.md)
[array virtual lifecycle/text](decomp/recovered/pascal-ds-array-support/README.md)
[scope class factory](decomp/recovered/pascal-ds-scope-factories/README.md)
and [class/program construction](decomp/recovered/pascal-ds-class-program-construction/README.md).
Delta: 3,234 indexed bytes and 932 outside-index bytes. This is 4,138 instruction bytes
and 28 compiler-generated inline jump-table data bytes, without double counting
in the full body size; no standalone source-data installations.
Ledger: 11,061 bodies / 1,142,606 full bytes, of which 1,122,589 are indexed and 20,017 outside the index.
Installed source volume grew by 4,166 bytes to 1,137,784 / 5,768,048;
the shared checkpoint result for this tree is recorded in the current local guarded receipt.
The previous checkpoint does not certify modified inputs.
The compiler exploration window now holds 220 bodies / 12,373 full bytes,
of which 11,293 are indexed. Fresh Pascal/MAP/CFG/ABI/relocation/replay proofs,
ownership, and 144 layout checks passed. Source-edit/runtime pending.
The assignment sets work through at least 15:00 Europe/Kyiv; the compiler is not declared complete.

[Compiler and dependency map](decomp/recovered/pascal-ds-class-program-construction/COMPILER_MAP.md)

Next local stage — [Process123](decomp/experiments/validation-process-123/README.md):
optimization of checks and process measurements. It adds no new native bodies or
data bytes; source metrics and pending source-edit/engine-runtime are unchanged.
Publication of this optimization was not requested by the user.

[Home](README.md) · [Stage history](docs/RECOVERY_HISTORY.md) · [Direction](DEVELOPMENT_DIRECTION.md)

Status as of **16 November 2026**: completed the shared Terra checkpoint and
[full physical EXE accounting](decomp/experiments/native-index-audit-20261116/README.md).
The primary metric now covers the entire file. Recovery toward the previous 50% target
is stopped; the next scope is chosen from the inventory, including index gaps.
Under the current separate assignment, 26 prerequisite bodies for script diagnostics were added locally.
A separate local XGroup batch added 34 exact bodies / 1,607 indexed bytes
across seven layers of the main build; the shared full EXE checkpoint of source HEAD
`8e5f7c60` passed.
The shared static checkpoint of four local batches passed: fresh proofs,
historical input preservation, ledger, and full byte-exact EXE. Runtime was not launched.
Historical audit reports are preserved; current counters below come from the manifest/ledger.
A new local batch added another 29 bodies / 2,139 unique indexed bytes:
22 geometry methods, 2 network methods, and 5 SynEdit methods. Outside the old index,
another 24 cleanup bytes were proved. Sources are installed in the main mixed project;
the shared checkpoint of HEAD `943ce2f3` passed with a byte-exact whole EXE match;
source-edit and runtime for this batch are pending.

## End Goal: Building Without Fragments of the Original EXE

The finished project builds from maintainable sources and explicitly described
dependencies, without copying code, tables, metadata, or other fragments of the
original `cossacks.exe`. At runtime, recovered modules must not fall back to the
saved original image or its fixed addresses for missing implementations. Code and
necessary data are generated by the build from source descriptions; copying original
bytes into an array or another container does not satisfy the goal.

**100% coverage of the current index and standalone building are different milestones.**
Currently the second milestone has not been reached: the main build remains mixed.
Final confirmation is a reproducible build without the original image or fragments
extracted from it as build/runtime inputs, plus behavior verification and supported
edits. The original may be kept separately as a comparison reference.
Documented system/third-party libraries and game assets are accounted for
separately; the goal does not require rewriting the OS or replacing game data.

We eliminate binary dependencies as we recover connected subsystems,
when it fits the assigned scope and is confirmed by checks.
For each scope in the module guide we note: which dependencies on the original
were removed, which remain, why they were deferred, and what next step closes them.
Already-recovered implementations are connected through explicit interfaces and symbols.
Known dependencies are not automatically deferred until 100% coverage.
Removing them increases module independence without giving duplicate credit for
already-accepted bytes. Overall completeness of the dependency list is not yet proved.

### Inline Assembler (BASM) — Rule Effective 28 November 2026

Project owner decision of 28 November 2026: Delphi inline assembler procedures
(`asm` blocks in Pascal units, BASM) count as maintainable source code on par with
Pascal. The conditions are the same as for Pascal: `dcc32` compiles the unit, the body
passes the strict prover (MAP, full CFG, ABI, relocations, replay, interval ownership),
and it is installed into the main build via the verified path.
The BASM source is either stock library source (`asm` branches of Delphi 7 RTL/VCL
from `decomp/reference/delphi7`, FastMM/FastCode/GLScene sources) or a
hand-written, maintainable unit.

Still excluded from credit: mechanical NASM translation of original instructions
(`decomp/recovered/asm`, "translated native instructions"), library DCUs,
stubs and identities, copying bytes into containers, and double counting. The primary
metric includes BASM, while showing it on a separate line ("Pascal X + BASM Y")
so progress without assembler remains visible.

### Planned After 100%: Source Naturalness Audit

Owner decision of 7 December 2026: after reaching 100% coverage, walk through all
accepted sources and audit them for naturalness (checking for codegen levers,
empty or dead constructs, dummy fields and methods accepted prior to the 29 November
rule), and identify bodies whose shape is explained by compiler bugs such as stale
BASM state (`0x7059A8`/`0x7059F0`) or compilation order (`008A1C88`). For each such
body, record the mechanism and condition in the observation bank and, where possible,
replace the lever with a natural form.

### First Step on Binary Data — 10 November 2026

The new [full build path](decomp/recovered/SOURCE_DATA.md) generates the shared
`EPSILON2` from genuine Pascal instead of four original opaque bytes. Both address
and shared cell are preserved; other binary dependencies remain. Verification includes
a poisoned binary input, exact baseline, editing the value in the full EXE, and
executing the real ray/plane function on owned data. This is an independence
improvement with **0 new bodies / 0 indexed bytes**; in the new whole-file metric
it counts as four source-data bytes.
The legacy mixed command remains available with its previous behavior.

## Source Coverage of the Whole EXE

**1,117,745 / 5,768,048 = 19.378219460%** at the published checkpoint — unique physical bytes
generated by installed accepted Pascal and source data descriptions via
`tools/recovery_data.py`. This consists of 10,620 bodies / 1,117,741 code bytes and 4 bytes of `EPSILON2`.
Coverage counts code outside the old index on the same basis as inside it.
It does not establish module independence or gameplay behavior readiness.

Sum at the published checkpoint: 1,117,745 source bytes and 4,650,303 other bytes.
Local full physical audit after the seven XGroup layers: **1,131,455 / 5,768,048
= 19.615908189%** source bytes and **4,636,593** remaining bytes; the shared exact
EXE checkpoint of source HEAD `8e5f7c60` passed. The report is stored locally in
`.local/xgroup-physical-20261116-tail/summary.json`.
After the new batch, installed source covers **1,133,618 / 5,768,048 =
19.653407877%** of physical bytes; **4,634,430** bytes remain. The 2,163-byte
gain consists of 2,139 indexed and 24 full cleanup bytes. Shared checkpoint of
HEAD `943ce2f3` passed; the previous one applies to the earlier tree.
Below is the preserved detailed audit breakdown for upstream `b61c80fa`;
it is not presented as a fresh audit of the merged local HEAD.

| Byte origin in audit `b61c80fa` | File bytes |
| --- | ---: |
| Accepted installed Pascal | 1,076,970 |
| Data from Pascal source description | 4 |
| Translated native ASM instructions | 1,923,561 |
| Verbatim preserved fallback instructions | 10,852 |
| Library DCUs without source credit | 4,115 |
| Retained original fragments, including data and metadata | 2,752,546 |
| **Whole file, no gaps or overlaps** | **5,768,048** |

The legacy mixed command preserves the four `EPSILON2` bytes from the original; its source
volume at the published checkpoint is 1,117,741 bytes. Neither ASM, nor DCUs, nor copying bytes into a container increases
the primary metric. The ledger additionally holds **80 experimental bodies / 4,826
bytes** not installed in the main build: they are available, but excluded from the numerator.
The merged local ledger accepts 11,006 bodies / 1,138,440 full Pascal bytes, including 19,085 bytes outside
the old index. This is a proof registry, not a second progress percentage.

[The physical map](decomp/experiments/native-index-audit-20261116/physical/README.md)
contains 75,715 non-overlapping intervals with file offset, VA, section, build
method, and owner. Separately accounted are 37,021 BSS/TLS bytes existing only in
memory. The purpose of all bytes is not yet established: 1,391,542 bytes of executable
sections remain unrecognized by the base classifier; string and subsystem
hints do not count as proved ownership.
A subsequent targeted pass clarified 22,762 of those bytes via native references:
API names and function starts. In the current supplemental breakdown,
1,368,780 unknown bytes remain; these findings give no Pascal source credit.

[The entry and boundary audit](decomp/experiments/native-index-audit-20261116/README.md)
found 4,943 distinct outside-index candidate addresses. Native CFGs were investigated
for 1,990: 27 owner proposals / 1,221 bytes, 1,122 tentative candidates / 158,994
bytes, and 841 deferred addresses. [The follow-up pass](decomp/experiments/native-index-completion-20261116/README.md)
analyzed the remaining 2,953 entries, adding one proposal and 17 tentative candidates.
In total, all 4,943 known candidates underwent bounded analysis: 28 proposals,
1,139 tentative, and 3,776 deferred. No new installed owners or source bytes were
added; unknown entries and boundaries remain, and index completeness is not proved.
Based on the audit, [working index v2](decomp/experiments/native-index-expansion-20261116/README.md)
and the command `python tools/recovery.py catalog` were introduced. They include proved outside-index
intervals and candidates with explicit statuses; tentative boundaries are not presented as ownership.
The historical index for prior proofs is unchanged. This stage adds no new source
bytes, and the primary metric stays unchanged. `catalog --regions` displays
a separate breakdown of previously unknown regions; structural hypotheses are separated from
observed data and do not count as recovered sources.

The old incomplete index remains a versioned input to historical proofs,
but no longer serves as the denominator for current progress. All headers, padding,
resources, imports/exports, relocations, code, data, and unknown remainders are included
in the new denominator. Historical reports are preserved without rewriting.

## Unique Bytes in the Historical Index

Current [accepted ledger](recovery/accepted.json) for the local working HEAD:

| Layer | Unique bodies | Bytes inside index | Share of old index |
| --- | ---: | ---: | ---: |
| Pascal in main build | 10,998 | 1,118,248 | 37.309033790% |
| Additional Pascal in verified experiments | 80 | 4,826 | 0.161013833% |
| **Total unique Pascal** | **11,078** | **1,123,074** | **37.470047624%** |
| Pinned old index | 22,368 | 2,997,258 | 100% |

An additional **20,302 outside-index bytes** are proved; total volume of accepted
Pascal intervals is **1,143,376 bytes**. This is a historical axis for comparing
batches; its denominator does not describe the entire EXE. The historical physical audit above
is preserved at the upstream checkpoint; the current installed volume is 1,138,554 bytes
of the whole EXE, including 4 bytes of source-data `EPSILON2` and 28 inline table bytes inside functions.

## Module Readiness

Stages apply only to the declared scope, with no aggregate "convenience percentage."
Complete APIs, ownership, supported edits, and limitations live in the module guides.

| Area | Achieved | Still Required |
| --- | --- | --- |
| Action family: clients/routing/lifetime | 15 new bodies / 718 bytes; together with dispatch 17 / 770. Fresh source/CFG/ABI/ownership, three main-build layers | Shared checkpoint passed; source-edit/runtime pending, metadata and callback consumers remain |
| [DS class/program constructors](decomp/recovered/pascal-ds-class-program-construction/README.md) | 2 full bodies / 183 indexed instruction bytes on first probe; class 108 / program 128, ClassKind byte 96, ParentProgram 108, flag 6 => clear 7, unchanged constructor/full CFG/ABI/replay, ten layouts and eight refusals | Original VMT/metadata/RTL and virtual default constructors remain; scope class caller now reaches source ctor; shared checkpoint and source-edit/runtime pending |
| [DS scope class factory](decomp/recovered/pascal-ds-scope-factories/README.md) | 1 full body / 85 indexed instruction bytes on first probe; native class 108 / scope 104, actual Byte/Flags ABI, full CFG/replay, eight layouts and six refusals | Constructor 51D888 separately in source; default initialization/metadata remain; context argument unused, inheritance not inferred; constant 161 / program 122 deferred, shared checkpoint and source-edit/runtime pending |
| [DS array virtual support](decomp/recovered/pascal-ds-array-support/README.md) | 3 full bodies / 295 outside-index instruction bytes; original VMT roots, full constructor/managed/ordinary CFG, strict Integer overload identity, nine layouts and nine refusals | Original metadata/RTL/element virtuals and 59 display-literal bytes retained (0 data credit); CreateArray Prepare call now source; shared checkpoint and source-edit/runtime pending |
| [DS block array/variable declarations](decomp/recovered/pascal-ds-block-declarations/README.md) | 2 full bodies / 330 outside-index instruction bytes; independent VMT roots and full managed/copy CFG, source name/type/constructor APIs, twelve typed layouts, exact readonly mask bindings and nine refusals | Original metadata/RTL/masks, other declaration kinds and parser remain; shared checkpoint and source-edit/runtime pending |
| [DS array construction](decomp/recovered/pascal-ds-array-construction/README.md) | 1 full Pascal body / 204 instruction bytes: 163 indexed and 41 outside-index managed-finally/constructor-tail bytes; original class 64, source naming/base ctor, strict scoped grammar with unchanged shared CFG/FS checks, nine layouts and eight refusals | Original metadata/RTL remain; virtual Prepare separately recovered and declaration consumer binding now source; shared checkpoint and source-edit/runtime pending |
| [DS nested block lifetime](decomp/recovered/pascal-ds-block-scope/README.md) | 6 full bodies / 341 instruction bytes: 204 indexed, 137 outside index; original 104/36-byte class factories, inherited base/list APIs, full CFG/runtime ABI/replay, eight layouts and seven refusals | Original VMT/metadata/RTL, readonly flags cell and declaration builders remain; frame allocator ChildAt now source; shared checkpoint and source-edit/runtime pending |
| [DS watcher construction](decomp/recovered/pascal-ds-watcher-construction/README.md) | 1 constructor / 59 indexed bytes on first probe; original 20-byte class, Frame 4 / Block 8 / Line 12 / Column 16, RET 12, plain-EBP constructor/full CFG/runtime ABI/replay, six typed layouts and seven refusals | Original VMT/runtime/destructor, debug bridge and callback lifetime remain; shared checkpoint and source-edit/runtime pending |
| [TX64 entry-state/program marker](decomp/recovered/pascal-tx64-command-markers/README.md) | 2 bodies / 105 indexed bytes on first probe: byte 34 claim-once and kind 2 command; full CFG/ABI/replay, five layout queries, kind-owner extents and six refusals | Debug emitter 405 deferred; initial/reset state, native selector/relocation and full mapping remain; bridge 179 is ABI evidence only; shared checkpoint and source-edit/runtime pending |
| [TX64 managed group constructor](decomp/recovered/pascal-tx64-mnemonic-lifetime/README.md) | 1 constructor / 73 indexed bytes on first probe; strict constructor envelope/full CFG/replay, original class factories, 391 runtime identity bytes without credit, four typed-layout queries and seven refusals | Native allocation/metadata, child TDSList ctor, refcount/list/destruction; shared checkpoint and source-edit/runtime pending |
| [TX64 mnemonic-name groups](decomp/recovered/pascal-tx64-mnemonics/README.md) | 2 full Pascal bodies / 117 indexed bytes: reverse SameText name lookup and get/create group; class/managed-name/constructor bindings, twelve layout queries and six refusals | Overload resolver 125 bytes deferred; constructor recovered separately, native destructor/collections/definition parser/tables; shared checkpoint and source-edit/runtime pending |
| [TX64 command buffer](decomp/recovered/pascal-tx64-command-buffer/README.md) | 6 full Pascal bodies / 318 indexed bytes: grow/clear/append-range/insert/validated append/Put; unmanaged 57-byte command, ten layout queries, full copy CFG/RTTI/ABI/replay and seven targeted refusals | Native construction/destruction, RTL allocator/Move, retained array RTTI and mnemonic library; shared checkpoint and source-edit/runtime pending |
| [TX64 width/address support](decomp/recovered/pascal-tx64-widths/README.md) | 4 bodies / 220 full bytes: 192 indexed instructions and 28 compiler-generated inline table bytes outside the index; unchanged strict dense-case ownership/replay; seven layout queries | Encoder/relocator consumers still partially native, retained runtime/metadata; shared checkpoint and source-edit/runtime pending |
| [TX64 nested frames](decomp/recovered/pascal-tx64-frames/README.md) | 1 nested Pascal body / 138 indexed bytes; four-byte aligned negative offsets, full static-link ABI/CFG/replay and five refusals | Outer 316-byte pass not proved, block lookup/virtual services and lifetime native; shared checkpoint and source-edit/runtime pending |
| [TX64 operand normalization](decomp/recovered/pascal-tx64-operands/README.md) | 1 full body / 74 indexed bytes; 25-byte operand, nine layout queries, full ownership/ABI/replay and five refusals | Full selector not proved, mnemonic/command ownership remain; shared checkpoint and source-edit/runtime pending |
| [TX64 stream Grow](decomp/recovered/pascal-ds-stream-growth/README.md) | Full Pascal body / 70 bytes: 60 indexed and 10 outside-index catch-tail bytes; unchanged strict SEH/runtime-resume profile, fresh source/MAP/CFG/replay and six targeted refusals | Native stream construction/destruction, memory manager and metadata; original Position guard/swallowed exception flow preserved; shared checkpoint and source-edit/runtime pending |
| [TX64 prepared-state output](decomp/recovered/pascal-tx64-encoding/README.md) | 5 new Pascal bodies / 785 indexed bytes; full 653-byte EmitState, reset and three clearers; 16 layout checks, strict proofs, exact readonly-cell admission | ModRM/SIB packing kernels, opcode selection/tables, resolver/relocator, stream lifetime and metadata; shared checkpoint and source-edit/runtime pending |
| [ds executable buffers](decomp/recovered/pascal-ds-code-buffer/README.md) | 4 new Pascal bodies / 152 indexed and 91 outside-index bytes in main build; cache/protection, release, resize and shared VMT+54 setter; fresh proofs, ownership and Win32 import identities | Native memory manager, error cell, metadata, stream exception handling; shared EXE checkpoint and source-edit/runtime pending; original uninitialized empty-install flow preserved |
| [ds token consumption](decomp/recovered/pascal-ds-token-consumption/README.md) | 4 new Pascal bodies / 122 indexed code bytes in main build; kind/text matching, consume and factory with native TDSToken; fresh strict proofs and separate SameText identity without ASM credit | Scanner/trivia, keyword tables, native constructors/destructors/metadata; shared EXE checkpoint and source-edit/runtime pending |
| [TX64 linker passes](decomp/recovered/pascal-tx64-linker/README.md) | 8 new Pascal bodies / 404 indexed bytes in main build; 16-byte fixup recording, reverse program passes and virtual prepare/reset consumers; fresh strict proofs and 12 layout checks | Shared EXE checkpoint, source-edit/runtime pending; resolver/relocator, full operand selection, per-program translation/outer frame pass, metadata and native stream lifetime remain |
| [Geometry, networking, and SynEdit](decomp/experiments/synedit-wordwrap-more-20261117/README.md) | 29 new Pascal bodies / 2,139 indexed and 24 outside-index bytes in main build; fresh Pascal/MAP/CFG/ABI/relocation/replay proofs, ownership, ledger and full byte-exact EXE checkpoint | Source-edit/runtime pending. Geometry retains native helpers, networking retains socket/lifetime, SynEdit retains wrap helpers, VMT/storage and VCL |
| [XGroup: state, members, and collection](decomp/recovered/pascal-xgroup-20261116/XGROUP.md) | 34 new Pascal bodies / 1,607 indexed bytes across seven layers; fresh Pascal/MAP/CFG/ABI/relocation/replay proofs, interval ownership, ledger and full byte-exact EXE | Source-edit and behavior pending; native VMT, data, history, geometry, path and lifetime remain; per-layer boundaries in the seven layer guides |
| [Game record synchronization](decomp/recovered/pascal-game-record-sync-20261116/README.md) | 8 new Pascal bodies / 499 indexed bytes; variable, state and context selection by handle wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native variable/state lookup, validators, record manager and lifetime; source-edit, behavior and full EXE pending |
| [Public LAN server clients](decomp/recovered/pascal-game-lan-client-20261116/README.md) | 13 new Pascal bodies / 390 indexed bytes; client lookup by ID/nickname and statistics ID wrappers wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native readiness, client list, by-index getters and network lifetime; source-edit, behavior and full EXE pending |
| [Game sound unloading and queries](decomp/recovered/pascal-game-sound-unload-20261116/README.md) | 5 new Pascal bodies / 591 indexed bytes; source preloading, source and library unloading, ambient stream queries and unloading wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native sound engine, lookup and lifetime; source-edit, behavior and full EXE pending |
| [Game sound source properties](decomp/recovered/pascal-game-sound-properties-20261116/README.md) | 33 new Pascal bodies / 913 indexed bytes; handle/source getters/setters wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native sound engine methods, manager/lifetime; source-edit and behavior pending |
| [Game ambient sound script API](decomp/recovered/pascal-game-ambient-sound-20261116/README.md) | 23 new Pascal bodies / 531 indexed bytes; live thread properties wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native sound manager/methods and lifetime; source-edit and behavior pending |
| [Game state machine services](decomp/recovered/pascal-state-machine-services-20261116/README.md) | 12 new Pascal bodies / 687 indexed bytes; files, parser/stack variables, arguments and checksums wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native runtime, parser, lists and managed lifetime; source-edit and behavior pending |
| [Game state machine handles](decomp/recovered/pascal-state-machine-handles-20261116/README.md) | 8 new Pascal bodies / 307 indexed bytes; clear, arguments and execution wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native runtime, validator, machine/list methods; source-edit and behavior pending |
| [Game collision flag](decomp/recovered/pascal-game-object-handles-20261116/README.md) | 2 new Pascal bodies / 127 indexed bytes; sources wired into main build, fresh Pascal/MAP/CFG/ABI/replay proof | Native runtime, handle validator, class VMT and child methods; source-edit and behavior pending |
| [Camera](decomp/recovered/camera-script-guide-20261116/README.md) | Pascal layers, directions and 58 new script callbacks for parameters, geometry, control and tracks in shared build, edit CLI, type contract; bounded baseline/cubic A/B on map with natural timer | Active bounds, normal input after stop, remaining wheel delta, other modes and rendering |
| [RTL: streams, strings, and serialization — without VCL](decomp/experiments/rtl-core-20261116/README.md) | 117 Pascal bodies / 10,151 indexed bytes and 472 outside-index bytes; existing Classes/SysUtils/TypInfo sources, new retention carrier, fresh MAP/CFG/ABI/relocation/replay and ownership | Local only. VCL sources and installed layers unchanged; shared EXE byte-exact checkpoint passed; source-edit and runtime pending; native data/VMT/lifetime remain |
| [Controls/ComCtrls — local continuation](decomp/experiments/vcl-controls-20261116/README.md) | 164 full Pascal bodies / 17,517 indexed bytes and 48 outside-index bytes; fresh compilation, full MAP/CFG/ABI/relocation/replay and ownership | Unpublished per user instruction. Shared EXE byte-exact checkpoint passed; source-edit demonstration and window/runtime pending; native data/VMT/lifetime remain |
| [Grids/Mask — local batch](decomp/experiments/vcl-grid-mask-20261116/README.md) | 71 full Pascal bodies / 10,701 indexed bytes and 213 outside-index bytes; fresh compilation, full MAP/CFG/ABI/relocation/replay, ownership and local integration preflight | Unpublished per user instruction. Shared EXE byte-exact checkpoint passed; source-edit demonstration and window/runtime pending; native data/VMT/lifetime remain |
| [Delphi RTL: streaming, strings, properties](decomp/experiments/rtl-streaming-20261116/README.md) | 66 new Pascal bodies / 5,061 indexed bytes and 77 separately owned `finally` bytes; Classes/SysUtils/TypInfo sources wired into main build; fresh Pascal/MAP/CFG/replay proof | Native VMT/RTTI/globals, stream buffers, OS boundaries and lifetime; source-edit and runtime pending |
| [Editor and Unicode UI — new batch](decomp/recovered/pascal-ui-synedit-20261116c/README.md) | Another 77 full Pascal bodies / 10,086 indexed bytes and 552 outside-index bytes; full MAP/CFG/ABI/replay/ownership and 42 focused mutation checks; separate SynEdit copy with two native-exact GetSelText expressions; shared checkpoint | Native data, VMT/RTTI, lifetime and dependencies remain; source-edit demonstration, clipboard/window/game runtime pending |
| [Unicode UI — continuation](decomp/experiments/unicode-ui-20261116b/README.md) | Another 48 full Pascal bodies / 5,435 indexed bytes and 927 outside-index bytes; MAP/CFG/ABI/replay/ownership, all paths of retained WStrCat ABI and 10 mutation checks; shared checkpoint | Native globals, VMT/RTTI, runtime and OS boundaries preserved; source-edit and window/game runtime pending |
| [Unicode UI — 16 November](decomp/experiments/unicode-ui-20261116/README.md) | 76 full source bodies / 5,192 indexed bytes in main build; Pascal/MAP/full CFG/ABI/replay and 260 separately accounted outside-index bytes; shared fast-checkpoint | Native owning-list initialization, VMT/RTTI and other GUI/RTL boundaries; source-edit, owned lifetime, real window messages and gameplay scenarios pending |
| [Windows sockets and Indy](decomp/experiments/network-sockets-20261115/README.md) | 50 new full bodies / 5,114 indexed bytes, 107 outside-index cleanup bytes; source APIs and two main-build layers; fresh Pascal/MAP/CFG/ABI/replay/ownership proofs | Full image verified by shared checkpoint before publication. Source-edit, loopback/UDP runtime and owning initialization remain pending; native data/VMT/OS boundaries preserved |
| [Camera](decomp/recovered/CAMERA.md) | Pascal layers in shared build, edit CLI, type contract; bounded baseline/cubic A/B on map with natural timer | Active bounds, normal input after stop, other modes and rendering |
| [Saves and maps](decomp/recovered/pascal-save-closure/README.md) | Recovered connected serializers, loaders and parts of the object graph; proofs and full-EXE edits | Residual child/native calls, real files, lifetime and natural save/load/replay |
| [Terrain](decomp/recovered/pascal-terrain-mesh/README.md) | Grid and mesh recovery code integrated; source edits and CPU fixtures | Remaining dependencies and natural loading/rendering |
| [Terrain preparation and geometry, stage 96](decomp/recovered/pascal-terrain-preparation-96/README.md) | 11 bodies / 2,801 indexed bytes: height layers, border triangle, normal, pattern height, context and callback setters; exact full EXE and notification edit from Pascal | Central triangulation, CanJoin, library setter, renderer, native owning lifetime and real frames remain open |
| [Sector geometry buffers, stage 94](decomp/recovered/pascal-sector-geometry-94/README.md) | 9 bodies / 1,064 indexed bytes: constructors and vertex/face preparation, exact full EXE and array reserve edit | Main 5,400-byte renderer, native owning data/VMT, real allocations/destruction and OpenGL not closed |
| [Terrain sector cache, stage 93](decomp/recovered/pascal-heightfield-cache-93/README.md) | 3 bodies / 784 indexed bytes; full byte-exact EXE, sentinel edit and CPU harness | Native owning types, allocation/deletion of non-empty cache and rendering not yet behavior-verified |
| [Terrain: queries and brushes, stage 92](decomp/recovered/pascal-terrain-queries-92/README.md) | 25 bodies / 4,569 indexed bytes: heights, coordinates, slopes and brush core; full byte-exact EXE, source edit and 4 real bodies in CPU harness | Native ownership, scene/rendering, remaining algorithms and natural gameplay scenarios |
| [Script values](decomp/recovered/pascal-script-values/README.md) | 816 bodies of selected stage, API and native services; edits in full EXE | VM/compiler, owning types and natural gameplay scenarios |
| [Group contacts](decomp/recovered/pascal-group-contacts-73/README.md), [geometry](decomp/recovered/pascal-contact-geometry-75/README.md) | Reading/creating selected contacts, distance; checks of selected functions from full image with real scalar geometry | Full XGroup updater, natural execution and lifetime |
| [Asset libraries, stage 83](decomp/recovered/pascal-asset-libraries-83/README.md) | 44 bodies / 3,559 indexed bytes: tiles, corner descriptors, XML distribution profile, animation-name setters, cliff assignment/mesh/materials/cleanup; exact full baseline, two source edits and three CPU fixtures | Constructors, full library loaders, owning types, native lifetime and natural loading/rendering; borrowed views do not become standalone objects |
| [Water resources, stage 84](decomp/recovered/pascal-water-resources-84/README.md) | 13 bodies / 2,419 indexed bytes: lookup/clear, uniform names/defaults, material caches, runtime parameter forwarding and conditional uniform submission; full-EXE source edit and owned CPU fixture | Full XML loader, native GL/custom/shadow/lifetime and natural rendering; parameter schemas reused, views remain borrowed |
| [SynEdit](decomp/recovered/pascal-synedit78/README.md) | 169 selected bodies; tab policy edit across two full EXEs and pure helper checks | Interactive editor, native object creation/destruction and exceptions |
| [Native tools](decomp/recovered/pascal-native-tools78/README.md) | Key table and selected manager readers, 3 bodies; full-EXE edit | Native manager lookup/ownership and natural execution |
| [Script state API, stage 80](decomp/recovered/pascal-script-state-80/README.md) | 502 full bodies / 50,560 indexed bytes; object, group, player/GUI APIs in shared build; full EXE and editing 12 callbacks in CPU fixtures | Native VM/GUI, owning lifetime and natural game frames |
| [Map/track/terrain, stage 81](decomp/recovered/pascal-script-map-81/README.md) | 308 full bodies / 50,112 indexed bytes; map, path graph, terrain, water, AI regions; full EXE and editing 12 bodies in CPU fixtures | Remaining native services/data/VMT, owning lifetime, natural gameplay and rendering |
| [Texture users, stage 86](decomp/recovered/pascal-texture-users-86/README.md) | Two full adapters / 18 indexed bytes; source/MAP/CFG, 12 refusals, 46 layout/RTL checks; real caller and adapters in full EXE | Native texture/list lifetime, owner notifications and natural gameplay; borrowed view and fixed-slot limitations |
| [Asset resources, stage 88](decomp/recovered/pascal-assets-88/README.md) | 190 full bodies / 25,539 indexed bytes; DXT, DDS buffers, animation, bitmap/octree, definition readers, particle/shader bindings, resource sharing and movement; source/MAP/CFG/ABI, full EXE and DXT edit with CPU fixtures | Native ownership/factories, GL/IO, other asset readers and natural game frames; module remains mixed |
| [Shader/mipmap control, stage 90](decomp/recovered/pascal-texture-controls-90/README.md) | 14 methods / 566 indexed bytes; full Pascal/MAP/CFG/replay, 65 negative controls, 18 ABI checks; full EXE and MaxLOD edit with two CPU runs of 685,526 checks each | Native context/GL/observer/callback services, constructors, ownership, exception unwinding and natural frames remain outside the stage |
| [GUI scrollbar position](decomp/recovered/pascal-gui-scroll-position/README.md), [source-owned zero](decomp/recovered/pascal-gui-scroll-data/README.md) | Two full scalar bodies / 256 indexed bytes; getter/setter, both axes and clamping; source/MAP/CFG/ABI, full EXE and axis-selection edit with owned CPU fixtures. New path generates four bytes of comparison zero from Pascal before ASM/replay; coverage gain 0 | Native GUI lookup/lifetime/events and natural rendering; borrowed prefix is not an owning type. On current host graphics preflight: GDI Generic/OpenGL 1.1 without shader/framebuffer API; real input/rendering not yet verified |
| [GUI cursor policy and update](decomp/recovered/pascal-gui-cursor-scalars/README.md) | Eight full bodies / 402 indexed bytes; scalar API, catalog lookup, attachment and Refresh; Pascal/MAP/CFG/replay, full baseline and single branch-byte edit; 102 scalar and 76 linked source CPU calls per policy | Native host/material/visibility services, VMT/data, owning lifetime and rendering; real game and functions from mapped EXE were not executed by this harness |
| [Fast exact pass](decomp/recovered/FAST_RECOVERY_20261115.md) | Closed at the 34.102603113% checkpoint: all ready batches connected, new Pascal/MAP/CFG/replay proofs preserved | Before publication — input preservation and one current full EXE. Existing proofs and historical suites are not re-executed; runtime/edit stages remain pending. Native data/VMT/lifetime remain open |
| [Scripting, grid, and spatial services, stage 91](decomp/recovered/pascal-script-services-91/README.md) | 487 full bodies / 50,081 indexed bytes; Pascal/MAP/CFG/replay, 2,346 negative controls, 1,581 D7 ABI checks; exact full baseline, source edit and 436,915 CPU checks per two full EXEs | Residual native math/list/VM/GUI/GL/data/VMT boundaries, owning lifetime, callbacks and natural frames; selected CPU fixtures do not close subsystems completely |
| [Script diagnostics](decomp/recovered/pascal-script-diagnostics/README.md) | 26 full Pascal bodies / 1,581 indexed bytes and 88 outside-index bytes; source/token locations, interface registration, filename markers, symbol/code offsets, error formatting and linker finalization; fresh strict proofs, 42 layout checks. Shared EXE byte-exact checkpoint passed | Full inverse PC -> function -> file/line, exception stack, hook emitters/bridges and loader/compiler remain native. Source-edit/runtime pending; game and fixtures not launched per assignment |

Model import, navigation, OSW, lists, resources, and other accepted scopes
are listed with links in [the recovery history](docs/RECOVERY_HISTORY.md).
CPU fixtures, executing isolated functions from the image, and the real game are
distinct levels of proof; they must not be substituted for one another.

TX64 limited CPU readiness (17 November): 1,084 checks passed for six accepted
width/record-clear bodies. Source-edit, remaining CPU, and engine runtime stages
remain pending. See `decomp/experiments/tx64-cpu-fixture-20261117/result.json`.

## How to Update Progress

- After accepting code, update the ledger, full physical accounting, this summary,
  and the short figure in README. Compute the union of installed source intervals
  across the entire EXE; track experimental bodies separately until installed.
- Add a new stage entry to the log; keep details in the module documentation
  and experiment. Do not rewrite old frozen reports.
- Do not copy command histories, addresses, candidate lists, per-test results,
  or local paths into README. The main page stays concise.
- Completing a subsystem requires clear APIs/types/ownership and a reproducible
  "source edit -> full EXE -> verified behavior" chain.
- Separately record eliminated and remaining dependencies on the original EXE;
  accepted coverage growth does not imply module independence.
