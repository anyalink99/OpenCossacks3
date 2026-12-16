# Angle Conversions, Rounding, and Collections in Delphi RTL

Five source bodies totaling 209 unique bytes were added to the local build. `Math` provides degree/radian conversions and changing the FPU rounding mode. `Classes` updates a component's position in its owner and inserts an item into a collection. [List](forecast.json)

Two fresh compilations confirmed source MAP lines. Interval owners, full CFGs, ABI, and replay are verified for all bodies. Component and collection-item ownership stays with existing instances; rounding mode belongs to the calling thread's context. [Proofs](proof.json)

To test edits, build the [full EXE](../../recovered/README.md) from a working copy and exercise the target operation in an isolated test. For rounding, save and restore the original mode on exit; for collections, verify order and owner links. Edit and behavior checks remain open.
