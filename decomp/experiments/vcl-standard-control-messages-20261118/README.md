# Delphi standard control messages and events

Twenty-eight editable StdCtrls handlers contribute 1,655 unique source
bytes, including 1,444 outside the historical index. The layer covers
button actions and accelerators, text-change and key events, ComboBox
drop-down and selection notifications, owner measurement, sizing and
background erasure.

The [contract](contract.json) records each signed DMT selector and its
callee bindings. The [proof](proof.json) checks native and compiled VCL
class widths, dispatch relocations, complete control flow and exact replay.
The message records belong to the caller for the duration of dispatch.
VCL controls keep their existing text, selection and child-window ownership.
Window creation, message delivery and rendering still depend on VCL and Windows.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-standard-control-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-standard-control-messages`. For an intentional edit,
isolate the source and layer, refresh its proof and build the full EXE
through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can
exercise keyboard accelerators, owner measurement and window repaint.
Source-edit, fixture and engine runtime checks are pending.
