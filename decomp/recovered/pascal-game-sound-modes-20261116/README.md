# Sound manager mode queries

`SoundModes.pas` installs the mute and pause mode getters for the five sound
groups. `TScriptRootView`, `TSubManagerView`, `TSoundManagerView` and
`TSoundEngineView` are borrowed views of native-owned objects. No allocation,
owning copy or destruction is permitted. The root accessor, engine lookup,
mode getter and RTL string comparison remain native dependencies.

The getters expose script-visible state but do not own the engine or implement
its mode storage. Eliminating these dependencies requires a source-owned sound
engine and a behavior test of natural playback and group transitions.

Edit the Pascal source, reproduce this stage's verifier, run
`python decomp/decomp.py mixed build --project recovered`, then use an owned
asset/runtime test for behavior changes. Full EXE and edited behavior have
not yet been executed for this increment.
