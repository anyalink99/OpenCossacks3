# Sound manager factors

`SoundFactors.pas` installs four script callbacks for reading and setting the
sound manager height and scale factors. `TScriptRootView`, `TSubManagerView` and
`TSoundManagerView` are borrowed pointers into native-owned state. Their field
offsets and the sound manager view size are proved by the carrier compilation;
they are never allocated, copied as owning records or freed by this layer.

The retained boundaries are `GetDMScriptRoot` and four native sound manager
methods. Source edits to these callbacks can be checked with the stage verifier,
then with `python decomp/decomp.py mixed build --project recovered` and an owned
asset/runtime test. The full EXE and edited behavior stages remain pending.
Replacing the native sound manager and demonstrating natural playback require
separate source ownership and behavioral evidence.
