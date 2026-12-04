# Source revision: TXLifeColorEffect.AddCallback in its real unit XObjectEffect

No byte credit. The accepted row 0x6CDC44 (object-life-20261116, 74 B, `LifeFrames.TLifeEffectView.AddCallback`, the
life colour effect's callback registration on the borrowed view TLifeEffectView) moves into one revision layer whose
unit is the real XObjectEffect with its first four classes in native order: TXAlphaFadeAnimationEffect,
TXZBufferEffect and TXLifeColor as type stubs and TXLifeColorEffect with its complete field layout (see
[the unit README](../../recovered/pascal-game-template-bodies-XObjectEffect-20261204/README.md)). The builder is
round 315's (as in the OSWLensFlare revision) with the names changed; verify.py is that revision's verifier with
COUNT/BYTES 1/74. The revised layer object-life-20261116 keeps its other 83 rows (a partial revision; source revision
v1 admits any recovered_pascal layer, as the OSWPak and OSWXOpenGL revisions did for save-replay-13 and
opengl-loader-57).

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.5` (0x6C890C: the callbacks'
`array of TNotifyEvent`, element type TNotifyEvent, unit XObjectEffect) with the native name; AddCallback's SetLength
references it. A compiled-typeinfo-tails batch then owns the record.

Bindings: none besides the System helpers by name (Length/SetLength of the dynamic array, the method-pointer copy)
and the TypeInfo object `.5`. Dry build: `0x6cdc44 74 ordinary full_pascal_exact` (runtime 2, TypeInfo objects 1,
pins 10).

Owner decisions used: B2 (FReachObj typed with TXGameObject's nearest declarable ancestor TOSWBaseSceneObject),
B3 (GLScene names: TPersistentObjectList, TBlendingMode/TFaceCulling of OSWTexture, ByteBool TGLboolean), Q-META6-1 A
(TXAlphaFadeAnimationEffect, TXZBufferEffect, TXLifeColor as type stubs). Behavior and source-edit tests: pending.
