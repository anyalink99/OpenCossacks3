# Delphi 7 File Overloads and List Error

Three bodies from [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas)
and [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas) are wired into
the main manifest via existing carrier `RTLProbe123`. Fresh [proof](proof.json)
records 122 exact bytes, MAP lines, both CFG boundaries, and full replay.

| Entry | Bytes | Contract |
| --- | ---: | --- |
| `SysUtils.FileCreate(const FileName: string; Rights: Integer)` | 6 | On Windows, forwards the string to the installed one-argument overload and returns the file handle. |
| `TList.Error(const Msg: string; Data: Integer)` | 50 | Constructs `EListError` and passes the caller return address. Nested `ReturnAddr`, exception VMT, and Delphi runtime remain native boundaries. |
| `TFileStream.Create(const FileName: string; Mode: Word)` | 66 | Forwards filename, mode, and zero rights to the three-argument constructor while preserving the Delphi allocation flag. Handle ownership stays with `TFileStream`. |

The three-argument constructor and `TCollection.Assign` are installed in the [next batch](../rtl-managed-file-and-collections-20261120/README.md).
For `FindMatchingFile`, the snapshot Delphi compiler allocates the result register
differently. For `ExcludeTrailingPathDelimiter`, the reference body has a string
conversion and a different call. For nested `ExtractFilePathNoDrive`,
`ExtractRelativePath` must be made reachable in the probe carrier.

From a configured checkout, run the fresh verifier under a VA claim (`--work NEW_DIRECTORY` saves DLL and MAP):

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-file-and-list-overloads-20261120/verify.py
```

After a trial edit, use the [standard full EXE build](../../recovered/README.md).
In an isolated copy, test opening an existing file, creating a new file, and
exceptions on open failure or out-of-range list index. Full checkpoint, trial
edits, and in-game execution remain pending.
