unit XDScriptBehaviour;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XResource, OSWCollection, OSWFireFX, OSWGeometry, OSWPerlinPFX, OSWScene, OSWSerializer, OSWThorFX, XBehaviours, XGameObject, XParticleFX, XProject, OSWBehaviours, OSWParticleFX;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6D8954

function DScriptGetBehavioursCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall; // @addr $6DD5A0
function DScriptGetEffectsCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall; // @addr $6DD5EC
function DScriptGetBehaviourUniqueItem(const classname: AnsiString): Boolean; stdcall; // @addr $6DD638
procedure DScriptBehaviourDestroy(behaviour: Integer); stdcall; // @addr $6DD66C
function DScriptBehaviourCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DD688
function DScriptBehaviourCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DD738
procedure DScriptBehaviourClear(gohnd: Integer); stdcall; // @addr $6DD844
procedure DScriptBehaviourClearRequested(gohnd: Integer); stdcall; // @addr $6DD878
function DScriptGetBehaviourByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall; // @addr $6DD8E8
function DScriptGetBehaviourByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall; // @addr $6DD948
function DScriptGetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer; stdcall; // @addr $6DD9AC
function DScriptGetBehaviourCount(gohnd: Integer): Integer; stdcall; // @addr $6DDA04
function DScriptBaseObjectBehaviourCreate(const objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DDA3C
function DScriptBaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DDAE8
procedure DScriptBaseObjectBehaviourClear(const objhnd: Integer); stdcall; // @addr $6DDBEC
procedure DScriptBaseObjectBehavioursAssign(const srchnd, dsthnd: Integer); stdcall; // @addr $6DDC1C
procedure DScriptBaseObjectEffectsAssign(const srchnd, dsthnd: Integer); stdcall; // @addr $6DDC58
function DScriptGetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: AnsiString): Integer; stdcall; // @addr $6DDC94
function DScriptGetBaseObjectBehaviourByKey(const objhnd: Integer; const key: AnsiString): Integer; stdcall; // @addr $6DDCF0
function DScriptGetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer; stdcall; // @addr $6DDD50
function DScriptGetBaseObjectBehaviourCount(const objhnd: Integer): Integer; stdcall; // @addr $6DDDA4
function DScriptEffectCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DDDD4
function DScriptEffectCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DDE74
procedure DScriptEffectClear(gohnd: Integer); stdcall; // @addr $6DDF5C
procedure DScriptEffectClearRequested(gohnd: Integer); stdcall; // @addr $6DDF90
function DScriptGetEffectByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall; // @addr $6DDFF8
function DScriptGetEffectByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall; // @addr $6DE058
function DScriptGetEffectByIndex(gohnd: Integer; const index: Integer): Integer; stdcall; // @addr $6DE0BC
function DScriptGetEffectCount(gohnd: Integer): Integer; stdcall; // @addr $6DE114
function DScriptBaseObjectEffectCreate(objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DE14C
function DScriptBaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall; // @addr $6DE1E4
procedure DScriptBaseObjectEffectClear(objhnd: Integer); stdcall; // @addr $6DE2C8
function DScriptGetBaseObjectEffectByClassName(objhnd: Integer; const classname: AnsiString): Integer; stdcall; // @addr $6DE2F8
function DScriptGetBaseObjectEffectByKey(objhnd: Integer; const key: AnsiString): Integer; stdcall; // @addr $6DE354
function DScriptGetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer; stdcall; // @addr $6DE3B4
function DScriptGetBaseObjectEffectCount(objhnd: Integer): Integer; stdcall; // @addr $6DE408
function DScriptGetBehaviourIndex(behaviour: Integer): Integer; stdcall; // @addr $6DE438
procedure DScriptSetBehaviourIndex(behaviour, index: Integer); stdcall; // @addr $6DE454
function DScriptGetBehaviourClassName(behaviour: Integer): AnsiString; stdcall; // @addr $6DE470 @ida "void __stdcall $name(char **a_Result, int a_behaviour);"
function DScriptGetBehaviourKey(behaviour: Integer): AnsiString; stdcall; // @addr $6DE4B8 @ida "void __stdcall $name(char **a_Result, int a_behaviour);"
procedure DScriptSetBehaviourKey(behaviour: Integer; key: AnsiString); stdcall; // @addr $6DE4E8
function DScriptGetBehaviourBaseObject(behaviour: Integer): Integer; stdcall; // @addr $6DE538
function DScriptIsEffect(handle: Integer): Boolean; stdcall; // @addr $6DE55C
function DScriptIsBehaviour(handle: Integer): Boolean; stdcall; // @addr $6DE580
function DScriptGetBehaviourPropertiesToParser(behaviour: Integer): Boolean; stdcall; // @addr $6DE5A4
function DScriptSetBehaviourPropertiesFromParser(behaviour: Integer): Boolean; stdcall; // @addr $6DE5EC
function DScriptGetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean; stdcall; // @addr $6DE628
function DScriptSetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean; stdcall; // @addr $6DE668
procedure DScriptSetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString; value: Boolean); stdcall; // @addr $6DE69C
procedure DScriptSetBehaviourIntProperty(behaviour: Integer; const name: AnsiString; value: Integer); stdcall; // @addr $6DE6BC
procedure DScriptSetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString; value: Single); stdcall; // @addr $6DE6DC
procedure DScriptSetBehaviourStringProperty(behaviour: Integer; const name: AnsiString; value: AnsiString); stdcall; // @addr $6DE6FC
procedure DScriptSetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z, w: Single); stdcall; // @addr $6DE750
procedure DScriptSetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z: Single); stdcall; // @addr $6DE778
function DScriptGetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString): Boolean; stdcall; // @addr $6DE79C
function DScriptGetBehaviourIntProperty(behaviour: Integer; const name: AnsiString): Integer; stdcall; // @addr $6DE7BC
function DScriptGetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString): Single; stdcall; // @addr $6DE7DC
function DScriptGetBehaviourStringProperty(behaviour: Integer; const name: AnsiString): AnsiString; stdcall; // @addr $6DE808 @ida "void __stdcall $name(char **a_Result, int a_behaviour, char * a_name);"
procedure DScriptGetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z, w: Single); stdcall; // @addr $6DE83C
procedure DScriptGetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z: Single); stdcall; // @addr $6DE884
procedure DScriptCalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Single); stdcall; // @addr $6DE8C0
procedure DScriptSetupThrowBehaviourSpeed(behaviour: Integer); stdcall; // @addr $6DE920
function DScriptGetOrCreateBehaviourInertia(gohnd: Integer): Integer; stdcall; // @addr $6DE934
procedure DScriptBehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Single); stdcall; // @addr $6DE958
procedure DScriptBehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Single); stdcall; // @addr $6DE9AC
procedure DScriptBehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Single); stdcall; // @addr $6DEA00
procedure DScriptBehaviourInertiaMirrorTranslation(behaviour: Integer); stdcall; // @addr $6DEA48
procedure DScriptBehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Single); stdcall; // @addr $6DEA60
function DScriptGetPFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DEAA0
function DScriptGetOrCreatePFXManager(const managername: AnsiString): Integer; stdcall; // @addr $6DEAC8
function DScriptGetPFXManagerType(const managername: AnsiString): AnsiString; stdcall; // @addr $6DEB1C @ida "void __stdcall $name(char **a_Result, char * a_managername);"
procedure DScriptSetPFXManagerType(const managername, pfxtype: AnsiString); stdcall; // @addr $6DEB6C
procedure DScriptDestroyPFXManager(const managername: AnsiString); stdcall; // @addr $6DEBB4
procedure DScriptSavePFXManagerToParser(const managername: AnsiString; const parser: Integer); stdcall; // @addr $6DEBE0
procedure DScriptLoadPFXManagerFromParser(const managername: AnsiString; const parser: Integer); stdcall; // @addr $6DEC20
function DScriptGetPFXPerlinPFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DEC60
function DScriptGetPFXPerlinPFXManagerParticleCount(const managername: AnsiString): Integer; stdcall; // @addr $6DEC9C
function DScriptGetPFXPerlinPFXManagerZSort(const managername: AnsiString): Boolean; stdcall; // @addr $6DECDC
procedure DScriptSetPFXPerlinPFXManagerZSort(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6DED1C
function DScriptGetPFXPerlinPFXManagerZTest(const managername: AnsiString): Boolean; stdcall; // @addr $6DED58
procedure DScriptSetPFXPerlinPFXManagerZTest(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6DED98
procedure DScriptGetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; var x: Single; var y: Single; var z: Single); stdcall; // @addr $6DEDD4
procedure DScriptSetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; const x, y, z: Single); stdcall; // @addr $6DEE28
function DScriptGetPFXPerlinPFXManagerFriction(const managername: AnsiString): Single; stdcall; // @addr $6DEE94
procedure DScriptSetPFXPerlinPFXManagerFriction(const managername: AnsiString; const val: Single); stdcall; // @addr $6DEEDC
function DScriptGetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString): AnsiString; stdcall; // @addr $6DEF18 @ida "void __stdcall $name(char **a_Result, char * a_managername);"
procedure DScriptSetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString; const val: AnsiString); stdcall; // @addr $6DEF70
function DScriptGetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString): Single; stdcall; // @addr $6DEFC4
procedure DScriptSetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF010
function DScriptGetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString): Boolean; stdcall; // @addr $6DF050
procedure DScriptSetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6DF090
function DScriptGetPFXPerlinPFXManagerParticleSize(const managername: AnsiString): Single; stdcall; // @addr $6DF0D0
procedure DScriptSetPFXPerlinPFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF120
function DScriptGetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString): AnsiString; stdcall; // @addr $6DF160 @ida "void __stdcall $name(char **a_Result, char * a_managername);"
procedure DScriptSetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString; const val: AnsiString); stdcall; // @addr $6DF1B4
function DScriptGetPFXPerlinPFXManagerRotation(const managername: AnsiString): Single; stdcall; // @addr $6DF1F4
procedure DScriptSetPFXPerlinPFXManagerRotation(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF240
function DScriptGetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString): Single; stdcall; // @addr $6DF280
procedure DScriptSetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF2CC
function DScriptGetPFXPerlinPFXManagerColorMode(const managername: AnsiString): AnsiString; stdcall; // @addr $6DF30C @ida "void __stdcall $name(char **a_Result, char * a_managername);"
procedure DScriptSetPFXPerlinPFXManagerColorMode(const managername: AnsiString; const val: AnsiString); stdcall; // @addr $6DF368
function DScriptGetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString): Integer; stdcall; // @addr $6DF3C4
procedure DScriptSetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DF404
function DScriptGetPFXPerlinPFXManagerSmoothness(const managername: AnsiString): Single; stdcall; // @addr $6DF444
procedure DScriptSetPFXPerlinPFXManagerSmoothness(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF490
function DScriptGetPFXPerlinPFXManagerBrightness(const managername: AnsiString): Single; stdcall; // @addr $6DF4D0
procedure DScriptSetPFXPerlinPFXManagerBrightness(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF51C
function DScriptGetPFXPerlinPFXManagerGamma(const managername: AnsiString): Single; stdcall; // @addr $6DF55C
procedure DScriptSetPFXPerlinPFXManagerGamma(const managername: AnsiString; const val: Single); stdcall; // @addr $6DF5A8
function DScriptGetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString): Integer; stdcall; // @addr $6DF5E8
procedure DScriptSetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DF628
function DScriptGetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString): Integer; stdcall; // @addr $6DF668
procedure DScriptSetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DF6A8
function DScriptGetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString): Integer; stdcall; // @addr $6DF6E8
procedure DScriptSetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DF728
function DScriptGetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString): AnsiString; stdcall; // @addr $6DF768 @ida "void __stdcall $name(char **a_Result, char * a_managername);"
procedure DScriptSetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString; const val: AnsiString); stdcall; // @addr $6DF7C4
function DScriptGetPFXTracerFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF820
function DScriptGetPFXFountainFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF840
function DScriptGetPFXTrailFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF860
function DScriptGetPFXAtmosphereFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF880
function DScriptGetPFXSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF8A0
function DScriptGetPFXAnimatedSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF8C0
function DScriptGetPFXThorFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF8E0
function DScriptGetPFXThorFXManagerMaxPoints(const managername: AnsiString): Integer; stdcall; // @addr $6DF900
procedure DScriptSetPFXThorFXManagerMaxPoints(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DF940
function DScriptGetPFXFireFXManagerExisted(const managername: AnsiString): Boolean; stdcall; // @addr $6DF980
function DScriptGetPFXFireFXManagerParticleCount(const managername: AnsiString): Integer; stdcall; // @addr $6DF9A0
procedure DScriptGetPFXFireFXManagerFireDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall; // @addr $6DF9E0
procedure DScriptSetPFXFireFXManagerFireDir(const managername: AnsiString; x, y, z, w: Single); stdcall; // @addr $6DFA58
procedure DScriptGetPFXFireFXManagerInitialDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall; // @addr $6DFAB4
procedure DScriptSetPFXFireFXManagerInitialDir(const managername: AnsiString; x, y, z, w: Single); stdcall; // @addr $6DFB2C
function DScriptGetPFXFireFXManagerMaxParticles(const managername: AnsiString): Integer; stdcall; // @addr $6DFB88
procedure DScriptSetPFXFireFXManagerMaxParticles(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DFBC8
function DScriptGetPFXFireFXManagerParticleSize(const managername: AnsiString): Single; stdcall; // @addr $6DFC08
procedure DScriptSetPFXFireFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall; // @addr $6DFC50
procedure DScriptGetPFXFireFXManagerInnerColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall; // @addr $6DFC8C
procedure DScriptSetPFXFireFXManagerInnerColor(const managername: AnsiString; r, g, b, a: Single); stdcall; // @addr $6DFD04
procedure DScriptGetPFXFireFXManagerOuterColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall; // @addr $6DFD50
procedure DScriptSetPFXFireFXManagerOuterColor(const managername: AnsiString; r, g, b, a: Single); stdcall; // @addr $6DFDC8
function DScriptGetPFXFireFXManagerFireDensity(const managername: AnsiString): Single; stdcall; // @addr $6DFE14
procedure DScriptSetPFXFireFXManagerFireDensity(const managername: AnsiString; const val: Single); stdcall; // @addr $6DFE5C
function DScriptGetPFXFireFXManagerFireEvaporation(const managername: AnsiString): Single; stdcall; // @addr $6DFE98
procedure DScriptSetPFXFireFXManagerFireEvaporation(const managername: AnsiString; const val: Single); stdcall; // @addr $6DFEE0
function DScriptGetPFXFireFXManagerFireCrown(const managername: AnsiString): Single; stdcall; // @addr $6DFF1C
procedure DScriptSetPFXFireFXManagerFireCrown(const managername: AnsiString; const val: Single); stdcall; // @addr $6DFF64
function DScriptGetPFXFireFXManagerParticleLife(const managername: AnsiString): Integer; stdcall; // @addr $6DFFA0
procedure DScriptSetPFXFireFXManagerParticleLife(const managername: AnsiString; const val: Integer); stdcall; // @addr $6DFFE0
function DScriptGetPFXFireFXManagerFireBurst(const managername: AnsiString): Single; stdcall; // @addr $6E001C
procedure DScriptSetPFXFireFXManagerFireBurst(const managername: AnsiString; const val: Single); stdcall; // @addr $6E0064
function DScriptGetPFXFireFXManagerFireRadius(const managername: AnsiString): Single; stdcall; // @addr $6E00A0
procedure DScriptSetPFXFireFXManagerFireRadius(const managername: AnsiString; const val: Single); stdcall; // @addr $6E00E8
function DScriptGetPFXFireFXManagerDisabled(const managername: AnsiString): Boolean; stdcall; // @addr $6E0124
procedure DScriptSetPFXFireFXManagerDisabled(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6E0164
function DScriptGetPFXFireFXManagerPaused(const managername: AnsiString): Boolean; stdcall; // @addr $6E01A0
procedure DScriptSetPFXFireFXManagerPaused(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6E01E0
function DScriptGetPFXFireFXManagerParticleInterval(const managername: AnsiString): Single; stdcall; // @addr $6E021C
procedure DScriptSetPFXFireFXManagerParticleInterval(const managername: AnsiString; const val: Single); stdcall; // @addr $6E0264
function DScriptGetPFXFireFXManagerUseInterval(const managername: AnsiString): Boolean; stdcall; // @addr $6E02A0
procedure DScriptSetPFXFireFXManagerUseInterval(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6E02E0
function DScriptGetPFXFireFXManagerNoZWrite(const managername: AnsiString): Boolean; stdcall; // @addr $6E031C
procedure DScriptSetPFXFireFXManagerNoZWrite(const managername: AnsiString; const val: Boolean); stdcall; // @addr $6E035C
procedure DScriptEffectSourcePFXBurst(const effect: Integer; time: Single; nb: Integer); stdcall; // @addr $6E0398
procedure DScriptEffectSourcePFXIsotropicExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall; // @addr $6E03C0
procedure DScriptEffectSourcePFXRingExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall; // @addr $6E03EC
procedure DScriptEffectSourcePFXRingExplosionXY(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall; // @addr $6E0418
procedure DScriptEffectFireFXInit(const effect: Integer); stdcall; // @addr $6E047C
procedure DScriptEffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; nbparticles: Integer); stdcall; // @addr $6E04A0
procedure DScriptEffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall; // @addr $6E04E4
procedure DScriptGetHighlightRenderSettings(var size, dirx, diry, dirz: Single; var texs: Integer; var scaling, visible: Boolean); stdcall; // @addr $6E055C
procedure DScriptSetHighlightRenderSettings(const size, dirx, diry, dirz: Single; texs: Integer; scaling, visible: Boolean); stdcall; // @addr $6E0634
function DScriptEffectHighlightGetOrCreate(hnd: Integer; key: AnsiString; visible: Boolean; mat: AnsiString): Integer; stdcall; // @addr $6E06F0
procedure DScriptEffectHighlightRemove(hnd: Integer; key: AnsiString); stdcall; // @addr $6E0808

function GetSourcePFXEffectByHandle(Handle: PtrInt): TOSWSourcePFXEffect; // @addr $6D8714

function GetFireFXByHandle(Handle: PtrInt): TOSWBFireFX; // @addr $6D875C

function GetInertiaByHandle(Handle: PtrInt): TOSWBInertia; // @addr $6D87A4

function GetBaseBehaviourByHandle(Handle: PtrInt): TOSWBaseBehaviour; // @addr $6D87EC

function GetObjectEffectByHandle(Handle: PtrInt): TOSWObjectEffect; // @addr $6D8834

function GetBehaviourByHandle(Handle: PtrInt): TOSWBehaviour; // @addr $6D887C

function GetParserStructByHandle(Handle: PtrInt): TOSWParserStruct; // @addr $6D88C4

function GetBaseSceneObjectByHandle(Handle: PtrInt): TOSWBaseSceneObject; // @addr $6D890C

implementation

uses OSWTexture, XHighlight, XObjectEffect{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function BehaviourObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
function ResolveBehaviourObjHandle(Handle: PtrInt; ExpectedClass: TClass): TObject;
begin
  Result := nil;
  if (Handle > 0) and (Handle <= High(Int32)) then
    Result := ScriptHandleToObj(TScriptHandle(Handle), ExpectedClass);
end;

procedure UnregisterBehaviourCollection(Col: TOSWCollection);
var
  I: Integer;
begin
  if Col = nil then Exit;
  for I := Col.FCount - 1 downto 0 do
    ScriptUnregisterObj(Col.GetItems(I));
end;
{$ENDIF}
{$ENDIF}

{ @routine $6D8714 GetSourcePFXEffectByHandle }
function GetSourcePFXEffectByHandle(Handle: PtrInt): TOSWSourcePFXEffect;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWSourcePFXEffect(ResolveBehaviourObjHandle(Handle, TOSWSourcePFXEffect));
    {$ELSE}
    Result := TOSWSourcePFXEffect(Handle);
    if not (TObject(Result) is TOSWSourcePFXEffect) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWSourcePFXEffect) then
      Result := TOSWSourcePFXEffect(Handle)
    else
    {$ELSE}
    Result := TOSWSourcePFXEffect(Handle);
    if not (TObject(Result) is TOSWSourcePFXEffect) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D8714 }

{ @routine $6D875C GetFireFXByHandle }
function GetFireFXByHandle(Handle: PtrInt): TOSWBFireFX;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWBFireFX(ResolveBehaviourObjHandle(Handle, TOSWBFireFX));
    {$ELSE}
    Result := TOSWBFireFX(Handle);
    if not (TObject(Result) is TOSWBFireFX) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWBFireFX) then
      Result := TOSWBFireFX(Handle)
    else
    {$ELSE}
    Result := TOSWBFireFX(Handle);
    if not (TObject(Result) is TOSWBFireFX) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D875C }

{ @routine $6D87A4 GetInertiaByHandle }
function GetInertiaByHandle(Handle: PtrInt): TOSWBInertia;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWBInertia(ResolveBehaviourObjHandle(Handle, TOSWBInertia));
    {$ELSE}
    Result := TOSWBInertia(Handle);
    if not (TObject(Result) is TOSWBInertia) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWBInertia) then
      Result := TOSWBInertia(Handle)
    else
    {$ELSE}
    Result := TOSWBInertia(Handle);
    if not (TObject(Result) is TOSWBInertia) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D87A4 }

