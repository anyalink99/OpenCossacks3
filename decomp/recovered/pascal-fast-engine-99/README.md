# Spatial child dispatch and collision toggle

`SpatialDispatch99` provides five exact Pascal methods totaling584 indexed bytes.
Child PassA/PassSimple compute/cache distance once per partition frame, select
near/far queues by original Single comparisons, or invoke native render events.
PassB retains zero distance; PassActor retains the65536 default and renderer or
band-provided distance. Collision SetEnabled propagates changed Boolean state to
each sector's signed enabled count, clearing contacts only when disabling and
preserving the original nonnegative decrement guard.

All classes are borrowed native prefixes, not owning object types. Never call
Create/NewInstance/Free, copy or finalize them. Child/owner/partition, list storage,
bands and renderer lifetimes remain native. Context uses a12-byte vector at+8;
renderer callbacks are native method Code/Data pairs receiving Child and Single.

The five installed bodies remove their original-code dependence; queue Add,
distance/position helpers, contact clearing, renderer events/native methods,
VMT/RTTI, data and ownership remain explicit native boundaries. Anchors are not
installed. Some targets already have accepted source and are reused by address;
they earn no duplicate credit. Next steps are remaining sector loops and queue/
renderer ownership, using fresh ABI facts for the deferred register mismatches.

Supported source edits are the distance thresholds, queue routing and collision
toggle policy; the current proof establishes only the unchanged baseline. The
ordinary main build uses this source through the module layer. Complete EXE
verification is batched by the integrating parent; edited full-image behavior,
natural engine frames, allocations and graphics remain pending and unclaimed.
