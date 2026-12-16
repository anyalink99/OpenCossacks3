# XSound Source Cache and Emitter Control

[XSoundControls.pas](../../recovered/pascal-xsound-controls/XSoundControls.pas) installs nine methods totaling 318 unique bytes. The layer wires sample selection, cache reset on name or library change, emitter lookup, and forwarding of playing, mute, and pause commands. [Proof](proof.json) holds both CFG bounds, MAP, RTTI, sizes and offsets, relocations, and exact replay. Calls between the four source methods and five sound-volume methods bind to installed addresses.

The source borrows the library and sample. Its strings remain managed AnsiStrings, and changing the reference or name clears the sample cache and sets the changed flag. The sound volume requests the emitter from the Behaviours collection, which manages its lifetime. These views are intended for accessing engine instances. Global library lookup, sample collection lookup, emitter lookup or creation, and internal emitter state transitions remain native-boundary dependencies.

After editing the source, update proofs and build the [full EXE](../../recovered/README.md). In an isolated game snapshot, test changing library and name, resolving present and missing samples, and playing, mute, and pause. Trial edit and game runtime are not yet verified.
