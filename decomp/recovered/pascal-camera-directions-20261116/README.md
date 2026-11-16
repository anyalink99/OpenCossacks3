# Camera direction script callbacks

Edit `CameraDirections.pas` to change the four script callbacks. `TCameraView`
is a borrowed view of an engine-owned object; its vector fields are at native
offsets `1A8` and `1B4`. Do not allocate, free or copy it as an owning type.
`TScriptRootView.SubManager` is likewise borrowed. `GetDMScriptRoot` and
`GetCameraManager` remain explicit native boundaries. The caller supplies
three writable `Single` references with 32-bit Delphi `stdcall` ABI.

Run `decomp/experiments/camera-directions-20261116/verify.py` through the
guarded recovery runner after an edit. The source change to full EXE path is
`tools/recovery_fast_validate.py` with an aggregate publication-window claim.
An edited runtime camera scenario has not been checked.
