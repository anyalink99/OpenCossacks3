# VCL List and File Dialog Constructors

Six constructors totaling 1,243 unique bytes are installed from Delphi 7 sources.
Compilation uses the existing `VCLProbe142` carrier. The proof covers the full CFG,
conditional instance allocation, calling `AfterConstruction`, stack restoration,
and byte-exact replay.

| Constructors | What they initialize |
| --- | --- |
| `TListColumns.Create`, `TCustomListView.Create` | Columns owner, child collections and view objects, editor and header handlers |
| `TCustomCombo.Create`, `TCustomListBox.Create` | Style, item strings, canvas, dimensions, and window handlers |
| `TCommonDialog.Create`, `TFindDialog.Create` | Window callback, `TFindReplace` fields, module handle, flags, and dialog buffers |

Class identity is confirmed by RTTI, instance size, and relocated VMT cells.
Three shared cells are verified via full replay of previously accepted bodies.
For `Forms.MakeObjectInstance`, delegation to `Classes.MakeObjectInstance`,
passing the two `TWndMethod` words, and standard stack cleanup are additionally
verified; the wrapper stays in the original image. `TListColumn.Create` also
retains its existing owner because its prologue did not pass the selected profile.
Virtual methods, object memory, global data, and Win32 imports retain their
existing boundaries.

From a configured checkout:

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/vcl-constructors-20261120/verify.py
```

`--work NEW_DIRECTORY` saves the DLL, MAP, and log. To change initialization
parameters, use the [standard build](../../recovered/README.md) and test
creating and freeing the target control, input, and invoking its handlers.
Trial edits, global checkpoint, and in-game execution remain pending.
