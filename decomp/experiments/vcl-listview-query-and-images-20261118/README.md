# Delphi ListView queries and image-list handles

This layer installs ten Pascal methods. The editable sources are
`pascal-vcl-142/ComCtrls.pas` and `pascal-fast-vcl-117/ImgList.pas`. The carrier
anchors `ViewOrigin`, the list-view class and the extended combo-box class.
The methods cover list item rectangles, selected count, the list-view context
message, image-list assignment and change registration, and lazy handle access.

The layer accounts for 605 indexed bytes and 188 bytes outside the frozen
index. The off-index methods are bounded by two independent sources of entry
evidence. `DisplayRect` and `GetViewOrigin` have direct callers in closed
`ComCtrls` CFGs. `WMContextMenu` uses the relocated DMT entry for selector 123.
The verifier checks the complete four-entry `TDisplayCode` table and replays
every installed method to its exact native bytes.

The view-origin and count methods use the accepted `CommCtrl` operations directly.
The proof pairs `GetViewOrigin` with the two calls in `DrawWorkAreas`, with an
eight-byte `TPoint` result. The relocated `GetSelCount` VMT slot ties the count
getter to `ListView_GetSelectedCount`. The verifier also checks the complete
`InvalidPoint(const At: TSmallPoint)` overload and the parent `WMContextMenu`
selector. Those boundaries have since been recovered in the [Classes geometry](../classes-geometry-20261118/README.md)
and [context dispatch](../vcl-context-dispatch-20261118/README.md) layers. The
[image-list construction layer](../imagelist-construction-20261118/README.md)
supplies `CreateImageList` with a verified mask table and exception resource
descriptor. The display lookup table and the previously counted methods receive
zero additional source credit here.

`proof-semantic.json` is the active report. `proof.json` and its original carrier
preserve the initial byte proof at `64585866` for audit. The new proof corrects
the two getter identities and preserves their installed addresses and bytes.

Run `python decomp/experiments/vcl-listview-query-and-images-20261118/verify.py`
to regenerate the carrier and check its full proof. See the [editable build
instructions](../../recovered/README.md) for building the complete EXE after
refreshing any affected proofs. Intentional edits and runtime checks for context
positioning, image reassignment, and dialog behavior remain pending.
