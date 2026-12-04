# Real unit XObjectEffect for one accepted body (source revision, no byte credit)

`XObjectEffect.pas` declares the unit's first four classes in their native order, TXAlphaFadeAnimationEffect (VMT
0x6C8650), TXZBufferEffect (0x6C87CC) and TXLifeColor (0x6C88FC) as type stubs and TXLifeColorEffect (0x6C897C,
parent OSWScene's TOSWObjectPrePostEffect, size 0x144) with its complete field layout, and implements one accepted
body: the effect's callback registration 0x6CDC44 (pascal-object-life-20261116) as TXLifeColorEffect.AddCallback.
The layout evidence (constructor, Assign, the OpenGL state save/restore, the stream and XML writers/readers of the
accepted rounds 73, 75, 91, 96, 143, 150 and pascal-object-life) is listed in the unit header. Names: the attribute
names of the class's XML writer for the saved fields; the runtime fields 68..13C, the two flag-set types and the
method name are descriptive (they do not reach the image). Lab check: InstanceSize 0x144 (TOSWObjectPrePostEffect
0x10).

Anonymous TypeInfo: one number per class declaration, in declaration order: TXAlphaFadeAnimationEffect `.1`,
TXZBufferEffect `.2`, TXLifeColor `.3`, TXLifeColorEffect `.4`, then the callbacks field's `array of TNotifyEvent`
`.5` (0x6C890C, element TNotifyEvent, unit XObjectEffect), measured in the compiled image. AddCallback's SetLength
references `.5`; a compiled-typeinfo-tails batch then owns the record.

Companion units:
* `OSWScene.pas`, `OSWCollection.pas`, `OSWMisc.pas`, `OSWPersistentClasses.pas`, `OSWVectorTypes.pas`: unchanged
  copies of the OSWLensFlare revision's (TOSWObjectPrePostEffect, TOSWBaseSceneObject with its complete layout,
  GLScene's TPersistentObjectList, TVector/TAffineVector).
* `OSWTexture.pas` (new for this layer): GLScene's TBlendingMode and TFaceCulling (TypeInfo 0x4E87CC/0x4E8844 names
  OSWTexture and the elements).

Eliminated dependencies: pascal-object-life's borrowed view TLifeEffectView for this body. Remaining: the unit's
other routines (their rounds), the later classes of the unit, the published interfaces and the members of the three
stub classes. Behavior and source-edit tests: pending.