{ @routine $6D87EC GetBaseBehaviourByHandle }
function GetBaseBehaviourByHandle(Handle: PtrInt): TOSWBaseBehaviour;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWBaseBehaviour(ResolveBehaviourObjHandle(Handle, TOSWBaseBehaviour));
    {$ELSE}
    Result := TOSWBaseBehaviour(Handle);
    if not (TObject(Result) is TOSWBaseBehaviour) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWBaseBehaviour) then
      Result := TOSWBaseBehaviour(Handle)
    else
    {$ELSE}
    Result := TOSWBaseBehaviour(Handle);
    if not (TObject(Result) is TOSWBaseBehaviour) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D87EC }

{ @routine $6D8834 GetObjectEffectByHandle }
function GetObjectEffectByHandle(Handle: PtrInt): TOSWObjectEffect;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWObjectEffect(ResolveBehaviourObjHandle(Handle, TOSWObjectEffect));
    {$ELSE}
    Result := TOSWObjectEffect(Handle);
    if not (TObject(Result) is TOSWObjectEffect) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWObjectEffect) then
      Result := TOSWObjectEffect(Handle)
    else
    {$ELSE}
    Result := TOSWObjectEffect(Handle);
    if not (TObject(Result) is TOSWObjectEffect) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D8834 }

{ @routine $6D887C GetBehaviourByHandle }
function GetBehaviourByHandle(Handle: PtrInt): TOSWBehaviour;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWBehaviour(ResolveBehaviourObjHandle(Handle, TOSWBehaviour));
    {$ELSE}
    Result := TOSWBehaviour(Handle);
    if not (TObject(Result) is TOSWBehaviour) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWBehaviour) then
      Result := TOSWBehaviour(Handle)
    else
    {$ELSE}
    Result := TOSWBehaviour(Handle);
    if not (TObject(Result) is TOSWBehaviour) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D887C }

{ @routine $6D88C4 GetParserStructByHandle }
function GetParserStructByHandle(Handle: PtrInt): TOSWParserStruct;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWParserStruct(ResolveBehaviourObjHandle(Handle, TOSWParserStruct));
    {$ELSE}
    Result := TOSWParserStruct(Handle);
    if not (TObject(Result) is TOSWParserStruct) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWParserStruct) then
      Result := TOSWParserStruct(Handle)
    else
    {$ELSE}
    Result := TOSWParserStruct(Handle);
    if not (TObject(Result) is TOSWParserStruct) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D88C4 }

{ @routine $6D890C GetBaseSceneObjectByHandle }
function GetBaseSceneObjectByHandle(Handle: PtrInt): TOSWBaseSceneObject;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := TOSWBaseSceneObject(ResolveBehaviourObjHandle(Handle, TOSWBaseSceneObject));
    {$ELSE}
    Result := TOSWBaseSceneObject(Handle);
    if not (TObject(Result) is TOSWBaseSceneObject) then
      Result := nil;
    {$ENDIF}{$ELSE}
    {$IFDEF LINUX}
    if IsValidObjectAddr(Handle, TOSWBaseSceneObject) then
      Result := TOSWBaseSceneObject(Handle)
    else
    {$ELSE}
    Result := TOSWBaseSceneObject(Handle);
    if not (TObject(Result) is TOSWBaseSceneObject) then
    {$ENDIF}
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
end;
{ @end $6D890C }

