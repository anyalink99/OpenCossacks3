# Delphi ComboBoxEx items and string collection

Ten ComCtrls methods contribute 883 unique source bytes outside the
historical index. The layer covers assignment and field updates on
`TComboExItem`, adding, clearing, exchanging and searching the string
collection, plus collection cleanup and window teardown.

The [contract](contract.json) identifies each native class slot and names
its external bindings. The [proof](proof.json) checks complete code and
managed cleanup, the VMT parent call in window teardown, and exact
relocation replay. The collection owns the VCL items and preserves their
fields around window recreation. The opaque item data remains managed by
the caller. Retained dependencies include Windows messaging, VCL startup,
and framework allocation and destruction.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-comboboxex-methods-20261118/verify.py
```

[ListActionProbe](../../recovered/pascal-list-action-controls/ListActionProbe.dpr)
builds the pinned Pascal sources. Source, MAP, DLL, compiler log and proof
are archived in `.local/vcl-comboboxex-methods`. For an intentional edit,
isolate the carrier and layer, refresh its contract and proof, then build
the full EXE as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can exercise item exchange, text search and state around
window recreation. Source-edit, fixture and engine runtime checks are pending.
