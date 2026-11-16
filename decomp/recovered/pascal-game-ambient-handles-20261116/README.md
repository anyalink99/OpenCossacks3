# Ambient sound handle services

`AmbientHandles.pas` installs two script callbacks: find an ambient thread by
name and select its active sound by name. The ambient root, submanager, manager,
thread, sound collection and sound item are borrowed native-owned views. The
source does not allocate, copy as owner, or free them.

The root accessor and ambient manager/collection/thread methods remain native
boundaries. The selection callback handles null and missing names; the actual
playback or state change is owned by the native thread method. Eliminating that
dependency requires a recovered thread implementation and an owned runtime
behavior test, outside this byte-exact callback increment.

Edit the Pascal source, reproduce the stage proof, then run
`python decomp/decomp.py mixed build --project recovered` and an owned asset
runtime test to demonstrate the changed behavior. The full EXE and edited
behavior stages have not yet been executed for this increment.
