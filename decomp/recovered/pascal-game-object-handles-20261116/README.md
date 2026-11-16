# Game object camera collision flag

`GameObjectHandles.pas` recovers the getter and setter used by the game script API
for camera collision. `HandleProbe.dpr` keeps their actual Pascal symbols for a
reproducible Delphi 7 compile and MAP. The source type describes only the
borrowed prefix through `CollisionData` at offset `98`; the live game object and
collision child remain native-owned. Never allocate, copy as an owning record,
or free either view. The `is TXSpaceChildView` check uses the retained native
class cell. The native script runtime, handle validation, `System.@IsClass`, and
collision child methods are explicit retained boundaries; the local exception
bodies serve only to compile those bindings and are not installed or credited.

Edits to the flag logic are supported in this source. Run the experiment
`verify.py` for the exact baseline, then the mixed full EXE build in
CONTRIBUTING.md. An intentional source edit requires a new full-image check and
an isolated script callback fixture or owned runtime exercise before its changed
behavior can be claimed. That edit/behavior stage is pending. Further removal of
the original image dependency requires source ownership for the retained runtime,
handle validator, class VMT/data cell, and child methods; those are separate
unaccepted contracts.
