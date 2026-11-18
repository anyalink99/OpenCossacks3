# Delphi bitmap, icon and canvas methods

Nine editable Graphics methods contribute 256 unique source bytes
outside the historical index. They cover bitmap stream loading and
reading, bitmap and icon state, canvas change events, transparency
and cleanup of a bitmap canvas.

The [contract](contract.json) supplies the native VMT entries and
named call boundaries. The [proof](proof.json) checks the Delphi
class widths, relocated slots, complete CFG and exact replay.
The bitmap and canvas retain their existing resource ownership.
Streams are borrowed while reading. The underlying pixel storage,
device contexts and Windows resource management remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-bitmap-canvas-methods-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned Graphics source. The verifier archives source, DLL, MAP,
compiler log and proof in `.local/vcl-bitmap-canvas-methods`. For an
intentional edit, isolate the source and layer, refresh the proof
and build the full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can exercise empty images, bitmap stream input and
canvas notifications. Source-edit, fixture and engine runtime checks
are pending.
