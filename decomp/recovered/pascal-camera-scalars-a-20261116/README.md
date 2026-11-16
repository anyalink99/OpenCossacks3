# Camera script scalar property callbacks

Edit `CameraScalarsA.pas` for the eight script callbacks. Camera and info-manager
types are borrowed class views of native-owned objects. Their VMTs and layouts
are used only to compile exact field accesses; do not create, free, or copy
them as owning instances. `GetDMScriptRoot`, both manager lookups, and the
bounded-mode method remain native dependencies because their implementations
are outside this batch. The next dependency step is to bind any already
accepted implementations through explicit symbols and prove that link.

The callbacks use 32-bit Delphi `stdcall`. Rebuild and prove an edit using the
guarded `decomp/experiments/camera-scalars-a-20261116/verify.py`, then run the
whole EXE checkpoint in `tools/recovery_fast_validate.py`. Runtime behavior
of an edit to these callbacks is pending.
