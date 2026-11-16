# Camera track smoothing properties

Edit `CameraTrackSmoothing.pas` for track smoothing step, interval and
acceleration callbacks. The root, manager and item are borrowed views of
engine-owned objects; never construct, copy or free them as owning objects.
Native track lookup remains unresolved. Reproduce an edit by running stage
`verify.py` under the VA claim, then build the full mixed EXE; game behavior
of an edited input has not been tested.

`SmoothMoveStepInterval`, `SmoothMoveStep`, `SmoothLocalMoveStepInterval`,
`SmoothLocalMoveStep`, and `AccelerationFactor` occupy offsets `24`, `28`,
`2C`, `30`, and `3C` in the borrowed item. Four callbacks assume the named
track exists; only the local move step callback checks a nil track pointer.
