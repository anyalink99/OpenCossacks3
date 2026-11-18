# Delphi grid input and editor messages

Eighteen editable Grids methods contribute 909 unique source bytes,
including 890 outside the historical index. The layer covers input and
wheel messages, timed scrolling, font and cancellation notifications,
row and column movement, and edit text dispatch.

The [contract](contract.json) records the signed dynamic selectors and
independent ABI bindings. The [proof](proof.json) verifies both class
tables, relocated slots, complete CFG and exact replay. Handlers borrow
the input or notification record during dispatch. The grid owns its
in-place editor and cell data. VCL and Windows still own message delivery,
timers and rendering resources.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-grid-messages-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned source. The verifier archives source, DLL, MAP, compiler log
and proof in `.local/vcl-grid-messages`. For an intentional edit, isolate
the source and layer, refresh the affected proof and build the full
EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture
can exercise grid scrolling, editing and movement notifications.
Source-edit, fixture and engine runtime checks are pending.
