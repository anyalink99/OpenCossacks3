# Game sound source script properties

`SoundProperties.pas` exposes 33 editable callbacks over borrowed live sound
handles and their native sound sources. `SoundProbe.dpr` keeps every selected
Pascal symbol for the pinned compile. Do not construct, copy as owning records,
or free the borrowed views. Source methods such as radius and cone updates
retain native sound engine boundaries; local exception bodies compile exact
call identities but are not installed. The handle/source lifetime remains
native-owned.

Reproduce the exact baseline with the experiment verifier, then build the
complete mixed EXE per CONTRIBUTING.md. An intentional source edit needs an
isolated sound script fixture or owned runtime playback exercise before
changed behavior can be claimed. That edit/behavior stage is pending.
Replacing the remaining original image dependency requires source ownership
and lifecycle proof for the native sound engine methods and manager.
