# Delphi grid input and Win32 window updates

Three editable Grids methods contribute 727 unique source bytes outside
the historical index. They handle grid sizing, the left mouse button and
the timer that drives scrolling and editor updates.

The [contract](contract.json) records the signed DMT selectors, class
widths and named dependencies. The [proof](proof.json) checks both
dispatch tables, complete control flow and exact replay. It also checks
the Windows thunks and their DLL exports for cursor position, message
time, rectangle testing, scrolling and window repaint. The grid retains
its existing editor and timer ownership. The message record is borrowed
during dispatch and the window APIs remain external.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-grid-winapi-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-grid-winapi-messages`. For an intentional edit,
isolate the source and layer, refresh the proof and build the full EXE
through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can
exercise timer scrolling, grid resizing and mouse editing. Source-edit,
fixture and engine runtime checks are pending.
