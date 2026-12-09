# Class metadata witness, route 82 (FREE20, wave 14)

Route 82 is a versioned copy of route 81 (`class-metadata-witness-81-20261209`, FREE20) that adds declarations only.
Every gate, rule and test of route 81 is unchanged. Chunk prefix: `class_metadata_witness_82a/`. Measurement
variables: `CW82_*`.

## Declarations (batch a)

- `OSWMovement.TOSWMovement` ($30, parent TOSWBehaviour, RTTI unit name)
  - Published field accessors: Paths, AutoStartNextPath, ActivePathIndex.
  - +$18..+$2C: six `FUnknown<OFF>: Integer`. The constructor 0x605958 only zeroes them; their role is not evidenced.
  - The ActivePath accessors are installed bodies.
- `XBehaviours.TXTLFAnimationBehaviour` and `TXTLFAnimationChildrenBehaviour` ($1C each, parent TOSWBehaviour)
  - `FObjects: TPersistentObjectList` and `FMatrices: TMatrixList`: the constructor creates them, the destructor frees
    them, Assign assigns them, and the update routine pairs object i with matrix i.
  - Published TLFObject.
  - `FLastIndex: Integer`: the constructor and Assign set it to -1. The update routine compares it with the TLF
    object's actor value (+$A4 -> +$B4), then stores and applies the new value.
  - The names are descriptive: identifiers are not evidenced; the roles come from code.

## Declarations (batch b)

- `XBehaviours.TXMoveRotateWaveBehaviour` ($7C, parent TOSWMovement)
  - Each own field is named F + the XML attribute literal that the XML read routine 0x61C5F4 and the XML write
    routine 0x61D08C use with it. This follows the route 18 precedent.
  - Single: PitchAngle .. WaveTimeZ and OffsetTime.
  - Byte: WaveSinCosX/Y/Z and MovementPathPosition/Scale/Rotate.
  - Boolean: Enabled and ForceMatrixOnDestroy.
  - String: the three OnState* fields.
  - Types come from the access widths, the attribute helpers, the binary stream routines and the InitTable.

## W67-2 type stubs (AUDIT)

The stubs below are PropType names only. They have no declarations.json entry and give no credit. Discover observes
them as "bad" in this route only; a later full declaration must replace each stub.

| Stub | Unit (evidence) | Parent |
|---|---|---|
| `TOSWMovementPath` | OSWMovement (RTTI unit name) | TCollectionItem |
| `TXGameObject` | XGameObject (RTTI unit name) | TOSWBaseSceneObject |

The five stubs inherited from route 81 remain in place.

## Measured, not declared (FREE20/NEXT.md)

- **TXRayCastBehaviour, TXPlayer, TXPlayers, TXProgressPlayers, TXArmy, TXArmies.** Their X spans cannot be proved
  by foreign_filler.

## Selection

Discover on inv-pack-8 gives 80 B. This route is stacked on route 81, which is stacked on route 80 and its revisions.
- 64 B come from routes 80 and 81.
- **16 B are new:** the InstanceSize of TOSWMovement (0x604630), TXMoveRotateWaveBehaviour (0x612414),
  TXTLFAnimationBehaviour (0x612D6C) and TXTLFAnimationChildrenBehaviour (0x6130C4). Claim d6c0a3f0.

Full EXE checkpoint, source-edit and runtime stages are pending, as for every class witness route.
