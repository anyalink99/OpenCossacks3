# ComboBoxEx, WinHelp, and Application Events

Recovered `ComCtrls.TCustomComboBoxEx.CreateWnd`,
`WinHelpViewer.TWinHelpViewer.Create`, and `AppEvnts.TCustomApplicationEvents.Create`.
The `VCLProbe142` harness rebuilds from the same editable Delphi units.

`CreateWnd` preserves window-procedure installation, item stream handling, and
`IAutoComplete` initialization. The proof checks IID and CLSID in full and
confirms `CoCreateInstance` argument order and enumerator VMT binding.

The constructors preserve types, `HelpViewer` interface reference passing, and
existing `MultiCaster` ownership. Storage addresses are confirmed via
`HelpViewer` registration and `AppEvnts` initialization. Data and initialization
remain in the native image.

```powershell
python decomp/experiments/delphi-combo-and-event-lifetimes-20261121/verify.py
```

Editable files live in `decomp/recovered/pascal-vcl-142`. Post-edit
build and window verification steps are documented in the [VCL guide](../../recovered/pascal-vcl-142/README.md)
and [CONTRIBUTING](../../../CONTRIBUTING.md). Full-build editing and
in-game execution have not yet been tested.
