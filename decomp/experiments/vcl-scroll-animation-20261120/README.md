# VCL BOOL Conversion for Scrolling and Animation

`Forms.SetAnimation` and nested procedure
`TControlScrollBar.Update.UpdateScrollProperties` totaling 302 unique bytes
are installed. Both compile from the existing
[Forms.pas](../../recovered/pascal-vcl-142/Forms.pas) in carrier `VCLProbe142`.

`SetAnimation` passes `TAnimationInfo` to the existing `SystemParametersInfoA`
import. The nested procedure selects a property set by scrollbar kind and
passes them to `FlatSB_SetScrollProp`. Types and contents of both tables are
verified against the original `CommCtrl.pas` and the full unique block in
`DATA`. MAP and indices establish independent bounds. Full CFGs, direct calls,
absence of segment accesses, and the exact machine form of Delphi Boolean to
Win32 BOOL conversion are verified. Tables, imports, the parent scrollbar
procedure, and Win32 state storage retain their existing owners.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/vcl-scroll-animation-20261120/verify.py
```

`--work NEW_DIRECTORY` saves the DLL, MAP, and log. The edit and build path is
described in the [main project guide](../../recovered/README.md).
Test-edit verification, full checkpoint, and in-game execution remain pending.
