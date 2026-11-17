# Debug watcher construction

One installed complete Pascal constructor / **59 indexed instruction bytes**.
The constructor records Block at+8, Frame at+4, Line at+12 and Column at+16.
Its three stack arguments are Frame, Line, Column in Delphi left-to-right
order; the callee removes12 bytes. The native debugger bridge supplies these
arguments. This establishes their order independently of old pseudocode names.

The main manifest binds CreateWatcher to0051B6FC and its class cell to0051B608
(native VMT0051B654, instance size20). The carrier's VMT is never installed.
Frame and Block are borrowed pointers: construction does not acquire ownership
or copy the block/frame. The original object lifetime and debugger interface
remain native boundaries. Do not use this source factory to allocate a carrier
object in a native fixture; use the installed native class binding.

The constructor body no longer comes from the original image in the mixed
build. The original VMT, allocation/exception runtimes, watcher destruction,
debug bridge and interface RTTI still do. The179-byte bridge is retained as
independently bounded ABI evidence, with zero source credit. Recovering its
two-finally-frame callback lifetime is the next connected dependency.

[Proof, ownership and checks](../../experiments/ds-watcher-construction-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-watcher-construction-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Supported source edits are the coordinate/frame
recording policy; changed behavior needs an experimental full EXE and an owned
debugger callback fixture checking values and watcher lifetime. The exact baseline
path rejects changed bytes. Source-edit, CPU execution and game runtime are
**pending**; byte equality does not demonstrate callback behavior.
