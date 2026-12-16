# Borrowed Sound Volume Views

Three installed Pascal getters return the existing sound source and attenuation radii: 61 unique bytes. [Proof](proof.json) links the methods to published `TXSoundVolume` RTTI, native function bounds, and full CFG/relocation/replay. A Delphi ABI probe checks pointer width and fields at offsets `$18`, `$4C`, and `$50`; native class sizes are checked against their VMTs. Original objects and their lifetimes remain owned by the engine.

`TVolumeView`, `TEmitterView`, and `TSourceView` are borrowed partial views only: they must not be allocated, copied, or freed as full native objects. Method `GetEmitter` in the carrier serves only as a compiler boundary; its body is not installed. The call binds to the native getter established by `SoundEmitter` RTTI. The returned source is also borrowed. Initialization, radius changes, audio resources, and other methods remain native dependencies.

To edit a getter, modify [XSoundProbe.pas](../../recovered/pascal-xsound-view/XSoundProbe.pas), update proofs, and build the [full EXE](../../recovered/README.md), then verify reading radii on your own isolated game instance. Actual source-edit and runtime checks have not yet been performed. Next step: prove emitter/source lifecycle and related setters without assuming ownership from a single offset.
