# Delphi common control lifecycles and events

Sixteen editable ComCtrls methods contribute 1,204 source bytes, including
1,155 outside the historical index. The tab methods cover streamed parent
assignment, window setup and disposal. The list methods cover assigning
items, getting a column name and modifying subitems. The toolbar methods
cover button sizing and assignment, drawing callbacks, insertion and
deletion policy and teardown.

The [contract](contract.json) names each VMT slot and dependency.
The [proof](proof.json) checks class widths, native and rebuilt
entries, complete control flow, relocation and exact replay. The page
control owns its page collection and the item collection owns its items.
The toolbar keeps its existing control and image ownership.
VCL startup, windowing and framework event plumbing remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-common-controls-methods-20261118/verify.py
```

The full [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr)
builds the pinned Pascal sources. The verifier stores source, DLL, MAP,
compiler log and proof in `.local/vcl-common-controls-methods`. For an
intentional edit, isolate the carrier and layer, refresh the contract and
proof, and follow the full EXE build in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can exercise tab streaming, subitem changes and toolbar
draw and veto events. Source-edit, fixture and engine runtime checks are pending.
