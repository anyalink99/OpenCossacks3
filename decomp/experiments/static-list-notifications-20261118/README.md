# Delphi static list notifications

`TStaticListItems.Notify` mirrors item insertion and deletion to connected
ListView and ComboBoxEx controls while the action is active. `Update`
propagates the caption, image index and data of a changed item when the action
is active and has finished loading. The two methods contribute 685 unique
source bytes, including 404 outside the historical index.

The collection owns the items. Each action link borrows its control. The
controls own their display items and handle the data pointer according to
the existing VCL contract. The [proof](proof.json) checks VMT slots 20 and 28,
both relocated client class cells and independent item accessor and setter
bindings. The retained D7 class intrinsics and class metadata keep their
existing native implementations. Window messaging remains a VCL dependency.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/static-list-notifications-20261118/verify.py
```

[ListActionProbe](../../recovered/pascal-list-action-controls/ListActionProbe.dpr)
builds the pinned ListActns and ComCtrls units together. The source, MAP, DLL,
compiler log and proof are archived in `.local/static-list-notifications`.
For an intentional edit, isolate the carrier and layer, refresh the proof
and build the full EXE as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can check both clients through insertion, deletion and change
events. Source-edit, fixture and engine runtime checks are pending.