{ @routine $6D8954 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean', @DScriptGetBehavioursCanAdd);
  ScriptUnit.CreateFunction(' function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean', @DScriptGetEffectsCanAdd);
  ScriptUnit.CreateFunction(' function GetBehaviourUniqueItem(const classname: String): Boolean', @DScriptGetBehaviourUniqueItem);
  ScriptUnit.CreateFunction('procedure BehaviourDestroy(behaviour: Integer)', @DScriptBehaviourDestroy);
  ScriptUnit.CreateFunction(' function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @DScriptBehaviourCreate);
  ScriptUnit.CreateFunction(' function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @DScriptBehaviourCreateWithKey);
  ScriptUnit.CreateFunction('procedure BehaviourClear(gohnd: Integer)', @DScriptBehaviourClear);
  ScriptUnit.CreateFunction('procedure BehaviourClearRequested(gohnd: Integer)', @DScriptBehaviourClearRequested);
  ScriptUnit.CreateFunction(' function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer', @DScriptGetBehaviourByClassName);
  ScriptUnit.CreateFunction(' function GetBehaviourByKey(gohnd: Integer; const key: String): Integer', @DScriptGetBehaviourByKey);
  ScriptUnit.CreateFunction(' function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer', @DScriptGetBehaviourByIndex);
  ScriptUnit.CreateFunction(' function GetBehaviourCount(gohnd: Integer): Integer', @DScriptGetBehaviourCount);
  ScriptUnit.CreateFunction(' function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @DScriptBaseObjectBehaviourCreate);
  ScriptUnit.CreateFunction(' function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @DScriptBaseObjectBehaviourCreateWithKey);
  ScriptUnit.CreateFunction('procedure BaseObjectBehaviourClear(const objhnd: Integer)', @DScriptBaseObjectBehaviourClear);
  ScriptUnit.CreateFunction('procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer)', @DScriptBaseObjectBehavioursAssign);
  ScriptUnit.CreateFunction('procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer)', @DScriptBaseObjectEffectsAssign);
  ScriptUnit.CreateFunction(' function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer', @DScriptGetBaseObjectBehaviourByClassName);
  ScriptUnit.CreateFunction(' function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String): Integer', @DScriptGetBaseObjectBehaviourByKey);
  ScriptUnit.CreateFunction(' function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer', @DScriptGetBaseObjectBehaviourByIndex);
  ScriptUnit.CreateFunction(' function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer', @DScriptGetBaseObjectBehaviourCount);
  ScriptUnit.CreateFunction(' function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @DScriptEffectCreate);
  ScriptUnit.CreateFunction(' function EffectCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @DScriptEffectCreateWithKey);
  ScriptUnit.CreateFunction('procedure EffectClear(gohnd: Integer)', @DScriptEffectClear);
  ScriptUnit.CreateFunction('procedure EffectClearRequested(gohnd: Integer)', @DScriptEffectClearRequested);
  ScriptUnit.CreateFunction(' function GetEffectByClassName(gohnd: Integer; const classname: String): Integer', @DScriptGetEffectByClassName);
  ScriptUnit.CreateFunction(' function GetEffectByKey(gohnd: Integer; const key: String): Integer', @DScriptGetEffectByKey);
  ScriptUnit.CreateFunction(' function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer', @DScriptGetEffectByIndex);
  ScriptUnit.CreateFunction(' function GetEffectCount(gohnd: Integer): Integer', @DScriptGetEffectCount);
  ScriptUnit.CreateFunction(' function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer', @DScriptBaseObjectEffectCreate);
  ScriptUnit.CreateFunction(' function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer', @DScriptBaseObjectEffectCreateWithKey);
  ScriptUnit.CreateFunction('procedure BaseObjectEffectClear(objhnd: Integer)', @DScriptBaseObjectEffectClear);
  ScriptUnit.CreateFunction(' function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer', @DScriptGetBaseObjectEffectByClassName);
  ScriptUnit.CreateFunction(' function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer', @DScriptGetBaseObjectEffectByKey);
  ScriptUnit.CreateFunction(' function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer', @DScriptGetBaseObjectEffectByIndex);
  ScriptUnit.CreateFunction(' function GetBaseObjectEffectCount(objhnd: Integer): Integer', @DScriptGetBaseObjectEffectCount);
  ScriptUnit.CreateFunction(' function GetBehaviourIndex(behaviour: Integer): Integer', @DScriptGetBehaviourIndex);
  ScriptUnit.CreateFunction('procedure SetBehaviourIndex(behaviour, index: Integer)', @DScriptSetBehaviourIndex);
  ScriptUnit.CreateFunction(' function GetBehaviourClassName(behaviour: Integer): String', @DScriptGetBehaviourClassName);
  ScriptUnit.CreateFunction(' function GetBehaviourKey(behaviour: Integer): String', @DScriptGetBehaviourKey);
  ScriptUnit.CreateFunction('procedure SetBehaviourKey(behaviour: Integer; key: String)', @DScriptSetBehaviourKey);
  ScriptUnit.CreateFunction(' function GetBehaviourBaseObject(behaviour: Integer): Integer', @DScriptGetBehaviourBaseObject);
  ScriptUnit.CreateFunction(' function IsEffect(handle: Integer): Boolean', @DScriptIsEffect);
  ScriptUnit.CreateFunction(' function IsBehaviour(handle: Integer): Boolean', @DScriptIsBehaviour);
  ScriptUnit.CreateFunction(' function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean', @DScriptGetBehaviourPropertiesToParser);
  ScriptUnit.CreateFunction(' function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean', @DScriptSetBehaviourPropertiesFromParser);
  ScriptUnit.CreateFunction(' function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean', @DScriptGetBehaviourPropertiesToParserByHandle);
  ScriptUnit.CreateFunction(' function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean', @DScriptSetBehaviourPropertiesFromParserByHandle);
  ScriptUnit.CreateFunction(' function BehaviourPropertiesSaveToParserByHandle(behaviour, parser: Integer): Boolean', @DScriptGetBehaviourPropertiesToParserByHandle);
  ScriptUnit.CreateFunction(' function BehaviourPropertiesLoadFromParserByHandle(behaviour, parser: Integer): Boolean', @DScriptSetBehaviourPropertiesFromParserByHandle);
  ScriptUnit.CreateFunction('procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean)', @DScriptSetBehaviourBoolProperty);
  ScriptUnit.CreateFunction('procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer)', @DScriptSetBehaviourIntProperty);
  ScriptUnit.CreateFunction('procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float)', @DScriptSetBehaviourFloatProperty);
  ScriptUnit.CreateFunction('procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String)', @DScriptSetBehaviourStringProperty);
  ScriptUnit.CreateFunction('procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float)', @DScriptSetBehaviourVectorProperty);
  ScriptUnit.CreateFunction('procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float)', @DScriptSetBehaviourAffineVectorProperty);
  ScriptUnit.CreateFunction(' function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean', @DScriptGetBehaviourBoolProperty);
  ScriptUnit.CreateFunction(' function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer', @DScriptGetBehaviourIntProperty);
  ScriptUnit.CreateFunction(' function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float', @DScriptGetBehaviourFloatProperty);
  ScriptUnit.CreateFunction(' function GetBehaviourStringProperty(behaviour: Integer; const name: String): String', @DScriptGetBehaviourStringProperty);
  ScriptUnit.CreateFunction('procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x, y, z, w: Float)', @DScriptGetBehaviourVectorProperty);
  ScriptUnit.CreateFunction('procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; var x, y, z: Float)', @DScriptGetBehaviourAffineVectorProperty);
  ScriptUnit.CreateFunction('procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float)', @DScriptCalcThrowBehaviourDirection);
  ScriptUnit.CreateFunction('procedure SetupThrowBehaviourSpeed(behaviour: Integer)', @DScriptSetupThrowBehaviourSpeed);
  ScriptUnit.CreateFunction(' function GetOrCreateBehaviourInertia(gohnd: Integer): Integer', @DScriptGetOrCreateBehaviourInertia);
  ScriptUnit.CreateFunction('procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Float)', @DScriptBehaviourInertiaApplyTranslationAcceleration);
  ScriptUnit.CreateFunction('procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Float)', @DScriptBehaviourInertiaApplyForce);
  ScriptUnit.CreateFunction('procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Float)', @DScriptBehaviourInertiaApplyTorque);
  ScriptUnit.CreateFunction('procedure BehaviourInertiaMirrorTranslation(behaviour: Integer)', @DScriptBehaviourInertiaMirrorTranslation);
  ScriptUnit.CreateFunction('procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float)', @DScriptBehaviourInertiaSurfaceBounce);
  ScriptUnit.CreateFunction(' function GetPFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetOrCreatePFXManager(const managername: String): Integer', @DScriptGetOrCreatePFXManager);
  ScriptUnit.CreateFunction(' function GetPFXManagerType(const managername: String): String', @DScriptGetPFXManagerType);
  ScriptUnit.CreateFunction('procedure SetPFXManagerType(const managername, pfxtype: String)', @DScriptSetPFXManagerType);
  ScriptUnit.CreateFunction('procedure DestroyPFXManager(const managername: String)', @DScriptDestroyPFXManager);
  ScriptUnit.CreateFunction('procedure SavePFXManagerToParser(const managername: String; const parser: Integer)', @DScriptSavePFXManagerToParser);
  ScriptUnit.CreateFunction('procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)', @DScriptLoadPFXManagerFromParser);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXPerlinPFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer', @DScriptGetPFXPerlinPFXManagerParticleCount);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean', @DScriptGetPFXPerlinPFXManagerZSort);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)', @DScriptSetPFXPerlinPFXManagerZSort);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean', @DScriptGetPFXPerlinPFXManagerZTest);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)', @DScriptSetPFXPerlinPFXManagerZTest);
  ScriptUnit.CreateFunction('procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float)', @DScriptGetPFXPerlinPFXManagerAcceleration);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float)', @DScriptSetPFXPerlinPFXManagerAcceleration);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerFriction(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerFriction);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerFriction);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String', @DScriptGetPFXPerlinPFXManagerBlendingMode);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val: String)', @DScriptSetPFXPerlinPFXManagerBlendingMode);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerMixLSDiff0Factor);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerMixLSDiff0Factor);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean', @DScriptGetPFXPerlinPFXManagerMixLSDiff0);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean)', @DScriptSetPFXPerlinPFXManagerMixLSDiff0);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerParticleSize);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerParticleSize);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String', @DScriptGetPFXPerlinPFXManagerShareLibMaterialName);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String)', @DScriptSetPFXPerlinPFXManagerShareLibMaterialName);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerRotation(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerRotation);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerRotation);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerAspectRatio);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerAspectRatio);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerColorMode(const managername: String): String', @DScriptGetPFXPerlinPFXManagerColorMode);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val: String)', @DScriptSetPFXPerlinPFXManagerColorMode);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer', @DScriptGetPFXPerlinPFXManagerTexMapSize);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer)', @DScriptSetPFXPerlinPFXManagerTexMapSize);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerSmoothness);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerSmoothness);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerBrightness(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerBrightness);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerBrightness);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerGamma(const managername: String): Float', @DScriptGetPFXPerlinPFXManagerGamma);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float)', @DScriptSetPFXPerlinPFXManagerGamma);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer', @DScriptGetPFXPerlinPFXManagerNoiseSeed);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer)', @DScriptSetPFXPerlinPFXManagerNoiseSeed);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer', @DScriptGetPFXPerlinPFXManagerNoiseScale);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer)', @DScriptSetPFXPerlinPFXManagerNoiseScale);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer', @DScriptGetPFXPerlinPFXManagerNoiseAmplitude);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer)', @DScriptSetPFXPerlinPFXManagerNoiseAmplitude);
  ScriptUnit.CreateFunction(' function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String', @DScriptGetPFXPerlinPFXManagerSpritesPerTexture);
  ScriptUnit.CreateFunction('procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const val: String)', @DScriptSetPFXPerlinPFXManagerSpritesPerTexture);
  ScriptUnit.CreateFunction(' function GetPFXTracerFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXTracerFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXFountainFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXFountainFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXTrailFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXTrailFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXAtmosphereFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXSpriteFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXSpriteFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXAnimatedSpriteFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXThorFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXThorFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXThorFXManagerMaxPoints(const managername: String): Integer', @DScriptGetPFXThorFXManagerMaxPoints);
  ScriptUnit.CreateFunction('procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)', @DScriptSetPFXThorFXManagerMaxPoints);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerExisted(const managername: String): Boolean', @DScriptGetPFXFireFXManagerExisted);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerParticleCount(const managername: String): Integer', @DScriptGetPFXFireFXManagerParticleCount);
  ScriptUnit.CreateFunction('procedure GetPFXFireFXManagerFireDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @DScriptGetPFXFireFXManagerFireDir);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float)', @DScriptSetPFXFireFXManagerFireDir);
  ScriptUnit.CreateFunction('procedure GetPFXFireFXManagerInitialDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)', @DScriptGetPFXFireFXManagerInitialDir);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float)', @DScriptSetPFXFireFXManagerInitialDir);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerMaxParticles(const managername: String): Integer', @DScriptGetPFXFireFXManagerMaxParticles);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val: Integer)', @DScriptSetPFXFireFXManagerMaxParticles);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerParticleSize(const managername: String): Float', @DScriptGetPFXFireFXManagerParticleSize);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerParticleSize(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerParticleSize);
  ScriptUnit.CreateFunction('procedure GetPFXFireFXManagerInnerColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @DScriptGetPFXFireFXManagerInnerColor);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float)', @DScriptSetPFXFireFXManagerInnerColor);
  ScriptUnit.CreateFunction('procedure GetPFXFireFXManagerOuterColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)', @DScriptGetPFXFireFXManagerOuterColor);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float)', @DScriptSetPFXFireFXManagerOuterColor);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerFireDensity(const managername: String): Float', @DScriptGetPFXFireFXManagerFireDensity);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerFireDensity);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerFireEvaporation(const managername: String): Float', @DScriptGetPFXFireFXManagerFireEvaporation);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerFireEvaporation);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerFireCrown(const managername: String): Float', @DScriptGetPFXFireFXManagerFireCrown);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerFireCrown);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerParticleLife(const managername: String): Integer', @DScriptGetPFXFireFXManagerParticleLife);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerParticleLife(const managername: String; const val: Integer)', @DScriptSetPFXFireFXManagerParticleLife);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerFireBurst(const managername: String): Float', @DScriptGetPFXFireFXManagerFireBurst);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerFireBurst);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerFireRadius(const managername: String): Float', @DScriptGetPFXFireFXManagerFireRadius);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerFireRadius);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerDisabled(const managername: String): Boolean', @DScriptGetPFXFireFXManagerDisabled);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean)', @DScriptSetPFXFireFXManagerDisabled);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerPaused(const managername: String): Boolean', @DScriptGetPFXFireFXManagerPaused);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean)', @DScriptSetPFXFireFXManagerPaused);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerParticleInterval(const managername: String): Float', @DScriptGetPFXFireFXManagerParticleInterval);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val: Float)', @DScriptSetPFXFireFXManagerParticleInterval);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerUseInterval(const managername: String): Boolean', @DScriptGetPFXFireFXManagerUseInterval);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerUseInterval(const managername: String; const val: Boolean)', @DScriptSetPFXFireFXManagerUseInterval);
  ScriptUnit.CreateFunction(' function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean', @DScriptGetPFXFireFXManagerNoZWrite);
  ScriptUnit.CreateFunction('procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean)', @DScriptSetPFXFireFXManagerNoZWrite);
  ScriptUnit.CreateFunction('procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer)', @DScriptEffectSourcePFXBurst);
  ScriptUnit.CreateFunction('procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @DScriptEffectSourcePFXIsotropicExplosion);
  ScriptUnit.CreateFunction('procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)', @DScriptEffectSourcePFXRingExplosion);
  ScriptUnit.CreateFunction('procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @DScriptEffectSourcePFXRingExplosionXY);
  ScriptUnit.CreateFunction('procedure EffectFireFXInit(const effect: Integer)', @DScriptEffectFireFXInit);
  ScriptUnit.CreateFunction('procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer)', @DScriptEffectFireFXIsotropicExplosion);
  ScriptUnit.CreateFunction('procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)', @DScriptEffectFireFXRingExplosion);
  ScriptUnit.CreateFunction('procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean)', @DScriptGetHighlightRenderSettings);
  ScriptUnit.CreateFunction('procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs: Integer; scaling, visible: Boolean)', @DScriptSetHighlightRenderSettings);
  ScriptUnit.CreateFunction(' function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat: String): Integer', @DScriptEffectHighlightGetOrCreate);
  ScriptUnit.CreateFunction('procedure EffectHighlightRemove(hnd: Integer; key: String)', @DScriptEffectHighlightRemove);
  Result := True;
end;
{ @end $6D8954 }

{ @routine $6DD5A0 DScriptGetBehavioursCanAdd }
function DScriptGetBehavioursCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall;
var
  ItemClass: TOSWCollectionItemClass;
  Obj: TOSWBaseSceneObject;
begin
  ItemClass := FindOSWCollectionItemClass(classname);
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
    Result := Obj.Behaviours.CanAdd(ItemClass)
  else
    Result := False;
end;
{ @end $6DD5A0 }

{ @routine $6DD5EC DScriptGetEffectsCanAdd }
function DScriptGetEffectsCanAdd(objhnd: Integer; const classname: AnsiString): Boolean; stdcall;
var
  ItemClass: TOSWCollectionItemClass;
  Obj: TOSWBaseSceneObject;
begin
  ItemClass := FindOSWCollectionItemClass(classname);
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
    Result := Obj.Effects.CanAdd(ItemClass)
  else
    Result := False;
end;
{ @end $6DD5EC }

{ @routine $6DD638 DScriptGetBehaviourUniqueItem }
function DScriptGetBehaviourUniqueItem(const classname: AnsiString): Boolean; stdcall;
var
  ItemClass: TOSWCollectionItemClass;
begin
  ItemClass := FindOSWCollectionItemClass(classname);
  if (ItemClass <> nil) and ItemClass.InheritsFrom(TOSWBaseBehaviour) then
    Result := ItemClass.UniqueItem
  else Result := False;
end;
{ @end $6DD638 }

{ @routine $6DD66C DScriptBehaviourDestroy }
procedure DScriptBehaviourDestroy(behaviour: Integer); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(Item);
    {$ENDIF}{$ENDIF}
    Item.Destroy;
  end;
end;
{ @end $6DD66C }

{ @routine $6DD688 DScriptBehaviourCreate }
function DScriptBehaviourCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetByClass(ItemClass));
        if (Item = nil) or not uniq then
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetOrCreate(ItemClass));
        {$IFDEF LINUX}
        if IsValidObject(Item, TXRayCastBehaviour) then
        {$ELSE}
        if Item is TXRayCastBehaviour then
        {$ENDIF}
        TXRayCastBehaviour(Item).FOnTerrainHeight := DMScript.FProject.TerrainRayCast;
        if usecurrentparser then
        Item.LoadFromStruct(DMScript.FActiveParser);
        Item.Reset;
        Result := BehaviourObjToScriptHandle(Item);
      end;
    end;
