# PFX effect create/delete dispatch

Two exact Pascal bodies replace the opaque nine-kind effect dispatch:
`CreateEffect` returns a native-created/found effect when the collection is active
and the named manager exists; `DeleteEffect` finds and frees the matching effect.
Source/MAP/complete-CFG/replay proof covers 788 unique indexed bytes. Reproduce
with `python decomp/experiments/fast-script-98c/verify.py` through claim/run.

The collection extends the actual borrowed types from 98 and 98b. Owner and all
returned objects are native objects. Factories/finders retain native allocation,
key lookup and membership policies. Deletion calls the pinned native TObject.Free
on the native returned instance. Do not allocate, copy or finalize any source
view as an owning native object. The Kind and FindNative boundaries remain native.
Type 3 attaches the effect only if its manager is nil. Types 4 and 5 install native
callback Code/Data pairs at +40/+44 and +120/+124. TNotifyEvent describes storage;
these functions do not call callbacks and do not prove callback invocation ABI.
All native anchors are uninstalled, uncredited linker bindings.

The published DWS game-object effect API supplies caller evidence for Owner,
manager name and key parameters. Native factories, per-kind manager assignment,
callbacks, lookup/type discrimination and RTL remain explicit dependencies.
Next steps are their source recovery and owned lifecycle/render tests. No runtime
behavior or full-image source-edit test was executed in this fast increment;
proof flags remain false and the parent owns the aggregate build. The subsystem
is not declared complete on the basis of exact coverage alone.
