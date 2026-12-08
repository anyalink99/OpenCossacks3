# SpatialPairs100 (source revision layer): collision pair predicates

The accepted SpatialPairs100 unit of [fast-engine-100](../pascal-fast-engine-100/README.md) with the 11 pair predicates
that the collision dispatch table at 0x8FA6B4 also calls (before: template bodies of rounds 94/82) written as plain
interface routines next to the 5 accepted ones, plus the native binding `NativeBoxSphere` (0x4C5608). Every routine
calls the borrowed-view getters of TChild/TOwner and the native geometry predicates exactly as the native code does;
the margin variants take the Single `Margin` on the stack (unused by the rectangle/box/sphere-box tests, as natively).
Views stay borrowed prefixes (never allocated or freed). Supported edits: the predicate expressions; pending:
behaviour fixtures and source-edit full images. Experiment:
[game-template-bodies-SpatialPairs-20261208](../../experiments/game-template-bodies-SpatialPairs-20261208/README.md).
