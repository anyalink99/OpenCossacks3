# XSound Sound Source Parameters

Nine sound-volume getter methods are installed from [Pascal views](../../recovered/pascal-xsound-more/XSoundMore.pas): 183 unique bytes. [Proof](proof.json) verifies published RTTI property identification, full native and Delphi CFG, relocations, and replay. Field types and offsets are checked against `TOSWBaseSoundSource` RTTI and a separate Delphi ABI probe; native object sizes are confirmed via VMT. The shared `GetSource` call binds to the previously installed and proven method.

The native `ConeOutsideVolume` getter reads the `OutsideConeAngle` field at offset `$2C`, even though the `ConeOutsideVolume` field sits at `$30`. The source preserves the observed behavior; fixing it would require a separate task and behavioral test.

Both views are borrowed and must not be allocated or freed as native objects. Carrier method `GetSource` is a compilation boundary whose body is not installed: calls route to the previously proven native getter. The engine owns the objects and resources; setters, audio playback, and lifecycle remain native. After editing, use the [full build path](../../recovered/README.md) and test reading parameters on your own isolated instance. Source-edit and runtime tests for this batch were not run. Next step: independently verify related setters and lifecycle.
