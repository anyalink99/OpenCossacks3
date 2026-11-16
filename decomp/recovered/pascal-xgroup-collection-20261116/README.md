# XGroup collection access

`XGroupCollectionRecovered.pas` implements `GroupAt`, `AddGroup`, and
`ExecuteTick` over a borrowed 28-byte `TCollection` descendant. `TGroupItem`
has the 432-byte native item size. `AddGroup` uses the original item class
reference, collection allocation and ownership; this layer does not install
an item or collection constructor or any destructor. Delphi `Classes` and
`System` remain unchanged dependencies, as does the group tick method.

Run `python decomp/experiments/xgroup-collection-20261116/verify.py` for
source proof, then the canonical whole EXE build and image comparison in
`CONTRIBUTING.md`. Source edits to the three methods can be proved, but
edited runtime behavior and item ownership scenarios remain pending.
