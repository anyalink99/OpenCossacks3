# Class metadata from compiled class witnesses, sixty-first route (XLightShader shaders, trigger event, particle item, movement path)

Versioned follow-up of [class-metadata-witness-37-20261207](../class-metadata-witness-37-20261207/README.md) (installed
in main): the same witness compile, gates, rules (Q-CORE14-1, the Q-CORE14-2 alternative, the route-35 parser fix, the
route-36 filler kind, the route-37 indexed element items), bindings, emitter and replay; chunk prefix
`class_metadata_witness_61a/`, measurement variables `CW61_*`. The route adds declarations only. It is a sibling of
ANON17's sixtieth route (XManager.TXEditManager): it neither contains nor needs that route's declarations, so the two
can be installed in either order. Skeleton and declarations: `.local/wave13/ANON17` lab scripts (C:/Temp/w14-ANON17-lab)
`w60/mkw61.py`, `w61/mkdecl61a.py` (with `w61/spec61a.py`), `w61/mkdecl61b.py`, `w61/mkdecl61c.py`, `w61/mkdecl61d.py`,
`w61/pins61.py`. Class list agreed with META16 (META16/claims.md: ANON17 families and the route-49 candidates taken over
on the coordinator's order of 2026-12-08).

## Declarations

* **XLightShader** (batch a):
  * TXDynamicUniform ($48, IDR method prefix): FIndex (+4) and FValue (TMatrix, +8) after the XML attributes 'UIndex' /
    'UValue.0..3' of its load routine 0x858BA4; identity matrix copy in Create, 64-byte stream write.
  * TXDynamicUniforms ($C): FItems (TPersistentObjectList) and FData (Pointer; identifier not evidenced; role from code:
    the reference the OSWAnimatedSprite routine 0x7F83C8 stores).
  * TXShaderUniform ($5C): FShader (the owning TXCustomShader: AddUniform 0x859DE4 passes its Self), FUniformType (Byte,
    width typing (A): the 'type' attribute, sut1i .. sutMat4f, no TypeInfo), FName (InitTable), FValue (TMatrix),
    FStatic / FRandom / FAbsMatrix / FBindOnStart / FBoneMatrices after their XML attributes, FLocation (identifier not
    evidenced; role from code: the GLSL uniform location).
  * TXCustomShader ($60, detached class TypeInfo 0x857E8C, Q-META11-1): 23 fields by the record's PropInfo field
    accessors (VertexProgram, FragmentProgram, ShaderRegisters with the new set TXShaderRegisters of TXShaderRegister
    (enumeration TypeInfo 0x857B48), UsedTexLevels, the file names, TangentSpace, BoneMatrices(Count), Decal, Applied,
    the eleven UL* uniform locations); FProgramHandle by code (B2: TOSWContextHandle for TOSWProgramHandle), FUniforms,
    FChanged, FReady by code (identifier not evidenced; role from code).
  * TXCustomShaderEnv ($94, detached class TypeInfo 0x857C74, no properties): the shader register values, named after the
    GLSL uniforms that the register binder 0x859EB4 feeds from them (shadowColor .. postProc; GL entry points identified
    by their slot order glUniform1f .. glUniformMatrix4fv); items in TXLightShader.Create (other class method), the
    TXLightShader routine 0x85AE2C and the binder.
* **XTrigger.TXTriggerEvent** (batch b; RTTI): eight published properties (enumerations TXTriggerEventType,
  TXTriggerEventMode); FElapsedTime / FTickCount with the names of GLScene's TTimeEvent (fork evidence: GetDisplayName
  0x860B60 formats exactly TTimeEvent's ' (OneShot ST=%g)' / ' (Continuous ST=%g ET=%g)' / ' (Periodic ST=%g ET=%g
  P=%g)'; Tick 0x860DFC and DoEvent 0x860DC0 follow TTimeEvent.Tick / DoEvent).
* **XSedimentInterface.TXParticleItem** (batch c; RTTI, new declaration unit): 23 published properties (enumeration
  TXBillboardType), FCreatingCubeStart / FCreatingCubeEnd / FMoveDirection after the XML elements of the load routine
  0x595078, FInitialMoveDirection (identifier not evidenced; role from code).
* **OSWMovement.TOSWMovementPath** (batch d; RTTI): seven published properties (enumeration OSWObjects.TLineSplineMode);
  the other fields with the names of GLScene's TGLMovementPath (fork evidence: the filer routines 0x604C74 / 0x604D7C
  keep WriteToFiler / ReadFromFiler's order; TravelPath 0x6056D8); B2 FPathLine (TOSWLines), the three spline controls
  (TCubicSpline).

## Not taken

* XLightShader.TXLightShader: its shader-ID stack (+$9C count, +$A0..+$BF) is reached only through
  `[Self + count * 4 + $9C]`; the route-37 indexed element form needs a declared record element type, an Integer
  element is not covered (would need a coordinator decision on a scalar element form).
* XTrackPoint.TXTrackPoint / TXTrackPointPointInfo: no unit evidence (no RTTI, IDR prefix, segment or detached TypeInfo).

## Naturalness-audit list (new)

Width typing (A): TXShaderUniform.FUniformType, TXCustomShaderEnv.FFogMode (Byte). Descriptive role names (identifier not
evidenced; role from code): TXDynamicUniforms.FData, TXShaderUniform.FShader / FLocation, TXCustomShader.FUniforms /
FChanged / FReady, the TXCustomShaderEnv fields, TXParticleItem.FInitialMoveDirection. GLScene fork names:
TXTriggerEvent.FElapsedTime / FTickCount, TOSWMovementPath's non-published fields. B2: TXCustomShader.FProgramHandle,
TOSWMovementPath.FPathLine and spline controls.

## Selection

50 bytes in 8 classes, measured on INTEG15's guarded inventory C:/Temp/integ15/inv-pack-6 (main 6fd6f73a4, 5,618,162)
from the clone (local main 6fd6f73a4 merged):

| Class | Bytes | Rows |
| --- | --- | --- |
| XSedimentInterface.TXParticleItem | 4 | InstanceSize 0x5944A4 |
| OSWMovement.TOSWMovementPath | 4 | InstanceSize 0x6043B4 |
| XLightShader.TXCustomShaderEnv | 22 | InstanceSize 0x857C34, class name 0x857C5C (18) |
| XLightShader.TXDynamicUniform | 4 | InstanceSize 0x857CC4 |
| XLightShader.TXDynamicUniforms | 4 | InstanceSize 0x857D24 |
| XLightShader.TXShaderUniform | 4 | InstanceSize 0x857DB4 |
| XLightShader.TXCustomShader | 4 | InstanceSize 0x857E24 |
| XTrigger.TXTriggerEvent | 4 | InstanceSize 0x85FAE8 |

The classes' other header rows are already owned. discover: 984 witnessed classes, 847 accepted; discover --check passed; tests 194/194.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
