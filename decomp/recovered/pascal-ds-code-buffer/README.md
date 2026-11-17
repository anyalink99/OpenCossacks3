# ds executable code buffers

Four installed full Pascal bodies / **243 code bytes**: 152 indexed and
91 independently owned outside the historical index. No source data credit.
The `ds-code-buffer-20261117` layer connects to the recovered TX64 linker:
its original VMT `+54` call now reaches source `InstallCode`, and native stream
growth already calls the newly recovered `ResizeCode` address.

`MakeExecutable` flushes the current process's instruction cache, requests the
supplied memory protection, and returns the previous protection. It retains the
original error-counter increments and `Sleep(0)` failure path. `ReleaseCode`
flushes the cache before Delphi `FreeMem`; `ResizeCode` flushes the old span
before `ReallocMem` updates the pointer cell. These use the original Delphi
memory manager, not VirtualAlloc/VirtualFree.

`InstallCode` releases an existing owned buffer, applies the already recovered
`PAGE_EXECUTE_READWRITE` policy to a nonempty replacement, then stores buffer,
size, previous protection and applied flag. The code pointer's ownership moves
to the native program. A borrowed `TProgramBufferView` exposes the common
96-byte prefix; allocation, destruction, VMT replacement and copies of the
view remain outside this API. Native class metadata and the memory manager
retain ownership. The error counter at `008F6130` remains original live storage;
the carrier's duplicate storage is not installed or credited.

The native nil/nonpositive-size install branch leaves its old-protection and
applied locals uninitialized before storing them. Source preserves that exact
control flow. No robust empty-buffer behavior or runtime outcome is claimed;
changing it requires a separately validated behavior change. A successful
byte proof is not evidence that every native edge case is desirable.

Removed original-code dependencies: protection/cache orchestration, release,
resize, and the shared program buffer setter. The `0051F140` protection-policy
helper was already accepted and receives zero duplicate credit. Remaining:
program construction/destruction, Delphi allocation
runtime, native class metadata and the shared error cell. Kernel32 imports are
explicit external system dependencies. Source data/metadata independence is not
claimed. [Full proof and native ownership](../../experiments/ds-code-buffer-20261117/README.md).
The later [stream-growth increment](../pascal-ds-stream-growth/README.md) now
supplies the complete Grow exception path from source, without duplicate credit here.
The existing `C3DescriptorCore.TCompileType.ResetCompilation` (`save-replay-19`)
was already source; its virtual setter call now reaches this source InstallCode.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-code-buffer-20261117/verify.py
python tools/recovery.py ledger --check
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter if Python is absent from PATH. The last command
is the final aggregate committed-tree full-EXE checkpoint and does not publish.
To develop a protection or ownership change, edit this unit in a separate
experimental project, build the full EXE, then test owned compilation, execution,
replacement, failure and teardown paths with owned processes/assets. The normal
baseline build rejects changed bytes. Source-edit, CPU fixtures and engine
runtime for this increment are **pending**.
