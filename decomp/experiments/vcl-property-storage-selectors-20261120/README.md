# VCL Property Storage Predicates

Four methods totaling 24 bytes. [Bounds](forecast.json) · [Proof](proof.json)

The predicates determine persistence of the Width, BiDiMode, Color, and
Increment properties. The absolute StoredProc pointer is taken from the
matching property in Delphi RTTI of both images. TListColumn and
TControlScrollBar publish their own properties. TPanel publishes inherited
TControl properties. Modifying a predicate affects component persistence
through the library writer.

After editing, build the [full EXE](../../recovered/README.md) and compare
saving default and modified values in an isolated windowed scenario.
Edit and runtime checks are pending.
