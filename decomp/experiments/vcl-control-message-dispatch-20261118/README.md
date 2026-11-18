# Delphi control message dispatch

Forty-two editable Controls handlers contribute 2,163 unique source bytes,
including 1,912 outside the historical index. They cover mouse and keyboard
events, reflected drawing and notification messages, focus and tab ordering,
parent appearance changes, hint text and docking callbacks.

The [contract](contract.json) records the native selectors, class widths and
callee bindings. The [proof](proof.json) reads the actual dynamic method
tables in both images and checks signed selectors and relocated target
cells. The managed and straight-line bodies pass full CFG and exact replay.
Incoming message records and docking sites are borrowed for the call.
The window system and framework still own message dispatch and control
lifetimes.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-control-message-dispatch-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-control-message-dispatch`. For an intentional edit,
isolate the source and layer, refresh the affected proof and build the full
EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned window
fixture can exercise focus traversal, reflected messages and docking.
Source-edit, fixture and engine runtime checks are pending.
