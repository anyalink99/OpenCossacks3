# Delphi Classes geometry helpers

The layer installs five Pascal routines from
`pascal-fast-classes-115/Classes.pas`, with 76 indexed bytes and 59 bytes
outside the frozen index. `ClassesGeometryProbe.dpr` retains both typed
`InvalidPoint` overloads, `SmallPoint`, and the two rectangle constructors.

`Rect` and `Bounds` bind to the accepted `Types.Rect` and `Types.Bounds` at
their respective native addresses. Those exact calls identify the wrappers
whose labels are swapped in the historical IDR output. The off-index routines
have independently decoded native callers in the docking and context-message
paths. The verifier checks the neighboring entries and class metadata, the
distinct 8-byte and 4-byte point types, and the complete MAP, CFG, and replay
evidence for each routine. The accepted `Types` dependencies and the compiler
anchors receive zero additional source credit.

Run `python decomp/experiments/classes-geometry-20261118/verify.py` to verify a
fresh carrier. The [editable build instructions](../../recovered/README.md)
describe the full EXE path after a source edit and proof refresh. Intentional
source edits and behavior tests for context-menu positioning and docking are
pending.
