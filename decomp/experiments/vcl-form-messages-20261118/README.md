# Delphi form activation and window messages

Fifteen editable Forms handlers contribute 785 unique source bytes
outside the historical index. The layer covers form visibility and
activation, child enumeration, painting, shortcut handling, window
minimum and maximum bounds, and dock-form hit testing.

The [contract](contract.json) records the signed DMT selectors and named
callee boundaries. The [proof](proof.json) checks both class tables,
relocated dispatch entries, full control flow and exact replay. A form
owns its child component collection. Message records, enumeration
callbacks and optional dock controls are borrowed during dispatch.
The framework still supplies the window procedure, form creation and
application-level activation policy.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-form-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-form-messages`. For an intentional edit, isolate
the source and layer, refresh the affected proof and build the full EXE
through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can
exercise activation events, min/max sizing and dock hit tests.
Source-edit, fixture and engine runtime checks are pending.
