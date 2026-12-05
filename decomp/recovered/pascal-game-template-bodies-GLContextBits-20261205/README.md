# frmConfig GPU test 0x8EC7A8 (source revision, no byte credit)

`GB008EC7A8_OUT5.pas` is round 318's unit (with its companion `GC008EC7A8_OUT5.pas` unchanged) where the two context
settings the test reads are GLScene's tables cColorDepthToColorBits (24, 8, 16, 24, 64, 128) and
cDepthPrecisionToDepthBits (24, 16, 24, 32) with the enumerations TGLColorDepth/TGLDepthPrecision (names, types and
values from GLScene.pas, TGLSceneBuffer.SetupRCOptions, which the routine follows; GLScene declares the tables locally,
here they are unit-level, see the experiment README). The test takes the default entries. Eliminated dependencies: the
`dep_008FB9C4`/`dep_008FB9DC` data stand-ins. Behavior and source-edit tests: pending.