end;
{ @end $6DD688 }

{ @routine $6DD738 DScriptBehaviourCreateWithKey }
function DScriptBehaviourCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWBaseBehaviour;
  I: Integer;
begin
  Item := nil;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if key = '' then
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetOrCreate(ItemClass))
      else
        begin
          I := Obj.Behaviours.IndexOfName(key, ItemClass);
          if I >= 0 then
          Item := TOSWBaseBehaviour(Obj.Behaviours.GetBehaviour(I))
        else
          if Obj.Behaviours.CanAdd(ItemClass) then
            begin
              Item := TOSWBaseBehaviour(Obj.Behaviours.AddNew(ItemClass));
              if Item <> nil then
              Item.SetName(key);
            end;
        end;
        if Item <> nil then
        begin
          {$IFDEF LINUX}
          if IsValidObject(Item, TXRayCastBehaviour) then
          {$ELSE}
          if Item is TXRayCastBehaviour then
          {$ENDIF}
          TXRayCastBehaviour(Item).FOnTerrainHeight := DMScript.FProject.TerrainRayCast;
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DD738 }

{ @routine $6DD844 DScriptBehaviourClear }
procedure DScriptBehaviourClear(gohnd: Integer); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterBehaviourCollection(Obj.Behaviours);
    {$ENDIF}{$ENDIF}
    Obj.Behaviours.Clear;
  end;
end;
{ @end $6DD844 }

{ @routine $6DD878 DScriptBehaviourClearRequested }
procedure DScriptBehaviourClearRequested(gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
  Behaviour: TOSWBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.GetBehavioursStored) then
    for Index := GameObject.Behaviours.FCount - 1 downto 0 do
    begin
      Behaviour := GameObject.Behaviours.GetBehaviour(Index);
      Behaviour.SetOwner(nil);
      DMScript.FProject.GetSpacePartition.AddToDestroyList(Behaviour);
    end;
end;
{ @end $6DD878 }

{ @routine $6DD8E8 DScriptGetBehaviourByClassName }
function DScriptGetBehaviourByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      Result := BehaviourObjToScriptHandle(Obj.Behaviours.GetByClass(ItemClass));
    end;
end;
{ @end $6DD8E8 }

{ @routine $6DD948 DScriptGetBehaviourByKey }
function DScriptGetBehaviourByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall;
var
  Obj: TXGameObject;
  I: Integer;
  Found: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      I := Obj.Behaviours.IndexOfName(key);
      if (I >= 0) and (I < Obj.Behaviours.FCount) then
      Found := Obj.Behaviours.GetBehaviour(I)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DD948 }

{ @routine $6DD9AC DScriptGetBehaviourByIndex }
function DScriptGetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
  Found: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      if (index >= 0) and (index < Obj.Behaviours.FCount) then
      Found := Obj.Behaviours.GetBehaviour(index)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DD9AC }

{ @routine $6DDA04 DScriptGetBehaviourCount }
function DScriptGetBehaviourCount(gohnd: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    Result := Obj.Behaviours.FCount
  else
    Result := 0;
end;
{ @end $6DDA04 }

{ @routine $6DDA3C DScriptBaseObjectBehaviourCreate }
function DScriptBaseObjectBehaviourCreate(const objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetByClass(ItemClass));
        if (Item = nil) or not uniq then
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetOrCreate(ItemClass));
        {$IFDEF LINUX}
        if IsValidObject(Item, TXRayCastBehaviour) then
        {$ELSE}
        if Item is TXRayCastBehaviour then
        {$ENDIF}
        TXRayCastBehaviour(Item).FOnTerrainHeight := DMScript.FProject.TerrainRayCast;
        if usecurrentparser then
        Item.LoadFromStruct(DMScript.FActiveParser);
        Item.Reset;
        Result := BehaviourObjToScriptHandle(Item);
      end;
    end;
end;
{ @end $6DDA3C }

{ @routine $6DDAE8 DScriptBaseObjectBehaviourCreateWithKey }
function DScriptBaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWBaseBehaviour;
  I: Integer;
begin
  Item := nil;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if key = '' then
        Item := TOSWBaseBehaviour(Obj.Behaviours.GetOrCreate(ItemClass))
      else
        begin
          I := Obj.Behaviours.IndexOfName(key, ItemClass);
          if I >= 0 then
          Item := TOSWBaseBehaviour(Obj.Behaviours.GetBehaviour(I))
        else
          if Obj.Behaviours.CanAdd(ItemClass) then
            begin
              Item := TOSWBaseBehaviour(Obj.Behaviours.AddNew(ItemClass));
              if Item <> nil then
              Item.SetName(key);
            end;
        end;
        if Item <> nil then
        begin
          {$IFDEF LINUX}
          if IsValidObject(Item, TXRayCastBehaviour) then
          {$ELSE}
          if Item is TXRayCastBehaviour then
          {$ENDIF}
          TXRayCastBehaviour(Item).FOnTerrainHeight := DMScript.FProject.TerrainRayCast;
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DDAE8 }

{ @routine $6DDBEC DScriptBaseObjectBehaviourClear }
procedure DScriptBaseObjectBehaviourClear(const objhnd: Integer); stdcall;
var
  Obj: TOSWBaseSceneObject;
begin
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterBehaviourCollection(Obj.Behaviours);
    {$ENDIF}{$ENDIF}
    Obj.Behaviours.Clear;
  end;
end;
{ @end $6DDBEC }

{ @routine $6DDC1C DScriptBaseObjectBehavioursAssign }
procedure DScriptBaseObjectBehavioursAssign(const srchnd, dsthnd: Integer); stdcall;
var
  Source, Destination: TOSWBaseSceneObject;
begin
  Source := GetBaseSceneObjectByHandle(srchnd);
  Destination := GetBaseSceneObjectByHandle(dsthnd);
  if (Source <> nil) and (Destination <> nil) then
    Destination.Behaviours.Assign(Source.Behaviours);
end;
{ @end $6DDC1C }

{ @routine $6DDC58 DScriptBaseObjectEffectsAssign }
procedure DScriptBaseObjectEffectsAssign(const srchnd, dsthnd: Integer); stdcall;
var
  Source, Destination: TOSWBaseSceneObject;
begin
  Source := GetBaseSceneObjectByHandle(srchnd);
  Destination := GetBaseSceneObjectByHandle(dsthnd);
  if (Source <> nil) and (Destination <> nil) then
    Destination.Effects.Assign(Source.Effects);
end;
{ @end $6DDC58 }

{ @routine $6DDC94 DScriptGetBaseObjectBehaviourByClassName }
function DScriptGetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      Result := BehaviourObjToScriptHandle(Obj.Behaviours.GetByClass(ItemClass));
    end;
end;
{ @end $6DDC94 }

{ @routine $6DDCF0 DScriptGetBaseObjectBehaviourByKey }
function DScriptGetBaseObjectBehaviourByKey(const objhnd: Integer; const key: AnsiString): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  I: Integer;
  Found: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      I := Obj.Behaviours.IndexOfName(key);
      if (I >= 0) and (I < Obj.Behaviours.FCount) then
      Found := Obj.Behaviours.GetBehaviour(I)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DDCF0 }

{ @routine $6DDD50 DScriptGetBaseObjectBehaviourByIndex }
function DScriptGetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  Found: TOSWBaseBehaviour;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    begin
      if (index >= 0) and (index < Obj.Behaviours.FCount) then
      Found := Obj.Behaviours.GetBehaviour(index)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DDD50 }

{ @routine $6DDDA4 DScriptGetBaseObjectBehaviourCount }
function DScriptGetBaseObjectBehaviourCount(const objhnd: Integer): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
begin
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetBehavioursStored then
    Result := Obj.Behaviours.FCount
  else
    Result := 0;
end;
{ @end $6DDDA4 }

