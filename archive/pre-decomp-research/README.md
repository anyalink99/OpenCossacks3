# `archive/pre-decomp-research/` — Pre-Decompilation Ghidra Research Archive

> **Historical / Speculative Notes Disclaimer:** This directory preserves early Ghidra reverse-engineering artifacts, exploratory C-like pseudocode dumps, derived indexes, crash notes, and analysis scripts gathered *before* full Pascal source recovery was completed. Many names, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior and buildable Pascal source, refer directly to [`src/`](../../src/) and the frozen Act 1 proof archive in [`decomp/`](../../decomp/).

Nothing in this directory is read by the Act 2 build system or required to compile `cossacks.exe`. It is retained strictly as historical research context.

## Directory Layout

| Directory | Contents |
|---|---|
| [`findings/`](findings/README.md) | Early subsystem analyses, struct layout drafts, vtable maps, global state notes, and the Ghidra decompilation handbook. |
| [`decompiled/`](decompiled/README.md) | Aggregated Ghidra C-like pseudocode dumps (exploratory reference only — not a C/C++ project or buildable source). |
| [`derived/`](derived/README.md) | Exported JSON/Markdown indexes (`functions.md`, `named_functions.json`, `function_categories.json`, `xrefs.json`, `field_offsets.md`, `vtable_calls.md`, `cossacks_idr.map`). |
| [`engine_bugs/`](engine_bugs/README.md) | Catalog of early runtime access violations (AVs) and VEH workaround notes against the original binary. |
| [`tooling/`](tooling/README.md) | Ghidra Jython and CPython helper scripts used to annotate the Ghidra project and export the derived indexes and pseudocode dumps. |
