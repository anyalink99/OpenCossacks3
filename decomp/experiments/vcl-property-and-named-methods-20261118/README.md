# Delphi published properties and indexed methods

Thirty-seven editable VCL bodies contribute 1,485 unique bytes, including
476 outside the historical index. They cover published controls and dialog
properties and indexed methods used by windows, items and drawing.

The [contract](contract.json) names the owning VCL class and the property
accessor or native symbol. For each property the [proof](proof.json)
reads the actual Delphi RTTI record, checks the Pascal type and follows
the relocated accessor in both images. The indexed methods pair a
complete owned native range with an unambiguous frozen IDR name and a
fresh MAP symbol. All bodies pass complete CFG, ABI, relocation and exact
replay. VCL objects retain their ownership of property data and handles.
The surrounding framework retains the RTTI and underlying Windows APIs.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-property-and-named-methods-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds
the pinned source. The verifier archives source, DLL, MAP, compiler
log and proof in `.local/vcl-property-and-named-methods`. For an
intentional edit, isolate the source and layer, refresh the proof
and build the full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can exercise published property writes, reload and
window updates. Source-edit, fixture and engine runtime checks are pending.
