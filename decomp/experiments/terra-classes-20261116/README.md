# Classes lifetime cleanup

Two Delphi 7 Pascal destructors, `TPersistent.Destroy` and `TMemoryStream.Destroy`, retain native ownership contracts. The former removes fixups and runs inherited destruction; the latter clears its stream storage and then runs inherited destruction. Class metadata, memory manager and remaining fixup and stream implementation remain native boundaries. Exact source-edit and live behavior tests are pending.

To reproduce the exact source, MAP, complete CFG, ABI, relocation and replay proof, run `python tools/recovery.py run --claim CLAIM -- python decomp/experiments/terra-classes-20261116/verify.py`. After changing a body or its ownership assumptions, rebuild the full EXE with `python decomp/decomp.py mixed build --project recovered` and test the affected lifetime paths in an owned environment. This edit and runtime path has not been demonstrated.
