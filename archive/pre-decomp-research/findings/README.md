# `findings/` — Accumulated Engine Research Notes

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../src/).

These notes explain subsystems, behaviors, fields, and the reasoning behind early research conclusions. **This is documentation, not buildable source code for the game.**

For building and bulk recovery, start with [decomp/](../decomp/README.md) and the [project layout](../PROJECT_LAYOUT.md). To understand a specific subsystem, consult the topical notes and [meta/engine_overview.md](meta/engine_overview.md). For the Ghidra research methodology, see [meta/decompilation_handbook.md](meta/decompilation_handbook.md).

Historical notes may contain hypotheses, obsolete names, and older summaries. They do not override pinned hashes, the current snapshot manifest, or fresh verification results. Confidence levels and provenance of conclusions matter; a function name alone does not prove its ABI or exact code match.

The research corpus is kept as useful context, not as a mandatory manual step-by-step path for rebuilding the entire game.
