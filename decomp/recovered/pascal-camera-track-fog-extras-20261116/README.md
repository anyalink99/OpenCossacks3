# Camera track lookup and dynamic fog

Edit `CameraTrackFogExtras.pas` for four named track/list callbacks and four
dynamic fog setters. Root, manager, track and camera classes are borrowed
native-owned views; do not allocate, copy or free them as owning objects.
Track lookup, index and point operations remain native boundaries. Guarded
`verify.py`, `camera_contract.py`, then a full mixed EXE checkpoint are the
reproducible edit path. Edited behavior in the game is not yet tested.
