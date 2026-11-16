# Camera depth and dynamic DOF script callbacks

Edit `CameraDepthDof.pas` for these four `stdcall` APIs. `TCameraView` is a
borrowed view with `DepthOfView` at native offset `0A4` and `DynamicDOF` at
`364`; the engine owns its lifetime. Root lookup, camera-manager lookup and
the native depth setter remain explicit dependencies. No owning allocation,
managed copy or free is valid through this view. The next dependency step is
to connect already accepted implementations by explicit native symbols where
available and prove the resulting link.

Run the stage `verify.py` under the guarded recovery workflow after editing
source, then validate the whole EXE with `tools/recovery_fast_validate.py`.
Runtime behavior of an edited callback is not yet tested.
