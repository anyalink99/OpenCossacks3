# Camera track controls

Edit `CameraTrackControls.pas` for five `stdcall` callbacks. The camera,
track manager, submanager and root classes are borrowed engine-owned views;
do not construct, copy or free them as owning objects. `CurrentIndex` is at
track offset `34`, `ListEnabled` at `38`, and `IsMovingToPosition` at camera
offset `164`. Native manager lookups and track setters remain dependencies.

Run the stage `verify.py` under a shared VA claim, then build the full mixed
EXE and compare it with the pinned baseline. Behavior of edited inputs in the
game remains untested.
