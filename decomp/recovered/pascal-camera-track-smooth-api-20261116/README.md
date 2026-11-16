# Camera track smoothing API

Edit `CameraTrackSmoothApi.pas` to change six `stdcall` callbacks for the track
smooth flag and move times. Root, manager and item classes are borrowed views of
engine-owned storage; never allocate, copy or free them as owning classes.
`Smooth` occupies item offset `20`. Manager and named item lookup and the time
methods remain native. The original three getters leave their result undefined
if the manager exists but the named item does not; callers must ensure that the
item exists. Run guarded stage `verify.py`, then the full mixed EXE checkpoint
for an edit. Edited game behavior is pending.
