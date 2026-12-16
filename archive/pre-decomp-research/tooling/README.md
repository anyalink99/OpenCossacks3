# `tooling/` — Ghidra Research Scripts

These scripts annotate the Ghidra database, export exploratory pseudocode and indexes, and assist with dependency lookups. **This is not the build pipeline for the recovered game.** For the authoritative recovered Pascal source and build system, see [`src/`](../../../src/) and [`decomp/`](../../../decomp/); for the archive overview, see [`../README.md`](../README.md).

`apply_all.bat` is the entry point for applying research annotations, not for building `cossacks.exe`. `DecompileAll.py` exports reference pseudocode into [`decompiled/`](../decompiled/README.md), regenerating the generated files; `DecompileByName.py` handles individual ad-hoc decompile requests.

Only run database-mutating or export-regenerating scripts when performing Ghidra research, not as a prerequisite to building the engine. The standalone build does not depend on this manual pipeline or on per-function naming in Ghidra. For the methodology used to read Ghidra pseudocode, see [`decompilation_handbook.md`](../findings/meta/decompilation_handbook.md).
