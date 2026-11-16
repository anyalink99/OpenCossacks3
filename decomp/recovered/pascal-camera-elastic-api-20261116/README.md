# Camera elastic API

Edit `CameraElasticApi.pas` for fifteen camera elastic script callbacks: distance,
raycast flags, move and rotation factors, target angle, distance and object.
Root, camera manager and game objects are borrowed native-owned views; do not
allocate or free them here. Native manager lookup, object handle validation and
camera methods remain explicit boundaries. Guarded `verify.py` and the fresh
camera contract check the byte baseline and layouts. A full mixed EXE checkpoint
and edited game behavior remain pending.
