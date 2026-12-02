# Initialized DATA globals, batch 8: typed constants of the base Pascal layer from its fresh compile

Batch 7's code ([initialized-globals-7-20261202](../initialized-globals-7-20261202/README.md), itself batch 5's
compiled-data-values route without `object`/`class` bindings) applied to the base Pascal layer `pascal`
(`manifest['pascal']`, module legacy-layer-0: Cossacks.dpr, OSWGeometryBB, OSWPersistentClasses, ...), which
compiled-typeinfo-tails' `plan.layers` does not list. plan.py differs from batch 7 only in `layers` / `compile_layer`:
the base layer's settings under the key `pascal#<sha256[:12]>`, compiled by the accepted carrier compiler
(`recovery_carriers.compile_workspace`, profile None = `fixed_image.compile_pascal`, the producer of this layer) with
fixed_image's own defaults made explicit (`pascal`, `Cossacks.dpr`, `Cossacks.exe`); the detailed MAP fixes each
object's extent as in batch 5. No owner record of another family (placements.json `{}`).

## What this batch owns (proof tree, INTEGRATION.md)

The typed constants of their real declaring units, each read by an installed body of the layer through a pinned
patch, values from the fresh compile (native bytes only compared):

| Object (unit, reader) | VA | Bytes |
| --- | --- | ---: |
| `OSWGeometryBB.cBBPlans: TPlanBB` (SetPlanBB) | 008F4D50 | 96 |
| `OSWGeometryBB.cDirPlan: TDirPlan` (SetPlanBB) | 008F4DB0 | 24 |
| `OSWPersistentClasses.cListBegin: TValueType = vaList` + DATA fill `8D 40 00` (TBinaryWriter_WriteListBegin) | 008FB458 | 4 |
| `OSWPersistentClasses.cListEnd: TValueType = vaNull` (TBinaryWriter_WriteListEnd) | 008FB45C | 1 |
| **total** | | **125** |

Not covered: the 4 B at 0x8F4D4C in front of cBBPlans (no reader); everything of the layer that other families
already own. Source-edit and runtime stages are pending; full-EXE checkpoint pending.
