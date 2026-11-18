# Delphi common-control ListView wrappers

Twenty-seven editable CommCtrl procedures and functions contribute
666 unique indexed bytes. They construct ListView messages for item
and column updates, selection queries, image lists, redraw, colors
and ordering.

The [contract](contract.json) names each complete native range. The
[proof](proof.json) compares the freshly compiled Pascal bodies against
the native CFG and checks the verified `USER32.SendMessageA` import and
the word-packing helper. VA relocation and replay preserve every byte.
The caller supplies the control handle and any item, column or output
record. Windows owns the window and the synchronous message dispatch.
The Windows import and `MakeLong` are retained native boundaries for
this layer.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/commctrl-listview-methods-20261118/verify.py
```

[CommCtrlListViewProbe](../../recovered/pascal-commctrl-listview/CommCtrlListViewProbe.dpr)
builds the pinned CommCtrl source. The verifier archives source, DLL,
MAP, compiler log and proof in `.local/commctrl-listview-methods`.
For an intentional edit, isolate the carrier and layer, refresh the
proof, then build the full EXE through
[CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned ListView fixture
can exercise item changes, column order and image list queries.
Source-edit, fixture and engine runtime checks are pending.
