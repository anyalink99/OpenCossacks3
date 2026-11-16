# Camera track list helpers

Edit `CameraTrackList.pas` for track list clear, delete, count and add callbacks.
The root and track manager are borrowed engine-owned objects. Do not allocate,
copy or free these views as owning objects. All list mutation and count methods
still resolve to native code through explicit symbols. To reproduce an edit,
run `verify.py` under a shared claim and then rebuild the full mixed EXE;
behavior of edited calls in game is untested.

`GetCameraTrackListCount` has an undefined result when the native manager is
nil; the original body leaves its return register uninitialized. Call it only
after the camera track manager exists. This stage preserves that behavior to
keep the exact Pascal/CFG/ABI proof.
