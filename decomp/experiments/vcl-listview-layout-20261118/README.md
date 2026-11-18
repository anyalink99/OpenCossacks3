# Delphi ListView style, arrangement and columns

Three editable ComCtrls methods contribute 499 unique indexed bytes.
`SetViewStyle` updates the window style, `Arrange` selects an icon
arrangement, and `UpdateColumn` sets text, image, alignment and width.

The [contract](contract.json) names the native entries and array sizes.
The [proof](proof.json) verifies all values of `ViewStyles`, `Codes`
and `IAlignment` against the Pascal declarations. It checks the
relocated read sites, including the two-dimensional alignment load.
Each table has one verified relocated reference within its owning
method. The linked methods pass full CFG and exact replay. Callers
borrow the ListView handle and its column information for the call.
The installed CommCtrl wrappers handle message construction, and
Windows dispatches the messages.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-listview-layout-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned ComCtrls source and archives source, MAP, DLL, compiler log
and proof in `.local/vcl-listview-layout`. For changes to the method
logic or message arguments, isolate the source and layer, refresh
the proof and build the full EXE through
[CONTRIBUTING.md](../../../CONTRIBUTING.md). Changing array values
requires an explicit typed data installation because the current
code binds the native tables. An owned fixture can exercise all view
styles and both alignment directions. Source-edit, fixture and engine
runtime checks are pending.
