# `engine_bugs/` — Catalog of Known Access Violations & Bugs in `cossacks.exe`

> **Historical Pre-Decompilation Note:** This directory preserves early runtime crash notes and Vehicular Exception Handler (VEH) workarounds gathered while studying `cossacks.exe` via Ghidra *before* full Pascal source recovery was completed. Disassembly annotations and diagnoses here are working pre-decomp notes; for authoritative engine source and fixes, refer directly to [`src/`](../../../src/).

This is a standalone research catalog of engine bugs, not buildable source code. The pseudocode in `../decompiled/` is used as reference material only.

Each known engine bug has one `.md` file here. This standardizes accumulated findings and helps future sessions quickly recognize previously investigated access violations (AVs).

## Standard File Structure

Filename: `0x<ADDR>_<short_description>.md`, for example `0x4A585D_frustum_cull_nil_point.md`.

Contents:

```markdown
# AV 0x<ADDR> — <one-line description>

**Module**: cossacks.exe / nvoglv32.dll / etc
**Instruction**: `<asm>` (via capstone, on real bytes)
**Bad register/operand**: what is nil -> what reads/writes
**Triggered by**: which plugins / engine paths lead to it
**Frequency**: rare / common / continuous-during-X

## Disassembly

```asm
0x<addr-N>  ...
0x<ADDR>    <crashing instruction>  <-- CRASH
0x<addr+N>  ...
```

## Diagnosis

Briefly: which struct was nil, which field was read/written, and why the callsite received a nil pointer.

## Workaround in `c3patch`

See `native_mods/host/host.cpp` `g_known_avs[]`. Redirect register to `g_zero_buf` (256-byte read-write scratch) and retry.

## Root Cause (if known)

Deep explanation of why Cossacks code passes nil — usually a race condition or missing init guard. Added when investigated.

## Reproducibility

Reliable reproduction steps if available.
```

## Current Catalog

| Address | Module | Short Description |
|---|---|---|
| [0x4A585D](0x4A585D_frustum_cull_nil_point.md) | `cossacks.exe` | frustum-cull receives nil point |
| [0x4A4617](0x4A4617_matrix_vec_nil_dest.md) | `cossacks.exe` | matrix×vec writes to nil dest |
| [0x4C9F33](0x4C9F33_push_offset_nil_struct.md) | `cossacks.exe` | `push [eax+0x1c]` with `eax=nil` |
| [0x53C340](0x53C340_font_charwidth_nil.md) | `cossacks.exe` | font char-width lookup on nil font handle |
| [0x53D33E](0x53D33E_text_layout_wild_ptr.md) | `cossacks.exe` | text-layout helper reads through nil/wild pointer |
| [0x53DBFA](0x53DBFA_fld_nil_struct.md) | `cossacks.exe` | `fld [eax+0x24]` with `eax=nil` |
| [DebugTextWrite](DebugTextWrite_world_x_drift.md) | `cossacks.exe` | text position drift proportional to world X |
| `nvoglv*+` | `nvoglv32.dll` | wildcard — driver AVs broadly suppressed by module-name match |
| `EIP=0` | (any) | nil-call (vtable method on nil object) |

## Related Documents

- `../findings/systems/frustum_cull_math.md` — details of the `0x4A585D` call chain
- `../findings/meta/modding_lessons.md` §6.7 — VEH suppression pattern
- `native_mods/host/host.cpp` `g_known_avs[]` — runtime implementation
