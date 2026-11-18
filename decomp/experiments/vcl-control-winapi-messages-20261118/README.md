# Delphi control window messages and Win32 bindings

Five editable Controls methods contribute 742 unique source bytes,
including 541 outside the historical index. They position the docking
rectangle, handle dock-client and cursor changes, compute the nonclient
rectangle and paint a hint window border.

The [contract](contract.json) names the signed DMT selectors and Windows
imports. The [proof](proof.json) reads the six-byte call thunks, verifies
their relocated import cells and checks the exact DLL and exported name
in both images. The VCL class sizes, complete CFG and replay also match.
Controls borrow window and docking references during dispatch. The hint
window releases its borrowed device context along the original path.
Windows continues to supply all imported APIs.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-control-winapi-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-control-winapi-messages`. For an intentional edit,
isolate the source and layer, refresh the proof and follow
[CONTRIBUTING.md](../../../CONTRIBUTING.md) for the full EXE build.
An owned fixture can exercise dock positioning and nonclient painting.
Source-edit, fixture and engine runtime checks are pending.
