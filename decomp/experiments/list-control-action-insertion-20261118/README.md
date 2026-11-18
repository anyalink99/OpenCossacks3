# Delphi list control action insertion

Both `AddItem` overloads in each of `TListViewActionLink` and
`TComboBoxExActionLink` are installed from the editable ComCtrls unit.
They add the caption, image and opaque data to the appropriate client
collection. The four methods contribute 334 unique source bytes outside
the historical index.

The [proof](proof.json) uses slots 144 and 148 to resolve duplicate MAP
names and checks the base class and client VMT identities. The string
overloads preserve Delphi's managed cleanup and pop the stacked data
argument. The item overloads borrow the item through EDX. The linked
control owns its inserted display item. The native class metadata and
the retained D7 string routines remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/list-control-action-insertion-20261118/verify.py
```

[ListActionProbe](../../recovered/pascal-list-action-controls/ListActionProbe.dpr)
builds the source with the pinned Delphi compiler. Source, MAP, DLL,
compiler log and proof are archived in `.local/list-control-action-insertion`.
For an intentional edit, isolate the carrier and update the compiled
overload address through VMT verification before building the full EXE
as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned
fixture can exercise both insertion forms, including empty captions and
image/data propagation. Source-edit, fixture and engine runtime checks are pending.
