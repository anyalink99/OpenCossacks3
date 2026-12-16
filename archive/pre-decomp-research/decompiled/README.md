# `decompiled/` — Exploratory Pseudocode (Not Buildable Source)

This directory contains C-like Ghidra decompiler dumps used for searching and reading function behavior during pre-decompilation research. **This is neither a C/C++ project nor the recovered Delphi/Pascal source.** Function names, types, and signatures may be exploratory hypotheses; the presence of pseudocode does not prove decompilation or ABI accuracy.

The authoritative recovered Pascal source lives in [`src/`](../../../src/) and the Act 1 archive in [`decomp/`](../../../decomp/). The build does not read this directory. See the archive overview in [`../README.md`](../README.md).

## Contents and Regeneration

- Topical `.c` files — aggregated dumps of named functions.
- `_anonymous/` — dumps of functions with auto-generated names grouped by address range.
- `_scratch/` — ad-hoc single-function dumps preserved across bulk exports.

The exporter [`DecompileAll.py`](../tooling/DecompileAll.py) regenerates the main dumps while preserving this README and `_scratch/`. Do not store unique manual notes inside generated `.c` files, as they may be overwritten. Record findings and evidence in [`findings/`](../findings/README.md).

This directory remains a historical reference; lack of build dependency is not a reason to discard accumulated research.
