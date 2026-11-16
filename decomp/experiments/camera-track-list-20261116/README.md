# Camera track list helpers

Four DWS callbacks access a borrowed native track list manager. Fresh Pascal,
MAP, complete CFG, ABI and link replay proofs run in `verify.py`. Native root,
manager, and list methods remain explicit boundaries. Edited runtime behavior
and a full mixed EXE build remain separate checks.
The fresh `camera_contract.py` probe passed 105 checks for existing camera
types. `GetCameraTrackListCount` preserves the native undefined result if the
track manager is nil; callers must ensure the manager exists.
