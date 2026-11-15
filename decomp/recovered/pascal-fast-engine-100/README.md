# Spatial collision pairs, axes and custom bounds

Eight Pascal bodies /530 indexed bytes replace the exact native predicate and
field-update implementations. `SphereBoxOverlap` tests the native intersection
enum against Outside; circle predicates preserve original Single evaluation and
stack argument order. Rectangle/box predicates keep the common Single margin
parameter unused exactly as in the original callback ABI. AxisPositionX/Y read
the partition-selected coordinate from the owner's borrowed position pointer.
`SetBox` compares both vector3 bounds, clears contacts only on change, copies the
24-byte box and refreshes contacts only when enabled, custom-data mode1, mode0.

Views are borrowed prefixes, never allocated, copied as objects, finalized or
freed. Vectors3/4, matrices, boxes, rectangles and spheres are unmanaged records;
temporary record-return slots belong to the Pascal stack. The owner/partition/
matrix lifetimes, VMT and initialized data stay native. Native geometry helpers,
owner getters and accepted OriginalBounds/Sphere/Radius APIs are explicit code
bindings; anchors are not installed, and existing implementations earn no second
credit. Collision refresh/clear remain explicit boundaries.

The code supports editing predicates, axis selection and custom-box policy,
but current evidence proves only the unchanged full bodies. One aggregate full
EXE build is the integrating parent's task. Behavior fixtures, source-edit full
images, natural contacts and engine rendering are pending and unclaimed. Next
work can recover contact refresh once its dispatch-array ownership is established;
the deferred sphere-pair needs new stack-layout facts before another attempt.
