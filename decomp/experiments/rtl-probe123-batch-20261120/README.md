# Classes and SysUtils Batch from RTLProbe123

A single fresh Delphi 7 build checked 91 addresses. Ten bodies totaling 2,602 bytes
entered the main manifest, including 2,143 bytes outside the fixed index.
The [selection list](selection.json) pins the ledger base, intervals, boundaries
of added owners, and exclusion reasons for 17 discovered addresses.
The [report](proof.json) stores both CFGs, full signatures and MAP lines, bindings,
byte-exact replay, and refusals for every candidate.

| Family | Installed |
| --- | --- |
| Files | `SysUtils.GetFileVersion` with buffer cleanup and verified `VerQueryValueA` argument. |
| Streams | `TStream.SetSize(const NewSize: Int64)`; virtual stream operations remain with subclasses. |
| Collections and strings | `CollectionsEqual`, `TStrings.AddStrings`, `Exchange`, `Move`, `ReadData`. Lists and items retain original ownership; update and cleanup use standard Delphi calls. |
| Serialization | `TWriter.WriteData` and nested `WriteCollectionProp` from `TWriter.WriteProperty`. Instances and writer state stay with existing owners. |
| RTL | `SysUtils.ErrorHandler` retains native handler bindings and Delphi context. |

Overloads are identified by signature and MAP lines; nested procedures also
verify the parent signature. Bindings are reused after matching full body hashes
and reproducing archived replay on current DLL and EXE images. New literal, VMT,
and callback bindings are verified via specific consumers. Native ASM helpers and
data remain at their existing addresses.

81 addresses were not installed: 26 differed in code, 27 require further
`finally`-boundary verification, and one had an open call target. Another 27
correspond to ASM, external implementations, or source stubs. Twelve addresses
outside the batch lack established boundaries or ownership, and five are held by
active claims.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-probe123-batch-20261120/verify.py
```

`--work NEW_DIRECTORY` saves fresh DLL and MAP outputs. For a trial edit, build
the [full EXE](../../recovered/README.md), then test version queries on existing
and missing files, resizing a derived stream, list update ordering, and
serializing collections and child components in an isolated environment. Trial
edit, in-game behavior, and full checkpoint stages remain pending.
