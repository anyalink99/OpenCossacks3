# Camera progress and wheel script APIs

Edit `CameraControls.pas` for thirteen `stdcall` callbacks. `TCameraView` and
`TCameraControlView` are borrowed views of engine-owned objects; progress is
at camera offset `31E`, and the wheel flags are at control offsets `116` and
`117`; mouse speed/factor are at `10C` and `110`. Do not construct, copy or
free these views as owning classes. The script root and camera-manager lookup
and three control setters remain native dependencies; a later
dependency step can connect accepted implementations through explicit symbols
with link proof.

`SetCameraEventWheelDelta` at `00601060` remains native: the current Pascal
probe did not match its branch and floating-point stack layout. This stage
does not claim that callback. The next step is a focused source experiment
for its signed delta, followed by strict full-body proof.

Run the guarded stage `verify.py` after a source edit and then the aggregate
full EXE checkpoint. Edited input behavior in game is pending.
