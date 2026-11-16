# Camera progress and mouse wheel controls

Thirteen DWS callbacks read or change camera progress, mouse-wheel options,
mouse speed/factor, camera handles and event distance.
Fresh Pascal/MAP/complete CFG/ABI/native ownership and relocation replay are
checked by `verify.py`. The camera and control views borrow engine-owned
objects; root and camera-manager lookup plus three control setters remain
native boundaries. The full
EXE and edited runtime behavior require separate aggregate verification.
The fresh `camera_contract.py` probe passed 105 layout checks across three
existing camera units; borrowed view ownership still requires care.

`SetCameraEventWheelDelta` at `00601060` is deferred: the 139-byte native
body did not match the probe's compiler body (`body_size_differs`, 141 bytes).
The native branch and floating-point stack layout need a separate source
investigation. It has no source credit in this stage.
