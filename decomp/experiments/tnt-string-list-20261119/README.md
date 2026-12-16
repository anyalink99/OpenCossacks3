# TNT String List Modification and Stream Destruction

Ten `TTntStringList` methods and `TTntFileStream.Destroy` are installed from Pascal. Fresh Delphi MAP, virtual slots, full CFG, and relocation replay confirm 810 unique bytes, including 573 bytes outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

The batch covers adding, inserting, replacing, exchanging, reading, deleting, and clearing items. `TWideStringItem` occupies 8 bytes, with its sole managed `WideString` field first followed by the object reference. The Delphi finalizer is called with the verified type record. For duplicate-free and sorted lists as well as out-of-bounds checks, resource records and exception-raising overloads are verified. File stream destruction closes its owned handle.

After editing `TntClasses.pas`, build the [full EXE](../../recovered/README.md). Test list mutations, exceptions on invalid operations, string cleanup, and stream closure on both normal exit and error. Source-edit and execution verification remain pending.
