# TX64 stream buffer resizing and exception path

One installed complete Pascal body / **70 code bytes**: 60 indexed and
10 independently owned outside-index catch-tail bytes. No source data credit.

`TStreamGrowthView.Grow` resizes through the already recovered
`DsCodeBuffer.ResizeCode` only when the requested size exceeds **Position**.
It updates `BufferSize` after a successful call and preserves the original
empty catch-all handler. An exception skips that assignment and is swallowed;
this increment adds no allocation-failure policy. The guard does not compare
against capacity, and can permit shrinking to a size above Position.

The existing source byte writer requests Position+1024 at capacity. Final
relocation requests Position itself, which does not pass this strict guard.
Existing `Finish` returns BufferSize rather than Position. Consequently the
installed program CodeSize describes that returned buffer span, not a proved
exact instruction/function extent. These are source/static findings; no runtime
edge-case behavior is claimed.

The 28-byte view borrows the prefix of a native 80-byte TX64_InstrStream.
Fresh compiler metadata and three offset probes check Buffer `+10`, capacity
`+14` and Position `+18`. Do not allocate, copy or destroy a stream through this
view. The original instance owns its buffer; the source operation deliberately
passes its real buffer-pointer cell to the original Delphi allocator through
the already installed ResizeCode. Native construction/destruction, memory
manager, metadata and other stream arrays remain separate boundaries.

The full exception tail is mandatory. The unchanged existing empty-except
profile checks FS registration/unlinking, the stock handler+5 resume ABI,
DoneExcept, every instruction and full replay. Fresh runtime identities are
ABI evidence, not recovered runtime source or extra source credit.
[Proof and ownership](../../experiments/ds-stream-growth-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-stream-growth-20261117/verify.py
python tools/recovery.py ledger --check
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter when Python is absent from PATH. The last command
checks the final aggregate committed tree/full EXE without publishing. For a
future growth/failure-policy edit, use a separate experimental project, build
its full EXE and exercise owned compilation, buffer boundaries and allocation
failure/cleanup paths. Baseline builds reject changed bytes. Source-edit,
CPU fixtures and engine runtime are **pending**.
