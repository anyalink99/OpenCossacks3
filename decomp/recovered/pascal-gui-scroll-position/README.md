# GUI scrollbar position API

`ScrollPosition.TScrollBarView.GetPosition` and `SetPosition` implement the two
scalar native boundaries used by the already recovered `ScriptGUI` APIs
`GetGUIScrollBarPosition` and `SetGUIScrollBarPosition`. Only these complete methods
are installed by the `gui-scroll-position` layer in `recovered/project.json`.
The existing script wrappers, native factories, VMT and event code are unchanged.

The borrowed view exposes signed Width/Height at A8/AC, Single Position at 274 and
Boolean Horizontal at 290. Its padded compiler prefix is 660 bytes, not an owning
allocation contract. Never allocate, copy, initialize, finalize or free native
GUI objects through this class. The caller supplies a live native object; fixture
buffers are owned raw storage, not instances created through the borrowed class.
The getter takes Self in EAX and returns Single through x87 ST(0). The setter
takes Self in EAX and a four-byte Single stack argument, cleaning those four bytes.

Horizontal selects Width; otherwise Height. The getter returns Position divided
by a positive selected dimension, otherwise zero. The setter multiplies the input
by that dimension, stores a Single, then applies the original lower/upper clamps.
Negative dimensions are preserved rather than silently repaired. IEEE unordered
comparison and signed-zero behavior follow the native D7/x87 code. NaN/infinity
fixtures mask floating exceptions explicitly; unmasked exceptions are unverified.

Supported edit demonstration: invert `if Horizontal then begin` in both methods
to swap axis selection consistently. It preserves body size and address references,
rebuilds two full EXEs and executes the actual entries with independent scalar
expectations. The fixed-slot linker does not authorize arbitrary body growth.
The canonical module keeps original behavior.

From the repository root, under guarded run with an owned shared claim:

```powershell
python decomp/experiments/gui-scroll-position/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/gui-scroll-position/edit_demo.py --cache .local/sc
```

The strict proof removes both original **code** implementations from the mixed
build. The four-byte read-only zero literal remains an original-image data input;
the checker proves the source-generated literal equals it but does not replace
the full image's data slot. Source generation of that slot is a separate next
step. GUI lookup, owning allocation/lifetime, input/events and rendering remain
native or unverified. The methods have no callees and depend on no reserved
terrain/cache work. Natural GUI interaction and a standalone GUI subsystem are
not established by the scalar fixtures or complete-EXE edit.
