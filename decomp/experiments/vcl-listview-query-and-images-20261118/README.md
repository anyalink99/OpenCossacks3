# Delphi ListView queries and image-list handles

This layer installs ten Pascal methods. The editable sources are
`pascal-vcl-142/ComCtrls.pas` and `pascal-fast-vcl-117/ImgList.pas`. The carrier
anchors `BoundingRect`, the list-view class and the extended combo-box class.
The methods cover list item rectangles, hover time, the list-view context
message, image-list assignment and change registration, and lazy handle access.

The layer accounts for 605 indexed bytes and 188 bytes outside the frozen
index. The off-index methods are bounded by two independent sources of entry
evidence. `DisplayRect` and `GetBoundingRect` have direct callers in closed
`ComCtrls` CFGs. `WMContextMenu` uses the relocated DMT entry for selector 123.
The verifier checks the complete four-entry `TDisplayCode` table and replays
every installed method to its exact native bytes.

The rectangle and hover callers use the accepted Win32 query layer. At those
two relocation boundaries, the stock carrier call shape has the same ABI and
the full build dispatches to the accepted compatibility wrapper. The verifier
also checks the complete retained `InvalidPoint(const At: TSmallPoint)` overload
and the parent `WMContextMenu` selector. Image-list creation remains at the
native `CreateImageList` boundary. Its mask table and exception resource
descriptor still require verification for installation. The display lookup table
and retained boundaries receive zero new source credit.

Run `python decomp/experiments/vcl-listview-query-and-images-20261118/verify.py`
to regenerate the carrier and check its full proof. See the [editable build
instructions](../../recovered/README.md) for building the complete EXE after
refreshing any affected proofs. Intentional edits and runtime checks for context
positioning, image reassignment, and dialog behavior remain pending.
