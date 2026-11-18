# Delphi form and window lifecycle methods

Seven editable Forms methods contribute 383 unique source bytes outside
the historical index. The layer covers automatic scrolling, inherited
bidirectional layout, component rename validation, resize and close
queries, and dock-form initialization after loading.

The [contract](contract.json) records the native VMT entries and named
dependencies. The [proof](proof.json) checks class widths, both VMTs
and full control flow with exact relocation replay. The window owns its
child control hierarchy. Layout, close and resize callbacks use
caller-supplied state for the duration of the call. Streaming, platform
window management and outer application state still use the existing VCL.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-window-lifecycle-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source. The verifier archives source, DLL, MAP, compiler log and
proof in `.local/vcl-window-lifecycle`. For an intentional edit, isolate
the source and layer, refresh the proof and build the full EXE through
[CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can exercise
close vetoes, resize and scrolled child controls. Source-edit, fixture and
engine runtime checks are pending.
