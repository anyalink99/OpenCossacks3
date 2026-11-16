# Camera script absolute directions

Four DWS `stdcall` callbacks read the engine-owned camera's left and forward
vectors, with sign reversal for right and backward. The source describes the
borrowed camera and root layouts; it does not own either object. The root and
camera-manager lookup remain native bindings at `00705944` and `00710280`.

The fresh Delphi compile, MAP, complete CFG, ABI and relocation replay proof
is produced by `verify.py`. The installed `project.json` layer uses these
editable Pascal bodies. An edited full EXE and runtime camera motion remain
unverified until the aggregate checkpoint and a separate behavior run.
The fresh `camera_contract.py` probe passed 105 layout checks across three
existing camera units; the new borrowed view is separately checked by this
stage's compiled VMT extent and exact native field accesses.