{ @routine $6DDDD4 DScriptEffectCreate }
function DScriptEffectCreate(gohnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWObjectEffect;
begin
  Item := nil;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if uniq then
        Item := TOSWObjectEffect(Obj.Effects.GetOrCreate(ItemClass))
      else
        if Obj.Effects.CanAdd(ItemClass) then
          Item := TOSWObjectEffect(Obj.Effects.AddNew(ItemClass));
        if Item <> nil then
        begin
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DDDD4 }

{ @routine $6DDE74 DScriptEffectCreateWithKey }
function DScriptEffectCreateWithKey(gohnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWObjectEffect;
  I: Integer;
begin
  Item := nil;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if key = '' then
        Item := TOSWObjectEffect(Obj.Effects.GetOrCreate(ItemClass))
      else
        begin
          I := Obj.Effects.IndexOfName(key, ItemClass);
          if I >= 0 then
          Item := TOSWObjectEffect(Obj.Effects.GetEffect(I))
        else
          if Obj.Effects.CanAdd(ItemClass) then
            begin
              Item := TOSWObjectEffect(Obj.Effects.AddNew(ItemClass));
              if Item <> nil then
              Item.SetName(key);
            end;
        end;
        if Item <> nil then
        begin
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DDE74 }

{ @routine $6DDF5C DScriptEffectClear }
procedure DScriptEffectClear(gohnd: Integer); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterBehaviourCollection(Obj.Effects);
    {$ENDIF}{$ENDIF}
    Obj.Effects.Clear;
  end;
end;
{ @end $6DDF5C }

{ @routine $6DDF90 DScriptEffectClearRequested }
procedure DScriptEffectClearRequested(gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
  ObjectEffect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.GetEffectsStored) then
    for Index := GameObject.Effects.FCount - 1 downto 0 do
    begin
      ObjectEffect := GameObject.Effects.GetEffect(Index);
      DMScript.FProject.GetSpacePartition.AddToDestroyList(ObjectEffect);
    end;
end;
{ @end $6DDF90 }

{ @routine $6DDFF8 DScriptGetEffectByClassName }
function DScriptGetEffectByClassName(gohnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  Obj: TXGameObject;
  ItemClass: TOSWCollectionItemClass;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      Result := BehaviourObjToScriptHandle(Obj.Effects.GetByClass(ItemClass));
    end;
end;
{ @end $6DDFF8 }

{ @routine $6DE058 DScriptGetEffectByKey }
function DScriptGetEffectByKey(gohnd: Integer; const key: AnsiString): Integer; stdcall;
var
  Obj: TXGameObject;
  I: Integer;
  Found: TOSWObjectEffect;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      I := Obj.Effects.IndexOfName(key);
      if (I >= 0) and (I < Obj.Effects.FCount) then
      Found := Obj.Effects.GetEffect(I)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DE058 }

{ @routine $6DE0BC DScriptGetEffectByIndex }
function DScriptGetEffectByIndex(gohnd: Integer; const index: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
  Found: TOSWObjectEffect;
begin
  Result := 0;
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      if (index >= 0) and (index < Obj.Effects.FCount) then
      Found := Obj.Effects.GetEffect(index)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DE0BC }

{ @routine $6DE114 DScriptGetEffectCount }
function DScriptGetEffectCount(gohnd: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    Result := Obj.Effects.FCount
  else
    Result := 0;
end;
{ @end $6DE114 }

{ @routine $6DE14C DScriptBaseObjectEffectCreate }
function DScriptBaseObjectEffectCreate(objhnd: Integer; const classname: AnsiString; uniq: Boolean; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWObjectEffect;
begin
  Item := nil;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if uniq then
        Item := TOSWObjectEffect(Obj.Effects.GetOrCreate(ItemClass))
      else
        if Obj.Effects.CanAdd(ItemClass) then
          Item := TOSWObjectEffect(Obj.Effects.AddNew(ItemClass));
        if Item <> nil then
        begin
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DE14C }

{ @routine $6DE1E4 DScriptBaseObjectEffectCreateWithKey }
function DScriptBaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: AnsiString; usecurrentparser: Boolean): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWObjectEffect;
  I: Integer;
begin
  Item := nil;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if Obj <> nil then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        if key = '' then
        Item := TOSWObjectEffect(Obj.Effects.GetOrCreate(ItemClass))
      else
        begin
          I := Obj.Effects.IndexOfName(key, ItemClass);
          if I >= 0 then
          Item := TOSWObjectEffect(Obj.Effects.GetEffect(I))
        else
          if Obj.Effects.CanAdd(ItemClass) then
            begin
              Item := TOSWObjectEffect(Obj.Effects.AddNew(ItemClass));
              if Item <> nil then
              Item.SetName(key);
            end;
        end;
        if Item <> nil then
        begin
          if usecurrentparser then
          Item.LoadFromStruct(DMScript.FActiveParser);
          Item.Reset;
        end;
      end;
    end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6DE1E4 }

{ @routine $6DE2C8 DScriptBaseObjectEffectClear }
procedure DScriptBaseObjectEffectClear(objhnd: Integer); stdcall;
var
  Obj: TOSWBaseSceneObject;
begin
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterBehaviourCollection(Obj.Effects);
    {$ENDIF}{$ENDIF}
    Obj.Effects.Clear;
  end;
end;
{ @end $6DE2C8 }

{ @routine $6DE2F8 DScriptGetBaseObjectEffectByClassName }
function DScriptGetBaseObjectEffectByClassName(objhnd: Integer; const classname: AnsiString): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  ItemClass: TOSWCollectionItemClass;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      ItemClass := FindOSWCollectionItemClass(classname);
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      Result := BehaviourObjToScriptHandle(Obj.Effects.GetByClass(ItemClass));
    end;
end;
{ @end $6DE2F8 }

{ @routine $6DE354 DScriptGetBaseObjectEffectByKey }
function DScriptGetBaseObjectEffectByKey(objhnd: Integer; const key: AnsiString): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  I: Integer;
  Found: TOSWObjectEffect;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      I := Obj.Effects.IndexOfName(key);
      if (I >= 0) and (I < Obj.Effects.FCount) then
      Found := Obj.Effects.GetEffect(I)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DE354 }

{ @routine $6DE3B4 DScriptGetBaseObjectEffectByIndex }
function DScriptGetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
  Found: TOSWObjectEffect;
begin
  Result := 0;
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    begin
      if (index >= 0) and (index < Obj.Effects.FCount) then
      Found := Obj.Effects.GetEffect(index)
    else
      Found := nil;
      Result := BehaviourObjToScriptHandle(Found);
    end;
end;
{ @end $6DE3B4 }

{ @routine $6DE408 DScriptGetBaseObjectEffectCount }
function DScriptGetBaseObjectEffectCount(objhnd: Integer): Integer; stdcall;
var
  Obj: TOSWBaseSceneObject;
begin
  Obj := GetBaseSceneObjectByHandle(objhnd);
  if (Obj <> nil) and Obj.GetEffectsStored then
    Result := Obj.Effects.FCount
  else
    Result := 0;
end;
{ @end $6DE408 }

{ @routine $6DE438 DScriptGetBehaviourIndex }
function DScriptGetBehaviourIndex(behaviour: Integer): Integer; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.Index
  else
    Result := 0;
end;
{ @end $6DE438 }

{ @routine $6DE454 DScriptSetBehaviourIndex }
procedure DScriptSetBehaviourIndex(behaviour, index: Integer); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetIndex(index);
end;
{ @end $6DE454 }

{ @routine $6DE470 DScriptGetBehaviourClassName }
function DScriptGetBehaviourClassName(behaviour: Integer): AnsiString; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.ClassName
  else
    Result := '';
end;
{ @end $6DE470 }

{ @routine $6DE4B8 DScriptGetBehaviourKey }
function DScriptGetBehaviourKey(behaviour: Integer): AnsiString; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.FName
  else
    Result := '';
end;
{ @end $6DE4B8 }

{ @routine $6DE4E8 DScriptSetBehaviourKey }
procedure DScriptSetBehaviourKey(behaviour: Integer; key: AnsiString); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetName(key);
end;
{ @end $6DE4E8 }

{ @routine $6DE538 DScriptGetBehaviourBaseObject }
function DScriptGetBehaviourBaseObject(behaviour: Integer): Integer; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := BehaviourObjToScriptHandle(Item.OwnerBaseSceneObject)
  else
    Result := 0;
end;
{ @end $6DE538 }

{ @routine $6DE55C DScriptIsEffect }
function DScriptIsEffect(handle: Integer): Boolean; stdcall;
begin
  Result := (handle <> 0) and (GetObjectEffectByHandle(handle) <> nil);
end;
{ @end $6DE55C }

{ @routine $6DE580 DScriptIsBehaviour }
function DScriptIsBehaviour(handle: Integer): Boolean; stdcall;
begin
  Result := (handle <> 0) and (GetBehaviourByHandle(handle) <> nil);
end;
{ @end $6DE580 }

{ @routine $6DE5A4 DScriptGetBehaviourPropertiesToParser }
function DScriptGetBehaviourPropertiesToParser(behaviour: Integer): Boolean; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
    begin
      Item := GetBaseBehaviourByHandle(behaviour);
      if Item <> nil then
      begin
        DMScript.FActiveParser.Clear;
        Item.SaveToStruct(DMScript.FActiveParser);
        Result := True;
      end;
    end;
end;
{ @end $6DE5A4 }

{ @routine $6DE5EC DScriptSetBehaviourPropertiesFromParser }
function DScriptSetBehaviourPropertiesFromParser(behaviour: Integer): Boolean; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
    begin
      Item := GetBaseBehaviourByHandle(behaviour);
      if Item <> nil then
      begin
        Item.LoadFromStruct(DMScript.FActiveParser);
        Result := True;
      end;
    end;
end;
{ @end $6DE5EC }

{ @routine $6DE628 DScriptGetBehaviourPropertiesToParserByHandle }
function DScriptGetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean; stdcall;
var
  Item: TOSWBaseBehaviour;
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := GetParserStructByHandle(parser);
  if Node <> nil then
    begin
      Item := GetBaseBehaviourByHandle(behaviour);
      if Item <> nil then
      begin
        Node.Clear;
        Item.SaveToStruct(Node);
        Result := True;
      end;
    end;
end;
{ @end $6DE628 }

{ @routine $6DE668 DScriptSetBehaviourPropertiesFromParserByHandle }
function DScriptSetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean; stdcall;
var
  Item: TOSWBaseBehaviour;
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := GetParserStructByHandle(parser);
  if Node <> nil then
    begin
      Item := GetBaseBehaviourByHandle(behaviour);
      if Item <> nil then
      begin
        Item.LoadFromStruct(Node);
        Result := True;
      end;
    end;
end;
{ @end $6DE668 }

{ @routine $6DE69C DScriptSetBehaviourBoolProperty }
procedure DScriptSetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString; value: Boolean); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetBoolProperty(name, value);
end;
{ @end $6DE69C }

{ @routine $6DE6BC DScriptSetBehaviourIntProperty }
procedure DScriptSetBehaviourIntProperty(behaviour: Integer; const name: AnsiString; value: Integer); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetIntProperty(name, value);
end;
{ @end $6DE6BC }

{ @routine $6DE6DC DScriptSetBehaviourFloatProperty }
procedure DScriptSetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString; value: Single); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetFloatProperty(name, value);
end;
{ @end $6DE6DC }

{ @routine $6DE6FC DScriptSetBehaviourStringProperty }
procedure DScriptSetBehaviourStringProperty(behaviour: Integer; const name: AnsiString; value: AnsiString); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetStringProperty(name, value);
end;
{ @end $6DE6FC }

{ @routine $6DE750 DScriptSetBehaviourVectorProperty }
procedure DScriptSetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z, w: Single); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetVectorProperty(name, x, y, z, w);
end;
{ @end $6DE750 }

{ @routine $6DE778 DScriptSetBehaviourAffineVectorProperty }
procedure DScriptSetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; x, y, z: Single); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.SetAffineVectorProperty(name, x, y, z);
end;
{ @end $6DE778 }

{ @routine $6DE79C DScriptGetBehaviourBoolProperty }
function DScriptGetBehaviourBoolProperty(behaviour: Integer; const name: AnsiString): Boolean; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.GetBoolProperty(name)
  else
    Result := False;
end;
{ @end $6DE79C }

{ @routine $6DE7BC DScriptGetBehaviourIntProperty }
function DScriptGetBehaviourIntProperty(behaviour: Integer; const name: AnsiString): Integer; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.GetIntProperty(name)
  else
    Result := 0;
end;
{ @end $6DE7BC }

{ @routine $6DE7DC DScriptGetBehaviourFloatProperty }
function DScriptGetBehaviourFloatProperty(behaviour: Integer; const name: AnsiString): Single; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.GetFloatProperty(name)
  else
    Result := 0;
end;
{ @end $6DE7DC }

{ @routine $6DE808 DScriptGetBehaviourStringProperty }
function DScriptGetBehaviourStringProperty(behaviour: Integer; const name: AnsiString): AnsiString; stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Result := Item.GetStringProperty(name)
  else
    Result := '';
end;
{ @end $6DE808 }

