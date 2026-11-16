# Camera focal and scene scale callbacks

Five DWS callbacks read and change focal length bounds/power and scene scale,
and read the frustum quadrangle from its native manager.
The camera view is borrowed from the engine. Fresh Pascal/MAP/CFG/ABI/native
ownership and relocation replay are checked by `verify.py`. Root lookup,
camera-manager lookup, the frustum-manager lookup and two scene-scale setters remain explicit native
boundaries. The full EXE and edited runtime behavior await the aggregate
checkpoint.
The fresh `camera_contract.py` run passed 105 layout checks across three
established camera units; this stage separately proves both borrowed views.
