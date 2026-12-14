# Class metadata from compiled class witnesses, route 202 (Niotid Wave 2)

Versioned follow-up of [class-metadata-witness-201-20261214](../class-metadata-witness-201-20261214/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix
`class_metadata_witness_202a/`, measurement variables `CW202_*`. No checker or evidence rule is changed.

## Selection

Discovered on the `d69003f07` inventory (`v10`), excluding all ranges owned by earlier Niotid batches
(Batch 1, Batch 2, Wave 1) and all ranges claimed by other actors on `origin/recovery-coordination`
(`excluded-reservations.json`):

- **108 B** across **27 classes** / **27 fields** (`100%` from `declarations`, all `vmt_header:InstanceSize`):
  - `TOSWBSoundEmitter`, `TOSWFOWRender`, `TOSWModLib`, `TOSWOGGVorbisFile`, `TOSWSilhouette`,
    `TXAnimationController`, `TXCoverManager`, `TXDecalManager`, `TXGameManager`, `TXGameObject`,
    `TXGuiListBox`, `TXLODProxyActor`, `TXLan`, `TXLanManager`, `TXMap`, `TXPHDR`,
    `TXPHDRToneMapShader`, `TXParticleCubeManager`, `TXPatternCollection`, `TXRayCastBehaviour`,
    `TXRecordManager`, `TXRenderShaderLODList`, `TXSeasonSet`, `TXStretchBrush`, `TXViewFrustum`,
    `TXWallConstructor`, `TXWaterShader`.
- Claim ID: `8acb599f-afd9-4a17-b39b-9469ea5c6d7d` (`--actor Niotid`).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