{ @routine $6DE83C DScriptGetBehaviourVectorProperty }
procedure DScriptGetBehaviourVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z, w: Single); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.GetVectorProperty(name, x, y, z, w)
  else
    begin
      x := 0;
      y := 0;
      z := 0;
      w := 0;
    end;
end;
{ @end $6DE83C }

{ @routine $6DE884 DScriptGetBehaviourAffineVectorProperty }
procedure DScriptGetBehaviourAffineVectorProperty(behaviour: Integer; const name: AnsiString; var x, y, z: Single); stdcall;
var
  Item: TOSWBaseBehaviour;
begin
  Item := GetBaseBehaviourByHandle(behaviour);
  if Item <> nil then
    Item.GetAffineVectorProperty(name, x, y, z)
  else
    begin
      x := 0;
      y := 0;
      z := 0;
    end;
end;
{ @end $6DE884 }

{ @routine $6DE8C0 DScriptCalcThrowBehaviourDirection }
procedure DScriptCalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Single); stdcall;
var
  W: Single;
  ThrowBehaviour: TXThrowBehaviour;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ThrowBehaviour := TXThrowBehaviour(ResolveBehaviourObjHandle(behaviour, TXThrowBehaviour));
  {$ELSE}
  ThrowBehaviour := TXThrowBehaviour(PtrInt(behaviour));
  {$ENDIF}{$ELSE}
  ThrowBehaviour := TXThrowBehaviour(PtrInt(behaviour));
  {$ENDIF}
  {$IFDEF LINUX}
  if IsValidObject(ThrowBehaviour, TXThrowBehaviour) then
  {$ELSE}
  if ThrowBehaviour <> nil then
  {$ENDIF}
  begin
    ThrowBehaviour.GetDirectionBySpeedAndTrgPos;
    ThrowBehaviour.GetVectorProperty('Direction', x, y, z, W);
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $6DE8C0 }

{ @routine $6DE920 DScriptSetupThrowBehaviourSpeed }
procedure DScriptSetupThrowBehaviourSpeed(behaviour: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  ThrowBehaviour: TXThrowBehaviour;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ThrowBehaviour := TXThrowBehaviour(ResolveBehaviourObjHandle(behaviour, TXThrowBehaviour));
  if ThrowBehaviour <> nil then
    ThrowBehaviour.SetupSpeedByDirection;
  {$ELSE}
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(behaviour)), TXThrowBehaviour) then
  {$ELSE}
  if behaviour <> 0 then
  {$ENDIF}
    TXThrowBehaviour(PtrInt(behaviour)).SetupSpeedByDirection;
  {$ENDIF}{$ELSE}
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(behaviour)), TXThrowBehaviour) then
  {$ELSE}
  if behaviour <> 0 then
  {$ENDIF}
    TXThrowBehaviour(PtrInt(behaviour)).SetupSpeedByDirection;
  {$ENDIF}
end;
{ @end $6DE920 }

{ @routine $6DE934 DScriptGetOrCreateBehaviourInertia }
function DScriptGetOrCreateBehaviourInertia(gohnd: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
  Inertia: TOSWBInertia;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    Inertia := GetOrCreateInertia(Obj);
    Result := BehaviourObjToScriptHandle(Inertia);
  end
  else Result := 0;
end;
{ @end $6DE934 }

{ @routine $6DE958 DScriptBehaviourInertiaApplyTranslationAcceleration }
procedure DScriptBehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Single); stdcall;
var
  Inertia: TOSWBInertia;
begin
  Inertia := GetInertiaByHandle(behaviour);
  if Inertia <> nil then Inertia.ApplyTranslationAcceleration(DMScript.FProject.FCadencer.GetProgressTimes.DeltaTime, VectorMake(accelx, accely, accelz, accelw));
end;
{ @end $6DE958 }

{ @routine $6DE9AC DScriptBehaviourInertiaApplyForce }
procedure DScriptBehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Single); stdcall;
var
  Inertia: TOSWBInertia;
begin
  Inertia := GetInertiaByHandle(behaviour);
  if Inertia <> nil then Inertia.ApplyForce(DMScript.FProject.FCadencer.GetProgressTimes.DeltaTime, VectorMake(forcex, forcey, forcez, forcew));
end;
{ @end $6DE9AC }

{ @routine $6DEA00 DScriptBehaviourInertiaApplyTorque }
procedure DScriptBehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Single); stdcall;
var
  Inertia: TOSWBInertia;
begin
  Inertia := GetInertiaByHandle(behaviour);
  if Inertia <> nil then Inertia.ApplyTorque(DMScript.FProject.FCadencer.GetProgressTimes.DeltaTime, turntorque, rolltorque, pitchtorque);
end;
{ @end $6DEA00 }

{ @routine $6DEA48 DScriptBehaviourInertiaMirrorTranslation }
procedure DScriptBehaviourInertiaMirrorTranslation(behaviour: Integer); stdcall;
var
  Inertia: TOSWBInertia;
begin
  Inertia := GetInertiaByHandle(behaviour);
  if Inertia <> nil then Inertia.MirrorTranslation;
end;
{ @end $6DEA48 }

{ @routine $6DEA60 DScriptBehaviourInertiaSurfaceBounce }
procedure DScriptBehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Single); stdcall;
var
  Inertia: TOSWBInertia;
begin
  Inertia := GetInertiaByHandle(behaviour);
  if Inertia <> nil then Inertia.SurfaceBounce(VectorMake(surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw), restitution);
end;
{ @end $6DEA60 }

{ @routine $6DEAA0 DScriptGetPFXManagerExisted }
function DScriptGetPFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername) <> nil;
end;
{ @end $6DEAA0 }

