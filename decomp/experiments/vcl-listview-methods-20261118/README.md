# Delphi ListView selection, owner data and drawing

Fifteen editable ComCtrls methods contribute 1,114 unique source bytes,
including 926 outside the historical index. The layer covers current item
selection, multi-select, insertion and clearing, owner-data fetch and search,
range hints, state-change events, info tips and custom draw callbacks.

The [contract](contract.json) names each native class slot and its full
extent. The [proof](proof.json) checks the compiler's VMT, the original
class widths, relocation identities, full control flow and exact replay.
The item-creation dispatch borrows the event-selected class. The list owns
the resulting item. The client owns data returned through its events.
Existing VCL methods still provide window messages, image objects and
the outer drawing lifecycle.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-listview-methods-20261118/verify.py
```

[ListActionProbe](../../recovered/pascal-list-action-controls/ListActionProbe.dpr)
builds the pinned classes and saves the source, DLL, MAP, compiler log and
proof in `.local/vcl-listview-methods`. For an intentional edit, isolate
the carrier and layer, refresh the affected contract and proof, then build
the full EXE as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture can exercise virtual item fetch, multi-selection, and
draw callbacks at different stages. Source-edit, fixture and engine runtime
checks are pending.
