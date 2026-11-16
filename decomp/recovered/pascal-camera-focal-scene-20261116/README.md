# Camera focal and scene scale script APIs

Edit `CameraFocalScene.pas` for these five 32-bit Delphi `stdcall` callbacks.
`TCameraView` is a borrowed layout for offsets `0CC`, `0D0`, `350`, `354`,
and `360`; the engine owns the object. Its compiler VMT is not installed and
does not authorize construction, copying or freeing. Root/manager lookup and
the frustum manager lookup and scene-scale setter methods remain native
dependencies. `TFrustumManagerView` is also borrowed; the source reads its
quadrangle at offset `0E8`. Connect any
already accepted implementation through explicit symbols with link proof in
a later dependency step.

After editing, run the guarded stage `verify.py`, then the whole EXE checkpoint
through `tools/recovery_fast_validate.py`. Edited runtime behavior is pending.
