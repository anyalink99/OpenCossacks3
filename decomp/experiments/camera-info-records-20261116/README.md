# Camera restriction and free rotation records

Four DWS callbacks expose the engine-owned camera's restriction and free
rotation parameter records. The Pascal source uses borrowed views at offsets
`1F0` and `24C`; it does not allocate or free the camera. Fresh compilation,
MAP, complete reachable CFG, ABI, native ownership and relocation replay are
checked by `verify.py`. The root, camera-manager lookup and native restriction
setter remain explicit boundaries. Whole EXE and edited runtime validation
remain pending an aggregate checkpoint.
The fresh `camera_contract.py` probe passed 105 layout checks across three
established camera units; this stage separately proves its borrowed view.
