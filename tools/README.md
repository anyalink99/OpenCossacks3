# `tools/` Directory Index

This directory contains the active **Act 2** build, test, and runtime-staging tools for the standalone *Cossacks 3* engine (`src/`), alongside the **Act 1** reference build/verification entry points and the frozen historical Act 1 decompilation archive.

For full build setup, compiler prerequisites, and isolated runtime testing instructions, see [`docs/BUILDING.md`](../docs/BUILDING.md), [`README.md`](../README.md), [`PROGRESS.md`](../PROGRESS.md), and [`AGENTS.md`](../AGENTS.md).

---

## 1. Act 2 Active Tools

These are the primary everyday scripts for developing, compiling, verifying, and staging the Act 2 standalone Win32 and native Win64 (`x86_64-win64`) engine:

| Script | Role | Quick Usage |
| --- | --- | --- |
| [`build_standalone.py`](build_standalone.py) | 1-click **Win32** standalone builder (`src/engine.dpr` via pinned Delphi 7.1 `DCC32.EXE`, ~7 s) with 11 automated PE integrity checks against `decomp/game-g/cossacks.exe`. | `python tools/build_standalone.py --verify-pe` |
| [`build_win64.py`](build_win64.py) | Self-contained **Win64** (`x86_64-win64`) build wrapper around local FPC 3.2.2 + Lazarus 3.8 LCL (`.local/fpc64`), writing all artifacts and JSON diagnostics under `.local/build_win64/`. | `python tools/build_win64.py --clean` |
| [`test_engine_suite.py`](test_engine_suite.py) | Zero-dependency Act 2 test & regression runner covering Win64 inline-`asm`/`.RES` hygiene (`--static`), Win32 standalone PE checks (`--win32`), Win64 unit/engine milestones (`--win64`), and dual-compiler `src/engine_ext/*.pas` checks (`--ext`). | `python tools/test_engine_suite.py --all` |
| [`fetch_win64_runtime_dlls.py`](fetch_win64_runtime_dlls.py) | Pure-Python stager and PE32+ verifier for open-source AMD64 audio runtime DLLs (`OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, `vorbisfile.dll`), including SHA-256 validation, export/import checks, and 32-bit DLL conflict detection. | `python tools/fetch_win64_runtime_dlls.py --out-dir .local/runtime_win64` |
| [`inspect_mods.py`](inspect_mods.py) | Strictly read-only mod & cross-mod VFS/`OSWPak` conflict matrix CLI supporting modern `mod.ini`, legacy Steam Workshop manifests, and JSON reports. | `python tools/inspect_mods.py --check-conflicts` |
| [`run_win64_sandbox.py`](run_win64_sandbox.py) | Safe zero-copy NTFS-junction sandbox launcher & smoke tester for running `cossacks64.exe` against owned retail assets without touching Steam or `Documents`. | `python tools/run_win64_sandbox.py --smoke 4` |
| [`bench_engine.py`](bench_engine.py) | Automated dual-toolchain (`-O3` Win64 vs `-$O+` Win32) performance benchmark suite covering all 22 `src/engine_ext/` modules. | `python tools/bench_engine.py --win64 --quick` |
| [`configure_engine.py`](configure_engine.py) | Lossless `cossacks.ini` preset configurator CLI (`potato`, `balanced`, `ultra`, `esports`, `replay`, `c3ai`) with `--diff` and `--set`. | `python tools/configure_engine.py --preset balanced` |

---

## 2. Act 1 Reference Verification & Build

Act 1 (`100.000%` DRM-free `cossacks.exe`, `5,621,248 / 5,621,248` bytes) is **complete and frozen**. These top-level scripts remain supported for inspecting or rebuilding the historical byte-exact reference:

| Script | Role | Quick Usage |
| --- | --- | --- |
| [`build_cossacks.py`](build_cossacks.py) | Rebuilds the full byte-exact Act 1 mixed executable (regenerating stock Delphi `DATA` chunks before linking; uses [`build_cossacks_transport.py`](build_cossacks_transport.py) for NTFS short paths). | `python tools/build_cossacks.py` |
| [`project_manifest.py`](project_manifest.py) | Lossless, SHA-256-checked storage tool for packing and materializing the sharded Act 1 manifest (`decomp/recovered/project-manifest.json`, `layers/`, `data-layers/`). | `python tools/project_manifest.py --help` |
| [`recovery.py`](recovery.py) | Act 1 CLI entry point (`ledger --check` uses fast Git Merkle anchor verification against [`recovery/anchor.json`](../recovery/anchor.json); multi-agent `claim`/`publish` commands are retired). | `python tools/recovery.py ledger --check` |
| [`recovery_setup.py`](recovery_setup.py) | Portable Act 1 checkout diagnostics, DRM-free image derivation/hash verification, and optional recovery environment setup. | `python tools/recovery_setup.py --help` |

### Fast `< 1 s` Act 1 Verifiers

For fast cryptographic verification of the frozen `100.000%` Act 1 baseline without running legacy full-replay builders, see [`docs/ACT1_ARCHIVE.md`](../docs/ACT1_ARCHIVE.md) for:
- **Inductive physical inventory (`< 1 s`):** [`decomp/experiments/source-inventory-v13-20261214/`](../decomp/experiments/source-inventory-v13-20261214/README.md)
- **Poisoned-opaque (`b ^ 0xFF`) whole-EXE verifier (`< 0.5 s`):** [`decomp/toolchain/c3/delta_exe_build.py`](../decomp/toolchain/c3/delta_exe_build.py)

---

## 3. Frozen Act 1 Recovery Archive

The remaining scripts in `tools/` are **frozen historical artifacts** from the Act 1 decompilation campaign. Keep them unchanged unless maintaining Act 1 proof reproducibility (several scripts are SHA-256-pinned by archived Act 1 verifiers):

- **Delphi 7 Template Lifter ([`d7_lifter/README.md`](d7_lifter/README.md)):** 41 files (`pool.py`, `pool_ext.py`, `gen_meth.py`, `gen_br.py`, `gen_try.py`, `gen_ctor2.py`, `gen_frame.py`, `fpu.py`, `probe.py`, `drive.py`, `pack*.py`, `finalize.sh`, etc.) that lifted thousands of native Delphi 7 routines into byte-exact Pascal proof rounds.
- **Scanners, Discovery & Native Indexing:** `recovery_scan*.py` (13 scripts), `recovery_planned_scan.py`, `native_index.py`, `native_catalog_overlay.py`, `recovery_pe_index.py`, `recovery_native_ranges.py`, `recovery_map_bounds.py`, `recovery_class_oracle.py`, `recovery_supplemental_idr.py`, `recovery_frontier.py`, and `recovery_opaque_audit.py`.
- **Witnesses, Proof Diagnostics & Evidence:** `candidate_evidence.py`, `proof_diagnostics.py`, `recovery_archive_evidence.py`, `recovery_family_evidence.py`, `recovery_controls_witnesses.py`, `recovery_field_witness.py`, `recovery_installed_witnesses.py`, `recovery_queue_witnesses.py`, `recovery_confirm_vmt.py`, `recovery_osw_bindings.py`, `recovery_frame_review.py`, `recovery_type_hints.py`, `recovery_investigation.py`, `recovery_knowledge.py`, `recovery_storage.py`, and `diagnostics_workflow.py`.
- **Source Revisions, Absorption & DCU Retirement:** `recovery_source_revision*.py` (12 scripts covering revisions `v1`–`v3` and revision history `v1`–`v9`), `recovery_source_absorption.py`, `recovery_source_extension.py`, `recovery_dcu_retirement.py`, `recovery_dcu_retirement_v2.py`, `recovery_sysutils_transition.py`, `recovery_unicode_transition.py`, `recovery_vcl_receipt.py`, and `recovery_manifest_view.py`.
- **Carriers, Toolchain Shims & Data Producers:** `delphi71_update.py`, `delphi71_xpvm.py`, `build_cossacks_transport.py`, `recovery_carriers.py`, `recovery_compile_group.py`, `recovery_compiler_context.py`, `recovery_declaration.py`, `recovery_prebind.py`, `recovery_data.py`, and `recovery_data_finish.py`.
- **Retired Multi-Agent Coordination, Batching & Checkpoints:** `recovery_coordination.py`, `publish_checkpoint.py`, `checkpoint_prepare.py`, `recovery_preflight.py`, `recovery_validate.py`, `recovery_fast.py`, `recovery_fast_validate.py`, `recovery_accept_batches.py`, `recovery_batch.py`, `recovery_batch_merge.py`, `recovery_batch_targets.py`, `recovery_attempt.py`, `attempt_process.py`, `recovery_epoch.py`, `recovery_flow.py`, `recovery_task.py`, `recovery_trial.py`, `recovery_window.py`, and `recovery_yield.py` (see [`RECOVERY_WORKFLOW.md`](../RECOVERY_WORKFLOW.md) for historical context).
- **Archived Act 1 Unit Tests:** 40 historical `test_*.py` suites (`test_recovery_*.py`, `test_project_manifest.py`, `test_candidate_evidence.py`, `test_proof_diagnostics.py`, `test_d7_*.py`, `test_native_*.py`, `test_diagnostics_workflow.py`) validating the frozen Act 1 tooling.
