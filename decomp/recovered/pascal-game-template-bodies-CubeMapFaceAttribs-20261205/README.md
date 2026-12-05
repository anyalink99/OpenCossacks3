# Pbuffer cube-map target 0x578C44 (source revision, no byte credit)

`GB00578C44_P4a.pas` is round 228's unit (with its companion `GC00578C44_P4.pas` unchanged) where the attribute list the
routine passes to wglSetPbufferAttribARB is the initialized variable CubeMapFaceAttribs = (WGL_CUBE_MAP_FACE_ARB, 0, 0)
(identifier not evidenced, owner decision Q-DATA9-1; the routine writes the face into element 1). Eliminated
dependency: the `dep_008F7010` data stand-in. Behavior and source-edit tests: pending.
