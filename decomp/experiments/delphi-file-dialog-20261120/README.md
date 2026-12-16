# RTL File Streams and Standard VCL Dialogs

Two small carriers keep methods of original Delphi 7
`Classes` and `Dialogs` reachable inside a separate DLL. They participate in
the standard mixed build through two manifest layers. Exported entry points
exist for the carrier compiler; their code and execution are not installed
into the game EXE.

| Layer | Bodies | Bytes | Outside pinned index |
| --- | ---: | ---: | ---: |
| [RTL, file stream methods](rtl-file-proof.json) | 2 | 169 | 0 |
| [VCL, standard dialogs](vcl-dialog-proof.json) | 8 | 851 | 32 |

## Classes

Source [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas)
installs `TCustomMemoryStream.SaveToFile` and `TMemoryStream.LoadFromFile`.
Both methods hold a temporary `TFileStream` until leaving `finally`. The class
reference is confirmed via VMT and relocated `vmtSelfPtr`; the two-argument
constructor is confirmed by full body comparison and MAP lines. The overload
with `Rights: Cardinal`, file constructor, file APIs, and virtual stream
methods remain at their existing addresses.

## Dialogs

From [Dialogs.pas](../../recovered/pascal-vcl-142/Dialogs.pas), installed
`GetAveCharSize`, `TMessageForm.GetFormText`, `MessageDlg`,
`MessageDlgPos`, `MessageDlgPosHelp`, `ShowMessage`, `ShowMessagePos`,
and `InputBox`. `GetFormText` and `MessageDlgPosHelp` include 14 and 18
bytes of `finally` continuations outside the pinned index. Tail ownership is
confirmed by full CFG, handler references, and absence of conflict with the
next named entry. `TButton` and its relocated VMT pointer are verified.
`CreateMessageDialog`, `InputQuery`, resources, RTTI, and form virtual
methods retain existing boundaries.

## Build and Verification

In a configured checkout, run each verifier under its claim:

```powershell
$exp = 'decomp/experiments/delphi-file-dialog-20261120'
python tools/recovery.py run --claim RTL_CLAIM -- PATH_TO_CORE_PYTHON "$exp/verify_rtl.py"
python tools/recovery.py run --claim VCL_CLAIM -- PATH_TO_CORE_PYTHON "$exp/verify_vcl.py"
```

`--work NEW_DIRECTORY` keeps fresh DLL, MAP, and compiler log outputs. After
editing Pascal, follow the [standard full-EXE path](../../recovered/README.md).
For streams, test saving and loading identical data and file release after
errors. For dialogs, test button choice, coordinates, text assembly, and input
cancellation. Test edits, combined checkpoint, and in-game execution remain
untested.
