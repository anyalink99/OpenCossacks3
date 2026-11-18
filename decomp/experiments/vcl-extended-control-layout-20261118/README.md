# Delphi extended control layout

Nine editable ExtCtrls methods contribute 571 unique source bytes
outside the historical index. They keep a labeled edit and its label
in sync, compute panel and image dimensions, and dispatch splitter
resize callbacks.

The [contract](contract.json) identifies each native VMT entry and named
dependency. The [proof](proof.json) checks both class layouts, complete
control flow, relocation and exact replay. The labeled edit retains
its existing ownership of the label and borrows its parent reference.
Sizing parameters and the splitter callback use their existing VCL
passing convention. Painting, component streaming and window creation
remain framework dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-extended-control-layout-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, MAP, DLL, compiler log and
proof in `.local/vcl-extended-control-layout`. For an intentional edit,
isolate the source and layer, refresh the affected proof and build the
full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned
fixture can exercise label positioning, image autosizing and splitter
veto events. Source-edit, fixture and engine runtime checks are pending.
