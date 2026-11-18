# Delphi dialog event dispatch

Seven editable Dialogs methods contribute 176 unique source bytes
outside the historical index. They dispatch show and close events,
file selection checks, folder and include-item notifications and
find or replace callbacks.

The [contract](contract.json) names the signed DMT selectors and
required bindings. The [proof](proof.json) verifies both dynamic
tables, relocated target cells, complete CFG and exact replay. The
callbacks borrow the dialog and message data during dispatch. The
native framework and Windows still own the dialog message loop,
file chooser UI and associated system resources.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-dialog-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned Dialogs source. The verifier archives source, DLL, MAP,
compiler log and proof in `.local/vcl-dialog-messages`. For an intentional
edit, isolate the source and layer, refresh the proof and build the
full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned
fixture can exercise a close veto, item filtering and find callbacks.
Source-edit, fixture and engine runtime checks are pending.