{ @routine $6DEAC8 DScriptGetOrCreatePFXManager }
function DScriptGetOrCreatePFXManager(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if Item = nil then
  begin
    Item := DMScript.FProject.Resources.FParticleFX.Add;
    Item.SetName(managername);
  end;
  Result := Item.Index;
end;
{ @end $6DEAC8 }

{ @routine $6DEB1C DScriptGetPFXManagerType }
function DScriptGetPFXManagerType(const managername: AnsiString): AnsiString; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if Item <> nil then Result := cTXPFXType[Item.PFXType]
  else Result := '';
end;
{ @end $6DEB1C }

{ @routine $6DEB6C DScriptSetPFXManagerType }
procedure DScriptSetPFXManagerType(const managername, pfxtype: AnsiString); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if Item <> nil then Item.SetPFXType(TXPFXType(GetEnumByName(cTXPFXType, pfxtype, 0)));
end;
{ @end $6DEB6C }

{ @routine $6DEBB4 DScriptDestroyPFXManager }
procedure DScriptDestroyPFXManager(const managername: AnsiString); stdcall;
var
  PFXItem: TXPFXItem;
begin
  PFXItem := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if PFXItem <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(PFXItem);
    {$ENDIF}{$ENDIF}
    PFXItem.Free;
  end;
end;
{ @end $6DEBB4 }

{ @routine $6DEBE0 DScriptSavePFXManagerToParser }
procedure DScriptSavePFXManagerToParser(const managername: AnsiString; const parser: Integer); stdcall;
var
  Manager: TXPFXItem;
  Node: TOSWParserStruct;
begin
  Manager := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  Node := GetParserStructByHandle(parser);
  if (Manager <> nil) and (Node <> nil) then
    Manager.SaveToStruct(Node);
end;
{ @end $6DEBE0 }

{ @routine $6DEC20 DScriptLoadPFXManagerFromParser }
procedure DScriptLoadPFXManagerFromParser(const managername: AnsiString; const parser: Integer); stdcall;
var
  Manager: TXPFXItem;
  Node: TOSWParserStruct;
begin
  Manager := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  Node := GetParserStructByHandle(parser);
  if (Manager <> nil) and (Node <> nil) then
    Manager.LoadFromStruct(Node);
end;
{ @end $6DEC20 }

{ @routine $6DEC60 DScriptGetPFXPerlinPFXManagerExisted }
function DScriptGetPFXPerlinPFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := True
  else
    Result := False;
end;
{ @end $6DEC60 }

{ @routine $6DEC9C DScriptGetPFXPerlinPFXManagerParticleCount }
function DScriptGetPFXPerlinPFXManagerParticleCount(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).ParticleCount
  else Result := 0;
end;
{ @end $6DEC9C }

{ @routine $6DECDC DScriptGetPFXPerlinPFXManagerZSort }
function DScriptGetPFXPerlinPFXManagerZSort(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FZSort
  else
    Result := False;
end;
{ @end $6DECDC }

{ @routine $6DED1C DScriptSetPFXPerlinPFXManagerZSort }
procedure DScriptSetPFXPerlinPFXManagerZSort(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FZSort := val;
end;
{ @end $6DED1C }

{ @routine $6DED58 DScriptGetPFXPerlinPFXManagerZTest }
function DScriptGetPFXPerlinPFXManagerZTest(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FZTest
  else
    Result := False;
end;
{ @end $6DED58 }

{ @routine $6DED98 DScriptSetPFXPerlinPFXManagerZTest }
procedure DScriptSetPFXPerlinPFXManagerZTest(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FZTest := val;
end;
{ @end $6DED98 }

{ @routine $6DEDD4 DScriptGetPFXPerlinPFXManagerAcceleration }
procedure DScriptGetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; var x: Single; var y: Single; var z: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
  begin
    x := TOSWPerlinPFXManager(Item.FManager).FAcceleration.FCoords[0];
    y := TOSWPerlinPFXManager(Item.FManager).FAcceleration.FCoords[1];
    z := TOSWPerlinPFXManager(Item.FManager).FAcceleration.FCoords[2];
  end;
end;
{ @end $6DEDD4 }

{ @routine $6DEE28 DScriptSetPFXPerlinPFXManagerAcceleration }
procedure DScriptSetPFXPerlinPFXManagerAcceleration(const managername: AnsiString; const x, y, z: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    begin
      TOSWPerlinPFXManager(Item.FManager).FAcceleration.SetCoordinate(0, x);
      TOSWPerlinPFXManager(Item.FManager).FAcceleration.SetCoordinate(1, y);
      TOSWPerlinPFXManager(Item.FManager).FAcceleration.SetCoordinate(2, z);
    end;
end;
{ @end $6DEE28 }

{ @routine $6DEE94 DScriptGetPFXPerlinPFXManagerFriction }
function DScriptGetPFXPerlinPFXManagerFriction(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FFriction
  else
    Result := 0;
end;
{ @end $6DEE94 }

{ @routine $6DEEDC DScriptSetPFXPerlinPFXManagerFriction }
procedure DScriptSetPFXPerlinPFXManagerFriction(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FFriction := val;
end;
{ @end $6DEEDC }

{ @routine $6DEF18 DScriptGetPFXPerlinPFXManagerBlendingMode }
function DScriptGetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString): AnsiString; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := cTBlendingMode[Ord(TOSWPerlinPFXManager(Item.FManager).FBlendingMode)]
  else Result := '';
end;
{ @end $6DEF18 }

{ @routine $6DEF70 DScriptSetPFXPerlinPFXManagerBlendingMode }
procedure DScriptSetPFXPerlinPFXManagerBlendingMode(const managername: AnsiString; const val: AnsiString); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
  begin
    TOSWPerlinPFXManager(Item.FManager).FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, val,
      Ord(TOSWPerlinPFXManager(Item.FManager).FBlendingMode)));
  end;
end;
{ @end $6DEF70 }

{ @routine $6DEFC4 DScriptGetPFXPerlinPFXManagerMixLSDiff0Factor }
function DScriptGetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FMixLSDiff0Factor
  else
    Result := 0;
end;
{ @end $6DEFC4 }

{ @routine $6DF010 DScriptSetPFXPerlinPFXManagerMixLSDiff0Factor }
procedure DScriptSetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FMixLSDiff0Factor := val;
end;
{ @end $6DF010 }

{ @routine $6DF050 DScriptGetPFXPerlinPFXManagerMixLSDiff0 }
function DScriptGetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FMixLSDiff0
  else
    Result := False;
end;
{ @end $6DF050 }

{ @routine $6DF090 DScriptSetPFXPerlinPFXManagerMixLSDiff0 }
procedure DScriptSetPFXPerlinPFXManagerMixLSDiff0(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FMixLSDiff0 := val;
end;
{ @end $6DF090 }

{ @routine $6DF0D0 DScriptGetPFXPerlinPFXManagerParticleSize }
function DScriptGetPFXPerlinPFXManagerParticleSize(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FParticleSize
  else Result := 1;
end;
{ @end $6DF0D0 }

{ @routine $6DF120 DScriptSetPFXPerlinPFXManagerParticleSize }
procedure DScriptSetPFXPerlinPFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).FParticleSize := val;
end;
{ @end $6DF120 }

{ @routine $6DF160 DScriptGetPFXPerlinPFXManagerShareLibMaterialName }
function DScriptGetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString): AnsiString; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FShareLibMaterialName
  else
    Result := '';
end;
{ @end $6DF160 }

{ @routine $6DF1B4 DScriptSetPFXPerlinPFXManagerShareLibMaterialName }
procedure DScriptSetPFXPerlinPFXManagerShareLibMaterialName(const managername: AnsiString; const val: AnsiString); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetShareLibMaterialName(val);
end;
{ @end $6DF1B4 }

{ @routine $6DF1F4 DScriptGetPFXPerlinPFXManagerRotation }
function DScriptGetPFXPerlinPFXManagerRotation(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FRotation
  else
    Result := 0;
end;
{ @end $6DF1F4 }

{ @routine $6DF240 DScriptSetPFXPerlinPFXManagerRotation }
procedure DScriptSetPFXPerlinPFXManagerRotation(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetRotation(val);
end;
{ @end $6DF240 }

{ @routine $6DF280 DScriptGetPFXPerlinPFXManagerAspectRatio }
function DScriptGetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FAspectRatio
  else
    Result := 0;
end;
{ @end $6DF280 }

{ @routine $6DF2CC DScriptSetPFXPerlinPFXManagerAspectRatio }
procedure DScriptSetPFXPerlinPFXManagerAspectRatio(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetAspectRatio(val);
end;
{ @end $6DF2CC }

{ @routine $6DF30C DScriptGetPFXPerlinPFXManagerColorMode }
function DScriptGetPFXPerlinPFXManagerColorMode(const managername: AnsiString): AnsiString; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := cTSpriteColorMode[TOSWPerlinPFXManager(Item.FManager).FColorMode]
  else Result := '';
end;
{ @end $6DF30C }

{ @routine $6DF368 DScriptSetPFXPerlinPFXManagerColorMode }
procedure DScriptSetPFXPerlinPFXManagerColorMode(const managername: AnsiString; const val: AnsiString); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
  begin
    TOSWPerlinPFXManager(Item.FManager).SetColorMode(TSpriteColorMode(GetEnumByName(cTSpriteColorMode, val,
      Ord(TOSWPerlinPFXManager(Item.FManager).FColorMode))));
  end;
end;
{ @end $6DF368 }

{ @routine $6DF3C4 DScriptGetPFXPerlinPFXManagerTexMapSize }
function DScriptGetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FTexMapSize
  else
    Result := 0;
end;
{ @end $6DF3C4 }

{ @routine $6DF404 DScriptSetPFXPerlinPFXManagerTexMapSize }
procedure DScriptSetPFXPerlinPFXManagerTexMapSize(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetTexMapSize(val);
end;
{ @end $6DF404 }

{ @routine $6DF444 DScriptGetPFXPerlinPFXManagerSmoothness }
function DScriptGetPFXPerlinPFXManagerSmoothness(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FSmoothness
  else
    Result := 0;
end;
{ @end $6DF444 }

{ @routine $6DF490 DScriptSetPFXPerlinPFXManagerSmoothness }
procedure DScriptSetPFXPerlinPFXManagerSmoothness(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetSmoothness(val);
end;
{ @end $6DF490 }

{ @routine $6DF4D0 DScriptGetPFXPerlinPFXManagerBrightness }
function DScriptGetPFXPerlinPFXManagerBrightness(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FBrightness
  else
    Result := 0;
end;
{ @end $6DF4D0 }

{ @routine $6DF51C DScriptSetPFXPerlinPFXManagerBrightness }
procedure DScriptSetPFXPerlinPFXManagerBrightness(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetBrightness(val);
end;
{ @end $6DF51C }

{ @routine $6DF55C DScriptGetPFXPerlinPFXManagerGamma }
function DScriptGetPFXPerlinPFXManagerGamma(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FGamma
  else
    Result := 0;
end;
{ @end $6DF55C }

{ @routine $6DF5A8 DScriptSetPFXPerlinPFXManagerGamma }
procedure DScriptSetPFXPerlinPFXManagerGamma(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetGamma(val);
end;
{ @end $6DF5A8 }

{ @routine $6DF5E8 DScriptGetPFXPerlinPFXManagerNoiseSeed }
function DScriptGetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FNoiseSeed
  else
    Result := 0;
end;
{ @end $6DF5E8 }

{ @routine $6DF628 DScriptSetPFXPerlinPFXManagerNoiseSeed }
procedure DScriptSetPFXPerlinPFXManagerNoiseSeed(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetNoiseSeed(val);
end;
{ @end $6DF628 }

{ @routine $6DF668 DScriptGetPFXPerlinPFXManagerNoiseScale }
function DScriptGetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FNoiseScale
  else
    Result := 0;
end;
{ @end $6DF668 }

{ @routine $6DF6A8 DScriptSetPFXPerlinPFXManagerNoiseScale }
procedure DScriptSetPFXPerlinPFXManagerNoiseScale(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetNoiseScale(val);
end;
{ @end $6DF6A8 }

{ @routine $6DF6E8 DScriptGetPFXPerlinPFXManagerNoiseAmplitude }
function DScriptGetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := TOSWPerlinPFXManager(Item.FManager).FNoiseAmplitude
  else
    Result := 0;
end;
{ @end $6DF6E8 }

{ @routine $6DF728 DScriptSetPFXPerlinPFXManagerNoiseAmplitude }
procedure DScriptSetPFXPerlinPFXManagerNoiseAmplitude(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    TOSWPerlinPFXManager(Item.FManager).SetNoiseAmplitude(val);
end;
{ @end $6DF728 }

{ @routine $6DF768 DScriptGetPFXPerlinPFXManagerSpritesPerTexture }
function DScriptGetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString): AnsiString; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := cTSpritesPerTexture[TOSWPerlinPFXManager(Item.FManager).FSpritesPerTexture]
  else Result := '';
end;
{ @end $6DF768 }

{ @routine $6DF7C4 DScriptSetPFXPerlinPFXManagerSpritesPerTexture }
procedure DScriptSetPFXPerlinPFXManagerSpritesPerTexture(const managername: AnsiString; const val: AnsiString); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
  begin
    TOSWPerlinPFXManager(Item.FManager).SetSpritesPerTexture(TSpritesPerTexture(GetEnumByName(cTSpritesPerTexture, val,
      Ord(TOSWPerlinPFXManager(Item.FManager).FSpritesPerTexture))));
  end;
end;
{ @end $6DF7C4 }

{ @routine $6DF820 DScriptGetPFXTracerFXManagerExisted }
function DScriptGetPFXTracerFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsTracerExist(managername);
end;
{ @end $6DF820 }

{ @routine $6DF840 DScriptGetPFXFountainFXManagerExisted }
function DScriptGetPFXFountainFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsFountainExist(managername);
end;
{ @end $6DF840 }

{ @routine $6DF860 DScriptGetPFXTrailFXManagerExisted }
function DScriptGetPFXTrailFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsTrailExist(managername);
end;
{ @end $6DF860 }

{ @routine $6DF880 DScriptGetPFXAtmosphereFXManagerExisted }
function DScriptGetPFXAtmosphereFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsAtmosphereExist(managername);
end;
{ @end $6DF880 }

{ @routine $6DF8A0 DScriptGetPFXSpriteFXManagerExisted }
function DScriptGetPFXSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsSpriteExist(managername);
end;
{ @end $6DF8A0 }

{ @routine $6DF8C0 DScriptGetPFXAnimatedSpriteFXManagerExisted }
function DScriptGetPFXAnimatedSpriteFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsAnimatedSpriteExist(managername);
end;
{ @end $6DF8C0 }

{ @routine $6DF8E0 DScriptGetPFXThorFXManagerExisted }
function DScriptGetPFXThorFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsThorExist(managername);
end;
{ @end $6DF8E0 }

{ @routine $6DF900 DScriptGetPFXThorFXManagerMaxPoints }
function DScriptGetPFXThorFXManagerMaxPoints(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxThor) then
    Result := TOSWThorFXManager(Item.FManager).FMaxPoints
  else
    Result := 0;
end;
{ @end $6DF900 }

{ @routine $6DF940 DScriptSetPFXThorFXManagerMaxPoints }
procedure DScriptSetPFXThorFXManagerMaxPoints(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxThor) then
    TOSWThorFXManager(Item.FManager).SetMaxPoints(val);
end;
{ @end $6DF940 }

{ @routine $6DF980 DScriptGetPFXFireFXManagerExisted }
function DScriptGetPFXFireFXManagerExisted(const managername: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.Resources.FParticleFX.IsFireExist(managername);
end;
{ @end $6DF980 }

{ @routine $6DF9A0 DScriptGetPFXFireFXManagerParticleCount }
function DScriptGetPFXFireFXManagerParticleCount(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FParticleCount
  else
    Result := 0;
end;
{ @end $6DF9A0 }

{ @routine $6DF9E0 DScriptGetPFXFireFXManagerFireDir }
procedure DScriptGetPFXFireFXManagerFireDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
  begin
    x := TOSWFireFXManager(Item.FManager).FFireDir.FCoords[0];
    y := TOSWFireFXManager(Item.FManager).FFireDir.FCoords[1];
    z := TOSWFireFXManager(Item.FManager).FFireDir.FCoords[2];
    w := TOSWFireFXManager(Item.FManager).FFireDir.FCoords[3];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
    w := 0;
  end;
end;
{ @end $6DF9E0 }

{ @routine $6DFA58 DScriptSetPFXFireFXManagerFireDir }
procedure DScriptSetPFXFireFXManagerFireDir(const managername: AnsiString; x, y, z, w: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireDir.SetAsVector(VectorMake(x, y, z, w));
end;
{ @end $6DFA58 }

{ @routine $6DFAB4 DScriptGetPFXFireFXManagerInitialDir }
procedure DScriptGetPFXFireFXManagerInitialDir(const managername: AnsiString; var x: Single; var y: Single; var z: Single; var w: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
  begin
    x := TOSWFireFXManager(Item.FManager).FInitialDir.FCoords[0];
    y := TOSWFireFXManager(Item.FManager).FInitialDir.FCoords[1];
    z := TOSWFireFXManager(Item.FManager).FInitialDir.FCoords[2];
    w := TOSWFireFXManager(Item.FManager).FInitialDir.FCoords[3];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
    w := 0;
  end;
end;
{ @end $6DFAB4 }

{ @routine $6DFB2C DScriptSetPFXFireFXManagerInitialDir }
procedure DScriptSetPFXFireFXManagerInitialDir(const managername: AnsiString; x, y, z, w: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FInitialDir.SetAsVector(VectorMake(x, y, z, w));
end;
{ @end $6DFB2C }

{ @routine $6DFB88 DScriptGetPFXFireFXManagerMaxParticles }
function DScriptGetPFXFireFXManagerMaxParticles(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FMaxParticles
  else
    Result := 0;
end;
{ @end $6DFB88 }

{ @routine $6DFBC8 DScriptSetPFXFireFXManagerMaxParticles }
procedure DScriptSetPFXFireFXManagerMaxParticles(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).SetMaxParticles(val);
end;
{ @end $6DFBC8 }

{ @routine $6DFC08 DScriptGetPFXFireFXManagerParticleSize }
function DScriptGetPFXFireFXManagerParticleSize(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FParticleSize
  else
    Result := 0;
end;
{ @end $6DFC08 }

{ @routine $6DFC50 DScriptSetPFXFireFXManagerParticleSize }
procedure DScriptSetPFXFireFXManagerParticleSize(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FParticleSize := val;
end;
{ @end $6DFC50 }

{ @routine $6DFC8C DScriptGetPFXFireFXManagerInnerColor }
procedure DScriptGetPFXFireFXManagerInnerColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
  begin
    r := TOSWFireFXManager(Item.FManager).FInnerColor.Channels[0];
    g := TOSWFireFXManager(Item.FManager).FInnerColor.Channels[1];
    b := TOSWFireFXManager(Item.FManager).FInnerColor.Channels[2];
    a := TOSWFireFXManager(Item.FManager).FInnerColor.Channels[3];
  end
  else
  begin
    r := 0;
    g := 0;
    b := 0;
    a := 0;
  end;
end;
{ @end $6DFC8C }

{ @routine $6DFD04 DScriptSetPFXFireFXManagerInnerColor }
procedure DScriptSetPFXFireFXManagerInnerColor(const managername: AnsiString; r, g, b, a: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FInnerColor.SetColor(r, g, b, a);
end;
{ @end $6DFD04 }

{ @routine $6DFD50 DScriptGetPFXFireFXManagerOuterColor }
procedure DScriptGetPFXFireFXManagerOuterColor(const managername: AnsiString; var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
  begin
    r := TOSWFireFXManager(Item.FManager).FOuterColor.Channels[0];
    g := TOSWFireFXManager(Item.FManager).FOuterColor.Channels[1];
    b := TOSWFireFXManager(Item.FManager).FOuterColor.Channels[2];
    a := TOSWFireFXManager(Item.FManager).FOuterColor.Channels[3];
  end
  else
  begin
    r := 0;
    g := 0;
    b := 0;
    a := 0;
  end;
end;
{ @end $6DFD50 }

{ @routine $6DFDC8 DScriptSetPFXFireFXManagerOuterColor }
procedure DScriptSetPFXFireFXManagerOuterColor(const managername: AnsiString; r, g, b, a: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FOuterColor.SetColor(r, g, b, a);
end;
{ @end $6DFDC8 }

{ @routine $6DFE14 DScriptGetPFXFireFXManagerFireDensity }
function DScriptGetPFXFireFXManagerFireDensity(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FFireDensity
  else
    Result := 0;
end;
{ @end $6DFE14 }

{ @routine $6DFE5C DScriptSetPFXFireFXManagerFireDensity }
procedure DScriptSetPFXFireFXManagerFireDensity(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireDensity := val;
end;
{ @end $6DFE5C }

{ @routine $6DFE98 DScriptGetPFXFireFXManagerFireEvaporation }
function DScriptGetPFXFireFXManagerFireEvaporation(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FFireEvaporation
  else
    Result := 0;
end;
{ @end $6DFE98 }

{ @routine $6DFEE0 DScriptSetPFXFireFXManagerFireEvaporation }
procedure DScriptSetPFXFireFXManagerFireEvaporation(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireEvaporation := val;
end;
{ @end $6DFEE0 }

{ @routine $6DFF1C DScriptGetPFXFireFXManagerFireCrown }
function DScriptGetPFXFireFXManagerFireCrown(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FFireCrown
  else
    Result := 0;
end;
{ @end $6DFF1C }

{ @routine $6DFF64 DScriptSetPFXFireFXManagerFireCrown }
procedure DScriptSetPFXFireFXManagerFireCrown(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireCrown := val;
end;
{ @end $6DFF64 }

{ @routine $6DFFA0 DScriptGetPFXFireFXManagerParticleLife }
function DScriptGetPFXFireFXManagerParticleLife(const managername: AnsiString): Integer; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FParticleLife
  else
    Result := 0;
end;
{ @end $6DFFA0 }

{ @routine $6DFFE0 DScriptSetPFXFireFXManagerParticleLife }
procedure DScriptSetPFXFireFXManagerParticleLife(const managername: AnsiString; const val: Integer); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FParticleLife := val;
end;
{ @end $6DFFE0 }

{ @routine $6E001C DScriptGetPFXFireFXManagerFireBurst }
function DScriptGetPFXFireFXManagerFireBurst(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FFireBurst
  else
    Result := 0;
end;
{ @end $6E001C }

{ @routine $6E0064 DScriptSetPFXFireFXManagerFireBurst }
procedure DScriptSetPFXFireFXManagerFireBurst(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireBurst := val;
end;
{ @end $6E0064 }

{ @routine $6E00A0 DScriptGetPFXFireFXManagerFireRadius }
function DScriptGetPFXFireFXManagerFireRadius(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FFireRadius
  else
    Result := 0;
end;
{ @end $6E00A0 }

{ @routine $6E00E8 DScriptSetPFXFireFXManagerFireRadius }
procedure DScriptSetPFXFireFXManagerFireRadius(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FFireRadius := val;
end;
{ @end $6E00E8 }

{ @routine $6E0124 DScriptGetPFXFireFXManagerDisabled }
function DScriptGetPFXFireFXManagerDisabled(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FDisabled
  else
    Result := False;
end;
{ @end $6E0124 }

{ @routine $6E0164 DScriptSetPFXFireFXManagerDisabled }
procedure DScriptSetPFXFireFXManagerDisabled(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FDisabled := val;
end;
{ @end $6E0164 }

{ @routine $6E01A0 DScriptGetPFXFireFXManagerPaused }
function DScriptGetPFXFireFXManagerPaused(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FPaused
  else
    Result := False;
end;
{ @end $6E01A0 }

{ @routine $6E01E0 DScriptSetPFXFireFXManagerPaused }
procedure DScriptSetPFXFireFXManagerPaused(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FPaused := val;
end;
{ @end $6E01E0 }

{ @routine $6E021C DScriptGetPFXFireFXManagerParticleInterval }
function DScriptGetPFXFireFXManagerParticleInterval(const managername: AnsiString): Single; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FParticleInterval
  else
    Result := 0;
end;
{ @end $6E021C }

{ @routine $6E0264 DScriptSetPFXFireFXManagerParticleInterval }
procedure DScriptSetPFXFireFXManagerParticleInterval(const managername: AnsiString; const val: Single); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FParticleInterval := val;
end;
{ @end $6E0264 }

{ @routine $6E02A0 DScriptGetPFXFireFXManagerUseInterval }
function DScriptGetPFXFireFXManagerUseInterval(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FUseInterval
  else
    Result := False;
end;
{ @end $6E02A0 }

{ @routine $6E02E0 DScriptSetPFXFireFXManagerUseInterval }
procedure DScriptSetPFXFireFXManagerUseInterval(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FUseInterval := val;
end;
{ @end $6E02E0 }

{ @routine $6E031C DScriptGetPFXFireFXManagerNoZWrite }
function DScriptGetPFXFireFXManagerNoZWrite(const managername: AnsiString): Boolean; stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := TOSWFireFXManager(Item.FManager).FNoZWrite
  else
    Result := False;
end;
{ @end $6E031C }

{ @routine $6E035C DScriptSetPFXFireFXManagerNoZWrite }
procedure DScriptSetPFXFireFXManagerNoZWrite(const managername: AnsiString; const val: Boolean); stdcall;
var
  Item: TXPFXItem;
begin
  Item := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
  if (Item <> nil) and (Item.PFXType = pfxFire) then
    TOSWFireFXManager(Item.FManager).FNoZWrite := val;
end;
{ @end $6E035C }

{ @routine $6E0398 DScriptEffectSourcePFXBurst }
procedure DScriptEffectSourcePFXBurst(const effect: Integer; time: Single; nb: Integer); stdcall;
var
  Source: TOSWSourcePFXEffect;
begin
  Source := GetSourcePFXEffectByHandle(effect);
  if Source <> nil then Source.Burst(time, nb);
end;
{ @end $6E0398 }

{ @routine $6E03C0 DScriptEffectSourcePFXIsotropicExplosion }
procedure DScriptEffectSourcePFXIsotropicExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall;
var
  Source: TOSWSourcePFXEffect;
begin
  Source := GetSourcePFXEffectByHandle(effect);
  if Source <> nil then Source.IsotropicExplosion(time, mininitialspeed, maxinitialspeed, nbparticles);
end;
{ @end $6E03C0 }

{ @routine $6E03EC DScriptEffectSourcePFXRingExplosion }
procedure DScriptEffectSourcePFXRingExplosion(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; nbparticles: Integer); stdcall;
var
  Source: TOSWSourcePFXEffect;
begin
  Source := GetSourcePFXEffectByHandle(effect);
  if Source <> nil then Source.RingExplosion(time, mininitialspeed, maxinitialspeed, nbparticles);
end;
{ @end $6E03EC }

{ @routine $6E0418 DScriptEffectSourcePFXRingExplosionXY }
procedure DScriptEffectSourcePFXRingExplosionXY(const effect: Integer; time: Single; mininitialspeed, maxinitialspeed: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall;
var
  Source: TOSWSourcePFXEffect;
begin
  Source := GetSourcePFXEffectByHandle(effect);
  if Source <> nil then Source.RingExplosion(time, mininitialspeed, maxinitialspeed,
      AffineVectorMake(ringxvectorx, ringxvectory, ringxvectorz), AffineVectorMake(ringyvectorx, ringyvectory, ringyvectorz), nbparticles);
end;
{ @end $6E0418 }

{ @routine $6E047C DScriptEffectFireFXInit }
procedure DScriptEffectFireFXInit(const effect: Integer); stdcall;
var
  Fire: TOSWBFireFX;
begin
  Fire := GetFireFXByHandle(effect);
  if (Fire <> nil) and (Fire.FManager <> nil) then Fire.FManager.FireInit;
end;
{ @end $6E047C }

{ @routine $6E04A0 DScriptEffectFireFXIsotropicExplosion }
procedure DScriptEffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; nbparticles: Integer); stdcall;
var
  Fire: TOSWBFireFX;
begin
  Fire := GetFireFXByHandle(effect);
  if (Fire <> nil) and (Fire.FManager <> nil) and (Fire.FOwner <> nil) and (Fire.FOwner.Owner <> nil) then
    Fire.FManager.IsotropicExplosion(TOSWBaseSceneObject(Fire.FOwner.Owner), mininitialspeed, maxinitialspeed, lifeboostfactor, nbparticles);
end;
{ @end $6E04A0 }

{ @routine $6E04E4 DScriptEffectFireFXRingExplosion }
procedure DScriptEffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Single; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Single; nbparticles: Integer); stdcall;
var
  Fire: TOSWBFireFX;
begin
  Fire := GetFireFXByHandle(effect);
  if (Fire <> nil) and (Fire.FManager <> nil) and (Fire.FOwner <> nil) and (Fire.FOwner.Owner <> nil) then
    Fire.FManager.RingExplosion(TOSWBaseSceneObject(Fire.FOwner.Owner), mininitialspeed, maxinitialspeed, lifeboostfactor,
      AffineVectorMake(ringxvectorx, ringxvectory, ringxvectorz), AffineVectorMake(ringyvectorx, ringyvectory, ringyvectorz), nbparticles);
end;
{ @end $6E04E4 }

{ @routine $6E055C DScriptGetHighlightRenderSettings }
procedure DScriptGetHighlightRenderSettings(var size: Single; var dirx: Single; var diry: Single; var dirz: Single; var texs: Integer; var scaling: Boolean; var visible: Boolean); stdcall;
begin
  size := DMScript.FProject.RenderTree.FHighlightRender.FSize;
  dirx := DMScript.FProject.RenderTree.FHighlightRender.FDirectionVector[0];
  diry := DMScript.FProject.RenderTree.FHighlightRender.FDirectionVector[1];
  dirz := DMScript.FProject.RenderTree.FHighlightRender.FDirectionVector[2];
  texs := DMScript.FProject.RenderTree.FHighlightRender.FReferenceTextureSize;
  scaling := DMScript.FProject.RenderTree.FHighlightRender.FUseObjectScale;
  visible := DMScript.FProject.RenderTree.FHighlightRender.FVisible;
end;
{ @end $6E055C }

{ @routine $6E0634 DScriptSetHighlightRenderSettings }
procedure DScriptSetHighlightRenderSettings(const size, dirx, diry, dirz: Single; texs: Integer; scaling, visible: Boolean); stdcall;
var
  Direction: TAffineVector;
begin
  DMScript.FProject.RenderTree.FHighlightRender.FSize := size;
  Direction := AffineVectorMake(dirx, diry, dirz);
  DMScript.FProject.RenderTree.FHighlightRender.FDirectionVector := Direction;
  DMScript.FProject.RenderTree.FHighlightRender.FReferenceTextureSize := texs;
  DMScript.FProject.RenderTree.FHighlightRender.FUseObjectScale := scaling;
  DMScript.FProject.RenderTree.FHighlightRender.SetVisible(visible);
end;
{ @end $6E0634 }

{ @routine $6E06F0 DScriptEffectHighlightGetOrCreate }
function DScriptEffectHighlightGetOrCreate(hnd: Integer; key: AnsiString; visible: Boolean; mat: AnsiString): Integer; stdcall;
var
  Obj: TXGameObject;
  Item: TOSWCollectionItem;
  I: Integer;
begin
  Item := nil;
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    if key = '' then Item := Obj.Effects.GetOrCreate(TXHighlightEffect)
    else
    begin
      I := Obj.Effects.IndexOfName(key, TXHighlightEffect);
      if I >= 0 then Item := Obj.Effects.GetEffect(I)
      else if Obj.Effects.CanAdd(TXHighlightEffect) then
      begin
        Item := Obj.Effects.AddNew(TXHighlightEffect);
        if Item <> nil then Item.SetName(key);
      end;
    end;
    if Item <> nil then
    begin
      with TXHighlightEffect(Item) do
      begin
        FHighlightRender := DMScript.FProject.RenderTree.FHighlightRender;
        SetMaterialName(mat);
        FVisible := visible;
      end;
    end;
  end;
  Result := BehaviourObjToScriptHandle(Item);
end;
{ @end $6E06F0 }

{ @routine $6E0808 DScriptEffectHighlightRemove }
procedure DScriptEffectHighlightRemove(hnd: Integer; key: AnsiString); stdcall;
var
  I: Integer;
  Item: TXHighlightEffect;
  Obj: TXGameObject;
begin
  Item := nil;
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    if key = '' then Item := TXHighlightEffect(Obj.Effects.GetByClass(TXHighlightEffect))
    else
    begin
      I := Obj.Effects.IndexOfName(key, TXHighlightEffect);
      if I >= 0 then Item := TXHighlightEffect(Obj.Effects.GetEffect(I));
    end;
    if Item <> nil then DMScript.FProject.RenderTree.FHighlightRender.DelMaterialInd(Obj, Item.FMaterialIndex);
  end;
end;
{ @end $6E0808 }

// @unit-initialization $6E08F8
// @unit-finalization $6E08C8
initialization
finalization
end.
