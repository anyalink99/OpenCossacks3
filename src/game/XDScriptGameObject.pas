unit XDScriptGameObject;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XGameObject, XPlayer, OSWParticleFX, OSWScene, OSWThorFX, OSWMisc, XAnimation, XCollisionInertia, XProject, XProperty, OSWGeometry, XGroup, XParticleFX, SysUtils, OSWAnimatedSprite, OSWAtmosphere, OSWFireFX, OSWFountainFX, OSWSpriteFX, OSWTrail, XTracerFX, XTrackPoint;

function RegisterUnit1(ScriptUnit: TDSUnit): Boolean; // @addr $62BA2C
function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $633498

function DScriptGetGameObjectIsParent(const gohandle: Integer): Boolean; stdcall; // @addr $653058
procedure DScriptGameObjectMyResetDirUp; stdcall; // @addr $65307C
procedure DScriptGameObjectResetDirUpByHandle(const gohandle: Integer); stdcall; // @addr $6530D8
function DScriptGetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: AnsiString): Integer; stdcall; // @addr $653134
function DScriptGetGameObjectMyChildStrExistsBaseName(const csubbasename: AnsiString): Integer; stdcall; // @addr $6531EC
procedure DScriptGameObjectAnimationControllerStatesInclude(const gohandle, state: Integer); stdcall; // @addr $6532AC
procedure DScriptGameObjectAnimationControllerStatesExclude(const gohandle, state: Integer); stdcall; // @addr $653304
function DScriptGameObjectAddNewChild(const gohandle: Integer; const racename: AnsiString; const basename: AnsiString): Integer; stdcall; // @addr $65335C
function DScriptGameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer; stdcall; // @addr $653390
function DScriptGetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer; stdcall; // @addr $653474
procedure DScriptGameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer); stdcall; // @addr $6534C4
function DScriptGameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer; stdcall; // @addr $653548
procedure DScriptSetGameObjectMatrixByHandle(const gohandle: Integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Single); stdcall; // @addr $65362C
procedure DScriptSetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean); stdcall; // @addr $653734
function DScriptGetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean; stdcall; // @addr $653754
procedure DScriptSetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean); stdcall; // @addr $653778
function DScriptGetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean; stdcall; // @addr $653798
function DScriptGetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer; stdcall; // @addr $6537BC
procedure DScriptGameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer); stdcall; // @addr $65380C
procedure DScriptGameObjectDestroyByHandle(const gohandle: Integer); stdcall; // @addr $653898
procedure DScriptGameObjectRequestToDestroyByHandle(const gohnd: Integer); stdcall; // @addr $6538B8
function DScriptGameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer; stdcall; // @addr $6538E8
function DScriptGameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean; stdcall; // @addr $653990
function DScriptGameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean; stdcall; // @addr $653ABC
procedure DScriptGameObjectRestartAutoChildrenProperty(const gohandle: Integer); stdcall; // @addr $653C5C
function DScriptGetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer; stdcall; // @addr $653CA0
function DScriptGameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Single; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: AnsiString; const calcasap: Boolean): Integer; stdcall; // @addr $653D18
function DScriptGameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Single; usethread, useclear: Boolean): Integer; stdcall; // @addr $653DCC
function DScriptGameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Single; usethread, useclear: Boolean): Integer; stdcall; // @addr $653E68
procedure DScriptSetGameObjectTagPathDataThread(const gohandle, tag: Integer); stdcall; // @addr $653F00
function DScriptGetGameObjectTagPathDataThread(const gohandle: Integer): Integer; stdcall; // @addr $653F24
function DScriptGetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean; stdcall; // @addr $653F48
procedure DScriptGameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: AnsiString; fhisrelquart_equal, fmyrelq_equal: Integer); stdcall; // @addr $65405C
procedure DScriptGObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: AnsiString); stdcall; // @addr $6543D8
function DScriptGetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer; stdcall; // @addr $654690
function DScriptGetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer; stdcall; // @addr $6547AC
procedure DScriptDoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: AnsiString); stdcall; // @addr $654854
procedure DScriptDoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: AnsiString); stdcall; // @addr $654998
procedure DScriptDoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: AnsiString); stdcall; // @addr $654B20
procedure DScriptDoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: AnsiString); stdcall; // @addr $654C84
function DScriptCreatePoolGameObjectHandle(const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall; // @addr $654E0C
procedure DScriptFreeToPoolGameObjectHandle(gohandle: Integer); stdcall; // @addr $654F24
procedure DScriptFreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Single); stdcall; // @addr $655058
function DScriptGetGameObjectRaceTag(gohandle: Integer): Integer; stdcall; // @addr $65508C
procedure DScriptSetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean); stdcall; // @addr $6552E8
function DScriptGetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean; stdcall; // @addr $655308
procedure DScriptSetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Single); stdcall; // @addr $65532C
function DScriptGetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Single; stdcall; // @addr $65534C
procedure DScriptSetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer); stdcall; // @addr $65537C
function DScriptGetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer; stdcall; // @addr $65539C
procedure DScriptGameObjectMyTrackPointInsert(ind: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $6468D0
procedure DScriptGameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $646930
procedure DScriptGameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $646980
procedure DScriptGameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer); stdcall; // @addr $6469F4
procedure DScriptSetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DFF8
procedure DScriptSetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64E044
procedure DScriptSetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64E090
procedure DScriptSetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64E0DC
procedure DScriptSetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64E118
procedure DScriptSetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64E154
function DScriptGameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Single; var resx: Single; var resz: Single): Integer; stdcall; // @addr $6553C0
function DScriptGetWallCollidedCount(gohandle: Integer): Integer; stdcall; // @addr $655450
function DScriptGetWallMaxCollidedCount(gohandle: Integer): Integer; stdcall; // @addr $6554E4
function DScriptOctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Single; dir_x, dir_y, dir_z: Single; var p_x, p_y, p_z: Single; var n_x, n_y, n_z: Single): Boolean; stdcall; // @addr $6550B8
function DScriptOctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Single; dir_x, dir_y, dir_z: Single; var p_x, p_y, p_z: Single; var n_x, n_y, n_z: Single): Boolean; stdcall; // @addr $655150
procedure DScriptGameObjectResetFrameAnimationBlend(gohandle: Integer); stdcall; // @addr $6551E8
procedure DScriptSetGameObjectOrientationByHandle(gohandle: Integer; up_x: Single; up_y: Single; up_z: Single; dir_x: Single; dir_y: Single; dir_z: Single); stdcall; // @addr $655208
procedure DScriptGetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Single; var up_y: Single; var up_z: Single; var dir_x: Single; var dir_y: Single; var dir_z: Single); stdcall; // @addr $655248
function DScriptGetGameObjectParentHandle(gohandle: Integer): Integer; stdcall; // @addr $6552C8
procedure DScriptSetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean); stdcall; // @addr $65558C
procedure DScriptSetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: AnsiString); stdcall; // @addr $6555FC
procedure DScriptSetGameObjectColIntMaskTestUnitOptionByHandle(const gohandle: Integer; const testunitoption: AnsiString); stdcall; // @unbound
procedure DScriptSetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: AnsiString); stdcall; // @addr $655648
procedure DScriptSetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: AnsiString); stdcall; // @addr $655694
function DScriptGetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer; stdcall; // @addr $655884
function DScriptGetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Single): Boolean; stdcall; // @addr $655930
procedure DScriptGetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Single); stdcall; // @addr $6559DC
function DScriptGetGameObjectOnStateDestroyByHandle(const gohandle: Integer): AnsiString; stdcall; // @addr $655A34 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: AnsiString); stdcall; // @addr $655A7C
procedure DScriptSetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer); stdcall; // @addr $655AB8
function DScriptGetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer; stdcall; // @addr $655B00
function DScriptGetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer; stdcall; // @addr $655B28
function DScriptGetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer; stdcall; // @addr $655B5C
function DScriptGetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer; stdcall; // @addr $655BE8
procedure DScriptGameObjectDeleteWantWallCellByHandle(const gohandle: Integer); stdcall; // @addr $655C10
function DScriptGameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: AnsiString; const AStatic, enabled: Boolean; const interval: Integer): Integer; stdcall; // @addr $655C38
procedure DScriptGameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer); stdcall; // @addr $655D20
function DScriptGetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $655D94
procedure DScriptSetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean); stdcall; // @addr $655DB8
function DScriptGetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $655DFC
procedure DScriptSetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean); stdcall; // @addr $655E38
function DScriptGetGameObjectIntervalFactorByHandle(const gohandle: Integer): Single; stdcall; // @addr $655E74
procedure DScriptSetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Single); stdcall; // @addr $655EAC
function DScriptGetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $655ED4
procedure DScriptSetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $655EFC
function DScriptGetGameObjectStartFrameByHandle(const gohandle: Integer): Integer; stdcall; // @addr $655F24
procedure DScriptSetGameObjectStartFrameByHandle(const gohandle, startframe: Integer); stdcall; // @addr $655F48
function DScriptGetGameObjectEndFrameByHandle(const gohandle: Integer): Integer; stdcall; // @addr $655F94
procedure DScriptSetGameObjectEndFrameByHandle(const gohandle, endframe: Integer); stdcall; // @addr $655FB8
function DScriptGetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer; stdcall; // @addr $656004
procedure DScriptSetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer); stdcall; // @addr $656028
function DScriptGetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer; stdcall; // @addr $656074
procedure DScriptSetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer); stdcall; // @addr $65609C
function DScriptGetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer; stdcall; // @addr $6560C4
procedure DScriptSetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer); stdcall; // @addr $6560EC
function DScriptGetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer; stdcall; // @addr $656114
procedure DScriptSetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer); stdcall; // @addr $65613C
function DScriptGetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer; stdcall; // @addr $65618C
procedure DScriptSetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer); stdcall; // @addr $6561B4
function DScriptGetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer; stdcall; // @addr $656204
procedure DScriptSetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer); stdcall; // @addr $656234
procedure DScriptSetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Single); stdcall; // @addr $656260
function DScriptGetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: AnsiString; var startframe: Integer; var endframe: Integer): Boolean; stdcall; // @addr $6562B0
function DScriptGetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: AnsiString): Integer; stdcall; // @addr $656330
function DScriptGetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer; stdcall; // @addr $6563E8
procedure DScriptGameObjectMySwitchToFrameAnimationBlend(const name: AnsiString; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64F824
procedure DScriptGameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64F89C
procedure DScriptGameObjectMySwitchToAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64F910
procedure DScriptGameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64F9AC
procedure DScriptGameObjectMySwitchToFBAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FA3C
procedure DScriptGameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FAD8
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FB68
procedure DScriptGameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FC30
procedure DScriptGameObjectMySwitchToAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FCEC
procedure DScriptGameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FD64
procedure DScriptGameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FDD4
procedure DScriptGameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FE4C
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FEBC
procedure DScriptGameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall; // @addr $64FF38
function DScriptGetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $65650C
procedure DScriptSetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean); stdcall; // @addr $656534
procedure DScriptGetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer); stdcall; // @addr $65655C
procedure DScriptSetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer); stdcall; // @addr $6565B8
function DScriptGameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: AnsiString): Integer; stdcall; // @addr $6565F4
function DScriptGameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: AnsiString): Integer; stdcall; // @addr $656634
function DScriptGameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: AnsiString; const x, y, z: Single): Integer; stdcall; // @addr $656674
function DScriptGameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: AnsiString; const glowsize: Single): Integer; stdcall; // @addr $6566F8
function DScriptGameObjectThorFXVibrate(const gohnd: Integer; const managername, key: AnsiString; const vibrate: Single): Integer; stdcall; // @addr $656754
function DScriptGameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall; // @addr $6567B0
function DScriptGameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall; // @addr $656844
function DScriptGameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall; // @addr $6568D8
function DScriptGameObjectThorFXCore(const gohnd: Integer; const managername, key: AnsiString; const core: Boolean): Integer; stdcall; // @addr $65696C
function DScriptGameObjectThorFXGlow(const gohnd: Integer; const managername, key: AnsiString; const glow: Boolean): Integer; stdcall; // @addr $6569C8
function DScriptGameObjectThorFXWildness(const gohnd: Integer; const managername, key: AnsiString; const wildness: Single): Integer; stdcall; // @addr $656A24
function DScriptGameObjectThorFXZWrite(const gohnd: Integer; const managername, key: AnsiString; const zwrite: Boolean): Integer; stdcall; // @addr $656A80
function DScriptGameObjectThorFXZTest(const gohnd: Integer; const managername, key: AnsiString; const ztest: Boolean): Integer; stdcall; // @addr $656ADC
function DScriptGameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: AnsiString; const oncalcpointstate: AnsiString): Integer; stdcall; // @addr $656B38
function DScriptGameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername, key: AnsiString; const coreblendingmode: AnsiString): Integer; stdcall; // @addr $656B98
function DScriptGameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: AnsiString; const glowblendingmode: AnsiString): Integer; stdcall; // @addr $656C0C
function DScriptGetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $651F30
procedure DScriptSetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $651F54
function DScriptGetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer; stdcall; // @addr $651F98
procedure DScriptSetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer); stdcall; // @addr $651FD8
function DScriptGetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer; stdcall; // @addr $652024
procedure DScriptSetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer); stdcall; // @addr $652064
function DScriptGetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer; stdcall; // @addr $6520B0
procedure DScriptSetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer); stdcall; // @addr $6520F0
procedure DScriptGetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Single; var miny: Single; var minz: Single; var maxx: Single; var maxy: Single; var maxz: Single); stdcall; // @addr $65213C
procedure DScriptSetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Single); stdcall; // @addr $6521D0
function DScriptGetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Single): Boolean; stdcall; // @addr $652244
function DScriptGetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Single): Boolean; stdcall; // @addr $65236C
function DScriptGetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Single; stdcall; // @addr $65241C
procedure DScriptSetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652468
function DScriptGetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $6524B4
procedure DScriptSetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $6524F4
function DScriptGetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $652534
procedure DScriptSetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $652574
function DScriptGetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $6525B4
procedure DScriptSetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $6525F4
function DScriptGetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $652634
procedure DScriptSetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $652674
function DScriptGetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Single; stdcall; // @addr $6526B4
procedure DScriptSetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652700
function DScriptGetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $652740
procedure DScriptSetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $652784
function DScriptGetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): AnsiString; stdcall; // @addr $652800 @ida "void __stdcall $name(char **a_Result, int a_gohnd);"
procedure DScriptSetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: AnsiString); stdcall; // @addr $652854
function DScriptGetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Single; stdcall; // @addr $6528D0
procedure DScriptSetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $65290C
function DScriptGetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Single; stdcall; // @addr $65293C
procedure DScriptSetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652978
function DScriptGetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Single; stdcall; // @addr $6529A8
procedure DScriptSetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $6529E4
function DScriptGetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Single; stdcall; // @addr $652A14
procedure DScriptSetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652A50
function DScriptGetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Single; stdcall; // @addr $652A80
procedure DScriptSetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652ABC
function DScriptGetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Single; stdcall; // @addr $652AEC
procedure DScriptSetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652B28
function DScriptGetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Single; stdcall; // @addr $652B58
procedure DScriptSetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652B94
function DScriptGetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Single; stdcall; // @addr $652BC4
procedure DScriptSetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Single); stdcall; // @addr $652C00
procedure DScriptSetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: AnsiString); stdcall; // @addr $656C80
function DScriptGetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): AnsiString; stdcall; // @addr $656CEC @ida "void __stdcall $name(char **a_Result, int a_gohnd);"
function DScriptGetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer; stdcall; // @addr $656D40
procedure DScriptSetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer); stdcall; // @addr $656D64
procedure DScriptGameObjectDestroyDecalByHandle(const gohnd: Integer); stdcall; // @addr $656DDC
procedure DScriptGameObjectDeattachDecalByHandle(const gohnd: Integer); stdcall; // @addr $656E24
procedure DScriptGetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $656E58
procedure DScriptSetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Single); stdcall; // @addr $656EB0
procedure DScriptGetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $656EFC
procedure DScriptGameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer); stdcall; // @addr $656F54
function DScriptGameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer; stdcall; // @addr $656F74
function DScriptGameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer; stdcall; // @addr $656FA0
function DScriptGetGameObjectD2ToCamByHandle(const hnd: Integer): Single; stdcall; // @addr $656FD8
function DScriptGetGameObjectProgressLastTimeByHandle(const hnd: Integer): Single; stdcall; // @addr $657014
procedure DScriptGameObjectResetProgressLastTimeByHandle(const gohnd: Integer); stdcall; // @addr $657044
procedure DScriptGameObjectDoProgressByHandle(const gohnd: Integer); stdcall; // @addr $657080
procedure DScriptGameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Single); stdcall; // @addr $6570C0
procedure DScriptGameObjectChangeUniqIdByHandle(const gohnd, newid: Integer); stdcall; // @addr $657114
function DScriptGetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer; stdcall; // @addr $657148
function DScriptGetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer; stdcall; // @addr $657188
function DScriptGetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean; stdcall; // @addr $6571C8
function DScriptGetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $657224
procedure DScriptSetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean); stdcall; // @addr $657264
function DScriptGetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $6572A0
procedure DScriptSetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $6572C8
function DScriptGetGameObjectMyTrackPointSkipPoints: Boolean; stdcall; // @addr $6572EC
procedure DScriptSetGameObjectMyTrackPointSkipPoints(const val: Boolean); stdcall; // @addr $657314
function DScriptGetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $657344
procedure DScriptSetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $65736C
function DScriptGetGameObjectMyTrackPointSkipFactor: Single; stdcall; // @addr $657394
procedure DScriptSetGameObjectMyTrackPointSkipFactor(const val: Single); stdcall; // @addr $6573C8
function DScriptGetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Single; stdcall; // @addr $6573F8
procedure DScriptSetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Single); stdcall; // @addr $65742C
function DScriptGetGameObjectMyTrackPointSkipEpsilon: Single; stdcall; // @addr $657454
procedure DScriptSetGameObjectMyTrackPointSkipEpsilon(const val: Single); stdcall; // @addr $657488
function DScriptGetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Single; stdcall; // @addr $6574B8
procedure DScriptSetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Single); stdcall; // @addr $6574EC
function DScriptGetGameObjectMyTrackPointSkipQuadTree: Integer; stdcall; // @addr $657514
procedure DScriptSetGameObjectMyTrackPointSkipQuadTree(const val: Integer); stdcall; // @addr $65753C
function DScriptGetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer; stdcall; // @addr $65756C
procedure DScriptSetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer); stdcall; // @addr $657594
function DScriptGetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte; stdcall; // @addr $6575BC
procedure DScriptSetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte); stdcall; // @addr $657604
function DScriptGetTrackPointAddTraceDist: Single; stdcall; // @addr $65764C
procedure DScriptSetTrackPointAddTraceDist(dist: Single); stdcall; // @addr $65765C
procedure DScriptSetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Single); stdcall; // @addr $657670
procedure DScriptSetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Single); stdcall; // @addr $6576A0
procedure DScriptSetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Single); stdcall; // @addr $6576D0
function DScriptGetGameObjectTagFloatByHandle(const gohnd: Integer): Single; stdcall; // @addr $6576F4
procedure DScriptSetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Single); stdcall; // @addr $65771C
procedure DScriptGetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Single); stdcall; // @addr $657740
function DScriptGetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer; stdcall; // @addr $6577AC
function DScriptGetLibMaterialShaderTexExCount(const mathnd: Integer): Integer; stdcall; // @addr $6577D4
function DScriptGetLibMaterialTextureFormat(const mathnd: Integer): Integer; stdcall; // @addr $657804
procedure DScriptGetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Single; var rand: Boolean; var minfact, maxfact, deffact: Single); stdcall; // @addr $657830
function DScriptGetGameObjectFrameAnimationNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $645BA8 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyFrameAnimationName: AnsiString; stdcall; // @addr $645BDC @ida "void __stdcall $name(char **a_Result);"
function DScriptGameObjectGetMyActorName: AnsiString; stdcall; // @addr $645C10 @ida "void __stdcall $name(char **a_Result);"
function DScriptGameObjectGetActorNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $645C44 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyActorName(const actorname: AnsiString); stdcall; // @addr $645C78
procedure DScriptSetGameObjectActorNameByHandle(gohandle: Integer; const actorname: AnsiString); stdcall; // @addr $645CA0
function DScriptGetGameObjectMyCurrentFrame: Integer; stdcall; // @addr $645CC0
function DScriptGetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer; stdcall; // @addr $645CE4
procedure DScriptSetGameObjectMyCurrentFrame(currentframe: Integer); stdcall; // @addr $645D08
procedure DScriptSetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer); stdcall; // @addr $645D70
function DScriptGetGameObjectMyAnimationMode: AnsiString; stdcall; // @addr $645DBC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectAnimationModeByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $645DF8 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyAnimationMode(const animationmode: AnsiString); stdcall; // @addr $645E34
procedure DScriptSetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: AnsiString); stdcall; // @addr $645E64
function DScriptGetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer; stdcall; // @addr $645E94
procedure DScriptSetGameObjectAnimationModeIntByHandle(hnd, mode: Integer); stdcall; // @addr $645EC0
function DScriptGetGameObjectMyMaterialName: AnsiString; stdcall; // @addr $645EE0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectMaterialNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $645F30 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyMaterialName(const materialname: AnsiString); stdcall; // @addr $645F74
procedure DScriptSetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: AnsiString); stdcall; // @addr $645FB4
function DScriptGetGameObjectMyAnimationCycleName: AnsiString; stdcall; // @addr $645FEC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectAnimationCycleNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $646028 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyAnimationControlerEnabled: Boolean; stdcall; // @addr $646060
function DScriptGetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean; stdcall; // @addr $646088
procedure DScriptSetGameObjectMyAnimationControlerEnabled(enabled: Boolean); stdcall; // @addr $6460B0
procedure DScriptSetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean); stdcall; // @addr $6460E0
function DScriptGetGameObjectMyPlayerName: AnsiString; stdcall; // @addr $646108 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectMyCustomName: AnsiString; stdcall; // @addr $64613C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectMyHandle: Integer; stdcall; // @addr $646170
function DScriptGetGameObjectMyStateMachineActive: Boolean; stdcall; // @addr $64618C
function DScriptGetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean; stdcall; // @addr $6461B0
procedure DScriptSetGameObjectMyStateMachineActive(active: Boolean); stdcall; // @addr $6461D4
procedure DScriptSetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean); stdcall; // @addr $6461FC
function DScriptGetGameObjectMyTrackPointMovementMode: AnsiString; stdcall; // @addr $64621C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $646260 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyTrackPointMovementModeInt: Integer; stdcall; // @addr $6462A0
function DScriptGetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer; stdcall; // @addr $6462CC
procedure DScriptSetGameObjectMyTrackPointMovementMode(const movementmode: AnsiString); stdcall; // @addr $6462FC
procedure DScriptSetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: AnsiString); stdcall; // @addr $646330
function DScriptGetGameObjectMyTrackPointCurrentPointIndex: Integer; stdcall; // @addr $646364
function DScriptGetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $64638C
procedure DScriptSetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer); stdcall; // @addr $6463B4
procedure DScriptSetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer); stdcall; // @addr $6463E4
function DScriptGetGameObjectMyTrackPointAnimationNameMove: AnsiString; stdcall; // @addr $64640C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64644C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyTrackPointAnimationNames(const animationnamemove: AnsiString; const animationnamestand: AnsiString); stdcall; // @addr $646488
procedure DScriptSetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: AnsiString; const animationnamestand: AnsiString); stdcall; // @addr $6464D4
function DScriptGetGameObjectMyTrackPointAnimationNameStand: AnsiString; stdcall; // @addr $646514 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $646554 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyTrackPointUseAnimationCycles: Boolean; stdcall; // @addr $646590
function DScriptGetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean; stdcall; // @addr $6465BC
procedure DScriptSetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean); stdcall; // @addr $6465E8
procedure DScriptSetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean); stdcall; // @addr $646640
function DScriptGetGameObjectMyTrackPointStartPointIndex: Integer; stdcall; // @addr $646690
function DScriptGetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $6466B8
function DScriptGetGameObjectMyTrackPointEndPointIndex: Integer; stdcall; // @addr $6466E0
function DScriptGetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $646708
procedure DScriptSetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean); stdcall; // @addr $646730
function DScriptGetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean; stdcall; // @addr $646780
procedure DScriptGameObjectMyTrackPointClear; stdcall; // @addr $6467AC
procedure DScriptGameObjectTrackPointClearByHandle(gohandle: Integer); stdcall; // @addr $646804
procedure DScriptGameObjectMyTrackPointAdd(x: Single; y: Single; z: Single); stdcall; // @addr $646828
procedure DScriptGameObjectTrackPointAddByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $646884
function DScriptGetGameObjectMyPositionX: Single; stdcall; // @addr $646A2C
function DScriptGetGameObjectMyPositionY: Single; stdcall; // @addr $646A5C
function DScriptGetGameObjectMyPositionZ: Single; stdcall; // @addr $646A8C
function DScriptGetGameObjectPositionYByHandle(gohandle: Integer): Single; stdcall; // @addr $646ABC
function DScriptGetGameObjectPositionZByHandle(gohandle: Integer): Single; stdcall; // @addr $646AEC
function DScriptGetGameObjectBoundingSphereByHandle(gohandle: Integer): Single; stdcall; // @addr $646B1C
procedure DScriptGetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Single); stdcall; // @addr $646B4C
procedure DScriptGetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Single); stdcall; // @addr $646C04
procedure DScriptGetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Single); stdcall; // @addr $646CC4
procedure DScriptGetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Single); stdcall; // @addr $646D5C
procedure DScriptGetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Single); stdcall; // @addr $646DD4
procedure DScriptSetGameObjectMyPosition(x: Single; y: Single; z: Single); stdcall; // @addr $646E4C
procedure DScriptSetGameObjectPositionByHandle(gohandle: Integer; AX: Single; AY: Single; AZ: Single); stdcall; // @addr $646EDC
procedure DScriptGameObjectMyVirtualMove(distance: Single); stdcall; // @addr $646F2C
procedure DScriptGameObjectVirtualMoveByHandle(gohandle: Integer; distance: Single); stdcall; // @addr $646F54
procedure DScriptGameObjectVirtualTurnByHandle(gohandle: Integer; angle: Single); stdcall; // @addr $646F74
procedure DScriptGameObjectMyVirtualTurn(angle: Single); stdcall; // @addr $646F94
procedure DScriptGameObjectMyLift(distance: Single); stdcall; // @addr $646FBC
procedure DScriptGameObjectLiftByHandle(gohandle: Integer; distance: Single); stdcall; // @addr $646FE4
procedure DScriptGameObjectMyMove(distance: Single); stdcall; // @addr $647004
procedure DScriptGameObjectMoveByHandle(gohandle: Integer; distance: Single); stdcall; // @addr $64702C
procedure DScriptGameObjectMyTranslate(tx: Single; ty: Single; tz: Single); stdcall; // @addr $64704C
procedure DScriptGameObjectTranslateByHandle(gohandle: Integer; tx: Single; ty: Single; tz: Single); stdcall; // @addr $64707C
procedure DScriptGameObjectMyMoveAround(pitchdelta: Single; turndelta: Single; anx: Single; any: Single; anz: Single); stdcall; // @addr $6470A4
procedure DScriptGameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Single; turndelta: Single; anx: Single; any: Single; anz: Single); stdcall; // @addr $6470EC
procedure DScriptGameObjectMyPitch(angle: Single); stdcall; // @addr $647130
procedure DScriptGameObjectPitchByHandle(gohandle: Integer; angle: Single); stdcall; // @addr $647158
procedure DScriptGameObjectMyRoll(angle: Single); stdcall; // @addr $647178
procedure DScriptGameObjectRollByHandle(gohandle: Integer; angle: Single); stdcall; // @addr $6471A0
procedure DScriptGameObjectMyTurn(angle: Single); stdcall; // @addr $6471C0
procedure DScriptGameObjectTurnByHandle(gohandle: Integer; angle: Single); stdcall; // @addr $6471E8
procedure DScriptGameObjectMyResetRotations; stdcall; // @addr $647208
procedure DScriptGameObjectResetRotationsByHandle(gohandle: Integer); stdcall; // @addr $647228
procedure DScriptGameObjectMyResetAndPitchTurnRoll(degx: Single; degy: Single; degz: Single); stdcall; // @addr $647248
procedure DScriptGameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Single; degy: Single; degz: Single); stdcall; // @addr $647278
procedure DScriptGameObjectMyRotateAbsolute(rx: Single; ry: Single; rz: Single); stdcall; // @addr $6472A0
procedure DScriptGameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Single; ry: Single; rz: Single); stdcall; // @addr $6472D0
procedure DScriptGameObjectMySlide(distance: Single); stdcall; // @addr $6472F8
procedure DScriptGameObjectSlideByHandle(gohandle: Integer; distance: Single); stdcall; // @addr $647320
procedure DScriptGameObjectMyPointTo(px: Single; py: Single; pz: Single; upx: Single; upy: Single; upz: Single); stdcall; // @addr $647340
procedure DScriptGameObjectPointToByHandle(gohandle: Integer; px: Single; py: Single; pz: Single; upx: Single; upy: Single; upz: Single); stdcall; // @addr $64739C
function DScriptGetGameObjectMyPitchAngle: Single; stdcall; // @addr $6473F4
function DScriptGetGameObjectPitchAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $647424
procedure DScriptSetGameObjectMyPitchAngle(pitchangle: Single); stdcall; // @addr $647454
procedure DScriptSetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Single); stdcall; // @addr $64747C
function DScriptGetGameObjectMyRollAngle: Single; stdcall; // @addr $64749C
function DScriptGetGameObjectRollAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $6474CC
procedure DScriptSetGameObjectMyRollAngle(rollangle: Single); stdcall; // @addr $6474FC
procedure DScriptSetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Single); stdcall; // @addr $647524
function DScriptGetGameObjectMyTurnAngle: Single; stdcall; // @addr $647544
function DScriptGetGameObjectTurnAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $647574
procedure DScriptSetGameObjectMyTurnAngle(turnangle: Single); stdcall; // @addr $6475A4
procedure DScriptSetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Single); stdcall; // @addr $6475CC
function DScriptGetGameObjectMyScaleX: Single; stdcall; // @addr $6475EC
function DScriptGetGameObjectScaleXByHandle(gohandle: Integer): Single; stdcall; // @addr $64761C
function DScriptGetGameObjectMyScaleY: Single; stdcall; // @addr $64764C
function DScriptGetGameObjectScaleYByHandle(gohandle: Integer): Single; stdcall; // @addr $64767C
function DScriptGetGameObjectMyScaleZ: Single; stdcall; // @addr $6476AC
function DScriptGetGameObjectScaleZByHandle(gohandle: Integer): Single; stdcall; // @addr $6476DC
procedure DScriptSetGameObjectMyScale(x: Single; y: Single; z: Single); stdcall; // @addr $64770C
procedure DScriptSetGameObjectScaleByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $64773C
function DScriptGetGameObjectMyTrackPointMoveStepInterval: Integer; stdcall; // @addr $647768
function DScriptGetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer; stdcall; // @addr $647790
procedure DScriptSetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer); stdcall; // @addr $6477B8
function DScriptGetGameObjectPositionXByHandle(gohandle: Integer): Single; stdcall; // @addr $6477DC
procedure DScriptSetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer); stdcall; // @addr $64780C
function DScriptGetGameObjectMyTrackPointMoveStep: Single; stdcall; // @addr $647838
function DScriptGetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Single; stdcall; // @addr $64786C
procedure DScriptSetGameObjectMyTrackPointMoveStep(movestep: Single); stdcall; // @addr $64789C
procedure DScriptSetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Single); stdcall; // @addr $6478CC
function DScriptGetGameObjectMyTrackPointTurnStepInterval: Integer; stdcall; // @addr $6478F4
function DScriptGetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer; stdcall; // @addr $64791C
procedure DScriptSetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer); stdcall; // @addr $647944
procedure DScriptSetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer); stdcall; // @addr $647970
function DScriptGetGameObjectMyTrackPointTurnStep: Single; stdcall; // @addr $647994
function DScriptGetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Single; stdcall; // @addr $6479C8
procedure DScriptSetGameObjectMyTrackPointTurnStep(turnstep: Single); stdcall; // @addr $6479F8
procedure DScriptSetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Single); stdcall; // @addr $647A24
procedure DScriptSetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean); stdcall; // @addr $647A48
procedure DScriptSetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Single); stdcall; // @addr $647A70
procedure DScriptSetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Single); stdcall; // @addr $647A98
procedure DScriptSetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Single); stdcall; // @addr $647AC0
procedure DScriptSetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Single); stdcall; // @addr $647AE8
procedure DScriptSetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Single); stdcall; // @addr $647B10
procedure DScriptSetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: AnsiString); stdcall; // @addr $647B38
procedure DScriptSetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: AnsiString); stdcall; // @addr $647B68
function DScriptGetGameObjectMyVirtualUpX: Single; stdcall; // @addr $647C80
function DScriptGetGameObjectMyVirtualUpY: Single; stdcall; // @addr $647CB0
function DScriptGetGameObjectMyVirtualUpZ: Single; stdcall; // @addr $647CE0
function DScriptGetGameObjectVirtualUpXByHandle(gohandle: Integer): Single; stdcall; // @addr $647D10
function DScriptGetGameObjectVirtualUpYByHandle(gohandle: Integer): Single; stdcall; // @addr $647D40
function DScriptGetGameObjectVirtualUpZByHandle(gohandle: Integer): Single; stdcall; // @addr $647D70
procedure DScriptSetGameObjectMyVirtualUp(x: Single; y: Single; z: Single); stdcall; // @addr $647DA0
procedure DScriptSetGameObjectVirtualUpByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $647DF0
function DScriptGetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Single; stdcall; // @addr $647E40
function DScriptGetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Single; stdcall; // @addr $647E70
function DScriptGetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Single; stdcall; // @addr $647EA0
function DScriptGetGameObjectMyStateTargetPositionX: Single; stdcall; // @addr $647ED0
function DScriptGetGameObjectMyStateTargetPositionY: Single; stdcall; // @addr $647F00
function DScriptGetGameObjectMyStateTargetPositionZ: Single; stdcall; // @addr $647F30
procedure DScriptSetGameObjectMyStateTargetPosition(x: Single; y: Single; z: Single); stdcall; // @addr $647F60
procedure DScriptSetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $647FA0
function DScriptGetGameObjectMyStateMachineInterval: Integer; stdcall; // @addr $647FDC
function DScriptGetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer; stdcall; // @addr $648000
procedure DScriptSetGameObjectMyStateMachineInterval(interval: Integer); stdcall; // @addr $648024
procedure DScriptSetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer); stdcall; // @addr $64804C
function DScriptGetGameObjectMyStateName: AnsiString; stdcall; // @addr $64806C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectStateNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6480A0 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptGameObjectMySwitchToState(const statename: AnsiString); stdcall; // @addr $6480D4
procedure DScriptGameObjectSwitchToStateByHandle(gohandle: Integer; const statename: AnsiString); stdcall; // @addr $648134
procedure DScriptReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: AnsiString); stdcall; // @addr $64826C
procedure DScriptReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: AnsiString); stdcall; // @addr $648194
function DScriptGetGameObjectBaseNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall; // @addr $6483B0 @ida "void __stdcall $name(char **a_Result, char * a_playername, int a_index);"
function DScriptGetGameObjectMyBaseName: AnsiString; stdcall; // @addr $64840C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectPlayerNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $648440 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectBaseNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $648474 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectCustomNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6484A8 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectCustomNameByHandle(gohandle: Integer; const sname: AnsiString); stdcall; // @addr $6484DC
function DScriptGetGameObjectMyIndex: Integer; stdcall; // @addr $6484FC
function DScriptGetGameObjectCustomNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall; // @addr $648520 @ida "void __stdcall $name(char **a_Result, char * a_playername, int a_index);"
procedure DScriptGameObjectByIndexSwitchToState(const playername: AnsiString; index: Integer; const statename: AnsiString); stdcall; // @addr $64857C
procedure DScriptSetGameObjectMyPlayerName(const newplayername: AnsiString); stdcall; // @addr $648600
procedure DScriptSetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: AnsiString); stdcall; // @addr $648628
procedure DScriptSetGameObjectMyVirtualDirection(x: Single; y: Single; z: Single); stdcall; // @addr $648648
procedure DScriptSetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $648688
function DScriptGetGameObjectMyEpsilonDistance: Single; stdcall; // @addr $6486C4
function DScriptGetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Single; stdcall; // @addr $6486F8
procedure DScriptSetGameObjectMyEpsilonDistance(epsilondistance: Single); stdcall; // @addr $64872C
procedure DScriptSetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Single); stdcall; // @addr $648758
function DScriptGetGameObjectMyEpsilonAngle: Single; stdcall; // @addr $64877C
function DScriptGetGameObjectEpsilonAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $6487B0
procedure DScriptSetGameObjectMyEpsilonAngle(epsilonangle: Single); stdcall; // @addr $6487E4
procedure DScriptSetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Single); stdcall; // @addr $648810
procedure DScriptGameObjectMyCreatePath(startx: Single; starty: Single; startz: Single; endx: Single; endy: Single; endz: Single); stdcall; // @addr $648834
procedure DScriptGameObjectMyAddPath(endx: Single; endy: Single; endz: Single); stdcall; // @addr $6489A8
procedure DScriptSetGameObjectMyOffsetY(y: Single); stdcall; // @addr $648B6C
procedure DScriptSetGameObjectOffsetYByHandle(gohandle: Integer; y: Single); stdcall; // @addr $648B9C
function DScriptGetGameObjectMyOffsetY: Single; stdcall; // @addr $648BC4
function DScriptGetGameObjectOffsetYByHandle(const gohandle: Integer): Single; stdcall; // @addr $648BF4
procedure DScriptSetGameObjectMyTargetObjectByHandle(gohandle: Integer); stdcall; // @addr $648C24
procedure DScriptSetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer); stdcall; // @addr $648C78
procedure DScriptSetGameObjectMyTargetRotatingMode(const rotatingmode: AnsiString); stdcall; // @addr $648CAC
procedure DScriptSetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: AnsiString); stdcall; // @addr $648CE0
function DScriptGameObjectMySetupRotatingToDirection(dirx, diry, dirz: Single; const sturnleft: AnsiString; const sturnright: AnsiString; const sidle: AnsiString; fanimangle: Single; animtimeinterval: Integer; fminturnangle: Single; busecycles: Boolean): Boolean; stdcall; // @addr $648D14
function DScriptGameObjectMySetupRotatingToTarget(posx, posy, posz: Single; const sturnleft: AnsiString; const sturnright: AnsiString; const sidle: AnsiString; fanimangle: Single; animtimeinterval: Integer; fminturnangle: Single; busecycles: Boolean): Boolean; stdcall; // @addr $648EA4
function DScriptGameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Single; const turnleft, turnright, idle: AnsiString; animangle: Single; animtimeinterval: Integer; minturnangle: Single; usecycles: Boolean): Boolean; stdcall; // @addr $649034
function DScriptGameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Single; const turnleft, turnright, idle: AnsiString; animangle: Single; animtimeinterval: Integer; minturnangle: Single; usecycles: Boolean): Boolean; stdcall; // @addr $6491BC
procedure DScriptSetGameObjectMyRotatingTargetVector(x: Single; y: Single; z: Single); stdcall; // @addr $649344
procedure DScriptSetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $64939C
procedure DScriptGetGameObjectMyRotatingTargetVector(var x: Single; var y: Single; var z: Single); stdcall; // @addr $6493EC
procedure DScriptGetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $649438
procedure DScriptSetGameObjectMyRotatingTargetCoords(x: Single; y: Single; z: Single); stdcall; // @addr $649480
procedure DScriptSetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $6494D8
procedure DScriptGetGameObjectMyRotatingTargetCoords(var x: Single; var y: Single; var z: Single); stdcall; // @addr $649528
procedure DScriptGetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $649588
function DScriptGetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6495E0 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649618
function DScriptGetGameObjectMyOnStateFrameChanged: AnsiString; stdcall; // @addr $649638 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateFrameChanged(const state: AnsiString); stdcall; // @addr $649674
function DScriptGetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64969C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $6496D4
function DScriptGetGameObjectMyOnStateEndFrameReached: AnsiString; stdcall; // @addr $6496F4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateEndFrameReached(const state: AnsiString); stdcall; // @addr $649730
function DScriptGetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $649758 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649790
function DScriptGetGameObjectMyOnStateStartFrameReached: AnsiString; stdcall; // @addr $6497B0 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateStartFrameReached(const state: AnsiString); stdcall; // @addr $6497EC
function DScriptGetGameObjectOnStatePointChangedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $649814 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649850
function DScriptGetGameObjectMyOnStatePointChanged: AnsiString; stdcall; // @addr $649880 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStatePointChanged(const state: AnsiString); stdcall; // @addr $6498C0
function DScriptGetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6498F0 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64992C
function DScriptGetGameObjectMyOnStateEndPointReached: AnsiString; stdcall; // @addr $649954 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateEndPointReached(const state: AnsiString); stdcall; // @addr $649994
function DScriptGetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6499C4 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649A00
function DScriptGetGameObjectMyOnStateStartPointReached: AnsiString; stdcall; // @addr $649A30 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateStartPointReached(const state: AnsiString); stdcall; // @addr $649A70
procedure DScriptSetGameObjectMyFly(fly: Boolean); stdcall; // @addr $649AA0
procedure DScriptSetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean); stdcall; // @addr $649AD0
procedure DScriptSetGameObjectMyArrow(startpositionx: Single; startpositiony: Single; startpositionz: Single; dirx: Single; diry: Single; dirz: Single; angle: Single; speed: Single; time: Single); stdcall; // @addr $649AFC
procedure DScriptSetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; dirx: Single; diry: Single; dirz: Single; angle: Single; speed: Single; time: Single); stdcall; // @addr $649BC4
function DScriptGetGameObjectMyTransformedVirtualDirectionX: Single; stdcall; // @addr $649C84
function DScriptGetGameObjectMyTransformedVirtualDirectionY: Single; stdcall; // @addr $649CB8
function DScriptGetGameObjectMyTransformedVirtualDirectionZ: Single; stdcall; // @addr $649CEC
function DScriptGetGameObjectMyInterval: Integer; stdcall; // @addr $649D20
procedure DScriptSetGameObjectMyInterval(interval: Integer); stdcall; // @addr $649D48
function DScriptGetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $649D78 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: AnsiString); stdcall; // @addr $649DB4
function DScriptGetGameObjectMyAnimationCyclesMode: AnsiString; stdcall; // @addr $649DE8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyAnimationCyclesMode(const animationcyclesmode: AnsiString); stdcall; // @addr $649E28
function DScriptGetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $649E5C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649E98
function DScriptGetGameObjectMyOnStateEndCyclesReached: AnsiString; stdcall; // @addr $649EC0 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateEndCyclesReached(const state: AnsiString); stdcall; // @addr $649F00
function DScriptGetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $649F30 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $649F6C
function DScriptGetGameObjectMyOnStateStartCyclesReached: AnsiString; stdcall; // @addr $649F94 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateStartCyclesReached(const state: AnsiString); stdcall; // @addr $649FD4
function DScriptGetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64A004 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: AnsiString; distance: Single); stdcall; // @addr $64A040
function DScriptGetGameObjectMyOnStateDistanceToPoint: AnsiString; stdcall; // @addr $64A07C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateDistanceToPoint(const state: AnsiString; distance: Single); stdcall; // @addr $64A0BC
procedure DScriptSetGameObjectMyArrowTargetCoords(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; speed: Single; time: Single); stdcall; // @addr $64A104
procedure DScriptSetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; speed: Single; time: Single); stdcall; // @addr $64A214
procedure DScriptSetGameObjectMyArrowTargetCoordsAngle(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single); stdcall; // @addr $64A31C
procedure DScriptSetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single); stdcall; // @addr $64A448
procedure DScriptSetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single; visiblespeed: Single); stdcall; // @addr $64A570
procedure DScriptSetGameObjectMyOnStateDirectionReached(const state: AnsiString); stdcall; // @addr $64A690
function DScriptGetGameObjectMyOnStateDirectionReached: AnsiString; stdcall; // @addr $64A6C4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64A704 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64A744
procedure DScriptSetGameObjectMyOnStateArrowTargetReached(const state: AnsiString); stdcall; // @addr $64A774
procedure DScriptSetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64A7A8
function DScriptGetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64A7D8 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyOnStateArrowTargetReached: AnsiString; stdcall; // @addr $64A808 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyArrowTargetEpsilonDistance(distance: Single); stdcall; // @addr $64A848
function DScriptGetGameObjectMyArrowTargetEpsilonDistance: Single; stdcall; // @addr $64A878
procedure DScriptSetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Single); stdcall; // @addr $64A8A8
function DScriptGetGameObjectMyTargetObjectPlayerName: AnsiString; stdcall; // @addr $64A8D0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectMyTargetObjectCustomName: AnsiString; stdcall; // @addr $64A938 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptGameObjectExecuteStateByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64A9CC
function DScriptGetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64AA2C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptGameObjectClearVariablesByHandle(gohandle: Integer); stdcall; // @addr $64A9A0
procedure DScriptGameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: AnsiString; ftime: Single); stdcall; // @addr $64AA74
procedure DScriptGameObjectMyDelayExecuteState(const state: AnsiString; ftime: Single); stdcall; // @addr $64AB14
procedure DScriptGameObjectCancelDelayExecuteStateByHandle(gohandle: Integer); stdcall; // @addr $64ABC0
procedure DScriptGameObjectMyCancelDelayExecuteState; stdcall; // @addr $64ABE0
procedure DScriptSetGameObjectValueByHandle(gohandle: Integer; const key: AnsiString; const value: AnsiString); stdcall; // @addr $64AC00
function DScriptGetGameObjectValueByHandle(gohandle: Integer; const key: AnsiString): AnsiString; stdcall; // @addr $64AC3C @ida "void __stdcall $name(char **a_Result, int a_gohandle, char * a_key);"
function DScriptGetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64AC80
procedure DScriptSetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean); stdcall; // @addr $64ACA4
function DScriptGetGameObjectMyPlayableObject: Boolean; stdcall; // @addr $64ACC4
procedure DScriptSetGameObjectMyPlayableObject(playableobject: Boolean); stdcall; // @addr $64ACE8
procedure DScriptSetGameObjectMyOnStateObservationTargetReached(const state: AnsiString); stdcall; // @addr $64AD10
function DScriptGetGameObjectMyOnStateObservationTargetReached: AnsiString; stdcall; // @addr $64AD44 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64AD78
function DScriptGetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64ADA8 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyGroupName: AnsiString; stdcall; // @addr $64ADD8 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectGroupNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64AE0C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean); stdcall; // @addr $64AE40
procedure DScriptSetGameObjectMyPicked(picked: Boolean); stdcall; // @addr $64AF0C
function DScriptGetGameObjectPickedByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64B004
function DScriptGetGameObjectMyPicked: Boolean; stdcall; // @addr $64B028
procedure DScriptGameObjectMyExecuteState(const state: AnsiString); stdcall; // @addr $64B04C
function DScriptGetGameObjectMyDistanceTo(const toplayername: AnsiString; const tocustomname: AnsiString): Single; stdcall; // @addr $64B0AC
function DScriptGetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Single; stdcall; // @addr $64B118
procedure DScriptGameObjectPFXCreateByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString); stdcall; // @addr $64B168
procedure DScriptGameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; initialvelocityx: Single; initialvelocityy: Single; initialvelocityz: Single); stdcall; // @addr $64B1A4
procedure DScriptGameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; velocitydispersion: Single); stdcall; // @addr $64B224
procedure DScriptGameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; initialpositionx: Single; initialpositiony: Single; initialpositionz: Single); stdcall; // @addr $64B278
procedure DScriptGameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; positiondispersion: Single); stdcall; // @addr $64B2F8
procedure DScriptGameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; positiondispersionrangex: Single; positiondispersionrangey: Single; positiondispersionrangez: Single); stdcall; // @addr $64B34C
procedure DScriptGameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; particleinterval: Single); stdcall; // @addr $64B3CC
procedure DScriptGameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const velocitymode: AnsiString); stdcall; // @addr $64B424
procedure DScriptGameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const dispersionmode: AnsiString); stdcall; // @addr $64B480
procedure DScriptGameObjectPFXEnabledByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; enabled: Boolean); stdcall; // @addr $64B4DC
procedure DScriptGameObjectPFXClearByHandle(gohandle: Integer); stdcall; // @addr $64B530
procedure DScriptGameObjectPFXDeleteByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString); stdcall; // @addr $64B558
procedure DScriptMyGameObjectPFXCreate(const managername: AnsiString; const key: AnsiString); stdcall; // @addr $64B594
procedure DScriptMyGameObjectPFXInitialVelocity(const managername: AnsiString; const key: AnsiString; initialvelocityx: Single; initialvelocityy: Single; initialvelocityz: Single); stdcall; // @addr $64B5D4
procedure DScriptMyGameObjectPFXVelocityDispersion(const managername: AnsiString; const key: AnsiString; velocitydispersion: Single); stdcall; // @addr $64B658
procedure DScriptMyGameObjectPFXInitialPosition(const managername: AnsiString; const key: AnsiString; initialpositionx: Single; initialpositiony: Single; initialpositionz: Single); stdcall; // @addr $64B6B4
procedure DScriptMyGameObjectPFXPositionDispersion(const managername: AnsiString; const key: AnsiString; positiondispersion: Single); stdcall; // @addr $64B738
procedure DScriptMyGameObjectPFXPositionDispersionRange(const managername: AnsiString; const key: AnsiString; positiondispersionrangex: Single; positiondispersionrangey: Single; positiondispersionrangez: Single); stdcall; // @addr $64B794
procedure DScriptMyGameObjectPFXParticleInterval(const managername: AnsiString; const key: AnsiString; particleinterval: Single); stdcall; // @addr $64B818
procedure DScriptMyGameObjectPFXVelocityMode(const managername: AnsiString; const key: AnsiString; const velocitymode: AnsiString); stdcall; // @addr $64B878
procedure DScriptMyGameObjectPFXDispersionMode(const managername: AnsiString; const key: AnsiString; const dispersionmode: AnsiString); stdcall; // @addr $64B8D8
procedure DScriptMyGameObjectPFXEnabled(const managername: AnsiString; const key: AnsiString; enabled: Boolean); stdcall; // @addr $64B938
procedure DScriptMyGameObjectPFXClear; stdcall; // @addr $64B994
procedure DScriptMyGameObjectPFXDelete(const managername: AnsiString; const key: AnsiString); stdcall; // @addr $64B9B8
function DScriptGetGameObjectMyGrHandle: Integer; stdcall; // @addr $64B9F8
function DScriptGetGameObjectMyFBAnimationCycleName: AnsiString; stdcall; // @addr $64BA38 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64BA74 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyLODActorName(const lodactorname: AnsiString); stdcall; // @addr $64BAAC
procedure DScriptSetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: AnsiString); stdcall; // @addr $64BAD4
procedure DScriptReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: AnsiString); stdcall; // @addr $64BC24
function DScriptGetGameObjectMyCountChild: Integer; stdcall; // @addr $64BC40
function DScriptGetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: AnsiString): Integer; stdcall; // @addr $64BC64
function DScriptGetGameObjectCountChildByHandle(gohandle: Integer): Integer; stdcall; // @addr $64BD34
function DScriptGetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer; stdcall; // @addr $64BD58
function DScriptGetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: AnsiString; const abase: AnsiString): Integer; stdcall; // @addr $64BD80
function DScriptGetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: AnsiString): Integer; stdcall; // @addr $64BDB0
function DScriptGetGameObjectMyLODActorName: AnsiString; stdcall; // @addr $64BDDC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameObjectLODActorNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64BE04 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMyTrackPointCount: Integer; stdcall; // @addr $64BE2C
function DScriptGetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer; stdcall; // @addr $64BE54
function DScriptGetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Single; stdcall; // @addr $64BE7C
function DScriptGetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Single; stdcall; // @addr $64BEC0
function DScriptGetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Single; stdcall; // @addr $64BF00
function DScriptGetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Single; stdcall; // @addr $64BF40
function DScriptGetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Single; stdcall; // @addr $64BF84
function DScriptGetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Single; stdcall; // @addr $64BFC8
function DScriptGetGameObjectMyLODActorNameExists(const inputstr: AnsiString): Boolean; stdcall; // @addr $64C00C
function DScriptGetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: AnsiString): Boolean; stdcall; // @addr $64C09C
function DScriptGetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): AnsiString; stdcall; // @addr $64C12C @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_gohandlesecond);"
function DScriptGetGameObjectMyRelativePositionByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64C170 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Single; stdcall; // @addr $64C1B4
function DScriptGetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $64C1F4
procedure DScriptSetGameObjectIntValueByHandle(gohandle: Integer; const key: AnsiString; value: Integer); stdcall; // @addr $64C238
function DScriptGetGameObjectIntValueByHandle(gohandle: Integer; const key: AnsiString): Integer; stdcall; // @addr $64C274
procedure DScriptSetGameObjectFloatValueByHandle(gohandle: Integer; const key: AnsiString; value: Single); stdcall; // @addr $64C2B0
function DScriptGetGameObjectFloatValueByHandle(gohandle: Integer; const key: AnsiString): Single; stdcall; // @addr $64C2EC
function DScriptGetGameObjectGrHandleByHandle(gohandle: Integer): Integer; stdcall; // @addr $64C330
procedure DScriptSetGameObjectMyArrowSpeedFactor(speedfactor: Single); stdcall; // @addr $64C358
procedure DScriptSetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Single); stdcall; // @addr $64C388
function DScriptGetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Single): Integer; stdcall; // @addr $64C3B0
function DScriptGetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Single): Single; stdcall; // @addr $64C3E8
function DScriptGetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): AnsiString; stdcall; // @addr $64C45C @ida "void __stdcall $name(char **a_Result, int a_targetgohandle);"
function DScriptGetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer; stdcall; // @addr $64C4A4
function DScriptGetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): AnsiString; stdcall; // @addr $64C4EC @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_targetgohandle);"
function DScriptGetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer; stdcall; // @addr $64C530
function DScriptGetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean; stdcall; // @addr $64C574
function DScriptGetGameObjectMyOnStateFBEndCyclesReached: AnsiString; stdcall; // @addr $64C5C4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateFBEndCyclesReached(const state: AnsiString); stdcall; // @addr $64C604
procedure DScriptSetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64C634
function DScriptGetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64C65C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
function DScriptGetGameObjectMySqrDistanceTo(const toplayername: AnsiString; const tocustomname: AnsiString): Single; stdcall; // @addr $64C698
function DScriptGetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Single; stdcall; // @addr $64C704
function DScriptGetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Single; stdcall; // @addr $64C754
function DScriptGetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Single; stdcall; // @addr $64C7A8
function DScriptGetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Single; stdcall; // @addr $64C7E4
function DScriptGetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Single; stdcall; // @addr $64C820
function DScriptGetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Single; stdcall; // @addr $64C85C
function DScriptGetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Single; stdcall; // @addr $64C898
function DScriptGetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Single; stdcall; // @addr $64C8D4
function DScriptGetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Single): AnsiString; stdcall; // @addr $64C910 @ida "void __stdcall $name(char **a_Result, int a_targetgohandle, float a_fov);"
function DScriptGetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Single): Integer; stdcall; // @addr $64C95C
function DScriptGetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Single): AnsiString; stdcall; // @addr $64C9A8 @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_targetgohandle, float a_fov);"
function DScriptGetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Single): Integer; stdcall; // @addr $64C9F0
function DScriptGetGameObjectMyCountCollidedObjects: Integer; stdcall; // @addr $64CA38
function DScriptGetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer; stdcall; // @addr $64CA5C
function DScriptGetGameObjectMyCollidedGOHandle(index: Integer): Integer; stdcall; // @addr $64CA80
function DScriptGetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer; stdcall; // @addr $64CAAC
function DScriptGetGameObjectSTOHandleByHandle(gohandle: Integer): Integer; stdcall; // @addr $64CAD8
procedure DScriptSetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer); stdcall; // @addr $64CB18
function DScriptGetGameObjectSTOTypeByHandle(gohandle: Integer): Integer; stdcall; // @addr $64CB60
function DScriptGetGameObjectSTArrowAngleByHandle(gohandle: Integer): Single; stdcall; // @addr $64CBBC
procedure DScriptSetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Single); stdcall; // @addr $64CBEC
function DScriptGetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte; stdcall; // @addr $64CC0C
procedure DScriptSetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte); stdcall; // @addr $64CC30
function DScriptGetGameObjectMyOnStateCollectingPointReached: AnsiString; stdcall; // @addr $64CC50 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyOnStateCollectingPointReached(const state: AnsiString); stdcall; // @addr $64CC90
function DScriptGetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64CCC0 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64CCFC
function DScriptGetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Single; stdcall; // @addr $64CD24
function DScriptGetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Single; stdcall; // @addr $64CD5C
function DScriptGetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Single; stdcall; // @addr $64CD94
function DScriptGetGameObjectMyFromGroupDirectionX: Single; stdcall; // @addr $64CDCC
function DScriptGetGameObjectMyFromGroupDirectionY: Single; stdcall; // @addr $64CE00
function DScriptGetGameObjectMyFromGroupDirectionZ: Single; stdcall; // @addr $64CE34
function DScriptGetGameObjectBoolValueByHandle(gohandle: Integer; const key: AnsiString): Boolean; stdcall; // @addr $64CE68
procedure DScriptSetGameObjectBoolValueByHandle(gohandle: Integer; const key: AnsiString; value: Boolean); stdcall; // @addr $64CE98
procedure DScriptSetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: AnsiString); stdcall; // @addr $64CEC8
function DScriptGetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): AnsiString; stdcall; // @addr $64CEF8 @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_index);"
function DScriptGetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer; stdcall; // @addr $64CF34
procedure DScriptSetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer); stdcall; // @addr $64CF70
function DScriptGetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Single; stdcall; // @addr $64CFAC
procedure DScriptSetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Single); stdcall; // @addr $64CFE8
function DScriptGetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean; stdcall; // @addr $64D018
procedure DScriptSetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean); stdcall; // @addr $64D048
function DScriptGetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): AnsiString; stdcall; // @addr $64D078 @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_index);"
procedure DScriptSetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: AnsiString); stdcall; // @addr $64D0B4
function DScriptGetGameObjectMyBoolValue(const key: AnsiString): Boolean; stdcall; // @addr $64D0E4
procedure DScriptSetGameObjectMyBoolValue(const key: AnsiString; value: Boolean); stdcall; // @addr $64D114
procedure DScriptSetGameObjectMyValueInd(index: Integer; const value: AnsiString); stdcall; // @addr $64D144
function DScriptGetGameObjectMyValueInd(index: Integer): AnsiString; stdcall; // @addr $64D174 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetGameObjectMyIntValueInd(index: Integer): Integer; stdcall; // @addr $64D1B0
procedure DScriptSetGameObjectMyIntValueInd(index: Integer; value: Integer); stdcall; // @addr $64D1F4
function DScriptGetGameObjectMyFloatValueInd(index: Integer): Single; stdcall; // @addr $64D238
procedure DScriptSetGameObjectMyFloatValueInd(index: Integer; value: Single); stdcall; // @addr $64D274
function DScriptGetGameObjectMyBoolValueInd(index: Integer): Boolean; stdcall; // @addr $64D2A4
procedure DScriptSetGameObjectMyBoolValueInd(index: Integer; value: Boolean); stdcall; // @addr $64D2D4
function DScriptGetGameObjectMyKeyNameInd(index: Integer): AnsiString; stdcall; // @addr $64D304 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetGameObjectMyKeyNameInd(index: Integer; const name: AnsiString); stdcall; // @addr $64D340
function DScriptGetGameObjectMyCollidedStateName: AnsiString; stdcall; // @addr $64D370 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyCollidedStateName(const statename: AnsiString); stdcall; // @addr $64D3A4
function DScriptGetGameObjectCollidedStateNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64D3CC @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: AnsiString); stdcall; // @addr $64D400
function DScriptGetGameObjectMyUncollidedStateName: AnsiString; stdcall; // @addr $64D420 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetGameObjectMyUncollidedStateName(const statename: AnsiString); stdcall; // @addr $64D454
function DScriptGetGameObjectUncollidedStateNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64D47C @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: AnsiString); stdcall; // @addr $64D4B0
function DScriptGetGameObjectMyCollisionExecAsFunc: Boolean; stdcall; // @addr $64D4D0
procedure DScriptSetGameObjectMyCollisionExecAsFunc(val: Boolean); stdcall; // @addr $64D4F8
function DScriptGetGameObjectCollisionExecAsFuncByHandle(hnd: Integer): Boolean; stdcall; // @addr $64D520
procedure DScriptSetGameObjectCollisionExecAsFuncByHandle(hnd: Integer; val: Boolean); stdcall; // @addr $64D550
function DScriptGetGameObjectVarsCountByHandle(gohandle: Integer): Integer; stdcall; // @addr $64D570
function DScriptGetGameObjectMyVarsCount: Integer; stdcall; // @addr $64D59C
procedure DScriptSetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer); stdcall; // @addr $64D5C4
procedure DScriptSetGameObjectMyVarsCount(count: Integer); stdcall; // @addr $64D5F0
function DScriptGetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer; stdcall; // @addr $64D61C
function DScriptGetGameObjectMyStateCollisionObject: Integer; stdcall; // @addr $64D640
function DScriptGetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer; stdcall; // @addr $64D664
procedure DScriptSetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer); stdcall; // @addr $64D688
function DScriptGetGameObjectMyCollisionRadius: Single; stdcall; // @addr $64D6B8
function DScriptGetGameObjectCollisionRadiusByHandle(gohandle: Integer): Single; stdcall; // @addr $64D6E8
function DScriptGetGameObjectVisibleByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64D718
procedure DScriptSetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean); stdcall; // @addr $64D738
procedure DScriptSetGameObjectMyChildVisibleByBaseName(const basename: AnsiString; visible: Boolean); stdcall; // @addr $64D758
procedure DScriptSetGameObjectMyVisible(visible: Boolean); stdcall; // @addr $64D804
function DScriptGetGameObjectMyVisible: Boolean; stdcall; // @addr $64D82C
function DScriptGetGameObjectMyCollisionDetection: Boolean; stdcall; // @addr $64D84C
procedure DScriptSetGameObjectMyCollisionDetection(collisiondetection: Boolean); stdcall; // @addr $64D874
function DScriptGetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64D8A4
procedure DScriptSetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean); stdcall; // @addr $64D8CC
function DScriptGetGameObjectMyIsObservationRotatingEnd: Boolean; stdcall; // @addr $64D8F4
function DScriptGetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64D91C
function DScriptGetGameObjectMyIsEndPointIndex: Boolean; stdcall; // @addr $64D944
function DScriptGetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64D96C
function DScriptGetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64D994
function DScriptSetGameObjectMyCollisionRadius(r: Single): Single; stdcall; // @addr $64D9B8
procedure DScriptSetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Single); stdcall; // @addr $64D9E4
procedure DScriptGetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $64DA78
procedure DScriptGetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $64DA04
function DScriptGetGameObjectMyAutoOffset: Boolean; stdcall; // @addr $64DAF8
procedure DScriptSetGameObjectMyAutoOffset(autooffset: Boolean); stdcall; // @addr $64DB1C
function DScriptGetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DB44
procedure DScriptSetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean); stdcall; // @addr $64DB68
function DScriptGetGameObjectMyTrackPointAutoChangeDirection: Boolean; stdcall; // @addr $64DB88
function DScriptSetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean; stdcall; // @addr $64DBB4
function DScriptGetGameObjectMyFeedBackPlayed: Boolean; stdcall; // @addr $64DBE8
function DScriptGetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DC14
function DScriptGetGameObjectMyIsGreenPointIndex: Boolean; stdcall; // @addr $64DC40
function DScriptGetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DC68
function DScriptGetGameObjectMyIsStartPointIndex: Boolean; stdcall; // @addr $64DC90
function DScriptGetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DCB8
function DScriptGetGameObjectMyEnemyInCollisionList: Boolean; stdcall; // @addr $64DCE0
function DScriptGetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DD04
function DScriptGetGameObjectMyPositionInWater: Boolean; stdcall; // @addr $64DD28
function DScriptGetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64DD4C
function DScriptGetGameObjectMyDepthUnderWater: Single; stdcall; // @addr $64DD70
function DScriptGetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Single; stdcall; // @addr $64DDA0
function DScriptGetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer; stdcall; // @addr $64DDD0
function DScriptGetGameObjectMyCollidedMySTOCount: Integer; stdcall; // @addr $64DDF4
function DScriptGetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer; stdcall; // @addr $64DE18
function DScriptGetGameObjectMyCollidedFrontFriendsCount: Integer; stdcall; // @addr $64DE3C
procedure DScriptSetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DE60
procedure DScriptSetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DEAC
procedure DScriptSetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DEF8
procedure DScriptSetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DF44
procedure DScriptSetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DF80
procedure DScriptSetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall; // @addr $64DFBC
procedure DScriptSetGameObjectMyExecuteStateCollidedGameObjects(const state: AnsiString); stdcall; // @addr $64E190
procedure DScriptSetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: AnsiString); stdcall; // @addr $64E290
procedure DScriptSetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer); stdcall; // @addr $64E388
procedure DScriptSetGameObjectMyLODActorIndex(index: Integer); stdcall; // @addr $64E3A8
function DScriptGetGameObjectSelectionSizeByHandle(gohandle: Integer): Single; stdcall; // @addr $64E3D0
procedure DScriptGameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; disabledifownerinvisible: Boolean); stdcall; // @addr $64E424
function DScriptGameObjectEffectBehaviourByHandle(gohandle: Integer; const key: AnsiString): Integer; stdcall; // @addr $64E478
procedure DScriptGameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; effectscale: Single); stdcall; // @addr $64E4C4
procedure DScriptGameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; rotationdispersion: Single); stdcall; // @addr $64E51C
procedure DScriptMyGameObjectPFXDisabledIfOwnerInvisible(const managername: AnsiString; const key: AnsiString; disabledifownerinvisible: Boolean); stdcall; // @addr $64E570
procedure DScriptMyGameObjectPFXEffectScale(const managername: AnsiString; const key: AnsiString; effectscale: Single); stdcall; // @addr $64E5CC
procedure DScriptMyGameObjectPFXRotationDispersion(const managername: AnsiString; const key: AnsiString; rotationdispersion: Single); stdcall; // @addr $64E62C
function DScriptGetGameObjectHandleByCustomName(const name: AnsiString; plhandle: Integer): Integer; stdcall; // @addr $64E688
function DScriptGetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer; stdcall; // @addr $64E6B4
function DScriptGetGameObjectIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $64E6E0
procedure DScriptMyGameObjectPFXSrcLibCreate(const libsourcename: AnsiString; const key: AnsiString); stdcall; // @addr $64E70C
procedure DScriptGameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: AnsiString; const key: AnsiString); stdcall; // @addr $64E74C
procedure DScriptGameObjectPFXScaleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; x: Single; y: Single; z: Single); stdcall; // @addr $64E788
procedure DScriptMyGameObjectPFXScale(const managername: AnsiString; const key: AnsiString; x: Single; y: Single; z: Single); stdcall; // @addr $64E8A4
function DScriptGameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString): Boolean; stdcall; // @addr $64E9C4
function DScriptMyGameObjectPFXIsCreated(const managername: AnsiString; const key: AnsiString): Boolean; stdcall; // @addr $64EB18
procedure DScriptGetGameObjectDirectionByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $64ECB0
procedure DScriptMyGameObjectPFXSetLifeTime(const managername: AnsiString; const key: AnsiString; lifetime: Single); stdcall; // @addr $64ECE8
procedure DScriptGameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; lifetime: Single); stdcall; // @addr $64ED44
function DScriptGetGameObjectMyTileInPosition: Integer; stdcall; // @addr $64ED98
function DScriptGetGameObjectTileInPositionByHandle(gohandle: Integer): Integer; stdcall; // @addr $64EDC4
procedure DScriptSetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer); stdcall; // @addr $64EDF0
function DScriptGetGameObjectCollidedTagByHandle(gohandle: Integer): Integer; stdcall; // @addr $64EE14
function DScriptGetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: AnsiString): Integer; stdcall; // @addr $64EE38
function DScriptGetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): AnsiString; stdcall; // @addr $64EE68 @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_animindex);"
function DScriptGetGameObjectUniqueIdByHandle(gohandle: Integer): Integer; stdcall; // @addr $64EED0
function DScriptGetGameObjectHandleByUniqueId(uniqueid: Integer): Integer; stdcall; // @addr $64EEF4
procedure DScriptClearGameObjectsUniqId; stdcall; // @addr $64EF10
function DScriptGameObjectMakeUniqId(gohandle: Integer): Integer; stdcall; // @addr $64EF24
function DScriptGetGameObjectRaceNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64EF58 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectMyStatesTag(astatestag: Integer); stdcall; // @addr $64EF8C
procedure DScriptSetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer); stdcall; // @addr $64EFB4
procedure DScriptSetGameObjectMyStatesTagDirect(statestag: Integer); stdcall; // @addr $64EFD4
procedure DScriptSetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer); stdcall; // @addr $64EFFC
function DScriptGetGameObjectMyStatesTag: Integer; stdcall; // @addr $64F020
function DScriptGetGameObjectStatesTagByHandle(gohandle: Integer): Integer; stdcall; // @addr $64F044
function DScriptGetGameObjectMyPrevStatesTag: Integer; stdcall; // @addr $64F068
function DScriptGetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer; stdcall; // @addr $64F08C
function DScriptGetGameObjectMyStatesTagForceUpdate: Boolean; stdcall; // @addr $64F0B0
function DScriptGetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean; stdcall; // @addr $64F0D8
procedure DScriptSetGameObjectMyStatesTagForceUpdate; stdcall; // @addr $64F100
procedure DScriptSetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer); stdcall; // @addr $64F13C
procedure DScriptResetGameObjectPrevStatesTagByHandle(gohandle: Integer); stdcall; // @addr $64F170
function DScriptGetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $64F190
procedure DScriptSetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $64F1B8
function DScriptGetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $64F204
procedure DScriptSetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $64F22C
function DScriptGetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $64F278
procedure DScriptSetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $64F2A0
function DScriptGetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $64F2EC
procedure DScriptSetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $64F314
function DScriptGetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean; stdcall; // @addr $64F360
procedure DScriptSetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean); stdcall; // @addr $64F388
procedure DScriptGameObjectMySetFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F3D4
procedure DScriptGameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F408
procedure DScriptGameObjectMySetFBFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F434
procedure DScriptGameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F464
procedure DScriptGameObjectMySwitchToFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F48C
procedure DScriptGameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall; // @addr $64F4C0
procedure DScriptGameObjectMySwitchToAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall; // @addr $64F4EC
procedure DScriptGameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall; // @addr $64F540
procedure DScriptGameObjectMySwitchToTreeAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean); stdcall; // @addr $64F584
procedure DScriptGameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean); stdcall; // @addr $64F600
procedure DScriptGameObjectMySwitchToFBAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall; // @addr $64F668
procedure DScriptGameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall; // @addr $64F6BC
procedure DScriptGameObjectMySwitchToAnimationCyclesDefault(const name: AnsiString); stdcall; // @addr $64F700
procedure DScriptGameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall; // @addr $64F734
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesDefault(const name: AnsiString); stdcall; // @addr $64F760
procedure DScriptGameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall; // @addr $64F798
procedure DScriptGameObjectMySwitchToFBAnimationCyclesDefault(const name: AnsiString); stdcall; // @addr $64F7C8
procedure DScriptGameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall; // @addr $64F7FC
function DScriptGetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $64FFAC @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptGameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer); stdcall; // @addr $64FFF8
procedure DScriptGameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Single); stdcall; // @addr $650038
procedure DScriptGameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Single); stdcall; // @addr $6500A8
function DScriptGetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: AnsiString): AnsiString; stdcall; // @addr $650118 @ida "void __stdcall $name(char **a_Result, int a_gohandle, char * a_akey);"
function DScriptGetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): AnsiString; stdcall; // @addr $650164 @ida "void __stdcall $name(char **a_Result, int a_gohandle, int a_aindex);"
function DScriptGetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer; stdcall; // @addr $6501E0
function DScriptGetGameObjectStringPropertyTag(gohandle: Integer): Integer; stdcall; // @addr $65021C
function DScriptGetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer; stdcall; // @addr $650250
procedure DScriptSetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer); stdcall; // @addr $650288
function DScriptGetGameObjectActorIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $6502BC
procedure DScriptSetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer); stdcall; // @addr $6502E0
procedure DScriptSetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: AnsiString); stdcall; // @addr $6503A4
function DScriptGetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): AnsiString; stdcall; // @addr $6503D4 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: AnsiString); stdcall; // @addr $650404
function DScriptGetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $650434 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: AnsiString); stdcall; // @addr $650474
function DScriptGetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): AnsiString; stdcall; // @addr $6504A4 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: Boolean); stdcall; // @addr $6504D4
function DScriptGetGameObjectTrackPointExtPointEnabled(gohandle: Integer): Boolean; stdcall; // @addr $6504FC
procedure DScriptSetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: AnsiString); stdcall; // @addr $650524
function DScriptGetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $650568 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: AnsiString); stdcall; // @addr $6505AC
function DScriptGetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $6505F0 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectTrackPointPresetForceUpdate(gohandle: Integer); stdcall; // @addr $650634
procedure DScriptSetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Single); stdcall; // @addr $650668
procedure DScriptGetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $6506A8
procedure DScriptGameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Single); stdcall; // @addr $647B98
procedure DScriptGameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer); stdcall; // @addr $647BD8
procedure DScriptSetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer); stdcall; // @addr $647BFC
function DScriptGetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer; stdcall; // @addr $647C24
procedure DScriptSetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: AnsiString); stdcall; // @addr $647C50
function DScriptGetGameObjectInLoadStateNameByHandle(gohandle: Integer): AnsiString; stdcall; // @addr $650300 @ida "void __stdcall $name(char **a_Result, int a_gohandle);"
procedure DScriptSetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: AnsiString); stdcall; // @addr $650340
procedure DScriptGameObjectDoRayCastTerrainByHandle(gohandle: Integer); stdcall; // @addr $6506E0
procedure DScriptGameObjectMyDoRayCastTerrain; stdcall; // @addr $650708
procedure DScriptGameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: AnsiString); stdcall; // @addr $65073C
procedure DScriptGameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: AnsiString); stdcall; // @addr $650864
function DScriptGetGameObjectRootHandleByHandle(gohandle: Integer): Integer; stdcall; // @addr $6509C0
procedure DScriptSetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode: Boolean); stdcall; // @addr $6509E8
procedure DScriptSetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean); stdcall; // @addr $650A28
function DScriptGetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean; stdcall; // @addr $650A88
function DScriptGetGameObjectMyRayCastNormalizeFrameChanged: Boolean; stdcall; // @addr $650AB0
procedure DScriptGameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean); stdcall; // @addr $650AD8
procedure DScriptGameObjectMyDoRayCastNormalize(const useanimation: Boolean); stdcall; // @addr $650B08
procedure DScriptSetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean); stdcall; // @addr $650B40
function DScriptGetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean; stdcall; // @addr $650B7C
function DScriptGameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall; // @addr $650BB8
procedure DScriptGameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer); stdcall; // @addr $650C14
function DScriptGameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall; // @addr $650C50
procedure DScriptGameObjectPCBClearPOByHandle(gohandle: Integer); stdcall; // @addr $650C90
function DScriptGameObjectPCBCountPOByHandle(gohandle: Integer): Integer; stdcall; // @addr $650CCC
function DScriptGameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall; // @addr $650D0C
function DScriptGameObjectPCBGetPOByHandle(gohandle: Integer; const index: Integer): Integer; stdcall; // @addr $650D68
procedure DScriptGameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const progressmode: AnsiString); stdcall; // @addr $650DB0
procedure DScriptGameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const minexpinitspeed: Single); stdcall; // @addr $650E0C
procedure DScriptGameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const maxexpinitspeed: Single); stdcall; // @addr $650E60
procedure DScriptGameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const expnumbparticles: Integer); stdcall; // @addr $650EB4
procedure DScriptGameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const sleeptime: Single); stdcall; // @addr $650F08
procedure DScriptMyGameObjectPFXProgressMode(const managername: AnsiString; const key: AnsiString; const progressmode: AnsiString); stdcall; // @addr $650F5C
procedure DScriptMyGameObjectPFXMinExpInitSpeed(const managername: AnsiString; const key: AnsiString; const minexpinitspeed: Single); stdcall; // @addr $650FC8
procedure DScriptMyGameObjectPFXMaxExpInitSpeed(const managername: AnsiString; const key: AnsiString; const maxexpinitspeed: Single); stdcall; // @addr $65102C
procedure DScriptMyGameObjectPFXExpNumbParticles(const managername: AnsiString; const key: AnsiString; const expnumbparticles: Integer); stdcall; // @addr $651090
procedure DScriptMyGameObjectPFXSleepTime(const managername: AnsiString; const key: AnsiString; const sleeptime: Single); stdcall; // @addr $6510F4
function DScriptGameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Single; stdcall; // @addr $651158
function DScriptGameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Single; stdcall; // @addr $65119C
procedure DScriptSetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean); stdcall; // @addr $6511E0
function DScriptGetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean; stdcall; // @addr $651208
procedure DScriptGameObjectChildToParent(const gohandle: Integer); stdcall; // @addr $651230
procedure DScriptGameObjectMyChildToParent; stdcall; // @addr $651370
function DScriptIsGameObjectWithTLF(const gohandle: Integer): Boolean; stdcall; // @addr $6514B0
procedure DScriptGameObjectTLFToMatrix(const gohandle: Integer); stdcall; // @addr $6514F4
procedure DScriptGameObjectTLFAnimationStop(const gohandle: Integer); stdcall; // @addr $651514
procedure DScriptAssignTrackPointFromParent(const gohandle: Integer); stdcall; // @addr $651534
procedure DScriptSetGameObjectUniform1f(const gohandle, i: Integer; f: Single; children: Boolean); stdcall; // @addr $651554
procedure DScriptSetGameObjectMyUniform1f(const i: Integer; f: Single; children: Boolean); stdcall; // @addr $651610
procedure DScriptSetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Single; children: Boolean); stdcall; // @addr $6516DC
procedure DScriptSetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Single; children: Boolean); stdcall; // @addr $6517AC
procedure DScriptSetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Single; children: Boolean); stdcall; // @addr $65188C
function DScriptGetGameObjectUniform1fByHandle(hnd, ind: Integer): Single; stdcall; // @addr $651948
procedure DScriptSetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Single; children: Boolean); stdcall; // @addr $6519A8
procedure DScriptGetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Single); stdcall; // @addr $651A8C
procedure DScriptSetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Single; children: Boolean); stdcall; // @addr $651B14
procedure DScriptGetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Single); stdcall; // @addr $651BFC
function DScriptGetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Single; stdcall; // @addr $651C88
procedure DScriptSetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Single); stdcall; // @addr $651CC4
function DScriptGetGameObjectCIMassByHandle(const gohandle: Integer): Single; stdcall; // @addr $651CF4
procedure DScriptSetGameObjectCIMassByHandle(const gohandle: Integer; mass: Single); stdcall; // @addr $651D30
function DScriptGetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Single; stdcall; // @addr $651D60
procedure DScriptSetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Single); stdcall; // @addr $651D9C
function DScriptGetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $651DCC
procedure DScriptSetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean); stdcall; // @addr $651DFC
function DScriptGetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $652C30
procedure DScriptSetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean); stdcall; // @addr $652C58
function DScriptGetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer; stdcall; // @addr $651E2C
procedure DScriptSetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer); stdcall; // @addr $651E5C
function DScriptGetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer; stdcall; // @addr $651E8C
procedure DScriptSetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer); stdcall; // @addr $651EBC
function DScriptGetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $651EEC
procedure DScriptSetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean); stdcall; // @addr $651F10
function DScriptGetGameObjectMyMoveRelativeQuarter: Integer; stdcall; // @addr $652C7C
function DScriptGetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer; stdcall; // @addr $652CA8
function DScriptGetGameObjectMyIsVolumeClipped: Boolean; stdcall; // @addr $652CD8
function DScriptGetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean; stdcall; // @addr $652D30
procedure DScriptGameObjectParentToChildAbsolute(const gochild, goparent: Integer); stdcall; // @addr $652D88
procedure DScriptGameObjectParentToChild(const gohandle, togohandle: Integer); stdcall; // @addr $652DD0
procedure DScriptGameObjectMyParentToChild(const togohandle: Integer); stdcall; // @addr $652EDC
function DScriptGetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean; stdcall; // @addr $652FF8
function DScriptGetGameObjectMyValueIndExisted(const index: Integer): Boolean; stdcall; // @addr $653028


implementation

uses OSWSerializer, OSWVectorTypes, OSWVectorFileObjects, XTypes, XMisc, XCastleCollection, XWallConstructor, XCollisionMask, XBehaviours,
  XStateMachineLibrary, OSWCollection, XStateMachine, OSWTexture, XDecal, XSpacePartition, XRenderer, OSWGeometryBB, XLODProxyActor, XRace, XObjectCollection, XLODActor, XBaseActor, OSWPersistentClasses, XPath, XWorld, XPicked, XManager, XTile, OSWBehaviours{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFDEF CPUX86_64}{$IFDEF FPC}
threadvar
  gLastGameObjPtr: Pointer;
  gLastGameObjHandle: Integer;
  gLastPlayerPtr: Pointer;
  gLastPlayerHandle: Integer;
{$ENDIF}{$ENDIF}

function GameObjectObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Obj = nil then
    Result := 0
  else
    Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{ O(1) verified per-object cached handle lookup for TXGameObject -> Handle on Win64:
  validates against the slot array via ScriptHandleToPtr (~1.5 ns) with zero hash-table probing. }
function GameObjectObjToScriptHandleCached(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  H: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Obj = nil then
  begin
    Result := 0;
    Exit;
  end;
  if PPointer(Obj)^ = Pointer(TXGameObject) then
  begin
    H := TXGameObject(Obj).FScriptHandleCache;
    if (H > 0) and (ScriptHandleToPtr(H) = Pointer(Obj)) then
    begin
      Result := H;
      Exit;
    end;
    Result := ScriptObjToHandle(Obj);
    TXGameObject(Obj).FScriptHandleCache := Result;
    Exit;
  end;
  if (Pointer(Obj) = gLastGameObjPtr) and (gLastGameObjHandle > 0) and
     (ScriptHandleToPtr(gLastGameObjHandle) = Pointer(Obj)) then
  begin
    Result := gLastGameObjHandle;
    Exit;
  end;
  Result := ScriptObjToHandle(Obj);
  gLastGameObjPtr := Pointer(Obj);
  gLastGameObjHandle := Result;
  {$ELSE}
  Result := GameObjectObjToScriptHandle(Obj);
  {$ENDIF}{$ELSE}
  Result := GameObjectObjToScriptHandle(Obj);
  {$ENDIF}
end;

{ Verified 1-entry MRU cache for TXPlayer -> Handle on Win64: consecutive unit ticks
  almost always belong to the same player, giving ~99.9% L1 hit rate. }
function PlayerObjToScriptHandleCached(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Obj = nil then
  begin
    Result := 0;
    Exit;
  end;
  if (Pointer(Obj) = gLastPlayerPtr) and (gLastPlayerHandle > 0) and
     (ScriptHandleToPtr(gLastPlayerHandle) = Pointer(Obj)) then
  begin
    Result := gLastPlayerHandle;
    Exit;
  end;
  Result := ScriptObjToHandle(Obj);
  gLastPlayerPtr := Pointer(Obj);
  gLastPlayerHandle := Result;
  {$ELSE}
  Result := GameObjectObjToScriptHandle(Obj);
  {$ENDIF}{$ELSE}
  Result := GameObjectObjToScriptHandle(Obj);
  {$ENDIF}
end;

function ResolveGameObjectByHandleFast(gohandle: Integer): TXGameObject; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXGameObject(ScriptHandleToObj(gohandle, TXGameObject));
  {$ELSE}
  Result := DMScript.GetGameObjectByHandle(gohandle);
  {$ENDIF}{$ELSE}
  Result := DMScript.GetGameObjectByHandle(gohandle);
  {$ENDIF}
end;

function GetCurrentMyGameObject: TXGameObject; {$IFDEF FPC}inline;{$ENDIF}
var
  Obj: TObject;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  SM: TXStateMachine;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  SM := DMScript.StateMachine;
  if SM <> nil then
    Obj := TObject(SM.FTagObjectByStateMachine)
  else
    Obj := nil;
  if Obj <> nil then
  begin
    if (PPointer(Obj)^ = Pointer(TXGameObject)) or (Obj is TXGameObject) then
      Result := TXGameObject(Obj)
    else
      Result := nil;
  end
  else
    Result := nil;
  {$ELSE}
  Obj := DMScript.GetTagObject;
  if Obj is TXGameObject then
    Result := TXGameObject(Obj)
  else
    Result := nil;
  {$ENDIF}{$ELSE}
  Obj := DMScript.GetTagObject;
  if Obj is TXGameObject then
    Result := TXGameObject(Obj)
  else
    Result := nil;
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterGameObjectCollection(Col: TOSWCollection);
var
  I: Integer;
begin
  if Col = nil then Exit;
  for I := Col.FCount - 1 downto 0 do
    ScriptUnregisterObj(Col.GetItems(I));
end;

procedure UnregisterGameObjectTree(Obj: TXGameObject);
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  if Obj = nil then Exit;
  for I := Obj.GetCount - 1 downto 0 do
  begin
    Child := Obj.Get(I);
    if Child is TXGameObject then
      UnregisterGameObjectTree(TXGameObject(Child))
    else
      ScriptUnregisterObj(Child);
  end;
  if Obj.GetBehavioursStored then
    UnregisterGameObjectCollection(Obj.Behaviours);
  if Obj.GetEffectsStored then
    UnregisterGameObjectCollection(Obj.Effects);
  if Obj.FDecal <> nil then
    ScriptUnregisterObj(Obj.FDecal);
  if Obj.GetStateMachine <> nil then
    ScriptUnregisterObj(Obj.GetStateMachine);
  ScriptUnregisterObj(Obj);
end;
{$ENDIF}
{$ENDIF}

{ @routine $62BA2C RegisterUnit1 }
function RegisterUnit1(ScriptUnit: TDSUnit): Boolean;
begin
  ScriptUnit.CreateFunction(' function GetGameObjectIsParent(const gohandle: Integer): Boolean', @DScriptGetGameObjectIsParent);
  ScriptUnit.CreateFunction('procedure GameObjectMyResetDirUp', @DScriptGameObjectMyResetDirUp);
  ScriptUnit.CreateFunction('procedure GameObjectResetDirUpByHandle(const gohandle: Integer)', @DScriptGameObjectResetDirUpByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: String): Integer', @DScriptGetGameObjectChildStrExistsBaseNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer', @DScriptGetGameObjectMyChildStrExistsBaseName);
  ScriptUnit.CreateFunction('procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)', @DScriptGameObjectAnimationControllerStatesInclude);
  ScriptUnit.CreateFunction('procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)', @DScriptGameObjectAnimationControllerStatesExclude);
  ScriptUnit.CreateFunction(' function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer', @DScriptGameObjectAddNewChild);
  ScriptUnit.CreateFunction(' function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @DScriptGameObjectCreateTLFAnimationChildrenBehaviour);
  ScriptUnit.CreateFunction(' function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer', @DScriptGetGameObjectCountInTLFAnimationChildrenBehaviour);
  ScriptUnit.CreateFunction('procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer)', @DScriptGameObjectDestroyTLFAnimationChildrenBehaviour);
  ScriptUnit.CreateFunction(' function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @DScriptGameObjectCreateTLFAnimationBehaviour);
  ScriptUnit.CreateFunction('procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Float)', @DScriptSetGameObjectMatrixByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectUseIdentityMatrix);
  ScriptUnit.CreateFunction(' function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseIdentityMatrix);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectUseNoChildrenRecTransformationChanged);
  ScriptUnit.CreateFunction(' function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseNoChildrenRecTransformationChanged);
  ScriptUnit.CreateFunction(' function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer', @DScriptGetGameObjectCountInTLFAnimationBehaviour);
  ScriptUnit.CreateFunction('procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer)', @DScriptGameObjectDestroyTLFAnimationBehaviour);
  ScriptUnit.CreateFunction('procedure GameObjectDestroyByHandle(const gohandle: Integer)', @DScriptGameObjectDestroyByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer)', @DScriptGameObjectRequestToDestroyByHandle);
  ScriptUnit.CreateFunction(' function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer', @DScriptGameObjectGetUseableSeasonMaterialCount);
  ScriptUnit.CreateFunction(' function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean', @DScriptGameObjectIsSeasonMaterialCompatible);
  ScriptUnit.CreateFunction(' function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean', @DScriptGameObjectIsSeasonMaterialSame);
  ScriptUnit.CreateFunction('procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer)', @DScriptGameObjectRestartAutoChildrenProperty);
  ScriptUnit.CreateFunction(' function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer', @DScriptGetGameObjectsBetweenGroupHandle);
  ScriptUnit.CreateFunction(' function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: String; const calcasap: Boolean): Integer', @DScriptGameObjectCalcPathAdvByHandle);
  ScriptUnit.CreateFunction(' function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float; usethread, useclear: Boolean): Integer', @DScriptGameObjectCalcPathByHandle);
  ScriptUnit.CreateFunction(' function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Float; usethread, useclear: Boolean): Integer', @DScriptGameObjectCalcPathExtByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer)', @DScriptSetGameObjectTagPathDataThread);
  ScriptUnit.CreateFunction(' function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer', @DScriptGetGameObjectTagPathDataThread);
  ScriptUnit.CreateFunction(' function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean', @DScriptGetGameObjectDoProcessFriendsStateLogic0);
  ScriptUnit.CreateFunction('procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: String; fhisrelquart_equal, fmyrelq_equal: Integer)', @DScriptGameObjectDoProcessFriendsStateLogic1);
  ScriptUnit.CreateFunction('procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String)', @DScriptGObjDoProcFrndsStLog2);
  ScriptUnit.CreateFunction(' function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer', @DScriptGetGameObjectDoProcessFriendsStateLogic3);
  ScriptUnit.CreateFunction(' function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer', @DScriptGetGameObjectDoFindEnemyStateLogic0);
  ScriptUnit.CreateFunction('procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: String)', @DScriptDoGameObjectProcLogic0AnimationReachedInf);
  ScriptUnit.CreateFunction('procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: String)', @DScriptDoGameObjectProcLogic0AnimationReachedInfArch);
  ScriptUnit.CreateFunction('procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: String)', @DScriptDoGameObjectProcLogic0AnimationReachedCav);
  ScriptUnit.CreateFunction('procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: String)', @DScriptDoGameObjectProcLogic0AnimationReachedCavArch);
  ScriptUnit.CreateFunction(' function CreatePoolGameObjectHandle(const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @DScriptCreatePoolGameObjectHandle);
  ScriptUnit.CreateFunction('procedure FreeToPoolGameObjectHandle(gohandle: Integer)', @DScriptFreeToPoolGameObjectHandle);
  ScriptUnit.CreateFunction('procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float)', @DScriptFreeToPoolGameObjectTimeoutHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRaceTag(gohandle: Integer): Integer', @DScriptGetGameObjectRaceTag);
  ScriptUnit.CreateFunction('procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean)', @DScriptSetGameObjectBVTestEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectBVTestEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float)', @DScriptSetGameObjectBVTestShpereRadiusByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float', @DScriptGetGameObjectBVTestShpereRadiusByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)', @DScriptSetGameObjectCollisionPriorityByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCollisionPriorityByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float)', @DScriptGameObjectMyTrackPointInsert);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @DScriptGameObjectTrackPointInsertByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @DScriptGameObjectTrackPointSetByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer)', @DScriptGameObjectTrackPointDeleteByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleUnCollidedExecFr);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleUnCollidedExecEn);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleUnCollidedExecNl);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleUnCollidedExecFrByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleUnCollidedExecEnByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleUnCollidedExecNlByHandle);
  ScriptUnit.CreateFunction(' function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx: Float; var resz: Float): Integer', @DScriptGameObjectCheckLine);
  ScriptUnit.CreateFunction(' function GetWallCollidedCount(gohandle: Integer): Integer', @DScriptGetWallCollidedCount);
  ScriptUnit.CreateFunction(' function GetWallMaxCollidedCount(gohandle: Integer): Integer', @DScriptGetWallMaxCollidedCount);
  ScriptUnit.CreateFunction(' function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @DScriptOctreeRayCastIntersect);
  ScriptUnit.CreateFunction(' function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @DScriptOctreeRayCastIntersectChildren);
  ScriptUnit.CreateFunction('procedure GameObjectResetFrameAnimationBlend(gohandle: Integer)', @DScriptGameObjectResetFrameAnimationBlend);
  ScriptUnit.CreateFunction('procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float)', @DScriptSetGameObjectOrientationByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float)', @DScriptGetGameObjectOrientationByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectParentHandle(gohandle: Integer): Integer', @DScriptGetGameObjectParentHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean)', @DScriptSetGameObjectColIntMaskOptionsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: String)', @DScriptSetGameObjectColIntMaskTestTypeOptionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: String)', @DScriptSetGameObjectColIntMaskTestPriorityOptionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: String)', @DScriptSetGameObjectVisualPropertiesByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer', @DScriptGetGameObjectNearestToPlayerByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Float): Boolean', @DScriptGetGameObjectExistPlayerInRadiusByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Float)', @DScriptGetGameObjectAxisAlignedDimensionsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String', @DScriptGetGameObjectOnStateDestroyByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateDestroyByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)', @DScriptSetGameObjectPlayerHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectWantWallCellHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectWantWallHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer', @DScriptGetGameObjectWallHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectActiveWallCellHandleByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer)', @DScriptGameObjectDeleteWantWallCellByHandle);
  ScriptUnit.CreateFunction(' function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer', @DScriptGameObjectCreateProgressStateMachineBehaviour);
  ScriptUnit.CreateFunction('procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer)', @DScriptGameObjectDestroyProgressStateMachineBehaviour);
  ScriptUnit.CreateFunction(' function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectBVRayCastIntersectEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean)', @DScriptSetGameObjectBVRayCastIntersectEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectBVUseTrackNodeByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean)', @DScriptSetGameObjectBVUseTrackNodeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float', @DScriptGetGameObjectIntervalFactorByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float)', @DScriptSetGameObjectIntervalFactorByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectTrackPointCorrectIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectTrackPointCorrectIntervalByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectStartFrameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer)', @DScriptSetGameObjectStartFrameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectEndFrameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer)', @DScriptSetGameObjectEndFrameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectCurrentFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer)', @DScriptSetGameObjectCurrentFrameBlendByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectMaxFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)', @DScriptSetGameObjectMaxFrameBlendByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectMinFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)', @DScriptSetGameObjectMinFrameBlendByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectStartFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer)', @DScriptSetGameObjectStartFrameBlendByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectEndFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)', @DScriptSetGameObjectEndFrameBlendByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectOrignIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)', @DScriptSetGameObjectOrignIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Float)', @DScriptSetGameObjectCurrentFrameDeltaByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: String; var startframe: Integer; var endframe: Integer): Boolean', @DScriptGetGameObjectFrameAnimationDataByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: String): Integer', @DScriptGetGameObjectAnimationCycleCountFrameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectAnimationCycleLeftFrameByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToFrameAnimationBlend);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToFrameAnimationBlendByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToAnimationCyclesBlend);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToAnimationCyclesBlendByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToFBAnimationCyclesBlend);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToFBAnimationCyclesBlendByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToTreeAnimationCyclesBlend);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToTreeAnimationCyclesBlendByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToAnimationCyclesBlendDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToAnimationCyclesBlendDefaultByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToFBAnimationCyclesBlendDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectMySwitchToTreeAnimationCyclesBlendDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @DScriptGameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectDeferredFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean)', @DScriptSetGameObjectDeferredFrameBlendByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer)', @DScriptGetGameObjectDeferredFramesByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer)', @DScriptSetGameObjectDeferredFramesByHandle);
  ScriptUnit.CreateFunction(' function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer', @DScriptGameObjectGetOrCreateEffectFXSourceByHandle);
  ScriptUnit.CreateFunction(' function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer', @DScriptGameObjectGetOrCreateEffectFXManagerByHandle);
  ScriptUnit.CreateFunction(' function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: String; const x, y, z: Float): Integer', @DScriptGameObjectThorFXTargetByHandle);
  ScriptUnit.CreateFunction(' function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: String; const glowsize: Float): Integer', @DScriptGameObjectThorFXGlowSizeByHandle);
  ScriptUnit.CreateFunction(' function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key: String; const vibrate: Float): Integer', @DScriptGameObjectThorFXVibrate);
  ScriptUnit.CreateFunction(' function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @DScriptGameObjectThorFXInnerColor);
  ScriptUnit.CreateFunction(' function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @DScriptGameObjectThorFXOuterColor);
  ScriptUnit.CreateFunction(' function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @DScriptGameObjectThorFXCoreColor);
  ScriptUnit.CreateFunction(' function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String; const core: Boolean): Integer', @DScriptGameObjectThorFXCore);
  ScriptUnit.CreateFunction(' function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String; const glow: Boolean): Integer', @DScriptGameObjectThorFXGlow);
  ScriptUnit.CreateFunction(' function GameObjectThorFXWildness(const gohnd: Integer; const managername, key: String; const wildness: Float): Integer', @DScriptGameObjectThorFXWildness);
  ScriptUnit.CreateFunction(' function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String; const zwrite: Boolean): Integer', @DScriptGameObjectThorFXZWrite);
  ScriptUnit.CreateFunction(' function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String; const ztest: Boolean): Integer', @DScriptGameObjectThorFXZTest);
  ScriptUnit.CreateFunction(' function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: String; const oncalcpointstate: String): Integer', @DScriptGameObjectThorFXOnCalcPointState);
  ScriptUnit.CreateFunction(' function GameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername, key: String; const coreblendingmode: String): Integer', @DScriptGameObjectThorFXCoreBlendingMode);
  ScriptUnit.CreateFunction(' function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: String; const glowblendingmode: String): Integer', @DScriptGameObjectThorFXGlowBlendingMode);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectRayCastIntersectEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectRayCastIntersectEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectBoundingModeByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer)', @DScriptSetGameObjectBoundingModeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectBoundingDataByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer)', @DScriptSetGameObjectBoundingDataByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectBoundingSpaceByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer)', @DScriptSetGameObjectBoundingSpaceByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float)', @DScriptGetGameObjectCustomBoundingAABBByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float)', @DScriptSetGameObjectCustomBoundingAABBByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean', @DScriptGetGameObjectRayCastAABBByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean', @DScriptGetGameObjectRayCastCustAABBByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCustomBoundingSphereByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCustomBoundingSphereByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseCustAABBinSPByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectUseCustAABBinSPByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseCameraCollisionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectUseCameraCollisionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseNoSPCullByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectUseNoSPCullByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectUseCustTransformedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectUseCustTransformedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectUncollideDeltaByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectUncollideDeltaByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectRayCastUsingTLFByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectRayCastUsingTLFByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String', @DScriptGetGameObjectRayCastNotifyStateByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)', @DScriptSetGameObjectRayCastNotifyStateByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIMaxDistKoefByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIMaxDistKoefByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIDeltaStepByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIDeltaStepByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIRotationSpeedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIRotationSpeedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIStuckAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIStuckAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIEpsilonAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIEpsilonAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIEpsilonShiftByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIEpsilonShiftByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIEpsilonMoveByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIEpsilonMoveByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectCIDistExtPointEpsilonByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float)', @DScriptSetGameObjectCIDistExtPointEpsilonByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String)', @DScriptSetGameObjectAnimationCyclesListByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String', @DScriptGetGameObjectAnimationCyclesListByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectDecalHandleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer)', @DScriptSetGameObjectDecalHandleByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDestroyDecalByHandle(const gohnd: Integer)', @DScriptGameObjectDestroyDecalByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDeattachDecalByHandle(const gohnd: Integer)', @DScriptGameObjectDeattachDecalByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectAbsolutePositionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Float)', @DScriptSetGameObjectAbsolutePositionByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectAbsoluteScaleByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer)', @DScriptGameObjectTryRootUseNoChildrenRecTransformationByHandle);
  ScriptUnit.CreateFunction(' function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @DScriptGameObjectSetupIdentityRecTransformationByHandle);
  ScriptUnit.CreateFunction(' function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @DScriptGameObjectRootSetupIdentityRecTransformationByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float', @DScriptGetGameObjectD2ToCamByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float', @DScriptGetGameObjectProgressLastTimeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer)', @DScriptGameObjectResetProgressLastTimeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDoProgressByHandle(const gohnd: Integer)', @DScriptGameObjectDoProgressByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)', @DScriptGameObjectDoProgressDeltaByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer)', @DScriptGameObjectChangeUniqIdByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectCollisionMaskWidthByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectCollisionMaskHeightByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean', @DScriptGetGameObjectCollisionMaskValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectCollisionMaskReflectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean)', @DScriptSetGameObjectCollisionMaskReflectByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectTrackPointVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectTrackPointVisibleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointSkipPoints: Boolean', @DScriptGetGameObjectMyTrackPointSkipPoints);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean)', @DScriptSetGameObjectMyTrackPointSkipPoints);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectTrackPointSkipPointsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectTrackPointSkipPointsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointSkipFactor: Float', @DScriptGetGameObjectMyTrackPointSkipFactor);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointSkipFactor(const val: Float)', @DScriptSetGameObjectMyTrackPointSkipFactor);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectTrackPointSkipFactorByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float)', @DScriptSetGameObjectTrackPointSkipFactorByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointSkipEpsilon: Float', @DScriptGetGameObjectMyTrackPointSkipEpsilon);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float)', @DScriptSetGameObjectMyTrackPointSkipEpsilon);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectTrackPointSkipEpsilonByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float)', @DScriptSetGameObjectTrackPointSkipEpsilonByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointSkipQuadTree: Integer', @DScriptGetGameObjectMyTrackPointSkipQuadTree);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer)', @DScriptSetGameObjectMyTrackPointSkipQuadTree);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectTrackPointSkipQuadTreeByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer)', @DScriptSetGameObjectTrackPointSkipQuadTreeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte', @DScriptGetGameObjectTrackPointTagByIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte)', @DScriptSetGameObjectTrackPointTagByIndexByHandle);
  ScriptUnit.CreateFunction(' function GetTrackPointAddTraceDist: Float', @DScriptGetTrackPointAddTraceDist);
  ScriptUnit.CreateFunction('procedure SetTrackPointAddTraceDist(dist: Float)', @DScriptSetTrackPointAddTraceDist);
  ScriptUnit.CreateFunction('procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @DScriptSetGameObjectRotationDampingByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @DScriptSetGameObjectTranslationDampingByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float)', @DScriptSetGameObjectTurnSpeedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float', @DScriptGetGameObjectTagFloatByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float)', @DScriptSetGameObjectTagFloatByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Float)', @DScriptGetGameObjectEulerFromMatrixByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectLibMaterialByHandle);
  ScriptUnit.CreateFunction(' function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer', @DScriptGetLibMaterialShaderTexExCount);
  ScriptUnit.CreateFunction(' function GetLibMaterialTextureFormat(const mathnd: Integer): Integer', @DScriptGetLibMaterialTextureFormat);
  ScriptUnit.CreateFunction('procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float)', @DScriptGetGameObjectDefScalePropsByHandle);
  Result := True;
end;
{ @end $62BA2C }

{ @routine $633498 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectFrameAnimationNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFrameAnimationName(): String', @DScriptGetGameObjectMyFrameAnimationName);
  ScriptUnit.CreateFunction(' function GameObjectGetMyActorName(): String', @DScriptGameObjectGetMyActorName);
  ScriptUnit.CreateFunction(' function GameObjectGetActorNameByHandle(gohandle: Integer): String', @DScriptGameObjectGetActorNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyActorName(const actorname: String)', @DScriptSetGameObjectMyActorName);
  ScriptUnit.CreateFunction('procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)', @DScriptSetGameObjectActorNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCurrentFrame(): Integer', @DScriptGetGameObjectMyCurrentFrame);
  ScriptUnit.CreateFunction(' function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCurrentFrameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyCurrentFrame(currentframe: Integer)', @DScriptSetGameObjectMyCurrentFrame);
  ScriptUnit.CreateFunction('procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)', @DScriptSetGameObjectCurrentFrameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyAnimationMode(): String', @DScriptGetGameObjectMyAnimationMode);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationModeByHandle(gohandle: Integer): String', @DScriptGetGameObjectAnimationModeByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyAnimationMode(const animationmode: String)', @DScriptSetGameObjectMyAnimationMode);
  ScriptUnit.CreateFunction('procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String)', @DScriptSetGameObjectAnimationModeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer', @DScriptGetGameObjectAnimationModeIntByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer)', @DScriptSetGameObjectAnimationModeIntByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyMaterialName(): String', @DScriptGetGameObjectMyMaterialName);
  ScriptUnit.CreateFunction(' function GetGameObjectMaterialNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectMaterialNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyMaterialName(const materialname: String)', @DScriptSetGameObjectMyMaterialName);
  ScriptUnit.CreateFunction('procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String)', @DScriptSetGameObjectMaterialNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyAnimationCycleName(): String', @DScriptGetGameObjectMyAnimationCycleName);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectAnimationCycleNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyAnimationControlerEnabled(): Boolean', @DScriptGetGameObjectMyAnimationControlerEnabled);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectAnimationControlerEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean)', @DScriptSetGameObjectMyAnimationControlerEnabled);
  ScriptUnit.CreateFunction('procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean)', @DScriptSetGameObjectAnimationControlerEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPlayerName(): String', @DScriptGetGameObjectMyPlayerName);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCustomName(): String', @DScriptGetGameObjectMyCustomName);
  ScriptUnit.CreateFunction(' function GetGameObjectMyHandle(): Integer', @DScriptGetGameObjectMyHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateMachineActive(): Boolean', @DScriptGetGameObjectMyStateMachineActive);
  ScriptUnit.CreateFunction(' function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectStateMachineActiveByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStateMachineActive(active: Boolean)', @DScriptSetGameObjectMyStateMachineActive);
  ScriptUnit.CreateFunction('procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)', @DScriptSetGameObjectStateMachineActiveByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointMovementMode(): String', @DScriptGetGameObjectMyTrackPointMovementMode);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointMovementModeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointMovementModeInt(): Integer', @DScriptGetGameObjectMyTrackPointMovementModeInt);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointMovementModeIntByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String)', @DScriptSetGameObjectMyTrackPointMovementMode);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String)', @DScriptSetGameObjectTrackPointMovementModeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointCurrentPointIndex(): Integer', @DScriptGetGameObjectMyTrackPointCurrentPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointCurrentPointIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer)', @DScriptSetGameObjectMyTrackPointCurrentPointIndex);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer)', @DScriptSetGameObjectTrackPointCurrentPointIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointAnimationNameMove(): String', @DScriptGetGameObjectMyTrackPointAnimationNameMove);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointAnimationNameMoveByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String)', @DScriptSetGameObjectMyTrackPointAnimationNames);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String)', @DScriptSetGameObjectTrackPointAnimationNamesByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointAnimationNameStand(): String', @DScriptGetGameObjectMyTrackPointAnimationNameStand);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointAnimationNameStandByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean', @DScriptGetGameObjectMyTrackPointUseAnimationCycles);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectTrackPointUseAnimationCyclesByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean)', @DScriptSetGameObjectMyTrackPointUseAnimationCycles);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean)', @DScriptSetGameObjectTrackPointUseAnimationCyclesByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointStartPointIndex(): Integer', @DScriptGetGameObjectMyTrackPointStartPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointStartPointIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointEndPointIndex(): Integer', @DScriptGetGameObjectMyTrackPointEndPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointEndPointIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)', @DScriptSetGameObjectTrackPointRaycastArrow);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean', @DScriptGetGameObjectTrackPointRaycastArrow);
  ScriptUnit.CreateFunction('procedure GameObjectMyTrackPointClear()', @DScriptGameObjectMyTrackPointClear);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointClearByHandle(gohandle: Integer)', @DScriptGameObjectTrackPointClearByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float)', @DScriptGameObjectMyTrackPointAdd);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptGameObjectTrackPointAddByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPositionX(): Float', @DScriptGetGameObjectMyPositionX);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPositionY(): Float', @DScriptGetGameObjectMyPositionY);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPositionZ(): Float', @DScriptGetGameObjectMyPositionZ);
  ScriptUnit.CreateFunction(' function GetGameObjectPositionYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectPositionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectPositionZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectPositionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float', @DScriptGetGameObjectBoundingSphereByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Float)', @DScriptGetGameObjectTLFTransformedPositionZByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float)', @DScriptGetGameObjectTLFTransformedPositionLocalByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float)', @DScriptGetGameObjectTLFPositionByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @DScriptGetGameObjectVectorTransformByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @DScriptGetGameObjectAbsoluteVectorTransformByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyPosition);
  ScriptUnit.CreateFunction('procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectPositionByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyVirtualMove(distance: Float)', @DScriptGameObjectMyVirtualMove);
  ScriptUnit.CreateFunction('procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float)', @DScriptGameObjectVirtualMoveByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float)', @DScriptGameObjectVirtualTurnByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyVirtualTurn(angle: Float)', @DScriptGameObjectMyVirtualTurn);
  ScriptUnit.CreateFunction('procedure GameObjectMyLift(distance: Float)', @DScriptGameObjectMyLift);
  ScriptUnit.CreateFunction('procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float)', @DScriptGameObjectLiftByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyMove(distance: Float)', @DScriptGameObjectMyMove);
  ScriptUnit.CreateFunction('procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float)', @DScriptGameObjectMoveByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float)', @DScriptGameObjectMyTranslate);
  ScriptUnit.CreateFunction('procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float)', @DScriptGameObjectTranslateByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @DScriptGameObjectMyMoveAround);
  ScriptUnit.CreateFunction('procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @DScriptGameObjectMoveAroundByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyPitch(angle: Float)', @DScriptGameObjectMyPitch);
  ScriptUnit.CreateFunction('procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float)', @DScriptGameObjectPitchByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyRoll(angle: Float)', @DScriptGameObjectMyRoll);
  ScriptUnit.CreateFunction('procedure GameObjectRollByHandle(gohandle: Integer; angle: Float)', @DScriptGameObjectRollByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyTurn(angle: Float)', @DScriptGameObjectMyTurn);
  ScriptUnit.CreateFunction('procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float)', @DScriptGameObjectTurnByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyResetRotations()', @DScriptGameObjectMyResetRotations);
  ScriptUnit.CreateFunction('procedure GameObjectResetRotationsByHandle(gohandle: Integer)', @DScriptGameObjectResetRotationsByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float)', @DScriptGameObjectMyResetAndPitchTurnRoll);
  ScriptUnit.CreateFunction('procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float)', @DScriptGameObjectResetAndPitchTurnRollByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float)', @DScriptGameObjectMyRotateAbsolute);
  ScriptUnit.CreateFunction('procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float)', @DScriptGameObjectRotateAbsoluteByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySlide(distance: Float)', @DScriptGameObjectMySlide);
  ScriptUnit.CreateFunction('procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float)', @DScriptGameObjectSlideByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @DScriptGameObjectMyPointTo);
  ScriptUnit.CreateFunction('procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @DScriptGameObjectPointToByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPitchAngle(): Float', @DScriptGetGameObjectMyPitchAngle);
  ScriptUnit.CreateFunction(' function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectPitchAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyPitchAngle(pitchangle: Float)', @DScriptSetGameObjectMyPitchAngle);
  ScriptUnit.CreateFunction('procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float)', @DScriptSetGameObjectPitchAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRollAngle(): Float', @DScriptGetGameObjectMyRollAngle);
  ScriptUnit.CreateFunction(' function GetGameObjectRollAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectRollAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRollAngle(rollangle: Float)', @DScriptSetGameObjectMyRollAngle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float)', @DScriptSetGameObjectRollAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTurnAngle(): Float', @DScriptGetGameObjectMyTurnAngle);
  ScriptUnit.CreateFunction(' function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTurnAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTurnAngle(turnangle: Float)', @DScriptSetGameObjectMyTurnAngle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float)', @DScriptSetGameObjectTurnAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyScaleX(): Float', @DScriptGetGameObjectMyScaleX);
  ScriptUnit.CreateFunction(' function GetGameObjectScaleXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectScaleXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyScaleY(): Float', @DScriptGetGameObjectMyScaleY);
  ScriptUnit.CreateFunction(' function GetGameObjectScaleYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectScaleYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyScaleZ(): Float', @DScriptGetGameObjectMyScaleZ);
  ScriptUnit.CreateFunction(' function GetGameObjectScaleZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectScaleZByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyScale(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyScale);
  ScriptUnit.CreateFunction('procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectScaleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointMoveStepInterval(): Integer', @DScriptGetGameObjectMyTrackPointMoveStepInterval);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointMoveStepIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer)', @DScriptSetGameObjectTrackPointMoveStepIntervalByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectPositionXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectPositionXByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer)', @DScriptSetGameObjectMyTrackPointMoveStepInterval);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointMoveStep(): Float', @DScriptGetGameObjectMyTrackPointMoveStep);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTrackPointMoveStepByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointMoveStep(movestep: Float)', @DScriptSetGameObjectMyTrackPointMoveStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)', @DScriptSetGameObjectTrackPointMoveStepByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointTurnStepInterval(): Integer', @DScriptGetGameObjectMyTrackPointTurnStepInterval);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointTurnStepIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer)', @DScriptSetGameObjectMyTrackPointTurnStepInterval);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer)', @DScriptSetGameObjectTrackPointTurnStepIntervalByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointTurnStep(): Float', @DScriptGetGameObjectMyTrackPointTurnStep);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTrackPointTurnStepByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float)', @DScriptSetGameObjectMyTrackPointTurnStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)', @DScriptSetGameObjectTrackPointTurnStepByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean)', @DScriptSetGameObjectTrackPointFollowAutoMovement);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float)', @DScriptSetGameObjectTrackPointFollowMinMoveStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float)', @DScriptSetGameObjectTrackPointFollowMaxMoveStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float)', @DScriptSetGameObjectTrackPointFollowMinTurnStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float)', @DScriptSetGameObjectTrackPointFollowMaxTurnStep);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)', @DScriptSetGameObjectTrackPointFollowMoveMaxRange);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)', @DScriptSetGameObjectTrackPointFollowAnimMove);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)', @DScriptSetGameObjectTrackPointFollowAnimStand);
  ScriptUnit.CreateFunction(' function GetGameObjectMyVirtualUpX(): Float', @DScriptGetGameObjectMyVirtualUpX);
  ScriptUnit.CreateFunction(' function GetGameObjectMyVirtualUpY(): Float', @DScriptGetGameObjectMyVirtualUpY);
  ScriptUnit.CreateFunction(' function GetGameObjectMyVirtualUpZ(): Float', @DScriptGetGameObjectMyVirtualUpZ);
  ScriptUnit.CreateFunction(' function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectVirtualUpXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectVirtualUpYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectVirtualUpZByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyVirtualUp);
  ScriptUnit.CreateFunction('procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectVirtualUpByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectStateTargetPositionXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectStateTargetPositionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectStateTargetPositionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateTargetPositionX(): Float', @DScriptGetGameObjectMyStateTargetPositionX);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateTargetPositionY(): Float', @DScriptGetGameObjectMyStateTargetPositionY);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateTargetPositionZ(): Float', @DScriptGetGameObjectMyStateTargetPositionZ);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyStateTargetPosition);
  ScriptUnit.CreateFunction('procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectStateTargetPositionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateMachineInterval(): Integer', @DScriptGetGameObjectMyStateMachineInterval);
  ScriptUnit.CreateFunction(' function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectStateMachineIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStateMachineInterval(interval: Integer)', @DScriptSetGameObjectMyStateMachineInterval);
  ScriptUnit.CreateFunction('procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer)', @DScriptSetGameObjectStateMachineIntervalByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateName(): String', @DScriptGetGameObjectMyStateName);
  ScriptUnit.CreateFunction(' function GetGameObjectStateNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectStateNameByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToState(const statename: String)', @DScriptGameObjectMySwitchToState);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)', @DScriptGameObjectSwitchToStateByHandle);
  ScriptUnit.CreateFunction('procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String)', @DScriptReloadGameObjectBaseName);
  ScriptUnit.CreateFunction('procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String)', @DScriptReloadGameObjectProperties);
  ScriptUnit.CreateFunction(' function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String', @DScriptGetGameObjectBaseNameByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectMyBaseName(): String', @DScriptGetGameObjectMyBaseName);
  ScriptUnit.CreateFunction(' function GetGameObjectPlayerNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectPlayerNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBaseNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectBaseNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCustomNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectCustomNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String)', @DScriptSetGameObjectCustomNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIndex(): Integer', @DScriptGetGameObjectMyIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String', @DScriptGetGameObjectCustomNameByIndex);
  ScriptUnit.CreateFunction('procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String)', @DScriptGameObjectByIndexSwitchToState);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyPlayerName(const newplayername: String)', @DScriptSetGameObjectMyPlayerName);
  ScriptUnit.CreateFunction('procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String)', @DScriptSetGameObjectPlayerNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyVirtualDirection);
  ScriptUnit.CreateFunction('procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectVirtualDirectionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyEpsilonDistance(): Float', @DScriptGetGameObjectMyEpsilonDistance);
  ScriptUnit.CreateFunction(' function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float', @DScriptGetGameObjectEpsilonDistanceByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float)', @DScriptSetGameObjectMyEpsilonDistance);
  ScriptUnit.CreateFunction('procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float)', @DScriptSetGameObjectEpsilonDistanceByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyEpsilonAngle(): Float', @DScriptGetGameObjectMyEpsilonAngle);
  ScriptUnit.CreateFunction(' function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectEpsilonAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float)', @DScriptSetGameObjectMyEpsilonAngle);
  ScriptUnit.CreateFunction('procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)', @DScriptSetGameObjectEpsilonAngleByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)', @DScriptGameObjectMyCreatePath);
  ScriptUnit.CreateFunction('procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)', @DScriptGameObjectMyAddPath);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOffsetY(y: Float)', @DScriptSetGameObjectMyOffsetY);
  ScriptUnit.CreateFunction('procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float)', @DScriptSetGameObjectOffsetYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOffsetY: Float', @DScriptGetGameObjectMyOffsetY);
  ScriptUnit.CreateFunction(' function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float', @DScriptGetGameObjectOffsetYByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer)', @DScriptSetGameObjectMyTargetObjectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer)', @DScriptSetGameObjectTargetObjectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String)', @DScriptSetGameObjectMyTargetRotatingMode);
  ScriptUnit.CreateFunction('procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String)', @DScriptSetGameObjectTargetRotatingModeByHandle);
  ScriptUnit.CreateFunction(' function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @DScriptGameObjectMySetupRotatingToDirection);
  ScriptUnit.CreateFunction(' function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @DScriptGameObjectMySetupRotatingToTarget);
  ScriptUnit.CreateFunction(' function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @DScriptGameObjectSetupRotatingToDirectionByHandle);
  ScriptUnit.CreateFunction(' function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @DScriptGameObjectSetupRotatingToTargetByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyRotatingTargetVector);
  ScriptUnit.CreateFunction('procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectRotatingTargetVectorByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectMyRotatingTargetVector);
  ScriptUnit.CreateFunction('procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectRotatingTargetVectorByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float)', @DScriptSetGameObjectMyRotatingTargetCoords);
  ScriptUnit.CreateFunction('procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGameObjectRotatingTargetCoordsByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float)', @DScriptGetGameObjectMyRotatingTargetCoords);
  ScriptUnit.CreateFunction('procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectRotatingTargetCoordsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateFrameChangedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateFrameChangedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateFrameChanged(): String', @DScriptGetGameObjectMyOnStateFrameChanged);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateFrameChanged(const state: String)', @DScriptSetGameObjectMyOnStateFrameChanged);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateEndFrameReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateEndFrameReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateEndFrameReached(): String', @DScriptGetGameObjectMyOnStateEndFrameReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateEndFrameReached(const state: String)', @DScriptSetGameObjectMyOnStateEndFrameReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateStartFrameReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateStartFrameReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateStartFrameReached(): String', @DScriptGetGameObjectMyOnStateStartFrameReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateStartFrameReached(const state: String)', @DScriptSetGameObjectMyOnStateStartFrameReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStatePointChangedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStatePointChangedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStatePointChanged(): String', @DScriptGetGameObjectMyOnStatePointChanged);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStatePointChanged(const state: String)', @DScriptSetGameObjectMyOnStatePointChanged);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateEndPointReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateEndPointReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateEndPointReached(): String', @DScriptGetGameObjectMyOnStateEndPointReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateEndPointReached(const state: String)', @DScriptSetGameObjectMyOnStateEndPointReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateStartPointReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateStartPointReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateStartPointReached(): String', @DScriptGetGameObjectMyOnStateStartPointReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateStartPointReached(const state: String)', @DScriptSetGameObjectMyOnStateStartPointReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyFly(fly: Boolean)', @DScriptSetGameObjectMyFly);
  ScriptUnit.CreateFunction('procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean)', @DScriptSetGameObjectFlyByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @DScriptSetGameObjectMyArrow);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @DScriptSetGameObjectArrowByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTransformedVirtualDirectionX(): Float', @DScriptGetGameObjectMyTransformedVirtualDirectionX);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTransformedVirtualDirectionY(): Float', @DScriptGetGameObjectMyTransformedVirtualDirectionY);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTransformedVirtualDirectionZ(): Float', @DScriptGetGameObjectMyTransformedVirtualDirectionZ);
  ScriptUnit.CreateFunction(' function GetGameObjectMyInterval(): Integer', @DScriptGetGameObjectMyInterval);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyInterval(interval: Integer)', @DScriptSetGameObjectMyInterval);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String', @DScriptGetGameObjectAnimationCyclesModeByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String)', @DScriptSetGameObjectAnimationCyclesModeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyAnimationCyclesMode(): String', @DScriptGetGameObjectMyAnimationCyclesMode);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String)', @DScriptSetGameObjectMyAnimationCyclesMode);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateEndCyclesReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateEndCyclesReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateEndCyclesReached(): String', @DScriptGetGameObjectMyOnStateEndCyclesReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateEndCyclesReached(const state: String)', @DScriptSetGameObjectMyOnStateEndCyclesReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateStartCyclesReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateStartCyclesReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateStartCyclesReached(): String', @DScriptGetGameObjectMyOnStateStartCyclesReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateStartCyclesReached(const state: String)', @DScriptSetGameObjectMyOnStateStartCyclesReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateDistanceToPointByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float)', @DScriptSetGameObjectOnStateDistanceToPointByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateDistanceToPoint(): String', @DScriptGetGameObjectMyOnStateDistanceToPoint);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)', @DScriptSetGameObjectMyOnStateDistanceToPoint);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @DScriptSetGameObjectMyArrowTargetCoords);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @DScriptSetGameObjectArrowTargetCoordsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @DScriptSetGameObjectMyArrowTargetCoordsAngle);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @DScriptSetGameObjectArrowTargetCoordsAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float)', @DScriptSetGameObjectArrowTargetCoordsAngleExByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateDirectionReached(const state: String)', @DScriptSetGameObjectMyOnStateDirectionReached);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateDirectionReached(): String', @DScriptGetGameObjectMyOnStateDirectionReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateDirectionReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateDirectionReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateArrowTargetReached(const state: String)', @DScriptSetGameObjectMyOnStateArrowTargetReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateArrowTargetReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateArrowTargetReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateArrowTargetReached(): String', @DScriptGetGameObjectMyOnStateArrowTargetReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float)', @DScriptSetGameObjectMyArrowTargetEpsilonDistance);
  ScriptUnit.CreateFunction(' function GetGameObjectMyArrowTargetEpsilonDistance(): Float', @DScriptGetGameObjectMyArrowTargetEpsilonDistance);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float)', @DScriptSetGameObjectArrowTargetEpsilonDistanceByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTargetObjectPlayerName(): String', @DScriptGetGameObjectMyTargetObjectPlayerName);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTargetObjectCustomName(): String', @DScriptGetGameObjectMyTargetObjectCustomName);
  ScriptUnit.CreateFunction('procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String)', @DScriptGameObjectExecuteStateByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectDelayExecuteStateNameByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectClearVariablesByHandle(gohandle: Integer)', @DScriptGameObjectClearVariablesByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float)', @DScriptGameObjectDelayExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float)', @DScriptGameObjectMyDelayExecuteState);
  ScriptUnit.CreateFunction('procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer)', @DScriptGameObjectCancelDelayExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyCancelDelayExecuteState', @DScriptGameObjectMyCancelDelayExecuteState);
  ScriptUnit.CreateFunction('procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String)', @DScriptSetGameObjectValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String', @DScriptGetGameObjectValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectPlayableObjectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean)', @DScriptSetGameObjectPlayableObjectByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPlayableObject(): Boolean', @DScriptGetGameObjectMyPlayableObject);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyPlayableObject(playableobject: Boolean)', @DScriptSetGameObjectMyPlayableObject);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateObservationTargetReached(const state: String)', @DScriptSetGameObjectMyOnStateObservationTargetReached);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateObservationTargetReached(): String', @DScriptGetGameObjectMyOnStateObservationTargetReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateObservationTargetReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateObservationTargetReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyGroupName(): String', @DScriptGetGameObjectMyGroupName);
  ScriptUnit.CreateFunction(' function GetGameObjectGroupNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectGroupNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean)', @DScriptSetGameObjectPickedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyPicked(picked: Boolean)', @DScriptSetGameObjectMyPicked);
  ScriptUnit.CreateFunction(' function GetGameObjectPickedByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectPickedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPicked(): Boolean', @DScriptGetGameObjectMyPicked);
  ScriptUnit.CreateFunction('procedure GameObjectMyExecuteState(const state: String)', @DScriptGameObjectMyExecuteState);
  ScriptUnit.CreateFunction(' function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float', @DScriptGetGameObjectMyDistanceTo);
  ScriptUnit.CreateFunction(' function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @DScriptGetGameObjectDistanceToByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String)', @DScriptGameObjectPFXCreateByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @DScriptGameObjectPFXInitialVelocityByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float)', @DScriptGameObjectPFXVelocityDispersionByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @DScriptGameObjectPFXInitialPositionByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float)', @DScriptGameObjectPFXPositionDispersionByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @DScriptGameObjectPFXPositionDispersionRangeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float)', @DScriptGameObjectPFXParticleIntervalByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String)', @DScriptGameObjectPFXVelocityModeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String)', @DScriptGameObjectPFXDispersionModeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean)', @DScriptGameObjectPFXEnabledByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXClearByHandle(gohandle: Integer)', @DScriptGameObjectPFXClearByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String)', @DScriptGameObjectPFXDeleteByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXCreate(const managername: String; const key: String)', @DScriptMyGameObjectPFXCreate);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @DScriptMyGameObjectPFXInitialVelocity);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float)', @DScriptMyGameObjectPFXVelocityDispersion);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @DScriptMyGameObjectPFXInitialPosition);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float)', @DScriptMyGameObjectPFXPositionDispersion);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @DScriptMyGameObjectPFXPositionDispersionRange);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float)', @DScriptMyGameObjectPFXParticleInterval);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String)', @DScriptMyGameObjectPFXVelocityMode);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String; const dispersionmode: String)', @DScriptMyGameObjectPFXDispersionMode);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean)', @DScriptMyGameObjectPFXEnabled);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXClear()', @DScriptMyGameObjectPFXClear);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXDelete(const managername: String; const key: String)', @DScriptMyGameObjectPFXDelete);
  ScriptUnit.CreateFunction(' function GetGameObjectMyGrHandle(): Integer', @DScriptGetGameObjectMyGrHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFBAnimationCycleName(): String', @DScriptGetGameObjectMyFBAnimationCycleName);
  ScriptUnit.CreateFunction(' function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectFBAnimationCycleNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyLODActorName(const lodactorname: String)', @DScriptSetGameObjectMyLODActorName);
  ScriptUnit.CreateFunction('procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String)', @DScriptSetGameObjectLODActorNameByHandle);
  ScriptUnit.CreateFunction('procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String)', @DScriptReloadGameObjectLodActorByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCountChild(): Integer', @DScriptGetGameObjectMyCountChild);
  ScriptUnit.CreateFunction(' function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer', @DScriptGetGameObjectAllChildByCustomNameToArrayByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCountChildByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCountChildByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer', @DScriptGetGameObjectGOHandleChildByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer', @DScriptGetGameObjectGOHandleChildByBaseName);
  ScriptUnit.CreateFunction(' function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer', @DScriptGetGameObjectGOHandleChildByCustomName);
  ScriptUnit.CreateFunction(' function GetGameObjectMyLODActorName(): String', @DScriptGetGameObjectMyLODActorName);
  ScriptUnit.CreateFunction(' function GetGameObjectLODActorNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectLODActorNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointCount(): Integer', @DScriptGetGameObjectMyTrackPointCount);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointCountByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTrackPointCurrentPointDirectionXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTrackPointCurrentPointDirectionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTrackPointCurrentPointDirectionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float', @DScriptGetGameObjectTrackPointIndexDirectionXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float', @DScriptGetGameObjectTrackPointIndexDirectionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float', @DScriptGetGameObjectTrackPointIndexDirectionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean', @DScriptGetGameObjectMyLODActorNameExists);
  ScriptUnit.CreateFunction(' function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean', @DScriptGetGameObjectLODActorNameExistsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String', @DScriptGetGameObjectRelativePositionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String', @DScriptGetGameObjectMyRelativePositionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float', @DScriptGetGameObjectRelativeAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectMyRelativeAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer)', @DScriptSetGameObjectIntValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer', @DScriptGetGameObjectIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float)', @DScriptSetGameObjectFloatValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float', @DScriptGetGameObjectFloatValueByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectGrHandleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float)', @DScriptSetGameObjectMyArrowSpeedFactor);
  ScriptUnit.CreateFunction('procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float)', @DScriptSetGameObjectArrowSpeedFactorByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer', @DScriptGetGameObjectRelativeQuarterIntByHandleToPoint);
  ScriptUnit.CreateFunction(' function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float', @DScriptGetGameObjectQuarterDistanceByHandleToPoint);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String', @DScriptGetGameObjectMyRelativeQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer', @DScriptGetGameObjectMyRelativeQuarterIntByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String', @DScriptGetGameObjectRelativeQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer', @DScriptGetGameObjectRelativeQuarterIntByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean', @DScriptGetGameObjectMyEnemyUnit);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateFBEndCyclesReached(): String', @DScriptGetGameObjectMyOnStateFBEndCyclesReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String)', @DScriptSetGameObjectMyOnStateFBEndCyclesReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateFBEndCyclesReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateFBEndCyclesReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float', @DScriptGetGameObjectMySqrDistanceTo);
  ScriptUnit.CreateFunction(' function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @DScriptGetGameObjectSqrDistanceToByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float', @DScriptGetGameObjectMySqrDistanceToByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualDirectionXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualDirectionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualDirectionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualUpXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualUpYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectTransformedVirtualUpZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String', @DScriptGetGameObjectMyRelativeQuarterExtByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer', @DScriptGetGameObjectMyRelativeQuarterIntExtByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String', @DScriptGetGameObjectRelativeQuarterExtByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer', @DScriptGetGameObjectRelativeQuarterIntExtByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCountCollidedObjects(): Integer', @DScriptGetGameObjectMyCountCollidedObjects);
  ScriptUnit.CreateFunction(' function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCountCollidedObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollidedGOHandle(index: Integer): Integer', @DScriptGetGameObjectMyCollidedGOHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer', @DScriptGetGameObjectCollidedGOHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectSTOHandleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer)', @DScriptSetGameObjectSTOHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectSTOTypeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float', @DScriptGetGameObjectSTArrowAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float)', @DScriptSetGameObjectSTArrowAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte', @DScriptGetGameObjectSTArrowAngleLastByteByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte)', @DScriptSetGameObjectSTArrowAngleLastByteByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyOnStateCollectingPointReached(): String', @DScriptGetGameObjectMyOnStateCollectingPointReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyOnStateCollectingPointReached(const state: String)', @DScriptSetGameObjectMyOnStateCollectingPointReached);
  ScriptUnit.CreateFunction(' function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String', @DScriptGetGameObjectOnStateCollectingPointReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectOnStateCollectingPointReachedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float', @DScriptGetGameObjectFromGroupDirectionXByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float', @DScriptGetGameObjectFromGroupDirectionYByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float', @DScriptGetGameObjectFromGroupDirectionZByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFromGroupDirectionX(): Float', @DScriptGetGameObjectMyFromGroupDirectionX);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFromGroupDirectionY(): Float', @DScriptGetGameObjectMyFromGroupDirectionY);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFromGroupDirectionZ(): Float', @DScriptGetGameObjectMyFromGroupDirectionZ);
  ScriptUnit.CreateFunction(' function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean', @DScriptGetGameObjectBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean)', @DScriptSetGameObjectBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String)', @DScriptSetGameObjectValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String', @DScriptGetGameObjectValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer', @DScriptGetGameObjectIntValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer)', @DScriptSetGameObjectIntValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float', @DScriptGetGameObjectFloatValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float)', @DScriptSetGameObjectFloatValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean', @DScriptGetGameObjectBoolValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean)', @DScriptSetGameObjectBoolValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String', @DScriptGetGameObjectKeyNameIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String)', @DScriptSetGameObjectKeyNameIndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyBoolValue(const key: String): Boolean', @DScriptGetGameObjectMyBoolValue);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyBoolValue(const key: String; value: Boolean)', @DScriptSetGameObjectMyBoolValue);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyValueInd(index: Integer; const value: String)', @DScriptSetGameObjectMyValueInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyValueInd(index: Integer): String', @DScriptGetGameObjectMyValueInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIntValueInd(index: Integer): Integer', @DScriptGetGameObjectMyIntValueInd);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer)', @DScriptSetGameObjectMyIntValueInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFloatValueInd(index: Integer): Float', @DScriptGetGameObjectMyFloatValueInd);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float)', @DScriptSetGameObjectMyFloatValueInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyBoolValueInd(index: Integer): Boolean', @DScriptGetGameObjectMyBoolValueInd);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean)', @DScriptSetGameObjectMyBoolValueInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyKeyNameInd(index: Integer): String', @DScriptGetGameObjectMyKeyNameInd);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String)', @DScriptSetGameObjectMyKeyNameInd);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollidedStateName(): String', @DScriptGetGameObjectMyCollidedStateName);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyCollidedStateName(const statename: String)', @DScriptSetGameObjectMyCollidedStateName);
  ScriptUnit.CreateFunction(' function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectCollidedStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String)', @DScriptSetGameObjectCollidedStateNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyUncollidedStateName(): String', @DScriptGetGameObjectMyUncollidedStateName);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyUncollidedStateName(const statename: String)', @DScriptSetGameObjectMyUncollidedStateName);
  ScriptUnit.CreateFunction(' function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectUncollidedStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String)', @DScriptSetGameObjectUncollidedStateNameByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollisionExecAsFunc(): boolean', @DScriptGetGameObjectMyCollisionExecAsFunc);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyCollisionExecAsFunc(val: boolean)', @DScriptSetGameObjectMyCollisionExecAsFunc);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean', @DScriptGetGameObjectCollisionExecAsFuncByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean)', @DScriptSetGameObjectCollisionExecAsFuncByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectVarsCountByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyVarsCount(): Integer', @DScriptGetGameObjectMyVarsCount);
  ScriptUnit.CreateFunction('procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer)', @DScriptSetGameObjectVarsCountByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyVarsCount(count: Integer)', @DScriptSetGameObjectMyVarsCount);
  ScriptUnit.CreateFunction(' function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectPlayerHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStateCollisionObject(): Integer', @DScriptGetGameObjectMyStateCollisionObject);
  ScriptUnit.CreateFunction(' function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectStateCollisionObjectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)', @DScriptSetGameObjectStateCollisionObjectByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollisionRadius(): Float', @DScriptGetGameObjectMyCollisionRadius);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float', @DScriptGetGameObjectCollisionRadiusByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean)', @DScriptSetGameObjectVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible: Boolean)', @DScriptSetGameObjectMyChildVisibleByBaseName);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyVisible(visible: Boolean)', @DScriptSetGameObjectMyVisible);
  ScriptUnit.CreateFunction(' function GetGameObjectMyVisible(): Boolean', @DScriptGetGameObjectMyVisible);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollisionDetection(): Boolean', @DScriptGetGameObjectMyCollisionDetection);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean)', @DScriptSetGameObjectMyCollisionDetection);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectCollisionDetectionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean)', @DScriptSetGameObjectCollisionDetectionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIsObservationRotatingEnd(): Boolean', @DScriptGetGameObjectMyIsObservationRotatingEnd);
  ScriptUnit.CreateFunction(' function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectIsObservationRotatingEndByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIsEndPointIndex(): Boolean', @DScriptGetGameObjectMyIsEndPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectIsEndPointIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectStateMachineEnabledByHandle);
  ScriptUnit.CreateFunction(' function SetGameObjectMyCollisionRadius(r: Float): Float', @DScriptSetGameObjectMyCollisionRadius);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float)', @DScriptSetGameObjectCollisionRadiusByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectMyTrackPointCoordsByIndex);
  ScriptUnit.CreateFunction('procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectTrackPointCoordsByIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyAutoOffset(): Boolean', @DScriptGetGameObjectMyAutoOffset);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyAutoOffset(autooffset: Boolean)', @DScriptSetGameObjectMyAutoOffset);
  ScriptUnit.CreateFunction(' function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectAutoOffsetByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean)', @DScriptSetGameObjectAutoOffsetByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean', @DScriptGetGameObjectMyTrackPointAutoChangeDirection);
  ScriptUnit.CreateFunction(' function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean', @DScriptSetGameObjectMyArrowAutoChangeDir);
  ScriptUnit.CreateFunction(' function GetGameObjectMyFeedBackPlayed(): Boolean', @DScriptGetGameObjectMyFeedBackPlayed);
  ScriptUnit.CreateFunction(' function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectFeedBackPlayedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIsGreenPointIndex(): Boolean', @DScriptGetGameObjectMyIsGreenPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectIsGreenPointIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIsStartPointIndex(): Boolean', @DScriptGetGameObjectMyIsStartPointIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectIsStartPointIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyEnemyInCollisionList(): Boolean', @DScriptGetGameObjectMyEnemyInCollisionList);
  ScriptUnit.CreateFunction(' function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectEnemyInCollisionListByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPositionInWater(): Boolean', @DScriptGetGameObjectMyPositionInWater);
  ScriptUnit.CreateFunction(' function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectPositionInWaterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyDepthUnderWater(): Float', @DScriptGetGameObjectMyDepthUnderWater);
  ScriptUnit.CreateFunction(' function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float', @DScriptGetGameObjectDepthUnderWaterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCollidedMySTOCountByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollidedMySTOCount(): Integer', @DScriptGetGameObjectMyCollidedMySTOCount);
  ScriptUnit.CreateFunction(' function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectCollidedFrontFriendsCountByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyCollidedFrontFriendsCount(): Integer', @DScriptGetGameObjectMyCollidedFrontFriendsCount);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleCollidedExecFr);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleCollidedExecEn);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectMyRuleCollidedExecNl);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleCollidedExecFrByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleCollidedExecEnByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @DScriptSetGameObjectRuleCollidedExecNlByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String)', @DScriptSetGameObjectMyExecuteStateCollidedGameObjects);
  ScriptUnit.CreateFunction('procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: String)', @DScriptSetGameObjectExecuteStateCollidedGameObjectsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer)', @DScriptSetGameObjectLODActorIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyLODActorIndex(index: Integer)', @DScriptSetGameObjectMyLODActorIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float', @DScriptGetGameObjectSelectionSizeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: String; const key: String; disabledifownerinvisible: Boolean)', @DScriptGameObjectPFXDisabledIfOwnerInvisibleByHandle);
  ScriptUnit.CreateFunction(' function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String): Integer', @DScriptGameObjectEffectBehaviourByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: String; const key: String; effectscale: Float)', @DScriptGameObjectPFXEffectScaleByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: String; const key: String; rotationdispersion: Float)', @DScriptGameObjectPFXRotationDispersionByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const key: String; disabledifownerinvisible: Boolean)', @DScriptMyGameObjectPFXDisabledIfOwnerInvisible);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXEffectScale(const managername: String; const key: String; effectscale: Float)', @DScriptMyGameObjectPFXEffectScale);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXRotationDispersion(const managername: String; const key: String; rotationdispersion: Float)', @DScriptMyGameObjectPFXRotationDispersion);
  ScriptUnit.CreateFunction(' function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer): Integer', @DScriptGetGameObjectHandleByCustomName);
  ScriptUnit.CreateFunction(' function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer', @DScriptGetGameObjectHandleByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectIndexByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)', @DScriptMyGameObjectPFXSrcLibCreate);
  ScriptUnit.CreateFunction('procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: String; const key: String)', @DScriptGameObjectPFXSrcLibCreateByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String; const key: String; x: Float; y: Float; z: Float)', @DScriptGameObjectPFXScaleByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXScale(const managername: String; const key: String; x: Float; y: Float; z: Float)', @DScriptMyGameObjectPFXScale);
  ScriptUnit.CreateFunction(' function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String; const key: String): Boolean', @DScriptGameObjectPFXIsCreatedHandle);
  ScriptUnit.CreateFunction(' function MyGameObjectPFXIsCreated(const managername: String; const key: String): Boolean', @DScriptMyGameObjectPFXIsCreated);
  ScriptUnit.CreateFunction('procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectDirectionByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String; lifetime: Float)', @DScriptMyGameObjectPFXSetLifeTime);
  ScriptUnit.CreateFunction('procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: String; const key: String; lifetime: Float)', @DScriptGameObjectPFXSetLifeTimeByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyTileInPosition(): Integer', @DScriptGetGameObjectMyTileInPosition);
  ScriptUnit.CreateFunction(' function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTileInPositionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer)', @DScriptSetGameObjectCollidedTagByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer', @DScriptGetGameObjectCollidedTagByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: String): Integer', @DScriptGetGameObjectAnimationCycleIndexByName);
  ScriptUnit.CreateFunction(' function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): String', @DScriptGetGameObjectAnimationCycleNameByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectUniqueIdByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer', @DScriptGetGameObjectHandleByUniqueId);
  ScriptUnit.CreateFunction('procedure ClearGameObjectsUniqId', @DScriptClearGameObjectsUniqId);
  ScriptUnit.CreateFunction(' function GameObjectMakeUniqId(gohandle: Integer): Integer', @DScriptGameObjectMakeUniqId);
  ScriptUnit.CreateFunction(' function GetGameObjectRaceNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectRaceNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStatesTag(astatestag: Integer)', @DScriptSetGameObjectMyStatesTag);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer)', @DScriptSetGameObjectStatesTagByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStatesTagDirect(statestag: Integer)', @DScriptSetGameObjectMyStatesTagDirect);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer)', @DScriptSetGameObjectStatesTagDirectByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStatesTag: Integer', @DScriptGetGameObjectMyStatesTag);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectStatesTagByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyPrevStatesTag: Integer', @DScriptGetGameObjectMyPrevStatesTag);
  ScriptUnit.CreateFunction(' function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectPrevStatesTagByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyStatesTagForceUpdate: Boolean', @DScriptGetGameObjectMyStatesTagForceUpdate);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectStatesTagForceUpdateByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyStatesTagForceUpdate', @DScriptSetGameObjectMyStatesTagForceUpdate);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer)', @DScriptSetGameObjectStatesTagForceUpdateByHandle);
  ScriptUnit.CreateFunction('procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer)', @DScriptResetGameObjectPrevStatesTagByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectStatesTagUpdateSTOByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectStatesTagUpdateSTOByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectStatesTagUpdateSTPByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectStatesTagUpdateSTPByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectStatesTagUpdateSTAByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectStatesTagUpdateSTAByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectStatesTagUpdateTSByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectStatesTagUpdateTSByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean', @DScriptGetGameObjectStatesTagUpdateRECByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean)', @DScriptSetGameObjectStatesTagUpdateRECByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySetFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectMySetFrameAnimation);
  ScriptUnit.CreateFunction('procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectSetFrameAnimationByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectMySetFBFrameAnimation);
  ScriptUnit.CreateFunction('procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectSetFBFrameAnimationByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectMySwitchToFrameAnimation);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @DScriptGameObjectSwitchToFrameAnimationByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @DScriptGameObjectMySwitchToAnimationCycles);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @DScriptGameObjectSwitchToAnimationCyclesByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @DScriptGameObjectMySwitchToTreeAnimationCycles);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @DScriptGameObjectSwitchToTreeAnimationCyclesByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @DScriptGameObjectMySwitchToFBAnimationCycles);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @DScriptGameObjectSwitchToFBAnimationCyclesByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String)', @DScriptGameObjectMySwitchToAnimationCyclesDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @DScriptGameObjectSwitchToAnimationCyclesDefaultByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String)', @DScriptGameObjectMySwitchToTreeAnimationCyclesDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @DScriptGameObjectSwitchToTreeAnimationCyclesDefaultByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String)', @DScriptGameObjectMySwitchToFBAnimationCyclesDefault);
  ScriptUnit.CreateFunction('procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @DScriptGameObjectSwitchToFBAnimationCyclesDefaultByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectDefaultFrameAnimationCyclesNameByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer)', @DScriptGameObjectDoFastFrmAnimProgressChildrenByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float)', @DScriptGameObjectLocalToAbsoluteByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float)', @DScriptGameObjectAbsoluteToLocalByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: String): String', @DScriptGetGameObjectStringPropertyClassificationValueByKey);
  ScriptUnit.CreateFunction(' function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): String', @DScriptGetGameObjectStringPropertyClassificationValueByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer', @DScriptGetGameObjectStringPropertyClassificationsCount);
  ScriptUnit.CreateFunction(' function GetGameObjectStringPropertyTag(gohandle: Integer): Integer', @DScriptGetGameObjectStringPropertyTag);
  ScriptUnit.CreateFunction(' function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectFrameAnimationSynchronizeOptionByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer)', @DScriptSetGameObjectFrameAnimationSynchronizeOptionByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectActorIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer)', @DScriptSetGameObjectActorIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: string)', @DScriptSetGameObjectTrackPointOnStateExtPointReached);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String', @DScriptGetGameObjectTrackPointOnStateExtPointReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: string)', @DScriptSetGameObjectTrackPointPresetFBAnimationByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointPresetFBAnimationByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: string)', @DScriptSetGameObjectTrackPointOnStatePresetSwitchReached);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String', @DScriptGetGameObjectTrackPointOnStatePresetSwitchReached);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)', @DScriptSetGameObjectTrackPointExtPointEnabled);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean', @DScriptGetGameObjectTrackPointExtPointEnabled);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: string)', @DScriptSetGameObjectTrackPointCurrentPresetByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointCurrentPresetByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: string)', @DScriptSetGameObjectTrackPointNewPresetByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String', @DScriptGetGameObjectTrackPointNewPresetByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer)', @DScriptSetGameObjectTrackPointPresetForceUpdate);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float)', @DScriptSetGameObjectTrackPointExtPoint);
  ScriptUnit.CreateFunction('procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGameObjectTrackPointExtPoint);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Float)', @DScriptGameObjectTrackPointAddFollowPointByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer)', @DScriptGameObjectTrackPointClearFollowPointsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer)', @DScriptSetGameObjectTrackPointFollowTheFlagmanByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: String)', @DScriptSetGameObjectOnStateFollowTargetMoveAway);
  ScriptUnit.CreateFunction(' function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String', @DScriptGetGameObjectInLoadStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String)', @DScriptSetGameObjectInLoadStateNameByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer)', @DScriptGameObjectDoRayCastTerrainByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectMyDoRayCastTerrain', @DScriptGameObjectMyDoRayCastTerrain);
  ScriptUnit.CreateFunction('procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: String)', @DScriptGameObjectMyFriendCollidedObjectsExecState);
  ScriptUnit.CreateFunction('procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: String)', @DScriptGameObjectFriendCollidedObjectsExecStateByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer', @DScriptGetGameObjectRootHandleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode: Boolean)', @DScriptSetGameObjectRayCastNormalizeFrameChangedByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean)', @DScriptSetGameObjectMyRayCastNormalizeFrameChanged);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectRayCastNormalizeFrameChangedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean', @DScriptGetGameObjectMyRayCastNormalizeFrameChanged);
  ScriptUnit.CreateFunction('procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean)', @DScriptGameObjectDoRayCastNormalize);
  ScriptUnit.CreateFunction('procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean)', @DScriptGameObjectMyDoRayCastNormalize);
  ScriptUnit.CreateFunction('procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean)', @DScriptSetGameObjectPCBFullProgressByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectPCBFullProgressByHandle);
  ScriptUnit.CreateFunction(' function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer', @DScriptGameObjectPCBAddPOByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer)', @DScriptGameObjectPCBDeletePOByHandle);
  ScriptUnit.CreateFunction(' function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer', @DScriptGameObjectPCBRemovePOByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPCBClearPOByHandle(gohandle: Integer)', @DScriptGameObjectPCBClearPOByHandle);
  ScriptUnit.CreateFunction(' function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer', @DScriptGameObjectPCBCountPOByHandle);
  ScriptUnit.CreateFunction(' function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer', @DScriptGameObjectPCBIndexOfPOByHandle);
  ScriptUnit.CreateFunction(' function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer', @DScriptGameObjectPCBGetPOByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: String; const key: String; const progressmode: String)', @DScriptGameObjectPFXProgressModeByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const minexpinitspeed: Float)', @DScriptGameObjectPFXMinExpInitSpeedByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const maxexpinitspeed: Float)', @DScriptGameObjectPFXMaxExpInitSpeedByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: String; const key: String; const expnumbparticles: Integer)', @DScriptGameObjectPFXExpNumbParticlesByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: String; const key: String; const sleeptime: Float)', @DScriptGameObjectPFXSleepTimeByHandle);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXProgressMode(const managername: String; const key: String; const progressmode: String)', @DScriptMyGameObjectPFXProgressMode);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key: String; const minexpinitspeed: Float)', @DScriptMyGameObjectPFXMinExpInitSpeed);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key: String; const maxexpinitspeed: Float)', @DScriptMyGameObjectPFXMaxExpInitSpeed);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key: String; const expnumbparticles: Integer)', @DScriptMyGameObjectPFXExpNumbParticles);
  ScriptUnit.CreateFunction('procedure MyGameObjectPFXSleepTime(const managername: String; const key: String; const sleeptime: Float)', @DScriptMyGameObjectPFXSleepTime);
  ScriptUnit.CreateFunction(' function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float', @DScriptGameObjectGetTrackPointMoveDistanceToEndByHandle);
  ScriptUnit.CreateFunction(' function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float', @DScriptGameObjectGetTrackPointMoveDistanceToAlignByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean)', @DScriptSetGameObjectAlignmentToFlagmanByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean', @DScriptGetGameObjectAlignmentToFlagmanByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectChildToParent(const gohandle: Integer)', @DScriptGameObjectChildToParent);
  ScriptUnit.CreateFunction('procedure GameObjectMyChildToParent', @DScriptGameObjectMyChildToParent);
  ScriptUnit.CreateFunction(' function IsGameObjectWithTLF(const gohandle: Integer): Boolean', @DScriptIsGameObjectWithTLF);
  ScriptUnit.CreateFunction('procedure GameObjectTLFToMatrix(const gohandle: Integer)', @DScriptGameObjectTLFToMatrix);
  ScriptUnit.CreateFunction('procedure GameObjectTLFAnimationStop(const gohandle: Integer)', @DScriptGameObjectTLFAnimationStop);
  ScriptUnit.CreateFunction('procedure AssignTrackPointFromParent(const gohandle: Integer)', @DScriptAssignTrackPointFromParent);
  ScriptUnit.CreateFunction('procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children: Boolean)', @DScriptSetGameObjectUniform1f);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean)', @DScriptSetGameObjectMyUniform1f);
  ScriptUnit.CreateFunction('procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float; children: Boolean)', @DScriptSetGameObjectUniform4f);
  ScriptUnit.CreateFunction('procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children: Boolean)', @DScriptSetGameObjectMyUniform4f);
  ScriptUnit.CreateFunction('procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children: Boolean)', @DScriptSetGameObjectUniform1fByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float', @DScriptGetGameObjectUniform1fByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children: Boolean)', @DScriptSetGameObjectUniform3fByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float)', @DScriptGetGameObjectUniform3fByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float; children: Boolean)', @DScriptSetGameObjectUniform4fByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float)', @DScriptGetGameObjectUniform4fByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float', @DScriptGetGameObjectCIAvoidPointMaxAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Float)', @DScriptSetGameObjectCIAvoidPointMaxAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIMassByHandle(const gohandle: Integer): Float', @DScriptGetGameObjectCIMassByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float)', @DScriptSetGameObjectCIMassByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float', @DScriptGetGameObjectCIIntersectRadiusByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Float)', @DScriptSetGameObjectCIIntersectRadiusByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectCIMovableByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)', @DScriptSetGameObjectCIMovableByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectCIBuildExtPointsByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean)', @DScriptSetGameObjectCIBuildExtPointsByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectCIMaxCollideCounterByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer)', @DScriptSetGameObjectCIMaxCollideCounterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer', @DScriptGetGameObjectCIMaxProcessObjectByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer)', @DScriptSetGameObjectCIMaxProcessObjectByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectCollisionInertiaByHandle);
  ScriptUnit.CreateFunction('procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean)', @DScriptSetGameObjectCollisionInertiaByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyMoveRelativeQuarter: Integer', @DScriptGetGameObjectMyMoveRelativeQuarter);
  ScriptUnit.CreateFunction(' function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer', @DScriptGetGameObjectMoveRelativeQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyIsVolumeClipped: Boolean', @DScriptGetGameObjectMyIsVolumeClipped);
  ScriptUnit.CreateFunction(' function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean', @DScriptGetGameObjectIsVolumeClippedByHandle);
  ScriptUnit.CreateFunction('procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer)', @DScriptGameObjectParentToChildAbsolute);
  ScriptUnit.CreateFunction('procedure GameObjectParentToChild(const gohandle, togohandle: Integer)', @DScriptGameObjectParentToChild);
  ScriptUnit.CreateFunction('procedure GameObjectMyParentToChild(const togohandle: Integer)', @DScriptGameObjectMyParentToChild);
  ScriptUnit.CreateFunction(' function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean', @DScriptGetGameObjectValueIndExistedByHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectMyValueIndExisted(const index: Integer): Boolean', @DScriptGetGameObjectMyValueIndExisted);
  Result := RegisterUnit1(ScriptUnit);
end;
{ @end $633498 }

{ @routine $645BA8 DScriptGetGameObjectFrameAnimationNameByHandle }
function DScriptGetGameObjectFrameAnimationNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetFrameAnimationName
  else
    Result := '';
end;
{ @end $645BA8 }

{ @routine $645BDC DScriptGetGameObjectMyFrameAnimationName }
function DScriptGetGameObjectMyFrameAnimationName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetFrameAnimationName
  else
    Result := '';
end;
{ @end $645BDC }

{ @routine $645C10 DScriptGameObjectGetMyActorName }
function DScriptGameObjectGetMyActorName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetActorName
  else
    Result := '';
end;
{ @end $645C10 }

{ @routine $645C44 DScriptGameObjectGetActorNameByHandle }
function DScriptGameObjectGetActorNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetActorName
  else
    Result := '';
end;
{ @end $645C44 }

{ @routine $645C78 DScriptSetGameObjectMyActorName }
procedure DScriptSetGameObjectMyActorName(const actorname: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetActorName(actorname);
end;
{ @end $645C78 }

{ @routine $645CA0 DScriptSetGameObjectActorNameByHandle }
procedure DScriptSetGameObjectActorNameByHandle(gohandle: Integer; const actorname: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetActorName(actorname);
end;
{ @end $645CA0 }

{ @routine $645CC0 DScriptGetGameObjectMyCurrentFrame }
function DScriptGetGameObjectMyCurrentFrame: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and (TagGameObject.FActor <> nil) then
    Result := TagGameObject.FActor.FCurrentFrame
  else
    Result := 0;
end;
{ @end $645CC0 }

{ @routine $645CE4 DScriptGetGameObjectCurrentFrameByHandle }
function DScriptGetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if (GameObject <> nil) and (GameObject.FActor <> nil) then
    Result := GameObject.FActor.FCurrentFrame
  else
    Result := 0;
end;
{ @end $645CE4 }

{ @routine $645D08 DScriptSetGameObjectMyCurrentFrame }
procedure DScriptSetGameObjectMyCurrentFrame(currentframe: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.SetCurrentFrame(currentframe);
    if TagGameObject.GetLODActor.FSpatialData = TagGameObject.FActor then
      TagGameObject.GetLODActor.DirectCurrentFrame := currentframe;
  end;
end;
{ @end $645D08 }

{ @routine $645D70 DScriptSetGameObjectCurrentFrameByHandle }
procedure DScriptSetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.SetCurrentFrame(currentframe);
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.DirectCurrentFrame := currentframe;
  end;
end;
{ @end $645D70 }

{ @routine $645DBC DScriptGetGameObjectMyAnimationMode }
function DScriptGetGameObjectMyAnimationMode: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := ActorAnimationModeToString(TagGameObject.GetAnimationMode)
  else
    Result := ActorAnimationModeToString(aamNone);
end;
{ @end $645DBC }

{ @routine $645DF8 DScriptGetGameObjectAnimationModeByHandle }
function DScriptGetGameObjectAnimationModeByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := ActorAnimationModeToString(GameObject.GetAnimationMode)
  else
    Result := ActorAnimationModeToString(aamNone);
end;
{ @end $645DF8 }

{ @routine $645E34 DScriptSetGameObjectMyAnimationMode }
procedure DScriptSetGameObjectMyAnimationMode(const animationmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetAnimationMode(StringToActorAnimationMode(animationmode));
end;
{ @end $645E34 }

{ @routine $645E64 DScriptSetGameObjectAnimationModeByHandle }
procedure DScriptSetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetAnimationMode(StringToActorAnimationMode(animationmode));
end;
{ @end $645E64 }

{ @routine $645E94 DScriptGetGameObjectAnimationModeIntByHandle }
function DScriptGetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
    Result := Integer(GameObject.GetAnimationMode)
  else
    Result := 0;
end;
{ @end $645E94 }

{ @routine $645EC0 DScriptSetGameObjectAnimationModeIntByHandle }
procedure DScriptSetGameObjectAnimationModeIntByHandle(hnd, mode: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
    GameObject.SetAnimationMode(TActorAnimationMode(mode));
end;
{ @end $645EC0 }

{ @routine $645EE0 DScriptGetGameObjectMyMaterialName }
function DScriptGetGameObjectMyMaterialName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and (TagGameObject.FActor.GetMaterialLibrary <> nil) then
    Result := TagGameObject.GetMaterialName
  else
    Result := '';
end;
{ @end $645EE0 }

{ @routine $645F30 DScriptGetGameObjectMaterialNameByHandle }
function DScriptGetGameObjectMaterialNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FActor.GetMaterialLibrary <> nil) then
    Result := GameObject.GetMaterialName
  else
    Result := '';
end;
{ @end $645F30 }

{ @routine $645F74 DScriptSetGameObjectMyMaterialName }
procedure DScriptSetGameObjectMyMaterialName(const materialname: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  MaterialLibrary: TOSWMaterialLibrary;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    MaterialLibrary := TagGameObject.FActor.GetMaterialLibrary;
    if MaterialLibrary <> nil then
      TagGameObject.SetMaterialName(materialname);
  end;
end;
{ @end $645F74 }

{ @routine $645FB4 DScriptSetGameObjectMaterialNameByHandle }
procedure DScriptSetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    if GameObject.FActor.GetMaterialLibrary <> nil then
      GameObject.SetMaterialName(materialname);
end;
{ @end $645FB4 }

{ @routine $645FEC DScriptGetGameObjectMyAnimationCycleName }
function DScriptGetGameObjectMyAnimationCycleName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.GetAnimationCycleName
  else
    Result := '';
end;
{ @end $645FEC }

{ @routine $646028 DScriptGetGameObjectAnimationCycleNameByHandle }
function DScriptGetGameObjectAnimationCycleNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.GetAnimationCycleName
  else
    Result := '';
end;
{ @end $646028 }

{ @routine $646060 DScriptGetGameObjectMyAnimationControlerEnabled }
function DScriptGetGameObjectMyAnimationControlerEnabled: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.GetEnabled
  else
    Result := False;
end;
{ @end $646060 }

{ @routine $646088 DScriptGetGameObjectAnimationControlerEnabledByHandle }
function DScriptGetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.GetEnabled
  else
    Result := False;
end;
{ @end $646088 }

{ @routine $6460B0 DScriptSetGameObjectMyAnimationControlerEnabled }
procedure DScriptSetGameObjectMyAnimationControlerEnabled(enabled: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetEnabled(enabled);
end;
{ @end $6460B0 }

{ @routine $6460E0 DScriptSetGameObjectAnimationControlerEnabledByHandle }
procedure DScriptSetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetEnabled(enabled);
end;
{ @end $6460E0 }

{ @routine $646108 DScriptGetGameObjectMyPlayerName }
function DScriptGetGameObjectMyPlayerName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetPlayerName
  else
    Result := '';
end;
{ @end $646108 }

{ @routine $64613C DScriptGetGameObjectMyCustomName }
function DScriptGetGameObjectMyCustomName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCustomName
  else
    Result := '';
end;
{ @end $64613C }

{ @routine $646170 DScriptGetGameObjectMyHandle }
function DScriptGetGameObjectMyHandle: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := GameObjectObjToScriptHandleCached(TagGameObject)
  else
    Result := 0;
end;
{ @end $646170 }

{ @routine $64618C DScriptGetGameObjectMyStateMachineActive }
function DScriptGetGameObjectMyStateMachineActive: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and (TagGameObject.FObjectData <> nil) and
     (TagGameObject.FObjectData.FStateMachine <> nil) then
    Result := TagGameObject.FObjectData.FStateMachine.FActive
  else
    Result := False;
end;
{ @end $64618C }

{ @routine $6461B0 DScriptGetGameObjectStateMachineActiveByHandle }
function DScriptGetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData <> nil) and
     (GameObject.FObjectData.FStateMachine <> nil) then
    Result := GameObject.FObjectData.FStateMachine.FActive
  else
    Result := False;
end;
{ @end $6461B0 }

{ @routine $6461D4 DScriptSetGameObjectMyStateMachineActive }
procedure DScriptSetGameObjectMyStateMachineActive(active: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetStateMachineActive(active);
end;
{ @end $6461D4 }

{ @routine $6461FC DScriptSetGameObjectStateMachineActiveByHandle }
procedure DScriptSetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetStateMachineActive(active);
end;
{ @end $6461FC }

{ @routine $64621C DScriptGetGameObjectMyTrackPointMovementMode }
function DScriptGetGameObjectMyTrackPointMovementMode: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := MovementModeToString(TagGameObject.FMoveData.GetMovementMode)
  else
    Result := MovementModeToString(mmNone);
end;
{ @end $64621C }

{ @routine $646260 DScriptGetGameObjectTrackPointMovementModeByHandle }
function DScriptGetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then Result := MovementModeToString(GameObject.FMoveData.GetMovementMode)
  else Result := MovementModeToString(mmNone);
end;
{ @end $646260 }

{ @routine $6462A0 DScriptGetGameObjectMyTrackPointMovementModeInt }
function DScriptGetGameObjectMyTrackPointMovementModeInt: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := Integer(TagGameObject.FMoveData.GetMovementMode)
  else
    Result := 0;
end;
{ @end $6462A0 }

{ @routine $6462CC DScriptGetGameObjectTrackPointMovementModeIntByHandle }
function DScriptGetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then Result := Integer(GameObject.FMoveData.GetMovementMode)
  else Result := 0;
end;
{ @end $6462CC }

{ @routine $6462FC DScriptSetGameObjectMyTrackPointMovementMode }
procedure DScriptSetGameObjectMyTrackPointMovementMode(const movementmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetMovementMode(StringToMovementMode(movementmode));
end;
{ @end $6462FC }

{ @routine $646330 DScriptSetGameObjectTrackPointMovementModeByHandle }
procedure DScriptSetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetMovementMode(StringToMovementMode(movementmode));
end;
{ @end $646330 }

{ @routine $646364 DScriptGetGameObjectMyTrackPointCurrentPointIndex }
function DScriptGetGameObjectMyTrackPointCurrentPointIndex: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FCurrentIndex
  else
    Result := 0;
end;
{ @end $646364 }

{ @routine $64638C DScriptGetGameObjectTrackPointCurrentPointIndexByHandle }
function DScriptGetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FCurrentIndex
  else
    Result := 0;
end;
{ @end $64638C }

{ @routine $6463B4 DScriptSetGameObjectMyTrackPointCurrentPointIndex }
procedure DScriptSetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetCurrentPointIndex(currentpointindex);
end;
{ @end $6463B4 }

{ @routine $6463E4 DScriptSetGameObjectTrackPointCurrentPointIndexByHandle }
procedure DScriptSetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetCurrentPointIndex(currentpointindex);
end;
{ @end $6463E4 }

{ @routine $64640C DScriptGetGameObjectMyTrackPointAnimationNameMove }
function DScriptGetGameObjectMyTrackPointAnimationNameMove: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FMoveAnimation
  else
    Result := '';
end;
{ @end $64640C }

{ @routine $64644C DScriptGetGameObjectTrackPointAnimationNameMoveByHandle }
function DScriptGetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FMoveAnimation
  else
    Result := '';
end;
{ @end $64644C }

{ @routine $646488 DScriptSetGameObjectMyTrackPointAnimationNames }
procedure DScriptSetGameObjectMyTrackPointAnimationNames(const animationnamemove: AnsiString; const animationnamestand: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FMoveData.FMoveAnimation := animationnamemove;
    TagGameObject.FMoveData.FStopAnimation := animationnamestand;
  end;
end;
{ @end $646488 }

{ @routine $6464D4 DScriptSetGameObjectTrackPointAnimationNamesByHandle }
procedure DScriptSetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: AnsiString; const animationnamestand: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FMoveData.FMoveAnimation := animationnamemove;
    GameObject.FMoveData.FStopAnimation := animationnamestand;
  end;
end;
{ @end $6464D4 }

{ @routine $646514 DScriptGetGameObjectMyTrackPointAnimationNameStand }
function DScriptGetGameObjectMyTrackPointAnimationNameStand: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FStopAnimation
  else
    Result := '';
end;
{ @end $646514 }

{ @routine $646554 DScriptGetGameObjectTrackPointAnimationNameStandByHandle }
function DScriptGetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FStopAnimation
  else
    Result := '';
end;
{ @end $646554 }

{ @routine $646590 DScriptGetGameObjectMyTrackPointUseAnimationCycles }
function DScriptGetGameObjectMyTrackPointUseAnimationCycles: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := tpsUseTreeCycles in TagGameObject.FMoveData.FTurnMode;
  end
  else Result := False;
end;
{ @end $646590 }

{ @routine $6465BC DScriptGetGameObjectTrackPointUseAnimationCyclesByHandle }
function DScriptGetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then Result := tpsUseTreeCycles in GameObject.FMoveData.FTurnMode
  else Result := False;
end;
{ @end $6465BC }

{ @routine $6465E8 DScriptSetGameObjectMyTrackPointUseAnimationCycles }
procedure DScriptSetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if useanimationcycles then
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode + [tpsUseTreeCycles]
    else
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode - [tpsUseTreeCycles];
  end;
end;
{ @end $6465E8 }

{ @routine $646640 DScriptSetGameObjectTrackPointUseAnimationCyclesByHandle }
procedure DScriptSetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if useanimationcycles then
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode + [tpsUseTreeCycles]
    else
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode - [tpsUseTreeCycles];
  end;
end;
{ @end $646640 }

{ @routine $646690 DScriptGetGameObjectMyTrackPointStartPointIndex }
function DScriptGetGameObjectMyTrackPointStartPointIndex: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.GetStartPointIndex
  else
    Result := 0;
end;
{ @end $646690 }

{ @routine $6466B8 DScriptGetGameObjectTrackPointStartPointIndexByHandle }
function DScriptGetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetStartPointIndex
  else
    Result := 0;
end;
{ @end $6466B8 }

{ @routine $6466E0 DScriptGetGameObjectMyTrackPointEndPointIndex }
function DScriptGetGameObjectMyTrackPointEndPointIndex: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.GetEndPointIndex
  else
    Result := 0;
end;
{ @end $6466E0 }

{ @routine $646708 DScriptGetGameObjectTrackPointEndPointIndexByHandle }
function DScriptGetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetEndPointIndex
  else
    Result := 0;
end;
{ @end $646708 }

{ @routine $646730 DScriptSetGameObjectTrackPointRaycastArrow }
procedure DScriptSetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if araycast then
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode - [tpsArrowNotRaycast]
    else
      GameObject.FMoveData.FTurnMode := GameObject.FMoveData.FTurnMode + [tpsArrowNotRaycast];
  end;
end;
{ @end $646730 }

{ @routine $646780 DScriptGetGameObjectTrackPointRaycastArrow }
function DScriptGetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then Result := not (tpsArrowNotRaycast in GameObject.FMoveData.FTurnMode)
  else Result := True;
end;
{ @end $646780 }

{ @routine $6467AC DScriptGameObjectMyTrackPointClear }
procedure DScriptGameObjectMyTrackPointClear; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if TagGameObject.FGroup <> nil then
      TXGroup(TagGameObject.FGroup).GameObjectCollectingTestChanged(TagGameObject);
    TagGameObject.FMoveData.ClearPoints;
  end;
end;
{ @end $6467AC }

{ @routine $646804 DScriptGameObjectTrackPointClearByHandle }
procedure DScriptGameObjectTrackPointClearByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.ClearPoints;
end;
{ @end $646804 }

{ @routine $646828 DScriptGameObjectMyTrackPointAdd }
procedure DScriptGameObjectMyTrackPointAdd(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FMoveData.AddPoint(AffineVectorMake(x, y, z));
    TagGameObject.FMoveData.GetCurrentTargetPoint;
  end;
end;
{ @end $646828 }

{ @routine $646884 DScriptGameObjectTrackPointAddByHandle }
procedure DScriptGameObjectTrackPointAddByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Obj.FMoveData.AddPoint(AffineVectorMake(x, y, z));
    Obj.FMoveData.GetCurrentTargetPoint;
  end;
end;
{ @end $646884 }

{ @routine $6468D0 DScriptGameObjectMyTrackPointInsert }
procedure DScriptGameObjectMyTrackPointInsert(ind: Integer; x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FMoveData.InsertPoint(ind, AffineVectorMake(x, y, z));
    TagGameObject.FMoveData.GetCurrentTargetPoint;
  end;
end;
{ @end $6468D0 }

{ @routine $646930 DScriptGameObjectTrackPointInsertByHandle }
procedure DScriptGameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Obj.FMoveData.InsertPoint(ind, AffineVectorMake(x, y, z));
    Obj.FMoveData.GetCurrentTargetPoint;
  end;
end;
{ @end $646930 }

{ @routine $646980 DScriptGameObjectTrackPointSetByHandle }
procedure DScriptGameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if (Obj <> nil) and (ind >= 0) and (ind < Obj.FMoveData.GetPointCount) then
  begin
    Obj.FMoveData.GetPointsInfo(ind).Position := AffineVectorMake(x, y, z);
    Obj.FMoveData.GetCurrentTargetPoint;
  end;
end;
{ @end $646980 }

{ @routine $6469F4 DScriptGameObjectTrackPointDeleteByHandle }
procedure DScriptGameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.FMoveData.DeletePoint(ind);
      GameObject.FMoveData.GetCurrentTargetPoint;
    end;
end;
{ @end $6469F4 }

{ @routine $646A2C DScriptGetGameObjectMyPositionX }
function DScriptGetGameObjectMyPositionX: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FPosition.FCoords[0]
  else
    Result := 0;
end;
{ @end $646A2C }

{ @routine $646A5C DScriptGetGameObjectMyPositionY }
function DScriptGetGameObjectMyPositionY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FPosition.FCoords[1]
  else
    Result := 0;
end;
{ @end $646A5C }

{ @routine $646A8C DScriptGetGameObjectMyPositionZ }
function DScriptGetGameObjectMyPositionZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FPosition.FCoords[2]
  else
    Result := 0;
end;
{ @end $646A8C }

{ @routine $646ABC DScriptGetGameObjectPositionYByHandle }
function DScriptGetGameObjectPositionYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FPosition.FCoords[1]
  else
    Result := 0;
end;
{ @end $646ABC }

{ @routine $646AEC DScriptGetGameObjectPositionZByHandle }
function DScriptGetGameObjectPositionZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FPosition.FCoords[2]
  else
    Result := 0;
end;
{ @end $646AEC }

{ @routine $646B1C DScriptGetGameObjectBoundingSphereByHandle }
function DScriptGetGameObjectBoundingSphereByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.BoundingSphereRadius
  else
    Result := 0;
end;
{ @end $646B1C }

{ @routine $646B4C DScriptGetGameObjectTLFTransformedPositionZByHandle }
procedure DScriptGetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Position: TVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if GameObject.FActor.FMasterObject.FActorType = aarTransform then
    begin
      Position := GameObject.FActor.FMasterObject.GetTransformationFrameListPosition(GameObject.FActor.FCurrentFrame);
      Position := VectorTransform(Position, GameObject.AbsoluteMatrix);
    end
    else Position := GameObject.GetAbsolutePosition;
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $646B4C }

{ @routine $646C04 DScriptGetGameObjectTLFTransformedPositionLocalByHandle }
procedure DScriptGetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Position: TVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if GameObject.FActor.FMasterObject.FActorType = aarTransform then
    begin
      Position := GameObject.FActor.FMasterObject.GetTransformationFrameListPosition(GameObject.FActor.FCurrentFrame);
      Position := VectorTransform(Position, GameObject.GetMatrix);
    end
    else Position := GameObject.FPosition.FCoords;
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $646C04 }

{ @routine $646CC4 DScriptGetGameObjectTLFPositionByHandle }
procedure DScriptGetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Position: TVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if GameObject.FActor.FMasterObject.FActorType = aarTransform then
    begin
      Position := GameObject.FActor.FMasterObject.GetTransformationFrameListPosition(GameObject.FActor.FCurrentFrame);
    end
    else Position := GameObject.FPosition.FCoords;
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $646CC4 }

{ @routine $646D5C DScriptGetGameObjectVectorTransformByHandle }
procedure DScriptGetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Position: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    SetVector(Position, x, y, z);
    Position := VectorTransform(Position, GameObject.GetMatrix);
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end;
end;
{ @end $646D5C }

{ @routine $646DD4 DScriptGetGameObjectAbsoluteVectorTransformByHandle }
procedure DScriptGetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Position: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    SetVector(Position, x, y, z);
    Position := VectorTransform(Position, GameObject.AbsoluteMatrix);
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end;
end;
{ @end $646DD4 }

{ @routine $646E4C DScriptSetGameObjectMyPosition }
procedure DScriptSetGameObjectMyPosition(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FPosition.FCoords[0] := x;
    TagGameObject.FPosition.FCoords[1] := y;
    TagGameObject.FPosition.FCoords[2] := z;
    TagGameObject.TransformationChanged;
    TagGameObject.RebuildMatrix;
    TagGameObject.CoordinateChanged(TagGameObject.FPosition);
  end;
end;
{ @end $646E4C }

{ @routine $646EDC DScriptSetGameObjectPositionByHandle }
procedure DScriptSetGameObjectPositionByHandle(gohandle: Integer; AX: Single; AY: Single; AZ: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FPosition.DirectX := AX;
    GameObject.FPosition.DirectY := AY;
    GameObject.FPosition.DirectZ := AZ;
    GameObject.TransformationChanged;
    GameObject.RebuildMatrix;
    TOSWBaseSceneObject(GameObject).CoordinateChanged(GameObject.FPosition);
  end;
end;
{ @end $646EDC }

{ @routine $646F2C DScriptGameObjectMyVirtualMove }
procedure DScriptGameObjectMyVirtualMove(distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.VirtualMove(distance);
end;
{ @end $646F2C }

{ @routine $646F54 DScriptGameObjectVirtualMoveByHandle }
procedure DScriptGameObjectVirtualMoveByHandle(gohandle: Integer; distance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.VirtualMove(distance);
end;
{ @end $646F54 }

{ @routine $646F74 DScriptGameObjectVirtualTurnByHandle }
procedure DScriptGameObjectVirtualTurnByHandle(gohandle: Integer; angle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.VirtualTurn(angle);
end;
{ @end $646F74 }

{ @routine $646F94 DScriptGameObjectMyVirtualTurn }
procedure DScriptGameObjectMyVirtualTurn(angle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.VirtualTurn(angle);
end;
{ @end $646F94 }

{ @routine $646FBC DScriptGameObjectMyLift }
procedure DScriptGameObjectMyLift(distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Lift(distance);
end;
{ @end $646FBC }

{ @routine $646FE4 DScriptGameObjectLiftByHandle }
procedure DScriptGameObjectLiftByHandle(gohandle: Integer; distance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Lift(distance);
end;
{ @end $646FE4 }

{ @routine $647004 DScriptGameObjectMyMove }
procedure DScriptGameObjectMyMove(distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Move(distance);
end;
{ @end $647004 }

{ @routine $64702C DScriptGameObjectMoveByHandle }
procedure DScriptGameObjectMoveByHandle(gohandle: Integer; distance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Move(distance);
end;
{ @end $64702C }

{ @routine $64704C DScriptGameObjectMyTranslate }
procedure DScriptGameObjectMyTranslate(tx: Single; ty: Single; tz: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Translate(tx, ty, tz);
end;
{ @end $64704C }

{ @routine $64707C DScriptGameObjectTranslateByHandle }
procedure DScriptGameObjectTranslateByHandle(gohandle: Integer; tx: Single; ty: Single; tz: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Translate(tx, ty, tz);
end;
{ @end $64707C }

{ @routine $6470A4 DScriptGameObjectMyMoveAround }
procedure DScriptGameObjectMyMoveAround(pitchdelta: Single; turndelta: Single; anx: Single; any: Single; anz: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.MoveObjectAroundPosition(VectorMake(anx, any, anz, 0), pitchdelta, turndelta);
  end;
end;
{ @end $6470A4 }

{ @routine $6470EC DScriptGameObjectMoveAroundByHandle }
procedure DScriptGameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Single; turndelta: Single; anx: Single; any: Single; anz: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.MoveObjectAroundPosition(VectorMake(anx, any, anz, 0), pitchdelta, turndelta);
  end;
end;
{ @end $6470EC }

{ @routine $647130 DScriptGameObjectMyPitch }
procedure DScriptGameObjectMyPitch(angle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Pitch(angle);
end;
{ @end $647130 }

{ @routine $647158 DScriptGameObjectPitchByHandle }
procedure DScriptGameObjectPitchByHandle(gohandle: Integer; angle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Pitch(angle);
end;
{ @end $647158 }

{ @routine $647178 DScriptGameObjectMyRoll }
procedure DScriptGameObjectMyRoll(angle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Roll(angle);
end;
{ @end $647178 }

{ @routine $6471A0 DScriptGameObjectRollByHandle }
procedure DScriptGameObjectRollByHandle(gohandle: Integer; angle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Roll(angle);
end;
{ @end $6471A0 }

{ @routine $6471C0 DScriptGameObjectMyTurn }
procedure DScriptGameObjectMyTurn(angle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Turn(angle);
end;
{ @end $6471C0 }

{ @routine $6471E8 DScriptGameObjectTurnByHandle }
procedure DScriptGameObjectTurnByHandle(gohandle: Integer; angle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Turn(angle);
end;
{ @end $6471E8 }

{ @routine $647208 DScriptGameObjectMyResetRotations }
procedure DScriptGameObjectMyResetRotations; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.ResetRotations;
end;
{ @end $647208 }

{ @routine $647228 DScriptGameObjectResetRotationsByHandle }
procedure DScriptGameObjectResetRotationsByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.ResetRotations;
end;
{ @end $647228 }

{ @routine $647248 DScriptGameObjectMyResetAndPitchTurnRoll }
procedure DScriptGameObjectMyResetAndPitchTurnRoll(degx: Single; degy: Single; degz: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.ResetAndPitchTurnRoll(degx, degy, degz);
end;
{ @end $647248 }

{ @routine $647278 DScriptGameObjectResetAndPitchTurnRollByHandle }
procedure DScriptGameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Single; degy: Single; degz: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.ResetAndPitchTurnRoll(degx, degy, degz);
end;
{ @end $647278 }

{ @routine $6472A0 DScriptGameObjectMyRotateAbsolute }
procedure DScriptGameObjectMyRotateAbsolute(rx: Single; ry: Single; rz: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.RotateAbsolute(rx, ry, rz);
end;
{ @end $6472A0 }

{ @routine $6472D0 DScriptGameObjectRotateAbsoluteByHandle }
procedure DScriptGameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Single; ry: Single; rz: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.RotateAbsolute(rx, ry, rz);
end;
{ @end $6472D0 }

{ @routine $6472F8 DScriptGameObjectMySlide }
procedure DScriptGameObjectMySlide(distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.Slide(distance);
end;
{ @end $6472F8 }

{ @routine $647320 DScriptGameObjectSlideByHandle }
procedure DScriptGameObjectSlideByHandle(gohandle: Integer; distance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.Slide(distance);
end;
{ @end $647320 }

{ @routine $647340 DScriptGameObjectMyPointTo }
procedure DScriptGameObjectMyPointTo(px: Single; py: Single; pz: Single; upx: Single; upy: Single; upz: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.PointTo(VectorMake(px, py, pz, 0), VectorMake(upx, upy, upz, 0));
  end;
end;
{ @end $647340 }

{ @routine $64739C DScriptGameObjectPointToByHandle }
procedure DScriptGameObjectPointToByHandle(gohandle: Integer; px: Single; py: Single; pz: Single; upx: Single; upy: Single; upz: Single); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.PointTo(VectorMake(px, py, pz, 0), VectorMake(upx, upy, upz, 0));
  end;
end;
{ @end $64739C }

{ @routine $6473F4 DScriptGetGameObjectMyPitchAngle }
function DScriptGetGameObjectMyPitchAngle: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetPitchAngle
  else
    Result := 0;
end;
{ @end $6473F4 }

{ @routine $647424 DScriptGetGameObjectPitchAngleByHandle }
function DScriptGetGameObjectPitchAngleByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetPitchAngle
  else
    Result := 0;
end;
{ @end $647424 }

{ @routine $647454 DScriptSetGameObjectMyPitchAngle }
procedure DScriptSetGameObjectMyPitchAngle(pitchangle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetPitchAngle(pitchangle);
end;
{ @end $647454 }

{ @routine $64747C DScriptSetGameObjectPitchAngleByHandle }
procedure DScriptSetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetPitchAngle(pitchangle);
end;
{ @end $64747C }

{ @routine $64749C DScriptGetGameObjectMyRollAngle }
function DScriptGetGameObjectMyRollAngle: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetRollAngle
  else
    Result := 0;
end;
{ @end $64749C }

{ @routine $6474CC DScriptGetGameObjectRollAngleByHandle }
function DScriptGetGameObjectRollAngleByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetRollAngle
  else
    Result := 0;
end;
{ @end $6474CC }

{ @routine $6474FC DScriptSetGameObjectMyRollAngle }
procedure DScriptSetGameObjectMyRollAngle(rollangle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetRollAngle(rollangle);
end;
{ @end $6474FC }

{ @routine $647524 DScriptSetGameObjectRollAngleByHandle }
procedure DScriptSetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetRollAngle(rollangle);
end;
{ @end $647524 }

{ @routine $647544 DScriptGetGameObjectMyTurnAngle }
function DScriptGetGameObjectMyTurnAngle: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetTurnAngle
  else
    Result := 0;
end;
{ @end $647544 }

{ @routine $647574 DScriptGetGameObjectTurnAngleByHandle }
function DScriptGetGameObjectTurnAngleByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetTurnAngle
  else
    Result := 0;
end;
{ @end $647574 }

{ @routine $6475A4 DScriptSetGameObjectMyTurnAngle }
procedure DScriptSetGameObjectMyTurnAngle(turnangle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetTurnAngle(turnangle);
end;
{ @end $6475A4 }

{ @routine $6475CC DScriptSetGameObjectTurnAngleByHandle }
procedure DScriptSetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetTurnAngle(turnangle);
end;
{ @end $6475CC }

{ @routine $6475EC DScriptGetGameObjectMyScaleX }
function DScriptGetGameObjectMyScaleX: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FScale.FCoords[0]
  else
    Result := 1;
end;
{ @end $6475EC }

{ @routine $64761C DScriptGetGameObjectScaleXByHandle }
function DScriptGetGameObjectScaleXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FScale.FCoords[0]
  else
    Result := 1;
end;
{ @end $64761C }

{ @routine $64764C DScriptGetGameObjectMyScaleY }
function DScriptGetGameObjectMyScaleY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FScale.FCoords[1]
  else
    Result := 1;
end;
{ @end $64764C }

{ @routine $64767C DScriptGetGameObjectScaleYByHandle }
function DScriptGetGameObjectScaleYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FScale.FCoords[1]
  else
    Result := 1.0;
end;
{ @end $64767C }

{ @routine $6476AC DScriptGetGameObjectMyScaleZ }
function DScriptGetGameObjectMyScaleZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FScale.FCoords[2]
  else
    Result := 1;
end;
{ @end $6476AC }

{ @routine $6476DC DScriptGetGameObjectScaleZByHandle }
function DScriptGetGameObjectScaleZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FScale.FCoords[2]
  else
    Result := 1.0;
end;
{ @end $6476DC }

{ @routine $64770C DScriptSetGameObjectMyScale }
procedure DScriptSetGameObjectMyScale(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FScale.SetVector(x, y, z);
end;
{ @end $64770C }

{ @routine $64773C DScriptSetGameObjectScaleByHandle }
procedure DScriptSetGameObjectScaleByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FScale.SetVector(x, y, z);
end;
{ @end $64773C }

{ @routine $647768 DScriptGetGameObjectMyTrackPointMoveStepInterval }
function DScriptGetGameObjectMyTrackPointMoveStepInterval: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FMoveRate
  else
    Result := 0;
end;
{ @end $647768 }

{ @routine $647790 DScriptGetGameObjectTrackPointMoveStepIntervalByHandle }
function DScriptGetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FMoveRate
  else
    Result := 0;
end;
{ @end $647790 }

{ @routine $6477B8 DScriptSetGameObjectTrackPointMoveStepIntervalByHandle }
procedure DScriptSetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FMoveRate := movestepinterval;
end;
{ @end $6477B8 }

{ @routine $6477DC DScriptGetGameObjectPositionXByHandle }
function DScriptGetGameObjectPositionXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FPosition.FCoords[0]
  else
    Result := 0;
end;
{ @end $6477DC }

{ @routine $64780C DScriptSetGameObjectMyTrackPointMoveStepInterval }
procedure DScriptSetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FMoveRate := movestepinterval;
end;
{ @end $64780C }

{ @routine $647838 DScriptGetGameObjectMyTrackPointMoveStep }
function DScriptGetGameObjectMyTrackPointMoveStep: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FSpeed
  else
    Result := 0;
end;
{ @end $647838 }

{ @routine $64786C DScriptGetGameObjectTrackPointMoveStepByHandle }
function DScriptGetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FSpeed
  else
    Result := 0;
end;
{ @end $64786C }

{ @routine $64789C DScriptSetGameObjectMyTrackPointMoveStep }
procedure DScriptSetGameObjectMyTrackPointMoveStep(movestep: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetMoveStep(movestep);
end;
{ @end $64789C }

{ @routine $6478CC DScriptSetGameObjectTrackPointMoveStepByHandle }
procedure DScriptSetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetMoveStep(movestep);
end;
{ @end $6478CC }

{ @routine $6478F4 DScriptGetGameObjectMyTrackPointTurnStepInterval }
function DScriptGetGameObjectMyTrackPointTurnStepInterval: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FTurnRate
  else
    Result := 0;
end;
{ @end $6478F4 }

{ @routine $64791C DScriptGetGameObjectTrackPointTurnStepIntervalByHandle }
function DScriptGetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FTurnRate
  else
    Result := 0;
end;
{ @end $64791C }

{ @routine $647944 DScriptSetGameObjectMyTrackPointTurnStepInterval }
procedure DScriptSetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FTurnRate := turnstepinterval;
end;
{ @end $647944 }

{ @routine $647970 DScriptSetGameObjectTrackPointTurnStepIntervalByHandle }
procedure DScriptSetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTurnRate := turnstepinterval;
end;
{ @end $647970 }

{ @routine $647994 DScriptGetGameObjectMyTrackPointTurnStep }
function DScriptGetGameObjectMyTrackPointTurnStep: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FTurnSpeed
  else
    Result := 0;
end;
{ @end $647994 }

{ @routine $6479C8 DScriptGetGameObjectTrackPointTurnStepByHandle }
function DScriptGetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FTurnSpeed
  else
    Result := 0;
end;
{ @end $6479C8 }

{ @routine $6479F8 DScriptSetGameObjectMyTrackPointTurnStep }
procedure DScriptSetGameObjectMyTrackPointTurnStep(turnstep: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FTurnSpeed := turnstep;
end;
{ @end $6479F8 }

{ @routine $647A24 DScriptSetGameObjectTrackPointTurnStepByHandle }
procedure DScriptSetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTurnSpeed := turnstep;
end;
{ @end $647A24 }

{ @routine $647A48 DScriptSetGameObjectTrackPointFollowAutoMovement }
procedure DScriptSetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowAutoMovement := bauto;
end;
{ @end $647A48 }

{ @routine $647A70 DScriptSetGameObjectTrackPointFollowMinMoveStep }
procedure DScriptSetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowMinMoveStep := min;
end;
{ @end $647A70 }

{ @routine $647A98 DScriptSetGameObjectTrackPointFollowMaxMoveStep }
procedure DScriptSetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowMaxMoveStep := max;
end;
{ @end $647A98 }

{ @routine $647AC0 DScriptSetGameObjectTrackPointFollowMinTurnStep }
procedure DScriptSetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowMinTurnStep := min;
end;
{ @end $647AC0 }

{ @routine $647AE8 DScriptSetGameObjectTrackPointFollowMaxTurnStep }
procedure DScriptSetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowMaxTurnStep := max;
end;
{ @end $647AE8 }

{ @routine $647B10 DScriptSetGameObjectTrackPointFollowMoveMaxRange }
procedure DScriptSetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowMoveMaxRange := range;
end;
{ @end $647B10 }

{ @routine $647B38 DScriptSetGameObjectTrackPointFollowAnimMove }
procedure DScriptSetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowAnimMove := s;
end;
{ @end $647B38 }

{ @routine $647B68 DScriptSetGameObjectTrackPointFollowAnimStand }
procedure DScriptSetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTrackPointFollowAnimStand := s;
end;
{ @end $647B68 }

{ @routine $647B98 DScriptGameObjectTrackPointAddFollowPointByHandle }
procedure DScriptGameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.AddFollowPoint(AffineVectorMake(x, y, z));
end;
{ @end $647B98 }

{ @routine $647BD8 DScriptGameObjectTrackPointClearFollowPointsByHandle }
procedure DScriptGameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.ClearFollowPoint;
end;
{ @end $647BD8 }

{ @routine $647BFC DScriptSetGameObjectTrackPointFollowTheFlagmanByHandle }
procedure DScriptSetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FFormationIndex := aindex;
end;
{ @end $647BFC }

{ @routine $647C24 DScriptGetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle }
function DScriptGetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FFormationIndex
  else
    Result := -1;
end;
{ @end $647C24 }

{ @routine $647C50 DScriptSetGameObjectOnStateFollowTargetMoveAway }
procedure DScriptSetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FOnStateFollowTargetMoveAway := aevent;
end;
{ @end $647C50 }

{ @routine $647C80 DScriptGetGameObjectMyVirtualUpX }
function DScriptGetGameObjectMyVirtualUpX: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FLocalUp[0]
  else
    Result := 0;
end;
{ @end $647C80 }

{ @routine $647CB0 DScriptGetGameObjectMyVirtualUpY }
function DScriptGetGameObjectMyVirtualUpY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FLocalUp[1]
  else
    Result := 0;
end;
{ @end $647CB0 }

{ @routine $647CE0 DScriptGetGameObjectMyVirtualUpZ }
function DScriptGetGameObjectMyVirtualUpZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FLocalUp[2]
  else
    Result := 0;
end;
{ @end $647CE0 }

{ @routine $647D10 DScriptGetGameObjectVirtualUpXByHandle }
function DScriptGetGameObjectVirtualUpXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FLocalUp[0]
  else
    Result := 0;
end;
{ @end $647D10 }

{ @routine $647D40 DScriptGetGameObjectVirtualUpYByHandle }
function DScriptGetGameObjectVirtualUpYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FLocalUp[1]
  else
    Result := 0;
end;
{ @end $647D40 }

{ @routine $647D70 DScriptGetGameObjectVirtualUpZByHandle }
function DScriptGetGameObjectVirtualUpZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FLocalUp[2]
  else
    Result := 0;
end;
{ @end $647D70 }

{ @routine $647DA0 DScriptSetGameObjectMyVirtualUp }
procedure DScriptSetGameObjectMyVirtualUp(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FLocalUp := AffineVectorMake(x, y, z);
  end;
end;
{ @end $647DA0 }

{ @routine $647DF0 DScriptSetGameObjectVirtualUpByHandle }
procedure DScriptSetGameObjectVirtualUpByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then Obj.FLocalUp := AffineVectorMake(x, y, z);
end;
{ @end $647DF0 }

{ @routine $647E40 DScriptGetGameObjectStateTargetPositionXByHandle }
function DScriptGetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FStateTargetPosition[0]
  else
    Result := 0;
end;
{ @end $647E40 }

{ @routine $647E70 DScriptGetGameObjectStateTargetPositionYByHandle }
function DScriptGetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FStateTargetPosition[1]
  else
    Result := 0;
end;
{ @end $647E70 }

{ @routine $647EA0 DScriptGetGameObjectStateTargetPositionZByHandle }
function DScriptGetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FStateTargetPosition[2]
  else
    Result := 0;
end;
{ @end $647EA0 }

{ @routine $647ED0 DScriptGetGameObjectMyStateTargetPositionX }
function DScriptGetGameObjectMyStateTargetPositionX: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FStateTargetPosition[0]
  else
    Result := 0;
end;
{ @end $647ED0 }

{ @routine $647F00 DScriptGetGameObjectMyStateTargetPositionY }
function DScriptGetGameObjectMyStateTargetPositionY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FStateTargetPosition[1]
  else
    Result := 0;
end;
{ @end $647F00 }

{ @routine $647F30 DScriptGetGameObjectMyStateTargetPositionZ }
function DScriptGetGameObjectMyStateTargetPositionZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FStateTargetPosition[2]
  else
    Result := 0;
end;
{ @end $647F30 }

{ @routine $647F60 DScriptSetGameObjectMyStateTargetPosition }
procedure DScriptSetGameObjectMyStateTargetPosition(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetStateTargetPosition(AffineVectorMake(x, y, z));
end;
{ @end $647F60 }

{ @routine $647FA0 DScriptSetGameObjectStateTargetPositionByHandle }
procedure DScriptSetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetStateTargetPosition(AffineVectorMake(x, y, z));
end;
{ @end $647FA0 }

{ @routine $647FDC DScriptGetGameObjectMyStateMachineInterval }
function DScriptGetGameObjectMyStateMachineInterval: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachineInterval
  else
    Result := 0;
end;
{ @end $647FDC }

{ @routine $648000 DScriptGetGameObjectStateMachineIntervalByHandle }
function DScriptGetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachineInterval
  else
    Result := 0;
end;
{ @end $648000 }

{ @routine $648024 DScriptSetGameObjectMyStateMachineInterval }
procedure DScriptSetGameObjectMyStateMachineInterval(interval: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetStateMachineDirectInterval(interval);
end;
{ @end $648024 }

{ @routine $64804C DScriptSetGameObjectStateMachineIntervalByHandle }
procedure DScriptSetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetStateMachineDirectInterval(interval);
end;
{ @end $64804C }

{ @routine $64806C DScriptGetGameObjectMyStateName }
function DScriptGetGameObjectMyStateName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCurrentStateName
  else
    Result := '';
end;
{ @end $64806C }

{ @routine $6480A0 DScriptGetGameObjectStateNameByHandle }
function DScriptGetGameObjectStateNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCurrentStateName
  else
    Result := '';
end;
{ @end $6480A0 }

{ @routine $6480D4 DScriptGameObjectMySwitchToState }
procedure DScriptGameObjectMySwitchToState(const statename: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  State: AnsiString;
begin
  TagGameObject := GetCurrentMyGameObject;
  State := statename;
  if TagGameObject <> nil then TagGameObject.SwitchToState(State);
end;
{ @end $6480D4 }

{ @routine $648134 DScriptGameObjectSwitchToStateByHandle }
procedure DScriptGameObjectSwitchToStateByHandle(gohandle: Integer; const statename: AnsiString); stdcall;
var
  GameObject: TXGameObject;
  State: AnsiString;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  State := statename;
  if GameObject <> nil then GameObject.SwitchToState(State);
end;
{ @end $648134 }

{ @routine $648194 DScriptReloadGameObjectProperties }
procedure DScriptReloadGameObjectProperties(gohandle: Integer; const aracename: AnsiString; const anewbase: AnsiString); stdcall;
var
  Obj: TXGameObject;
  Race: TXRace;
  Collection: TXObjectCollection;
  Item: TXObjectItem;
  UnusedLocal: array[0..15] of Byte;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if aracename = '' then Race := TXRace(Obj.GetRace)
    else Race := DMScript.FProject.Races.GetRaceByName(aracename);
    if Race <> nil then Collection := Race.FObjectCollection
    else Collection := nil;
    if Collection <> nil then Item := Collection.FindObjectItemBaseName(anewbase)
    else Item := nil;
    if Item <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if Obj.GetBehavioursStored then UnregisterGameObjectCollection(Obj.Behaviours);
      if Obj.GetEffectsStored then UnregisterGameObjectCollection(Obj.Effects);
      {$ENDIF}{$ENDIF}
      if Obj.GetBehavioursStored then TOSWCollection(Obj.Behaviours).Clear;
      if Obj.GetEffectsStored then TOSWCollection(Obj.Effects).Clear;
      Obj.SetProperty(Item.GetProperties.FActor);
      Obj.SetProperty(Item.GetProperties.FAutoChildren);
      Obj.SetProperty(Item.GetProperties.FScale);
      Obj.FSaveFlag := True;
      Obj.ResetFrameAnimationBlend;
    end;
  end;
end;
{ @end $648194 }

{ @routine $64826C DScriptReloadGameObjectBaseName }
procedure DScriptReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: AnsiString); stdcall;
var
  Item: TXObjectItem;
  GameObject: TXGameObject;
  Race: TXRace;
  Objects: TXObjectCollection;
  Direction, Up: TAffineVector;
  Times: TProgressTimes;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if aracename = '' then Race := GameObject.GetRace
    else Race := DMScript.FProject.Races.GetRaceByName(aracename);
    if Race <> nil then Objects := Race.FObjectCollection else Objects := nil;
    if Objects <> nil then Item := Objects.FindObjectItemBaseName(anewbase) else Item := nil;
    if Item <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if GameObject.GetBehavioursStored then UnregisterGameObjectCollection(GameObject.Behaviours);
      if GameObject.GetEffectsStored then UnregisterGameObjectCollection(GameObject.Effects);
      {$ENDIF}{$ENDIF}
      if GameObject.GetBehavioursStored then GameObject.Behaviours.Clear;
      if GameObject.GetEffectsStored then GameObject.Effects.Clear;
      GameObject.SetLODActor(Item.GetLODActor);
      Direction := GameObject.FDirection.GetAsAffineVector;
      Up := GameObject.FUp.GetAsAffineVector;
      GameObject.SetRunProperties(Item.GetProperties, GameObject.FPosition.GetAsAffineVector, nil, nil, nil, nil, nil, nil, nil);
      GameObject.ResetFrameAnimationBlend;
      GameObject.FDirection.SetDirectAffine(Direction);
      GameObject.FUp.SetAsAffineVector(Up);
      Times.NewTime := DMScript.FProject.Time;
      Times.DeltaTime := 0.001;
      GameObject.DoProgress(Times);
    end;
  end;
end;
{ @end $64826C }

{ @routine $6483B0 DScriptGetGameObjectBaseNameByIndex }
function DScriptGetGameObjectBaseNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall;
var
  ObjectIndex: Integer;
  Player: TXPlayer;
  GameObject: TXGameObject;
begin
  ObjectIndex := index;
  if DMScript.GetPlayers <> nil then Player := DMScript.GetPlayers.GetPlayerByName(playername)
  else Player := nil;
  if Player <> nil then GameObject := Player.GetGameObject(ObjectIndex)
  else GameObject := nil;
  if GameObject <> nil then Result := GameObject.GetBaseName
  else Result := '';
end;
{ @end $6483B0 }

{ @routine $64840C DScriptGetGameObjectMyBaseName }
function DScriptGetGameObjectMyBaseName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetBaseName
  else
    Result := '';
end;
{ @end $64840C }

{ @routine $648440 DScriptGetGameObjectPlayerNameByHandle }
function DScriptGetGameObjectPlayerNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetPlayerName
  else
    Result := '';
end;
{ @end $648440 }

{ @routine $648474 DScriptGetGameObjectBaseNameByHandle }
function DScriptGetGameObjectBaseNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetBaseName
  else
    Result := '';
end;
{ @end $648474 }

{ @routine $6484A8 DScriptGetGameObjectCustomNameByHandle }
function DScriptGetGameObjectCustomNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCustomName
  else
    Result := '';
end;
{ @end $6484A8 }

{ @routine $6484DC DScriptSetGameObjectCustomNameByHandle }
procedure DScriptSetGameObjectCustomNameByHandle(gohandle: Integer; const sname: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetCustomName(sname);
end;
{ @end $6484DC }

{ @routine $6484FC DScriptGetGameObjectMyIndex }
function DScriptGetGameObjectMyIndex: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetIndex
  else
    Result := 0;
end;
{ @end $6484FC }

{ @routine $648520 DScriptGetGameObjectCustomNameByIndex }
function DScriptGetGameObjectCustomNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall;
var
  ObjectIndex: Integer;
  Player: TXPlayer;
  GameObject: TXGameObject;
begin
  ObjectIndex := index;
  if DMScript.GetPlayers <> nil then Player := DMScript.GetPlayers.GetPlayerByName(playername)
  else Player := nil;
  if Player <> nil then GameObject := Player.GetGameObject(ObjectIndex)
  else GameObject := nil;
  if GameObject <> nil then Result := GameObject.GetCustomName
  else Result := '';
end;
{ @end $648520 }

{ @routine $64857C DScriptGameObjectByIndexSwitchToState }
procedure DScriptGameObjectByIndexSwitchToState(const playername: AnsiString; index: Integer; const statename: AnsiString); stdcall;
var
  GameObject: TXGameObject;
  StateNameCopy: AnsiString;
  ObjectIndex: Integer;
  Player: TXPlayer;
begin
  ObjectIndex := index;
  StateNameCopy := statename;
  if DMScript.GetPlayers <> nil then Player := DMScript.GetPlayers.GetPlayerByName(playername)
  else Player := nil;
  if Player <> nil then GameObject := Player.GetGameObject(ObjectIndex)
  else GameObject := nil;
  if GameObject <> nil then GameObject.SwitchToState(StateNameCopy);
end;
{ @end $64857C }

{ @routine $648600 DScriptSetGameObjectMyPlayerName }
procedure DScriptSetGameObjectMyPlayerName(const newplayername: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetPlayerName(newplayername);
end;
{ @end $648600 }

{ @routine $648628 DScriptSetGameObjectPlayerNameByHandle }
procedure DScriptSetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetPlayerName(newplayername);
end;
{ @end $648628 }

{ @routine $648648 DScriptSetGameObjectMyVirtualDirection }
procedure DScriptSetGameObjectMyVirtualDirection(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetVirtualDirection(AffineVectorMake(x, y, z));
end;
{ @end $648648 }

{ @routine $648688 DScriptSetGameObjectVirtualDirectionByHandle }
procedure DScriptSetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetVirtualDirection(AffineVectorMake(x, y, z));
end;
{ @end $648688 }

{ @routine $6486C4 DScriptGetGameObjectMyEpsilonDistance }
function DScriptGetGameObjectMyEpsilonDistance: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FArrivalRadius
  else
    Result := 1;
end;
{ @end $6486C4 }

{ @routine $6486F8 DScriptGetGameObjectEpsilonDistanceByHandle }
function DScriptGetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FArrivalRadius
  else
    Result := 1;
end;
{ @end $6486F8 }

{ @routine $64872C DScriptSetGameObjectMyEpsilonDistance }
procedure DScriptSetGameObjectMyEpsilonDistance(epsilondistance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FArrivalRadius := epsilondistance;
end;
{ @end $64872C }

{ @routine $648758 DScriptSetGameObjectEpsilonDistanceByHandle }
procedure DScriptSetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FArrivalRadius := epsilondistance;
end;
{ @end $648758 }

{ @routine $64877C DScriptGetGameObjectMyEpsilonAngle }
function DScriptGetGameObjectMyEpsilonAngle: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FDirectionCosine
  else
    Result := 1;
end;
{ @end $64877C }

{ @routine $6487B0 DScriptGetGameObjectEpsilonAngleByHandle }
function DScriptGetGameObjectEpsilonAngleByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FDirectionCosine
  else
    Result := 1;
end;
{ @end $6487B0 }

{ @routine $6487E4 DScriptSetGameObjectMyEpsilonAngle }
procedure DScriptSetGameObjectMyEpsilonAngle(epsilonangle: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FDirectionCosine := epsilonangle;
end;
{ @end $6487E4 }

{ @routine $648810 DScriptSetGameObjectEpsilonAngleByHandle }
procedure DScriptSetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FDirectionCosine := epsilonangle;
end;
{ @end $648810 }

{ @routine $648834 DScriptGameObjectMyCreatePath }
procedure DScriptGameObjectMyCreatePath(startx: Single; starty: Single; startz: Single; endx: Single; endy: Single; endz: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Cell: TCellPoint;
  Position: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TXCollisionInterface(TagGameObject.FCollisionData).Path.World := TXPlayer(TagGameObject.FOwnerPlayer).GetWorld;
    TXCollisionInterface(TXCollisionInterface(TagGameObject.FCollisionData).Path.Collision).SetWorld(TXPlayer(TagGameObject.FOwnerPlayer).GetWorld);
    TXCollisionInterface(TXCollisionInterface(TagGameObject.FCollisionData).Path.Collision).FOwner := TagGameObject;
    SetVector(Position, startx, 0, startz);
    Cell := TXWorld(TXCollisionInterface(TagGameObject.FCollisionData).World).PositionToWorld(Position);
    TXCollisionInterface(TagGameObject.FCollisionData).Path.FStartPoint := TPathPoint(Cell);
    SetVector(Position, endx, 0, endz);
    Cell := TXWorld(TXCollisionInterface(TagGameObject.FCollisionData).World).PositionToWorld(Position);
    TXCollisionInterface(TagGameObject.FCollisionData).Path.FEndPoint := TPathPoint(Cell);
    if TXCollisionInterface(TagGameObject.FCollisionData).Path.GetPath then
      TXCollisionInterface(TagGameObject.FCollisionData).Path.BuildPathTrack;
  end;
end;
{ @end $648834 }

{ @routine $6489A8 DScriptGameObjectMyAddPath }
procedure DScriptGameObjectMyAddPath(endx: Single; endy: Single; endz: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Cell: TCellPoint;
  Position: TAffineVector;
  Count: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TXCollisionInterface(TagGameObject.FCollisionData).Path.World := TXPlayer(TagGameObject.FOwnerPlayer).GetWorld;
    TXCollisionInterface(TXCollisionInterface(TagGameObject.FCollisionData).Path.Collision).SetWorld(TXPlayer(TagGameObject.FOwnerPlayer).GetWorld);
    TXCollisionInterface(TXCollisionInterface(TagGameObject.FCollisionData).Path.Collision).FOwner := TagGameObject;
    Count := TagGameObject.FMoveData.GetPointCount;
    if Count > 0 then Position := TagGameObject.FMoveData.GetPointsInfo(Count - 1).Position
    else Position := TagGameObject.FPosition.GetAsAffineVector;
    Position[1] := 0;
    Cell := TXWorld(TXCollisionInterface(TagGameObject.FCollisionData).World).PositionToWorld(Position);
    TXCollisionInterface(TagGameObject.FCollisionData).Path.FStartPoint := TPathPoint(Cell);
    SetVector(Position, endx, 0, endz);
    Cell := TXWorld(TXCollisionInterface(TagGameObject.FCollisionData).World).PositionToWorld(Position);
    TXCollisionInterface(TagGameObject.FCollisionData).Path.FEndPoint := TPathPoint(Cell);
    if TXCollisionInterface(TagGameObject.FCollisionData).Path.GetPath then
      TXCollisionInterface(TagGameObject.FCollisionData).Path.BuildPathTrack;
  end;
end;
{ @end $6489A8 }

{ @routine $648B6C DScriptSetGameObjectMyOffsetY }
procedure DScriptSetGameObjectMyOffsetY(y: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FObjectData.FOffset.FOffset[1] := y;
end;
{ @end $648B6C }

{ @routine $648B9C DScriptSetGameObjectOffsetYByHandle }
procedure DScriptSetGameObjectOffsetYByHandle(gohandle: Integer; y: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FObjectData.FOffset.FOffset[1] := y;
end;
{ @end $648B9C }

{ @routine $648BC4 DScriptGetGameObjectMyOffsetY }
function DScriptGetGameObjectMyOffsetY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetRayCastOffsetY
  else
    Result := 0;
end;
{ @end $648BC4 }

{ @routine $648BF4 DScriptGetGameObjectOffsetYByHandle }
function DScriptGetGameObjectOffsetYByHandle(const gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetRayCastOffsetY
  else
    Result := 0;
end;
{ @end $648BF4 }

{ @routine $648C24 DScriptSetGameObjectMyTargetObjectByHandle }
procedure DScriptSetGameObjectMyTargetObjectByHandle(gohandle: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := DMScript.GetGameObjectByHandle(gohandle);
    if GameObject <> nil then
      TagGameObject.FMoveData.FTargetObject := GameObject
    else
      TagGameObject.FMoveData.FTargetObject := nil;
  end;
end;
{ @end $648C24 }

{ @routine $648C78 DScriptSetGameObjectTargetObjectByHandle }
procedure DScriptSetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Other: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Other := DMScript.GetGameObjectByHandle(targetgohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTargetObject := Other;
end;
{ @end $648C78 }

{ @routine $648CAC DScriptSetGameObjectMyTargetRotatingMode }
procedure DScriptSetGameObjectMyTargetRotatingMode(const rotatingmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetObservationRotatingMode(StringToObservationRotatingMode(rotatingmode));
end;
{ @end $648CAC }

{ @routine $648CE0 DScriptSetGameObjectTargetRotatingModeByHandle }
procedure DScriptSetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: AnsiString); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    Obj.FMoveData.SetObservationRotatingMode(StringToObservationRotatingMode(rotatingmode));
end;
{ @end $648CE0 }

{ @routine $648D14 DScriptGameObjectMySetupRotatingToDirection }
function DScriptGameObjectMySetupRotatingToDirection(dirx, diry, dirz: Single; const sturnleft: AnsiString; const sturnright: AnsiString; const sidle: AnsiString; fanimangle: Single; animtimeinterval: Integer; fminturnangle: Single; busecycles: Boolean): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Angle: Single;
  Facing: TAffineVector;
  Cycles: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := False;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    Facing[0] := dirx;
    Facing[1] := diry;
    Facing[2] := dirz;
    GameObject.FMoveData.FFacingOrigin := Facing;
    Angle := ArcCos(GameObject.FMoveData.ObservationRotatingEndAngle(trmToTargetDirectionVector)) * c180divPI;
    Result := Angle >= fminturnangle;
    if Result then
    begin
      if GameObject.FMoveData.ObservationRotatingEndLeftSide(trmToTargetDirectionVector) then
        GameObject.FMoveData.FMoveAnimation := sturnleft
      else
        GameObject.FMoveData.FMoveAnimation := sturnright;
      GameObject.FMoveData.FStopAnimation := sidle;
      if busecycles then
        with GameObject.FMoveData do
          FTurnMode := FTurnMode + [tpsUseTreeCycles]
      else
        with GameObject.FMoveData do
          FTurnMode := FTurnMode - [tpsUseTreeCycles];
      if animtimeinterval <= 0 then
        animtimeinterval := 1000;
      if fanimangle <= 0 then
        fanimangle := 45;
      Cycles := OSWGeometry.Ceil((Angle + fanimangle / 2) / fanimangle) - 1;
      if Cycles <= 0 then
        Cycles := 1;
      GameObject.FMoveData.FTurnSpeed := GameObject.FMoveData.FTurnRate * Angle / (animtimeinterval * Cycles);
      GameObject.FMoveData.FTurnAnimationCycles := Cycles;
      GameObject.FMoveData.SetObservationRotatingMode(trmToTargetDirectionVector);
    end;
  end;
end;
{ @end $648D14 }

{ @routine $648EA4 DScriptGameObjectMySetupRotatingToTarget }
function DScriptGameObjectMySetupRotatingToTarget(posx, posy, posz: Single; const sturnleft: AnsiString; const sturnright: AnsiString; const sidle: AnsiString; fanimangle: Single; animtimeinterval: Integer; fminturnangle: Single; busecycles: Boolean): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Angle: Single;
  Facing: TAffineVector;
  Cycles: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := False;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    Facing[0] := posx;
    Facing[1] := posy;
    Facing[2] := posz;
    GameObject.FMoveData.FFacingDirection := Facing;
    Angle := ArcCos(GameObject.FMoveData.ObservationRotatingEndAngle(trmToTargetCoordinates)) * c180divPI;
    Result := Angle >= fminturnangle;
    if Result then
    begin
      if GameObject.FMoveData.ObservationRotatingEndLeftSide(trmToTargetCoordinates) then
        GameObject.FMoveData.FMoveAnimation := sturnleft
      else
        GameObject.FMoveData.FMoveAnimation := sturnright;
      GameObject.FMoveData.FStopAnimation := sidle;
      if busecycles then
        with GameObject.FMoveData do
          FTurnMode := FTurnMode + [tpsUseTreeCycles]
      else
        with GameObject.FMoveData do
          FTurnMode := FTurnMode - [tpsUseTreeCycles];
      if animtimeinterval <= 0 then
        animtimeinterval := 1000;
      if fanimangle <= 0 then
        fanimangle := 45;
      Cycles := OSWGeometry.Ceil((Angle + fanimangle / 2) / fanimangle) - 1;
      if Cycles <= 0 then
        Cycles := 1;
      GameObject.FMoveData.FTurnSpeed := GameObject.FMoveData.FTurnRate * Angle / (animtimeinterval * Cycles);
      GameObject.FMoveData.FTurnAnimationCycles := Cycles;
      GameObject.FMoveData.SetObservationRotatingMode(trmToTargetCoordinates);
    end;
  end;
end;
{ @end $648EA4 }

{ @routine $649034 DScriptGameObjectSetupRotatingToDirectionByHandle }
function DScriptGameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Single; const turnleft, turnright, idle: AnsiString; animangle: Single; animtimeinterval: Integer; minturnangle: Single; usecycles: Boolean): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Angle: Single;
  Facing: TAffineVector;
  Cycles: Integer;
begin
  Result := False;
  GameObject := TXGameObject(DMScript.GetGameObjectByHandle(gohnd));
  if GameObject <> nil then
  begin
    Facing[0] := dirx;
    Facing[1] := diry;
    Facing[2] := dirz;
    GameObject.FMoveData.FFacingOrigin := Facing;
    Angle := ArcCos(GameObject.FMoveData.ObservationRotatingEndAngle(trmToTargetDirectionVector)) * c180divPI;
    Result := Angle >= minturnangle;
    if Result then
    begin
      if GameObject.FMoveData.ObservationRotatingEndLeftSide(trmToTargetDirectionVector) then
        GameObject.FMoveData.FMoveAnimation := turnleft
      else
        GameObject.FMoveData.FMoveAnimation := turnright;
      GameObject.FMoveData.FStopAnimation := idle;
      if usecycles then
        with GameObject.FMoveData do
          FTurnMode := FTurnMode + [tpsUseTreeCycles]
      else
        with GameObject.FMoveData do
          FTurnMode := FTurnMode - [tpsUseTreeCycles];
      if animtimeinterval <= 0 then
        animtimeinterval := 1000;
      if animangle <= 0 then
        animangle := 45;
      Cycles := OSWGeometry.Ceil((Angle + animangle / 2) / animangle) - 1;
      if Cycles <= 0 then
        Cycles := 1;
      GameObject.FMoveData.FTurnSpeed := GameObject.FMoveData.FTurnRate * Angle / (animtimeinterval * Cycles);
      GameObject.FMoveData.FTurnAnimationCycles := Cycles;
      GameObject.FMoveData.SetObservationRotatingMode(trmToTargetDirectionVector);
    end;
  end;
end;
{ @end $649034 }

{ @routine $6491BC DScriptGameObjectSetupRotatingToTargetByHandle }
function DScriptGameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Single; const turnleft, turnright, idle: AnsiString; animangle: Single; animtimeinterval: Integer; minturnangle: Single; usecycles: Boolean): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Angle: Single;
  Facing: TAffineVector;
  Cycles: Integer;
begin
  Result := False;
  GameObject := TXGameObject(DMScript.GetGameObjectByHandle(gohnd));
  if GameObject <> nil then
  begin
    Facing[0] := posx;
    Facing[1] := posy;
    Facing[2] := posz;
    GameObject.FMoveData.FFacingDirection := Facing;
    Angle := ArcCos(GameObject.FMoveData.ObservationRotatingEndAngle(trmToTargetCoordinates)) * c180divPI;
    Result := Angle >= minturnangle;
    if Result then
    begin
      if GameObject.FMoveData.ObservationRotatingEndLeftSide(trmToTargetCoordinates) then
        GameObject.FMoveData.FMoveAnimation := turnleft
      else
        GameObject.FMoveData.FMoveAnimation := turnright;
      GameObject.FMoveData.FStopAnimation := idle;
      if usecycles then
        with GameObject.FMoveData do
          FTurnMode := FTurnMode + [tpsUseTreeCycles]
      else
        with GameObject.FMoveData do
          FTurnMode := FTurnMode - [tpsUseTreeCycles];
      if animtimeinterval <= 0 then
        animtimeinterval := 1000;
      if animangle <= 0 then
        animangle := 45;
      Cycles := OSWGeometry.Ceil((Angle + animangle / 2) / animangle) - 1;
      if Cycles <= 0 then
        Cycles := 1;
      GameObject.FMoveData.FTurnSpeed := GameObject.FMoveData.FTurnRate * Angle / (animtimeinterval * Cycles);
      GameObject.FMoveData.FTurnAnimationCycles := Cycles;
      GameObject.FMoveData.SetObservationRotatingMode(trmToTargetCoordinates);
    end;
  end;
end;
{ @end $6491BC }

{ @routine $649344 DScriptSetGameObjectMyRotatingTargetVector }
procedure DScriptSetGameObjectMyRotatingTargetVector(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Value: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Value[0] := x;
    Value[1] := y;
    Value[2] := z;
    TagGameObject.FMoveData.FFacingOrigin := Value;
  end;
end;
{ @end $649344 }

{ @routine $64939C DScriptSetGameObjectRotatingTargetVectorByHandle }
procedure DScriptSetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Value[0] := x;
    Value[1] := y;
    Value[2] := z;
    Obj.FMoveData.FFacingOrigin := Value;
  end;
end;
{ @end $64939C }

{ @routine $6493EC DScriptGetGameObjectMyRotatingTargetVector }
procedure DScriptGetGameObjectMyRotatingTargetVector(var x: Single; var y: Single; var z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Value: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Value := TagGameObject.FMoveData.GetObservationTargetVector;
    x := Value[0];
    y := Value[1];
    z := Value[2];
  end;
end;
{ @end $6493EC }

{ @routine $649438 DScriptGetGameObjectRotatingTargetVectorByHandle }
procedure DScriptGetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Value := Obj.FMoveData.GetObservationTargetVector;
    x := Value[0];
    y := Value[1];
    z := Value[2];
  end;
end;
{ @end $649438 }

{ @routine $649480 DScriptSetGameObjectMyRotatingTargetCoords }
procedure DScriptSetGameObjectMyRotatingTargetCoords(x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Value: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Value[0] := x;
    Value[1] := y;
    Value[2] := z;
    TagGameObject.FMoveData.FFacingDirection := Value;
  end;
end;
{ @end $649480 }

{ @routine $6494D8 DScriptSetGameObjectRotatingTargetCoordsByHandle }
procedure DScriptSetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Value[0] := x;
    Value[1] := y;
    Value[2] := z;
    Obj.FMoveData.FFacingDirection := Value;
  end;
end;
{ @end $6494D8 }

{ @routine $649528 DScriptGetGameObjectMyRotatingTargetCoords }
procedure DScriptGetGameObjectMyRotatingTargetCoords(var x: Single; var y: Single; var z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Value: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Value := TagGameObject.FMoveData.FFacingDirection;
    x := Value[0];
    y := Value[1];
    z := Value[2];
  end;
end;
{ @end $649528 }

{ @routine $649588 DScriptGetGameObjectRotatingTargetCoordsByHandle }
procedure DScriptGetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Value := Obj.FMoveData.FFacingDirection;
    x := Value[0];
    y := Value[1];
    z := Value[2];
  end;
end;
{ @end $649588 }

{ @routine $6495E0 DScriptGetGameObjectOnStateFrameChangedByHandle }
function DScriptGetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FOnStateFrameChanged
  else
    Result := '';
end;
{ @end $6495E0 }

{ @routine $649618 DScriptSetGameObjectOnStateFrameChangedByHandle }
procedure DScriptSetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetOnStateFrameChanged(state);
end;
{ @end $649618 }

{ @routine $649638 DScriptGetGameObjectMyOnStateFrameChanged }
function DScriptGetGameObjectMyOnStateFrameChanged: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FOnStateFrameChanged
  else
    Result := '';
end;
{ @end $649638 }

{ @routine $649674 DScriptSetGameObjectMyOnStateFrameChanged }
procedure DScriptSetGameObjectMyOnStateFrameChanged(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetOnStateFrameChanged(state);
end;
{ @end $649674 }

{ @routine $64969C DScriptGetGameObjectOnStateEndFrameReachedByHandle }
function DScriptGetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FOnStateEndFrameReached
  else
    Result := '';
end;
{ @end $64969C }

{ @routine $6496D4 DScriptSetGameObjectOnStateEndFrameReachedByHandle }
procedure DScriptSetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetOnStateEndFrameReached(state);
end;
{ @end $6496D4 }

{ @routine $6496F4 DScriptGetGameObjectMyOnStateEndFrameReached }
function DScriptGetGameObjectMyOnStateEndFrameReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FOnStateEndFrameReached
  else
    Result := '';
end;
{ @end $6496F4 }

{ @routine $649730 DScriptSetGameObjectMyOnStateEndFrameReached }
procedure DScriptSetGameObjectMyOnStateEndFrameReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetOnStateEndFrameReached(state);
end;
{ @end $649730 }

{ @routine $649758 DScriptGetGameObjectOnStateStartFrameReachedByHandle }
function DScriptGetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FOnStateStartFrameReached
  else
    Result := '';
end;
{ @end $649758 }

{ @routine $649790 DScriptSetGameObjectOnStateStartFrameReachedByHandle }
procedure DScriptSetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetOnStateStartFrameReached(state);
end;
{ @end $649790 }

{ @routine $6497B0 DScriptGetGameObjectMyOnStateStartFrameReached }
function DScriptGetGameObjectMyOnStateStartFrameReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FOnStateStartFrameReached
  else
    Result := '';
end;
{ @end $6497B0 }

{ @routine $6497EC DScriptSetGameObjectMyOnStateStartFrameReached }
procedure DScriptSetGameObjectMyOnStateStartFrameReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetOnStateStartFrameReached(state);
end;
{ @end $6497EC }

{ @routine $649814 DScriptGetGameObjectOnStatePointChangedByHandle }
function DScriptGetGameObjectOnStatePointChangedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FStartScript
  else
    Result := '';
end;
{ @end $649814 }

{ @routine $649850 DScriptSetGameObjectOnStatePointChangedByHandle }
procedure DScriptSetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FStartScript := state;
end;
{ @end $649850 }

{ @routine $649880 DScriptGetGameObjectMyOnStatePointChanged }
function DScriptGetGameObjectMyOnStatePointChanged: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FStartScript
  else
    Result := '';
end;
{ @end $649880 }

{ @routine $6498C0 DScriptSetGameObjectMyOnStatePointChanged }
procedure DScriptSetGameObjectMyOnStatePointChanged(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FStartScript := state;
end;
{ @end $6498C0 }

{ @routine $6498F0 DScriptGetGameObjectOnStateEndPointReachedByHandle }
function DScriptGetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FStopState
  else
    Result := '';
end;
{ @end $6498F0 }

{ @routine $64992C DScriptSetGameObjectOnStateEndPointReachedByHandle }
procedure DScriptSetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetOnStateEndPointReached(state);
end;
{ @end $64992C }

{ @routine $649954 DScriptGetGameObjectMyOnStateEndPointReached }
function DScriptGetGameObjectMyOnStateEndPointReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FStopState
  else
    Result := '';
end;
{ @end $649954 }

{ @routine $649994 DScriptSetGameObjectMyOnStateEndPointReached }
procedure DScriptSetGameObjectMyOnStateEndPointReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetOnStateEndPointReached(state);
end;
{ @end $649994 }

{ @routine $6499C4 DScriptGetGameObjectOnStateStartPointReachedByHandle }
function DScriptGetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FPointScript
  else
    Result := '';
end;
{ @end $6499C4 }

{ @routine $649A00 DScriptSetGameObjectOnStateStartPointReachedByHandle }
procedure DScriptSetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FPointScript := state;
end;
{ @end $649A00 }

{ @routine $649A30 DScriptGetGameObjectMyOnStateStartPointReached }
function DScriptGetGameObjectMyOnStateStartPointReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FPointScript
  else
    Result := '';
end;
{ @end $649A30 }

{ @routine $649A70 DScriptSetGameObjectMyOnStateStartPointReached }
procedure DScriptSetGameObjectMyOnStateStartPointReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FPointScript := state;
end;
{ @end $649A70 }

{ @routine $649AA0 DScriptSetGameObjectMyFly }
procedure DScriptSetGameObjectMyFly(fly: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetOrCreateTrackPoint.FUseTurnPosition := fly;
end;
{ @end $649AA0 }

{ @routine $649AD0 DScriptSetGameObjectFlyByHandle }
procedure DScriptSetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    Obj.GetOrCreateTrackPoint.FUseTurnPosition := fly;
end;
{ @end $649AD0 }

{ @routine $649AFC DScriptSetGameObjectMyArrow }
procedure DScriptSetGameObjectMyArrow(startpositionx: Single; startpositiony: Single; startpositionz: Single; dirx: Single; diry: Single; dirz: Single; angle: Single; speed: Single; time: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Start: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Start[0] := dirx;
    Start[1] := diry;
    Start[2] := dirz;
    Obj.FMoveData.FTurnDirection := Start;
    Obj.FMoveData.FArrowAngle := angle;
    Obj.FMoveData.FArrowStartSpeed := speed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $649AFC }

{ @routine $649BC4 DScriptSetGameObjectArrowByHandle }
procedure DScriptSetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; dirx: Single; diry: Single; dirz: Single; angle: Single; speed: Single; time: Single); stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Start[0] := dirx;
    Start[1] := diry;
    Start[2] := dirz;
    Obj.FMoveData.FTurnDirection := Start;
    Obj.FMoveData.FArrowAngle := angle;
    Obj.FMoveData.FArrowStartSpeed := speed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $649BC4 }

{ @routine $649C84 DScriptGetGameObjectMyTransformedVirtualDirectionX }
function DScriptGetGameObjectMyTransformedVirtualDirectionX: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetVirtualDirectionTransformed[0];
end;
{ @end $649C84 }

{ @routine $649CB8 DScriptGetGameObjectMyTransformedVirtualDirectionY }
function DScriptGetGameObjectMyTransformedVirtualDirectionY: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetVirtualDirectionTransformed[1];
end;
{ @end $649CB8 }

{ @routine $649CEC DScriptGetGameObjectMyTransformedVirtualDirectionZ }
function DScriptGetGameObjectMyTransformedVirtualDirectionZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetVirtualDirectionTransformed[2];
end;
{ @end $649CEC }

{ @routine $649D20 DScriptGetGameObjectMyInterval }
function DScriptGetGameObjectMyInterval: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetLODActor.FInterval
  else
    Result := 0;
end;
{ @end $649D20 }

{ @routine $649D48 DScriptSetGameObjectMyInterval }
procedure DScriptSetGameObjectMyInterval(interval: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetLODActor.FInterval := interval;
end;
{ @end $649D48 }

{ @routine $649D78 DScriptGetGameObjectAnimationCyclesModeByHandle }
function DScriptGetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): AnsiString; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    Result := AnimationCyclesModeToString(Obj.FAnimationController.CycleMode)
  else
    Result := '';
end;
{ @end $649D78 }

{ @routine $649DB4 DScriptSetGameObjectAnimationCyclesModeByHandle }
procedure DScriptSetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: AnsiString); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    Obj.FAnimationController.SetAnimationCyclesMode(StringToAnimationCyclesMode(animationcyclesmode));
end;
{ @end $649DB4 }

{ @routine $649DE8 DScriptGetGameObjectMyAnimationCyclesMode }
function DScriptGetGameObjectMyAnimationCyclesMode: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := AnimationCyclesModeToString(TagGameObject.FAnimationController.CycleMode)
  else
    Result := '';
end;
{ @end $649DE8 }

{ @routine $649E28 DScriptSetGameObjectMyAnimationCyclesMode }
procedure DScriptSetGameObjectMyAnimationCyclesMode(const animationcyclesmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetAnimationCyclesMode(StringToAnimationCyclesMode(animationcyclesmode));
end;
{ @end $649E28 }

{ @routine $649E5C DScriptGetGameObjectOnStateEndCyclesReachedByHandle }
function DScriptGetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.FOnStateEndCyclesReached
  else
    Result := '';
end;
{ @end $649E5C }

{ @routine $649E98 DScriptSetGameObjectOnStateEndCyclesReachedByHandle }
procedure DScriptSetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetOnStateEndCyclesReached(state);
end;
{ @end $649E98 }

{ @routine $649EC0 DScriptGetGameObjectMyOnStateEndCyclesReached }
function DScriptGetGameObjectMyOnStateEndCyclesReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.FOnStateEndCyclesReached
  else
    Result := '';
end;
{ @end $649EC0 }

{ @routine $649F00 DScriptSetGameObjectMyOnStateEndCyclesReached }
procedure DScriptSetGameObjectMyOnStateEndCyclesReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetOnStateEndCyclesReached(state);
end;
{ @end $649F00 }

{ @routine $649F30 DScriptGetGameObjectOnStateStartCyclesReachedByHandle }
function DScriptGetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.FOnStateStartCyclesReached
  else
    Result := '';
end;
{ @end $649F30 }

{ @routine $649F6C DScriptSetGameObjectOnStateStartCyclesReachedByHandle }
procedure DScriptSetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetOnStateStartCyclesReached(state);
end;
{ @end $649F6C }

{ @routine $649F94 DScriptGetGameObjectMyOnStateStartCyclesReached }
function DScriptGetGameObjectMyOnStateStartCyclesReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.FOnStateStartCyclesReached
  else
    Result := '';
end;
{ @end $649F94 }

{ @routine $649FD4 DScriptSetGameObjectMyOnStateStartCyclesReached }
procedure DScriptSetGameObjectMyOnStateStartCyclesReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetOnStateStartCyclesReached(state);
end;
{ @end $649FD4 }

{ @routine $64A004 DScriptGetGameObjectOnStateDistanceToPointByHandle }
function DScriptGetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FEndScript
  else
    Result := '';
end;
{ @end $64A004 }

{ @routine $64A040 DScriptSetGameObjectOnStateDistanceToPointByHandle }
procedure DScriptSetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: AnsiString; distance: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Obj.FMoveData.FEndScript := state;
    Obj.FMoveData.FStateDistance := distance;
  end;
end;
{ @end $64A040 }

{ @routine $64A07C DScriptGetGameObjectMyOnStateDistanceToPoint }
function DScriptGetGameObjectMyOnStateDistanceToPoint: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FEndScript
  else
    Result := '';
end;
{ @end $64A07C }

{ @routine $64A0BC DScriptSetGameObjectMyOnStateDistanceToPoint }
procedure DScriptSetGameObjectMyOnStateDistanceToPoint(const state: AnsiString; distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FMoveData.FEndScript := state;
    TagGameObject.FMoveData.FStateDistance := distance;
  end;
end;
{ @end $64A0BC }

{ @routine $64A104 DScriptSetGameObjectMyArrowTargetCoords }
procedure DScriptSetGameObjectMyArrowTargetCoords(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; speed: Single; time: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Start: TAffineVector;
  Target, Direction: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Target[0] := targetcoordx;
    Target[1] := targetcoordy;
    Target[2] := targetcoordz;
    Obj.FMoveData.FTurnTarget := Target;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Direction := VectorSubtract(Target, Start);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Obj.FMoveData.FTurnDirection := Direction;
    Obj.FMoveData.FArrowAngle := GetArrowStartAngle(Start, Target, speed);
    Obj.FMoveData.FArrowStartSpeed := speed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $64A104 }

{ @routine $64A214 DScriptSetGameObjectArrowTargetCoordsByHandle }
procedure DScriptSetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; speed: Single; time: Single); stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target, Direction: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Target[0] := targetcoordx;
    Target[1] := targetcoordy;
    Target[2] := targetcoordz;
    Obj.FMoveData.FTurnTarget := Target;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Direction := VectorSubtract(Target, Start);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Obj.FMoveData.FTurnDirection := Direction;
    Obj.FMoveData.FArrowAngle := GetArrowStartAngle(Start, Target, speed);
    Obj.FMoveData.FArrowStartSpeed := speed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $64A214 }

{ @routine $64A31C DScriptSetGameObjectMyArrowTargetCoordsAngle }
procedure DScriptSetGameObjectMyArrowTargetCoordsAngle(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Start: TAffineVector;
  Target, Direction: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Target[0] := targetcoordx;
    Target[1] := targetcoordy;
    Target[2] := targetcoordz;
    Obj.FMoveData.FTurnTarget := Target;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Direction := VectorSubtract(Target, Start);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Obj.FMoveData.FTurnDirection := Direction;
    Obj.FMoveData.FArrowAngle := angle;
    Obj.FMoveData.FArrowStartSpeed := GetArrowStartSpeed(Start, Target, angle);
    Obj.FMoveData.FArrowSpeedFactor := 7 / Obj.FMoveData.FArrowStartSpeed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $64A31C }

{ @routine $64A448 DScriptSetGameObjectArrowTargetCoordsAngleByHandle }
procedure DScriptSetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single); stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target, Direction: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Target[0] := targetcoordx;
    Target[1] := targetcoordy;
    Target[2] := targetcoordz;
    Obj.FMoveData.FTurnTarget := Target;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Direction := VectorSubtract(Target, Start);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Obj.FMoveData.FTurnDirection := Direction;
    Obj.FMoveData.FArrowAngle := angle;
    Obj.FMoveData.FArrowStartSpeed := GetArrowStartSpeed(Start, Target, angle);
    Obj.FMoveData.FArrowSpeedFactor := 7 / Obj.FMoveData.FArrowStartSpeed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $64A448 }

{ @routine $64A570 DScriptSetGameObjectArrowTargetCoordsAngleExByHandle }
procedure DScriptSetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordx: Single; targetcoordy: Single; targetcoordz: Single; angle: Single; time: Single; visiblespeed: Single); stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target, Direction: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Start[0] := startpositionx;
    Start[1] := startpositiony;
    Start[2] := startpositionz;
    Target[0] := targetcoordx;
    Target[1] := targetcoordy;
    Target[2] := targetcoordz;
    Obj.FMoveData.FTurnTarget := Target;
    Obj.FMoveData.FTurnOrigin := Start;
    Obj.FPosition.SetAsAffineVector(Start);
    Obj.CoordinateChanged(Obj.FPosition);
    Direction := VectorSubtract(Target, Start);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Obj.FMoveData.FTurnDirection := Direction;
    Obj.FMoveData.FArrowAngle := angle;
    Obj.FMoveData.FArrowStartSpeed := GetArrowStartSpeed(Start, Target, angle);
    Obj.FMoveData.FArrowSpeedFactor := visiblespeed / Obj.FMoveData.FArrowStartSpeed;
    Obj.FMoveData.FArrowTime := time;
  end;
end;
{ @end $64A570 }

{ @routine $64A690 DScriptSetGameObjectMyOnStateDirectionReached }
procedure DScriptSetGameObjectMyOnStateDirectionReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FFacingScript := state;
end;
{ @end $64A690 }

{ @routine $64A6C4 DScriptGetGameObjectMyOnStateDirectionReached }
function DScriptGetGameObjectMyOnStateDirectionReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FFacingScript
  else
    Result := '';
end;
{ @end $64A6C4 }

{ @routine $64A704 DScriptGetGameObjectOnStateDirectionReachedByHandle }
function DScriptGetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FFacingScript
  else
    Result := '';
end;
{ @end $64A704 }

{ @routine $64A744 DScriptSetGameObjectOnStateDirectionReachedByHandle }
procedure DScriptSetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FFacingScript := state;
end;
{ @end $64A744 }

{ @routine $64A774 DScriptSetGameObjectMyOnStateArrowTargetReached }
procedure DScriptSetGameObjectMyOnStateArrowTargetReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FTurnScript := state;
end;
{ @end $64A774 }

{ @routine $64A7A8 DScriptSetGameObjectOnStateArrowTargetReachedByHandle }
procedure DScriptSetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FTurnScript := state;
end;
{ @end $64A7A8 }

{ @routine $64A7D8 DScriptGetGameObjectOnStateArrowTargetReachedByHandle }
function DScriptGetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FTurnScript;
end;
{ @end $64A7D8 }

{ @routine $64A808 DScriptGetGameObjectMyOnStateArrowTargetReached }
function DScriptGetGameObjectMyOnStateArrowTargetReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FTurnScript
  else
    Result := '';
end;
{ @end $64A808 }

{ @routine $64A848 DScriptSetGameObjectMyArrowTargetEpsilonDistance }
procedure DScriptSetGameObjectMyArrowTargetEpsilonDistance(distance: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FArrowTargetEpsilonDistance := distance;
end;
{ @end $64A848 }

{ @routine $64A878 DScriptGetGameObjectMyArrowTargetEpsilonDistance }
function DScriptGetGameObjectMyArrowTargetEpsilonDistance: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FArrowTargetEpsilonDistance;
end;
{ @end $64A878 }

{ @routine $64A8A8 DScriptSetGameObjectArrowTargetEpsilonDistanceByHandle }
procedure DScriptSetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FArrowTargetEpsilonDistance := distance;
end;
{ @end $64A8A8 }

{ @routine $64A8D0 DScriptGetGameObjectMyTargetObjectPlayerName }
function DScriptGetGameObjectMyTargetObjectPlayerName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    {$IFDEF LINUX}
    if IsValidObject(TagGameObject.FMoveData.FTargetObject, TXGameObject) then
    {$ELSE}
    if (TagGameObject.FMoveData.FTargetObject is TXGameObject) then
    {$ENDIF}
      Result := TXGameObject(TagGameObject.FMoveData.FTargetObject).GetPlayerName
    else
      Result := ''
  else
    Result := '';
end;
{ @end $64A8D0 }

{ @routine $64A938 DScriptGetGameObjectMyTargetObjectCustomName }
function DScriptGetGameObjectMyTargetObjectCustomName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    {$IFDEF LINUX}
    if IsValidObject(TagGameObject.FMoveData.FTargetObject, TXGameObject) then
    {$ELSE}
    if (TagGameObject.FMoveData.FTargetObject is TXGameObject) then
    {$ENDIF}
      Result := TXGameObject(TagGameObject.FMoveData.FTargetObject).GetCustomName
    else
      Result := ''
  else
    Result := '';
end;
{ @end $64A938 }

{ @routine $64A9A0 DScriptGameObjectClearVariablesByHandle }
procedure DScriptGameObjectClearVariablesByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.FStack.Clear;
end;
{ @end $64A9A0 }

{ @routine $64A9CC DScriptGameObjectExecuteStateByHandle }
procedure DScriptGameObjectExecuteStateByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then GameObject.ExecuteState(state);
end;
{ @end $64A9CC }

{ @routine $64AA2C DScriptGetGameObjectDelayExecuteStateNameByHandle }
function DScriptGetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  Result := '';
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    if GameObject.FScheduledState > 0 then
      Result := GameObject.GetStateMachine.StateNameByIndex((GameObject.FScheduledState - 1));
end;
{ @end $64AA2C }

{ @routine $64AA74 DScriptGameObjectDelayExecuteStateByHandle }
procedure DScriptGameObjectDelayExecuteStateByHandle(gohandle: Integer;
  const state: AnsiString; ftime: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    if GameObject.FScheduledDelay >= 0.0 then
    begin
      if not SameText(GameObject.GetStateMachine.StateNameByIndex(GameObject.FScheduledState - 1), state) then
        GameObject.DelayExecuteState(state, ftime);
    end
    else
      GameObject.DelayExecuteState(state, ftime);
end;
{ @end $64AA74 }

{ @routine $64AB14 DScriptGameObjectMyDelayExecuteState }
procedure DScriptGameObjectMyDelayExecuteState(const state: AnsiString; ftime: Single); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if GameObject <> nil then
      if GameObject.FScheduledDelay >= 0.0 then
      begin
        if not SameText(GameObject.GetStateMachine.StateNameByIndex(GameObject.FScheduledState - 1), state) then
          GameObject.DelayExecuteState(state, ftime);
      end
      else
        GameObject.DelayExecuteState(state, ftime);
  end;
end;
{ @end $64AB14 }

{ @routine $64ABC0 DScriptGameObjectCancelDelayExecuteStateByHandle }
procedure DScriptGameObjectCancelDelayExecuteStateByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.CancelDelayExecuteState;
end;
{ @end $64ABC0 }

{ @routine $64ABE0 DScriptGameObjectMyCancelDelayExecuteState }
procedure DScriptGameObjectMyCancelDelayExecuteState; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.CancelDelayExecuteState;
end;
{ @end $64ABE0 }

{ @routine $64AC00 DScriptSetGameObjectValueByHandle }
procedure DScriptSetGameObjectValueByHandle(gohandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    GameObject.GetStateMachine.SetValue(key, value);
end;
{ @end $64AC00 }

{ @routine $64AC3C DScriptGetGameObjectValueByHandle }
function DScriptGetGameObjectValueByHandle(gohandle: Integer; const key: AnsiString): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := '';
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    Result := GameObject.GetStateMachine.GetValue(key);
end;
{ @end $64AC3C }

{ @routine $64AC80 DScriptGetGameObjectPlayableObjectByHandle }
function DScriptGetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData <> nil) and
     (GameObject.FObjectData.FMain <> nil) and GameObject.FObjectData.FMain.FEnabled then
    Result := GameObject.FObjectData.FMain.FPlayableObject
  else
    Result := False;
end;
{ @end $64AC80 }

{ @routine $64ACA4 DScriptSetGameObjectPlayableObjectByHandle }
procedure DScriptSetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    GameObject.SetPlayableObject(playableobject);
end;
{ @end $64ACA4 }

{ @routine $64ACC4 DScriptGetGameObjectMyPlayableObject }
function DScriptGetGameObjectMyPlayableObject: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and (TagGameObject.FObjectData <> nil) and
     (TagGameObject.FObjectData.FMain <> nil) and TagGameObject.FObjectData.FMain.FEnabled then
    Result := TagGameObject.FObjectData.FMain.FPlayableObject
  else
    Result := False;
end;
{ @end $64ACC4 }

{ @routine $64ACE8 DScriptSetGameObjectMyPlayableObject }
procedure DScriptSetGameObjectMyPlayableObject(playableobject: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetPlayableObject(playableobject);
end;
{ @end $64ACE8 }

{ @routine $64AD10 DScriptSetGameObjectMyOnStateObservationTargetReached }
procedure DScriptSetGameObjectMyOnStateObservationTargetReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FFacingScript := state;
end;
{ @end $64AD10 }

{ @routine $64AD44 DScriptGetGameObjectMyOnStateObservationTargetReached }
function DScriptGetGameObjectMyOnStateObservationTargetReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FFacingScript;
end;
{ @end $64AD44 }

{ @routine $64AD78 DScriptSetGameObjectOnStateObservationTargetReachedByHandle }
procedure DScriptSetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FFacingScript := state;
end;
{ @end $64AD78 }

{ @routine $64ADA8 DScriptGetGameObjectOnStateObservationTargetReachedByHandle }
function DScriptGetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FFacingScript;
end;
{ @end $64ADA8 }

{ @routine $64ADD8 DScriptGetGameObjectMyGroupName }
function DScriptGetGameObjectMyGroupName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetGroupName
  else
    Result := '';
end;
{ @end $64ADD8 }

{ @routine $64AE0C DScriptGetGameObjectGroupNameByHandle }
function DScriptGetGameObjectGroupNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetGroupName
  else
    Result := '';
end;
{ @end $64AE0C }

{ @routine $64AE40 DScriptSetGameObjectPickedByHandle }
procedure DScriptSetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FPicked := picked;
    if picked then
    begin
      if DMScript.FProject.FEditManager <> nil then DMScript.FProject.FEditManager.FPickedObjects.PickObject(GameObject);
      if DMScript.FProject.FGameManager <> nil then DMScript.FProject.FGameManager.FPickedObjects.PickObject(GameObject);
    end
    else
    begin
      if DMScript.FProject.FEditManager <> nil then DMScript.FProject.FEditManager.FPickedObjects.UnpickObject(GameObject);
      if DMScript.FProject.FGameManager <> nil then DMScript.FProject.FGameManager.FPickedObjects.UnpickObject(GameObject);
    end;
  end;
end;
{ @end $64AE40 }

{ @routine $64AF0C DScriptSetGameObjectMyPicked }
procedure DScriptSetGameObjectMyPicked(picked: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FPicked := picked;
    if picked then
    begin
      if DMScript.FProject.FEditManager <> nil then DMScript.FProject.FEditManager.FPickedObjects.PickObject(TagGameObject);
      if DMScript.FProject.FGameManager <> nil then TXPickedGameObjects(DMScript.FProject.FGameManager.FPickedObjects).PickGameObject(TagGameObject);
    end
    else
    begin
      if DMScript.FProject.FEditManager <> nil then DMScript.FProject.FEditManager.FPickedObjects.UnpickObject(TagGameObject);
      if DMScript.FProject.FGameManager <> nil then TXPickedGameObjects(DMScript.FProject.FGameManager.FPickedObjects).UnpickGameObject(TagGameObject);
    end;
  end;
end;
{ @end $64AF0C }

{ @routine $64B004 DScriptGetGameObjectPickedByHandle }
function DScriptGetGameObjectPickedByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FPicked
  else
    Result := False;
end;
{ @end $64B004 }

{ @routine $64B028 DScriptGetGameObjectMyPicked }
function DScriptGetGameObjectMyPicked: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FPicked
  else
    Result := False;
end;
{ @end $64B028 }

{ @routine $64B04C DScriptGameObjectMyExecuteState }
procedure DScriptGameObjectMyExecuteState(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  Name: AnsiString;
begin
  TagGameObject := GetCurrentMyGameObject;
  Name := state;
  if TagGameObject <> nil then TagGameObject.ExecuteState(Name);
end;
{ @end $64B04C }

{ @routine $64B0AC DScriptGetGameObjectMyDistanceTo }
function DScriptGetGameObjectMyDistanceTo(const toplayername: AnsiString; const tocustomname: AnsiString): Single; stdcall;
var
  TagGameObject: TXGameObject;
  Other: TOSWBaseSceneObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if DMScript.GetPlayers <> nil then Other := TOSWBaseSceneObject(DMScript.GetPlayers.GetGameObject(toplayername, tocustomname))
    else Other := nil;
    if Other <> nil then Result := TagGameObject.DistanceTo(Other)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64B0AC }

{ @routine $64B118 DScriptGetGameObjectDistanceToByHandle }
function DScriptGetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Single; stdcall;
var
  Obj: TXGameObject;
  Target: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Target := DMScript.GetGameObjectByHandle(togohandle);
    if Target <> nil then
    begin
      Result := TOSWBaseSceneObject(Obj).DistanceTo(Target);
    end
    else
    begin
      Result := 0.0;
    end;
  end
  else
  begin
    Result := 0.0;
  end;
end;
{ @end $64B118 }

{ @routine $64B168 DScriptGameObjectPFXCreateByHandle }
procedure DScriptGameObjectPFXCreateByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
end;
{ @end $64B168 }

{ @routine $64B1A4 DScriptGameObjectPFXInitialVelocityByHandle }
procedure DScriptGameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; initialvelocityx: Single; initialvelocityy: Single; initialvelocityz: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FInitialVelocity.SetCoordinate(0, initialvelocityx);
          FInitialVelocity.SetCoordinate(1, initialvelocityy);
          FInitialVelocity.SetCoordinate(2, initialvelocityz);
        end;
    end;
end;
{ @end $64B1A4 }

{ @routine $64B224 DScriptGameObjectPFXVelocityDispersionByHandle }
procedure DScriptGameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; velocitydispersion: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FVelocityDispersion := velocitydispersion;
    end;
end;
{ @end $64B224 }

{ @routine $64B278 DScriptGameObjectPFXInitialPositionByHandle }
procedure DScriptGameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; initialpositionx: Single; initialpositiony: Single; initialpositionz: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FInitialPosition.SetCoordinate(0, initialpositionx);
          FInitialPosition.SetCoordinate(1, initialpositiony);
          FInitialPosition.SetCoordinate(2, initialpositionz);
        end;
    end;
end;
{ @end $64B278 }

{ @routine $64B2F8 DScriptGameObjectPFXPositionDispersionByHandle }
procedure DScriptGameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; positiondispersion: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FPositionDispersion := positiondispersion;
    end;
end;
{ @end $64B2F8 }

{ @routine $64B34C DScriptGameObjectPFXPositionDispersionRangeByHandle }
procedure DScriptGameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; positiondispersionrangex: Single; positiondispersionrangey: Single; positiondispersionrangez: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FPositionDispersionRange.SetCoordinate(0, positiondispersionrangex);
          FPositionDispersionRange.SetCoordinate(1, positiondispersionrangey);
          FPositionDispersionRange.SetCoordinate(2, positiondispersionrangez);
        end;
    end;
end;
{ @end $64B34C }

{ @routine $64B3CC DScriptGameObjectPFXParticleIntervalByHandle }
procedure DScriptGameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; particleinterval: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).SetParticleInterval(particleinterval);
    end;
end;
{ @end $64B3CC }

{ @routine $64B424 DScriptGameObjectPFXVelocityModeByHandle }
procedure DScriptGameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const velocitymode: AnsiString); stdcall;
var
  GameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FVelocityMode := StringToSourcePFXVelocityMode(velocitymode, svmAbsolute);
  end;
end;
{ @end $64B424 }

{ @routine $64B480 DScriptGameObjectPFXDispersionModeByHandle }
procedure DScriptGameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const dispersionmode: AnsiString); stdcall;
var
  GameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FDispersionMode := StringToSourcePFXDispersionMode(dispersionmode, sdmFast);
  end;
end;
{ @end $64B480 }

{ @routine $64B4DC DScriptGameObjectPFXEnabledByHandle }
procedure DScriptGameObjectPFXEnabledByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; enabled: Boolean); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FEnabled := enabled;
    end;
end;
{ @end $64B4DC }

{ @routine $64B530 DScriptGameObjectPFXClearByHandle }
procedure DScriptGameObjectPFXClearByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    if GameObject.GetEffectsStored then UnregisterGameObjectCollection(GameObject.Effects);
    {$ENDIF}{$ENDIF}
    GameObject.Effects.Clear;
  end;
end;
{ @end $64B530 }

{ @routine $64B558 DScriptGameObjectPFXDeleteByHandle }
procedure DScriptGameObjectPFXDeleteByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    DMScript.FProject.Resources.FParticleFX.DeleteEffect(GameObject, managername, key);
end;
{ @end $64B558 }

{ @routine $64B594 DScriptMyGameObjectPFXCreate }
procedure DScriptMyGameObjectPFXCreate(const managername: AnsiString; const key: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
end;
{ @end $64B594 }

{ @routine $64B5D4 DScriptMyGameObjectPFXInitialVelocity }
procedure DScriptMyGameObjectPFXInitialVelocity(const managername: AnsiString; const key: AnsiString; initialvelocityx: Single; initialvelocityy: Single; initialvelocityz: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FInitialVelocity.SetCoordinate(0, initialvelocityx);
          FInitialVelocity.SetCoordinate(1, initialvelocityy);
          FInitialVelocity.SetCoordinate(2, initialvelocityz);
        end;
    end;
end;
{ @end $64B5D4 }

{ @routine $64B658 DScriptMyGameObjectPFXVelocityDispersion }
procedure DScriptMyGameObjectPFXVelocityDispersion(const managername: AnsiString; const key: AnsiString; velocitydispersion: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FVelocityDispersion := velocitydispersion;
    end;
end;
{ @end $64B658 }

{ @routine $64B6B4 DScriptMyGameObjectPFXInitialPosition }
procedure DScriptMyGameObjectPFXInitialPosition(const managername: AnsiString; const key: AnsiString; initialpositionx: Single; initialpositiony: Single; initialpositionz: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FInitialPosition.SetCoordinate(0, initialpositionx);
          FInitialPosition.SetCoordinate(1, initialpositiony);
          FInitialPosition.SetCoordinate(2, initialpositionz);
        end;
    end;
end;
{ @end $64B6B4 }

{ @routine $64B738 DScriptMyGameObjectPFXPositionDispersion }
procedure DScriptMyGameObjectPFXPositionDispersion(const managername: AnsiString; const key: AnsiString; positiondispersion: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FPositionDispersion := positiondispersion;
    end;
end;
{ @end $64B738 }

{ @routine $64B794 DScriptMyGameObjectPFXPositionDispersionRange }
procedure DScriptMyGameObjectPFXPositionDispersionRange(const managername: AnsiString; const key: AnsiString; positiondispersionrangex: Single; positiondispersionrangey: Single; positiondispersionrangez: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      with TOSWSourcePFXEffect(Effect) do
        begin
          FPositionDispersionRange.SetCoordinate(0, positiondispersionrangex);
          FPositionDispersionRange.SetCoordinate(1, positiondispersionrangey);
          FPositionDispersionRange.SetCoordinate(2, positiondispersionrangez);
        end;
    end;
end;
{ @end $64B794 }

{ @routine $64B818 DScriptMyGameObjectPFXParticleInterval }
procedure DScriptMyGameObjectPFXParticleInterval(const managername: AnsiString; const key: AnsiString; particleinterval: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).SetParticleInterval(particleinterval);
    end;
end;
{ @end $64B818 }

{ @routine $64B878 DScriptMyGameObjectPFXVelocityMode }
procedure DScriptMyGameObjectPFXVelocityMode(const managername: AnsiString; const key: AnsiString; const velocitymode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FVelocityMode := StringToSourcePFXVelocityMode(velocitymode, svmAbsolute);
  end;
end;
{ @end $64B878 }

{ @routine $64B8D8 DScriptMyGameObjectPFXDispersionMode }
procedure DScriptMyGameObjectPFXDispersionMode(const managername: AnsiString; const key: AnsiString; const dispersionmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FDispersionMode := StringToSourcePFXDispersionMode(dispersionmode, sdmFast);
  end;
end;
{ @end $64B8D8 }

{ @routine $64B938 DScriptMyGameObjectPFXEnabled }
procedure DScriptMyGameObjectPFXEnabled(const managername: AnsiString; const key: AnsiString; enabled: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FEnabled := enabled;
    end;
end;
{ @end $64B938 }

{ @routine $64B994 DScriptMyGameObjectPFXClear }
procedure DScriptMyGameObjectPFXClear; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    if TagGameObject.GetEffectsStored then
      UnregisterGameObjectCollection(TagGameObject.Effects);
    {$ENDIF}{$ENDIF}
    TagGameObject.Effects.Clear;
  end;
end;
{ @end $64B994 }

{ @routine $64B9B8 DScriptMyGameObjectPFXDelete }
procedure DScriptMyGameObjectPFXDelete(const managername: AnsiString; const key: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    DMScript.FProject.Resources.FParticleFX.DeleteEffect(TagGameObject, managername, key);
end;
{ @end $64B9B8 }

{ @routine $64B9F8 DScriptGetGameObjectMyGrHandle }
function DScriptGetGameObjectMyGrHandle: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := 0;
  if (TagGameObject <> nil) and (TagGameObject.FGroup <> nil) then
    Result := GetScriptHandleByGroup(TXGroup(TagGameObject.FGroup));
end;
{ @end $64B9F8 }

{ @routine $64BA38 DScriptGetGameObjectMyFBAnimationCycleName }
function DScriptGetGameObjectMyFBAnimationCycleName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.GetFeedbackAnimationCycleName
  else
    Result := '';
end;
{ @end $64BA38 }

{ @routine $64BA74 DScriptGetGameObjectFBAnimationCycleNameByHandle }
function DScriptGetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.GetFeedbackAnimationCycleName
  else
    Result := '';
end;
{ @end $64BA74 }

{ @routine $64BAAC DScriptSetGameObjectMyLODActorName }
procedure DScriptSetGameObjectMyLODActorName(const lodactorname: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetLibActorName(lodactorname);
end;
{ @end $64BAAC }

{ @routine $64BAD4 DScriptSetGameObjectLODActorNameByHandle }
procedure DScriptSetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetLibActorName(lodactorname);
end;
{ @end $64BAD4 }

{ @routine $64BC24 DScriptReloadGameObjectLodActorByHandle }
procedure DScriptReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: AnsiString); stdcall;
  // @nested $64BAF4 StrExists
  function StrExists(const S, Substring: AnsiString): Boolean; stdcall; // @addr $64BAF4 @ida "unsigned char __stdcall $name(const char *S, const char *Substring);"
  begin
    Result := Pos(LowerCase(Substring), LowerCase(S)) > 0;
  end;

  // @nested $64BB60 Reload
  procedure Reload(GameObject: TXGameObject); // @addr $64BB60
  var
    I: Integer;
  begin
    if GameObject <> nil then
      if StrExists(GameObject.GetLibActorName, asubfrom) then
      begin
        GameObject.SetLibActorName(StringReplace(GameObject.GetLibActorName, asubfrom, asubnew, [rfReplaceAll, rfIgnoreCase]));
        for I := GameObject.CountChildGameObject - 1 downto 0 do
          Reload(TXGameObject(GameObject.GetChildGameObject(I)));
      end;
  end;
begin
  Reload(DMScript.GetGameObjectByHandle(gohandle));
end;
{ @end $64BC24 }

{ @routine $64BC40 DScriptGetGameObjectMyCountChild }
function DScriptGetGameObjectMyCountChild: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.CountChildGameObject
  else
    Result := 0;
end;
{ @end $64BC40 }

{ @routine $64BC64 DScriptGetGameObjectAllChildByCustomNameToArrayByHandle }
function DScriptGetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
  BaseSceneObject: TOSWBaseSceneObject;
begin
  DMScript.FIntegerArray.Clear;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    for Index := 0 to GameObject.GetCount - 1 do
    begin
      BaseSceneObject := GameObject.Get(Index);
      if ((BaseSceneObject is TXGameObject)) and (SameText(TXGameObject(BaseSceneObject).GetCustomName, scustom)) then
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        DMScript.FIntegerArray.Push(Pointer(PtrInt(GameObjectObjToScriptHandle(TXGameObject(BaseSceneObject)))));
        {$ELSE}
        DMScript.FIntegerArray.Push(TXGameObject(BaseSceneObject));
        {$ENDIF}{$ELSE}
        DMScript.FIntegerArray.Push(TXGameObject(BaseSceneObject));
        {$ENDIF}
    end;
  Result := DMScript.FIntegerArray.Count;
end;
{ @end $64BC64 }

{ @routine $64BD34 DScriptGetGameObjectCountChildByHandle }
function DScriptGetGameObjectCountChildByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.CountChildGameObject
  else
    Result := 0;
end;
{ @end $64BD34 }

{ @routine $64BD58 DScriptGetGameObjectGOHandleChildByHandle }
function DScriptGetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then Result := GameObjectObjToScriptHandle(GameObject.GetChildGameObject(index));
end;
{ @end $64BD58 }

{ @routine $64BD80 DScriptGetGameObjectGOHandleChildByBaseName }
function DScriptGetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: AnsiString; const abase: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then Result := GameObjectObjToScriptHandle(GameObject.FindChildGameObject(arace, abase, True));
end;
{ @end $64BD80 }

{ @routine $64BDB0 DScriptGetGameObjectGOHandleChildByCustomName }
function DScriptGetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then Result := GameObjectObjToScriptHandle(GameObject.FindChildGameObject(aname, True));
end;
{ @end $64BDB0 }

{ @routine $64BDDC DScriptGetGameObjectMyLODActorName }
function DScriptGetGameObjectMyLODActorName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetLibActorName;
end;
{ @end $64BDDC }

{ @routine $64BE04 DScriptGetGameObjectLODActorNameByHandle }
function DScriptGetGameObjectLODActorNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetLibActorName;
end;
{ @end $64BE04 }

{ @routine $64BE2C DScriptGetGameObjectMyTrackPointCount }
function DScriptGetGameObjectMyTrackPointCount: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.GetPointCount
  else
    Result := 0;
end;
{ @end $64BE2C }

{ @routine $64BE54 DScriptGetGameObjectTrackPointCountByHandle }
function DScriptGetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetPointCount
  else
    Result := 0;
end;
{ @end $64BE54 }

{ @routine $64BE7C DScriptGetGameObjectTrackPointCurrentPointDirectionXByHandle }
function DScriptGetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetCurrentPointDirection[0]
  else
    Result := 1;
end;
{ @end $64BE7C }

{ @routine $64BEC0 DScriptGetGameObjectTrackPointCurrentPointDirectionYByHandle }
function DScriptGetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetCurrentPointDirection[1]
  else
    Result := 0;
end;
{ @end $64BEC0 }

{ @routine $64BF00 DScriptGetGameObjectTrackPointCurrentPointDirectionZByHandle }
function DScriptGetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.GetCurrentPointDirection[2]
  else
    Result := 0;
end;
{ @end $64BF00 }

{ @routine $64BF40 DScriptGetGameObjectTrackPointIndexDirectionXByHandle }
function DScriptGetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
  Direction: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Direction := GameObject.FMoveData.GetPointDirection(index);
    Result := Direction[0];
  end
  else Result := 1;
end;
{ @end $64BF40 }

{ @routine $64BF84 DScriptGetGameObjectTrackPointIndexDirectionYByHandle }
function DScriptGetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
  Direction: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Direction := GameObject.FMoveData.GetPointDirection(index);
    Result := Direction[1];
  end
  else Result := 0;
end;
{ @end $64BF84 }

{ @routine $64BFC8 DScriptGetGameObjectTrackPointIndexDirectionZByHandle }
function DScriptGetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
  Direction: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Direction := GameObject.FMoveData.GetPointDirection(index);
    Result := Direction[2];
  end
  else Result := 0;
end;
{ @end $64BFC8 }

{ @routine $64C00C DScriptGetGameObjectMyLODActorNameExists }
function DScriptGetGameObjectMyLODActorNameExists(const inputstr: AnsiString): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := False;
  if TagGameObject <> nil then
    if Pos(LowerCase(inputstr), LowerCase(TagGameObject.GetLibActorName)) > 0 then Result := True;
end;
{ @end $64C00C }

{ @routine $64C09C DScriptGetGameObjectLODActorNameExistsByHandle }
function DScriptGetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: AnsiString): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  Result := False;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    if Pos(LowerCase(inputstr), LowerCase(GameObject.GetLibActorName)) > 0 then Result := True;
end;
{ @end $64C09C }

{ @routine $64C12C DScriptGetGameObjectRelativePositionByHandle }
function DScriptGetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): AnsiString; stdcall;
var
  GameObject, Other: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Other := DMScript.GetGameObjectByHandle(gohandlesecond);
  if (GameObject <> nil) and (Other <> nil) then
    Result := RelativePositionToString(GameObject.GetRelativePosition(Other));
end;
{ @end $64C12C }

{ @routine $64C170 DScriptGetGameObjectMyRelativePositionByHandle }
function DScriptGetGameObjectMyRelativePositionByHandle(gohandle: Integer): AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := DMScript.GetGameObjectByHandle(gohandle);
    if GameObject <> nil then
      Result := RelativePositionToString(TagGameObject.GetRelativePosition(GameObject));
  end;
end;
{ @end $64C170 }

{ @routine $64C1B4 DScriptGetGameObjectRelativeAngleByHandle }
function DScriptGetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Single; stdcall;
var
  Obj: TXGameObject;
  Other: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Other := DMScript.GetGameObjectByHandle(gohandlesecond);
  if Obj = nil then
  begin
    Exit;
  end
  else if (Other <> nil) then
  begin
    Result := Obj.GetRelativeAngle(Other);
    Exit;
  end
  else
  begin
    Exit;
  end;
end;
{ @end $64C1B4 }

{ @routine $64C1F4 DScriptGetGameObjectMyRelativeAngleByHandle }
function DScriptGetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Single; stdcall;
var
  TagGameObject: TXGameObject;
  Other: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Other := DMScript.GetGameObjectByHandle(gohandle);
    if Other <> nil then
    begin
      Result := TagGameObject.GetRelativeAngle(Other);
      Exit;
    end
    else
    begin
      Exit;
    end;
  end
  else
  begin
    Exit;
  end;
end;
{ @end $64C1F4 }

{ @routine $64C238 DScriptSetGameObjectIntValueByHandle }
procedure DScriptSetGameObjectIntValueByHandle(gohandle: Integer; const key: AnsiString; value: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    GameObject.GetStateMachine.SetIntValue(key, value);
end;
{ @end $64C238 }

{ @routine $64C274 DScriptGetGameObjectIntValueByHandle }
function DScriptGetGameObjectIntValueByHandle(gohandle: Integer; const key: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    Result := GameObject.GetStateMachine.GetIntValue(key)
  else
    Result := 0;
end;
{ @end $64C274 }

{ @routine $64C2B0 DScriptSetGameObjectFloatValueByHandle }
procedure DScriptSetGameObjectFloatValueByHandle(gohandle: Integer; const key: AnsiString; value: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    GameObject.GetStateMachine.SetFloatValue(key, value);
end;
{ @end $64C2B0 }

{ @routine $64C2EC DScriptGetGameObjectFloatValueByHandle }
function DScriptGetGameObjectFloatValueByHandle(gohandle: Integer; const key: AnsiString): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    Result := GameObject.GetStateMachine.GetFloatValue(key);
end;
{ @end $64C2EC }

{ @routine $64C330 DScriptGetGameObjectGrHandleByHandle }
function DScriptGetGameObjectGrHandleByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GetScriptHandleByGroup(TXGroup(GameObject.FGroup))
  else
    Result := 0;
end;
{ @end $64C330 }

{ @routine $64C358 DScriptSetGameObjectMyArrowSpeedFactor }
procedure DScriptSetGameObjectMyArrowSpeedFactor(speedfactor: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FArrowSpeedFactor := speedfactor;
end;
{ @end $64C358 }

{ @routine $64C388 DScriptSetGameObjectArrowSpeedFactorByHandle }
procedure DScriptSetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FArrowSpeedFactor := speedfactor;
end;
{ @end $64C388 }

{ @routine $64C3B0 DScriptGetGameObjectRelativeQuarterIntByHandleToPoint }
function DScriptGetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x: Single; y: Single; z: Single; fov: Single): Integer; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Result := Ord(Obj.GetRelativeQuarterExt(x, y, z, fov));
  end
  else
  begin
    Result := 0;
  end;
end;
{ @end $64C3B0 }

{ @routine $64C3E8 DScriptGetGameObjectQuarterDistanceByHandleToPoint }
function DScriptGetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Single): Single; stdcall;
var
  GameObject: TXGameObject;
  Point: TVector;
  Plane: THmgPlane;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Point := GameObject.GetAbsolutePosition;
    Plane := PlaneMake(Point, GameObject.AbsoluteRight);
    Point[0] := x;
    Point[1] := y;
    Point[2] := z;
    Point[3] := 0;
    Result := PlaneEvaluatePoint(Plane, Point);
  end
  else Result := 0;
end;
{ @end $64C3E8 }

{ @routine $64C45C DScriptGetGameObjectMyRelativeQuarterByHandle }
function DScriptGetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
  Target: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then Target := DMScript.GetGameObjectByHandle(targetgohandle)
  else Target := nil;
  if Target <> nil then
    Result := RelativeQuarterToString(TagGameObject.GetRelativeQuarter(Target));
end;
{ @end $64C45C }

{ @routine $64C4A4 DScriptGetGameObjectMyRelativeQuarterIntByHandle }
function DScriptGetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer; stdcall;
var
  TagGameObject: TXGameObject;
  Target: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then Target := DMScript.GetGameObjectByHandle(targetgohandle)
  else Target := nil;
  if Target <> nil then
    Result := Ord(TagGameObject.GetRelativeQuarter(Target));
end;
{ @end $64C4A4 }

{ @routine $64C4EC DScriptGetGameObjectRelativeQuarterByHandle }
function DScriptGetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
  OtherGameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  OtherGameObject := DMScript.GetGameObjectByHandle(targetgohandle);
  if GameObject <> nil then
    if OtherGameObject <> nil then
      Result := RelativeQuarterToString(GameObject.GetRelativeQuarter(OtherGameObject));
end;
{ @end $64C4EC }

{ @routine $64C530 DScriptGetGameObjectRelativeQuarterIntByHandle }
function DScriptGetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Target := DMScript.GetGameObjectByHandle(targetgohandle);
  if (GameObject <> nil) and (Target <> nil) then
    Result := Ord(GameObject.GetRelativeQuarter(Target));
end;
{ @end $64C530 }

{ @routine $64C574 DScriptGetGameObjectMyEnemyUnit }
function DScriptGetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  GameObject := DMScript.GetGameObjectByHandle(enemygohandle);
  Result := False;
  if (TagGameObject <> nil) and (GameObject <> nil) then
    Result := TXPlayer(TagGameObject.FOwnerPlayer).IsEnemyPlayer(TXPlayer(GameObject.FOwnerPlayer));
end;
{ @end $64C574 }

{ @routine $64C5C4 DScriptGetGameObjectMyOnStateFBEndCyclesReached }
function DScriptGetGameObjectMyOnStateFBEndCyclesReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FAnimationController.FOnStateFBEndCyclesReached
  else
    Result := '';
end;
{ @end $64C5C4 }

{ @routine $64C604 DScriptSetGameObjectMyOnStateFBEndCyclesReached }
procedure DScriptSetGameObjectMyOnStateFBEndCyclesReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetOnStateFBEndCyclesReached(state);
end;
{ @end $64C604 }

{ @routine $64C634 DScriptSetGameObjectOnStateFBEndCyclesReachedByHandle }
procedure DScriptSetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetOnStateFBEndCyclesReached(state);
end;
{ @end $64C634 }

{ @routine $64C65C DScriptGetGameObjectOnStateFBEndCyclesReachedByHandle }
function DScriptGetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FAnimationController.FOnStateFBEndCyclesReached
  else
    Result := '';
end;
{ @end $64C65C }

{ @routine $64C698 DScriptGetGameObjectMySqrDistanceTo }
function DScriptGetGameObjectMySqrDistanceTo(const toplayername: AnsiString; const tocustomname: AnsiString): Single; stdcall;
var
  TagGameObject: TXGameObject;
  Other: TOSWBaseSceneObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if DMScript.GetPlayers <> nil then Other := TOSWBaseSceneObject(DMScript.GetPlayers.GetGameObject(toplayername, tocustomname))
    else Other := nil;
    if Other <> nil then Result := TagGameObject.SqrDistanceTo(Other)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64C698 }

{ @routine $64C704 DScriptGetGameObjectSqrDistanceToByHandle }
function DScriptGetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Single; stdcall;
var
  Obj: TXGameObject;
  Target: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Target := DMScript.GetGameObjectByHandle(togohandle);
    if Target <> nil then
    begin
      Result := TOSWBaseSceneObject(Obj).SqrDistanceTo(Target);
    end
    else
    begin
      Result := 0.0;
    end;
  end
  else
  begin
    Result := 0.0;
  end;
end;
{ @end $64C704 }

{ @routine $64C754 DScriptGetGameObjectMySqrDistanceToByHandle }
function DScriptGetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Single; stdcall;
var
  TagGameObject: TXGameObject;
  Other: TOSWBaseSceneObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Other := DMScript.GetGameObjectByHandle(togohandle);
    if Other <> nil then Result := TagGameObject.SqrDistanceTo(Other)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64C754 }

{ @routine $64C7A8 DScriptGetGameObjectTransformedVirtualDirectionXByHandle }
function DScriptGetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualDirectionTransformed[0]
  else
    Result := 0;
end;
{ @end $64C7A8 }

{ @routine $64C7E4 DScriptGetGameObjectTransformedVirtualDirectionYByHandle }
function DScriptGetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualDirectionTransformed[1]
  else
    Result := 0;
end;
{ @end $64C7E4 }

{ @routine $64C820 DScriptGetGameObjectTransformedVirtualDirectionZByHandle }
function DScriptGetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualDirectionTransformed[2]
  else
    Result := 0;
end;
{ @end $64C820 }

{ @routine $64C85C DScriptGetGameObjectTransformedVirtualUpXByHandle }
function DScriptGetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualUpTransformed[0]
  else
    Result := 0;
end;
{ @end $64C85C }

{ @routine $64C898 DScriptGetGameObjectTransformedVirtualUpYByHandle }
function DScriptGetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualUpTransformed[1]
  else
    Result := 0;
end;
{ @end $64C898 }

{ @routine $64C8D4 DScriptGetGameObjectTransformedVirtualUpZByHandle }
function DScriptGetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetVirtualUpTransformed[2]
  else
    Result := 0;
end;
{ @end $64C8D4 }

{ @routine $64C910 DScriptGetGameObjectMyRelativeQuarterExtByHandle }
function DScriptGetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Single): AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
  Target: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then Target := DMScript.GetGameObjectByHandle(targetgohandle)
  else Target := nil;
  if Target <> nil then
    Result := RelativeQuarterToString(TagGameObject.GetRelativeQuarterExt(Target, fov));
end;
{ @end $64C910 }

{ @routine $64C95C DScriptGetGameObjectMyRelativeQuarterIntExtByHandle }
function DScriptGetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Single): Integer; stdcall;
var
  TagGameObject: TXGameObject;
  Target: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then Target := DMScript.GetGameObjectByHandle(targetgohandle)
  else Target := nil;
  if Target <> nil then
    Result := Ord(TagGameObject.GetRelativeQuarterExt(Target, fov));
end;
{ @end $64C95C }

{ @routine $64C9A8 DScriptGetGameObjectRelativeQuarterExtByHandle }
function DScriptGetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Single): AnsiString; stdcall;
var
  GameObject: TXGameObject;
  OtherGameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  OtherGameObject := DMScript.GetGameObjectByHandle(targetgohandle);
  if GameObject <> nil then
    if OtherGameObject <> nil then
      Result := RelativeQuarterToString(GameObject.GetRelativeQuarterExt(OtherGameObject, fov));
end;
{ @end $64C9A8 }

{ @routine $64C9F0 DScriptGetGameObjectRelativeQuarterIntExtByHandle }
function DScriptGetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Single): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Target := DMScript.GetGameObjectByHandle(targetgohandle);
  if (GameObject <> nil) and (Target <> nil) then
    Result := Ord(GameObject.GetRelativeQuarterExt(Target, fov));
end;
{ @end $64C9F0 }

{ @routine $64CA38 DScriptGetGameObjectMyCountCollidedObjects }
function DScriptGetGameObjectMyCountCollidedObjects: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.CountCollidedObjects
  else
    Result := 0;
end;
{ @end $64CA38 }

{ @routine $64CA5C DScriptGetGameObjectCountCollidedObjectsByHandle }
function DScriptGetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.CountCollidedObjects
  else
    Result := 0;
end;
{ @end $64CA5C }

{ @routine $64CA80 DScriptGetGameObjectMyCollidedGOHandle }
function DScriptGetGameObjectMyCollidedGOHandle(index: Integer): Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := GameObjectObjToScriptHandle(TagGameObject.GetCollidedObject(index))
  else
    Result := 0;
end;
{ @end $64CA80 }

{ @routine $64CAAC DScriptGetGameObjectCollidedGOHandleByHandle }
function DScriptGetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Result := GameObjectObjToScriptHandle(GameObject.GetCollidedObject(index));
  end
  else Result := 0;
end;
{ @end $64CAAC }

{ @routine $64CAD8 DScriptGetGameObjectSTOHandleByHandle }
function DScriptGetGameObjectSTOHandleByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  TargetObj: TObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
  begin
    TargetObj := GameObject.FStateTargetObject;
    if TargetObj <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if (PPointer(TargetObj)^ = Pointer(TXGameObject)) or (TargetObj is TXGameObject) then
        Result := GameObjectObjToScriptHandleCached(TargetObj)
      else
        Result := 0;
      {$ELSE}
      if TargetObj is TXGameObject then
        Result := GameObjectObjToScriptHandle(TargetObj)
      else
        Result := 0;
      {$ENDIF}{$ELSE}
      {$IFDEF LINUX}
      if IsValidObject(TargetObj, TXGameObject) then
      {$ELSE}
      if TargetObj is TXGameObject then
      {$ENDIF}
        Result := GameObjectObjToScriptHandle(TargetObj)
      else
        Result := 0;
      {$ENDIF}
    end
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $64CAD8 }

{ @routine $64CB18 DScriptSetGameObjectSTOHandleByHandle }
procedure DScriptSetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Target: TObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Target := DMScript.GetGameObjectByHandle(stohandle);
    if Target <> nil then
      GameObject.SetStateTargetObject(Target)
    else GameObject.SetStateTargetObject(nil);
  end;
end;
{ @end $64CB18 }

{ @routine $64CB60 DScriptGetGameObjectSTOTypeByHandle }
function DScriptGetGameObjectSTOTypeByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    {$IFDEF LINUX}
    if IsValidObject(GameObject.FStateTargetObject, TXGroup) then
    {$ELSE}
    if GameObject.FStateTargetObject is TXGroup then
    {$ENDIF}
      Result := 1
    {$IFDEF LINUX}
    else if IsValidObject(GameObject.FStateTargetObject, TXGameObject) then
    {$ELSE}
    else if GameObject.FStateTargetObject is TXGameObject then
    {$ENDIF}
      Result := 2
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64CB60 }

{ @routine $64CBBC DScriptGetGameObjectSTArrowAngleByHandle }
function DScriptGetGameObjectSTArrowAngleByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateTargetAngle
  else
    Result := 0;
end;
{ @end $64CBBC }

{ @routine $64CBEC DScriptSetGameObjectSTArrowAngleByHandle }
procedure DScriptSetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetStateTargetAngle(angle);
end;
{ @end $64CBEC }

{ @routine $64CC0C DScriptGetGameObjectSTArrowAngleLastByteByHandle }
function DScriptGetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateTargetAngleLB
  else
    Result := 0;
end;
{ @end $64CC0C }

{ @routine $64CC30 DScriptSetGameObjectSTArrowAngleLastByteByHandle }
procedure DScriptSetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetStateTargetAngleLB(b);
end;
{ @end $64CC30 }

{ @routine $64CC50 DScriptGetGameObjectMyOnStateCollectingPointReached }
function DScriptGetGameObjectMyOnStateCollectingPointReached: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FMoveState
  else
    Result := '';
end;
{ @end $64CC50 }

{ @routine $64CC90 DScriptSetGameObjectMyOnStateCollectingPointReached }
procedure DScriptSetGameObjectMyOnStateCollectingPointReached(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.SetOnStateCollectingPointReached(state);
end;
{ @end $64CC90 }

{ @routine $64CCC0 DScriptGetGameObjectOnStateCollectingPointReachedByHandle }
function DScriptGetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FMoveState
  else
    Result := '';
end;
{ @end $64CCC0 }

{ @routine $64CCFC DScriptSetGameObjectOnStateCollectingPointReachedByHandle }
procedure DScriptSetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetOnStateCollectingPointReached(state);
end;
{ @end $64CCFC }

{ @routine $64CD24 DScriptGetGameObjectFromGroupDirectionXByHandle }
function DScriptGetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Single; stdcall;
var
  Direction: TAffineVector;
begin
  if DMScript.GetGameObjectByHandle(gohandle) <> nil then
  begin
    Direction := TXGameObject(DMScript.GetTagObject).GetVirtualDirectionFromGroup;
    Result := Direction[0];
  end;
end;
{ @end $64CD24 }

{ @routine $64CD5C DScriptGetGameObjectFromGroupDirectionYByHandle }
function DScriptGetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Single; stdcall;
var
  Direction: TAffineVector;
begin
  if DMScript.GetGameObjectByHandle(gohandle) <> nil then
  begin
    Direction := TXGameObject(DMScript.GetTagObject).GetVirtualDirectionFromGroup;
    Result := Direction[1];
  end;
end;
{ @end $64CD5C }

{ @routine $64CD94 DScriptGetGameObjectFromGroupDirectionZByHandle }
function DScriptGetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Single; stdcall;
var
  Direction: TAffineVector;
begin
  if DMScript.GetGameObjectByHandle(gohandle) <> nil then
  begin
    Direction := TXGameObject(DMScript.GetTagObject).GetVirtualDirectionFromGroup;
    Result := Direction[2];
  end;
end;
{ @end $64CD94 }

{ @routine $64CDCC DScriptGetGameObjectMyFromGroupDirectionX }
function DScriptGetGameObjectMyFromGroupDirectionX: Single; stdcall;
var
  TagGameObject: TXGameObject;
  Direction: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Direction := TagGameObject.GetVirtualDirectionFromGroup;
    Result := Direction[0];
  end;
end;
{ @end $64CDCC }

{ @routine $64CE00 DScriptGetGameObjectMyFromGroupDirectionY }
function DScriptGetGameObjectMyFromGroupDirectionY: Single; stdcall;
var
  TagGameObject: TXGameObject;
  Direction: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Direction := TagGameObject.GetVirtualDirectionFromGroup;
    Result := Direction[1];
  end;
end;
{ @end $64CE00 }

{ @routine $64CE34 DScriptGetGameObjectMyFromGroupDirectionZ }
function DScriptGetGameObjectMyFromGroupDirectionZ: Single; stdcall;
var
  TagGameObject: TXGameObject;
  Direction: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Direction := TagGameObject.GetVirtualDirectionFromGroup;
    Result := Direction[2];
  end;
end;
{ @end $64CE34 }

{ @routine $64CE68 DScriptGetGameObjectBoolValueByHandle }
function DScriptGetGameObjectBoolValueByHandle(gohandle: Integer; const key: AnsiString): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetBoolValue(key)
  else
    Result := False;
end;
{ @end $64CE68 }

{ @routine $64CE98 DScriptSetGameObjectBoolValueByHandle }
procedure DScriptSetGameObjectBoolValueByHandle(gohandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetBoolValue(key, value);
end;
{ @end $64CE98 }

{ @routine $64CEC8 DScriptSetGameObjectValueIndByHandle }
procedure DScriptSetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetValueByInd(index, value);
end;
{ @end $64CEC8 }

{ @routine $64CEF8 DScriptGetGameObjectValueIndByHandle }
function DScriptGetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetValueByInd(index)
  else
    Result := '';
end;
{ @end $64CEF8 }

{ @routine $64CF34 DScriptGetGameObjectIntValueIndByHandle }
function DScriptGetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    Result := GameObject.GetStateMachine.GetIntValueByInd(index)
  else
    Result := 0;
end;
{ @end $64CF34 }

{ @routine $64CF70 DScriptSetGameObjectIntValueIndByHandle }
procedure DScriptSetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetStateMachineEnabled then
    GameObject.GetStateMachine.SetIntValueByInd(index, value);
end;
{ @end $64CF70 }

{ @routine $64CFAC DScriptGetGameObjectFloatValueIndByHandle }
function DScriptGetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetFloatValueByInd(index)
  else
    Result := 0;
end;
{ @end $64CFAC }

{ @routine $64CFE8 DScriptSetGameObjectFloatValueIndByHandle }
procedure DScriptSetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $64CFE8 }

{ @routine $64D018 DScriptGetGameObjectBoolValueIndByHandle }
function DScriptGetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetBoolValueByInd(index)
  else
    Result := False;
end;
{ @end $64D018 }

{ @routine $64D048 DScriptSetGameObjectBoolValueIndByHandle }
procedure DScriptSetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $64D048 }

{ @routine $64D078 DScriptGetGameObjectKeyNameIndByHandle }
function DScriptGetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetNameByInd(index)
  else
    Result := '';
end;
{ @end $64D078 }

{ @routine $64D0B4 DScriptSetGameObjectKeyNameIndByHandle }
procedure DScriptSetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetNameByInd(index, name);
end;
{ @end $64D0B4 }

{ @routine $64D0E4 DScriptGetGameObjectMyBoolValue }
function DScriptGetGameObjectMyBoolValue(const key: AnsiString): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetBoolValue(key)
  else
    Result := False;
end;
{ @end $64D0E4 }

{ @routine $64D114 DScriptSetGameObjectMyBoolValue }
procedure DScriptSetGameObjectMyBoolValue(const key: AnsiString; value: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetBoolValue(key, value);
end;
{ @end $64D114 }

{ @routine $64D144 DScriptSetGameObjectMyValueInd }
procedure DScriptSetGameObjectMyValueInd(index: Integer; const value: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetValueByInd(index, value);
end;
{ @end $64D144 }

{ @routine $64D174 DScriptGetGameObjectMyValueInd }
function DScriptGetGameObjectMyValueInd(index: Integer): AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetValueByInd(index)
  else
    Result := '';
end;
{ @end $64D174 }

{ @routine $64D1B0 DScriptGetGameObjectMyIntValueInd }
function DScriptGetGameObjectMyIntValueInd(index: Integer): Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and TagGameObject.GetStateMachineEnabled then
    Result := TagGameObject.GetStateMachine.GetIntValueByInd(index)
  else
    Result := 0;
end;
{ @end $64D1B0 }

{ @routine $64D1F4 DScriptSetGameObjectMyIntValueInd }
procedure DScriptSetGameObjectMyIntValueInd(index: Integer; value: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and TagGameObject.GetStateMachineEnabled then
    TagGameObject.GetStateMachine.SetIntValueByInd(index, value);
end;
{ @end $64D1F4 }

{ @routine $64D238 DScriptGetGameObjectMyFloatValueInd }
function DScriptGetGameObjectMyFloatValueInd(index: Integer): Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetFloatValueByInd(index)
  else
    Result := 0;
end;
{ @end $64D238 }

{ @routine $64D274 DScriptSetGameObjectMyFloatValueInd }
procedure DScriptSetGameObjectMyFloatValueInd(index: Integer; value: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $64D274 }

{ @routine $64D2A4 DScriptGetGameObjectMyBoolValueInd }
function DScriptGetGameObjectMyBoolValueInd(index: Integer): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetBoolValueByInd(index)
  else
    Result := False;
end;
{ @end $64D2A4 }

{ @routine $64D2D4 DScriptSetGameObjectMyBoolValueInd }
procedure DScriptSetGameObjectMyBoolValueInd(index: Integer; value: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $64D2D4 }

{ @routine $64D304 DScriptGetGameObjectMyKeyNameInd }
function DScriptGetGameObjectMyKeyNameInd(index: Integer): AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetNameByInd(index)
  else
    Result := '';
end;
{ @end $64D304 }

{ @routine $64D340 DScriptSetGameObjectMyKeyNameInd }
procedure DScriptSetGameObjectMyKeyNameInd(index: Integer; const name: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetNameByInd(index, name);
end;
{ @end $64D340 }

{ @routine $64D370 DScriptGetGameObjectMyCollidedStateName }
function DScriptGetGameObjectMyCollidedStateName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCollidedStateName
  else
    Result := '';
end;
{ @end $64D370 }

{ @routine $64D3A4 DScriptSetGameObjectMyCollidedStateName }
procedure DScriptSetGameObjectMyCollidedStateName(const statename: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetCollidedStateName(statename);
end;
{ @end $64D3A4 }

{ @routine $64D3CC DScriptGetGameObjectCollidedStateNameByHandle }
function DScriptGetGameObjectCollidedStateNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCollidedStateName
  else
    Result := '';
end;
{ @end $64D3CC }

{ @routine $64D400 DScriptSetGameObjectCollidedStateNameByHandle }
procedure DScriptSetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetCollidedStateName(statename);
end;
{ @end $64D400 }

{ @routine $64D420 DScriptGetGameObjectMyUncollidedStateName }
function DScriptGetGameObjectMyUncollidedStateName: AnsiString; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetUncollidedStateName
  else
    Result := '';
end;
{ @end $64D420 }

{ @routine $64D454 DScriptSetGameObjectMyUncollidedStateName }
procedure DScriptSetGameObjectMyUncollidedStateName(const statename: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetUncollidedStateName(statename);
end;
{ @end $64D454 }

{ @routine $64D47C DScriptGetGameObjectUncollidedStateNameByHandle }
function DScriptGetGameObjectUncollidedStateNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetUncollidedStateName
  else
    Result := '';
end;
{ @end $64D47C }

{ @routine $64D4B0 DScriptSetGameObjectUncollidedStateNameByHandle }
procedure DScriptSetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetUncollidedStateName(statename);
end;
{ @end $64D4B0 }

{ @routine $64D4D0 DScriptGetGameObjectMyCollisionExecAsFunc }
function DScriptGetGameObjectMyCollisionExecAsFunc: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := (TagGameObject <> nil) and TagGameObject.GetCollisionExecAsFunc;
end;
{ @end $64D4D0 }

{ @routine $64D4F8 DScriptSetGameObjectMyCollisionExecAsFunc }
procedure DScriptSetGameObjectMyCollisionExecAsFunc(val: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetCollisionExecAsFunc(val);
end;
{ @end $64D4F8 }

{ @routine $64D520 DScriptGetGameObjectCollisionExecAsFuncByHandle }
function DScriptGetGameObjectCollisionExecAsFuncByHandle(hnd: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  Result := (Obj <> nil) and Obj.GetCollisionExecAsFunc;
end;
{ @end $64D520 }

{ @routine $64D550 DScriptSetGameObjectCollisionExecAsFuncByHandle }
procedure DScriptSetGameObjectCollisionExecAsFuncByHandle(hnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
    GameObject.SetCollisionExecAsFunc(val);
end;
{ @end $64D550 }

{ @routine $64D570 DScriptGetGameObjectVarsCountByHandle }
function DScriptGetGameObjectVarsCountByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetVariablesCount
  else
    Result := 0;
end;
{ @end $64D570 }

{ @routine $64D59C DScriptGetGameObjectMyVarsCount }
function DScriptGetGameObjectMyVarsCount: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetVariablesCount
  else
    Result := 0;
end;
{ @end $64D59C }

{ @routine $64D5C4 DScriptSetGameObjectVarsCountByHandle }
procedure DScriptSetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetStateMachine.SetVariablesCount(count);
end;
{ @end $64D5C4 }

{ @routine $64D5F0 DScriptSetGameObjectMyVarsCount }
procedure DScriptSetGameObjectMyVarsCount(count: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.GetStateMachine.SetVariablesCount(count);
end;
{ @end $64D5F0 }

{ @routine $64D61C DScriptGetGameObjectPlayerHandleByHandle }
function DScriptGetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := PlayerObjToScriptHandleCached(GameObject.FOwnerPlayer)
  else
    Result := 0;
end;
{ @end $64D61C }

{ @routine $64D640 DScriptGetGameObjectMyStateCollisionObject }
function DScriptGetGameObjectMyStateCollisionObject: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := GameObjectObjToScriptHandleCached(TagGameObject.FLastCollisionOther)
  else
    Result := 0;
end;
{ @end $64D640 }

{ @routine $64D664 DScriptGetGameObjectStateCollisionObjectByHandle }
function DScriptGetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandleCached(GameObject.FLastCollisionOther)
  else
    Result := 0;
end;
{ @end $64D664 }

{ @routine $64D688 DScriptSetGameObjectStateCollisionObjectByHandle }
procedure DScriptSetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Other: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Other := DMScript.GetGameObjectByHandle(goscohandle);
  if GameObject <> nil then
    GameObject.FLastCollisionOther := Other;
end;
{ @end $64D688 }

{ @routine $64D6B8 DScriptGetGameObjectMyCollisionRadius }
function DScriptGetGameObjectMyCollisionRadius: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCollisionRadius
  else
    Result := 0;
end;
{ @end $64D6B8 }

{ @routine $64D6E8 DScriptGetGameObjectCollisionRadiusByHandle }
function DScriptGetGameObjectCollisionRadiusByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCollisionRadius
  else
    Result := 0;
end;
{ @end $64D6E8 }

{ @routine $64D718 DScriptGetGameObjectVisibleByHandle }
function DScriptGetGameObjectVisibleByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FVisible
  else
    Result := False;
end;
{ @end $64D718 }

{ @routine $64D738 DScriptSetGameObjectVisibleByHandle }
procedure DScriptSetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetVisible(visible);
end;
{ @end $64D738 }

{ @routine $64D758 DScriptSetGameObjectMyChildVisibleByBaseName }
procedure DScriptSetGameObjectMyChildVisibleByBaseName(const basename: AnsiString; visible: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  Index: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    for Index := 0 to TagGameObject.CountChildGameObject - 1 do
      if SameText(TXGameObject(TagGameObject.GetChildGameObject(Index)).GetBaseName, basename) then
      begin
        TagGameObject.GetChildGameObject(Index).SetVisible(visible);
        Break;
      end;
end;
{ @end $64D758 }

{ @routine $64D804 DScriptSetGameObjectMyVisible }
procedure DScriptSetGameObjectMyVisible(visible: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetVisible(visible);
end;
{ @end $64D804 }

{ @routine $64D82C DScriptGetGameObjectMyVisible }
function DScriptGetGameObjectMyVisible: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FVisible
  else
    Result := False;
end;
{ @end $64D82C }

{ @routine $64D84C DScriptGetGameObjectMyCollisionDetection }
function DScriptGetGameObjectMyCollisionDetection: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := TXSpaceChild(TagGameObject.FSpatialData).FCollisionEnabled;
  end
  else Result := False;
end;
{ @end $64D84C }

{ @routine $64D874 DScriptSetGameObjectMyCollisionDetection }
procedure DScriptSetGameObjectMyCollisionDetection(collisiondetection: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TXSpaceChild(TagGameObject.FSpatialData).SetCollisionDetection(collisiondetection);
end;
{ @end $64D874 }

{ @routine $64D8A4 DScriptGetGameObjectCollisionDetectionByHandle }
function DScriptGetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := TXSpaceChild(GameObject.FSpatialData).FCollisionEnabled
  else
    Result := False;
end;
{ @end $64D8A4 }

{ @routine $64D8CC DScriptSetGameObjectCollisionDetectionByHandle }
procedure DScriptSetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    TXSpaceChild(GameObject.FSpatialData).SetCollisionDetection(collisiondetection);
end;
{ @end $64D8CC }

{ @routine $64D8F4 DScriptGetGameObjectMyIsObservationRotatingEnd }
function DScriptGetGameObjectMyIsObservationRotatingEnd: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.IsObservationRotatingEnd
  else
    Result := False;
end;
{ @end $64D8F4 }

{ @routine $64D91C DScriptGetGameObjectIsObservationRotatingEndByHandle }
function DScriptGetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.IsObservationRotatingEnd
  else
    Result := False;
end;
{ @end $64D91C }

{ @routine $64D944 DScriptGetGameObjectMyIsEndPointIndex }
function DScriptGetGameObjectMyIsEndPointIndex: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.IsEndPointIndex
  else
    Result := False;
end;
{ @end $64D944 }

{ @routine $64D96C DScriptGetGameObjectIsEndPointIndexByHandle }
function DScriptGetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.IsEndPointIndex
  else
    Result := False;
end;
{ @end $64D96C }

{ @routine $64D994 DScriptGetGameObjectStateMachineEnabledByHandle }
function DScriptGetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachineEnabled
  else
    Result := False;
end;
{ @end $64D994 }

{ @routine $64D9B8 DScriptSetGameObjectMyCollisionRadius }
function DScriptSetGameObjectMyCollisionRadius(r: Single): Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.SetCollisionRadius(r);
  end;
end;
{ @end $64D9B8 }

{ @routine $64D9E4 DScriptSetGameObjectCollisionRadiusByHandle }
procedure DScriptSetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetCollisionRadius(r);
end;
{ @end $64D9E4 }

{ @routine $64DA04 DScriptGetGameObjectTrackPointCoordsByIndexByHandle }
procedure DScriptGetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Position: TAffineVector;
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (index > -1) and (index < GameObject.FMoveData.GetPointCount) then
  begin
    Position := GameObject.FMoveData.GetPointsInfo(index).Position;
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end;
end;
{ @end $64DA04 }

{ @routine $64DA78 DScriptGetGameObjectMyTrackPointCoordsByIndex }
procedure DScriptGetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  PointIndex: Integer;
  Position: TAffineVector;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    PointIndex := index;
    if (PointIndex > -1) and (PointIndex < TagGameObject.FMoveData.GetPointCount) then
    begin
      Position := TagGameObject.FMoveData.GetPointsInfo(PointIndex).Position;
      x := Position[0];
      y := Position[1];
      z := Position[2];
    end;
  end;
end;
{ @end $64DA78 }

{ @routine $64DAF8 DScriptGetGameObjectMyAutoOffset }
function DScriptGetGameObjectMyAutoOffset: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetAutoRayCast;
end;
{ @end $64DAF8 }

{ @routine $64DB1C DScriptSetGameObjectMyAutoOffset }
procedure DScriptSetGameObjectMyAutoOffset(autooffset: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetAutoRayCast(autooffset);
end;
{ @end $64DB1C }

{ @routine $64DB44 DScriptGetGameObjectAutoOffsetByHandle }
function DScriptGetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetAutoRayCast
  else
    Result := True;
end;
{ @end $64DB44 }

{ @routine $64DB68 DScriptSetGameObjectAutoOffsetByHandle }
procedure DScriptSetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetAutoRayCast(autooffset);
end;
{ @end $64DB68 }

{ @routine $64DB88 DScriptGetGameObjectMyTrackPointAutoChangeDirection }
function DScriptGetGameObjectMyTrackPointAutoChangeDirection: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := TagGameObject.FMoveData.FArrowAutoChangeDirection;
  end;
end;
{ @end $64DB88 }

{ @routine $64DBB4 DScriptSetGameObjectMyArrowAutoChangeDir }
function DScriptSetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FMoveData.FArrowAutoChangeDirection := arrowautochangedir;
  end;
end;
{ @end $64DBB4 }

{ @routine $64DBE8 DScriptGetGameObjectMyFeedBackPlayed }
function DScriptGetGameObjectMyFeedBackPlayed: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if (TagGameObject <> nil) and (TagGameObject.FAnimationController.Blend <> nil) then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
end;
{ @end $64DBE8 }

{ @routine $64DC14 DScriptGetGameObjectFeedBackPlayedByHandle }
function DScriptGetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FAnimationController.Blend <> nil) then
    Result := True
  else
    Result := False;
end;
{ @end $64DC14 }

{ @routine $64DC40 DScriptGetGameObjectMyIsGreenPointIndex }
function DScriptGetGameObjectMyIsGreenPointIndex: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.IsGreenPointIndex
  else
    Result := False;
end;
{ @end $64DC40 }

{ @routine $64DC68 DScriptGetGameObjectIsGreenPointIndexByHandle }
function DScriptGetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.IsGreenPointIndex
  else
    Result := False;
end;
{ @end $64DC68 }

{ @routine $64DC90 DScriptGetGameObjectMyIsStartPointIndex }
function DScriptGetGameObjectMyIsStartPointIndex: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.IsStartPointIndex
  else
    Result := False;
end;
{ @end $64DC90 }

{ @routine $64DCB8 DScriptGetGameObjectIsStartPointIndexByHandle }
function DScriptGetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.IsStartPointIndex
  else
    Result := False;
end;
{ @end $64DCB8 }

{ @routine $64DCE0 DScriptGetGameObjectMyEnemyInCollisionList }
function DScriptGetGameObjectMyEnemyInCollisionList: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetEnemyInCollisionList
  else
    Result := False;
end;
{ @end $64DCE0 }

{ @routine $64DD04 DScriptGetGameObjectEnemyInCollisionListByHandle }
function DScriptGetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetEnemyInCollisionList
  else
    Result := False;
end;
{ @end $64DD04 }

{ @routine $64DD28 DScriptGetGameObjectMyPositionInWater }
function DScriptGetGameObjectMyPositionInWater: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetPositionInWater
  else
    Result := False;
end;
{ @end $64DD28 }

{ @routine $64DD4C DScriptGetGameObjectPositionInWaterByHandle }
function DScriptGetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetPositionInWater
  else
    Result := False;
end;
{ @end $64DD4C }

{ @routine $64DD70 DScriptGetGameObjectMyDepthUnderWater }
function DScriptGetGameObjectMyDepthUnderWater: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := TagGameObject.GetDepthUnderWater;
  end
  else Result := -1;
end;
{ @end $64DD70 }

{ @routine $64DDA0 DScriptGetGameObjectDepthUnderWaterByHandle }
function DScriptGetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetDepthUnderWater
  else
    Result := -1.0;
end;
{ @end $64DDA0 }

{ @routine $64DDD0 DScriptGetGameObjectCollidedMySTOCountByHandle }
function DScriptGetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCollidesSTOCounter
  else
    Result := 0;
end;
{ @end $64DDD0 }

{ @routine $64DDF4 DScriptGetGameObjectMyCollidedMySTOCount }
function DScriptGetGameObjectMyCollidedMySTOCount: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCollidesSTOCounter
  else
    Result := 0;
end;
{ @end $64DDF4 }

{ @routine $64DE18 DScriptGetGameObjectCollidedFrontFriendsCountByHandle }
function DScriptGetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCollidesFrontFriendCounter
  else
    Result := 0;
end;
{ @end $64DE18 }

{ @routine $64DE3C DScriptGetGameObjectMyCollidedFrontFriendsCount }
function DScriptGetGameObjectMyCollidedFrontFriendsCount: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetCollidesFrontFriendCounter
  else
    Result := 0;
end;
{ @end $64DE3C }

{ @routine $64DE60 DScriptSetGameObjectMyRuleCollidedExecFr }
procedure DScriptSetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetCollidedExecRQFr(TXCollidedExecRQ(cerq));
      TagGameObject.SetCollidedExecRQFOVFr(fov);
      TagGameObject.SetCollidedExecMMNoneFr(bignoremovemode);
    end;
end;
{ @end $64DE60 }

{ @routine $64DEAC DScriptSetGameObjectMyRuleCollidedExecEn }
procedure DScriptSetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetCollidedExecRQEn(TXCollidedExecRQ(cerq));
      TagGameObject.SetCollidedExecRQFOVEn(fov);
      TagGameObject.SetCollidedExecMMNoneEn(bignoremovemode);
    end;
end;
{ @end $64DEAC }

{ @routine $64DEF8 DScriptSetGameObjectMyRuleCollidedExecNl }
procedure DScriptSetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetCollidedExecRQNl(TXCollidedExecRQ(cerq));
      TagGameObject.SetCollidedExecRQFOVNl(fov);
      TagGameObject.SetCollidedExecMMNoneNl(bignoremovemode);
    end;
end;
{ @end $64DEF8 }

{ @routine $64DF44 DScriptSetGameObjectRuleCollidedExecFrByHandle }
procedure DScriptSetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetCollidedExecRQFr(TXCollidedExecRQ(cerq));
      GameObject.SetCollidedExecRQFOVFr(fov);
      GameObject.SetCollidedExecMMNoneFr(bignoremovemode);
    end;
end;
{ @end $64DF44 }

{ @routine $64DF80 DScriptSetGameObjectRuleCollidedExecEnByHandle }
procedure DScriptSetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetCollidedExecRQEn(TXCollidedExecRQ(cerq));
      GameObject.SetCollidedExecRQFOVEn(fov);
      GameObject.SetCollidedExecMMNoneEn(bignoremovemode);
    end;
end;
{ @end $64DF80 }

{ @routine $64DFBC DScriptSetGameObjectRuleCollidedExecNlByHandle }
procedure DScriptSetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetCollidedExecRQNl(TXCollidedExecRQ(cerq));
      GameObject.SetCollidedExecRQFOVNl(fov);
      GameObject.SetCollidedExecMMNoneNl(bignoremovemode);
    end;
end;
{ @end $64DFBC }

{ @routine $64DFF8 DScriptSetGameObjectMyRuleUnCollidedExecFr }
procedure DScriptSetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetUnCollidedExecRQFr(TXCollidedExecRQ(cerq));
      TagGameObject.SetUnCollidedExecRQFOVFr(fov);
      TagGameObject.SetUnCollidedExecMMNoneFr(bignoremovemode);
    end;
end;
{ @end $64DFF8 }

{ @routine $64E044 DScriptSetGameObjectMyRuleUnCollidedExecEn }
procedure DScriptSetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetUnCollidedExecRQEn(TXCollidedExecRQ(cerq));
      TagGameObject.SetUnCollidedExecRQFOVEn(fov);
      TagGameObject.SetUnCollidedExecMMNoneEn(bignoremovemode);
    end;
end;
{ @end $64E044 }

{ @routine $64E090 DScriptSetGameObjectMyRuleUnCollidedExecNl }
procedure DScriptSetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.SetUnCollidedExecRQNl(TXCollidedExecRQ(cerq));
      TagGameObject.SetUnCollidedExecRQFOVNl(fov);
      TagGameObject.SetUnCollidedExecMMNoneNl(bignoremovemode);
    end;
end;
{ @end $64E090 }

{ @routine $64E0DC DScriptSetGameObjectRuleUnCollidedExecFrByHandle }
procedure DScriptSetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetUnCollidedExecRQFr(TXCollidedExecRQ(cerq));
      GameObject.SetUnCollidedExecRQFOVFr(fov);
      GameObject.SetUnCollidedExecMMNoneFr(bignoremovemode);
    end;
end;
{ @end $64E0DC }

{ @routine $64E118 DScriptSetGameObjectRuleUnCollidedExecEnByHandle }
procedure DScriptSetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetUnCollidedExecRQEn(TXCollidedExecRQ(cerq));
      GameObject.SetUnCollidedExecRQFOVEn(fov);
      GameObject.SetUnCollidedExecMMNoneEn(bignoremovemode);
    end;
end;
{ @end $64E118 }

{ @routine $64E154 DScriptSetGameObjectRuleUnCollidedExecNlByHandle }
procedure DScriptSetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Single; bignoremovemode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.SetUnCollidedExecRQNl(TXCollidedExecRQ(cerq));
      GameObject.SetUnCollidedExecRQFOVNl(fov);
      GameObject.SetUnCollidedExecMMNoneNl(bignoremovemode);
    end;
end;
{ @end $64E154 }

{ @routine $64E190 DScriptSetGameObjectMyExecuteStateCollidedGameObjects }
procedure DScriptSetGameObjectMyExecuteStateCollidedGameObjects(const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  Machine: TXStateMachine;
  Name: AnsiString;
  StateIndex: Integer;
  GameObject, Other: TXGameObject;
  I: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  GameObject := TagGameObject;
  if TagGameObject <> nil then
  begin
    StateIndex := -1;
    Name := state;
    for I := GameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GameObject.GetCollidedObject(I));
      if Other.GetStateMachineEnabled and Other.GetStateMachineActive then
      begin
        Machine := Other.FObjectData.FStateMachine.FStateMachine;
        if not SameText(Machine.StateNameByIndex(StateIndex), Name) then StateIndex := Machine.IndexOfState(Name);
        Other.FLastCollisionOther := GameObject;
        Other.ExecuteStateByIndex(StateIndex);
      end;
    end;
  end;
end;
{ @end $64E190 }

{ @routine $64E290 DScriptSetGameObjectExecuteStateCollidedGameObjectsByHandle }
procedure DScriptSetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: AnsiString); stdcall;
var
  Machine: TXStateMachine;
  Name: AnsiString;
  StateIndex: Integer;
  GameObject, Other: TXGameObject;
  I: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    StateIndex := -1;
    Name := state;
    for I := GameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GameObject.GetCollidedObject(I));
      if Other.GetStateMachineEnabled and Other.GetStateMachineActive then
      begin
        Machine := Other.FObjectData.FStateMachine.FStateMachine;
        if not SameText(Machine.StateNameByIndex(StateIndex), Name) then StateIndex := Machine.IndexOfState(Name);
        Other.FLastCollisionOther := GameObject;
        Other.ExecuteStateByIndex(StateIndex);
      end;
    end;
  end;
end;
{ @end $64E290 }

{ @routine $64E388 DScriptSetGameObjectLODActorIndexByHandle }
procedure DScriptSetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetLibActorIndex(index);
end;
{ @end $64E388 }

{ @routine $64E3A8 DScriptSetGameObjectMyLODActorIndex }
procedure DScriptSetGameObjectMyLODActorIndex(index: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  ActorIndex: Integer; { The native callback reads an uninitialized local. }
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.SetLibActorIndex(ActorIndex);
  end;
end;
{ @end $64E3A8 }

{ @routine $64E3D0 DScriptGetGameObjectSelectionSizeByHandle }
function DScriptGetGameObjectSelectionSizeByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then
  begin
    if GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FSelection) then
      Result := GameObject.FObjectData.FSelection.FSelectionSize * GameObject.FScale.FCoords[0];
  end;
end;
{ @end $64E3D0 }

{ @routine $64E424 DScriptGameObjectPFXDisabledIfOwnerInvisibleByHandle }
procedure DScriptGameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; disabledifownerinvisible: Boolean); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FDisabledIfOwnerInvisible := disabledifownerinvisible;
    end;
end;
{ @end $64E424 }

{ @routine $64E478 DScriptGameObjectEffectBehaviourByHandle }
function DScriptGameObjectEffectBehaviourByHandle(gohandle: Integer; const key: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Index := GameObject.Effects.IndexOfName(key);
    if Index >= 0 then Result := GameObjectObjToScriptHandle(GameObject.Effects.GetEffect(Index));
  end;
end;
{ @end $64E478 }

{ @routine $64E4C4 DScriptGameObjectPFXEffectScaleByHandle }
procedure DScriptGameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; effectscale: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).SetEffectScale(effectscale);
    end;
end;
{ @end $64E4C4 }

{ @routine $64E51C DScriptGameObjectPFXRotationDispersionByHandle }
procedure DScriptGameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; rotationdispersion: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FRotationDispersion := rotationdispersion;
    end;
end;
{ @end $64E51C }

{ @routine $64E570 DScriptMyGameObjectPFXDisabledIfOwnerInvisible }
procedure DScriptMyGameObjectPFXDisabledIfOwnerInvisible(const managername: AnsiString; const key: AnsiString; disabledifownerinvisible: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FDisabledIfOwnerInvisible := disabledifownerinvisible;
    end;
end;
{ @end $64E570 }

{ @routine $64E5CC DScriptMyGameObjectPFXEffectScale }
procedure DScriptMyGameObjectPFXEffectScale(const managername: AnsiString; const key: AnsiString; effectscale: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).SetEffectScale(effectscale);
    end;
end;
{ @end $64E5CC }

{ @routine $64E62C DScriptMyGameObjectPFXRotationDispersion }
procedure DScriptMyGameObjectPFXRotationDispersion(const managername: AnsiString; const key: AnsiString; rotationdispersion: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FRotationDispersion := rotationdispersion;
    end;
end;
{ @end $64E62C }

{ @routine $64E688 DScriptGetGameObjectHandleByCustomName }
function DScriptGetGameObjectHandleByCustomName(const name: AnsiString; plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
    Result := GameObjectObjToScriptHandle(Player.GetGameObjectByCustomName(name))
  else
    Result := 0;
end;
{ @end $64E688 }

{ @routine $64E6B4 DScriptGetGameObjectHandleByIndex }
function DScriptGetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
    Result := GameObjectObjToScriptHandle(Player.GetGameObject(index))
  else
    Result := 0;
end;
{ @end $64E6B4 }

{ @routine $64E6E0 DScriptGetGameObjectIndexByHandle }
function DScriptGetGameObjectIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := TXPlayer(GameObject.FOwnerPlayer).IndexOfGameObject(GameObject)
  else
    Result := -1;
end;
{ @end $64E6E0 }

{ @routine $64E70C DScriptMyGameObjectPFXSrcLibCreate }
procedure DScriptMyGameObjectPFXSrcLibCreate(const libsourcename: AnsiString; const key: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    DMScript.FProject.Resources.FPFXSourceLibrary.GetOrCreateEffect(TagGameObject, libsourcename, key);
  end;
end;
{ @end $64E70C }

{ @routine $64E74C DScriptGameObjectPFXSrcLibCreateByHandle }
procedure DScriptGameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: AnsiString; const key: AnsiString); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    DMScript.FProject.Resources.FPFXSourceLibrary.GetOrCreateEffect(Obj, libsourcename, key);
  end;
end;
{ @end $64E74C }

{ @routine $64E788 DScriptGameObjectPFXScaleByHandle }
procedure DScriptGameObjectPFXScaleByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; x: Single; y: Single; z: Single); stdcall;
var
  Obj: TXGameObject;
  Effect: TOSWObjectEffect;
  ScaleX, ScaleY, ScaleZ: Single;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(Obj, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(Effect, TOSWSourcePFXEffect) then
    {$ELSE}
    if Effect is TOSWSourcePFXEffect then
    {$ENDIF}
    begin
      ScaleX := x;
      ScaleY := y;
      ScaleZ := z;
      TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FInitialPosition.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[2] * ScaleZ);

      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[2] * ScaleZ);

      TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FInitialVelocity.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[2] * ScaleZ);
      TOSWSourcePFXEffect(Effect).FVelocityDispersion :=
        (ScaleX + ScaleY + ScaleZ) * TOSWSourcePFXEffect(Effect).FVelocityDispersion / 3;
    end;
  end;
end;
{ @end $64E788 }

{ @routine $64E8A4 DScriptMyGameObjectPFXScale }
procedure DScriptMyGameObjectPFXScale(const managername: AnsiString; const key: AnsiString; x: Single; y: Single; z: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
  ScaleX, ScaleY, ScaleZ: Single;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(Effect, TOSWSourcePFXEffect) then
    {$ELSE}
    if Effect is TOSWSourcePFXEffect then
    {$ENDIF}
    begin
      ScaleX := x;
      ScaleY := y;
      ScaleZ := z;
      TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FInitialPosition.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FInitialPosition.FCoords[2] * ScaleZ);

      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FPositionDispersionRange.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FPositionDispersionRange.FCoords[2] * ScaleZ);

      TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[0] :=
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[0] * ScaleX;
      TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[1] :=
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[1] * ScaleY;
      TOSWSourcePFXEffect(Effect).FInitialVelocity.SetCoordinate(2,
        TOSWSourcePFXEffect(Effect).FInitialVelocity.FCoords[2] * ScaleZ);
      TOSWSourcePFXEffect(Effect).FVelocityDispersion :=
        (ScaleX + ScaleY + ScaleZ) * TOSWSourcePFXEffect(Effect).FVelocityDispersion / 3;
    end;
  end;
end;
{ @end $64E8A4 }

{ @routine $64E9C4 DScriptGameObjectPFXIsCreatedHandle }
function DScriptGameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString): Boolean; stdcall;
var
  GameObject: TXGameObject;
  PFXItem: TXPFXItem;
begin
  Result := False;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    PFXItem := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
    if PFXItem <> nil then
      if PFXItem.PFXType = pfxPerlin then
        Result := GetSourcePFX(GameObject, key) <> nil
      else
        if PFXItem.PFXType = pfxFire then
          Result := GetFireFX(GameObject, key) <> nil
        else
          if PFXItem.PFXType = pfxTracer then
            Result := GetTracerFX(GameObject, key) <> nil
          else
            if PFXItem.PFXType = pfxThor then
              Result := GetThorFX(GameObject, key) <> nil
            else
              if PFXItem.PFXType = pfxFountain then
                Result := GetFountainFX(GameObject, key) <> nil
              else
                if PFXItem.PFXType = pfxTrail then
                  Result := GetTrailFX(GameObject, key) <> nil
                else
                  if PFXItem.PFXType = pfxAtmosphere then
                    Result := GetAtmosphereFX(GameObject, key) <> nil
                  else
                    if PFXItem.PFXType = pfxSprite then
                      Result := GetSpriteFX(GameObject, key) <> nil
                    else
                      if PFXItem.PFXType = pfxAnimatedSprite then
                        Result := GetAnimatedSpriteFX(GameObject, key) <> nil;
  end;
end;
{ @end $64E9C4 }

{ @routine $64EB18 DScriptMyGameObjectPFXIsCreated }
function DScriptMyGameObjectPFXIsCreated(const managername: AnsiString; const key: AnsiString): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
  PFXItem: TXPFXItem;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := False;
  if TagGameObject <> nil then
  begin
    PFXItem := DMScript.FProject.Resources.FParticleFX.GetItemsByName(managername);
    if PFXItem <> nil then
      if PFXItem.PFXType = pfxPerlin then
        Result := GetSourcePFX(TagGameObject, key) <> nil
      else
        if PFXItem.PFXType = pfxFire then
          Result := GetFireFX(TagGameObject, key) <> nil
        else
          if PFXItem.PFXType = pfxTracer then
            Result := GetTracerFX(TagGameObject, key) <> nil
          else
            if PFXItem.PFXType = pfxThor then
              Result := GetThorFX(TagGameObject, key) <> nil
            else
              if PFXItem.PFXType = pfxFountain then
                Result := GetFountainFX(TagGameObject, key) <> nil
              else
                if PFXItem.PFXType = pfxTrail then
                  Result := GetTrailFX(TagGameObject, key) <> nil
                else
                  if PFXItem.PFXType = pfxAtmosphere then
                    Result := GetAtmosphereFX(TagGameObject, key) <> nil
                  else
                    if PFXItem.PFXType = pfxSprite then
                      Result := GetSpriteFX(TagGameObject, key) <> nil
                    else
                      if PFXItem.PFXType = pfxAnimatedSprite then
                        Result := GetAnimatedSpriteFX(TagGameObject, key) <> nil;
  end;
end;
{ @end $64EB18 }

{ @routine $64ECB0 DScriptGetGameObjectDirectionByHandle }
procedure DScriptGetGameObjectDirectionByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
  begin
    x := GameObject.FDirection.FCoords[0];
    y := GameObject.FDirection.FCoords[1];
    z := GameObject.FDirection.FCoords[2];
  end;
end;
{ @end $64ECB0 }

{ @routine $64ECE8 DScriptMyGameObjectPFXSetLifeTime }
procedure DScriptMyGameObjectPFXSetLifeTime(const managername: AnsiString; const key: AnsiString; lifetime: Single); stdcall;
var
  TagGameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(TagGameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FLifeTime := lifetime;
    end;
end;
{ @end $64ECE8 }

{ @routine $64ED44 DScriptGameObjectPFXSetLifeTimeByHandle }
procedure DScriptGameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; lifetime: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FLifeTime := lifetime;
    end;
end;
{ @end $64ED44 }

{ @routine $64ED98 DScriptGetGameObjectMyTileInPosition }
function DScriptGetGameObjectMyTileInPosition: Integer; stdcall;
var
  TagGameObject: TXGameObject;
  Tile: TXTileBlock;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Tile := TagGameObject.GetTileBlock;
    if Tile <> nil then Result := Tile.FLibMatIndex
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64ED98 }

{ @routine $64EDC4 DScriptGetGameObjectTileInPositionByHandle }
function DScriptGetGameObjectTileInPositionByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Tile: TXTileBlock;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Tile := GameObject.GetTileBlock;
    if Tile <> nil then Result := Tile.FLibMatIndex
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $64EDC4 }

{ @routine $64EDF0 DScriptSetGameObjectCollidedTagByHandle }
procedure DScriptSetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    GameObject.FCollidedTag := tag;
end;
{ @end $64EDF0 }

{ @routine $64EE14 DScriptGetGameObjectCollidedTagByHandle }
function DScriptGetGameObjectCollidedTagByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FCollidedTag
  else
    Result := 0;
end;
{ @end $64EE14 }

{ @routine $64EE38 DScriptGetGameObjectAnimationCycleIndexByName }
function DScriptGetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Result := GameObject.GetAnimationCyclesList.FindIndex(animname);
  end
  else Result := -1;
end;
{ @end $64EE38 }

{ @routine $64EE68 DScriptGetGameObjectAnimationCycleNameByIndex }
function DScriptGetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetAnimationCyclesList <> nil) and (animindex >= 0) and
    (animindex < GameObject.GetAnimationCyclesList.Count) then
    Result := GameObject.GetAnimationCyclesList.GetAnimationCycles(animindex).Name
  else Result := '';
end;
{ @end $64EE68 }

{ @routine $64EED0 DScriptGetGameObjectUniqueIdByHandle }
function DScriptGetGameObjectUniqueIdByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FUniqueId
  else
    Result := 0;
end;
{ @end $64EED0 }

{ @routine $64EEF4 DScriptGetGameObjectHandleByUniqueId }
function DScriptGetGameObjectHandleByUniqueId(uniqueid: Integer): Integer; stdcall;
begin
  Result := GameObjectObjToScriptHandle(DMScript.FProject.FPlayers.GetGameObjectByUniqID(uniqueid));
end;
{ @end $64EEF4 }

{ @routine $64EF10 DScriptClearGameObjectsUniqId }
procedure DScriptClearGameObjectsUniqId; stdcall;
begin
  DMScript.FProject.GetSpacePartition.ClearUniqList;
end;
{ @end $64EF10 }

{ @routine $64EF24 DScriptGameObjectMakeUniqId }
function DScriptGameObjectMakeUniqId(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := DMScript.FProject.GetSpacePartition.AddGameObjectToUniqList(GameObject)
  else
    Result := 0;
end;
{ @end $64EF24 }

{ @routine $64EF58 DScriptGetGameObjectRaceNameByHandle }
function DScriptGetGameObjectRaceNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetRaceName
  else
    Result := '';
end;
{ @end $64EF58 }

{ @routine $64EF8C DScriptSetGameObjectMyStatesTag }
procedure DScriptSetGameObjectMyStatesTag(astatestag: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.SetTagStates(astatestag);
end;
{ @end $64EF8C }

{ @routine $64EFB4 DScriptSetGameObjectStatesTagByHandle }
procedure DScriptSetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    GameObject.SetTagStates(astatestag);
end;
{ @end $64EFB4 }

{ @routine $64EFD4 DScriptSetGameObjectMyStatesTagDirect }
procedure DScriptSetGameObjectMyStatesTagDirect(statestag: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FStatesTagDirect := statestag;
end;
{ @end $64EFD4 }

{ @routine $64EFFC DScriptSetGameObjectStatesTagDirectByHandle }
procedure DScriptSetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohnd);
  if GameObject <> nil then
    GameObject.FStatesTagDirect := statestag;
end;
{ @end $64EFFC }

{ @routine $64F020 DScriptGetGameObjectMyStatesTag }
function DScriptGetGameObjectMyStatesTag: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FStatesTagDirect
  else
    Result := 0;
end;
{ @end $64F020 }

{ @routine $64F044 DScriptGetGameObjectStatesTagByHandle }
function DScriptGetGameObjectStatesTagByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FStatesTagDirect
  else
    Result := 0;
end;
{ @end $64F044 }

{ @routine $64F068 DScriptGetGameObjectMyPrevStatesTag }
function DScriptGetGameObjectMyPrevStatesTag: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FPrevStatesTag
  else
    Result := 0;
end;
{ @end $64F068 }

{ @routine $64F08C DScriptGetGameObjectPrevStatesTagByHandle }
function DScriptGetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := GameObject.FPrevStatesTag
  else
    Result := 0;
end;
{ @end $64F08C }

{ @routine $64F0B0 DScriptGetGameObjectMyStatesTagForceUpdate }
function DScriptGetGameObjectMyStatesTagForceUpdate: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := gotuTagStates in TagGameObject.FStateChanges;
    Exit;
  end;
  Result := False;
end;
{ @end $64F0B0 }

{ @routine $64F0D8 DScriptGetGameObjectStatesTagForceUpdateByHandle }
function DScriptGetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohandle);
  if GameObject <> nil then
    Result := gotuTagStates in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F0D8 }

{ @routine $64F100 DScriptSetGameObjectMyStatesTagForceUpdate }
procedure DScriptSetGameObjectMyStatesTagForceUpdate; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    TagGameObject.FStateChanges := TagGameObject.FStateChanges + [gotuTagStates];
  end;
end;
{ @end $64F100 }

{ @routine $64F13C DScriptSetGameObjectStatesTagForceUpdateByHandle }
procedure DScriptSetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FStateChanges := GameObject.FStateChanges + [gotuTagStates];
  end;
end;
{ @end $64F13C }

{ @routine $64F170 DScriptResetGameObjectPrevStatesTagByHandle }
procedure DScriptResetGameObjectPrevStatesTagByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FPrevStatesTag := 0;
end;
{ @end $64F170 }

{ @routine $64F190 DScriptGetGameObjectStatesTagUpdateSTOByHandle }
function DScriptGetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := gotuSTO in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F190 }

{ @routine $64F1B8 DScriptSetGameObjectStatesTagUpdateSTOByHandle }
procedure DScriptSetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if val then GameObject.FStateChanges := GameObject.FStateChanges + [gotuSTO]
    else GameObject.FStateChanges := GameObject.FStateChanges - [gotuSTO];
  end;
end;
{ @end $64F1B8 }

{ @routine $64F204 DScriptGetGameObjectStatesTagUpdateSTPByHandle }
function DScriptGetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := gotuSTP in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F204 }

{ @routine $64F22C DScriptSetGameObjectStatesTagUpdateSTPByHandle }
procedure DScriptSetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if val then GameObject.FStateChanges := GameObject.FStateChanges + [gotuSTP]
    else GameObject.FStateChanges := GameObject.FStateChanges - [gotuSTP];
  end;
end;
{ @end $64F22C }

{ @routine $64F278 DScriptGetGameObjectStatesTagUpdateSTAByHandle }
function DScriptGetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := gotuSTA in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F278 }

{ @routine $64F2A0 DScriptSetGameObjectStatesTagUpdateSTAByHandle }
procedure DScriptSetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if val then GameObject.FStateChanges := GameObject.FStateChanges + [gotuSTA]
    else GameObject.FStateChanges := GameObject.FStateChanges - [gotuSTA];
  end;
end;
{ @end $64F2A0 }

{ @routine $64F2EC DScriptGetGameObjectStatesTagUpdateTSByHandle }
function DScriptGetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := gotuTagStates in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F2EC }

{ @routine $64F314 DScriptSetGameObjectStatesTagUpdateTSByHandle }
procedure DScriptSetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if val then GameObject.FStateChanges := GameObject.FStateChanges + [gotuTagStates]
    else GameObject.FStateChanges := GameObject.FStateChanges - [gotuTagStates];
  end;
end;
{ @end $64F314 }

{ @routine $64F360 DScriptGetGameObjectStatesTagUpdateRECByHandle }
function DScriptGetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := gotuNeedToRecord in GameObject.FStateChanges
  else
    Result := False;
end;
{ @end $64F360 }

{ @routine $64F388 DScriptSetGameObjectStatesTagUpdateRECByHandle }
procedure DScriptSetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if val then GameObject.FStateChanges := GameObject.FStateChanges + [gotuNeedToRecord]
    else GameObject.FStateChanges := GameObject.FStateChanges - [gotuNeedToRecord];
  end;
end;
{ @end $64F388 }

{ @routine $64F3D4 DScriptGameObjectMySetFrameAnimation }
procedure DScriptGameObjectMySetFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetFrameAnimation(frameanimationname, randomoffsetframeanimation, True);
end;
{ @end $64F3D4 }

{ @routine $64F408 DScriptGameObjectSetFrameAnimationByHandle }
procedure DScriptGameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetFrameAnimation(frameanimationname, randomoffsetframeanimation, True);
end;
{ @end $64F408 }

{ @routine $64F434 DScriptGameObjectMySetFBFrameAnimation }
procedure DScriptGameObjectMySetFBFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SetFBFrameAnimation(frameanimationname);
end;
{ @end $64F434 }

{ @routine $64F464 DScriptGameObjectSetFBFrameAnimationByHandle }
procedure DScriptGameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SetFBFrameAnimation(frameanimationname);
end;
{ @end $64F464 }

{ @routine $64F48C DScriptGameObjectMySwitchToFrameAnimation }
procedure DScriptGameObjectMySwitchToFrameAnimation(const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SwitchToFrameAnimation(frameanimationname, randomoffsetframeanimation, True);
end;
{ @end $64F48C }

{ @routine $64F4C0 DScriptGameObjectSwitchToFrameAnimationByHandle }
procedure DScriptGameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: AnsiString; randomoffsetframeanimation: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SwitchToFrameAnimation(frameanimationname, randomoffsetframeanimation, True);
end;
{ @end $64F4C0 }

{ @routine $64F4EC DScriptGameObjectMySwitchToAnimationCycles }
procedure DScriptGameObjectMySwitchToAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  CycleMode, FrameMode: TXAnimationControllerSwitchAnimation;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom else FrameMode := acsaFirst;
    TagGameObject.FAnimationController.SwitchToAnimationCycles(name, CycleMode, FrameMode);
  end;
end;
{ @end $64F4EC }

{ @routine $64F540 DScriptGameObjectSwitchToAnimationCyclesByHandle }
procedure DScriptGameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall;
var
  CycleMode: TXAnimationControllerSwitchAnimation;
  FrameMode: TXAnimationControllerSwitchAnimation;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom
    else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom
    else FrameMode := acsaFirst;
    Obj.FAnimationController.SwitchToAnimationCycles(name, CycleMode, FrameMode);
  end;
end;
{ @end $64F540 }

{ @routine $64F584 DScriptGameObjectMySwitchToTreeAnimationCycles }
procedure DScriptGameObjectMySwitchToTreeAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  CycleMode, FrameMode, FBCycleMode, FBFrameMode: TXAnimationControllerSwitchAnimation;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom else FrameMode := acsaFirst;
    if randomfbcycles then FBCycleMode := acsaRandom else FBCycleMode := acsaFirst;
    if randomfbframe then FBFrameMode := acsaRandom else FBFrameMode := acsaFirst;
    TagGameObject.FAnimationController.SwitchToTreeAnimationCycles(name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
  end;
end;
{ @end $64F584 }

{ @routine $64F600 DScriptGameObjectSwitchToTreeAnimationCyclesByHandle }
procedure DScriptGameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean); stdcall;
var
  CycleMode, FrameMode, FBCycleMode, FBFrameMode: TXAnimationControllerSwitchAnimation;
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom else FrameMode := acsaFirst;
    if randomfbcycles then FBCycleMode := acsaRandom else FBCycleMode := acsaFirst;
    if randomfbframe then FBFrameMode := acsaRandom else FBFrameMode := acsaFirst;
    GameObject.FAnimationController.SwitchToTreeAnimationCycles(name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
  end;
end;
{ @end $64F600 }

{ @routine $64F668 DScriptGameObjectMySwitchToFBAnimationCycles }
procedure DScriptGameObjectMySwitchToFBAnimationCycles(const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  CycleMode, FrameMode: TXAnimationControllerSwitchAnimation;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom else FrameMode := acsaFirst;
    TagGameObject.FAnimationController.SwitchToFeedbackAnimationCycles(name, CycleMode, FrameMode);
  end;
end;
{ @end $64F668 }

{ @routine $64F6BC DScriptGameObjectSwitchToFBAnimationCyclesByHandle }
procedure DScriptGameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: AnsiString; randomcycles: Boolean; randomframe: Boolean); stdcall;
var
  CycleMode: TXAnimationControllerSwitchAnimation;
  FrameMode: TXAnimationControllerSwitchAnimation;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if randomcycles then CycleMode := acsaRandom
    else CycleMode := acsaFirst;
    if randomframe then FrameMode := acsaRandom
    else FrameMode := acsaFirst;
    Obj.FAnimationController.SwitchToFeedbackAnimationCycles(name, CycleMode, FrameMode);
  end;
end;
{ @end $64F6BC }

{ @routine $64F700 DScriptGameObjectMySwitchToAnimationCyclesDefault }
procedure DScriptGameObjectMySwitchToAnimationCyclesDefault(const name: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SwitchToAnimationCycles(name, acsaDefault, acsaDefault);
end;
{ @end $64F700 }

{ @routine $64F734 DScriptGameObjectSwitchToAnimationCyclesDefaultByHandle }
procedure DScriptGameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SwitchToAnimationCycles(name, acsaDefault, acsaDefault);
end;
{ @end $64F734 }

{ @routine $64F760 DScriptGameObjectMySwitchToTreeAnimationCyclesDefault }
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesDefault(const name: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SwitchToTreeAnimationCycles(name, acsaDefault, acsaDefault, acsaDefault, acsaDefault);
end;
{ @end $64F760 }

{ @routine $64F798 DScriptGameObjectSwitchToTreeAnimationCyclesDefaultByHandle }
procedure DScriptGameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FAnimationController.SwitchToTreeAnimationCycles(name, acsaDefault, acsaDefault, acsaDefault, acsaDefault);
end;
{ @end $64F798 }

{ @routine $64F7C8 DScriptGameObjectMySwitchToFBAnimationCyclesDefault }
procedure DScriptGameObjectMySwitchToFBAnimationCyclesDefault(const name: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FAnimationController.SwitchToFeedbackAnimationCycles(name, acsaDefault, acsaDefault);
end;
{ @end $64F7C8 }

{ @routine $64F7FC DScriptGameObjectSwitchToFBAnimationCyclesDefaultByHandle }
procedure DScriptGameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  GameObject.FAnimationController.SwitchToFeedbackAnimationCycles(name, acsaDefault, acsaDefault);
end;
{ @end $64F7FC }

{ @routine $64F824 DScriptGameObjectMySwitchToFrameAnimationBlend }
procedure DScriptGameObjectMySwitchToFrameAnimationBlend(const name: AnsiString; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFrameAnimation(name, randomframe, smooth);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64F824 }

{ @routine $64F89C DScriptGameObjectSwitchToFrameAnimationBlendByHandle }
procedure DScriptGameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFrameAnimation(name, randomframe, smooth);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64F89C }

{ @routine $64F910 DScriptGameObjectMySwitchToAnimationCyclesBlend }
procedure DScriptGameObjectMySwitchToAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Cycles, Frames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    Obj := TagGameObject;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToAnimationCycles(name, Cycles, Frames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64F910 }

{ @routine $64F9AC DScriptGameObjectSwitchToAnimationCyclesBlendByHandle }
procedure DScriptGameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles: Boolean; const randomframe: Boolean; const minframeblend: Integer; const maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  Cycles, Frames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToAnimationCycles(name, Cycles, Frames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64F9AC }

{ @routine $64FA3C DScriptGameObjectMySwitchToFBAnimationCyclesBlend }
procedure DScriptGameObjectMySwitchToFBAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Cycles, Frames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    Obj := TagGameObject;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFeedbackAnimationCycles(name, Cycles, Frames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64FA3C }

{ @routine $64FAD8 DScriptGameObjectSwitchToFBAnimationCyclesBlendByHandle }
procedure DScriptGameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles: Boolean; const randomframe: Boolean; const minframeblend: Integer; const maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  Cycles, Frames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFeedbackAnimationCycles(name, Cycles, Frames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64FAD8 }

{ @routine $64FB68 DScriptGameObjectMySwitchToTreeAnimationCyclesBlend }
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesBlend(const name: AnsiString; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Cycles, Frames, BlendCycles, BlendFrames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    if randomfbcycles then BlendCycles := acsaRandom else BlendCycles := acsaFirst;
    if randomfbframe then BlendFrames := acsaRandom else BlendFrames := acsaFirst;
    Obj := TagGameObject;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToTreeAnimationCycles(name, Cycles, Frames, BlendCycles, BlendFrames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64FB68 }

{ @routine $64FC30 DScriptGameObjectSwitchToTreeAnimationCyclesBlendByHandle }
procedure DScriptGameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: AnsiString; const randomcycles: Boolean; const randomframe: Boolean; const randomfbcycles: Boolean; const randomfbframe: Boolean; const minframeblend: Integer; const maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  Cycles, Frames, BlendCycles, BlendFrames: TXAnimationControllerSwitchAnimation;
  SavedMinBlend, SavedMaxBlend: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    if randomcycles then Cycles := acsaRandom else Cycles := acsaFirst;
    if randomframe then Frames := acsaRandom else Frames := acsaFirst;
    if randomfbcycles then BlendCycles := acsaRandom else BlendCycles := acsaFirst;
    if randomfbframe then BlendFrames := acsaRandom else BlendFrames := acsaFirst;
    SavedMinBlend := Obj.FActor.FMinFrameBlend;
    SavedMaxBlend := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToTreeAnimationCycles(name, Cycles, Frames, BlendCycles, BlendFrames);
    Obj.FActor.FMinFrameBlend := SavedMinBlend;
    Obj.FActor.FMaxFrameBlend := SavedMaxBlend;
  end;
end;
{ @end $64FC30 }

{ @routine $64FCEC DScriptGameObjectMySwitchToAnimationCyclesBlendDefault }
procedure DScriptGameObjectMySwitchToAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToAnimationCycles(name, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FCEC }

{ @routine $64FD64 DScriptGameObjectSwitchToAnimationCyclesBlendDefaultByHandle }
procedure DScriptGameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToAnimationCycles(name, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FD64 }

{ @routine $64FDD4 DScriptGameObjectMySwitchToFBAnimationCyclesBlendDefault }
procedure DScriptGameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFeedbackAnimationCycles(name, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FDD4 }

{ @routine $64FE4C DScriptGameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle }
procedure DScriptGameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToFeedbackAnimationCycles(name, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FE4C }

{ @routine $64FEBC DScriptGameObjectMySwitchToTreeAnimationCyclesBlendDefault }
procedure DScriptGameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToTreeAnimationCycles(name, acsaDefault, acsaDefault, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FEBC }

{ @routine $64FF38 DScriptGameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle }
procedure DScriptGameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: AnsiString; const minframeblend, maxframeblend: Integer); stdcall;
var
  Obj: TXGameObject;
  SavedMinimum, SavedMaximum: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    SavedMinimum := Obj.FActor.FMinFrameBlend;
    SavedMaximum := Obj.FActor.FMaxFrameBlend;
    Obj.FActor.FMinFrameBlend := minframeblend;
    Obj.FActor.FMaxFrameBlend := maxframeblend;
    Obj.FAnimationController.SwitchToTreeAnimationCycles(name, acsaDefault, acsaDefault, acsaDefault, acsaDefault);
    Obj.FActor.FMinFrameBlend := SavedMinimum;
    Obj.FActor.FMaxFrameBlend := SavedMaximum;
  end;
end;
{ @end $64FF38 }

{ @routine $64FFAC DScriptGetGameObjectDefaultFrameAnimationCyclesNameByHandle }
function DScriptGetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FFrameAnimation <> nil) then
    Result := GameObject.FObjectData.FFrameAnimation.FDefaultFrameAnimationCycles
  else
    Result := '';
end;
{ @end $64FFAC }

{ @routine $64FFF8 DScriptGameObjectDoFastFrmAnimProgressChildrenByHandle }
procedure DScriptGameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Times: TProgressTimes;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Times := DMScript.FProject.FCadencer.GetProgressTimes;
    GameObject.DoFastFrmAnimProgressChildren(Times);
  end;
end;
{ @end $64FFF8 }

{ @routine $650038 DScriptGameObjectLocalToAbsoluteByHandle }
procedure DScriptGameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Position[0] := x;
    Position[1] := y;
    Position[2] := z;
    Position := Obj.LocalToAbsolute(Position);
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end;
end;
{ @end $650038 }

{ @routine $6500A8 DScriptGameObjectAbsoluteToLocalByHandle }
procedure DScriptGameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Position[0] := x;
    Position[1] := y;
    Position[2] := z;
    Position := Obj.AbsoluteToLocal(Position);
    x := Position[0];
    y := Position[1];
    z := Position[2];
  end;
end;
{ @end $6500A8 }

{ @routine $650118 DScriptGetGameObjectStringPropertyClassificationValueByKey }
function DScriptGetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: AnsiString): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FString <> nil) then
    Result := GameObject.FObjectData.FString.FClassification.Values[akey]
  else Result := '';
end;
{ @end $650118 }

{ @routine $650164 DScriptGetGameObjectStringPropertyClassificationValueByIndex }
function DScriptGetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FString <> nil) and
    (Cardinal(aindex) < GameObject.FObjectData.FString.FClassification.Count) then
    Result := GameObject.FObjectData.FString.FClassification.ValueFromIndex[aindex]
  else Result := '';
end;
{ @end $650164 }

{ @routine $6501E0 DScriptGetGameObjectStringPropertyClassificationsCount }
function DScriptGetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FString <> nil) then
    Result := GameObject.FObjectData.FString.FClassification.Count
  else Result := 0;
end;
{ @end $6501E0 }

{ @routine $65021C DScriptGetGameObjectStringPropertyTag }
function DScriptGetGameObjectStringPropertyTag(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FString <> nil) then
    Result := GameObject.FObjectData.FString.FStringTag
  else
    Result := 0;
end;
{ @end $65021C }

{ @routine $650250 DScriptGetGameObjectFrameAnimationSynchronizeOptionByHandle }
function DScriptGetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FFrameAnimation <> nil) then
    Result := Ord(GameObject.FObjectData.FFrameAnimation.FMode)
  else
    Result := 0;
end;
{ @end $650250 }

{ @routine $650288 DScriptSetGameObjectFrameAnimationSynchronizeOptionByHandle }
procedure DScriptSetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.FFrameAnimation <> nil) then
    GameObject.FObjectData.FFrameAnimation.FMode := TXFrameAnimationSynchronizeOption(option);
end;
{ @end $650288 }

{ @routine $6502BC DScriptGetGameObjectActorIndexByHandle }
function DScriptGetGameObjectActorIndexByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetActorIndex
  else
    Result := 0;
end;
{ @end $6502BC }

{ @routine $6502E0 DScriptSetGameObjectActorIndexByHandle }
procedure DScriptSetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetActorIndex(aindex);
end;
{ @end $6502E0 }

{ @routine $650300 DScriptGetGameObjectInLoadStateNameByHandle }
function DScriptGetGameObjectInLoadStateNameByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FObjectData.FStateMachine.FInLoadStateName
  else
    Result := '';
end;
{ @end $650300 }

{ @routine $650340 DScriptSetGameObjectInLoadStateNameByHandle }
procedure DScriptSetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FObjectData.FStateMachine.FInLoadStateName := state;
end;
{ @end $650340 }

{ @routine $6503A4 DScriptSetGameObjectTrackPointOnStateExtPointReached }
procedure DScriptSetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FOverrideScript := state;
end;
{ @end $6503A4 }

{ @routine $6503D4 DScriptGetGameObjectTrackPointOnStateExtPointReached }
function DScriptGetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FOverrideScript;
end;
{ @end $6503D4 }

{ @routine $650404 DScriptSetGameObjectTrackPointPresetFBAnimationByHandle }
procedure DScriptSetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FPendingAnimation := aanim;
end;
{ @end $650404 }

{ @routine $650434 DScriptGetGameObjectTrackPointPresetFBAnimationByHandle }
function DScriptGetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FPendingAnimation
  else
    Result := '';
end;
{ @end $650434 }

{ @routine $650474 DScriptSetGameObjectTrackPointOnStatePresetSwitchReached }
procedure DScriptSetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FPresetScript := state;
end;
{ @end $650474 }

{ @routine $6504A4 DScriptGetGameObjectTrackPointOnStatePresetSwitchReached }
function DScriptGetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FPresetScript;
end;
{ @end $6504A4 }

{ @routine $6504D4 DScriptSetGameObjectTrackPointExtPointEnabled }
procedure DScriptSetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetExtPointEnabled(enabled);
end;
{ @end $6504D4 }

{ @routine $6504FC DScriptGetGameObjectTrackPointExtPointEnabled }
function DScriptGetGameObjectTrackPointExtPointEnabled(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FUseOverride;
end;
{ @end $6504FC }

{ @routine $650524 DScriptSetGameObjectTrackPointCurrentPresetByHandle }
procedure DScriptSetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetCurrentPreset(DMScript.FProject.Resources.TrackPointPresets.GetItemByName(apreset));
end;
{ @end $650524 }

{ @routine $650568 DScriptGetGameObjectTrackPointCurrentPresetByHandle }
function DScriptGetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FMoveData.FPreset <> nil) then
    Result := GameObject.FMoveData.FPreset.Name;
end;
{ @end $650568 }

{ @routine $6505AC DScriptSetGameObjectTrackPointNewPresetByHandle }
procedure DScriptSetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetNewPreset(DMScript.FProject.Resources.TrackPointPresets.GetItemByName(apreset));
end;
{ @end $6505AC }

{ @routine $6505F0 DScriptGetGameObjectTrackPointNewPresetByHandle }
function DScriptGetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FMoveData.FPendingPreset <> nil) then
    Result := GameObject.FMoveData.FPendingPreset.Name;
end;
{ @end $6505F0 }

{ @routine $650634 DScriptSetGameObjectTrackPointPresetForceUpdate }
procedure DScriptSetGameObjectTrackPointPresetForceUpdate(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FMoveData.FPreset <> nil) then
    GameObject.FMoveData.ForceAnimationFrameUpdate;
end;
{ @end $650634 }

{ @routine $650668 DScriptSetGameObjectTrackPointExtPoint }
procedure DScriptSetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
  Point: TVector3f;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    SetVector(Point, x, y, z);
    GameObject.FMoveData.SetExtPoint(Point);
  end;
end;
{ @end $650668 }

{ @routine $6506A8 DScriptGetGameObjectTrackPointExtPoint }
procedure DScriptGetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    x := GameObject.FMoveData.FOverridePosition[0];
    y := GameObject.FMoveData.FOverridePosition[1];
    z := GameObject.FMoveData.FOverridePosition[2];
  end;
end;
{ @end $6506A8 }

{ @routine $6506E0 DScriptGameObjectDoRayCastTerrainByHandle }
procedure DScriptGameObjectDoRayCastTerrainByHandle(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      GameObject.FHeightUpdated := False;
      GameObject.DoRayCast(True);
    end;
end;
{ @end $6506E0 }

{ @routine $650708 DScriptGameObjectMyDoRayCastTerrain }
procedure DScriptGameObjectMyDoRayCastTerrain; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    begin
      TagGameObject.FHeightUpdated := False;
      TagGameObject.DoRayCast(True);
    end;
end;
{ @end $650708 }

{ @routine $65073C DScriptGameObjectMyFriendCollidedObjectsExecState }
procedure DScriptGameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  StateIndex: Integer;
  Other: TXGameObject;
  I: Integer;
  OtherPlayer, OwnerPlayer: TXPlayer;
begin
  TagGameObject := GetCurrentMyGameObject;
  StateIndex := -1;
  if TagGameObject <> nil then
  begin
    OwnerPlayer := TXPlayer(TagGameObject.FOwnerPlayer);
    for I := TagGameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(TagGameObject.GetCollidedObject(I));
      OtherPlayer := TXPlayer(Other.FOwnerPlayer);
      if Other.GetPlayableObject and (Other.FCollidedTag = collidedtag) then
        if (OwnerPlayer = OtherPlayer) or OwnerPlayer.IsFriendPlayer(OtherPlayer) then
        begin
          if SameText(Other.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), state) then
            Other.ExecuteStateByIndex(StateIndex)
          else
          begin
            StateIndex := Other.FObjectData.FStateMachine.FStateMachine.IndexOfState(state);
            Other.ExecuteStateByIndex(StateIndex);
          end;
        end;
    end;
  end;
end;
{ @end $65073C }

{ @routine $650864 DScriptGameObjectFriendCollidedObjectsExecStateByHandle }
procedure DScriptGameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: AnsiString); stdcall;
var
  StateIndex, Index: Integer;
  GameObject, Other: TXGameObject;
  OtherPlayer, Player: TXPlayer;
begin
  StateIndex := -1;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Player := TXPlayer(GameObject.FOwnerPlayer);
    for Index := GameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GameObject.GetCollidedObject(Index));
      OtherPlayer := TXPlayer(Other.FOwnerPlayer);
      if Other.GetPlayableObject and (Other.FCollidedTag = collidedtag) then
      begin
        if ((Player = OtherPlayer) or Player.IsFriendPlayer(OtherPlayer)) then
        begin
          if SameText(Other.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), state) then
            Other.ExecuteStateByIndex(StateIndex)
          else
          begin
            StateIndex := Other.FObjectData.FStateMachine.FStateMachine.IndexOfState(state);
            Other.ExecuteStateByIndex(StateIndex);
          end;
        end;
      end;
    end;
  end;
end;
{ @end $650864 }

{ @routine $6509C0 DScriptGetGameObjectRootHandleByHandle }
function DScriptGetGameObjectRootHandleByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Root: Integer;
  // @nested $650980 GetRoot
  function GetRoot(GameObject: TXGameObject): Integer; // @addr $650980
  begin
    if (GameObject.FParent <> nil) and (GameObject.FParent is TXGameObject) then
    begin
      if GameObject.FActive then Result := GameObjectObjToScriptHandle(GameObject)
      else Result := GetRoot(TXGameObject(GameObject.FParent));
    end
    else Result := GameObjectObjToScriptHandle(GameObject);
  end;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Root := 0;
  if GameObject <> nil then Root := GetRoot(GameObject);
  Result := Root;
end;
{ @end $6509C0 }

{ @routine $6509E8 DScriptSetGameObjectRayCastNormalizeFrameChangedByHandle }
procedure DScriptSetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if mode then GameObject.FOnHeightChanged := GameObject.RayCastNormalizeFrameChanged
    else GameObject.FOnHeightChanged := nil;
  end;
end;
{ @end $6509E8 }

{ @routine $650A28 DScriptSetGameObjectMyRayCastNormalizeFrameChanged }
procedure DScriptSetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    if mode then TagGameObject.FOnHeightChanged := TagGameObject.RayCastNormalizeFrameChanged
    else TagGameObject.FOnHeightChanged := nil;
  end;
end;
{ @end $650A28 }

{ @routine $650A88 DScriptGetGameObjectRayCastNormalizeFrameChangedByHandle }
function DScriptGetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := Assigned(GameObject.FOnHeightChanged)
  else
    Result := False;
end;
{ @end $650A88 }

{ @routine $650AB0 DScriptGetGameObjectMyRayCastNormalizeFrameChanged }
function DScriptGetGameObjectMyRayCastNormalizeFrameChanged: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := Assigned(TagGameObject.FOnHeightChanged);
    Exit;
  end;
  Result := False;
end;
{ @end $650AB0 }

{ @routine $650AD8 DScriptGameObjectDoRayCastNormalize }
procedure DScriptGameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.DoRayCastNormalize(GameObject.GetCurrentFrame, useanimation);
end;
{ @end $650AD8 }

{ @routine $650B08 DScriptGameObjectMyDoRayCastNormalize }
procedure DScriptGameObjectMyDoRayCastNormalize(const useanimation: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.DoRayCastNormalize(TagGameObject.GetCurrentFrame, useanimation);
end;
{ @end $650B08 }

{ @routine $650B40 DScriptSetGameObjectPCBFullProgressByHandle }
procedure DScriptSetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean); stdcall;
var
  GameObject: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if GameObject <> nil then
    Behaviour := TXProgressChildrenBehaviour(GameObject.Behaviours.GetOrCreate(TXProgressChildrenBehaviour));
  if Behaviour <> nil then
  begin
    Behaviour.FullProgress := fullprogress;
  end;
end;
{ @end $650B40 }

{ @routine $650B7C DScriptGetGameObjectPCBFullProgressByHandle }
function DScriptGetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if GameObject <> nil then
    Behaviour := TXProgressChildrenBehaviour(GameObject.Behaviours.GetOrCreate(TXProgressChildrenBehaviour));
  if Behaviour <> nil then
  begin
    Result := Behaviour.FullProgress;
  end
  else Result := False;
end;
{ @end $650B7C }

{ @routine $650BB8 DScriptGameObjectPCBAddPOByHandle }
function DScriptGameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if GameObject <> nil then
    Behaviour := TXProgressChildrenBehaviour(GameObject.Behaviours.GetOrCreate(TXProgressChildrenBehaviour));
  if Behaviour = nil then Exit;
  Target := DMScript.GetGameObjectByHandle(go);
  if Target <> nil then Behaviour.AddPO(Target);
end;
{ @end $650BB8 }

{ @routine $650C14 DScriptGameObjectPCBDeletePOByHandle }
procedure DScriptGameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer); stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if Obj <> nil then
  begin
    Behaviour := TXProgressChildrenBehaviour(TOSWCollection(TOSWBaseSceneObject(Obj).Behaviours).GetOrCreate(TXProgressChildrenBehaviour));
  end;
  if Behaviour <> nil then
  begin
    Behaviour.DeletePO(index);
  end;
end;
{ @end $650C14 }

{ @routine $650C50 DScriptGameObjectPCBRemovePOByHandle }
function DScriptGameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if GameObject <> nil then
    Behaviour := TXProgressChildrenBehaviour(GameObject.Behaviours.GetOrCreate(TXProgressChildrenBehaviour));
  if Behaviour <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Target := DMScript.GetGameObjectByHandle(go);
    if Target <> nil then
      Behaviour.RemovePO(Target);
    {$ELSE}
    Behaviour.RemovePO(TXGameObject(PtrInt(go)));
    {$ENDIF}{$ELSE}
    Behaviour.RemovePO(TXGameObject(PtrInt(go)));
    {$ENDIF}
  end;
end;
{ @end $650C50 }

{ @routine $650C90 DScriptGameObjectPCBClearPOByHandle }
procedure DScriptGameObjectPCBClearPOByHandle(gohandle: Integer); stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if Obj <> nil then
  begin
    Behaviour := TXProgressChildrenBehaviour(TOSWCollection(TOSWBaseSceneObject(Obj).Behaviours).GetOrCreate(TXProgressChildrenBehaviour));
  end;
  if Behaviour <> nil then
  begin
    Behaviour.ClearPO;
  end;
end;
{ @end $650C90 }

{ @routine $650CCC DScriptGameObjectPCBCountPOByHandle }
function DScriptGameObjectPCBCountPOByHandle(gohandle: Integer): Integer; stdcall;
var
  Behaviour: TXProgressChildrenBehaviour;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if Obj <> nil then
  begin
    Behaviour := TXProgressChildrenBehaviour(TOSWCollection(TOSWBaseSceneObject(Obj).Behaviours).GetOrCreate(TXProgressChildrenBehaviour));
  end;
  if Behaviour <> nil then
  begin
    Result := Behaviour.CountPO;
  end
  else
  begin
    Result := 0;
  end;
end;
{ @end $650CCC }

{ @routine $650D0C DScriptGameObjectPCBIndexOfPOByHandle }
function DScriptGameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if GameObject <> nil then
    Behaviour := TXProgressChildrenBehaviour(GameObject.Behaviours.GetOrCreate(TXProgressChildrenBehaviour));
  Target := DMScript.GetGameObjectByHandle(go);
  if (Behaviour <> nil) and (Target <> nil) then
    Result := Behaviour.IndexOfPO(Target)
  else Result := -1;
end;
{ @end $650D0C }

{ @routine $650D68 DScriptGameObjectPCBGetPOByHandle }
function DScriptGameObjectPCBGetPOByHandle(gohandle: Integer; const index: Integer): Integer; stdcall;
var
  Behaviour: TXProgressChildrenBehaviour;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Behaviour := nil;
  if Obj <> nil then
    Behaviour := TXProgressChildrenBehaviour(
      TOSWCollection(Obj.Behaviours).GetOrCreate(TXProgressChildrenBehaviour));
  if Behaviour <> nil then
    Result := GameObjectObjToScriptHandle(Behaviour.GetPO(index))
  else
    Result := 0;
end;
{ @end $650D68 }

{ @routine $650DB0 DScriptGameObjectPFXProgressModeByHandle }
procedure DScriptGameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const progressmode: AnsiString); stdcall;
var
  GameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FProgressMode := StringToSourcePFXProgressMode(progressmode, spmBurst);
  end;
end;
{ @end $650DB0 }

{ @routine $650E0C DScriptGameObjectPFXMinExpInitSpeedByHandle }
procedure DScriptGameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const minexpinitspeed: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FMinExpInitSpeed := minexpinitspeed;
    end;
end;
{ @end $650E0C }

{ @routine $650E60 DScriptGameObjectPFXMaxExpInitSpeedByHandle }
procedure DScriptGameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const maxexpinitspeed: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FMaxExpInitSpeed := maxexpinitspeed;
    end;
end;
{ @end $650E60 }

{ @routine $650EB4 DScriptGameObjectPFXExpNumbParticlesByHandle }
procedure DScriptGameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const expnumbparticles: Integer); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FExpNumbParticles := expnumbparticles;
    end;
end;
{ @end $650EB4 }

{ @routine $650F08 DScriptGameObjectPFXSleepTimeByHandle }
procedure DScriptGameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: AnsiString; const key: AnsiString; const sleeptime: Single); stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FSleepTime := sleeptime;
    end;
end;
{ @end $650F08 }

{ @routine $650F5C DScriptMyGameObjectPFXProgressMode }
procedure DScriptMyGameObjectPFXProgressMode(const managername: AnsiString; const key: AnsiString; const progressmode: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  ObjectEffect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    GameObject := TagGameObject
  else
    GameObject := nil;
  if GameObject <> nil then
  begin
    ObjectEffect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(ObjectEffect, TOSWSourcePFXEffect) then
    {$ELSE}
    if (ObjectEffect is TOSWSourcePFXEffect) then
    {$ENDIF}
      TOSWSourcePFXEffect(ObjectEffect).FProgressMode := StringToSourcePFXProgressMode(progressmode, spmBurst);
  end;
end;
{ @end $650F5C }

{ @routine $650FC8 DScriptMyGameObjectPFXMinExpInitSpeed }
procedure DScriptMyGameObjectPFXMinExpInitSpeed(const managername: AnsiString; const key: AnsiString; const minexpinitspeed: Single); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    GameObject := TagGameObject
  else
    GameObject := nil;
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FMinExpInitSpeed := minexpinitspeed;
    end;
end;
{ @end $650FC8 }

{ @routine $65102C DScriptMyGameObjectPFXMaxExpInitSpeed }
procedure DScriptMyGameObjectPFXMaxExpInitSpeed(const managername: AnsiString; const key: AnsiString; const maxexpinitspeed: Single); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    GameObject := TagGameObject
  else
    GameObject := nil;
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FMaxExpInitSpeed := maxexpinitspeed;
    end;
end;
{ @end $65102C }

{ @routine $651090 DScriptMyGameObjectPFXExpNumbParticles }
procedure DScriptMyGameObjectPFXExpNumbParticles(const managername: AnsiString; const key: AnsiString; const expnumbparticles: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    GameObject := TagGameObject
  else
    GameObject := nil;
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FExpNumbParticles := expnumbparticles;
    end;
end;
{ @end $651090 }

{ @routine $6510F4 DScriptMyGameObjectPFXSleepTime }
procedure DScriptMyGameObjectPFXSleepTime(const managername: AnsiString; const key: AnsiString; const sleeptime: Single); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    GameObject := TagGameObject
  else
    GameObject := nil;
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWSourcePFXEffect) then
      {$ELSE}
      if Effect is TOSWSourcePFXEffect then
      {$ENDIF}
      TOSWSourcePFXEffect(Effect).FSleepTime := sleeptime;
    end;
end;
{ @end $6510F4 }

{ @routine $651158 DScriptGameObjectGetTrackPointMoveDistanceToEndByHandle }
function DScriptGameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject.FMoveData.GetMovementMode = mmNone then
    Result := 0
  else
    Result := GameObject.FMoveData.FRemainingDistance;
end;
{ @end $651158 }

{ @routine $65119C DScriptGameObjectGetTrackPointMoveDistanceToAlignByHandle }
function DScriptGameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject.FMoveData.GetMovementMode = mmNone then
    Result := 0
  else
    Result := GameObject.FMoveData.FGroupDistance;
end;
{ @end $65119C }

{ @routine $6511E0 DScriptSetGameObjectAlignmentToFlagmanByHandle }
procedure DScriptSetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.FAlignmentToFlagman := aenabled;
end;
{ @end $6511E0 }

{ @routine $651208 DScriptGetGameObjectAlignmentToFlagmanByHandle }
function DScriptGetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FAlignmentToFlagman
  else
    Result := False;
end;
{ @end $651208 }

{ @routine $651230 DScriptGameObjectChildToParent }
procedure DScriptGameObjectChildToParent(const gohandle: Integer); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Obj.UnRequestPools;
    Obj.FPosition.FCoords := Obj.FParent.FPosition.FCoords;
    Obj.FDirection.FCoords := Obj.FParent.FDirection.FCoords;
    Obj.FUp.FCoords := Obj.FParent.FUp.FCoords;
    Obj.FScale.FCoords := Obj.FParent.FScale.FCoords;
    Obj.SetUseIdentityMatrix(False);
    Obj.MoveTo(DMScript.FProject.GetRender.Tree.FSpacePartition);
    Obj.FActive := True;
    Obj.FDirectionCacheDirty := True;
    Obj.CoordinateChanged(Obj.FPosition);
    if Obj.GetStateMachineActive then
    begin
      if Obj.GetStateMachine <> nil then Obj.GetStateMachine.Compile;
      if Length(Obj.FObjectData.FStateMachine.FInitStateName) > 0 then
        Obj.ExecuteState(Obj.FObjectData.FStateMachine.FInitStateName);
    end;
    if Obj.FOwnerPlayer <> nil then TXPlayer(Obj.FOwnerPlayer).AddGameObject(Obj);
    Obj.RequestPools;
    {$IFDEF LINUX}
    if IsValidObject(Obj.FSpatialData, TXSpaceChild) then
    {$ELSE}
    if Obj.FSpatialData is TXSpaceChild then
    {$ENDIF}
      TXSpaceChild(Obj.FSpatialData).FOnDestroy := Obj.OnDestroySpaceChild;
  end;
end;
{ @end $651230 }

{ @routine $651370 DScriptGameObjectMyChildToParent }
procedure DScriptGameObjectMyChildToParent; stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    Obj.UnRequestPools;
    Obj.FPosition.FCoords := Obj.FParent.FPosition.FCoords;
    Obj.FDirection.FCoords := Obj.FParent.FDirection.FCoords;
    Obj.FUp.FCoords := Obj.FParent.FUp.FCoords;
    Obj.FScale.FCoords := Obj.FParent.FScale.FCoords;
    Obj.SetUseIdentityMatrix(False);
    Obj.MoveTo(DMScript.FProject.GetRender.Tree.FSpacePartition);
    Obj.FActive := True;
    Obj.FDirectionCacheDirty := True;
    Obj.CoordinateChanged(Obj.FPosition);
    if Obj.GetStateMachineActive then
    begin
      if Obj.GetStateMachine <> nil then Obj.GetStateMachine.Compile;
      if Length(Obj.FObjectData.FStateMachine.FInitStateName) > 0 then
        Obj.ExecuteState(Obj.FObjectData.FStateMachine.FInitStateName);
    end;
    if Obj.FOwnerPlayer <> nil then TXPlayer(Obj.FOwnerPlayer).AddGameObject(Obj);
    Obj.RequestPools;
    {$IFDEF LINUX}
    if IsValidObject(Obj.FSpatialData, TXSpaceChild) then
    {$ELSE}
    if Obj.FSpatialData is TXSpaceChild then
    {$ENDIF}
      TXSpaceChild(Obj.FSpatialData).FOnDestroy := Obj.OnDestroySpaceChild;
  end;
end;
{ @end $651370 }

{ @routine $6514B0 DScriptIsGameObjectWithTLF }
function DScriptIsGameObjectWithTLF(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Actor: TXLODActor;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Actor := GameObject.GetLODActor;
    Result := (Actor.FActorType = aarTransform) and (Actor.FRootFrame.SkeletonCount > 0);
  end
  else Result := False;
end;
{ @end $6514B0 }

{ @routine $6514F4 DScriptGameObjectTLFToMatrix }
procedure DScriptGameObjectTLFToMatrix(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.TLFToMatrix;
end;
{ @end $6514F4 }

{ @routine $651514 DScriptGameObjectTLFAnimationStop }
procedure DScriptGameObjectTLFAnimationStop(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.TLFAnimationStop;
end;
{ @end $651514 }

{ @routine $651534 DScriptAssignTrackPointFromParent }
procedure DScriptAssignTrackPointFromParent(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.AssignTrackPointFromParent;
end;
{ @end $651534 }

{ @routine $651554 DScriptSetGameObjectUniform1f }
procedure DScriptSetGameObjectUniform1f(const gohandle, i: Integer; f: Single; children: Boolean); stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if (Obj.DynamicUniforms <> nil) and (i >= 0) and
         (i < Obj.DynamicUniforms.Count) then
      Obj.DynamicUniforms.Get(i).Set1f(f);
    if children then
      for ChildIndex := 1 to Obj.GetCount - 1 do
      begin
        Child := TXGameObject(Obj.Get(ChildIndex));
        if (Child.DynamicUniforms <> nil) and (i >= 0) and
             (i < Child.DynamicUniforms.Count) then
          Child.DynamicUniforms.Get(i).Set1f(f);
      end;
  end;
end;
{ @end $651554 }

{ @routine $651610 DScriptSetGameObjectMyUniform1f }
procedure DScriptSetGameObjectMyUniform1f(const i: Integer; f: Single; children: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    if Obj <> nil then
    begin
      if (Obj.DynamicUniforms <> nil) and (i >= 0) and
           (i < Obj.DynamicUniforms.Count) then
        Obj.DynamicUniforms.Get(i).Set1f(f);
      if children then
        for ChildIndex := 1 to Obj.GetCount - 1 do
        begin
          Child := TXGameObject(Obj.Get(ChildIndex));
          if (Child.DynamicUniforms <> nil) and (i >= 0) and
               (i < Child.DynamicUniforms.Count) then
            Child.DynamicUniforms.Get(i).Set1f(f);
        end;
    end;
  end;
end;
{ @end $651610 }

{ @routine $6516DC DScriptSetGameObjectUniform4f }
procedure DScriptSetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Single; children: Boolean); stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
  Value: TVector4f;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Value := VectorMake(x, y, z, w);
    if (Obj.DynamicUniforms <> nil) and (i >= 0) and
         (i < Obj.DynamicUniforms.Count) then
      Obj.DynamicUniforms.Get(i).Set4f(Value);
    if children then
      for ChildIndex := 1 to Obj.GetCount - 1 do
      begin
        Child := TXGameObject(Obj.Get(ChildIndex));
        if (Child.DynamicUniforms <> nil) and (i >= 0) and
             (i < Child.DynamicUniforms.Count) then
          Child.DynamicUniforms.Get(i).Set4f(Value);
      end;
  end;
end;
{ @end $6516DC }

{ @routine $6517AC DScriptSetGameObjectMyUniform4f }
procedure DScriptSetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Single; children: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
  Value: TVector4f;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Obj := TagGameObject;
    if Obj <> nil then
    begin
      Value := VectorMake(x, y, z, w);
      if (Obj.DynamicUniforms <> nil) and (i >= 0) and
           (i < Obj.DynamicUniforms.Count) then
        Obj.DynamicUniforms.Get(i).Set4f(Value);
      if children then
        for ChildIndex := 1 to Obj.GetCount - 1 do
        begin
          Child := TXGameObject(Obj.Get(ChildIndex));
          if (Child.DynamicUniforms <> nil) and (i >= 0) and
               (i < Child.DynamicUniforms.Count) then
            Child.DynamicUniforms.Get(i).Set4f(Value);
        end;
    end;
  end;
end;
{ @end $6517AC }

{ @routine $65188C DScriptSetGameObjectUniform1fByHandle }
procedure DScriptSetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Single; children: Boolean); stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    if (Obj.DynamicUniforms <> nil) and (ind >= 0) and
         (ind < Obj.DynamicUniforms.Count) then
      Obj.DynamicUniforms.Get(ind).Set1f(f);
    if children then
      for ChildIndex := 1 to Obj.GetCount - 1 do
      begin
        Child := TXGameObject(Obj.Get(ChildIndex));
        if (Child.DynamicUniforms <> nil) and (ind >= 0) and
             (ind < Child.DynamicUniforms.Count) then
          Child.DynamicUniforms.Get(ind).Set1f(f);
      end;
  end;
end;
{ @end $65188C }

{ @routine $651948 DScriptGetGameObjectUniform1fByHandle }
function DScriptGetGameObjectUniform1fByHandle(hnd, ind: Integer): Single; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if (Obj <> nil) and (Obj.DynamicUniforms <> nil) and (ind >= 0) and
       (ind < Obj.DynamicUniforms.Count) then
    Result := Obj.DynamicUniforms.Get(ind).Get1f
  else
    Result := 0;
end;
{ @end $651948 }

{ @routine $6519A8 DScriptSetGameObjectUniform3fByHandle }
procedure DScriptSetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Single; children: Boolean); stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    if (Obj.DynamicUniforms <> nil) and (ind >= 0) and
         (ind < Obj.DynamicUniforms.Count) then
      Obj.DynamicUniforms.Get(ind).Set3f(AffineVectorMake(x, y, z));
    if children then
      for ChildIndex := 1 to Obj.GetCount - 1 do
      begin
        Child := TXGameObject(Obj.Get(ChildIndex));
        if (Child.DynamicUniforms <> nil) and (ind >= 0) and
             (ind < Child.DynamicUniforms.Count) then
          Child.DynamicUniforms.Get(ind).Set3f(AffineVectorMake(x, y, z));
      end;
  end;
end;
{ @end $6519A8 }

{ @routine $651A8C DScriptGetGameObjectUniform3fByHandle }
procedure DScriptGetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TAffineVector;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if (Obj <> nil) and (Obj.DynamicUniforms <> nil) and (ind >= 0) and
       (ind < Obj.DynamicUniforms.Count) then
    Value := Obj.DynamicUniforms.Get(ind).Get3f
  else
    Value := NullVector;
  x := Value[0];
  y := Value[1];
  z := Value[2];
end;
{ @end $651A8C }

{ @routine $651B14 DScriptSetGameObjectUniform4fByHandle }
procedure DScriptSetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Single; children: Boolean); stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  ChildIndex: Integer;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    if (Obj.DynamicUniforms <> nil) and (ind >= 0) and
         (ind < Obj.DynamicUniforms.Count) then
      Obj.DynamicUniforms.Get(ind).Set4f(VectorMake(x, y, z, w));
    if children then
      for ChildIndex := 1 to Obj.GetCount - 1 do
      begin
        Child := TXGameObject(Obj.Get(ChildIndex));
        if (Child.DynamicUniforms <> nil) and (ind >= 0) and
             (ind < Child.DynamicUniforms.Count) then
          Child.DynamicUniforms.Get(ind).Set4f(VectorMake(x, y, z, w));
      end;
  end;
end;
{ @end $651B14 }

{ @routine $651BFC DScriptGetGameObjectUniform4fByHandle }
procedure DScriptGetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Single); stdcall;
var
  Obj: TXGameObject;
  Value: TVector4f;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if (Obj <> nil) and (Obj.DynamicUniforms <> nil) and (ind >= 0) and
       (ind < Obj.DynamicUniforms.Count) then
    Value := Obj.DynamicUniforms.Get(ind).Get4f
  else
    Value := NullHmgVector;
  x := Value[0];
  y := Value[1];
  z := Value[2];
  w := Value[3];
end;
{ @end $651BFC }

{ @routine $651C88 DScriptGetGameObjectCIAvoidPointMaxAngleByHandle }
function DScriptGetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIAvoidPointMaxAngle
  else
    Result := 45.0;
end;
{ @end $651C88 }

{ @routine $651CC4 DScriptSetGameObjectCIAvoidPointMaxAngleByHandle }
procedure DScriptSetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIAvoidPointMaxAngle := maxangle;
end;
{ @end $651CC4 }

{ @routine $651CF4 DScriptGetGameObjectCIMassByHandle }
function DScriptGetGameObjectCIMassByHandle(const gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIMass
  else
    Result := 0;
end;
{ @end $651CF4 }

{ @routine $651D30 DScriptSetGameObjectCIMassByHandle }
procedure DScriptSetGameObjectCIMassByHandle(const gohandle: Integer; mass: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIMass := mass;
end;
{ @end $651D30 }

{ @routine $651D60 DScriptGetGameObjectCIIntersectRadiusByHandle }
function DScriptGetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIIntersectRadius
  else
    Result := 0;
end;
{ @end $651D60 }

{ @routine $651D9C DScriptSetGameObjectCIIntersectRadiusByHandle }
procedure DScriptSetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIIntersectRadius := radius;
end;
{ @end $651D9C }

{ @routine $651DCC DScriptGetGameObjectCIMovableByHandle }
function DScriptGetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIMovable
  else
    Result := False;
end;
{ @end $651DCC }

{ @routine $651DFC DScriptSetGameObjectCIMovableByHandle }
procedure DScriptSetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIMovable := movable;
end;
{ @end $651DFC }

{ @routine $651E2C DScriptGetGameObjectCIMaxCollideCounterByHandle }
function DScriptGetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIMaxCollideCounter
  else
    Result := 0;
end;
{ @end $651E2C }

{ @routine $651E5C DScriptSetGameObjectCIMaxCollideCounterByHandle }
procedure DScriptSetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIMaxCollideCounter := maxcollidecounter;
end;
{ @end $651E5C }

{ @routine $651E8C DScriptGetGameObjectCIMaxProcessObjectByHandle }
function DScriptGetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIMaxProcessObject
  else
    Result := 0;
end;
{ @end $651E8C }

{ @routine $651EBC DScriptSetGameObjectCIMaxProcessObjectByHandle }
procedure DScriptSetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIMaxProcessObject := val;
end;
{ @end $651EBC }

{ @routine $651EEC DScriptGetGameObjectCollisionInertiaByHandle }
function DScriptGetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FCollisionParticipation
  else
    Result := False;
end;
{ @end $651EEC }

{ @routine $651F10 DScriptSetGameObjectCollisionInertiaByHandle }
procedure DScriptSetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetCollisionInertiaEnabled(collisioninertia);
end;
{ @end $651F10 }

{ @routine $651F30 DScriptGetGameObjectRayCastIntersectEnabledByHandle }
function DScriptGetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.GetRayCastIntersectEnabled
  else
    Result := False;
end;
{ @end $651F30 }

{ @routine $651F54 DScriptSetGameObjectRayCastIntersectEnabledByHandle }
procedure DScriptSetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh)) then
    GameObject.FObjectData.FCollisionMesh.FRayCastIntersect := val;
end;
{ @end $651F54 }

{ @routine $651F98 DScriptGetGameObjectBoundingModeByHandle }
function DScriptGetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := Ord(TXSpaceChild(GameObject.FSpatialData).FBoundingMode)
  else
    Result := 0;
end;
{ @end $651F98 }

{ @routine $651FD8 DScriptSetGameObjectBoundingModeByHandle }
procedure DScriptSetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    TXSpaceChild(GameObject.FSpatialData).SetCollisionBoundingMode(TXCollisionBoundingMode(val));
    TXSpaceChild(GameObject.FSpatialData).Update;
  end;
end;
{ @end $651FD8 }

{ @routine $652024 DScriptGetGameObjectBoundingDataByHandle }
function DScriptGetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := Ord(TXSpaceChild(GameObject.FSpatialData).FBoundingData)
  else
    Result := 0;
end;
{ @end $652024 }

{ @routine $652064 DScriptSetGameObjectBoundingDataByHandle }
procedure DScriptSetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    TXSpaceChild(GameObject.FSpatialData).SetCollisionBoundingData(TXCollisionBoundingData(val));
    TXSpaceChild(GameObject.FSpatialData).Update;
  end;
end;
{ @end $652064 }

{ @routine $6520B0 DScriptGetGameObjectBoundingSpaceByHandle }
function DScriptGetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := Ord(TXSpaceChild(GameObject.FSpatialData).FBoundingSpace)
  else
    Result := 0;
end;
{ @end $6520B0 }

{ @routine $6520F0 DScriptSetGameObjectBoundingSpaceByHandle }
procedure DScriptSetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    TXSpaceChild(GameObject.FSpatialData).SetCollisionBoundingSpace(TXCollisionBoundingSpace(val));
    TXSpaceChild(GameObject.FSpatialData).Update;
  end;
end;
{ @end $6520F0 }

{ @routine $65213C DScriptGetGameObjectCustomBoundingAABBByHandle }
procedure DScriptGetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Single; var miny: Single; var minz: Single; var maxx: Single; var maxy: Single; var maxz: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (Obj <> nil) and IsValidObject(Obj.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (Obj <> nil) and (Obj.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    minx := TXSpaceChild(Obj.FSpatialData).FBounds.Min[0];
    miny := TXSpaceChild(Obj.FSpatialData).FBounds.Min[1];
    minz := TXSpaceChild(Obj.FSpatialData).FBounds.Min[2];
    maxx := TXSpaceChild(Obj.FSpatialData).FBounds.Max[0];
    maxy := TXSpaceChild(Obj.FSpatialData).FBounds.Max[1];
    maxz := TXSpaceChild(Obj.FSpatialData).FBounds.Max[2];
  end
  else
  begin
    minx := 0;
    miny := 0;
    minz := 0;
    maxx := 0;
    maxy := 0;
    maxz := 0;
  end;
end;
{ @end $65213C }

{ @routine $6521D0 DScriptSetGameObjectCustomBoundingAABBByHandle }
procedure DScriptSetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Single); stdcall;
var
  Obj: TXGameObject;
  Bounds: TAABB;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (Obj <> nil) and IsValidObject(Obj.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (Obj <> nil) and (Obj.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    Bounds.Min[0] := minx;
    Bounds.Min[1] := miny;
    Bounds.Min[2] := minz;
    Bounds.Max[0] := maxx;
    Bounds.Max[1] := maxy;
    Bounds.Max[2] := maxz;
    TXSpaceChild(Obj.FSpatialData).SetCollisionCustomBoundingAABB(Bounds);
    TXSpaceChild(Obj.FSpatialData).Update;
  end;
end;
{ @end $6521D0 }

{ @routine $652244 DScriptGetGameObjectRayCastAABBByHandle }
function DScriptGetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Single): Boolean; stdcall;
var
  Obj: TXGameObject;
  Actor: TXLODProxyActor;
  RayStart, RayEnd: TAffineVector;
  Bounds: TAABB;
  Box: THmgBoundingBox;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (Obj <> nil) and IsValidObject(Obj.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (Obj <> nil) and (Obj.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    RayStart := AffineVectorMake(x1, y1, z1);
    RayEnd := AffineVectorMake(x2, y2, z2);
    if TXSpaceChild(Obj.FSpatialData).FBoundingData = cbdCustom then
      Box := TXSpaceChild(Obj.FSpatialData).BoundingBoxTransformed
    else
    begin
      Actor := Obj.FActor;
      if (Actor.FMasterObject.FActorType = aarNone) or
         ((Actor.FMasterObject.FActorType = aarMorph) and (Actor.FrameCount <= 1)) then
        Bounds := Obj.AxisAlignedBoundingBoxUnscaled
      else
        Actor.FMasterObject.GetActor(Actor.FLOD).GetExtentsFrame(Obj.GetCurrentFrame, Bounds.Min, Bounds.Max);
      Box := AABBToBB(Bounds);
      BBTransform(Box, Obj.AbsoluteMatrix);
    end;
    Result := SegmentAABBIntersect(Box, RayStart, RayEnd);
  end;
end;
{ @end $652244 }

{ @routine $65236C DScriptGetGameObjectRayCastCustAABBByHandle }
function DScriptGetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Single): Boolean; stdcall;
var
  Obj: TXGameObject;
  Bounds: TAABB;
  RayStart, RayEnd: TAffineVector;
  Box: THmgBoundingBox;
begin
  Obj := DMScript.GetGameObjectByHandle(hnd);
  if Obj <> nil then
  begin
    RayStart := AffineVectorMake(x1, y1, z1);
    RayEnd := AffineVectorMake(x2, y2, z2);
    Bounds.Min[0] := minx;
    Bounds.Min[1] := miny;
    Bounds.Min[2] := minz;
    Bounds.Max[0] := maxx;
    Bounds.Max[1] := maxy;
    Bounds.Max[2] := maxz;
    Box := AABBToBB(Bounds);
    BBTransform(Box, Obj.AbsoluteMatrix);
    Result := SegmentAABBIntersect(Box, RayStart, RayEnd);
  end
  else Result := False;
end;
{ @end $65236C }

{ @routine $65241C DScriptGetGameObjectCustomBoundingSphereByHandle }
function DScriptGetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).FRadius
  else
    Result := 0;
end;
{ @end $65241C }

{ @routine $652468 DScriptSetGameObjectCustomBoundingSphereByHandle }
procedure DScriptSetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
  begin
    TXSpaceChild(GameObject.FSpatialData).SetCollisionCustomBoundingSphere(val);
    TXSpaceChild(GameObject.FSpatialData).Update;
  end;
end;
{ @end $652468 }

{ @routine $6524B4 DScriptGetGameObjectUseCustAABBinSPByHandle }
function DScriptGetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).GetCustAABBforSP
  else
    Result := False;
end;
{ @end $6524B4 }

{ @routine $6524F4 DScriptSetGameObjectUseCustAABBinSPByHandle }
procedure DScriptSetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    TXSpaceChild(GameObject.FSpatialData).SetCustAABBforSP(val);
end;
{ @end $6524F4 }

{ @routine $652534 DScriptGetGameObjectUseCameraCollisionByHandle }
function DScriptGetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).GetCameraCollider
  else
    Result := False;
end;
{ @end $652534 }

{ @routine $652574 DScriptSetGameObjectUseCameraCollisionByHandle }
procedure DScriptSetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    TXSpaceChild(GameObject.FSpatialData).SetCameraCollider(val);
end;
{ @end $652574 }

{ @routine $6525B4 DScriptGetGameObjectUseNoSPCullByHandle }
function DScriptGetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).GetNoSPCull
  else
    Result := False;
end;
{ @end $6525B4 }

{ @routine $6525F4 DScriptSetGameObjectUseNoSPCullByHandle }
procedure DScriptSetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    TXSpaceChild(GameObject.FSpatialData).SetNoSPCull(val);
end;
{ @end $6525F4 }

{ @routine $652634 DScriptGetGameObjectUseCustTransformedByHandle }
function DScriptGetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).GetCustTransformed
  else
    Result := False;
end;
{ @end $652634 }

{ @routine $652674 DScriptSetGameObjectUseCustTransformedByHandle }
procedure DScriptSetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    TXSpaceChild(GameObject.FSpatialData).SetCustTransformed(val);
end;
{ @end $652674 }

{ @routine $6526B4 DScriptGetGameObjectUncollideDeltaByHandle }
function DScriptGetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    Result := TXSpaceChild(GameObject.FSpatialData).FCollisionMargin
  else
    Result := 0;
end;
{ @end $6526B4 }

{ @routine $652700 DScriptSetGameObjectUncollideDeltaByHandle }
procedure DScriptSetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  {$IFDEF LINUX}
  if (GameObject <> nil) and IsValidObject(GameObject.FSpatialData, TXSpaceChild) then
  {$ELSE}
  if (GameObject <> nil) and (GameObject.FSpatialData is TXSpaceChild) then
  {$ENDIF}
    TXSpaceChild(GameObject.FSpatialData).FCollisionMargin := val;
end;
{ @end $652700 }

{ @routine $652740 DScriptGetGameObjectRayCastUsingTLFByHandle }
function DScriptGetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh)) then
    Result := GameObject.FObjectData.FCollisionMesh.FRayCastUsingTLF
  else
    Result := False;
end;
{ @end $652740 }

{ @routine $652784 DScriptSetGameObjectRayCastUsingTLFByHandle }
procedure DScriptSetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh) then
  begin
    GameObject.FObjectData.FCollisionMesh.FRayCastUsingTLF := val;
    if GameObject.FObjectData.FCollisionMesh.FDetection and
       GameObject.FObjectData.FCollisionMesh.FRayCastIntersect and
       GameObject.FObjectData.FCollisionMesh.FRayCastUsingTLF then
      GameObject.FOnHeightChanged := GameObject.RayCastUsingTLFFrameChanged
    else GameObject.FOnHeightChanged := nil;
  end;
end;
{ @end $652784 }

{ @routine $652800 DScriptGetGameObjectRayCastNotifyStateByHandle }
function DScriptGetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh)) then
    Result := GameObject.FObjectData.FCollisionMesh.FRayCastNotifyState
  else
    Result := '';
end;
{ @end $652800 }

{ @routine $652854 DScriptSetGameObjectRayCastNotifyStateByHandle }
procedure DScriptSetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh)) then
    GameObject.FObjectData.FCollisionMesh.FRayCastNotifyState := val;
end;
{ @end $652854 }

{ @routine $6528D0 DScriptGetGameObjectCIMaxDistKoefByHandle }
function DScriptGetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIMaxDistKoef
  else
    Result := 0;
end;
{ @end $6528D0 }

{ @routine $65290C DScriptSetGameObjectCIMaxDistKoefByHandle }
procedure DScriptSetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIMaxDistKoef := val;
end;
{ @end $65290C }

{ @routine $65293C DScriptGetGameObjectCIDeltaStepByHandle }
function DScriptGetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIDeltaStep
  else
    Result := 0;
end;
{ @end $65293C }

{ @routine $652978 DScriptSetGameObjectCIDeltaStepByHandle }
procedure DScriptSetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIDeltaStep := val;
end;
{ @end $652978 }

{ @routine $6529A8 DScriptGetGameObjectCIRotationSpeedByHandle }
function DScriptGetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIRotationSpeed
  else
    Result := 0;
end;
{ @end $6529A8 }

{ @routine $6529E4 DScriptSetGameObjectCIRotationSpeedByHandle }
procedure DScriptSetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIRotationSpeed := val;
end;
{ @end $6529E4 }

{ @routine $652A14 DScriptGetGameObjectCIStuckAngleByHandle }
function DScriptGetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIStuckAngle
  else
    Result := 0;
end;
{ @end $652A14 }

{ @routine $652A50 DScriptSetGameObjectCIStuckAngleByHandle }
procedure DScriptSetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIStuckAngle := val;
end;
{ @end $652A50 }

{ @routine $652A80 DScriptGetGameObjectCIEpsilonAngleByHandle }
function DScriptGetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIEpsilonAngle
  else
    Result := 0;
end;
{ @end $652A80 }

{ @routine $652ABC DScriptSetGameObjectCIEpsilonAngleByHandle }
procedure DScriptSetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIEpsilonAngle := val;
end;
{ @end $652ABC }

{ @routine $652AEC DScriptGetGameObjectCIEpsilonShiftByHandle }
function DScriptGetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIEpsilonShift
  else
    Result := 0;
end;
{ @end $652AEC }

{ @routine $652B28 DScriptSetGameObjectCIEpsilonShiftByHandle }
procedure DScriptSetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIEpsilonShift := val;
end;
{ @end $652B28 }

{ @routine $652B58 DScriptGetGameObjectCIEpsilonMoveByHandle }
function DScriptGetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIEpsilonMove
  else
    Result := 0;
end;
{ @end $652B58 }

{ @routine $652B94 DScriptSetGameObjectCIEpsilonMoveByHandle }
procedure DScriptSetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIEpsilonMove := val;
end;
{ @end $652B94 }

{ @routine $652BC4 DScriptGetGameObjectCIDistExtPointEpsilonByHandle }
function DScriptGetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    Result := GameObject.FCollisionInertia.FCIDistExtPointEpsilon
  else
    Result := 0;
end;
{ @end $652BC4 }

{ @routine $652C00 DScriptSetGameObjectCIDistExtPointEpsilonByHandle }
procedure DScriptSetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FCollisionParticipation then
    GameObject.FCollisionInertia.FCIDistExtPointEpsilon := val;
end;
{ @end $652C00 }

{ @routine $652C30 DScriptGetGameObjectCIBuildExtPointsByHandle }
function DScriptGetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FCollisionInertia.FCIBuildExtPoints
  else
    Result := False;
end;
{ @end $652C30 }

{ @routine $652C58 DScriptSetGameObjectCIBuildExtPointsByHandle }
procedure DScriptSetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FCollisionInertia.FCIBuildExtPoints := build;
end;
{ @end $652C58 }

{ @routine $652C7C DScriptGetGameObjectMyMoveRelativeQuarter }
function DScriptGetGameObjectMyMoveRelativeQuarter: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    Result := Ord(TagGameObject.FMoveData.GetMoveRelativeQuarter);
  end
  else Result := 0;
end;
{ @end $652C7C }

{ @routine $652CA8 DScriptGetGameObjectMoveRelativeQuarterByHandle }
function DScriptGetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Result := Ord(Obj.FMoveData.GetMoveRelativeQuarter);
  end
  else
  begin
    Result := 0;
  end;
end;
{ @end $652CA8 }

{ @routine $652CD8 DScriptGetGameObjectMyIsVolumeClipped }
function DScriptGetGameObjectMyIsVolumeClipped: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if GameObject.FActive then
      Result := TXSpaceChild(GameObject.FSpatialData).FRenderStamp >= DMScript.FProject.GetRender.Tree.FSpacePartition.FRenderStamp
    else Result := False;
  end
  else Result := False;
end;
{ @end $652CD8 }

{ @routine $652D30 DScriptGetGameObjectIsVolumeClippedByHandle }
function DScriptGetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if GameObject.FActive then
      Result := TXSpaceChild(GameObject.FSpatialData).FRenderStamp >= DMScript.FProject.GetRender.Tree.FSpacePartition.FRenderStamp
    else Result := False;
  end
  else Result := False;
end;
{ @end $652D30 }

{ @routine $652D88 DScriptGameObjectParentToChildAbsolute }
procedure DScriptGameObjectParentToChildAbsolute(const gochild, goparent: Integer); stdcall;
var
  GameObject: TXGameObject;
  OtherGameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gochild);
  OtherGameObject := DMScript.GetGameObjectByHandle(goparent);
  if (((GameObject <> nil) and (OtherGameObject <> nil)) and (GameObject.FActive)) and (OtherGameObject.FActive) then
    GameObject.MoveToParent(OtherGameObject);
end;
{ @end $652D88 }

{ @routine $652DD0 DScriptGameObjectParentToChild }
procedure DScriptGameObjectParentToChild(const gohandle, togohandle: Integer); stdcall;
var
  GameObject, Target: TXGameObject;
  ID: Integer;
  UniqueObjects: TPersistentObjectList;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Target := DMScript.GetGameObjectByHandle(togohandle);
  if (GameObject <> nil) and (Target <> nil) then
  begin
    GameObject.UnRequestPools;
    ID := GameObject.FUniqueID;
    GameObject.MoveTo(Target);
    UniqueObjects := DMScript.FProject.GetRender.Tree.FSpacePartition.FUniqueObjects;
    if (ID > 0) and (ID < UniqueObjects.Count) and (UniqueObjects.Get(ID) = nil) then
    begin
      UniqueObjects.Put(ID, GameObject);
      GameObject.FUniqueID := ID;
    end;
    GameObject.FActive := False;
    GameObject.FDirectionCacheDirty := True;
    if GameObject.FOwnerPlayer <> nil then TXPlayer(GameObject.FOwnerPlayer).RemoveGameObject(GameObject);
    GameObject.FSpatialData := nil;
    GameObject.RequestPools;
    if GameObject.FActor.FMasterObject.AAGroup <> Target.FActor.FMasterObject.AAGroup then
      GameObject.FActor.SwitchAAGroup(Target.FActor.FMasterObject.AAGroup);
    GameObject.SetUseIdentityMatrix(True);
    Target.TryRootUseNoChildrenRecTransformation;
  end;
end;
{ @end $652DD0 }

{ @routine $652EDC DScriptGameObjectMyParentToChild }
procedure DScriptGameObjectMyParentToChild(const togohandle: Integer); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject, Target: TXGameObject;
  ID: Integer;
  UniqueObjects: TPersistentObjectList;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject = nil then Exit;
  GameObject := TagGameObject;
  Target := DMScript.GetGameObjectByHandle(togohandle);
  if (GameObject <> nil) and (Target <> nil) then
  begin
    GameObject.UnRequestPools;
    ID := GameObject.FUniqueID;
    GameObject.MoveTo(Target);
    UniqueObjects := DMScript.FProject.GetRender.Tree.FSpacePartition.FUniqueObjects;
    if (ID > 0) and (ID < UniqueObjects.Count) and (UniqueObjects.Get(ID) = nil) then
    begin
      UniqueObjects.Put(ID, GameObject);
      GameObject.FUniqueID := ID;
    end;
    GameObject.FActive := False;
    GameObject.FDirectionCacheDirty := True;
    if GameObject.FOwnerPlayer <> nil then TXPlayer(GameObject.FOwnerPlayer).RemoveGameObject(GameObject);
    GameObject.FSpatialData := nil;
    GameObject.RequestPools;
    if GameObject.FActor.FMasterObject.AAGroup <> Target.FActor.FMasterObject.AAGroup then
      GameObject.FActor.SwitchAAGroup(Target.FActor.FMasterObject.AAGroup);
    GameObject.SetUseIdentityMatrix(True);
    Target.TryRootUseNoChildrenRecTransformation;
  end;
end;
{ @end $652EDC }

{ @routine $652FF8 DScriptGetGameObjectValueIndExistedByHandle }
function DScriptGetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStateMachine.GetValueExisted(index)
  else
    Result := False;
end;
{ @end $652FF8 }

{ @routine $653028 DScriptGetGameObjectMyValueIndExisted }
function DScriptGetGameObjectMyValueIndExisted(const index: Integer): Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.GetStateMachine.GetValueExisted(index)
  else
    Result := False;
end;
{ @end $653028 }

{ @routine $653058 DScriptGetGameObjectIsParent }
function DScriptGetGameObjectIsParent(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActive
  else
    Result := False;
end;
{ @end $653058 }

{ @routine $65307C DScriptGameObjectMyResetDirUp }
procedure DScriptGameObjectMyResetDirUp; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FDirectionUp) then
    begin
      GameObject.FDirection.SetAsVector(GameObject.FObjectData.FDirectionUp.FDirection);
      GameObject.FUp.SetAsVector(GameObject.FObjectData.FDirectionUp.FUp);
    end;
  end;
end;
{ @end $65307C }

{ @routine $6530D8 DScriptGameObjectResetDirUpByHandle }
procedure DScriptGameObjectResetDirUpByHandle(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FDirectionUp) then
  begin
    GameObject.FDirection.SetAsVector(GameObject.FObjectData.FDirectionUp.FDirection);
    GameObject.FUp.SetAsVector(GameObject.FObjectData.FDirectionUp.FUp);
  end;
end;
{ @end $6530D8 }

{ @routine $653134 DScriptGetGameObjectChildStrExistsBaseNameByHandle }
function DScriptGetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: AnsiString): Integer; stdcall;
var
  GameObject, Child: TXGameObject;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then
  begin
    for Index := GameObject.CountChildGameObject - 1 downto 0 do
    begin
      Child := TXGameObject(GameObject.GetChildGameObject(Index));
      if Pos(LowerCase(csubbasename), LowerCase(Child.GetBaseName)) > 0 then
      begin
        Result := GameObjectObjToScriptHandle(Child);
        Break;
      end;
    end;
  end;
end;
{ @end $653134 }

{ @routine $6531EC DScriptGetGameObjectMyChildStrExistsBaseName }
function DScriptGetGameObjectMyChildStrExistsBaseName(const csubbasename: AnsiString): Integer; stdcall;
var
  TagGameObject: TXGameObject;
  GameObject, Child: TXGameObject;
  Index: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  Result := 0;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    for Index := GameObject.CountChildGameObject - 1 downto 0 do
    begin
      Child := TXGameObject(GameObject.GetChildGameObject(Index));
      if Pos(LowerCase(csubbasename), LowerCase(Child.GetBaseName)) > 0 then
      begin
        Result := GameObjectObjToScriptHandle(Child);
        Break;
      end;
    end;
  end;
end;
{ @end $6531EC }

{ @routine $6532AC DScriptGameObjectAnimationControllerStatesInclude }
procedure DScriptGameObjectAnimationControllerStatesInclude(const gohandle, state: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if not (TXAnimationControllerState(state) in GameObject.FAnimationController.Flags) then
      GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags + [TXAnimationControllerState(state)];
  end;
end;
{ @end $6532AC }

{ @routine $653304 DScriptGameObjectAnimationControllerStatesExclude }
procedure DScriptGameObjectAnimationControllerStatesExclude(const gohandle, state: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if (TXAnimationControllerState(state) in GameObject.FAnimationController.Flags) then
      GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [TXAnimationControllerState(state)];
  end;
end;
{ @end $653304 }

{ @routine $65335C DScriptGameObjectAddNewChild }
function DScriptGameObjectAddNewChild(const gohandle: Integer; const racename: AnsiString; const basename: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
  Child: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Child := GameObject.FastAddNewGameObject(basename, racename);
    if Child <> nil then Result := GameObjectObjToScriptHandle(Child)
    else Result := 0;
  end;
end;
{ @end $65335C }

{ @routine $653390 DScriptGameObjectCreateTLFAnimationChildrenBehaviour }
function DScriptGameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer; stdcall;
var
  GameObject, Item, TLFObject: TXGameObject;
  Animation: TXTLFAnimationChildrenBehaviour;
  Behaviours: TOSWCollection;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Item := DMScript.GetGameObjectByHandle(gobehhandle);
  TLFObject := DMScript.GetGameObjectByHandle(gotlfhandle);
  if (GameObject <> nil) and (Item <> nil) and (TLFObject <> nil) then
  begin
    Animation := nil;
    Behaviours := GameObject.Behaviours;
    for Index := Behaviours.FCount - 1 downto 0 do
      if (Behaviours.GetItems(Index) is TXTLFAnimationChildrenBehaviour) and
        (TXTLFAnimationChildrenBehaviour(Behaviours.GetItems(Index)).TLFObject = TLFObject) then
      begin
        Animation := TXTLFAnimationChildrenBehaviour(Behaviours.GetItems(Index));
        Break;
      end;
    if Animation = nil then
    begin
      Animation := TXTLFAnimationChildrenBehaviour.Create(GameObject.Behaviours);
      Animation.TLFObject := TLFObject;
    end;
    Animation.AddObject(Item);
    Result := GameObjectObjToScriptHandle(Animation);
  end;
end;
{ @end $653390 }

{ @routine $653474 DScriptGetGameObjectCountInTLFAnimationChildrenBehaviour }
function DScriptGetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer; stdcall;
var
  Animation: TXTLFAnimationChildrenBehaviour;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if Obj.GetBehavioursStored then
      Animation := TXTLFAnimationChildrenBehaviour(
        TOSWCollection(Obj.Behaviours).GetByClass(TXTLFAnimationChildrenBehaviour))
    else
      Animation := nil;
    if Animation <> nil then
      Result := Animation.GetCount
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $653474 }

{ @routine $6534C4 DScriptGameObjectDestroyTLFAnimationChildrenBehaviour }
procedure DScriptGameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetBehavioursStored then
  begin
    for Index := GameObject.Behaviours.FCount - 1 downto 0 do
      if GameObject.Behaviours.GetItems(Index) is TXTLFAnimationChildrenBehaviour then
      begin
        TXTLFAnimationChildrenBehaviour(GameObject.Behaviours.GetItems(Index)).CleanObjects;
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        ScriptUnregisterObj(GameObject.Behaviours.GetItems(Index));
        {$ENDIF}{$ENDIF}
        GameObject.Behaviours.GetItems(Index).Destroy;
      end;
  end;
end;
{ @end $6534C4 }

{ @routine $653548 DScriptGameObjectCreateTLFAnimationBehaviour }
function DScriptGameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer; stdcall;
var
  GameObject, Item, TLFObject: TXGameObject;
  Animation: TXTLFAnimationBehaviour;
  Behaviours: TOSWCollection;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Item := DMScript.GetGameObjectByHandle(gobehhandle);
  TLFObject := DMScript.GetGameObjectByHandle(gotlfhandle);
  if (GameObject <> nil) and (Item <> nil) and (TLFObject <> nil) then
  begin
    Animation := nil;
    Behaviours := GameObject.Behaviours;
    for Index := Behaviours.FCount - 1 downto 0 do
      if (Behaviours.GetItems(Index) is TXTLFAnimationBehaviour) and
        (TXTLFAnimationBehaviour(Behaviours.GetItems(Index)).TLFObject = TLFObject) then
      begin
        Animation := TXTLFAnimationBehaviour(Behaviours.GetItems(Index));
        Break;
      end;
    if Animation = nil then
    begin
      Animation := TXTLFAnimationBehaviour.Create(GameObject.Behaviours);
      Animation.TLFObject := TLFObject;
    end;
    Animation.AddObject(Item);
    Result := GameObjectObjToScriptHandle(Animation);
  end;
end;
{ @end $653548 }

{ @routine $65362C DScriptSetGameObjectMatrixByHandle }
procedure DScriptSetGameObjectMatrixByHandle(const gohandle: Integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Single); stdcall;
var
  GameObject, Root: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FPosition.FCoords[0] := posx;
    GameObject.FPosition.FCoords[1] := posy;
    GameObject.FPosition.FCoords[2] := posz;
    GameObject.FDirection.FCoords[0] := dirx;
    GameObject.FDirection.FCoords[1] := diry;
    GameObject.FDirection.FCoords[2] := dirz;
    GameObject.FUp.FCoords[0] := upx;
    GameObject.FUp.FCoords[1] := upy;
    GameObject.FUp.FCoords[2] := upz;
    Root := GameObject.GetRootParent;
    if not (VectorEquals(GameObject.FPosition.GetDirectAffine, NullVector) and
      VectorEquals(GameObject.FDirection.GetDirectAffine, ZVector) and
      VectorEquals(GameObject.FUp.GetDirectAffine, YVector) and
      VectorEquals(GameObject.FScale.GetDirectAffine, XYZVector)) then
      GameObject.SetUseIdentityMatrix(False)
    else
    begin
      GameObject.SetUseIdentityMatrix(True);
      GameObject.TryRootUseNoChildrenRecTransformation;
    end;
    TOSWBaseSceneObject(GameObject).CoordinateChanged(GameObject.FUp);
  end;
end;
{ @end $65362C }

{ @routine $653734 DScriptSetGameObjectUseIdentityMatrix }
procedure DScriptSetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.SetUseIdentityMatrix(val);
end;
{ @end $653734 }

{ @routine $653754 DScriptGetGameObjectUseIdentityMatrix }
function DScriptGetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.GetUseIdentityMatrix
  else
    Result := False;
end;
{ @end $653754 }

{ @routine $653778 DScriptSetGameObjectUseNoChildrenRecTransformationChanged }
procedure DScriptSetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.SetUseNoChildrenRecTransformationChanged(val);
end;
{ @end $653778 }

{ @routine $653798 DScriptGetGameObjectUseNoChildrenRecTransformationChanged }
function DScriptGetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.GetUseNoChildrenRecTransformationChanged
  else
    Result := False;
end;
{ @end $653798 }

{ @routine $6537BC DScriptGetGameObjectCountInTLFAnimationBehaviour }
function DScriptGetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer; stdcall;
var
  Animation: TXTLFAnimationBehaviour;
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    if Obj.GetBehavioursStored then
      Animation := TXTLFAnimationBehaviour(
        TOSWCollection(Obj.Behaviours).GetByClass(TXTLFAnimationBehaviour))
    else
      Animation := nil;
    if Animation <> nil then
      Result := Animation.GetCount
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6537BC }

{ @routine $65380C DScriptGameObjectDestroyTLFAnimationBehaviour }
procedure DScriptGameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetBehavioursStored then
  begin
    for Index := GameObject.Behaviours.FCount - 1 downto 0 do
      if GameObject.Behaviours.GetItems(Index) is TXTLFAnimationBehaviour then
      begin
        TXTLFAnimationBehaviour(GameObject.Behaviours.GetItems(Index)).CleanObjects;
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        ScriptUnregisterObj(GameObject.Behaviours.GetItems(Index));
        {$ENDIF}{$ENDIF}
        GameObject.Behaviours.GetItems(Index).Destroy;
      end;
    GameObject.TryRootUseNoChildrenRecTransformation;
  end;
end;
{ @end $65380C }

{ @routine $653898 DScriptGameObjectDestroyByHandle }
procedure DScriptGameObjectDestroyByHandle(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterGameObjectTree(GameObject);
    {$ENDIF}{$ENDIF}
    GameObject.Destroy;
  end;
end;
{ @end $653898 }

{ @routine $6538B8 DScriptGameObjectRequestToDestroyByHandle }
procedure DScriptGameObjectRequestToDestroyByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    DMScript.FProject.FRecordManager.RequestToDestroy(GameObject);
end;
{ @end $6538B8 }

{ @routine $6538E8 DScriptGameObjectGetUseableSeasonMaterialCount }
function DScriptGameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Material: TXMeshMaterialProperty;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    if GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FMaterial) and
      (GameObject.GetMaterialIndex >= 0) then
    begin
      Material := GameObject.FObjectData.FMaterial.GetMeshMaterial(GameObject.GetActorIndex);
      if (Material <> nil) and Material.FUseSeasonMaterial then
        case season of
          0: Result := Material.FUseableSummerMaterials.Count;
          1: Result := Material.FUseableAutumnMaterials.Count;
          2: Result := Material.FUseableWinterMaterials.Count;
          3: Result := Material.FUseableSpringMaterials.Count;
        end;
    end;
end;
{ @end $6538E8 }

{ @routine $653990 DScriptGameObjectIsSeasonMaterialCompatible }
function DScriptGameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
  Material: TXMeshMaterialProperty;
begin
  Result := False;
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    if Obj.FObjectData.GetPropertyEnabled(Obj.FObjectData.FMaterial) and (Obj.GetMaterialIndex >= 0) then
    begin
      Material := Obj.FObjectData.FMaterial.GetMeshMaterial(Obj.GetActorIndex);
      if Material <> nil then
        if Material.FUseSeasonMaterial then
          case season of
            0: Result := Material.FUseableSummerMaterials.IndexOf(Obj.GetMaterialName) > -1;
            1: Result := Material.FUseableAutumnMaterials.IndexOf(Obj.GetMaterialName) > -1;
            2: Result := Material.FUseableWinterMaterials.IndexOf(Obj.GetMaterialName) > -1;
            3: Result := Material.FUseableSpringMaterials.IndexOf(Obj.GetMaterialName) > -1;
          end;
    end;
end;
{ @end $653990 }

{ @routine $653ABC DScriptGameObjectIsSeasonMaterialSame }
function DScriptGameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
  Material: TXMeshMaterialProperty;
begin
  Result := False;
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
    if Obj.FObjectData.GetPropertyEnabled(Obj.FObjectData.FMaterial) and (Obj.GetMaterialIndex >= 0) then
    begin
      Material := Obj.FObjectData.FMaterial.GetMeshMaterial(Obj.GetActorIndex);
      if Material <> nil then
        if Material.FUseSeasonMaterial and (Material.FUseableSummerMaterials.Count > 0) and
           (Material.FUseableAutumnMaterials.Count > 0) and (Material.FUseableWinterMaterials.Count > 0) and
           (Material.FUseableSpringMaterials.Count > 0) then
          if SameText(Material.FUseableSummerMaterials[0], Obj.GetMaterialName) then
            if SameText(Material.FUseableAutumnMaterials[0], Obj.GetMaterialName) then
              if SameText(Material.FUseableWinterMaterials[0], Obj.GetMaterialName) then
                if SameText(Material.FUseableSpringMaterials[0], Obj.GetMaterialName) then
                  Result := True;
    end;
end;
{ @end $653ABC }

{ @routine $653C5C DScriptGameObjectRestartAutoChildrenProperty }
procedure DScriptGameObjectRestartAutoChildrenProperty(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FAutoChildren) then
      GameObject.SetAutoChildrenProperty(GameObject.FObjectData.FAutoChildren);
  end;
end;
{ @end $653C5C }

{ @routine $653CA0 DScriptGetGameObjectsBetweenGroupHandle }
function DScriptGetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer; stdcall;
var
  GameObject, Target: TXGameObject;
  Group: TXGroup;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Target := DMScript.GetGameObjectByHandle(targetgohandle);
  if (GameObject <> nil) and (Target <> nil) then
  begin
    Group := TXGroup(GameObject.FGroup);
    if Group <> nil then
      Result := GetScriptHandleByGroup(Group.GetGroupBetweenGroupCoord(GameObject.FPosition.GetAsAffineVector, Target.FPosition.GetAsAffineVector));
  end;
end;
{ @end $653CA0 }

{ @routine $653D18 DScriptGameObjectCalcPathAdvByHandle }
function DScriptGameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Single; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: AnsiString; const calcasap: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Start, Finish: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    SetVector(Start, GameObject.FPosition.GetAsAffineVector);
    SetVector(Finish, endx, 0, endz);
    if usethread then
    begin
      DMScript.FProject.FMap.FWorld.PathDataThreadCalc(GameObject.FCollisionData, Start, Finish, useclear, curind, skipcount, maxwavedepth, onthreadstate, calcasap);
      Result := GameObject.FTagPathDataThread;
    end
    else Result := GameObject.CalcPath(Start, Finish, useclear, curind, skipcount, maxwavedepth);
  end
  else Result := 0;
end;
{ @end $653D18 }

{ @routine $653DCC DScriptGameObjectCalcPathByHandle }
function DScriptGameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Single; usethread, useclear: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Start, Finish: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    SetVector(Start, GameObject.FPosition.GetAsAffineVector);
    SetVector(Finish, endx, 0, endz);
    if usethread then
    begin
      DMScript.FProject.FMap.FWorld.PathDataThreadCalc(GameObject.FCollisionData, Start, Finish, True, 0, 0, 60, '', False);
      Result := GameObject.FTagPathDataThread;
    end
    else Result := GameObject.CalcPath(Start, Finish, useclear, 0, 0, 60);
  end
  else Result := 0;
end;
{ @end $653DCC }

{ @routine $653E68 DScriptGameObjectCalcPathExtByHandle }
function DScriptGameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Single; usethread, useclear: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Start, Finish: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    SetVector(Start, startx, 0, startz);
    SetVector(Finish, endx, 0, endz);
    if usethread then
    begin
      DMScript.FProject.FMap.FWorld.PathDataThreadCalc(GameObject.FCollisionData, Start, Finish, True, 0, 0, 60, '', False);
      Result := GameObject.FTagPathDataThread;
    end
    else Result := GameObject.CalcPath(Start, Finish, useclear, 0, 0, 60);
  end
  else Result := 0;
end;
{ @end $653E68 }

{ @routine $653F00 DScriptSetGameObjectTagPathDataThread }
procedure DScriptSetGameObjectTagPathDataThread(const gohandle, tag: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FTagPathDataThread := tag;
end;
{ @end $653F00 }

{ @routine $653F24 DScriptGetGameObjectTagPathDataThread }
function DScriptGetGameObjectTagPathDataThread(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FTagPathDataThread
  else
    Result := 0;
end;
{ @end $653F24 }

{ @routine $653F48 DScriptGetGameObjectDoProcessFriendsStateLogic0 }
function DScriptGetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean; stdcall;
var
  GameObject, Other: TXGameObject;
  Player, OtherPlayer: TXPlayer;
  Index, TargetSector, Tag: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := True;
  if GameObject <> nil then
    if GameObject.CountCollidedObjects > fmycountcollidedobjects_greater then
    begin
      Player := TXPlayer(GameObject.FOwnerPlayer);
      TargetSector := Ord(GameObject.FMoveData.GetMoveRelativeQuarter);
      for Index := GameObject.CountCollidedObjects - 1 downto 0 do
      begin
        Other := TXGameObject(GameObject.GetCollidedObject(Index));
        OtherPlayer := TXPlayer(Other.FOwnerPlayer);
        if Other.GetPlayableObject and ((OtherPlayer = Player) or Player.IsFriendPlayer(OtherPlayer)) and
          (Ord(GameObject.GetRelativeQuarterExt(Other, ffov)) = TargetSector) then
        begin
          Tag := Other.FCollidedTag;
          if (Tag <> fhiscollidedtag_equal) and
            ((Tag >= fhiscollidedtag_gequal) or
            ((Other.FMoveData.IsEndPointIndex = fhisisendpointindex_equal) and
            (Ord(Other.GetRelativeQuarterExt(GameObject, ffov)) <> fhisrelativequarter_notequal))) then
          begin
            Result := False;
            Exit;
          end;
        end;
      end;
    end;
end;
{ @end $653F48 }

{ @routine $65405C DScriptGameObjectDoProcessFriendsStateLogic1 }
procedure DScriptGameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: AnsiString; fhisrelquart_equal, fmyrelq_equal: Integer); stdcall;
var
  GameObject, Other: TXGameObject;
  Group, OtherGroup: TXGroup;
  Player, OtherPlayer: TXPlayer;
  StateIndex, Index, Count: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetPlayableObject and
    (GameObject.FCollidedTag = fcoltag_equal) and
    (GameObject.CountCollidedObjects > fcountcolobjs_greater) then
  begin
    Group := TXGroup(GameObject.FGroup);
    if Group <> nil then
    begin
      Count := Group.FStateMachine.GetIntValueByInd(fgroupstackindextoincval) + 1;
      Group.FStateMachine.SetIntValueByInd(fgroupstackindextoincval, Count);
    end;
    GameObject.FCollidedTag := fcoltagtoset;
    StateIndex := GameObject.FObjectData.FStateMachine.FStateMachine.IndexOfState(fexecutestate);
    if StateIndex <> -1 then GameObject.GetStateMachine.ExecuteStateByIndex(StateIndex);
    DMScript.FIntegerArray.Clear;
    while GameObject <> nil do
    begin
      Player := TXPlayer(GameObject.FOwnerPlayer);
      for Index := GameObject.CountCollidedObjects - 1 downto 0 do
      begin
        Other := TXGameObject(GameObject.GetCollidedObject(Index));
        if Other.GetPlayableObject and (Other.FCollidedTag = fcoltag_equal) and
          (Other.CountCollidedObjects > fcountcolobjs_greater) then
        begin
          OtherPlayer := TXPlayer(Other.FOwnerPlayer);
          if ((Player = OtherPlayer) or Player.IsFriendPlayer(OtherPlayer)) and
            (Ord(Other.GetRelativeQuarterExt(GameObject, ffov)) = fhisrelquart_equal) and
            (Ord(GameObject.GetRelativeQuarterExt(Other, ffov)) = fmyrelq_equal) then
          begin
            DMScript.FIntegerArray.Push(Other);
            OtherGroup := TXGroup(Other.FGroup);
            if OtherGroup <> nil then
            begin
              Count := OtherGroup.FStateMachine.GetIntValueByInd(fgroupstackindextoincval) + 1;
              OtherGroup.FStateMachine.SetIntValueByInd(fgroupstackindextoincval, Count);
            end;
            Other.FCollidedTag := fcoltagtoset;
            if SameText(Other.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), fexecutestate) then
              Other.ExecuteStateByIndex(StateIndex)
            else
            begin
              StateIndex := Other.FObjectData.FStateMachine.FStateMachine.IndexOfState(fexecutestate);
              if StateIndex <> -1 then Other.ExecuteStateByIndex(StateIndex);
            end;
          end;
        end;
      end;
      GameObject := TXGameObject(DMScript.FIntegerArray.Pop);
    end;
  end;
end;
{ @end $65405C }

{ @routine $6543D8 DScriptGObjDoProcFrndsStLog2 }
procedure DScriptGObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: AnsiString); stdcall;
var
  GameObject, Other: TXGameObject;
  Player: TXPlayer;
  Group, OtherGroup: TXGroup;
  Index, FalseStateIndex, TrueStateIndex, Count: Integer;
  OtherPlayer: TXPlayer;

  // @nested $6542CC CanMove
  function CanMove(GameObject: TXGameObject; Player: TXPlayer; Excluded: TXGameObject): Boolean; // @addr $6542CC
  var
    Other: TXGameObject;
    Index, TargetSector: Integer;
    OtherPlayer: TXPlayer;
  begin
    Result := True;
    if (GameObject.FMoveData.IsEndPointIndex = fisendpind_equal) and
      (GameObject.CountCollidedObjects > fcountcolobjs_greater) then
    begin
      TargetSector := Ord(GameObject.FMoveData.GetMoveRelativeQuarter);
      for Index := GameObject.CountCollidedObjects - 1 downto 0 do
      begin
        Other := TXGameObject(GameObject.GetCollidedObject(Index));
        OtherPlayer := TXPlayer(Other.FOwnerPlayer);
        if (Other <> Excluded) and Other.GetPlayableObject and
          ((OtherPlayer = Player) or Player.IsFriendPlayer(OtherPlayer)) and
          (Other.FMoveData.IsEndPointIndex = fisendpind_equal) then
          if (Ord(GameObject.GetRelativeQuarterExt(Other, ffov)) = TargetSector) and
            (Ord(Other.GetRelativeQuarterExt(GameObject, ffov)) <> frelquart_notequal) then
          begin
            Result := False;
            Exit;
          end;
      end;
    end;
  end;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    TrueStateIndex := -1;
    Player := TXPlayer(GameObject.FOwnerPlayer);
    if GameObject.GetPlayableObject and (GameObject.FCollidedTag = fcoltag_equal) and
      CanMove(GameObject, Player, nil) then
    begin
      Group := TXGroup(GameObject.FGroup);
      if Group <> nil then
      begin
        Count := Group.FStateMachine.GetIntValueByInd(fgrstackindtodecv) - 1;
        Group.FStateMachine.SetIntValueByInd(fgrstackindtodecv, Count);
      end;
      GameObject.FCollidedTag := fcoltagtoset;
      FalseStateIndex := GameObject.FObjectData.FStateMachine.FStateMachine.IndexOfState(fexecstendpind_false);
      if FalseStateIndex <> -1 then GameObject.GetStateMachine.ExecuteStateByIndex(FalseStateIndex);
    end;
    for Index := GameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GameObject.GetCollidedObject(Index));
      OtherPlayer := TXPlayer(Other.FOwnerPlayer);
      if Other.GetPlayableObject and (Other.FCollidedTag = fcoltag_equal) then
      begin
        if ((Player = OtherPlayer) or Player.IsFriendPlayer(OtherPlayer)) and
          (Other.GetRelativeQuarterExt(GameObject, ffov) = Other.FMoveData.GetMoveRelativeQuarter) and
          CanMove(Other, OtherPlayer, GameObject) then
        begin
          OtherGroup := TXGroup(Other.FGroup);
          if OtherGroup <> nil then
          begin
            Count := OtherGroup.FStateMachine.GetIntValueByInd(fgrstackindtodecv) - 1;
            OtherGroup.FStateMachine.SetIntValueByInd(fgrstackindtodecv, Count);
          end;
          Other.FCollidedTag := fcoltagtoset;
          if Other.FMoveData.IsEndPointIndex then
          begin
            if SameText(Other.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(TrueStateIndex), fexecstendpind_true) then
              Other.ExecuteStateByIndex(TrueStateIndex)
            else
            begin
              TrueStateIndex := Other.FObjectData.FStateMachine.FStateMachine.IndexOfState(fexecstendpind_true);
              if TrueStateIndex <> -1 then Other.ExecuteStateByIndex(TrueStateIndex);
            end;
          end
          else
          begin
            if SameText(Other.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(FalseStateIndex), fexecstendpind_false) then
              Other.ExecuteStateByIndex(FalseStateIndex)
            else
            begin
              FalseStateIndex := Other.FObjectData.FStateMachine.FStateMachine.IndexOfState(fexecstendpind_false);
              if FalseStateIndex <> -1 then Other.ExecuteStateByIndex(FalseStateIndex);
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $6543D8 }

{ @routine $654690 DScriptGetGameObjectDoProcessFriendsStateLogic3 }
function DScriptGetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer; stdcall;
var
  MyObject, GameObject, Other: TXGameObject;
  Player: TXPlayer;
  Index, TargetSector: Integer;
  OtherPlayer: TXPlayer;
begin
  MyObject := DMScript.GetGameObjectByHandle(myhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 1;
  if (MyObject <> nil) and (GameObject <> nil) then
  begin
    Player := TXPlayer(GameObject.FOwnerPlayer);
    if GameObject.CountCollidedObjects > fcountcolobjs_greater then
    begin
      TargetSector := Ord(GameObject.FMoveData.GetMoveRelativeQuarter);
      for Index := GameObject.CountCollidedObjects - 1 downto 0 do
      begin
        Other := TXGameObject(GameObject.GetCollidedObject(Index));
        OtherPlayer := TXPlayer(Other.FOwnerPlayer);
        if (Other <> MyObject) and Other.GetPlayableObject and
          (Other.FMoveData.IsEndPointIndex = fisendpind_equal) and
          ((OtherPlayer = Player) or Player.IsFriendPlayer(OtherPlayer)) and
          (Ord(GameObject.GetRelativeQuarterExt(Other, ffov)) = TargetSector) and
          (Ord(Other.GetRelativeQuarterExt(GameObject, ffov)) <> frelquart_notequal) then
        begin
          Result := 0;
          Exit;
        end;
      end;
    end;
  end;
end;
{ @end $654690 }

{ @routine $6547AC DScriptGetGameObjectDoFindEnemyStateLogic0 }
function DScriptGetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer; stdcall;
var
  GameObject, Other: TXGameObject;
  OtherPlayer, Player: TXPlayer;
  Index, Value: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := 0;
  if GameObject <> nil then
  begin
    Player := TXPlayer(GameObject.FOwnerPlayer);
    for Index := GameObject.CountCollidedObjects - 1 downto 0 do
    begin
      Other := TXGameObject(GameObject.GetCollidedObject(Index));
      if Other.GetPlayableObject then
      begin
        OtherPlayer := TXPlayer(Other.FOwnerPlayer);
        if Player.IsEnemyPlayer(OtherPlayer) then
        begin
        Value := Other.GetStateMachine.GetIntValueByInd(fgameobjectstackindex);
        if (Value <> fgameobjectstackval_notequal) or
          ((Value = fgameobjectstackval_equal) and
          ((Other.FStatesTagDirect and fcstatestagstatemove_and) <= fcenummovewalk_lequal)) then
        begin
          Result := GameObjectObjToScriptHandle(Other);
          Exit;
        end;
        end;
      end;
    end;
  end;
end;
{ @end $6547AC }

{ @routine $654854 DScriptDoGameObjectProcLogic0AnimationReachedInf }
procedure DScriptDoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Target: TObject;
  CollidedTag, StatesTag: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    StatesTag := GameObject.FStatesTagDirect;
    if GameObject.GetPlayableObject then
    begin
      CollidedTag := GameObject.FCollidedTag;
      if CollidedTag > 1 then
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        case CollidedTag of
          3:
            DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
          4:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target <> nil) and TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(dofightdefence2continuestate)
              else
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
          2:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target = nil) or not TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
        end;
        if acsRandomFrame in GameObject.FAnimationController.Flags then
          GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [acsRandomFrame];
      end
    end
    else if (StatesTag and cenumactionresurrect) <> 0 then
      DMScript.FCurrentStateMachine.ExecuteState(resurrectstate);
  end;
end;
{ @end $654854 }

{ @routine $654998 DScriptDoGameObjectProcLogic0AnimationReachedInfArch }
procedure DScriptDoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Target: TObject;
  CollidedTag, StatesTag: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    StatesTag := GameObject.FStatesTagDirect;
    if GameObject.GetPlayableObject then
    begin
      CollidedTag := GameObject.FCollidedTag;
      if CollidedTag > 1 then
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        case CollidedTag of
          3:
            DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
          4:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target <> nil) and TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(dofightdefence2continuestate)
              else
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
          2:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target = nil) or not TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
        end;
        if acsRandomFrame in GameObject.FAnimationController.Flags then
          GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [acsRandomFrame];
      end
      else if DMScript.FCurrentStateMachine.GetIntValueByInd(cgostack_wpnstate) <> 0 then
      begin
        DMScript.FCurrentStateMachine.ExecuteState(firecontinuestate);
        if acsRandomFrame in GameObject.FAnimationController.Flags then
          GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [acsRandomFrame];
      end;
    end
    else if (StatesTag and cenumactionresurrect) <> 0 then
      DMScript.FCurrentStateMachine.ExecuteState(resurrectstate);
  end;
end;
{ @end $654998 }

{ @routine $654B20 DScriptDoGameObjectProcLogic0AnimationReachedCav }
procedure DScriptDoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Target: TObject;
  CollidedTag, StatesTag: Integer;
  Action: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if GameObject.GetPlayableObject then
    begin
      StatesTag := GameObject.FStatesTagDirect;
      CollidedTag := GameObject.FCollidedTag;
      if CollidedTag > 1 then
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        case CollidedTag of
          3:
            DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
          4:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target <> nil) and TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(dofightdefence2continuestate)
              else
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
          2:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target = nil) or not TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(continueteststate);
            end;
        end;
        if acsRandomFrame in GameObject.FAnimationController.Flags then
          GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [acsRandomFrame];
      end
      else
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        Action := DMScript.FCurrentStateMachine.GetIntValueByInd(cgostack_action);
        if (Action >= cenummovewalk) and (Action <= cenummoverun) then
          DMScript.FCurrentStateMachine.ExecuteState(dospeedcontrolstate);
      end;
    end;
  end;
end;
{ @end $654B20 }

{ @routine $654C84 DScriptDoGameObjectProcLogic0AnimationReachedCavArch }
procedure DScriptDoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: AnsiString); stdcall;
var
  TagGameObject: TXGameObject;
  GameObject: TXGameObject;
  Target: TObject;
  CollidedTag, StatesTag: Integer;
  Action: Integer;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
  begin
    GameObject := TagGameObject;
    if GameObject.GetPlayableObject then
    begin
      StatesTag := GameObject.FStatesTagDirect;
      CollidedTag := GameObject.FCollidedTag;
      if CollidedTag > 1 then
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        case CollidedTag of
          3:
            DMScript.FCurrentStateMachine.ExecuteState(continuetest);
          4:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target <> nil) and TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(dofightdefence2continue)
              else
                DMScript.FCurrentStateMachine.ExecuteState(continuetest);
            end;
          2:
            begin
              if GameObject.FStateTargetObject is TXGameObject then
                Target := GameObject.FStateTargetObject
              else
                Target := nil;
              if (Target = nil) or not TXGameObject(Target).GetPlayableObject then
                DMScript.FCurrentStateMachine.ExecuteState(continuetest);
            end;
        end;
        if acsRandomFrame in GameObject.FAnimationController.Flags then
          GameObject.FAnimationController.Flags := GameObject.FAnimationController.Flags - [acsRandomFrame];
      end
      else
      begin
        GameObject.SetTagStates(StatesTag and not cenumactionfight);
        Action := DMScript.FCurrentStateMachine.GetIntValueByInd(cgostack_action);
        if (Action >= cenummovewalk) and (Action <= cenummoverun) then
          DMScript.FCurrentStateMachine.ExecuteState(dospeedcontrol);
        if DMScript.FCurrentStateMachine.GetIntValueByInd(cgostack_wpnstate) <> 0 then
          DMScript.FCurrentStateMachine.ExecuteState(firecontinue);
      end;
    end;
  end;
end;
{ @end $654C84 }

{$IFDEF FPC}
var
  gCachedPoolPlayers: TXPlayers = nil;
  gCachedPoolPlayerCount: Integer = -1;
  gCachedPoolPlayer: TXPlayer = nil;

function GetPoolPlayerFast: TXPlayer; inline;
var
  Players: TXPlayers;
begin
  Players := DMScript.GetPlayers;
  if (Players = gCachedPoolPlayers) and (Players.Count = gCachedPoolPlayerCount) and
     (gCachedPoolPlayer <> nil) then
  begin
    Result := gCachedPoolPlayer;
    Exit;
  end;
  Result := Players.GetPlayerByName('@pool');
  if Result <> nil then
  begin
    gCachedPoolPlayers := Players;
    gCachedPoolPlayerCount := Players.Count;
    gCachedPoolPlayer := Result;
  end;
end;
{$ENDIF}

{ @routine $654E0C DScriptCreatePoolGameObjectHandle }
function DScriptCreatePoolGameObjectHandle(const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
  GameObject: TXGameObject;
  Position: TAffineVector;
  {$IFDEF FPC}
  LastIdx: Integer;
  {$ENDIF}
begin
  Result := 0;
  {$IFDEF FPC}
  Player := GetPoolPlayerFast;
  {$ELSE}
  Player := DMScript.GetPlayers.GetPlayerByName('@pool');
  {$ENDIF}
  if Player = nil then
  begin
    Player := DMScript.FProject.FPlayers.Add;
    Player.SetPlayerRace(DMScript.FProject.Races.GetRaceByName('misc'));
    Player.FCurrentPlayerName := '@pool';
    Player.SetControlMode(cmPlayer);
    Player.FEnabled := True;
    Player.FSkipSave := True;
    {$IFDEF FPC}
    gCachedPoolPlayers := DMScript.GetPlayers;
    gCachedPoolPlayerCount := gCachedPoolPlayers.Count;
    gCachedPoolPlayer := Player;
    {$ENDIF}
  end;
  Group := TXGroups(Player.FGroups).GetGroupByName(basename);
  Position[0] := positionx;
  Position[1] := positiony;
  Position[2] := positionz;
  if (Group <> nil) and (Group.GetCountGameObjects > 0) then
  begin
    {$IFDEF FPC}
    LastIdx := Group.GetCountGameObjects - 1;
    GameObject := Group.GetGameObject(LastIdx);
    Group.DeleteGameObjectNoRebuildCmds(LastIdx);
    if not Group.FNoRebuildCmds then
      Group.RebuildCmds;
    {$ELSE}
    GameObject := Group.GetGameObject(Group.GetCountGameObjects - 1);
    Group.RemoveGameObject(GameObject);
    {$ENDIF}
    GameObject.FPosition.SetAsAffineVector(Position);
  end
  else
    GameObject := TXGameObject(Player.AddNewGameObject(racename, basename, Position, nil, nil, nil, nil, nil, nil, nil));
  Result := GameObjectObjToScriptHandle(GameObject);
end;
{ @end $654E0C }

{ @routine $654F24 DScriptFreeToPoolGameObjectHandle }
procedure DScriptFreeToPoolGameObjectHandle(gohandle: Integer); stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
  GameObject: TXGameObject;
  UnusedPosition: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject = nil then Exit;
  {$IFDEF FPC}
  Player := GetPoolPlayerFast;
  {$ELSE}
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName('@pool'));
  {$ENDIF}
  if Player = nil then
  begin
    Player := DMScript.FProject.FPlayers.Add;
    Player.SetPlayerRace(DMScript.FProject.Races.GetRaceByName('misc'));
    Player.FCurrentPlayerName := '@pool';
    Player.SetControlMode(cmPlayer);
    Player.FEnabled := True;
    Player.FSkipSave := True;
    {$IFDEF FPC}
    gCachedPoolPlayers := DMScript.GetPlayers;
    gCachedPoolPlayerCount := gCachedPoolPlayers.Count;
    gCachedPoolPlayer := Player;
    {$ENDIF}
  end;
  Group := TXGroups(Player.FGroups).GetGroupByName(GameObject.GetBaseName);
  if Group = nil then
  begin
    Group := TXGroup(Player.AddNewGroup);
    Group.GroupName := GameObject.GetBaseName;
    Group.Enabled := False;
    Group.FNoRebuildCmds := True;
  end;
  Group.AddGameObject(GameObject);
end;
{ @end $654F24 }

{ @routine $655058 DScriptFreeToPoolGameObjectTimeoutHandle }
procedure DScriptFreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Single); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    TXPoolBehaviour(GameObject.Behaviours.GetOrCreate(TXPoolBehaviour)).TimeOut := Timeout;
  end;
end;
{ @end $655058 }

{ @routine $65508C DScriptGetGameObjectRaceTag }
function DScriptGetGameObjectRaceTag(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Result := TXRace(GameObject.GetRace).FTag;
  end
  else Result := 0;
end;
{ @end $65508C }

{ @routine $6550B8 DScriptOctreeRayCastIntersect }
function DScriptOctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Single; dir_x, dir_y, dir_z: Single; var p_x, p_y, p_z: Single; var n_x, n_y, n_z: Single): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Point, Normal: TVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Result := GameObject.OctreeRayCastIntersect(VectorMake(rs_x, rs_y, rs_z, 1), VectorMake(dir_x, dir_y, dir_z, 0), @Point, @Normal);
    p_x := Point[0];
    p_y := Point[1];
    p_z := Point[2];
    n_x := Normal[0];
    n_y := Normal[1];
    n_z := Normal[2];
  end;
end;
{ @end $6550B8 }

{ @routine $655150 DScriptOctreeRayCastIntersectChildren }
function DScriptOctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Single; dir_x, dir_y, dir_z: Single; var p_x, p_y, p_z: Single; var n_x, n_y, n_z: Single): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Point, Normal: TVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Result := GameObject.OctreeRayCastIntersectChildren(VectorMake(rs_x, rs_y, rs_z, 1), VectorMake(dir_x, dir_y, dir_z, 0), Point, Normal);
    p_x := Point[0];
    p_y := Point[1];
    p_z := Point[2];
    n_x := Normal[0];
    n_y := Normal[1];
    n_z := Normal[2];
  end;
end;
{ @end $655150 }

{ @routine $6551E8 DScriptGameObjectResetFrameAnimationBlend }
procedure DScriptGameObjectResetFrameAnimationBlend(gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.ResetFrameAnimationBlend;
end;
{ @end $6551E8 }

{ @routine $655208 DScriptSetGameObjectOrientationByHandle }
procedure DScriptSetGameObjectOrientationByHandle(gohandle: Integer; up_x: Single; up_y: Single; up_z: Single; dir_x: Single; dir_y: Single; dir_z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Obj.FUp.FCoords[0] := up_x;
    Obj.FUp.FCoords[1] := up_y;
    Obj.FUp.FCoords[2] := up_z;
    Obj.FDirection.SetVector(dir_x, dir_y, dir_z);
  end;
end;
{ @end $655208 }

{ @routine $655248 DScriptGetGameObjectOrientationByHandle }
procedure DScriptGetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Single; var up_y: Single; var up_z: Single; var dir_x: Single; var dir_y: Single; var dir_z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    dir_x := GameObject.FDirection.FCoords[0];
    dir_y := GameObject.FDirection.FCoords[1];
    dir_z := GameObject.FDirection.FCoords[2];
    up_x := GameObject.FUp.FCoords[0];
    up_y := GameObject.FUp.FCoords[1];
    up_z := GameObject.FUp.FCoords[2];
  end
  else
  begin
    dir_x := 1;
    dir_y := 0;
    dir_z := 0;
    up_x := 0;
    up_y := 1;
    up_z := 0;
  end;
end;
{ @end $655248 }

{ @routine $6552C8 DScriptGetGameObjectParentHandle }
function DScriptGetGameObjectParentHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(GameObject.FParent)
  else
    Result := 0;
end;
{ @end $6552C8 }

{ @routine $6552E8 DScriptSetGameObjectBVTestEnabledByHandle }
procedure DScriptSetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetBVTestEnabled(val);
end;
{ @end $6552E8 }

{ @routine $655308 DScriptGetGameObjectBVTestEnabledByHandle }
function DScriptGetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetBVTestEnabled
  else
    Result := False;
end;
{ @end $655308 }

{ @routine $65532C DScriptSetGameObjectBVTestShpereRadiusByHandle }
procedure DScriptSetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetBVTestShpereRadius(val);
end;
{ @end $65532C }

{ @routine $65534C DScriptGetGameObjectBVTestShpereRadiusByHandle }
function DScriptGetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetBVTestShpereRadius
  else
    Result := 0;
end;
{ @end $65534C }

{ @routine $65537C DScriptSetGameObjectCollisionPriorityByHandle }
procedure DScriptSetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.SetCollisionPriority(aprior);
end;
{ @end $65537C }

{ @routine $65539C DScriptGetGameObjectCollisionPriorityByHandle }
function DScriptGetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCollisionPriority
  else
    Result := 0;
end;
{ @end $65539C }

{ @routine $6553C0 DScriptGameObjectCheckLine }
function DScriptGameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Single; var resx: Single; var resz: Single): Integer; stdcall;
var
  Hit: TAffineVector;
  GameObject: TXGameObject;
begin
  Hit := NullVector;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) then
    Result := Ord(GameObject.FCollisionData.CheckLine(AffineVectorMake(lsx, 0, lsz), AffineVectorMake(lex, 0, lez), Hit))
  else
    Result := 0;
  resx := Hit[0];
  resz := Hit[2];
end;
{ @end $6553C0 }

{ @routine $655450 DScriptGetWallCollidedCount }
function DScriptGetWallCollidedCount(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Block: TXMainWallBlockItem;
  Wall: TXCastleWall;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Block := TXWallConstructor(DMScript.FProject.WallConstructor).GetWallBlockByGameObjectCustomName(GameObject.GetCustomName);
    if Block <> nil then
    begin
      Wall := TXWallConstructor(DMScript.FProject.WallConstructor).GetWallByWallBlock(Block);
      if Wall <> nil then
        Result := Wall.OccupiedCellCount;
    end;
  end;
end;
{ @end $655450 }

{ @routine $6554E4 DScriptGetWallMaxCollidedCount }
function DScriptGetWallMaxCollidedCount(gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Block: TXMainWallBlockItem;
  Wall: TXCastleWall;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Block := TXWallConstructor(DMScript.FProject.WallConstructor).GetWallBlockByGameObjectCustomName(GameObject.GetCustomName);
    if Block <> nil then
    begin
      Wall := TXWallConstructor(DMScript.FProject.WallConstructor).GetWallByWallBlock(Block);
      if Wall <> nil then
        Result := Wall.GetGridRows * Wall.GetGridCols;
    end;
  end;
end;
{ @end $6554E4 }

{ @routine $65558C DScriptSetGameObjectColIntMaskOptionsByHandle }
procedure DScriptSetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FCollisionData.FFlags := [];
    if optest then
      GameObject.FCollisionData.FFlags :=
        GameObject.FCollisionData.FFlags + [coTest];
    if opwrite then
      GameObject.FCollisionData.FFlags :=
        GameObject.FCollisionData.FFlags + [coWrite];
    GameObject.DoCollisionInterfaceChanged;
  end;
end;
{ @end $65558C }

{ @routine $6555FC DScriptSetGameObjectColIntMaskTestTypeOptionByHandle }
procedure DScriptSetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FCollisionData.FMode := TXCollisionTestTypeOption(GetEnumByName(cTXCollisionTestTypeOption, testtypeoption, Ord(GameObject.FCollisionData.FMode)));
    GameObject.DoCollisionInterfaceChanged;
  end;
end;
{ @end $6555FC }

{ @routine $655648 DScriptSetGameObjectColIntMaskTestPriorityOptionByHandle }
procedure DScriptSetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FCollisionData.PriorityComparison := TXCollisionTestPriorityOption(GetEnumByName(cTXCollisionTestPriorityOption, testpriorityoption, Ord(GameObject.FCollisionData.PriorityComparison)));
    GameObject.DoCollisionInterfaceChanged;
  end;
end;
{ @end $655648 }

procedure DScriptSetGameObjectColIntMaskTestUnitOptionByHandle(const gohandle: Integer; const testunitoption: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FCollisionData.TestUnitOption := TXCollisionTestUnitOption(GetEnumByName(cTXCollisionTestUnitOption, testunitoption, Ord(GameObject.FCollisionData.TestUnitOption)));
    GameObject.DoCollisionInterfaceChanged;
  end;
end;

{ @routine $655694 DScriptSetGameObjectVisualPropertiesByHandle }
procedure DScriptSetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: AnsiString); stdcall;
var
  Item: TXObjectItem;
  GameObject: TXGameObject;
  Race: TXRace;
  Objects: TXObjectCollection;
  Direction, Up: TAffineVector;
  Times: TProgressTimes;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if newrace = '' then Race := TXRace(GameObject.GetRace)
    else Race := DMScript.FProject.Races.GetRaceByName(newrace);
    if Race <> nil then Objects := Race.FObjectCollection else Objects := nil;
    if Objects <> nil then Item := Objects.FindObjectItemBaseName(newbase) else Item := nil;
    if Item <> nil then
    begin
      Direction := GameObject.FDirection.GetAsAffineVector;
      Up := GameObject.FUp.GetAsAffineVector;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if GameObject.GetBehavioursStored then UnregisterGameObjectCollection(GameObject.Behaviours);
      if GameObject.GetEffectsStored then UnregisterGameObjectCollection(GameObject.Effects);
      {$ENDIF}{$ENDIF}
      if GameObject.GetBehavioursStored then GameObject.Behaviours.Clear;
      if GameObject.GetEffectsStored then GameObject.Effects.Clear;
      GameObject.DeleteGameObjects;
      GameObject.UnRequestPools;
      GameObject.SetLODActor(Item.GetLODActor);
      GameObject.SetActorProperty(Item.GetProperties.FActor);
      GameObject.SetMaterialProperty(Item.GetProperties.FMaterial);
      GameObject.SetAutoChildrenProperty(Item.GetProperties.FAutoChildren);
      GameObject.SetScaleProperty(Item.GetProperties.FScale);
      GameObject.SetCollisionMeshProperty(Item.GetProperties.FCollisionMesh);
      GameObject.SetFrameAnimationProperty(Item.GetProperties.FFrameAnimation);
      GameObject.SetDirectionUpProperty(Item.GetProperties.FDirectionUp);
      GameObject.SetMoveProperty(Item.GetProperties.FMove);
      GameObject.SetRotateProperty(Item.GetProperties.FRotate);
      GameObject.SetSoundProperty(Item.GetProperties.FSound);
      GameObject.SetPFXProperty(Item.GetProperties.FPFX);
      GameObject.SetSelectionProperty(Item.GetProperties.FSelection);
      GameObject.RequestPools;
      GameObject.FDirection.SetDirectAffine(Direction);
      GameObject.FUp.SetAsAffineVector(Up);
      Times.NewTime := DMScript.FProject.Time;
      Times.DeltaTime := 0.001;
      GameObject.DoProgress(Times);
    end;
  end;
end;
{ @end $655694 }

{ @routine $655884 DScriptGetGameObjectNearestToPlayerByHandle }
function DScriptGetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer; stdcall;
var
  Index: Integer;
  BestDistance, Distance: Single;
  GameObject, Other: TXGameObject;
  Player: TXPlayer;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Player := DMScript.GetPlayerByHandle(toplayerhnd);
  if (GameObject <> nil) and (Player <> nil) then
  begin
    BestDistance := 3.4E38;
    for Index := 0 to Player.CountOfGameObject - 1 do
    begin
      Other := Player.GetGameObject(Index);
      Distance := VectorDistance2(GameObject.GetAbsolutePosition, Other.GetAbsolutePosition);
      if Distance < BestDistance then
      begin
        BestDistance := Distance;
        Result := GameObjectObjToScriptHandle(Other);
      end;
    end;
  end;
end;
{ @end $655884 }

{ @routine $655930 DScriptGetGameObjectExistPlayerInRadiusByHandle }
function DScriptGetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Single): Boolean; stdcall;
var
  GameObject, Other: TXGameObject;
  Player: TXPlayer;
  RadiusSquared, Distance: Single;
  Index: Integer;
begin
  Result := False;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Player := DMScript.GetPlayerByHandle(toplayerhnd);
  if (GameObject <> nil) and (Player <> nil) then
  begin
    RadiusSquared := rad * rad;
    for Index := 0 to Player.CountOfGameObject - 1 do
    begin
      Other := Player.GetGameObject(Index);
      Distance := VectorDistance2(GameObject.GetAbsolutePosition, Other.GetAbsolutePosition);
      if Distance < RadiusSquared then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;
{ @end $655930 }

{ @routine $6559DC DScriptGetGameObjectAxisAlignedDimensionsByHandle }
procedure DScriptGetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  Dimensions: TVector;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  if Obj <> nil then
  begin
    Dimensions := Obj.AxisAlignedDimensions;
    x := Dimensions[0];
    y := Dimensions[1];
    z := Dimensions[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $6559DC }

{ @routine $655A34 DScriptGetGameObjectOnStateDestroyByHandle }
function DScriptGetGameObjectOnStateDestroyByHandle(const gohandle: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetStateMachineEnabled) then
    Result := GameObject.FObjectData.FStateMachine.FDestroyStateName
  else
    Result := '';
end;
{ @end $655A34 }

{ @routine $655A7C DScriptSetGameObjectOnStateDestroyByHandle }
procedure DScriptSetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetStateMachineEnabled) then
    GameObject.FObjectData.FStateMachine.FDestroyStateName := state;
end;
{ @end $655A7C }

{ @routine $655AB8 DScriptSetGameObjectPlayerHandleByHandle }
procedure DScriptSetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Player: TXPlayer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Player := DMScript.GetPlayerByHandle(newplayerhandle);
  if (GameObject <> nil) and (Player <> nil) and (GameObject.FOwnerPlayer <> nil) then
    TXPlayer(GameObject.FOwnerPlayer).MoveGameObject(GameObject, Player);
end;
{ @end $655AB8 }

{ @routine $655B00 DScriptGetGameObjectWantWallCellHandleByHandle }
function DScriptGetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(GameObject.FMoveData.FWantWallCell)
  else
    Result := 0;
end;
{ @end $655B00 }

{ @routine $655B28 DScriptGetGameObjectWantWallHandleByHandle }
function DScriptGetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    if GameObject.FMoveData.FWantWallCell <> nil then
      Result := GameObjectObjToScriptHandle(TXCastleWallCell(GameObject.FMoveData.FWantWallCell).Wall)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $655B28 }

{ @routine $655B5C DScriptGetGameObjectWallHandleByHandle }
function DScriptGetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Block: TXMainWallBlockItem;
begin
  GameObject := DMScript.GetGameObjectByHandle(wallhandle);
  if GameObject <> nil then
  begin
    Block := TXWallConstructor(DMScript.FProject.WallConstructor).GetWallBlockByGameObjectCustomName(GameObject.GetCustomName);
    Result := GameObjectObjToScriptHandle(TXWallConstructor(DMScript.FProject.WallConstructor).GetWallByWallBlock(Block));
  end
  else
    Result := 0;
end;
{ @end $655B5C }

{ @routine $655BE8 DScriptGetGameObjectActiveWallCellHandleByHandle }
function DScriptGetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(GameObject.FMoveData.FActiveWallCell)
  else
    Result := 0;
end;
{ @end $655BE8 }

{ @routine $655C10 DScriptGameObjectDeleteWantWallCellByHandle }
procedure DScriptGameObjectDeleteWantWallCellByHandle(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FMoveData.SetWantWallCell(nil);
end;
{ @end $655C10 }

{ @routine $655C38 DScriptGameObjectCreateProgressStateMachineBehaviour }
function DScriptGameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: AnsiString; const AStatic, enabled: Boolean; const interval: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Item: TXProgressStateMachineBehaviour;
  List: TOSWCollection;
  Index: Integer;
  Machine: TXStateMachine;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    Item := nil;
    List := GameObject.Behaviours;
    for Index := List.FCount - 1 downto 0 do
      if List.GetItems(Index) is TXProgressStateMachineBehaviour then
      begin
        Item := TXProgressStateMachineBehaviour(List.GetItems(Index));
        Break;
      end;
    if Item = nil then
    begin
      Item := TXProgressStateMachineBehaviour.Create(GameObject.Behaviours);
      if (filescript = '') and (GameObject.GetStateMachine <> nil) then
        Machine := GameObject.GetStateMachine
      else
        Machine := GameObject.GetStateMachineLibrary.GetOrAdd(filescript);
      if AStatic then Item.SetStateMachineAsStatic(Machine)
      else Item.SetStateMachineAsDynamic(Machine);
      Item.SetStateName(statename);
      Item.Interval := interval;
      Item.Enabled := enabled;
    end;
    Result := GameObjectObjToScriptHandle(Item);
  end;
end;
{ @end $655C38 }

{ @routine $655D20 DScriptGameObjectDestroyProgressStateMachineBehaviour }
procedure DScriptGameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
  Index: Integer;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and GameObject.GetBehavioursStored then
    for Index := GameObject.Behaviours.FCount - 1 downto 0 do
      if GameObject.Behaviours.GetItems(Index) is TXProgressStateMachineBehaviour then
      begin
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        ScriptUnregisterObj(GameObject.Behaviours.GetItems(Index));
        {$ENDIF}{$ENDIF}
        GameObject.Behaviours.GetItems(Index).Destroy;
      end;
end;
{ @end $655D20 }

{ @routine $655D94 DScriptGetGameObjectBVRayCastIntersectEnabledByHandle }
function DScriptGetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetBVRayCastIntersectEnabled;
end;
{ @end $655D94 }

{ @routine $655DB8 DScriptSetGameObjectBVRayCastIntersectEnabledByHandle }
procedure DScriptSetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FCollisionMesh)) then
    GameObject.FObjectData.FCollisionMesh.FBVRayCastIntersect := cenabled;
end;
{ @end $655DB8 }

{ @routine $655DFC DScriptGetGameObjectBVUseTrackNodeByHandle }
function DScriptGetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetBVRayCastIntersectEnabled) then
    Result := GameObject.FObjectData.FCollisionMesh.FAffectGroup
  else
    Result := False;
end;
{ @end $655DFC }

{ @routine $655E38 DScriptSetGameObjectBVUseTrackNodeByHandle }
procedure DScriptSetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetBVRayCastIntersectEnabled) then
    GameObject.FObjectData.FCollisionMesh.FAffectGroup := cbvusetracknode;
end;
{ @end $655E38 }

{ @routine $655E74 DScriptGetGameObjectIntervalFactorByHandle }
function DScriptGetGameObjectIntervalFactorByHandle(const gohandle: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FIntervalFactor
  else
    Result := 1;
end;
{ @end $655E74 }

{ @routine $655EAC DScriptSetGameObjectIntervalFactorByHandle }
procedure DScriptSetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FActor.FIntervalFactor := intervalfactor;
end;
{ @end $655EAC }

{ @routine $655ED4 DScriptGetGameObjectTrackPointCorrectIntervalByHandle }
function DScriptGetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FSelectBySpeed
  else
    Result := False;
end;
{ @end $655ED4 }

{ @routine $655EFC DScriptSetGameObjectTrackPointCorrectIntervalByHandle }
procedure DScriptSetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FSelectBySpeed := val;
end;
{ @end $655EFC }

{ @routine $655F24 DScriptGetGameObjectStartFrameByHandle }
function DScriptGetGameObjectStartFrameByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetStartFrame
  else
    Result := 0;
end;
{ @end $655F24 }

{ @routine $655F48 DScriptSetGameObjectStartFrameByHandle }
procedure DScriptSetGameObjectStartFrameByHandle(const gohandle, startframe: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.SetStartFrame(startframe);
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.DirectStartFrame := startframe;
  end;
end;
{ @end $655F48 }

{ @routine $655F94 DScriptGetGameObjectEndFrameByHandle }
function DScriptGetGameObjectEndFrameByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetEndFrame
  else
    Result := 0;
end;
{ @end $655F94 }

{ @routine $655FB8 DScriptSetGameObjectEndFrameByHandle }
procedure DScriptSetGameObjectEndFrameByHandle(const gohandle, endframe: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.SetEndFrame(endframe);
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.DirectEndFrame := endframe;
  end;
end;
{ @end $655FB8 }

{ @routine $656004 DScriptGetGameObjectCurrentFrameBlendByHandle }
function DScriptGetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetCurrentFrameBlend
  else
    Result := 0;
end;
{ @end $656004 }

{ @routine $656028 DScriptSetGameObjectCurrentFrameBlendByHandle }
procedure DScriptSetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.SetCurrentFrameBlend(currentframeblend);
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.CurrentFrameBlend := currentframeblend;
  end;
end;
{ @end $656028 }

{ @routine $656074 DScriptGetGameObjectMaxFrameBlendByHandle }
function DScriptGetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FMaxFrameBlend
  else
    Result := 0;
end;
{ @end $656074 }

{ @routine $65609C DScriptSetGameObjectMaxFrameBlendByHandle }
procedure DScriptSetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FActor.FMaxFrameBlend := maxframeblend;
end;
{ @end $65609C }

{ @routine $6560C4 DScriptGetGameObjectMinFrameBlendByHandle }
function DScriptGetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FMinFrameBlend
  else
    Result := 0;
end;
{ @end $6560C4 }

{ @routine $6560EC DScriptSetGameObjectMinFrameBlendByHandle }
procedure DScriptSetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FActor.FMinFrameBlend := minframeblend;
end;
{ @end $6560EC }

{ @routine $656114 DScriptGetGameObjectStartFrameBlendByHandle }
function DScriptGetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FStartFrame
  else
    Result := 0;
end;
{ @end $656114 }

{ @routine $65613C DScriptSetGameObjectStartFrameBlendByHandle }
procedure DScriptSetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FActor.FStartFrame := startframeblend;
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.StartFrameBlend := startframeblend;
  end;
end;
{ @end $65613C }

{ @routine $65618C DScriptGetGameObjectEndFrameBlendByHandle }
function DScriptGetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FEndFrame
  else
    Result := 0;
end;
{ @end $65618C }

{ @routine $6561B4 DScriptSetGameObjectEndFrameBlendByHandle }
procedure DScriptSetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FActor.FEndFrame := endframeblend;
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.EndFrameBlend := endframeblend;
  end;
end;
{ @end $6561B4 }

{ @routine $656204 DScriptGetGameObjectOrignIntervalByHandle }
function DScriptGetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.GetLODActor.FOrignInterval
  else
    Result := 0;
end;
{ @end $656204 }

{ @routine $656234 DScriptSetGameObjectOrignIntervalByHandle }
procedure DScriptSetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.GetLODActor.FOrignInterval := origninterval;
end;
{ @end $656234 }

{ @routine $656260 DScriptSetGameObjectCurrentFrameDeltaByHandle }
procedure DScriptSetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FActor.FFrameDelta := delta;
    if GameObject.GetLODActor.FSpatialData = GameObject.FActor then
      GameObject.GetLODActor.CurrentFrameDelta := delta;
  end;
end;
{ @end $656260 }

{ @routine $6562B0 DScriptGetGameObjectFrameAnimationDataByHandle }
function DScriptGetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: AnsiString; var startframe: Integer; var endframe: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Animation: TXAnimation;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.GetLODActor <> nil) and (GameObject.GetLODActor.Animations <> nil) then
  begin
    Animation := GameObject.GetLODActor.Animations.FindName(name);
    if Animation <> nil then
    begin
      Result := True;
      startframe := Animation.StartFrame;
      endframe := Animation.EndFrame;
    end
    else
    begin
      Result := False;
      startframe := 0;
      endframe := 0;
    end;
  end
  else
  begin
    Result := False;
    startframe := 0;
    endframe := 0;
  end;
end;
{ @end $6562B0 }

{ @routine $656330 DScriptGetGameObjectAnimationCycleCountFrameByHandle }
function DScriptGetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
  Cycles: TXAnimationCycles;
  Animation: TXAnimation;
  Index: Integer;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FAnimationController <> nil) then
  begin
    Cycles := GameObject.FAnimationController.CycleList.FindAnimationCycles(name);
    if Cycles <> nil then
      for Index := 0 to Cycles.GetCount - 1 do
      begin
        Animation := GameObject.GetLODActor.Animations.FindName(Cycles.GetItems(Index).AnimationName);
        if Animation <> nil then Result := Result + (Abs(Animation.EndFrame - Animation.StartFrame) * Cycles.GetItems(Index).NumberCycle);
      end;
  end;
end;
{ @end $656330 }

{ @routine $6563E8 DScriptGetGameObjectAnimationCycleLeftFrameByHandle }
function DScriptGetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
  Cycles: TXAnimationCycles;
  Index: Integer;
  Animation: TXAnimation;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (GameObject <> nil) and (GameObject.FAnimationController <> nil) then
  begin
    Cycles := GameObject.FAnimationController.GetCurrentAnimationCycles;
    if Cycles <> nil then
    begin
      Result := Result + (Abs(GameObject.GetEndFrame - GameObject.GetStartFrame) *
        (Cycles.GetItems(GameObject.FAnimationController.GetCurrentIndexCycle).NumberCycle - GameObject.FAnimationController.GetCurrentNumberCycle + 1) -
        Abs(GameObject.GetCurrentFrame - GameObject.GetStartFrame));
      for Index := GameObject.FAnimationController.GetCurrentIndexCycle + 1 to Cycles.GetCount - 1 do
      begin
        Animation := GameObject.GetLODActor.Animations.FindName(Cycles.GetItems(Index).AnimationName);
        if Animation <> nil then Result := Result + (Abs(Animation.EndFrame - Animation.StartFrame) * Cycles.GetItems(Index).NumberCycle);
      end;
    end;
  end;
end;
{ @end $6563E8 }

{ @routine $65650C DScriptGetGameObjectDeferredFrameBlendByHandle }
function DScriptGetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    Result := GameObject.FActor.FDeferredFrameBlend
  else
    Result := False;
end;
{ @end $65650C }

{ @routine $656534 DScriptSetGameObjectDeferredFrameBlendByHandle }
procedure DScriptSetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    GameObject.FActor.FDeferredFrameBlend := def;
end;
{ @end $656534 }

{ @routine $65655C DScriptGetGameObjectDeferredFramesByHandle }
procedure DScriptGetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    defcurrentframe := GameObject.FActor.FLastFrame;
    defstartframe := GameObject.FActor.FPendingStartFrame;
    defendframe := GameObject.FActor.FPendingEndFrame;
  end
  else
  begin
    defcurrentframe := -1;
    defstartframe := -1;
    defendframe := -1;
  end;
end;
{ @end $65655C }

{ @routine $6565B8 DScriptSetGameObjectDeferredFramesByHandle }
procedure DScriptSetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    GameObject.FActor.FLastFrame := defcurrentframe;
    GameObject.FActor.FPendingStartFrame := defstartframe;
    GameObject.FActor.FPendingEndFrame := defendframe;
  end;
end;
{ @end $6565B8 }

{ @routine $6565F4 DScriptGameObjectGetOrCreateEffectFXSourceByHandle }
function DScriptGameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohnd);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(DMScript.FProject.Resources.FPFXSourceLibrary.GetOrCreateEffect(GameObject, sourcename, key))
  else
    Result := 0;
end;
{ @end $6565F4 }

{ @routine $656634 DScriptGameObjectGetOrCreateEffectFXManagerByHandle }
function DScriptGameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := ResolveGameObjectByHandleFast(gohnd);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key))
  else
    Result := 0;
end;
{ @end $656634 }

{ @routine $656674 DScriptGameObjectThorFXTargetByHandle }
function DScriptGameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: AnsiString; const x, y, z: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      with TOSWBThorFX(Effect) do
        begin
          FTarget.SetCoordinate(0, x);
          FTarget.SetCoordinate(1, y);
          FTarget.SetCoordinate(2, z);
        end;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656674 }

{ @routine $6566F8 DScriptGameObjectThorFXGlowSizeByHandle }
function DScriptGameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: AnsiString; const glowsize: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FGlowSize := glowsize;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $6566F8 }

{ @routine $656754 DScriptGameObjectThorFXVibrate }
function DScriptGameObjectThorFXVibrate(const gohnd: Integer; const managername, key: AnsiString; const vibrate: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FVibrate := vibrate;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656754 }

{ @routine $6567B0 DScriptGameObjectThorFXInnerColor }
function DScriptGameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      with TOSWBThorFX(Effect) do
        begin
          FInnerColor.SetColorComponent(0, r);
          FInnerColor.SetColorComponent(1, g);
          FInnerColor.SetColorComponent(2, b);
          FInnerColor.SetColorComponent(3, a);
        end;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $6567B0 }

{ @routine $656844 DScriptGameObjectThorFXOuterColor }
function DScriptGameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      with TOSWBThorFX(Effect) do
        begin
          FOuterColor.SetColorComponent(0, r);
          FOuterColor.SetColorComponent(1, g);
          FOuterColor.SetColorComponent(2, b);
          FOuterColor.SetColorComponent(3, a);
        end;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656844 }

{ @routine $6568D8 DScriptGameObjectThorFXCoreColor }
function DScriptGameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: AnsiString; const r, g, b, a: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      with TOSWBThorFX(Effect) do
        begin
          FCoreColor.SetColorComponent(0, r);
          FCoreColor.SetColorComponent(1, g);
          FCoreColor.SetColorComponent(2, b);
          FCoreColor.SetColorComponent(3, a);
        end;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $6568D8 }

{ @routine $65696C DScriptGameObjectThorFXCore }
function DScriptGameObjectThorFXCore(const gohnd: Integer; const managername, key: AnsiString; const core: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FCore := core;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $65696C }

{ @routine $6569C8 DScriptGameObjectThorFXGlow }
function DScriptGameObjectThorFXGlow(const gohnd: Integer; const managername, key: AnsiString; const glow: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FGlow := glow;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $6569C8 }

{ @routine $656A24 DScriptGameObjectThorFXWildness }
function DScriptGameObjectThorFXWildness(const gohnd: Integer; const managername, key: AnsiString; const wildness: Single): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FWildness := wildness;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656A24 }

{ @routine $656A80 DScriptGameObjectThorFXZWrite }
function DScriptGameObjectThorFXZWrite(const gohnd: Integer; const managername, key: AnsiString; const zwrite: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FZWrite := zwrite;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656A80 }

{ @routine $656ADC DScriptGameObjectThorFXZTest }
function DScriptGameObjectThorFXZTest(const gohnd: Integer; const managername, key: AnsiString; const ztest: Boolean): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FZTest := ztest;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656ADC }

{ @routine $656B38 DScriptGameObjectThorFXOnCalcPointState }
function DScriptGameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: AnsiString; const oncalcpointstate: AnsiString): Integer; stdcall;
var
  GameObject: TXGameObject;
  Effect: TOSWObjectEffect;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    begin
      Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
      {$IFDEF LINUX}
      if IsValidObject(Effect, TOSWBThorFX) then
      {$ELSE}
      if Effect is TOSWBThorFX then
      {$ENDIF}
      TOSWBThorFX(Effect).FOnCalcPointState := oncalcpointstate;
    end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656B38 }

{ @routine $656B98 DScriptGameObjectThorFXCoreBlendingMode }
function DScriptGameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername, key: AnsiString; const coreblendingmode: AnsiString): Integer; stdcall;
var
  Effect: TOSWObjectEffect;
  GameObject: TXGameObject;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(Effect, TOSWBThorFX) then
    {$ELSE}
    if Effect is TOSWBThorFX then
    {$ENDIF}
      TOSWBThorFX(Effect).FCoreBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, coreblendingmode, Ord(TOSWBThorFX(Effect).FCoreBlendingMode)));
  end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656B98 }

{ @routine $656C0C DScriptGameObjectThorFXGlowBlendingMode }
function DScriptGameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: AnsiString; const glowblendingmode: AnsiString): Integer; stdcall;
var
  Effect: TOSWObjectEffect;
  GameObject: TXGameObject;
begin
  Effect := nil;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Effect := DMScript.FProject.Resources.FParticleFX.GetOrCreateEffect(GameObject, managername, key);
    {$IFDEF LINUX}
    if IsValidObject(Effect, TOSWBThorFX) then
    {$ELSE}
    if Effect is TOSWBThorFX then
    {$ENDIF}
      TOSWBThorFX(Effect).FGlowBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, glowblendingmode, Ord(TOSWBThorFX(Effect).FGlowBlendingMode)));
  end;
  Result := GameObjectObjToScriptHandle(Effect);
end;
{ @end $656C0C }

{ @routine $656C80 DScriptSetGameObjectAnimationCyclesListByHandle }
procedure DScriptSetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: AnsiString); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FAnimationController <> nil) then
  begin
    GameObject.FAnimationController.CycleList := DMScript.FProject.Resources.FAnimationsLibrary.GetAnimationCyclesListName(animcycleslibname);
    if GameObject.FAnimationController.CycleList = nil then
      GameObject.FAnimationController.CycleList := DMScript.FProject.Resources.FAnimationsLibrary.DefaultCycles;
  end;
end;
{ @end $656C80 }

{ @routine $656CEC DScriptGetGameObjectAnimationCyclesListByHandle }
function DScriptGetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): AnsiString; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if ((GameObject <> nil) and (GameObject.FAnimationController <> nil)) and (GameObject.FAnimationController.CycleList <> nil) then
    Result := GameObject.FAnimationController.CycleList.Name
  else
    Result := '';
end;
{ @end $656CEC }

{ @routine $656D40 DScriptGetGameObjectDecalHandleByHandle }
function DScriptGetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObjectObjToScriptHandle(GameObject.FDecal)
  else
    Result := 0;
end;
{ @end $656D40 }

{ @routine $656D64 DScriptSetGameObjectDecalHandleByHandle }
procedure DScriptSetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer); stdcall;
var
  GameObject: TXGameObject;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Decal: TXDecal;
  {$ENDIF}{$ENDIF}
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    if GameObject.FDecal <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      ScriptUnregisterObj(GameObject.FDecal);
      {$ENDIF}{$ENDIF}
      TXDecalManager(DMScript.FProject.GetDecalManager).DeleteDecalAndFree(GameObject.FDecal);
      GameObject.FDecal := nil;
    end;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Decal := DMScript.GetDecalByHandle(dechnd);
    if Decal <> nil then
    begin
      GameObject.FDecal := Decal;
      Decal.Tag := PtrInt(GameObject);
      TOSWBaseSceneObject(GameObject).CoordinateChanged(GameObject.FPosition);
    end;
    {$ELSE}
    if (dechnd <> 0) and
      {$IFDEF LINUX}IsValidObjectAddr(dechnd, TXDecal){$ELSE}(TObject(PtrInt(dechnd)) is TXDecal){$ENDIF} then
    begin
      GameObject.FDecal := TXDecal(PtrInt(dechnd));
      TXDecal(PtrInt(dechnd)).Tag := PtrInt(GameObject);
      TOSWBaseSceneObject(GameObject).CoordinateChanged(GameObject.FPosition);
    end;
    {$ENDIF}{$ELSE}
    if (dechnd <> 0) and
      {$IFDEF LINUX}IsValidObjectAddr(dechnd, TXDecal){$ELSE}(TObject(PtrInt(dechnd)) is TXDecal){$ENDIF} then
    begin
      GameObject.FDecal := TXDecal(PtrInt(dechnd));
      TXDecal(PtrInt(dechnd)).Tag := PtrInt(GameObject);
      TOSWBaseSceneObject(GameObject).CoordinateChanged(GameObject.FPosition);
    end;
    {$ENDIF}
  end;
end;
{ @end $656D64 }

{ @routine $656DDC DScriptGameObjectDestroyDecalByHandle }
procedure DScriptGameObjectDestroyDecalByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    if GameObject.FDecal <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      ScriptUnregisterObj(GameObject.FDecal);
      {$ENDIF}{$ENDIF}
      TXDecalManager(DMScript.FProject.GetDecalManager).DeleteDecalAndFree(GameObject.FDecal);
      GameObject.FDecal := nil;
    end;
end;
{ @end $656DDC }

{ @routine $656E24 DScriptGameObjectDeattachDecalByHandle }
procedure DScriptGameObjectDeattachDecalByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FDecal <> nil) then
  begin
    GameObject.FDecal.Tag := 0;
    GameObject.FDecal := nil;
  end;
end;
{ @end $656E24 }

{ @routine $656E58 DScriptGetGameObjectAbsolutePositionByHandle }
procedure DScriptGetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
  AbsPos: TVector;
  {$IFDEF FPC}
  Par: TOSWBaseSceneObject;
  PM: PMatrix;
  {$ENDIF}
begin
  Obj := ResolveGameObjectByHandleFast(gohnd);
  if Obj <> nil then
  begin
    {$IFDEF FPC}
    if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
    begin
      x := Obj.FAbsoluteMatrix^[3, 0];
      y := Obj.FAbsoluteMatrix^[3, 1];
      z := Obj.FAbsoluteMatrix^[3, 2];
      Exit;
    end;
    if not (osIdentityMatrix in Obj.ObjectStyle) then
    begin
      Par := Obj.FParent;
      if (Par = nil) or (Par.ClassType = TOSWSceneRootObject) then
      begin
        x := Obj.FPosition.FCoords[0];
        y := Obj.FPosition.FCoords[1];
        z := Obj.FPosition.FCoords[2];
        Exit;
      end;
      if (not (ocAbsoluteMatrix in Par.FChanges)) and (Par.FAbsoluteMatrix <> nil) then
      begin
        PM := Par.FAbsoluteMatrix;
        if (PM^[0, 0] = 1.0) and (PM^[0, 1] = 0.0) and (PM^[0, 2] = 0.0) and
           (PM^[1, 0] = 0.0) and (PM^[1, 1] = 1.0) and (PM^[1, 2] = 0.0) and
           (PM^[2, 0] = 0.0) and (PM^[2, 1] = 0.0) and (PM^[2, 2] = 1.0) and
           (PM^[3, 0] = 0.0) and (PM^[3, 1] = 0.0) and (PM^[3, 2] = 0.0) then
        begin
          x := Obj.FPosition.FCoords[0];
          y := Obj.FPosition.FCoords[1];
          z := Obj.FPosition.FCoords[2];
          Exit;
        end;
      end;
    end;
    {$ENDIF}
    AbsPos := Obj.GetAbsolutePosition;
    x := AbsPos[0];
    y := AbsPos[1];
    z := AbsPos[2];
  end;
end;
{ @end $656E58 }

{ @routine $656EB0 DScriptSetGameObjectAbsolutePositionByHandle }
procedure DScriptSetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.SetAbsolutePosition(VectorMake(x, y, z, GameObject.GetAbsolutePosition[3]));
end;
{ @end $656EB0 }

{ @routine $656EFC DScriptGetGameObjectAbsoluteScaleByHandle }
procedure DScriptGetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohnd);
  if Obj <> nil then
  begin
    x := Obj.GetAbsoluteScale[0];
    y := Obj.GetAbsoluteScale[1];
    z := Obj.GetAbsoluteScale[2];
  end;
end;
{ @end $656EFC }

{ @routine $656F54 DScriptGameObjectTryRootUseNoChildrenRecTransformationByHandle }
procedure DScriptGameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.TryRootUseNoChildrenRecTransformation;
end;
{ @end $656F54 }

{ @routine $656F74 DScriptGameObjectSetupIdentityRecTransformationByHandle }
function DScriptGameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then GameObject.SetupIdentityRecTransformation(Result);
end;
{ @end $656F74 }

{ @routine $656FA0 DScriptGameObjectRootSetupIdentityRecTransformationByHandle }
function DScriptGameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  Result := 0;
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then GameObject.GetRootParent.SetupIdentityRecTransformation(Result);
end;
{ @end $656FA0 }

{ @routine $656FD8 DScriptGetGameObjectD2ToCamByHandle }
function DScriptGetGameObjectD2ToCamByHandle(const hnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if (GameObject <> nil) and GameObject.FActive then
    Result := TXSpaceChild(GameObject.FSpatialData).FViewDistance
  else
    Result := 0;
end;
{ @end $656FD8 }

{ @routine $657014 DScriptGetGameObjectProgressLastTimeByHandle }
function DScriptGetGameObjectProgressLastTimeByHandle(const hnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
    Result := GameObject.FLastStateTime
  else
    Result := 0;
end;
{ @end $657014 }

{ @routine $657044 DScriptGameObjectResetProgressLastTimeByHandle }
procedure DScriptGameObjectResetProgressLastTimeByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    GameObject.FLastStateTime := DMScript.FProject.FCadencer.CurrentTime;
  end;
end;
{ @end $657044 }

{ @routine $657080 DScriptGameObjectDoProgressByHandle }
procedure DScriptGameObjectDoProgressByHandle(const gohnd: Integer); stdcall;
var
  GameObject: TXGameObject;
  Times: TProgressTimes;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Times := DMScript.FProject.FCadencer.GetProgressTimes;
    GameObject.DoProgress(Times);
  end;
end;
{ @end $657080 }

{ @routine $6570C0 DScriptGameObjectDoProgressDeltaByHandle }
procedure DScriptGameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Single); stdcall;
var
  GameObject: TXGameObject;
  Times: TProgressTimes;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Times := DMScript.FProject.FCadencer.GetProgressTimes;
    GameObject.FLastStateTime := Times.NewTime - delta;
    Times.DeltaTime := delta;
    GameObject.DoProgress(Times);
  end;
end;
{ @end $6570C0 }

{ @routine $657114 DScriptGameObjectChangeUniqIdByHandle }
procedure DScriptGameObjectChangeUniqIdByHandle(const gohnd, newid: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    DMScript.FProject.GetSpacePartition.ChangeUniqIDIndex(GameObject, newid);
end;
{ @end $657114 }

{ @routine $657148 DScriptGetGameObjectCollisionMaskWidthByHandle }
function DScriptGetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) and
    (GameObject.FCollisionData.Mask <> nil) then
    Result := GameObject.FCollisionData.Mask.Width
  else Result := 0;
end;
{ @end $657148 }

{ @routine $657188 DScriptGetGameObjectCollisionMaskHeightByHandle }
function DScriptGetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) and
    (GameObject.FCollisionData.Mask <> nil) then
    Result := GameObject.FCollisionData.Mask.Height
  else Result := 0;
end;
{ @end $657188 }

{ @routine $6571C8 DScriptGetGameObjectCollisionMaskValueByHandle }
function DScriptGetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
  Mask: TXCollisionMask;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) and
    (GameObject.FCollisionData.Mask <> nil) then
  begin
    Mask := GameObject.FCollisionData.Mask;
    if not Mask.Mirrored then Result := Mask.GetItem(row, col)
    else Result := Mask.GetItem(row, Mask.Width - col);
  end
  else Result := False;
end;
{ @end $6571C8 }

{ @routine $657224 DScriptGetGameObjectCollisionMaskReflectByHandle }
function DScriptGetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) and
    (GameObject.FCollisionData.Mask <> nil) then
    Result := GameObject.FCollisionData.Mask.Mirrored
  else Result := False;
end;
{ @end $657224 }

{ @routine $657264 DScriptSetGameObjectCollisionMaskReflectByHandle }
procedure DScriptSetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (GameObject.FCollisionData <> nil) and
    (GameObject.FCollisionData.Mask <> nil) then
    GameObject.FCollisionData.Mask.Mirrored := val;
end;
{ @end $657264 }

{ @routine $6572A0 DScriptGetGameObjectTrackPointVisibleByHandle }
function DScriptGetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FMoveFlag
  else
    Result := False;
end;
{ @end $6572A0 }

{ @routine $6572C8 DScriptSetGameObjectTrackPointVisibleByHandle }
procedure DScriptSetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FMoveFlag := val;
end;
{ @end $6572C8 }

{ @routine $6572EC DScriptGetGameObjectMyTrackPointSkipPoints }
function DScriptGetGameObjectMyTrackPointSkipPoints: Boolean; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FUseSpeedScale
  else
    Result := False;
end;
{ @end $6572EC }

{ @routine $657314 DScriptSetGameObjectMyTrackPointSkipPoints }
procedure DScriptSetGameObjectMyTrackPointSkipPoints(const val: Boolean); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FUseSpeedScale := val;
end;
{ @end $657314 }

{ @routine $657344 DScriptGetGameObjectTrackPointSkipPointsByHandle }
function DScriptGetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FUseSpeedScale
  else
    Result := False;
end;
{ @end $657344 }

{ @routine $65736C DScriptSetGameObjectTrackPointSkipPointsByHandle }
procedure DScriptSetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FUseSpeedScale := val;
end;
{ @end $65736C }

{ @routine $657394 DScriptGetGameObjectMyTrackPointSkipFactor }
function DScriptGetGameObjectMyTrackPointSkipFactor: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FSpeedScale
  else
    Result := 0;
end;
{ @end $657394 }

{ @routine $6573C8 DScriptSetGameObjectMyTrackPointSkipFactor }
procedure DScriptSetGameObjectMyTrackPointSkipFactor(const val: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FSpeedScale := val;
end;
{ @end $6573C8 }

{ @routine $6573F8 DScriptGetGameObjectTrackPointSkipFactorByHandle }
function DScriptGetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FSpeedScale
  else
    Result := 0;
end;
{ @end $6573F8 }

{ @routine $65742C DScriptSetGameObjectTrackPointSkipFactorByHandle }
procedure DScriptSetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FSpeedScale := val;
end;
{ @end $65742C }

{ @routine $657454 DScriptGetGameObjectMyTrackPointSkipEpsilon }
function DScriptGetGameObjectMyTrackPointSkipEpsilon: Single; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FSpeedOffset
  else
    Result := 0;
end;
{ @end $657454 }

{ @routine $657488 DScriptSetGameObjectMyTrackPointSkipEpsilon }
procedure DScriptSetGameObjectMyTrackPointSkipEpsilon(const val: Single); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FSpeedOffset := val;
end;
{ @end $657488 }

{ @routine $6574B8 DScriptGetGameObjectTrackPointSkipEpsilonByHandle }
function DScriptGetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FSpeedOffset
  else
    Result := 0;
end;
{ @end $6574B8 }

{ @routine $6574EC DScriptSetGameObjectTrackPointSkipEpsilonByHandle }
procedure DScriptSetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FSpeedOffset := val;
end;
{ @end $6574EC }

{ @routine $657514 DScriptGetGameObjectMyTrackPointSkipQuadTree }
function DScriptGetGameObjectMyTrackPointSkipQuadTree: Integer; stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    Result := TagGameObject.FMoveData.FSpeedIndex
  else
    Result := 0;
end;
{ @end $657514 }

{ @routine $65753C DScriptSetGameObjectMyTrackPointSkipQuadTree }
procedure DScriptSetGameObjectMyTrackPointSkipQuadTree(const val: Integer); stdcall;
var
  TagGameObject: TXGameObject;
begin
  TagGameObject := GetCurrentMyGameObject;
  if TagGameObject <> nil then
    TagGameObject.FMoveData.FSpeedIndex := val;
end;
{ @end $65753C }

{ @routine $65756C DScriptGetGameObjectTrackPointSkipQuadTreeByHandle }
function DScriptGetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FMoveData.FSpeedIndex
  else
    Result := 0;
end;
{ @end $65756C }

{ @routine $657594 DScriptSetGameObjectTrackPointSkipQuadTreeByHandle }
procedure DScriptSetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FMoveData.FSpeedIndex := val;
end;
{ @end $657594 }

{ @routine $6575BC DScriptGetGameObjectTrackPointTagByIndexByHandle }
function DScriptGetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (index >= 0) and (index < GameObject.FMoveData.GetPointCount) then
    Result := GameObject.FMoveData.GetPointsInfo(index).Flag
  else
    Result := 0;
end;
{ @end $6575BC }

{ @routine $657604 DScriptSetGameObjectTrackPointTagByIndexByHandle }
procedure DScriptSetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and (index >= 0) and (index < GameObject.FMoveData.GetPointCount) then
    GameObject.FMoveData.GetPointsInfo(index).Flag := val;
end;
{ @end $657604 }

{ @routine $65764C DScriptGetTrackPointAddTraceDist }
function DScriptGetTrackPointAddTraceDist: Single; stdcall;
begin
  Result := gTPAddTraceDist;
end;
{ @end $65764C }

{ @routine $65765C DScriptSetTrackPointAddTraceDist }
procedure DScriptSetTrackPointAddTraceDist(dist: Single); stdcall;
begin
  gTPAddTraceDist := dist;
end;
{ @end $65765C }

{ @routine $657670 DScriptSetGameObjectRotationDampingByHandle }
procedure DScriptSetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Single); stdcall;
var
  GameObject: TXGameObject;
  Inertia: TOSWBInertia;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
  begin
    Inertia := GetOrCreateInertia(GameObject);
    Inertia.FRotationDamping.SetDamping(constant, linear, quadratic);
  end;
end;
{ @end $657670 }

{ @routine $6576A0 DScriptSetGameObjectTranslationDampingByHandle }
procedure DScriptSetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Single); stdcall;
var
  GameObject: TXGameObject;
  Inertia: TOSWBInertia;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
  begin
    Inertia := GetOrCreateInertia(GameObject);
    Inertia.FTranslationDamping.SetDamping(constant, linear, quadratic);
  end;
end;
{ @end $6576A0 }

{ @routine $6576D0 DScriptSetGameObjectTurnSpeedByHandle }
procedure DScriptSetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Single); stdcall;
var
  GameObject: TXGameObject;
  Inertia: TOSWBInertia;
begin
  GameObject := DMScript.GetGameObjectByHandle(hnd);
  if GameObject <> nil then
  begin
    Inertia := GetOrCreateInertia(GameObject);
    Inertia.FTurnSpeed := speed;
  end;
end;
{ @end $6576D0 }

{ @routine $6576F4 DScriptGetGameObjectTagFloatByHandle }
function DScriptGetGameObjectTagFloatByHandle(const gohnd: Integer): Single; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := GameObject.FTagFloat;
end;
{ @end $6576F4 }

{ @routine $65771C DScriptSetGameObjectTagFloatByHandle }
procedure DScriptSetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    GameObject.FTagFloat := val;
end;
{ @end $65771C }

{ @routine $657740 DScriptGetGameObjectEulerFromMatrixByHandle }
procedure DScriptGetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Single); stdcall;
var
  GameObject: TXGameObject;
  Matrix: TMatrix;
  Angles: TAffineVector;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Matrix := GameObject.AbsoluteMatrix;
    TransposeMatrix(Matrix);
    EulerFromMatrix(Matrix, Angles, eulXYZ);
    turn := RadToDeg(Angles[0]);
    pitch := RadToDeg(Angles[1]);
    roll := RadToDeg(Angles[2]);
  end;
end;
{ @end $657740 }

{ @routine $6577AC DScriptGetGameObjectLibMaterialByHandle }
function DScriptGetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;

begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
  begin
    Result := GameObjectObjToScriptHandle(GameObject.GetLibMaterial);
  end
  else Result := 0;
end;
{ @end $6577AC }

{ @routine $6577D4 DScriptGetLibMaterialShaderTexExCount }
function DScriptGetLibMaterialShaderTexExCount(const mathnd: Integer): Integer; stdcall;
var
  LibMaterial: TOSWLibMaterial;
begin
  LibMaterial := DMScript.GetLibMaterialByHandle(mathnd);
  if (LibMaterial <> nil) and (LibMaterial.FShaderTextures <> nil) then
    Result := LibMaterial.FShaderTextures.Count
  else
    Result := 0;
end;
{ @end $6577D4 }

{ @routine $657804 DScriptGetLibMaterialTextureFormat }
function DScriptGetLibMaterialTextureFormat(const mathnd: Integer): Integer; stdcall;
var
  LibMaterial: TOSWLibMaterial;
begin
  LibMaterial := DMScript.GetLibMaterialByHandle(mathnd);
  if LibMaterial <> nil then
    Result := Ord(LibMaterial.Material.GetTexture.TextureFormat)
  else
    Result := 0;
end;
{ @end $657804 }

{ @routine $657830 DScriptGetGameObjectDefScalePropsByHandle }
procedure DScriptGetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Single; var rand: Boolean; var minfact, maxfact, deffact: Single); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if (GameObject <> nil) and GameObject.FObjectData.GetPropertyEnabled(GameObject.FObjectData.FScale) then
  begin
    x := GameObject.FObjectData.FScale.FDefaultScale[0];
    y := GameObject.FObjectData.FScale.FDefaultScale[1];
    z := GameObject.FObjectData.FScale.FDefaultScale[2];
    rand := GameObject.FObjectData.FScale.FRandomScale;
    minfact := GameObject.FObjectData.FScale.FMinScaleFactor;
    maxfact := GameObject.FObjectData.FScale.FMaxScaleFactor;
    deffact := GameObject.FObjectData.FScale.FDefaultScaleFactor;
  end
  else
  begin
    x := GameObject.FScale.FCoords[0];
    y := GameObject.FScale.FCoords[1];
    z := GameObject.FScale.FCoords[2];
    rand := False;
    minfact := 1;
    maxfact := 1;
    deffact := 1;
  end;
end;
{ @end $657830 }

// @unit-initialization $657914
// @unit-finalization $6578E4
initialization
finalization
end.
