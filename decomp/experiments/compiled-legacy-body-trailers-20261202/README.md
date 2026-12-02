# Body trailers of the base Pascal layer from its fresh compile

[compiled-body-trailers-20261201](../compiled-body-trailers-20261201/README.md) (batch 2's discover.py, physical.py
and verify.py) for the one installed layer its plan does not list: the base Pascal layer `pascal`
(`manifest['pascal']`, module legacy-layer-0: Cossacks.dpr with OSWGeometry, OSWGeometryBB, OSWCollection, OSWScene,
OSWVectorTypes, OSWPersistentClasses ...). compiled-typeinfo-tails-20261130's `plan.layers` iterates only
`manifest['pascal_layers']` with origin recovered_pascal, so no literal/trailer/head/data family has ever read the
pools of these 161 bodies. Batch 1 of the literal pools listed 0x4C457C ('%s[%d]') under "layer not compilable by
the plan".

Differences, all in [legacy.py](legacy.py) and two call sites:

* **Layer**: the base layer's settings (without functions/module/claim/skipped), key `pascal#<sha256[:12]>`.
* **Fresh compile**: the accepted carrier compiler `tools/recovery_carriers.py` `compile_workspace` (profile None =
  `fixed_image.compile_pascal`, the producer of this layer) with fixed_image's own defaults made explicit
  (`source_directory` 'pascal', `entry_point` 'Cossacks.dpr', `output_image` 'Cossacks.exe'); accepted only when every
  installed body with a pinned link-proof identity (`compiled_va`, `compiled_sha256`) is reproduced.
* Chunk prefix `compiled_legacy_body_trailers_31/`, module/spec names.

Anchor, piece, value, emission and checks are unchanged: the maximal unowned run that starts exactly at an installed
body's native end, inside one opaque read, ending on a four-byte boundary, whose bytes at the compiled body end of
the fresh compile equal the native bytes.

## What it owns

**10 pieces, 82 B** (proof tree, see INTEGRATION.md): the read-only constants of the OSWGeometry routines after
their code (Single 1.0 / 0.0, the Extended constant of SegmentSegmentClosestPoint, with their fill) and the
AnsiString literal pool of TOSWCollectionItem_GetNamePath ('%s[%d]' with its fill and zero tail):

| VA | bytes | after |
| --- | ---: | --- |
| 004A510C | 4 | InvertMatrix |
| 004A5214 | 4 | AnglePreservingMatrixInvert |
| 004A5ACC | 8 | PointSegmentClosestPoint |
| 004A5D85 | 19 | SegmentSegmentClosestPoint |
| 004A5E68 | 4 | NormalizeQuaternion |
| 004A7584 | 8 | RayCastPlaneIntersect |
| 004A76E4 | 8 | RayCastTriangleIntersect |
| 004A77F2 | 6 | RayCastSphereIntersect |
| 004A7C68 | 4 | IntersectLinePlane |
| 004C457B | 17 | TOSWCollectionItem_GetNamePath |

Source-edit and runtime stages are pending; full-EXE checkpoint pending.
