# Delphi 7 File Stream, Collection Assign, and Exceptions

Installed five bodies totaling 651 bytes from [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas)
and [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas).
[Proof](proof.json) stores MAP lines, binary bodies, CFGs, bindings, and source ranges.

- `TFileStream.Create(FileName, Mode, Rights)` creates or opens the handle and
  passes it to `THandleStream`. On failure it selects the matching resource and
  exception class. Checked Delphi allocation flag and cleanup of four temporary
  strings; the native stream retains handle ownership.
- `TCollection.Assign` copies items from a compatible collection and finishes
  updates even under exceptions. Item creation/deletion, virtual `Assign`, and
  notifications use existing bindings; incompatible sources call `inherited Assign`.
- Both `TStrings.Error` overloads preserve `EStringListError`, resource loading,
  temporary string cleanup, and caller address. `SysUtils.Abort` preserves
  `EAbort` and `SOperationAborted`. Two standalone ASM `ReturnAddr` helpers
  remain native dependencies.

The old index lacked 41 bytes of the constructor's handler/epilogue and 7 bytes
of `Assign`'s handler. Ownership is confirmed by PE relocations, jumps to
`@HandleFinally` and cleanup, closure of both CFGs, and the next address in MAP
and the native map. Alignment padding is excluded. Resource strings and module
identity are verified on both sides.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-managed-file-and-collections-20261120/verify.py
```

`--work NEW_DIRECTORY` saves fresh DLL and MAP outputs. After editing Pascal,
build the [full EXE](../../recovered/README.md). In an isolated environment,
test file creation, opening, I/O errors, notification order after assignment
and after copy exceptions, and handling of both exception classes. These
scenarios and full checkpoint remain pending.
