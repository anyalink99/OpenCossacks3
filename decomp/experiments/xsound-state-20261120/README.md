# Sound Volume Emitter State

Seven methods reading and modifying the state of an emitter and its source are installed from [Pascal views](../../recovered/pascal-xsound-state/XSoundState.pas): 135 unique bytes. [Proof](proof.json) checks `TXSoundVolume` RTTI, source field types and offsets, native class sizes via VMT, Delphi ABI, full CFG, and byte-for-byte replay. The `GetEmitter` boundary is confirmed by published RTTI, while target source methods and the short state-reading helper are already recorded in the ledger.

Views are borrowed from the engine; they must not be allocated, copied, or freed as full objects. Carrier helper methods are compiler boundaries only and are not installed. The engine manages emitter and source lifetimes; starting/stopping sound, remaining setters, and resource handling remain native dependencies.

After modifying the source, update proofs and build the [full EXE](../../recovered/README.md); test mute, pause, random offset, and other modified scenarios in your own isolated game. Source-edit and runtime checks for this batch are pending. Next step: install related playback control methods and verify object lifetimes.
