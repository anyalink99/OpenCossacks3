# Delphi common control messages and notifications

Thirty-three editable ComCtrls handlers contribute 1,541 unique source
bytes, including 1,495 outside the historical index. They cover tab
selection and docking, ListView changes and edit notifications, and
keyboard, text and appearance messages for toolbars and buttons.
The included ComboBoxEx handler serves reflected notifications.

The [contract](contract.json) records the VCL classes, signed DMT selectors
and callee bindings. The [proof](proof.json) checks both tables, relocated
entries, class widths, complete CFG and exact replay. The handler borrows
the message record and its control references for dispatch. Page, item,
and toolbar collections retain their existing ownership. Window plumbing
and component initialization remain native dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-common-control-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned sources. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-common-control-messages`. For an intentional edit,
isolate the source and layer, refresh the proof and follow
[CONTRIBUTING.md](../../../CONTRIBUTING.md) for the full EXE build.
An owned fixture can exercise ListView edit callbacks, tab docking and
toolbar keyboard selection. Source-edit, fixture and engine runtime checks
are pending.
