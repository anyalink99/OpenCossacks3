# TX64 nested block stack-frame allocation

One installed Pascal body, `Tx64Frames.AssignBlock` at native `0052ED64`,
138 indexed code bytes. It walks each block's symbols in order, rounds their
storage sizes to four bytes, accumulates the total and assigns negative frame
offsets. It then recursively visits child blocks with the same accumulator.
An address-setter failure stops the current invocation; the original recursive
caller ignores the callee's unspecified Boolean result. This behavior is
preserved rather than repaired. No data bytes are credited.

This is a genuine nested Delphi function. EAX carries the accumulator address,
EDX the borrowed block, and the stack carries the outer static link. Recursive
calls forward `[EBP+8]` and the caller removes that four-byte argument. The
source outer `AssignFrameOffsets` exists only to compile that ABI. Its 314-byte
draft differs from the native 316-byte function and is **not installed**.

Views borrow native objects. Their declarations do not authorize constructing,
copying or destroying them. The installed helper accesses the virtual size
slot `+08` and address assignment slot `+14`; source class metadata is checked
but never installed. Member count/lookup and child count reuse accepted native
VA bindings; child lookup at `0051CC80`, virtual dispatch targets, native object
ownership and the complete outer program/argument frame setup remain boundaries.
These dependencies are explicit and receive no new credit. Recovering child
lookup or the outer pass would further connect this mechanism.

[Fresh proof, ownership and deferred outer pass](../../experiments/tx64-frames-20261117/README.md).
The helper is integrated through the main recovered manifest and its MAP symbol;
only its complete interval is installed. Use the configured Python interpreter:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-frames-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

For a future alignment/layout edit, clone the source into a separate experimental
project, build its full EXE and exercise nested locals, sibling blocks and
assignment failure using owned processes/assets. The exact-baseline path rejects
changed bytes. That source-edit demonstration and CPU/game runtime are **pending**;
static replay proves the baseline, not changed behavior.
