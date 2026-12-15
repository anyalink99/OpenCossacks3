unit XDScriptCamera;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XCamera, XCameraTrack, XDMScript, XManager, XResource, OSWScene, XProject;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $5FB8C8

procedure DScriptSetCameraProgressEnable(bval: Boolean); stdcall; // @addr $5FEF88
function DScriptGetCameraProgressEnable: Boolean; stdcall; // @addr $5FEFA8
procedure DScriptSetCameraControlMode(const cameracontrolmode: AnsiString); stdcall; // @addr $5FEFBC
function DScriptGetCameraControlMode: AnsiString; stdcall; // @addr $5FEFE0 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetCameraControlMouseWheelRotate(val: Boolean); stdcall; // @addr $5FF000
procedure DScriptSetCameraControlMouseWheelDistance(val: Boolean); stdcall; // @addr $5FF01C
function DScriptGetCameraControlMouseWheelRotate: Boolean; stdcall; // @addr $5FF038
function DScriptGetCameraControlMouseWheelDistance: Boolean; stdcall; // @addr $5FF04C
procedure DScriptSetCameraTrackListEnable(enable: Boolean); stdcall; // @addr $5FF060
function DScriptGetCameraTrackListEnable: Boolean; stdcall; // @addr $5FF08C
procedure DScriptSetCameraTrackMovementMode(const name: AnsiString; const movementmode: AnsiString); stdcall; // @addr $5FF0AC
function DScriptGetCameraTrackMovementMode(const name: AnsiString): AnsiString; stdcall; // @addr $5FF128 @ida "void __stdcall $name(char **a_Result, char * a_name);"
function DScriptGetCameraCurrentTrackIndex: Integer; stdcall; // @addr $5FF16C
function DScriptGetCameraTrackListCount: Integer; stdcall; // @addr $5FF18C
procedure DScriptCameraTrackListClear; stdcall; // @addr $5FF1B0
procedure DScriptCameraTrackClear(const name: AnsiString); stdcall; // @addr $5FF1D0
procedure DScriptDeleteCameraTrack(index: Integer); stdcall; // @addr $5FF1FC
procedure DScriptDeleteCameraTrackPointByIndex(const name: AnsiString; index: Integer); stdcall; // @addr $5FF224
function DScriptGetCameraTrackNameByIndex(index: Integer): AnsiString; stdcall; // @addr $5FF254 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetCameraTrackIndexByName(const name: AnsiString): Integer; stdcall; // @addr $5FF294
procedure DScriptSetCameraCurrentTrackIndex(currenttrackindex: Integer); stdcall; // @addr $5FF2D4
procedure DScriptSetMainCameraRotateXYZ(x: Single; y: Single; z: Single); stdcall; // @addr $5FF300
procedure DScriptSetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean); stdcall; // @addr $5FF348
procedure DScriptSetMainCameraPositionXZ(x: Single; z: Single); stdcall; // @addr $5FF368
procedure DScriptSetMainCameraMoveToTargetXZ(x: Single; z: Single); stdcall; // @addr $5FF39C
procedure DScriptSetMainCameraMoveToTarget(val: Boolean); stdcall; // @addr $5FF3E4
function DScriptGetMainCameraMoveToTarget: Boolean; stdcall; // @addr $5FF400
procedure DScriptSetMainCameraMoveToTargetSpeed(val: Single); stdcall; // @addr $5FF414
function DScriptGetMainCameraMoveToTargetSpeed: Single; stdcall; // @addr $5FF434
procedure DScriptGetCameraAbsoluteLeftDirection(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF450
procedure DScriptGetCameraAbsoluteRightDirection(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF488
procedure DScriptGetCameraAbsoluteForwardDirection(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF4C8
procedure DScriptGetCameraAbsoluteBackwardDirection(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF500
procedure DScriptGetCameraAbsolutePosition(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF540
procedure DScriptGetCameraPosition(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF594
procedure DScriptGetCameraTargetPosition(var x: Single; var y: Single; var z: Single); stdcall; // @addr $5FF5C8
function DScriptGetCameraElasticDistance: Single; stdcall; // @addr $5FF600
procedure DScriptSetCameraElasticMoveDirection(x: Single; y: Single; z: Single); stdcall; // @addr $5FF61C
procedure DScriptSetCameraElasticDistance(dist: Single); stdcall; // @addr $5FF664
procedure DScriptSetCameraElasticRotateFactor(factor: Single); stdcall; // @addr $5FF680
procedure DScriptSetCameraElasticVRotateFactor(factor: Single); stdcall; // @addr $5FF6B4
procedure DScriptSetCameraElasticMoveFactor(factor: Single); stdcall; // @addr $5FF6E8
procedure DScriptSetCameraElasticMoveTurnOff; stdcall; // @addr $5FF708
procedure DScriptSetCameraElasticRotationTurnOff; stdcall; // @addr $5FF720
procedure DScriptSetCameraElasticTargetObject(gohandle: Integer); stdcall; // @addr $5FF74C
function DScriptGetCameraElasticTargetObject: Integer; stdcall; // @addr $5FF794
function DScriptGetCameraElasticAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall; // @addr $5FF7A8
function DScriptGetCameraAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall; // @addr $5FF810
function DScriptAddCameraTrack: Integer; stdcall; // @addr $5FF850
procedure DScriptAddCameraTrackPoint(const name: AnsiString; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall; // @addr $5FF884
procedure DScriptInsertCameraTrackPoint(const name: AnsiString; index: Integer; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall; // @addr $5FF910
procedure DScriptSetCameraTrackAccelerationFactor(const name: AnsiString; accelerationfactor: Single); stdcall; // @addr $5FF9A0
procedure DScriptSetCameraTrackSmoothMoveStepInterval(const name: AnsiString; smoothmovestepinterval: Integer); stdcall; // @addr $5FF9D0
procedure DScriptSetCameraTrackSmoothMoveStep(const name: AnsiString; smoothmovestep: Single); stdcall; // @addr $5FFA00
procedure DScriptSetCameraTrackSmoothMoveTime(const name: AnsiString; time: Single); stdcall; // @addr $5FFA30
procedure DScriptSetCameraTrackSmoothLocalMoveTime(const name: AnsiString; time: Single); stdcall; // @addr $5FFA64
procedure DScriptSetCameraTrackSmoothLocalMoveStepInterval(const name: AnsiString; smoothlocalmovestepinterval: Integer); stdcall; // @addr $5FFA98
procedure DScriptSetCameraTrackSmoothLocalMoveStep(const name: AnsiString; smoothlocalmovestep: Single); stdcall; // @addr $5FFAC8
procedure DScriptSetCameraTrackSmooth(const name: AnsiString; smooth: Boolean); stdcall; // @addr $5FFAFC
function DScriptGetCameraTrackSmooth(const name: AnsiString): Boolean; stdcall; // @addr $5FFB30
function DScriptGetCameraTrackSmoothMoveTime(const name: AnsiString): Single; stdcall; // @addr $5FFB68
function DScriptGetCameraTrackSmoothLocalMoveTime(const name: AnsiString): Single; stdcall; // @addr $5FFBA8
procedure DScriptSetCameraMoveSpeedToMark(movespeedtomark: Single); stdcall; // @addr $5FFBE8
function DScriptGetCameraMoveSpeedToMark: Single; stdcall; // @addr $5FFC10
procedure DScriptSetCameraTurnSpeedToMark(turnspeedtomark: Single); stdcall; // @addr $5FFC40
function DScriptGetCameraTurnSpeedToMark: Single; stdcall; // @addr $5FFC68
procedure DScriptSetCameraRelativeMarkQuarter(const relativemarkquarter: AnsiString); stdcall; // @addr $5FFC98
function DScriptGetCameraRelativeMarkQuarter: AnsiString; stdcall; // @addr $5FFCC8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetCameraMoveToMarkObject(movetomarkobject: Boolean); stdcall; // @addr $5FFD04
function DScriptGetCameraMoveToMarkObject: Boolean; stdcall; // @addr $5FFD2C
procedure DScriptSetCameraTurnToMarkObject(turntomarkobject: Boolean); stdcall; // @addr $5FFD50
function DScriptGetCameraTurnToMarkObject: Boolean; stdcall; // @addr $5FFD78
procedure DScriptSetCameraMarkObjectByHandle(gohandle: Integer); stdcall; // @addr $5FFD9C
function DScriptGetCameraMarkObjectHandle: Integer; stdcall; // @addr $5FFDD0
procedure DScriptSetCameraAutoRayCast(autoraycast: Boolean); stdcall; // @addr $5FFDF4
function DScriptGetCameraAutoRayCast: Boolean; stdcall; // @addr $5FFE1C
procedure DScriptAddCameraInfo(const cameraname: AnsiString); stdcall; // @addr $5FFE40
function DScriptGetCameraInfoCount: Integer; stdcall; // @addr $5FFE7C
function DScriptGetCameraInfoNameByIndex(const index: Integer): AnsiString; stdcall; // @addr $5FFE90 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptCameraInfoSaveFromCurrentView(const cameraname: AnsiString); stdcall; // @addr $5FFEE0
procedure DScriptCameraInfoNormalizeToElastic(const cameraname: AnsiString); stdcall; // @addr $5FFFAC
procedure DScriptCameraInfoNormalizeToFreeRotation(const cameraname: AnsiString); stdcall; // @addr $600020
function DScriptCameraInfoLoadWithProperties(tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall; // @addr $600094
function DScriptCameraInfoSaveWithProperties(const cameraname: AnsiString; tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall; // @addr $6001E0
function DScriptCameraInfoReadProperties(const cameraname: AnsiString; var tx, ty, tz, cx, cy, cz: Single): Boolean; stdcall; // @addr $6002DC
procedure DScriptCameraInfoLoadToCurrentView(const cameraname: AnsiString); stdcall; // @addr $600390
procedure DScriptCameraInfoAssignFromCamera(const cameraname, fromcameraname: AnsiString); stdcall; // @addr $600450
procedure DScriptDeleteCameraInfo(const cameraname: AnsiString); stdcall; // @addr $600508
procedure DScriptSetCameraInfoSmoothingTime(time: Single); stdcall; // @addr $600580
procedure DScriptSetCameraInfoSmoothingChange(change: Boolean); stdcall; // @addr $6005B8
function DScriptGetCameraInfoSmoothingTime: Single; stdcall; // @addr $6005D8
function DScriptGetCameraInfoSmoothingChange: Boolean; stdcall; // @addr $6005F4
procedure DScriptSetCameraElasticRestrict(leftx: Single; topy: Single; rightx: Single; bottomy: Single); stdcall; // @addr $600608
procedure DScriptGetCameraElasticRestrict(var leftx: Single; var topy: Single; var rightx: Single; var bottomy: Single); stdcall; // @addr $600664
function DScriptIsCameraMoveToPosition: Boolean; stdcall; // @addr $6006B4
procedure DScriptSetCameraElasticTargetDistance(dist: Single); stdcall; // @addr $6006C8
function DScriptGetCameraElasticTargetDistance: Single; stdcall; // @addr $6006E4
procedure DScriptSetCameraElasticTargetAngle(angle: Single); stdcall; // @addr $600700
function DScriptGetCameraElasticTargetAngle: Single; stdcall; // @addr $60071C
function DScriptGetCameraDistToGroups: Single; stdcall; // @addr $600738
procedure DScriptSetCameraDistToGroups(disttogroups: Single); stdcall; // @addr $600754
function DScriptGetCameraBounded: Boolean; stdcall; // @addr $600774
procedure DScriptSetCameraBounded(bounded: Boolean); stdcall; // @addr $600788
function DScriptGetCameraHeightTarget: Single; stdcall; // @addr $6007A4
procedure DScriptSetCameraPropertiesFromFile(const sfilename: AnsiString); stdcall; // @addr $6007C0
function DScriptGetCameraPropertiesFileName: AnsiString; stdcall; // @addr $6007DC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCameraExist(const cameraname: AnsiString): Boolean; stdcall; // @addr $6007FC
function DScriptGetCameraFreeRotationMode: Boolean; stdcall; // @addr $600840
function DScriptGetCameraDistanceToTargetObject: Single; stdcall; // @addr $600854
function DScriptGetCameraDynamicFocalLength: Boolean; stdcall; // @addr $600884
procedure DScriptSetCameraDynamicFocalLength(adynamicfocallength: Boolean); stdcall; // @addr $600898
procedure DScriptSetCameraElasticModesTargetRayCast(val: Boolean); stdcall; // @addr $6008B8
procedure DScriptSetCameraElasticModesCameraRayCast(val: Boolean); stdcall; // @addr $6008D4
function DScriptCameraInfoReadDepthOfView(const cameraname: AnsiString): Single; stdcall; // @addr $6008F0
procedure DScriptCameraInfoWriteDepthOfView(const cameraname: AnsiString; const d: Single); stdcall; // @addr $600970
function DScriptGetCameraDepthOfView: Single; stdcall; // @addr $6009E8
procedure DScriptSetCameraDepthOfView(const d: Single); stdcall; // @addr $600A04
function DScriptGetCameraDynamicDOF: Boolean; stdcall; // @addr $600A20
procedure DScriptSetCameraDynamicDOF(const dynamicdof: Boolean); stdcall; // @addr $600A34
function DScriptGetCameraDynFogDepth: Boolean; stdcall; // @addr $600A54
procedure DScriptSetCameraDynFogDepth(const val: Boolean); stdcall; // @addr $600A68
function DScriptGetCameraDynFogStart: Single; stdcall; // @addr $600A88
procedure DScriptSetCameraDynFogStart(const val: Single); stdcall; // @addr $600AA4
function DScriptGetCameraDynFogEnd: Single; stdcall; // @addr $600AC4
procedure DScriptSetCameraDynFogEnd(const val: Single); stdcall; // @addr $600AE0
function DScriptGetCameraDynFogDensity: Single; stdcall; // @addr $600B00
procedure DScriptSetCameraDynFogDensity(const val: Single); stdcall; // @addr $600B1C
function DScriptGetCameraDynFogPower: Single; stdcall; // @addr $600B3C
procedure DScriptSetCameraDynFogPower(const val: Single); stdcall; // @addr $600B58
function DScriptGetCameraDynFogOffset: Single; stdcall; // @addr $600B78
procedure DScriptSetCameraDynFogOffset(const val: Single); stdcall; // @addr $600B94
procedure DScriptSetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin: Single); stdcall; // @addr $600BB4
procedure DScriptGetCameraRestrictInfo(var leftx: Single; var rightx: Single; var forwardy: Single; var backwardy: Single; var heighttargetmin: Single; var sphereheight: Single; var sphereheightmin: Single; var spherelength: Single; var spherelengthmin: Single); stdcall; // @addr $600C2C
procedure DScriptSetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor: Single); stdcall; // @addr $600CA4
procedure DScriptGetCameraFreeRotationInfo(var minheightminangle: Single; var minheightmaxangle: Single; var maxheightminangle: Single; var maxheightmaxangle: Single; var anglelerppower: Single; var MinDistToTarget: Single; var MaxDistToTarget: Single; var maxheightlerpfactor: Single); stdcall; // @addr $600D20
procedure DScriptSetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower: Single); stdcall; // @addr $600D90
procedure DScriptGetCameraFocalLengthInfo(var minfocallength: Single; var maxfocallength: Single; var focallengthpower: Single); stdcall; // @addr $600DDC
procedure DScriptSetCameraSceneScale(const scenescalex, scenescaley: Single); stdcall; // @addr $600E2C
procedure DScriptGetCameraSceneScale(var scenescalex: Single; var scenescaley: Single); stdcall; // @addr $600E60
procedure DScriptGetCameraFrustumQuadrangle(var x0: Single; var y0: Single; var z0: Single; var x1: Single; var y1: Single; var z1: Single; var x2: Single; var y2: Single; var z2: Single; var x3: Single; var y3: Single; var z3: Single); stdcall; // @addr $600E98
function DScriptGetCameraFieldOfViewByFocalLength(const focallength, viewportdimension: Single): Single; stdcall; // @addr $600F28
function DScriptGetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension: Single): Single; stdcall; // @addr $600F8C
function DScriptGetCameraHandle: Integer; stdcall; // @addr $600FCC
function DScriptGetCameraTargetHandle: Integer; stdcall; // @addr $600FDC
function DScriptGetCameraMouseDistanceSpeed: Single; stdcall; // @addr $600FF0
procedure DScriptSetCameraMouseDistanceSpeed(const val: Single); stdcall; // @addr $60100C
function DScriptGetCameraMouseRotateFactor: Single; stdcall; // @addr $601028
procedure DScriptSetCameraMouseRotateFactor(const val: Single); stdcall; // @addr $601044
procedure DScriptSetCameraEventWheelDelta(const wheeldelta: Integer); stdcall; // @addr $601060
procedure DScriptSetCameraEventDistance(const dist: Single); stdcall; // @addr $6010EC

implementation

uses XTypes, XGameObject, OSWVectorTypes, XMisc, OSWGeometry, XMath, XTerrain, OSWMisc{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function CameraObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{ @routine $5FB8C8 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure SetCameraProgressEnable(bval: Boolean)', @DScriptSetCameraProgressEnable);
  ScriptUnit.CreateFunction(' function GetCameraProgressEnable(): Boolean', @DScriptGetCameraProgressEnable);
  ScriptUnit.CreateFunction('procedure SetCameraControlMode(const cameracontrolmode: String)', @DScriptSetCameraControlMode);
  ScriptUnit.CreateFunction(' function GetCameraControlMode(): String', @DScriptGetCameraControlMode);
  ScriptUnit.CreateFunction('procedure SetCameraControlMouseWheelRotate(val : Boolean)', @DScriptSetCameraControlMouseWheelRotate);
  ScriptUnit.CreateFunction('procedure SetCameraControlMouseWheelDistance(val : Boolean)', @DScriptSetCameraControlMouseWheelDistance);
  ScriptUnit.CreateFunction(' function GetCameraControlMouseWheelRotate : Boolean', @DScriptGetCameraControlMouseWheelRotate);
  ScriptUnit.CreateFunction(' function GetCameraControlMouseWheelDistance : Boolean', @DScriptGetCameraControlMouseWheelDistance);
  ScriptUnit.CreateFunction('procedure SetCameraTrackListEnable(enable: Boolean)', @DScriptSetCameraTrackListEnable);
  ScriptUnit.CreateFunction(' function GetCameraTrackListEnable(): Boolean', @DScriptGetCameraTrackListEnable);
  ScriptUnit.CreateFunction('procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)', @DScriptSetCameraTrackMovementMode);
  ScriptUnit.CreateFunction(' function GetCameraTrackMovementMode(const name: String): String', @DScriptGetCameraTrackMovementMode);
  ScriptUnit.CreateFunction(' function GetCameraCurrentTrackIndex(): Integer', @DScriptGetCameraCurrentTrackIndex);
  ScriptUnit.CreateFunction(' function GetCameraTrackListCount(): Integer', @DScriptGetCameraTrackListCount);
  ScriptUnit.CreateFunction('procedure CameraTrackListClear()', @DScriptCameraTrackListClear);
  ScriptUnit.CreateFunction('procedure CameraTrackClear(const name: String)', @DScriptCameraTrackClear);
  ScriptUnit.CreateFunction('procedure DeleteCameraTrack(index: Integer)', @DScriptDeleteCameraTrack);
  ScriptUnit.CreateFunction('procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer)', @DScriptDeleteCameraTrackPointByIndex);
  ScriptUnit.CreateFunction(' function GetCameraTrackNameByIndex(index: Integer): String', @DScriptGetCameraTrackNameByIndex);
  ScriptUnit.CreateFunction(' function GetCameraTrackIndexByName(const name: String): Integer', @DScriptGetCameraTrackIndexByName);
  ScriptUnit.CreateFunction('procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer)', @DScriptSetCameraCurrentTrackIndex);
  ScriptUnit.CreateFunction('procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float)', @DScriptSetMainCameraRotateXYZ);
  ScriptUnit.CreateFunction('procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean)', @DScriptSetMainCameraRotateToTargetDir);
  ScriptUnit.CreateFunction('procedure SetMainCameraPositionXZ(x: Float; z: Float)', @DScriptSetMainCameraPositionXZ);
  ScriptUnit.CreateFunction('procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float)', @DScriptSetMainCameraMoveToTargetXZ);
  ScriptUnit.CreateFunction('procedure SetMainCameraMoveToTarget(val: Boolean)', @DScriptSetMainCameraMoveToTarget);
  ScriptUnit.CreateFunction(' function GetMainCameraMoveToTarget: Boolean', @DScriptGetMainCameraMoveToTarget);
  ScriptUnit.CreateFunction('procedure SetMainCameraMoveToTargetSpeed(val: Float)', @DScriptSetMainCameraMoveToTargetSpeed);
  ScriptUnit.CreateFunction(' function GetMainCameraMoveToTargetSpeed: Float', @DScriptGetMainCameraMoveToTargetSpeed);
  ScriptUnit.CreateFunction('procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteLeftDirection);
  ScriptUnit.CreateFunction('procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteRightDirection);
  ScriptUnit.CreateFunction('procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteForwardDirection);
  ScriptUnit.CreateFunction('procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteBackwardDirection);
  ScriptUnit.CreateFunction('procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsolutePosition);
  ScriptUnit.CreateFunction('procedure GetCameraPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraPosition);
  ScriptUnit.CreateFunction('procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraTargetPosition);
  ScriptUnit.CreateFunction(' function GetCameraElasticDistance(): Float', @DScriptGetCameraElasticDistance);
  ScriptUnit.CreateFunction('procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float)', @DScriptSetCameraElasticMoveDirection);
  ScriptUnit.CreateFunction('procedure SetCameraElasticDistance(dist: Float)', @DScriptSetCameraElasticDistance);
  ScriptUnit.CreateFunction('procedure SetCameraElasticRotateFactor(factor: Float)', @DScriptSetCameraElasticRotateFactor);
  ScriptUnit.CreateFunction('procedure SetCameraElasticVRotateFactor(factor: Float)', @DScriptSetCameraElasticVRotateFactor);
  ScriptUnit.CreateFunction('procedure SetCameraElasticMoveFactor(factor: Float)', @DScriptSetCameraElasticMoveFactor);
  ScriptUnit.CreateFunction('procedure SetCameraElasticMoveTurnOff()', @DScriptSetCameraElasticMoveTurnOff);
  ScriptUnit.CreateFunction('procedure SetCameraElasticRotationTurnOff()', @DScriptSetCameraElasticRotationTurnOff);
  ScriptUnit.CreateFunction('procedure SetCameraElasticTargetObject(gohandle: Integer)', @DScriptSetCameraElasticTargetObject);
  ScriptUnit.CreateFunction(' function GetCameraElasticTargetObject(): Integer', @DScriptGetCameraElasticTargetObject);
  ScriptUnit.CreateFunction(' function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float', @DScriptGetCameraElasticAbsoluteHeightByXZ);
  ScriptUnit.CreateFunction(' function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float', @DScriptGetCameraAbsoluteHeightByXZ);
  ScriptUnit.CreateFunction(' function AddCameraTrack(): Integer', @DScriptAddCameraTrack);
  ScriptUnit.CreateFunction('procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)', @DScriptAddCameraTrackPoint);
  ScriptUnit.CreateFunction('procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)', @DScriptInsertCameraTrackPoint);
  ScriptUnit.CreateFunction('procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor: Float)', @DScriptSetCameraTrackAccelerationFactor);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothMoveStepInterval(const name: String; smoothmovestepinterval: Integer)', @DScriptSetCameraTrackSmoothMoveStepInterval);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float)', @DScriptSetCameraTrackSmoothMoveStep);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float)', @DScriptSetCameraTrackSmoothMoveTime);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float)', @DScriptSetCameraTrackSmoothLocalMoveTime);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String; smoothlocalmovestepinterval: Integer)', @DScriptSetCameraTrackSmoothLocalMoveStepInterval);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep: Float)', @DScriptSetCameraTrackSmoothLocalMoveStep);
  ScriptUnit.CreateFunction('procedure SetCameraTrackSmooth(const name: String; smooth: Boolean)', @DScriptSetCameraTrackSmooth);
  ScriptUnit.CreateFunction(' function GetCameraTrackSmooth(const name: String): Boolean', @DScriptGetCameraTrackSmooth);
  ScriptUnit.CreateFunction(' function GetCameraTrackSmoothMoveTime(const name: String): Float', @DScriptGetCameraTrackSmoothMoveTime);
  ScriptUnit.CreateFunction(' function GetCameraTrackSmoothLocalMoveTime(const name: String): Float', @DScriptGetCameraTrackSmoothLocalMoveTime);
  ScriptUnit.CreateFunction('procedure SetCameraMoveSpeedToMark(movespeedtomark: Float)', @DScriptSetCameraMoveSpeedToMark);
  ScriptUnit.CreateFunction(' function GetCameraMoveSpeedToMark(): Float', @DScriptGetCameraMoveSpeedToMark);
  ScriptUnit.CreateFunction('procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float)', @DScriptSetCameraTurnSpeedToMark);
  ScriptUnit.CreateFunction(' function GetCameraTurnSpeedToMark(): Float', @DScriptGetCameraTurnSpeedToMark);
  ScriptUnit.CreateFunction('procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String)', @DScriptSetCameraRelativeMarkQuarter);
  ScriptUnit.CreateFunction(' function GetCameraRelativeMarkQuarter(): String', @DScriptGetCameraRelativeMarkQuarter);
  ScriptUnit.CreateFunction('procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean)', @DScriptSetCameraMoveToMarkObject);
  ScriptUnit.CreateFunction(' function GetCameraMoveToMarkObject(): Boolean', @DScriptGetCameraMoveToMarkObject);
  ScriptUnit.CreateFunction('procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean)', @DScriptSetCameraTurnToMarkObject);
  ScriptUnit.CreateFunction(' function GetCameraTurnToMarkObject(): Boolean', @DScriptGetCameraTurnToMarkObject);
  ScriptUnit.CreateFunction('procedure SetCameraMarkObjectByHandle(gohandle: integer)', @DScriptSetCameraMarkObjectByHandle);
  ScriptUnit.CreateFunction(' function GetCameraMarkObjectHandle(): integer', @DScriptGetCameraMarkObjectHandle);
  ScriptUnit.CreateFunction('procedure SetCameraAutoRayCast(autoraycast: Boolean)', @DScriptSetCameraAutoRayCast);
  ScriptUnit.CreateFunction(' function GetCameraAutoRayCast(): Boolean', @DScriptGetCameraAutoRayCast);
  ScriptUnit.CreateFunction('procedure AddCameraInfo(const cameraname: String)', @DScriptAddCameraInfo);
  ScriptUnit.CreateFunction(' function GetCameraInfoCount: Integer', @DScriptGetCameraInfoCount);
  ScriptUnit.CreateFunction(' function GetCameraInfoNameByIndex(const index : Integer) : String', @DScriptGetCameraInfoNameByIndex);
  ScriptUnit.CreateFunction('procedure CameraInfoSaveFromCurrentView(const cameraname: String)', @DScriptCameraInfoSaveFromCurrentView);
  ScriptUnit.CreateFunction('procedure CameraInfoNormalizeToElastic(const cameraname: String)', @DScriptCameraInfoNormalizeToElastic);
  ScriptUnit.CreateFunction('procedure CameraInfoNormalizeToFreeRotation(const cameraname: String)', @DScriptCameraInfoNormalizeToFreeRotation);
  ScriptUnit.CreateFunction(' function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean', @DScriptCameraInfoLoadWithProperties);
  ScriptUnit.CreateFunction(' function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean', @DScriptCameraInfoSaveWithProperties);
  ScriptUnit.CreateFunction(' function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy, cz: Float): Boolean', @DScriptCameraInfoReadProperties);
  ScriptUnit.CreateFunction('procedure CameraInfoLoadToCurrentView(const cameraname: String)', @DScriptCameraInfoLoadToCurrentView);
  ScriptUnit.CreateFunction('procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String)', @DScriptCameraInfoAssignFromCamera);
  ScriptUnit.CreateFunction('procedure DeleteCameraInfo(const cameraname: String)', @DScriptDeleteCameraInfo);
  ScriptUnit.CreateFunction('procedure SetCameraInfoSmoothingTime(time: Float)', @DScriptSetCameraInfoSmoothingTime);
  ScriptUnit.CreateFunction('procedure SetCameraInfoSmoothingChange(change: Boolean)', @DScriptSetCameraInfoSmoothingChange);
  ScriptUnit.CreateFunction(' function GetCameraInfoSmoothingTime(): Float', @DScriptGetCameraInfoSmoothingTime);
  ScriptUnit.CreateFunction(' function GetCameraInfoSmoothingChange(): Boolean', @DScriptGetCameraInfoSmoothingChange);
  ScriptUnit.CreateFunction('procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy: Float)', @DScriptSetCameraElasticRestrict);
  ScriptUnit.CreateFunction('procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx: Float; var bottomy: Float)', @DScriptGetCameraElasticRestrict);
  ScriptUnit.CreateFunction(' function IsCameraMoveToPosition(): Boolean', @DScriptIsCameraMoveToPosition);
  ScriptUnit.CreateFunction('procedure SetCameraElasticTargetDistance(dist: Float)', @DScriptSetCameraElasticTargetDistance);
  ScriptUnit.CreateFunction(' function GetCameraElasticTargetDistance(): Float', @DScriptGetCameraElasticTargetDistance);
  ScriptUnit.CreateFunction('procedure SetCameraElasticTargetAngle(angle: Float)', @DScriptSetCameraElasticTargetAngle);
  ScriptUnit.CreateFunction(' function GetCameraElasticTargetAngle(): Float', @DScriptGetCameraElasticTargetAngle);
  ScriptUnit.CreateFunction(' function GetCameraDistToGroups(): Float', @DScriptGetCameraDistToGroups);
  ScriptUnit.CreateFunction('procedure SetCameraDistToGroups(disttogroups: Float)', @DScriptSetCameraDistToGroups);
  ScriptUnit.CreateFunction(' function GetCameraBounded(): Boolean', @DScriptGetCameraBounded);
  ScriptUnit.CreateFunction('procedure SetCameraBounded(bounded: Boolean)', @DScriptSetCameraBounded);
  ScriptUnit.CreateFunction('function GetCameraHeightTarget : Float', @DScriptGetCameraHeightTarget);
  ScriptUnit.CreateFunction('procedure SetCameraPropertiesFromFile(const sfilename: String)', @DScriptSetCameraPropertiesFromFile);
  ScriptUnit.CreateFunction(' function GetCameraPropertieFileName: String', @DScriptGetCameraPropertiesFileName);
  ScriptUnit.CreateFunction(' function GetCameraExist(const cameraname: String) : boolean', @DScriptGetCameraExist);
  ScriptUnit.CreateFunction(' function GetCameraFreeRotationMode() : Boolean', @DScriptGetCameraFreeRotationMode);
  ScriptUnit.CreateFunction(' function GetCameraDistanceToTargetObject() : Float', @DScriptGetCameraDistanceToTargetObject);
  ScriptUnit.CreateFunction(' function GetCameraDynamicFocalLength() : Boolean', @DScriptGetCameraDynamicFocalLength);
  ScriptUnit.CreateFunction('procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean)', @DScriptSetCameraDynamicFocalLength);
  ScriptUnit.CreateFunction('procedure SetCameraElasticModesTargetRayCast(val : Boolean)', @DScriptSetCameraElasticModesTargetRayCast);
  ScriptUnit.CreateFunction('procedure SetCameraElasticModesCameraRayCast(val : Boolean)', @DScriptSetCameraElasticModesCameraRayCast);
  ScriptUnit.CreateFunction(' function CameraInfoReadDepthOfView(const cameraname: String) : Float', @DScriptCameraInfoReadDepthOfView);
  ScriptUnit.CreateFunction('procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float)', @DScriptCameraInfoWriteDepthOfView);
  ScriptUnit.CreateFunction(' function GetCameraDepthOfView() : Float', @DScriptGetCameraDepthOfView);
  ScriptUnit.CreateFunction('procedure SetCameraDepthOfView(const d : Float)', @DScriptSetCameraDepthOfView);
  ScriptUnit.CreateFunction(' function GetCameraDynamicDOF() : Boolean', @DScriptGetCameraDynamicDOF);
  ScriptUnit.CreateFunction('procedure SetCameraDynamicDOF(const dynamicdof : Boolean)', @DScriptSetCameraDynamicDOF);
  ScriptUnit.CreateFunction(' function GetCameraDynFogDepth() : Boolean', @DScriptGetCameraDynFogDepth);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogDepth(const val : Boolean)', @DScriptSetCameraDynFogDepth);
  ScriptUnit.CreateFunction(' function GetCameraDynFogStart() : Float', @DScriptGetCameraDynFogStart);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogStart(const val : Float)', @DScriptSetCameraDynFogStart);
  ScriptUnit.CreateFunction(' function GetCameraDynFogEnd() : Float', @DScriptGetCameraDynFogEnd);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogEnd(const val : Float)', @DScriptSetCameraDynFogEnd);
  ScriptUnit.CreateFunction(' function GetCameraDynFogDensity() : Float', @DScriptGetCameraDynFogDensity);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogDensity(const val : Float)', @DScriptSetCameraDynFogDensity);
  ScriptUnit.CreateFunction(' function GetCameraDynFogPower() : Float', @DScriptGetCameraDynFogPower);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogPower(const val : Float)', @DScriptSetCameraDynFogPower);
  ScriptUnit.CreateFunction(' function GetCameraDynFogOffset() : Float', @DScriptGetCameraDynFogOffset);
  ScriptUnit.CreateFunction('procedure SetCameraDynFogOffset(const val : Float)', @DScriptSetCameraDynFogOffset);
  ScriptUnit.CreateFunction('procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float)', @DScriptSetCameraRestrictInfo);
  ScriptUnit.CreateFunction('procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy : Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float)', @DScriptGetCameraRestrictInfo);
  ScriptUnit.CreateFunction('procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor : Float)', @DScriptSetCameraFreeRotationInfo);
  ScriptUnit.CreateFunction('procedure GetCameraFreeRotationInfo(var minheightminangle:Float;var minheightmaxangle:Float;var maxheightminangle:Float;var maxheightmaxangle:Float;var anglelerppower:Float;var MinDistToTarget:Float;var MaxDistToTarget:Float;var maxheightlerpfactor:Float)', @DScriptGetCameraFreeRotationInfo);
  ScriptUnit.CreateFunction('procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower : Float)', @DScriptSetCameraFocalLengthInfo);
  ScriptUnit.CreateFunction('procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength : Float; var focallengthpower : Float)', @DScriptGetCameraFocalLengthInfo);
  ScriptUnit.CreateFunction('procedure SetCameraSceneScale(const scenescalex, scenescaley : Float)', @DScriptSetCameraSceneScale);
  ScriptUnit.CreateFunction('procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float)', @DScriptGetCameraSceneScale);
  ScriptUnit.CreateFunction('procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float; var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float; var x3 : Float; var y3 : Float; var z3 : Float)', @DScriptGetCameraFrustumQuadrangle);
  ScriptUnit.CreateFunction(' function GetCameraFieldOfViewByFocalLength(const focallength, viewportdimension : Float) : Float', @DScriptGetCameraFieldOfViewByFocalLength);
  ScriptUnit.CreateFunction(' function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension : Float) : Float', @DScriptGetCameraFocalLengthByFieldOfView);
  ScriptUnit.CreateFunction(' function GetCameraHandle : Integer', @DScriptGetCameraHandle);
  ScriptUnit.CreateFunction(' function GetCameraTargetHandle : Integer', @DScriptGetCameraTargetHandle);
  ScriptUnit.CreateFunction(' function GetCameraMouseDistanceSpeed : Float', @DScriptGetCameraMouseDistanceSpeed);
  ScriptUnit.CreateFunction('procedure SetCameraMouseDistanceSpeed(const val : Float)', @DScriptSetCameraMouseDistanceSpeed);
  ScriptUnit.CreateFunction(' function GetCameraMouseRotateFactor : Float', @DScriptGetCameraMouseRotateFactor);
  ScriptUnit.CreateFunction('procedure SetCameraMouseRotateFactor(const val : Float)', @DScriptSetCameraMouseRotateFactor);
  ScriptUnit.CreateFunction('procedure SetCameraEventWheelDelta(const wheeldelta : Integer)', @DScriptSetCameraEventWheelDelta);
  ScriptUnit.CreateFunction('procedure SetCameraEventDistance(const dist : Float)', @DScriptSetCameraEventDistance);
  Result := True;
end;
{ @end $5FB8C8 }

{ @routine $5FEF88 DScriptSetCameraProgressEnable }
procedure DScriptSetCameraProgressEnable(bval: Boolean); stdcall;
begin
  DMScript.FProject.Camera.FProgressEnabled := bval;
end;
{ @end $5FEF88 }

{ @routine $5FEFA8 DScriptGetCameraProgressEnable }
function DScriptGetCameraProgressEnable: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FProgressEnabled;
end;
{ @end $5FEFA8 }

{ @routine $5FEFBC DScriptSetCameraControlMode }
procedure DScriptSetCameraControlMode(const cameracontrolmode: AnsiString); stdcall;
begin
  DMScript.FProject.FGameManager.SetCameraControlMode(StringToCameraControlMode(cameracontrolmode));
end;
{ @end $5FEFBC }

{ @routine $5FEFE0 DScriptGetCameraControlMode }
function DScriptGetCameraControlMode: AnsiString; stdcall;
begin
  Result := CameraControlModeToString(DMScript.FProject.FGameManager.CameraControlMode);
end;
{ @end $5FEFE0 }

{ @routine $5FF000 DScriptSetCameraControlMouseWheelRotate }
procedure DScriptSetCameraControlMouseWheelRotate(val: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FControlMouseWheelRotate := val;
end;
{ @end $5FF000 }

{ @routine $5FF01C DScriptSetCameraControlMouseWheelDistance }
procedure DScriptSetCameraControlMouseWheelDistance(val: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FControlMouseWheelDistance := val;
end;
{ @end $5FF01C }

{ @routine $5FF038 DScriptGetCameraControlMouseWheelRotate }
function DScriptGetCameraControlMouseWheelRotate: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FControlMouseWheelRotate;
end;
{ @end $5FF038 }

{ @routine $5FF04C DScriptGetCameraControlMouseWheelDistance }
function DScriptGetCameraControlMouseWheelDistance: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FControlMouseWheelDistance;
end;
{ @end $5FF04C }

{ @routine $5FF060 DScriptSetCameraTrackListEnable }
procedure DScriptSetCameraTrackListEnable(enable: Boolean); stdcall;
var
  Active: Boolean;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    Active := enable;
    DMScript.GetCameraTrackList.SetEnable(Active);
  end;
end;
{ @end $5FF060 }

{ @routine $5FF08C DScriptGetCameraTrackListEnable }
function DScriptGetCameraTrackListEnable: Boolean; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    Result := DMScript.GetCameraTrackList.FActive
  else
    Result := False;
end;
{ @end $5FF08C }

{ @routine $5FF0AC DScriptSetCameraTrackMovementMode }
procedure DScriptSetCameraTrackMovementMode(const name: AnsiString; const movementmode: AnsiString); stdcall;
var
  Track: TXCameraTrack;
  TrackName: AnsiString;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    TrackName := name;
    Track := DMScript.GetCameraTrackList.Get(TrackName);
    if Track <> nil then Track.SetMovementMode(StringToMovementMode(movementmode));
  end;
end;
{ @end $5FF0AC }

{ @routine $5FF128 DScriptGetCameraTrackMovementMode }
function DScriptGetCameraTrackMovementMode(const name: AnsiString): AnsiString; stdcall;
var
  CameraTrackList: TXCameraTrackList;
begin
  CameraTrackList := DMScript.GetCameraTrackList;
  if CameraTrackList <> nil then
    Result := MovementModeToString(DMScript.GetCameraTrackList.Get(name).GetMovementMode)
  else
    Result := '';
end;
{ @end $5FF128 }

{ @routine $5FF16C DScriptGetCameraCurrentTrackIndex }
function DScriptGetCameraCurrentTrackIndex: Integer; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    Result := DMScript.GetCameraTrackList.FCurrentIndex
  else
    Result := 0;
end;
{ @end $5FF16C }

{ @routine $5FF18C DScriptGetCameraTrackListCount }
function DScriptGetCameraTrackListCount: Integer; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    Result := DMScript.GetCameraTrackList.Count;
end;
{ @end $5FF18C }

{ @routine $5FF1B0 DScriptCameraTrackListClear }
procedure DScriptCameraTrackListClear; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Clear;
end;
{ @end $5FF1B0 }

{ @routine $5FF1D0 DScriptCameraTrackClear }
procedure DScriptCameraTrackClear(const name: AnsiString); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).Clear;
end;
{ @end $5FF1D0 }

{ @routine $5FF1FC DScriptDeleteCameraTrack }
procedure DScriptDeleteCameraTrack(index: Integer); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Delete(index);
end;
{ @end $5FF1FC }

{ @routine $5FF224 DScriptDeleteCameraTrackPointByIndex }
procedure DScriptDeleteCameraTrackPointByIndex(const name: AnsiString; index: Integer); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).Delete(index);
end;
{ @end $5FF224 }

{ @routine $5FF254 DScriptGetCameraTrackNameByIndex }
function DScriptGetCameraTrackNameByIndex(index: Integer): AnsiString; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    Result := DMScript.GetCameraTrackList.Get(index).FName
  else
    Result := '';
end;
{ @end $5FF254 }

{ @routine $5FF294 DScriptGetCameraTrackIndexByName }
function DScriptGetCameraTrackIndexByName(const name: AnsiString): Integer; stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    Result := DMScript.GetCameraTrackList.IndexOf(DMScript.GetCameraTrackList.Get(name))
  else
    Result := -1;
end;
{ @end $5FF294 }

{ @routine $5FF2D4 DScriptSetCameraCurrentTrackIndex }
procedure DScriptSetCameraCurrentTrackIndex(currenttrackindex: Integer); stdcall;
var
  Index: Integer;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    Index := currenttrackindex;
    DMScript.GetCameraTrackList.SetCurrentTrackIndex(Index);
  end;
end;
{ @end $5FF2D4 }

{ @routine $5FF300 DScriptSetMainCameraRotateXYZ }
procedure DScriptSetMainCameraRotateXYZ(x: Single; y: Single; z: Single); stdcall;
var
  Direction: TAffineVector;
begin
  SetVector(Direction, x, y, z);
  DMScript.FProject.Camera.FMoveDirection := Direction;
end;
{ @end $5FF300 }

{ @routine $5FF348 DScriptSetMainCameraRotateToTargetDir }
procedure DScriptSetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean); stdcall;
begin
  DMScript.FProject.Camera.FFollowTerrain := rotatetotargetdir;
end;
{ @end $5FF348 }

{ @routine $5FF368 DScriptSetMainCameraPositionXZ }
procedure DScriptSetMainCameraPositionXZ(x: Single; z: Single); stdcall;
begin
  DMScript.FProject.Camera.SetRayCastTargetX(x);
  DMScript.FProject.Camera.SetRayCastTargetY(z);
end;
{ @end $5FF368 }

{ @routine $5FF39C DScriptSetMainCameraMoveToTargetXZ }
procedure DScriptSetMainCameraMoveToTargetXZ(x: Single; z: Single); stdcall;
begin
  DMScript.FProject.Camera.FMoveEndX := x;
  DMScript.FProject.Camera.FMoveEndZ := z;
  DMScript.FProject.Camera.SetMoveToTarget(True);
end;
{ @end $5FF39C }

{ @routine $5FF3E4 DScriptSetMainCameraMoveToTarget }
procedure DScriptSetMainCameraMoveToTarget(val: Boolean); stdcall;
begin
  DMScript.FProject.Camera.SetMoveToTarget(val);
end;
{ @end $5FF3E4 }

{ @routine $5FF400 DScriptGetMainCameraMoveToTarget }
function DScriptGetMainCameraMoveToTarget: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FMoveToTarget;
end;
{ @end $5FF400 }

{ @routine $5FF414 DScriptSetMainCameraMoveToTargetSpeed }
procedure DScriptSetMainCameraMoveToTargetSpeed(val: Single); stdcall;
begin
  DMScript.FProject.Camera.FMoveDuration := val;
end;
{ @end $5FF414 }

{ @routine $5FF434 DScriptGetMainCameraMoveToTargetSpeed }
function DScriptGetMainCameraMoveToTargetSpeed: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FMoveDuration;
end;
{ @end $5FF434 }

{ @routine $5FF450 DScriptGetCameraAbsoluteLeftDirection }
procedure DScriptGetCameraAbsoluteLeftDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := Camera.FHorizontalLeft[0];
  y := Camera.FHorizontalLeft[1];
  z := Camera.FHorizontalLeft[2];
end;
{ @end $5FF450 }

{ @routine $5FF488 DScriptGetCameraAbsoluteRightDirection }
procedure DScriptGetCameraAbsoluteRightDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := -(Camera.FHorizontalLeft[0]);
  y := -(Camera.FHorizontalLeft[1]);
  z := -(Camera.FHorizontalLeft[2]);
end;
{ @end $5FF488 }

{ @routine $5FF4C8 DScriptGetCameraAbsoluteForwardDirection }
procedure DScriptGetCameraAbsoluteForwardDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := Camera.FHorizontalForward[0];
  y := Camera.FHorizontalForward[1];
  z := Camera.FHorizontalForward[2];
end;
{ @end $5FF4C8 }

{ @routine $5FF500 DScriptGetCameraAbsoluteBackwardDirection }
procedure DScriptGetCameraAbsoluteBackwardDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := -(Camera.FHorizontalForward[0]);
  y := -(Camera.FHorizontalForward[1]);
  z := -(Camera.FHorizontalForward[2]);
end;
{ @end $5FF500 }

{ @routine $5FF540 DScriptGetCameraAbsolutePosition }
procedure DScriptGetCameraAbsolutePosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := Camera.GetAbsolutePosition[0];
  y := Camera.GetAbsolutePosition[1];
  z := Camera.GetAbsolutePosition[2];
end;
{ @end $5FF540 }

{ @routine $5FF594 DScriptGetCameraPosition }
procedure DScriptGetCameraPosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  Camera: TXCamera;
begin
  Camera := DMScript.FProject.Camera;
  x := Camera.FPosition.FCoords[0];
  y := Camera.FPosition.FCoords[1];
  z := Camera.FPosition.FCoords[2];
end;
{ @end $5FF594 }

{ @routine $5FF5C8 DScriptGetCameraTargetPosition }
procedure DScriptGetCameraTargetPosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  Target: TOSWBaseSceneObject;
begin
  Target := DMScript.FProject.Camera.TargetObject;
  x := Target.FPosition.FCoords[0];
  y := Target.FPosition.FCoords[1];
  z := Target.FPosition.FCoords[2];
end;
{ @end $5FF5C8 }

{ @routine $5FF600 DScriptGetCameraElasticDistance }
function DScriptGetCameraElasticDistance: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FElasticDistance;
end;
{ @end $5FF600 }

{ @routine $5FF61C DScriptSetCameraElasticMoveDirection }
procedure DScriptSetCameraElasticMoveDirection(x: Single; y: Single; z: Single); stdcall;
begin
  DMScript.FProject.Camera.SetElasticMoveDir(AffineVectorMake(x, y, z));
  DMScript.FProject.Camera.SetElasticMoveMode(True);
end;
{ @end $5FF61C }

{ @routine $5FF664 DScriptSetCameraElasticDistance }
procedure DScriptSetCameraElasticDistance(dist: Single); stdcall;
begin
  DMScript.FProject.Camera.SetElasticCameraDist(dist);
end;
{ @end $5FF664 }

{ @routine $5FF680 DScriptSetCameraElasticRotateFactor }
procedure DScriptSetCameraElasticRotateFactor(factor: Single); stdcall;
begin
  DMScript.FProject.Camera.FElasticRotateFactor := factor;
  DMScript.FProject.Camera.SetElasticRotateMode(True);
end;
{ @end $5FF680 }

{ @routine $5FF6B4 DScriptSetCameraElasticVRotateFactor }
procedure DScriptSetCameraElasticVRotateFactor(factor: Single); stdcall;
begin
  DMScript.FProject.Camera.FElasticVRotateFactor := factor;
  DMScript.FProject.Camera.SetElasticVRotateMode(True);
end;
{ @end $5FF6B4 }

{ @routine $5FF6E8 DScriptSetCameraElasticMoveFactor }
procedure DScriptSetCameraElasticMoveFactor(factor: Single); stdcall;
begin
  DMScript.FProject.Camera.FElasticMoveFactor := factor;
end;
{ @end $5FF6E8 }

{ @routine $5FF708 DScriptSetCameraElasticMoveTurnOff }
procedure DScriptSetCameraElasticMoveTurnOff; stdcall;
begin
  DMScript.FProject.Camera.SetElasticMoveMode(False);
end;
{ @end $5FF708 }

{ @routine $5FF720 DScriptSetCameraElasticRotationTurnOff }
procedure DScriptSetCameraElasticRotationTurnOff; stdcall;
begin
  DMScript.FProject.Camera.SetElasticRotateMode(False);
  DMScript.FProject.Camera.SetElasticVRotateMode(False);
end;
{ @end $5FF720 }

{ @routine $5FF74C DScriptSetCameraElasticTargetObject }
procedure DScriptSetCameraElasticTargetObject(gohandle: Integer); stdcall;
var
  Target: TXGameObject;
begin
  Target := DMScript.GetGameObjectByHandle(gohandle);
  if Target <> nil then
  begin
    DMScript.FProject.Camera.SetElasticTargetObject(Target);
    Exit;
  end
  else
  begin
    DMScript.FProject.Camera.SetElasticTargetObject(nil);
    Exit;
  end;
end;
{ @end $5FF74C }

{ @routine $5FF794 DScriptGetCameraElasticTargetObject }
function DScriptGetCameraElasticTargetObject: Integer; stdcall;
begin
  Result := CameraObjToScriptHandle(DMScript.FProject.Camera.FElasticTargetObject);
end;
{ @end $5FF794 }

{ @routine $5FF7A8 DScriptGetCameraElasticAbsoluteHeightByXZ }
function DScriptGetCameraElasticAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall;
var
  Relative, WorldX, WorldZ: Single;
begin
  WorldX := x;
  WorldZ := z;
  Relative := DMScript.FProject.Camera.GetElasticCameraHeight(WorldX, WorldZ);
  Relative := DMScript.FProject.GetTerrain.RayCastIntersect(WorldX, -WorldZ) + Relative;
  Result := Relative;
end;
{ @end $5FF7A8 }

{ @routine $5FF810 DScriptGetCameraAbsoluteHeightByXZ }
function DScriptGetCameraAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall;
var
  WorldX, WorldZ: Single;
begin
  WorldX := x;
  WorldZ := z;
  Result := DMScript.FProject.GetTerrain.RayCastIntersect(WorldX, -WorldZ);
end;
{ @end $5FF810 }

{ @routine $5FF850 DScriptAddCameraTrack }
function DScriptAddCameraTrack: Integer; stdcall;
begin
  if (DMScript.GetCameraTrackList <> nil) then
  begin
    DMScript.GetCameraTrackList.Add;
    Result := DMScript.GetCameraTrackList.Count - 1;
  end
  else
    Result := -1;
end;
{ @end $5FF850 }

{ @routine $5FF884 DScriptAddCameraTrackPoint }
procedure DScriptAddCameraTrackPoint(const name: AnsiString; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall;
var
  CameraTrackPoint: TXCameraTrackPoint;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    CameraTrackPoint := DMScript.GetCameraTrackList.Get(name).Add;
    CameraTrackPoint.FTarget.SetCoordinate(0, eyex);
    CameraTrackPoint.FTarget.SetCoordinate(1, eyey);
    CameraTrackPoint.FTarget.SetCoordinate(2, eyez);
    CameraTrackPoint.FPosition.SetCoordinate(0, targetx);
    CameraTrackPoint.FPosition.SetCoordinate(1, targety);
    CameraTrackPoint.FPosition.SetCoordinate(2, targetz);
  end;
end;
{ @end $5FF884 }

{ @routine $5FF910 DScriptInsertCameraTrackPoint }
procedure DScriptInsertCameraTrackPoint(const name: AnsiString; index: Integer; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall;
var
  CameraTrackPoint: TXCameraTrackPoint;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    CameraTrackPoint := DMScript.GetCameraTrackList.Get(name).Insert(index);
    CameraTrackPoint.FTarget.SetCoordinate(0, eyex);
    CameraTrackPoint.FTarget.SetCoordinate(1, eyey);
    CameraTrackPoint.FTarget.SetCoordinate(2, eyez);
    CameraTrackPoint.FPosition.SetCoordinate(0, targetx);
    CameraTrackPoint.FPosition.SetCoordinate(1, targety);
    CameraTrackPoint.FPosition.SetCoordinate(2, targetz);
  end;
end;
{ @end $5FF910 }

{ @routine $5FF9A0 DScriptSetCameraTrackAccelerationFactor }
procedure DScriptSetCameraTrackAccelerationFactor(const name: AnsiString; accelerationfactor: Single); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).FEaseFraction := accelerationfactor;
end;
{ @end $5FF9A0 }

{ @routine $5FF9D0 DScriptSetCameraTrackSmoothMoveStepInterval }
procedure DScriptSetCameraTrackSmoothMoveStepInterval(const name: AnsiString; smoothmovestepinterval: Integer); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).FPositionTimeUnit := smoothmovestepinterval;
end;
{ @end $5FF9D0 }

{ @routine $5FFA00 DScriptSetCameraTrackSmoothMoveStep }
procedure DScriptSetCameraTrackSmoothMoveStep(const name: AnsiString; smoothmovestep: Single); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).FPositionSpeed := smoothmovestep;
end;
{ @end $5FFA00 }

{ @routine $5FFA30 DScriptSetCameraTrackSmoothMoveTime }
procedure DScriptSetCameraTrackSmoothMoveTime(const name: AnsiString; time: Single); stdcall;
var
  CameraTrackList: TXCameraTrackList;
  CameraTrack: TXCameraTrack;
begin
  CameraTrackList := DMScript.GetCameraTrackList;
  if CameraTrackList <> nil then
  begin
    CameraTrack := DMScript.GetCameraTrackList.Get(name);
    if CameraTrack <> nil then
      CameraTrack.SetSmoothMoveTime(time);
  end;
end;
{ @end $5FFA30 }

{ @routine $5FFA64 DScriptSetCameraTrackSmoothLocalMoveTime }
procedure DScriptSetCameraTrackSmoothLocalMoveTime(const name: AnsiString; time: Single); stdcall;
var
  CameraTrackList: TXCameraTrackList;
  CameraTrack: TXCameraTrack;
begin
  CameraTrackList := DMScript.GetCameraTrackList;
  if CameraTrackList <> nil then
  begin
    CameraTrack := DMScript.GetCameraTrackList.Get(name);
    if CameraTrack <> nil then
      CameraTrack.SetSmoothLocalMoveTime(time);
  end;
end;
{ @end $5FFA64 }

{ @routine $5FFA98 DScriptSetCameraTrackSmoothLocalMoveStepInterval }
procedure DScriptSetCameraTrackSmoothLocalMoveStepInterval(const name: AnsiString; smoothlocalmovestepinterval: Integer); stdcall;
begin
  if DMScript.GetCameraTrackList <> nil then
    DMScript.GetCameraTrackList.Get(name).FTargetTimeUnit := smoothlocalmovestepinterval;
end;
{ @end $5FFA98 }

{ @routine $5FFAC8 DScriptSetCameraTrackSmoothLocalMoveStep }
procedure DScriptSetCameraTrackSmoothLocalMoveStep(const name: AnsiString; smoothlocalmovestep: Single); stdcall;
var
  CameraTrackList: TXCameraTrackList;
  CameraTrack: TXCameraTrack;
begin
  CameraTrackList := DMScript.GetCameraTrackList;
  if CameraTrackList <> nil then
  begin
    CameraTrack := DMScript.GetCameraTrackList.Get(name);
    if CameraTrack <> nil then
      CameraTrack.FTargetSpeed := smoothlocalmovestep;
  end;
end;
{ @end $5FFAC8 }

{ @routine $5FFAFC DScriptSetCameraTrackSmooth }
procedure DScriptSetCameraTrackSmooth(const name: AnsiString; smooth: Boolean); stdcall;
var
  CameraTrackList: TXCameraTrackList;
  CameraTrack: TXCameraTrack;
begin
  CameraTrackList := DMScript.GetCameraTrackList;
  if CameraTrackList <> nil then
  begin
    CameraTrack := DMScript.GetCameraTrackList.Get(name);
    if CameraTrack <> nil then
      CameraTrack.SetSmooth(smooth);
  end;
end;
{ @end $5FFAFC }

{ @routine $5FFB30 DScriptGetCameraTrackSmooth }
function DScriptGetCameraTrackSmooth(const name: AnsiString): Boolean; stdcall;
var
  Track: TXCameraTrack;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    Track := DMScript.GetCameraTrackList.Get(name);
    if Track <> nil then Result := Track.FContinuous;
  end
  else Result := False;
end;
{ @end $5FFB30 }

{ @routine $5FFB68 DScriptGetCameraTrackSmoothMoveTime }
function DScriptGetCameraTrackSmoothMoveTime(const name: AnsiString): Single; stdcall;
var
  Track: TXCameraTrack;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    Track := DMScript.GetCameraTrackList.Get(name);
    if Track <> nil then
      Result := Track.GetSmoothMoveTime;
  end
  else
    Result := 0.0;
end;
{ @end $5FFB68 }

{ @routine $5FFBA8 DScriptGetCameraTrackSmoothLocalMoveTime }
function DScriptGetCameraTrackSmoothLocalMoveTime(const name: AnsiString): Single; stdcall;
var
  Track: TXCameraTrack;
begin
  if DMScript.GetCameraTrackList <> nil then
  begin
    Track := DMScript.GetCameraTrackList.Get(name);
    if Track <> nil then
      Result := Track.GetSmoothLocalMoveTime;
  end
  else
    Result := 0.0;
end;
{ @end $5FFBA8 }

{ @routine $5FFBE8 DScriptSetCameraMoveSpeedToMark }
procedure DScriptSetCameraMoveSpeedToMark(movespeedtomark: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.FMoveScale := movespeedtomark;
end;
{ @end $5FFBE8 }

{ @routine $5FFC10 DScriptGetCameraMoveSpeedToMark }
function DScriptGetCameraMoveSpeedToMark: Single; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Camera.FMoveScale
  else
    Result := 0.0;
end;
{ @end $5FFC10 }

{ @routine $5FFC40 DScriptSetCameraTurnSpeedToMark }
procedure DScriptSetCameraTurnSpeedToMark(turnspeedtomark: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.FRotateScale := turnspeedtomark;
end;
{ @end $5FFC40 }

{ @routine $5FFC68 DScriptGetCameraTurnSpeedToMark }
function DScriptGetCameraTurnSpeedToMark: Single; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Camera.FRotateScale
  else
    Result := 0.0;
end;
{ @end $5FFC68 }

{ @routine $5FFC98 DScriptSetCameraRelativeMarkQuarter }
procedure DScriptSetCameraRelativeMarkQuarter(const relativemarkquarter: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.SetRelativeMarkQuarter(StringToRelativeQuarter(relativemarkquarter));
end;
{ @end $5FFC98 }

{ @routine $5FFCC8 DScriptGetCameraRelativeMarkQuarter }
function DScriptGetCameraRelativeMarkQuarter: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := RelativeQuarterToString(DMScript.FProject.Camera.FRelativeMarkQuarter)
  else
    Result := '';
end;
{ @end $5FFCC8 }

{ @routine $5FFD04 DScriptSetCameraMoveToMarkObject }
procedure DScriptSetCameraMoveToMarkObject(movetomarkobject: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.SetMoveToMarkObject(movetomarkobject);
end;
{ @end $5FFD04 }

{ @routine $5FFD2C DScriptGetCameraMoveToMarkObject }
function DScriptGetCameraMoveToMarkObject: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Camera.FMoveToMarkObject
  else
    Result := False;
end;
{ @end $5FFD2C }

{ @routine $5FFD50 DScriptSetCameraTurnToMarkObject }
procedure DScriptSetCameraTurnToMarkObject(turntomarkobject: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.SetTurnToMarkObject(turntomarkobject);
end;
{ @end $5FFD50 }

{ @routine $5FFD78 DScriptGetCameraTurnToMarkObject }
function DScriptGetCameraTurnToMarkObject: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Camera.FTurnToMarkObject
  else
    Result := False;
end;
{ @end $5FFD78 }

{ @routine $5FFD9C DScriptSetCameraMarkObjectByHandle }
procedure DScriptSetCameraMarkObjectByHandle(gohandle: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.SetMarkObject(DMScript.GetGameObjectByHandle(gohandle));
end;
{ @end $5FFD9C }

{ @routine $5FFDD0 DScriptGetCameraMarkObjectHandle }
function DScriptGetCameraMarkObjectHandle: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := CameraObjToScriptHandle(DMScript.FProject.Camera.GetMarkObject)
  else
    Result := 0;
end;
{ @end $5FFDD0 }

{ @routine $5FFDF4 DScriptSetCameraAutoRayCast }
procedure DScriptSetCameraAutoRayCast(autoraycast: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Camera.FFollowEnabled := autoraycast;
end;
{ @end $5FFDF4 }

{ @routine $5FFE1C DScriptGetCameraAutoRayCast }
function DScriptGetCameraAutoRayCast: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Camera.FFollowEnabled
  else
    Result := False;
end;
{ @end $5FFE1C }

{ @routine $5FFE40 DScriptAddCameraInfo }
procedure DScriptAddCameraInfo(const cameraname: AnsiString); stdcall;
begin
  DMScript.FProject.GetCameraList.AddCamera(cameraname);
end;
{ @end $5FFE40 }

{ @routine $5FFE7C DScriptGetCameraInfoCount }
function DScriptGetCameraInfoCount: Integer; stdcall;
begin
  Result := DMScript.FProject.GetCameraList.Count;
end;
{ @end $5FFE7C }

{ @routine $5FFE90 DScriptGetCameraInfoNameByIndex }
function DScriptGetCameraInfoNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (index >= 0) and (index < DMScript.FProject.GetCameraList.Count) then
    Result := DMScript.FProject.GetCameraList.GetCamera(index)^.Name
  else
    Result := '';
end;
{ @end $5FFE90 }

{ @routine $5FFEE0 DScriptCameraInfoSaveFromCurrentView }
procedure DScriptCameraInfoSaveFromCurrentView(const cameraname: AnsiString); stdcall;
var
  Index: Integer;
begin
  Index := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname);
  if (Index >= 0) and not DMScript.FProject.GetCameraList.FCamera.FTracking and not DMScript.FProject.GetCameraList.FCamera.FMoveToMarkObject and not DMScript.FProject.GetCameraList.FCamera.FTurnToMarkObject then
    DMScript.FProject.GetCameraList.FCamera.SetPropertiesToInfo(DMScript.FProject.GetCameraList.GetCamera(Index));
end;
{ @end $5FFEE0 }

{ @routine $5FFFAC DScriptCameraInfoNormalizeToElastic }
procedure DScriptCameraInfoNormalizeToElastic(const cameraname: AnsiString); stdcall;
var
  Index: Integer;
begin
  Index := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname);
  if (Index >= 0) then
    DMScript.FProject.GetCameraList.FCamera.NormailzeInfoToElastic(DMScript.FProject.GetCameraList.GetCamera(Index));
end;
{ @end $5FFFAC }

{ @routine $600020 DScriptCameraInfoNormalizeToFreeRotation }
procedure DScriptCameraInfoNormalizeToFreeRotation(const cameraname: AnsiString); stdcall;
var
  Index: Integer;
begin
  Index := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname);
  if (Index >= 0) then
    DMScript.FProject.GetCameraList.FCamera.NormalizeInfoToFreeRotation(DMScript.FProject.GetCameraList.GetCamera(Index));
end;
{ @end $600020 }

{ @routine $600094 DScriptCameraInfoLoadWithProperties }
function DScriptCameraInfoLoadWithProperties(tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall;
var
  Target, Position: TAffineVector;
begin
  if DMScript.FProject.Camera.FTracking or DMScript.FProject.Camera.FMoveToMarkObject or DMScript.FProject.Camera.FTurnToMarkObject then
  begin
    Result := False;
    Exit;
  end;
  SetVector(Target, tx, ty, tz);
  SetVector(Position, cx, cy, cz);
  Position := VectorSubtract(Position, Target);
  if DMScript.FProject.GetCameraList.FInfoSmoothingChange then
  begin
    DMScript.FProject.Camera.FTargetTo := Target;
    DMScript.FProject.Camera.FCameraTo := Position;
    DMScript.FProject.Camera.SetMoveToPosition(True);
  end
  else
  begin
    DMScript.FProject.Camera.TargetObject.FPosition.SetAsAffineVector(Target);
    DMScript.FProject.Camera.FPosition.SetAsAffineVector(Position);
  end;
  Result := True;
end;
{ @end $600094 }

{ @routine $6001E0 DScriptCameraInfoSaveWithProperties }
function DScriptCameraInfoSaveWithProperties(const cameraname: AnsiString; tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall;
var
  Target, Position: TAffineVector;
  State: PXCameraInfo;
begin
  Result := False;
  SetVector(Target, tx, ty, tz);
  SetVector(Position, cx, cy, cz);
  Position := VectorSubtract(Position, Target);
  if DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname) >= 0 then
  begin
    State := DMScript.FProject.GetCameraList.GetCamera(cameraname);
    DMScript.FProject.GetCameraList.FCamera.SetPropertiesToInfo(State);
    State^.TargetX := Target[0];
    State^.TargetY := Target[1];
    State^.TargetZ := Target[2];
    State^.PosX := Position[0];
    State^.PosY := Position[1];
    State^.PosZ := Position[2];
    Result := True;
  end;
end;
{ @end $6001E0 }

{ @routine $6002DC DScriptCameraInfoReadProperties }
function DScriptCameraInfoReadProperties(const cameraname: AnsiString; var tx, ty, tz, cx, cy, cz: Single): Boolean; stdcall;
var
  State: PXCameraInfo;
begin
  Result := False;
  if DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname) < 0 then Exit;
  State := DMScript.FProject.GetCameraList.GetCamera(cameraname);
  tx := State^.TargetX;
  ty := State^.TargetY;
  tz := State^.TargetZ;
  cx := State^.TargetX + State^.PosX;
  cy := State^.TargetY + State^.PosY;
  cz := State^.TargetZ + State^.PosZ;
  Result := True;
end;
{ @end $6002DC }

{ @routine $600390 DScriptCameraInfoLoadToCurrentView }
procedure DScriptCameraInfoLoadToCurrentView(const cameraname: AnsiString); stdcall;
var
  Index: Integer;
begin
  Index := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname);
  if (Index >= 0) and not DMScript.FProject.GetCameraList.FCamera.FTracking and not DMScript.FProject.GetCameraList.FCamera.FMoveToMarkObject and not DMScript.FProject.GetCameraList.FCamera.FTurnToMarkObject then
    DMScript.FProject.GetCameraList.SetCurrentCamera(DMScript.FProject.GetCameraList.GetCamera(Index));
end;
{ @end $600390 }

{ @routine $600450 DScriptCameraInfoAssignFromCamera }
procedure DScriptCameraInfoAssignFromCamera(const cameraname, fromcameraname: AnsiString); stdcall;
var
  Dest, Source: Integer;
begin
  Dest := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname);
  Source := DMScript.FProject.GetCameraList.GetCameraIndexByName(fromcameraname);
  if (Dest >= 0) and (Source >= 0) then
    DMScript.FProject.GetCameraList.CopyCamera(DMScript.FProject.GetCameraList.GetCamera(Source), DMScript.FProject.GetCameraList.GetCamera(Dest));
end;
{ @end $600450 }

{ @routine $600508 DScriptDeleteCameraInfo }
procedure DScriptDeleteCameraInfo(const cameraname: AnsiString); stdcall;
var
  StateName: AnsiString;
begin
  StateName := cameraname;
  DMScript.FProject.GetCameraList.RemoveCamera(StateName);
end;
{ @end $600508 }

{ @routine $600580 DScriptSetCameraInfoSmoothingTime }
procedure DScriptSetCameraInfoSmoothingTime(time: Single); stdcall;
var
  Duration: Single;
begin
  Duration := time;
  if Duration > 0 then DMScript.FProject.GetCameraList.FTransitionDuration := Duration;
end;
{ @end $600580 }

{ @routine $6005B8 DScriptSetCameraInfoSmoothingChange }
procedure DScriptSetCameraInfoSmoothingChange(change: Boolean); stdcall;
begin
  DMScript.FProject.GetCameraList.FInfoSmoothingChange := change;
end;
{ @end $6005B8 }

{ @routine $6005D8 DScriptGetCameraInfoSmoothingTime }
function DScriptGetCameraInfoSmoothingTime: Single; stdcall;
begin
  Result := DMScript.FProject.GetCameraList.FTransitionDuration;
end;
{ @end $6005D8 }

{ @routine $6005F4 DScriptGetCameraInfoSmoothingChange }
function DScriptGetCameraInfoSmoothingChange: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetCameraList.FInfoSmoothingChange;
end;
{ @end $6005F4 }

{ @routine $600608 DScriptSetCameraElasticRestrict }
procedure DScriptSetCameraElasticRestrict(leftx: Single; topy: Single; rightx: Single; bottomy: Single); stdcall;
var
  Settings: TXCameraRestrictInfo;
begin
  Settings := DMScript.FProject.Camera.FRestrictInfo;
  Settings.MinX := leftx;
  Settings.MaxX := rightx;
  Settings.MinZ := topy;
  Settings.MaxZ := bottomy;
  DMScript.FProject.Camera.SetRestrictInfo(Settings);
end;
{ @end $600608 }

{ @routine $600664 DScriptGetCameraElasticRestrict }
procedure DScriptGetCameraElasticRestrict(var leftx: Single; var topy: Single; var rightx: Single; var bottomy: Single); stdcall;
var
  Settings: TXCameraRestrictInfo;
begin
  Settings := DMScript.FProject.Camera.FRestrictInfo;
  leftx := Settings.MinX;
  rightx := Settings.MaxX;
  topy := Settings.MinZ;
  bottomy := Settings.MaxZ;
end;
{ @end $600664 }

{ @routine $6006B4 DScriptIsCameraMoveToPosition }
function DScriptIsCameraMoveToPosition: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FTransitionActive;
end;
{ @end $6006B4 }

{ @routine $6006C8 DScriptSetCameraElasticTargetDistance }
procedure DScriptSetCameraElasticTargetDistance(dist: Single); stdcall;
begin
  DMScript.FProject.Camera.SetElasticTObjCamDistance(dist);
end;
{ @end $6006C8 }

{ @routine $6006E4 DScriptGetCameraElasticTargetDistance }
function DScriptGetCameraElasticTargetDistance: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.GetElasticTObjCamDistance;
end;
{ @end $6006E4 }

{ @routine $600700 DScriptSetCameraElasticTargetAngle }
procedure DScriptSetCameraElasticTargetAngle(angle: Single); stdcall;
begin
  DMScript.FProject.Camera.SetElasticTObjCamAngle(angle);
end;
{ @end $600700 }

{ @routine $60071C DScriptGetCameraElasticTargetAngle }
function DScriptGetCameraElasticTargetAngle: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.GetElasticTObjCamAngle;
end;
{ @end $60071C }

{ @routine $600738 DScriptGetCameraDistToGroups }
function DScriptGetCameraDistToGroups: Single; stdcall;
begin
  Result := DMScript.FProject.GetCameraList.FDistToGroups;
end;
{ @end $600738 }

{ @routine $600754 DScriptSetCameraDistToGroups }
procedure DScriptSetCameraDistToGroups(disttogroups: Single); stdcall;
begin
  DMScript.FProject.GetCameraList.FDistToGroups := disttogroups;
end;
{ @end $600754 }

{ @routine $600774 DScriptGetCameraBounded }
function DScriptGetCameraBounded: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FBounded;
end;
{ @end $600774 }

{ @routine $600788 DScriptSetCameraBounded }
procedure DScriptSetCameraBounded(bounded: Boolean); stdcall;
begin
  DMScript.FProject.Camera.SetBounded(bounded);
end;
{ @end $600788 }

{ @routine $6007A4 DScriptGetCameraHeightTarget }
function DScriptGetCameraHeightTarget: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FHeightTarget;
end;
{ @end $6007A4 }

{ @routine $6007C0 DScriptSetCameraPropertiesFromFile }
procedure DScriptSetCameraPropertiesFromFile(const sfilename: AnsiString); stdcall;
begin
  DMScript.FProject.Resources.SetCameraElasticFileName(sfilename);
end;
{ @end $6007C0 }

{ @routine $6007DC DScriptGetCameraPropertiesFileName }
function DScriptGetCameraPropertiesFileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.FPropertieFileName;
end;
{ @end $6007DC }

{ @routine $6007FC DScriptGetCameraExist }
function DScriptGetCameraExist(const cameraname: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname) >= 0;
end;
{ @end $6007FC }

{ @routine $600840 DScriptGetCameraFreeRotationMode }
function DScriptGetCameraFreeRotationMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FFreeRotation;
end;
{ @end $600840 }

{ @routine $600854 DScriptGetCameraDistanceToTargetObject }
function DScriptGetCameraDistanceToTargetObject: Single; stdcall;
var
  Position: TVector3f;
begin
  Position := DMScript.FProject.Camera.FPosition.AsAffineVector;
  Result := VectorLength(Position);
end;
{ @end $600854 }

{ @routine $600884 DScriptGetCameraDynamicFocalLength }
function DScriptGetCameraDynamicFocalLength: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynamicFocalLength;
end;
{ @end $600884 }

{ @routine $600898 DScriptSetCameraDynamicFocalLength }
procedure DScriptSetCameraDynamicFocalLength(adynamicfocallength: Boolean); stdcall;
begin
  DMScript.FProject.Camera.FDynamicFocalLength := adynamicfocallength;
end;
{ @end $600898 }

{ @routine $6008B8 DScriptSetCameraElasticModesTargetRayCast }
procedure DScriptSetCameraElasticModesTargetRayCast(val: Boolean); stdcall;
begin
  DMScript.FProject.Camera.SetElasticTargetRaycastMode(val);
end;
{ @end $6008B8 }

{ @routine $6008D4 DScriptSetCameraElasticModesCameraRayCast }
procedure DScriptSetCameraElasticModesCameraRayCast(val: Boolean); stdcall;
begin
  DMScript.FProject.Camera.SetElasticCameraRaycastMode(val);
end;
{ @end $6008D4 }

{ @routine $6008F0 DScriptCameraInfoReadDepthOfView }
function DScriptCameraInfoReadDepthOfView(const cameraname: AnsiString): Single; stdcall;
begin
  Result := 0;
  if DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname) >= 0 then Result := DMScript.FProject.GetCameraList.GetCamera(cameraname)^.DepthOfView;
end;
{ @end $6008F0 }

{ @routine $600970 DScriptCameraInfoWriteDepthOfView }
procedure DScriptCameraInfoWriteDepthOfView(const cameraname: AnsiString; const d: Single); stdcall;
begin
  if DMScript.FProject.GetCameraList.GetCameraIndexByName(cameraname) >= 0 then DMScript.FProject.GetCameraList.GetCamera(cameraname)^.DepthOfView := d;
end;
{ @end $600970 }

{ @routine $6009E8 DScriptGetCameraDepthOfView }
function DScriptGetCameraDepthOfView: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.DepthOfView;
end;
{ @end $6009E8 }

{ @routine $600A04 DScriptSetCameraDepthOfView }
procedure DScriptSetCameraDepthOfView(const d: Single); stdcall;
begin
  DMScript.FProject.Camera.SetDepthOfView(d);
end;
{ @end $600A04 }

{ @routine $600A20 DScriptGetCameraDynamicDOF }
function DScriptGetCameraDynamicDOF: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynamicDOF;
end;
{ @end $600A20 }

{ @routine $600A34 DScriptSetCameraDynamicDOF }
procedure DScriptSetCameraDynamicDOF(const dynamicdof: Boolean); stdcall;
begin
  DMScript.FProject.Camera.FDynamicDOF := dynamicdof;
end;
{ @end $600A34 }

{ @routine $600A54 DScriptGetCameraDynFogDepth }
function DScriptGetCameraDynFogDepth: Boolean; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynamicFogDepth;
end;
{ @end $600A54 }

{ @routine $600A68 DScriptSetCameraDynFogDepth }
procedure DScriptSetCameraDynFogDepth(const val: Boolean); stdcall;
begin
  DMScript.FProject.Camera.FDynamicFogDepth := val;
end;
{ @end $600A68 }

{ @routine $600A88 DScriptGetCameraDynFogStart }
function DScriptGetCameraDynFogStart: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynFogStart;
end;
{ @end $600A88 }

{ @routine $600AA4 DScriptSetCameraDynFogStart }
procedure DScriptSetCameraDynFogStart(const val: Single); stdcall;
begin
  DMScript.FProject.Camera.FDynFogStart := val;
end;
{ @end $600AA4 }

{ @routine $600AC4 DScriptGetCameraDynFogEnd }
function DScriptGetCameraDynFogEnd: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynFogEnd;
end;
{ @end $600AC4 }

{ @routine $600AE0 DScriptSetCameraDynFogEnd }
procedure DScriptSetCameraDynFogEnd(const val: Single); stdcall;
begin
  DMScript.FProject.Camera.FDynFogEnd := val;
end;
{ @end $600AE0 }

{ @routine $600B00 DScriptGetCameraDynFogDensity }
function DScriptGetCameraDynFogDensity: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynFogDensity;
end;
{ @end $600B00 }

{ @routine $600B1C DScriptSetCameraDynFogDensity }
procedure DScriptSetCameraDynFogDensity(const val: Single); stdcall;
begin
  DMScript.FProject.Camera.FDynFogDensity := val;
end;
{ @end $600B1C }

{ @routine $600B3C DScriptGetCameraDynFogPower }
function DScriptGetCameraDynFogPower: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynFogPower;
end;
{ @end $600B3C }

{ @routine $600B58 DScriptSetCameraDynFogPower }
procedure DScriptSetCameraDynFogPower(const val: Single); stdcall;
begin
  DMScript.FProject.Camera.FDynFogPower := val;
end;
{ @end $600B58 }

{ @routine $600B78 DScriptGetCameraDynFogOffset }
function DScriptGetCameraDynFogOffset: Single; stdcall;
begin
  Result := DMScript.FProject.Camera.FDynFogOffset;
end;
{ @end $600B78 }

{ @routine $600B94 DScriptSetCameraDynFogOffset }
procedure DScriptSetCameraDynFogOffset(const val: Single); stdcall;
begin
  DMScript.FProject.Camera.FDynFogOffset := val;
end;
{ @end $600B94 }

{ @routine $600BB4 DScriptSetCameraRestrictInfo }
procedure DScriptSetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin: Single); stdcall;
var
  Settings: TXCameraRestrictInfo;
begin
  Settings := DMScript.FProject.Camera.FRestrictInfo;
  Settings.MinX := leftx;
  Settings.MaxX := rightx;
  Settings.MinZ := forwardy;
  Settings.MaxZ := backwardy;
  Settings.MinTargetHeight := heighttargetmin;
  Settings.SphereHeight := sphereheight;
  Settings.MinSphereHeight := sphereheightmin;
  Settings.SphereLength := spherelength;
  Settings.MinSphereLength := spherelengthmin;
  DMScript.FProject.Camera.SetRestrictInfo(Settings);
end;
{ @end $600BB4 }

{ @routine $600C2C DScriptGetCameraRestrictInfo }
procedure DScriptGetCameraRestrictInfo(var leftx: Single; var rightx: Single; var forwardy: Single; var backwardy: Single; var heighttargetmin: Single; var sphereheight: Single; var sphereheightmin: Single; var spherelength: Single; var spherelengthmin: Single); stdcall;
var
  Settings: TXCameraRestrictInfo;
begin
  Settings := DMScript.FProject.Camera.FRestrictInfo;
  leftx := Settings.MinX;
  rightx := Settings.MaxX;
  forwardy := Settings.MinZ;
  backwardy := Settings.MaxZ;
  heighttargetmin := Settings.MinTargetHeight;
  sphereheight := Settings.SphereHeight;
  sphereheightmin := Settings.MinSphereHeight;
  spherelength := Settings.SphereLength;
  spherelengthmin := Settings.MinSphereLength;
end;
{ @end $600C2C }

{ @routine $600CA4 DScriptSetCameraFreeRotationInfo }
procedure DScriptSetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor: Single); stdcall;
var
  Settings: TXCameraFreeRotationInfo;
begin
  Settings := DMScript.FProject.Camera.FFreeRotationInfo;
  Settings.MinHeightMinAngle := minheightminangle;
  Settings.MinHeightMaxAngle := minheightmaxangle;
  Settings.MaxHeightMinAngle := maxheightminangle;
  Settings.MaxHeightMaxAngle := maxheightmaxangle;
  Settings.AngleLerpPower := anglelerppower;
  Settings.MinDistToTargetObject := mindisttotargetobject;
  Settings.MaxDistToTargetObject := maxdisttotargetobject;
  Settings.MaxHeightLerpFactor := maxheightlerpfactor;
  DMScript.FProject.Camera.FFreeRotationInfo := Settings;
end;
{ @end $600CA4 }

{ @routine $600D20 DScriptGetCameraFreeRotationInfo }
procedure DScriptGetCameraFreeRotationInfo(var minheightminangle: Single; var minheightmaxangle: Single; var maxheightminangle: Single; var maxheightmaxangle: Single; var anglelerppower: Single; var MinDistToTarget: Single; var MaxDistToTarget: Single; var maxheightlerpfactor: Single); stdcall;
var
  Settings: TXCameraFreeRotationInfo;
begin
  Settings := DMScript.FProject.Camera.FFreeRotationInfo;
  minheightminangle := Settings.MinHeightMinAngle;
  minheightmaxangle := Settings.MinHeightMaxAngle;
  maxheightminangle := Settings.MaxHeightMinAngle;
  maxheightmaxangle := Settings.MaxHeightMaxAngle;
  anglelerppower := Settings.AngleLerpPower;
  mindisttotarget := Settings.MinDistToTargetObject;
  maxdisttotarget := Settings.MaxDistToTargetObject;
  maxheightlerpfactor := Settings.MaxHeightLerpFactor;
end;
{ @end $600D20 }

{ @routine $600D90 DScriptSetCameraFocalLengthInfo }
procedure DScriptSetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower: Single); stdcall;
begin
  DMScript.FProject.Camera.FMinFocalLength := minfocallength;
  DMScript.FProject.Camera.FMaxFocalLength := maxfocallength;
  DMScript.FProject.Camera.FFocalLengthPower := focallengthpower;
end;
{ @end $600D90 }

{ @routine $600DDC DScriptGetCameraFocalLengthInfo }
procedure DScriptGetCameraFocalLengthInfo(var minfocallength: Single; var maxfocallength: Single; var focallengthpower: Single); stdcall;
begin
  minfocallength := DMScript.FProject.Camera.FMinFocalLength;
  maxfocallength := DMScript.FProject.Camera.FMaxFocalLength;
  focallengthpower := DMScript.FProject.Camera.FFocalLengthPower;
end;
{ @end $600DDC }

{ @routine $600E2C DScriptSetCameraSceneScale }
procedure DScriptSetCameraSceneScale(const scenescalex, scenescaley: Single); stdcall;
begin
  DMScript.FProject.Camera.SetSceneScaleX(scenescalex);
  DMScript.FProject.Camera.SetSceneScaleY(scenescaley);
end;
{ @end $600E2C }

{ @routine $600E60 DScriptGetCameraSceneScale }
procedure DScriptGetCameraSceneScale(var scenescalex: Single; var scenescaley: Single); stdcall;
begin
  scenescalex := DMScript.FProject.Camera.SceneScaleX;
  scenescaley := DMScript.FProject.Camera.SceneScaleY;
end;
{ @end $600E60 }

{ @routine $600E98 DScriptGetCameraFrustumQuadrangle }
procedure DScriptGetCameraFrustumQuadrangle(var x0: Single; var y0: Single; var z0: Single; var x1: Single; var y1: Single; var z1: Single; var x2: Single; var y2: Single; var z2: Single; var x3: Single; var y3: Single; var z3: Single); stdcall;
var
  Quad: TQuad;
begin
  Quad := DMScript.FProject.GetSpacePartition.FVisibleQuad;
  x0 := Quad[0][0];
  y0 := Quad[0][1];
  z0 := Quad[0][2];
  x1 := Quad[1][0];
  y1 := Quad[1][1];
  z1 := Quad[1][2];
  x2 := Quad[2][0];
  y2 := Quad[2][1];
  z2 := Quad[2][2];
  x3 := Quad[3][0];
  y3 := Quad[3][1];
  z3 := Quad[3][2];
end;
{ @end $600E98 }

{ @routine $600F28 DScriptGetCameraFieldOfViewByFocalLength }
function DScriptGetCameraFieldOfViewByFocalLength(const focallength: Single; const viewportdimension: Single): Single; stdcall;
begin
  if focallength = 0 then
    Result := 0
  else
    Result := OSWGeometry.RadToDeg(OSWGeometry.ArcTan2(viewportdimension * 0.5, focallength) * 2);
end;
{ @end $600F28 }

{ @routine $600F8C DScriptGetCameraFocalLengthByFieldOfView }
function DScriptGetCameraFocalLengthByFieldOfView(const fieldofview: Single; const viewportdimension: Single): Single; stdcall;
begin
  Result := viewportdimension / (OSWGeometry.Tan(OSWGeometry.DegToRad(fieldofview / 2)) * 2);
end;
{ @end $600F8C }

{ @routine $600FCC DScriptGetCameraHandle }
function DScriptGetCameraHandle: Integer; stdcall;
begin
  Result := CameraObjToScriptHandle(DMScript.FProject.Camera);
end;
{ @end $600FCC }

{ @routine $600FDC DScriptGetCameraTargetHandle }
function DScriptGetCameraTargetHandle: Integer; stdcall;
begin
  Result := CameraObjToScriptHandle(DMScript.FProject.Camera.TargetObject);
end;
{ @end $600FDC }

{ @routine $600FF0 DScriptGetCameraMouseDistanceSpeed }
function DScriptGetCameraMouseDistanceSpeed: Single; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FGameVars.MouseDistanceSpeed;
end;
{ @end $600FF0 }

{ @routine $60100C DScriptSetCameraMouseDistanceSpeed }
procedure DScriptSetCameraMouseDistanceSpeed(const val: Single); stdcall;
begin
  DMScript.FProject.FGameManager.SetGameVarsMouseDistanceSpeed(val);
end;
{ @end $60100C }

{ @routine $601028 DScriptGetCameraMouseRotateFactor }
function DScriptGetCameraMouseRotateFactor: Single; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FGameVars.MouseRotateFactor;
end;
{ @end $601028 }

{ @routine $601044 DScriptSetCameraMouseRotateFactor }
procedure DScriptSetCameraMouseRotateFactor(const val: Single); stdcall;
begin
  DMScript.FProject.FGameManager.SetGameVarsMouseRotateFactor(val);
end;
{ @end $601044 }

{ @routine $601060 DScriptSetCameraEventWheelDelta }
procedure DScriptSetCameraEventWheelDelta(const wheeldelta: Integer); stdcall;
begin
  if wheeldelta > 0 then
    DMScript.FProject.FGameManager.SetCameraDistance(DMScript.FProject.Camera.FElasticDistance -
      DMScript.FProject.FGameManager.FGameVars.MouseDistanceSpeed)
  else
    DMScript.FProject.FGameManager.SetCameraDistance(DMScript.FProject.Camera.FElasticDistance + DMScript.FProject.FGameManager.FGameVars.MouseDistanceSpeed);
end;
{ @end $601060 }

{ @routine $6010EC DScriptSetCameraEventDistance }
procedure DScriptSetCameraEventDistance(const dist: Single); stdcall;
begin
  DMScript.FProject.FGameManager.SetCameraDistance(dist);
end;
{ @end $6010EC }

// @unit-initialization $601138
// @unit-finalization $601108
initialization
finalization
end.
