# Delphi VCL window, input and painting methods

Twenty-three source bodies contribute 1,964 unique bytes, including
1,737 outside the historical index. The group covers nonclient and
client layout, focus queries, notification format, painting and window
teardown. It uses one fresh carrier build across seven VCL units.

The [contract](contract.json) identifies each method by its VMT offset
or signed DMT selector. The [proof](proof.json) verifies the compiled
and native tables, complete CFG and exact replay. Each imported thunk
binds to the same DLL export through a validated relocation and import
cell in both images. Drawing handles, borrowed message records and
control windows retain their established VCL lifetimes. The batch
continues to use Windows for drawing and window operations.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-winapi-dispatch-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned sources. The verifier archives source, DLL, MAP, compiler log
and proof in `.local/vcl-winapi-dispatch`. For an intentional edit,
isolate the affected source and layer, refresh its proof, then build the
full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned
fixture can exercise focus, layout, drawing and window disposal.
Source-edit, fixture and engine runtime checks are pending.
