# SysUtils Relative Paths

Wired nested `ExtractFilePathNoDrive` from
[`SysUtils.pas`](../../recovered/pascal-fast-rtl-123/SysUtils.pas). It
returns the directory without the drive prefix. The argument and returned string
preserve the original Delphi 7 ABI. Result ownership and temporary string cleanup
are verified by full CFG including `finally`.

New carrier [RTLRelativePathProbe.dpr](../../recovered/pascal-rtl-relative-path-20261120/RTLRelativePathProbe.dpr)
retains `ExtractRelativePath` and its nested helper in the MAP.
[Proof](proof.json) matches signatures of both procedures, code, and relocations.
The parent procedure, string operations, and system API paths use existing bindings.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-relative-path-20261121/verify.py
```

`--work NEW_DIRECTORY` saves DLL and MAP outputs. After a trial edit, build the
[full EXE](../../recovered/README.md) and test paths with drive letters, relative
paths, and an empty name in an isolated environment. Trial edit and in-game
execution remain pending.
