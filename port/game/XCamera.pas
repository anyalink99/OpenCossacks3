unit XCamera;

{$I oc3.inc}

{ The game camera (TXCamera) and its preset list (TXCameraList) of the native unit XCamera, ported from the recovered
  routines of the unit (decomp/recovered: template bodies, camera frame/motion/preset layers, save layers) and, where
  a body is missing, from the disassembly of the game binary. Field order and types follow
  port/decl/XCamera.pas; offsets in braces are those of the 32-bit game.
  Routines without a recovered name are Sub_<VA>; virtual overrides are named after the inherited routine they call. }

interface

uses Classes, SysUtils, OSWScene, OSWMisc, OSWVectorTypes, OSWVectorLists, OSWSerializer, XGameObject;

type
  TXCameraRestrictInfo = record
    MinX, MaxX, MinZ, MaxZ: Single;
    MinTargetHeight, SphereHeight, Member1074: Single;
    SphereLength, Member1075: Single;
  end;

  TXCameraElasticInfo = record
    HeightVelocityFactor, MoveVelocity, RotationVelocity: Single;
    TargetOffset, CameraOffset: Single;
    IntervalTime: Integer;
    StepTimeMove, StepTimeMoveDirection: Single;
    StepTimeMoveAccel, StepTimeMoveDecel: Single;
    StepTimeRotation, StepTimeTargetRaycast: Single;
    StepTimeCameraRaycast, StepTimeCameraDistance: Single;
  end;

  TXCameraFreeRotationInfo = record
    MinHeightMinAngle, MinHeightMaxAngle: Single;
    MaxHeightMinAngle, MaxHeightMaxAngle: Single;
    AngleLerpPower, MinDistToTargetObject: Single;
    MaxDistToTargetObject, MaxHeightLerpFactor: Single;
  end;

  TCamString = string[20];

  { the camera mode bits at +$29C (the code tests bits 0..9) }
  TXCameraFlags = set of 0..15;

  PXCameraInfo = ^TXCameraInfo;
  TXCameraInfo = record
    Name: TCamString;
    TargetX: Single;
    TargetY: Single;
    TargetZ: Single;
    PosX: Single;
    PosY: Single;
    PosZ: Single;
    DirX: Single;
    DirY: Single;
    DirZ: Single;
    UpX: Single;
    UpY: Single;
    UpZ: Single;
    FocalLength: Single;
    DepthOfView: Single;
    Member1078: Single;        { MoveSpeedToMark }
    Member1140: Single;        { TurnSpeedToMark }
    RelativeMarkQuarter: Byte;
    MoveToMarkObject: Boolean;
    TurnToMarkObject: Boolean;
    Tracking: Boolean;
    Member0535: Single;        { TrackingDistance }
    TrackingOffsetX: Single;
    TrackingOffsetY: Single;
    TrackingOffsetZ: Single;
    Member0538: String;        { MarkCustomName }
    Member0537: String;        { MarkPlayerName }
    Member0536: Boolean;       { AutoRayCast }
  end;

  TXCameraList = class;

  TXCamera = class(TOSWCamera)
  public { t5c: read by XManager/XProject }
    FOwner: TList; { E8: the TXCameraList that created the camera }
    FName: TCamString; { EC }
    FField0502: Single; { 104 }
    FField0503: Single; { 108 }
    FField0497: Single; { 10C }
    FField0498: Single; { 110 }
    FField0506: Boolean; { 114 }
    FField0242: Boolean; { 115 }
    FMoveTime: Single; { 118 }
    FField0496: Single; { 11C }
    FField0302: Boolean; { 120 }
    FMoveDirection: TAffineVector; { 124 }
    FField0960: Single; { 130 }
    FField0149: TAffineVector; { 134 }
    FField0845: TAffineVector; { 140 }
    FField0151: TAffineVector; { 14C }
    FField0848: TAffineVector; { 158 }
    FField0957: Boolean; { 164 }
    FField1001: TVector; { 168 }
    FField1005: TVector; { 178 }
    FField1004: TVector; { 188 }
    FField1003: TVector; { 198 }
    FField0384: TAffineVector; { 1A8 }
    FField0383: TAffineVector; { 1B4 }
    FField0501: Single; { 1C0 }
    FField0712: Single; { 1C4 }
    FRelativeMarkQuarter: Byte; { 1C8 }
    FMoveToMarkObject: Boolean; { 1C9 }
    FTurnToMarkObject: Boolean; { 1CA }
    FTracking: Boolean; { 1CB }
    FField0294: Single; { 1CC }
    FField0299: TAffineVector; { 1D0 }
    FField0297: TObject; { 1DC }
    FField0295: Boolean; { 1E0 }
    FField0298: String; { 1E4 }
    FField0296: String; { 1E8 }
    FField0609: Boolean; { 1EC }
    FRestrictInfo: TXCameraRestrictInfo; { 1F0 }
    FElasticInfo: TXCameraElasticInfo; { 214 }
    FFreeRotationInfo: TXCameraFreeRotationInfo; { 24C }
    FField0100: Boolean; { 26C }
    FField0958: TAffineVector; { 270 }
    FField0228: TAffineVector; { 27C }
    FField0195: Single; { 288 }
    FField0508: Single; { 28C }
    FField0507: Single; { 290 }
    FElasticDistance: Single; { 294 }
    FHeightTarget: Single; { 298 }
    FField0244: TXCameraFlags; { 29C }
    FElasticRotateFactor: Single; { 2A0 }
    FElasticVRotateFactor: Single; { 2A4 }
    FElasticMoveFactor: Single; { 2A8 }
    FField0243: array[0..7] of Double; { 2B0 }
    FElasticTargetObject: TXGameObject; { 2F0 }
    FField0300: TAffineVector; { 2F4 }
    FCameraPosition: TAffineVector; { 300 }
    FTargetPosition: TAffineVector; { 30C }
    FField0525: Integer; { 318 }
    FBounded: Boolean; { 31C }
    FField0230: Boolean; { 31D }
    FProgressEnabled: Boolean; { 31E }
    FField0322: Boolean; { 31F }
    FField1028: Single; { 320 }
    FPitchAngle: Single; { 324 }
    FField0602: Single; { 328 }
    FField0601: Single; { 32C }
    FField0139: TObject; { 330 }
    FBoundary: TAffineVectorList; { 334 }
    FDistToGroups: Single; { 338 }
    FField0140: Single; { 33C }
    FField0141: Single; { 340 }
    FField0138: Single; { 344 }
    FField0142: Single; { 348 }
    FDynamicFocalLength: Boolean; { 34C }
    FMinFocalLength: Single; { 350 }
    FMaxFocalLength: Single; { 354 }
    FField0796: Single; { 358 }
    FField0247: Single; { 35C }
    FFocalLengthPower: Single; { 360 }
    FDynamicDOF: Boolean; { 364 }
    FPowerDOF: Single; { 368 }
    FField0423: Single; { 36C }
    FMinLengthDOF: Single; { 370 }
    FMaxLengthDOF: Single; { 374 }
    FField0797: Single; { 378 }
    FField0248: Single; { 37C }
    FField0524: Single; { 380 }
    FMinNearDOF: Single; { 384 }
    FMaxNearDOF: Single; { 388 }
    FField0798: Single; { 38C }
    FField0249: Single; { 390 }
    FField0279: Single; { 394 }
    FMinFarDOF: Single; { 398 }
    FMaxFarDOF: Single; { 39C }
    FField0795: Single; { 3A0 }
    FField0246: Single; { 3A4 }
    FField0847: Single; { 3A8 }
    FMaxTargetHeight: Single; { 3AC }
    FField0782: Single; { 3B0 }
    FField0223: Single; { 3B4 }
    FFogDistance: Single; { 3B8 }
    FField0241: Boolean; { 3BC }
    FDynFogStart: Single; { 3C0 }
    FDynFogEnd: Single; { 3C4 }
    FDynFogDensity: Single; { 3C8 }
    FDynFogPower: Single; { 3CC }
    FDynFogOffset: Single; { 3D0 }
    function CameraList: TXCameraList;
  public
    property DynFogDepth: Boolean read FField0241;                { 3BC, parser key DynFogDepth }
    property DynFogStart: Single read FDynFogStart;
    property DynFogEnd: Single read FDynFogEnd;
    property DynFogDensity: Single read FDynFogDensity;
    { s7: fields read/written by the script API (XDScriptCamera) }
    property ScriptProgressEnabled: Boolean read FProgressEnabled write FProgressEnabled;
    property ScriptMoveDirection: TAffineVector read FMoveDirection write FMoveDirection;
    property ScriptField0302: Boolean read FField0302 write FField0302;
    property ScriptField0497: Single read FField0497 write FField0497;
    property ScriptField0498: Single read FField0498 write FField0498;
    property ScriptField0506: Boolean read FField0506;
    property ScriptField0496: Single read FField0496 write FField0496;
    property ScriptField0384: TAffineVector read FField0384;
    property ScriptField0383: TAffineVector read FField0383;
    property ScriptElasticDistance: Single read FElasticDistance;
    property ScriptElasticRotateFactor: Single read FElasticRotateFactor write FElasticRotateFactor;
    property ScriptElasticVRotateFactor: Single read FElasticVRotateFactor write FElasticVRotateFactor;
    property ScriptElasticMoveFactor: Single read FElasticMoveFactor write FElasticMoveFactor;
    property ScriptElasticTargetObject: TXGameObject read FElasticTargetObject;
    property ScriptField0501: Single read FField0501 write FField0501;
    property ScriptField0712: Single read FField0712 write FField0712;
    property ScriptRelativeMarkQuarter: Byte read FRelativeMarkQuarter;
    property ScriptMoveToMarkObject: Boolean read FMoveToMarkObject;
    property ScriptTurnToMarkObject: Boolean read FTurnToMarkObject;
    property ScriptTracking: Boolean read FTracking;
    property ScriptField0295: Boolean read FField0295 write FField0295;
    property ScriptField0848: TAffineVector read FField0848 write FField0848;
    property ScriptField0151: TAffineVector read FField0151 write FField0151;
    property ScriptRestrictInfo: TXCameraRestrictInfo read FRestrictInfo;
    property ScriptFreeRotationInfo: TXCameraFreeRotationInfo read FFreeRotationInfo write FFreeRotationInfo;
    property ScriptField0957: Boolean read FField0957;
    property ScriptBounded: Boolean read FBounded;
    property ScriptHeightTarget: Single read FHeightTarget;
    property ScriptField0322: Boolean read FField0322;
    property ScriptDynamicFocalLength: Boolean read FDynamicFocalLength write FDynamicFocalLength;
    property ScriptDynamicDOF: Boolean read FDynamicDOF write FDynamicDOF;
    property ScriptDynFogDepth: Boolean read FField0241 write FField0241;
    property ScriptDynFogStart: Single read FDynFogStart write FDynFogStart;
    property ScriptDynFogEnd: Single read FDynFogEnd write FDynFogEnd;
    property ScriptDynFogDensity: Single read FDynFogDensity write FDynFogDensity;
    property ScriptDynFogPower: Single read FDynFogPower write FDynFogPower;
    property ScriptDynFogOffset: Single read FDynFogOffset write FDynFogOffset;
    property ScriptMinFocalLength: Single read FMinFocalLength write FMinFocalLength;
    property ScriptMaxFocalLength: Single read FMaxFocalLength write FMaxFocalLength;
    property ScriptFocalLengthPower: Single read FFocalLengthPower write FFocalLengthPower;
    constructor Create(AOwner: TComponent); override;                    { 7A5244 }
    destructor Destroy; override;                                         { 7A5884 }
    { virtual slot 12 (DoProgress, OSWScene name Sub_00890850; inherited 0x4CBB04): one camera step }
    procedure Sub_00890850(const progressTime: TProgressTimes); override; { 7A6430 }
    { virtual slot 41 (inherited 0x4CB948): transformation changed }
    procedure Sub_004CB948(Sender: TOSWCoordinates); override;                                     { 7AB558 }
    procedure Sub_007A5728;                                  { reset to the default view }
    procedure Sub_007A58B4;                                  { reset the motion state }
    procedure Sub_007A5AB0;                                  { keep the camera above the ground }
    procedure Sub_007A5B38;
    procedure Sub_007A5C08(Value: Single);                   { target X }
    procedure Sub_007A5C30(Value: Single);                   { target Z }
    procedure Sub_007A5C58(Value: Single);
    procedure Sub_007A5C98(Value: Single);
    function Sub_007A5CDC: Single;
    function Sub_007A5CF4: Single;
    procedure Sub_007A5D0C(Value: Single);                   { target Y }
    function Sub_007A5D2C: Single;
    procedure Sub_007A5D44(Value: Boolean);                  { start/stop the camera movement }
    procedure Sub_007A60B8(Value: Boolean);                  { start/stop the other (bounded) movement }
    function Sub_007A6240: Integer;                          { map width }
    function Sub_007A6258: Integer;                          { map height }
    procedure Sub_007A6270(Relative, Target: Boolean);       { clamp heights }
    procedure Sub_007A66D0(var DeltaTime: Double);           { movement step }
    procedure Sub_007A68DC(const progressTime: TProgressTimes); { mark/track modes }
    procedure Sub_007A6E28(DeltaTime: Double);               { follow the marked object }
    procedure Sub_007A7048(Moving: Boolean; DeltaTime: Double); { free camera }
    procedure Sub_007A79B8(const progressTime: TProgressTimes); { other movement step }
    procedure Sub_007A8124(DeltaTime: Double);               { elastic target follow }
    procedure Sub_007A8388(Moving: Boolean; DeltaTime: Double); { elastic camera }
    procedure Sub_007A8C0C(Value: Byte);                     { RelativeMarkQuarter }
    procedure Sub_007A8C14(Value: Boolean);                  { MoveToMarkObject }
    procedure Sub_007A8C3C(Value: Boolean);
    procedure Sub_007A8D6C(Value: Boolean);                  { TurnToMarkObject }
    procedure Sub_007A8D94(Value: Boolean);                  { Tracking }
    procedure Sub_007A8DBC(Value: Single);                   { TrackingDistance }
    procedure Sub_007A8DCC(const Value: TAffineVector);      { TrackingOffset }
    procedure Sub_007A8DE8(Value: TObject);                  { tracked object }
    function Sub_007A8E94: TObject;                          { tracked object (resolved by names) }
    procedure Sub_007A8EDC(const PlayerName, ObjectName: String);
    procedure Sub_007A8FDC;
    procedure Sub_007A9228(Dt: Single);
    procedure Sub_007A93EC(Value: Boolean);                  { Bounded }
    function Sub_007A9400(Value: PXCameraInfo): Boolean;     { apply a camera view }
    function Sub_007A95E8(Dest: PXCameraInfo): Boolean;      { capture the camera view }
    procedure Sub_007A9710(Stream: TStream);                 { load from a stream }
    procedure Sub_007A9B4C(Stream: TStream);                 { save to a stream }
    procedure Sub_007AB56C(Value: Single);                   { elastic height }
    procedure Sub_007AB648(const Value: TXCameraRestrictInfo);
    procedure Sub_007AB6BC;                                  { reset the free camera }
    procedure Sub_007AB6F0;                                  { reset the elastic camera }
    procedure Sub_007AB704(Values: TOSWParserStruct);        { load the configuration }
    procedure Sub_007AC124(Value: Boolean);
    function Sub_007AC19C(X, Z: Single): Single;             { relative camera height }
    procedure Sub_007AC1F4(Value: Boolean);                  { FreeRotationMode }
    function Sub_007AC3A4: Single;
    procedure Sub_007AC46C;                                  { clamp the elastic pitch }
    function Sub_007AC51C(const V: TAffineVector): Single;   { relative elastic height }
    procedure Sub_007AC598(A, B: Single);
    procedure Sub_007AC700;                                  { rebuild the bounds }
    procedure Sub_007ACAF4;                                  { widen the bounds }
    function Sub_007AD3B8: TAffineVector;                    { bounded target }
    procedure Sub_007AD5D8(const Start: TAffineVector; var Dest: TAffineVector); { bound a destination }
    procedure Sub_007AD7E0;
    procedure Sub_007AD800(const Start, Dest: TAffineVector);
    procedure Sub_007AD9B4;                                  { focal length and DOF factors }
    procedure Sub_007ADC74(const TargetStart, TargetDest, RelativeStart, RelativeDest: TAffineVector);
    procedure Sub_007AE178;
    procedure Sub_007AE2A4(var Target, Relative: TAffineVector);
    procedure Sub_007AE320(B1: Boolean; A: PSingle; var C, D: Single);
    procedure Sub_007AE994(Value: Boolean);                  { ElasticCameraRaycastMode }
    procedure Sub_007AE9D0(Value: Boolean);                  { ElasticTargetRaycastMode }
    procedure Sub_007AEA0C(const FileName: String);          { load the configuration file }
    procedure Sub_007AEA4C(Value: Boolean);
    procedure Sub_007AEA88(Value: Boolean);
    procedure Sub_007AEAC4(const Value: TAffineVector);
    function Sub_007AEB38: Single;
    procedure Sub_007AEB98(Value: PXCameraInfo);             { normalise a preset (elastic) }
    procedure Sub_007AEDFC(Value: PXCameraInfo);             { normalise a preset (free) }
    procedure Sub_007AEF44(Value: TXGameObject);             { elastic target object }
    function Sub_007AF0DC: Single;
    function Sub_007AF120: Single;
    procedure Sub_007AF154(A: Single);
    procedure Sub_007AF1E8(S: Single);
    function Sub_007AF3B0(var Height: Single; var Hit: TVector; X, Z: Single): Boolean; { ground probe }
    function Sub_007AF50C(X, Z: Single): Single;             { terrain height }
  end;

  { Wave 3 Batch 4 (Niotid): detached TypeInfo unit XCamera (0x7A50A4); $M- class with InitTable (two TXCameraInfo records). }
  TXCameraList = class(TList)
  public { t5c: read by XProject }
    FSceneObject: TOSWBaseSceneObject; { 10 }
    FCurrentState: TXCameraInfo; { 14 }
    FPreviousState: TXCameraInfo; { 8C }
    FMapW: Integer; { 104 }
    FMapH: Integer; { 108 }
    FProject: TObject; { 10C }
    FSmoothingChange: Boolean; { 110 }
    FSmoothingTime: Single; { 114 }
    FDistToGroups: Single; { 118 }
    FMainCamera: TXCamera; { 11C TXCamera }
  public
    constructor Create(AOwner: TOSWBaseSceneObject);          { 7A9E14 }
    destructor Destroy; override;                             { 7A9FDC }
    function Sub_007A9ED8(Value: PXCameraInfo): Boolean;      { initialise a preset }
    procedure Sub_007A9F88;                                   { reset }
    procedure Sub_007AA008;                                   { clear the presets }
    function Sub_007AA044(const SearchName: ShortString): Integer;  { index of a preset }
    function Sub_007AA0EC(const Name: ShortString): Integer;  { add a preset }
    function Sub_007AA13C(Index: Integer): Boolean;           { delete a preset }
    function Sub_007AA178(const Name: ShortString): Boolean;  { delete a preset by name }
    function Sub_007AA198(const Name: ShortString): PXCameraInfo;
    function Sub_007AA1B8(Index: Integer): PXCameraInfo;
    function Sub_007AA1CC(Source, Dest: PXCameraInfo): Boolean; { assign a preset (keeps the name) }
    function Sub_007AA210(const Name: ShortString): Boolean;  { apply a preset by name }
    function Sub_007AA23C(Value: PXCameraInfo): Boolean;      { apply a preset }
    procedure Sub_007AA644(Stream: TStream);                  { save to a stream }
    procedure Sub_007AA8AC(Stream: TStream; ClearExisting: Boolean); { load from a stream }
    procedure Sub_007AA988(const FileName: String);           { save to a file }
    procedure Sub_007AA9D0(const FileName: String; Reset: Boolean); { load from a file }
    procedure Sub_007AAF10(Node: TOSWParserStruct; Reset: Boolean);
    procedure Sub_007AB48C(Node: TOSWParserStruct);
    property SceneObject: TOSWBaseSceneObject read FSceneObject;
    property MainCamera: TXCamera read FMainCamera;
    property Project: TObject read FProject write FProject;
    { s7: fields read/written by the script API (XDScriptCamera) }
    property ScriptSmoothingChange: Boolean read FSmoothingChange write FSmoothingChange;
    property ScriptSmoothingTime: Single read FSmoothingTime write FSmoothingTime;
    property ScriptDistToGroups: Single read FDistToGroups write FDistToGroups;
  end;

function Sub_007A7864(A, B: Single): Single;

type
  { the eight corner points of the render view used by the fog distance (0x7AE320) }
  TXRenderFrustumCorners = record
    V64, V70, V7C, V88, V94, VA0, VAC, VB8: TAffineVector;
  end;

{ the corners of the shadow map's view frustum of a render tree (exported for the unit tests) }
function Sub_FrustumCorners(RenderTree: TObject): TXRenderFrustumCorners;

implementation

uses D7Math, Math, OSWGeometry, XMath, OSWPersistentClasses, OSWApplicationFileIO, ValueReader, XProject, XPlayer, XGroup,
  XTerrain, XTerrainData, XCliff, XSpacePartition, XLODProxyActor, XDateTimeManager, XProperty, XRenderer,
  XShadowMap, XViewFrustum;

const
  { DATA 0x8FA5A4: the down direction of the ground probe }
  DownVector: TVector = (0, -1, 0, 0);

{ the corners of the shadow map's view frustum: render tree +C4 (TXShadowMap) +174 (TXViewFrustum) +64 }
function Sub_FrustumCorners(RenderTree: TObject): TXRenderFrustumCorners;
var
  F: TXViewFrustum;
begin
  F := TXRenderTree(RenderTree).FShadowMap.FFrustum;
  Result.V64 := F.FCorners[0];
  Result.V70 := F.FCorners[1];
  Result.V7C := F.FCorners[2];
  Result.V88 := F.FCorners[3];
  Result.V94 := F.FCorners[4];
  Result.VA0 := F.FCorners[5];
  Result.VAC := F.FCorners[6];
  Result.VB8 := F.FCorners[7];
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXCamera }

function TXCamera.CameraList: TXCameraList;
begin
  Result := TXCameraList(FOwner);
end;

{ PORT: the elastic target (0x7AEF44, a game object the camera follows) is read at every frame (0x7A6E28: its
  state, its object data, its position); the game does not forget it when the object is destroyed, so it was read
  from freed memory (the original's heap kept the old contents). Every destroyed scene object is forgotten by every
  camera (OSWScene.PortAddSceneObjectDestroyedHook). }
var
  PortCameras: TList = nil;

procedure PortCameraForget(Obj: TObject);
var
  I: Integer;
begin
  if PortCameras <> nil then
    for I := 0 to PortCameras.Count - 1 do
      if Pointer(TXCamera(PortCameras[I]).FElasticTargetObject) = Pointer(Obj) then
        TXCamera(PortCameras[I]).FElasticTargetObject := nil;
end;

constructor TXCamera.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if PortCameras = nil then
  begin
    PortCameras := TList.Create;
    PortAddSceneObjectDestroyedHook(PortCameraForget);
  end;
  PortCameras.Add(Self);
  FOwner := nil; FField0100 := False;
  FField0243[0] := 0; FField0243[1] := 0; FField0243[2] := 0; FField0243[3] := 0;
  FField0243[4] := 0; FField0243[5] := 0; FField0243[6] := 0; FField0243[7] := 0;
  FRestrictInfo.MinX := -(Sub_007A6240 / 2 - 0);
  FRestrictInfo.MaxX := Sub_007A6240 / 2 - 0;
  FRestrictInfo.MinZ := -(Sub_007A6258 / 2 - 0);
  FRestrictInfo.MaxZ := Sub_007A6258 / 2 - 0;
  FRestrictInfo.MinTargetHeight := 0.1; FRestrictInfo.SphereHeight := 10; FRestrictInfo.SphereLength := 10;
  FRestrictInfo.Member1074 := 0.5; FRestrictInfo.Member1075 := 1;
  FField0958 := XVector; FField0228 := XVector; FField0300 := XYZVector;
  FElasticInfo.MoveVelocity := 8; FElasticInfo.HeightVelocityFactor := 0.1; FElasticInfo.RotationVelocity := 0.2;
  FElasticInfo.TargetOffset := -0.2; FElasticInfo.CameraOffset := 2; FElasticInfo.IntervalTime := 500;
  FElasticInfo.StepTimeMove := 0.05; FElasticInfo.StepTimeMoveDirection := 0.05;
  FElasticInfo.StepTimeMoveAccel := 0.05; FElasticInfo.StepTimeMoveDecel := 0.05;
  FElasticInfo.StepTimeRotation := 0.05; FElasticInfo.StepTimeTargetRaycast := 0.05;
  FElasticInfo.StepTimeCameraRaycast := 0.05; FElasticInfo.StepTimeCameraDistance := 0.05;
  FField0322 := False;
  FFreeRotationInfo.MinHeightMinAngle := -20; FFreeRotationInfo.MinHeightMaxAngle := 80;
  FFreeRotationInfo.MaxHeightMinAngle := -60; FFreeRotationInfo.MaxHeightMaxAngle := 40;
  FFreeRotationInfo.AngleLerpPower := 0.3; FFreeRotationInfo.MinDistToTargetObject := 4;
  FFreeRotationInfo.MaxDistToTargetObject := 15; FFreeRotationInfo.MaxHeightLerpFactor := 0.1;
  FField0244 := [5, 6, 7];
  FElasticRotateFactor := 0; FElasticVRotateFactor := 0; FElasticMoveFactor := 0;
  FField0525 := -1; FBounded := True; FField0230 := False; FField1028 := 0; FPitchAngle := 0;
  FField0602 := FFreeRotationInfo.MinHeightMinAngle; FField0601 := FFreeRotationInfo.MinHeightMaxAngle;
  FField0139 := nil;
  FBoundary := TAffineVectorList.Create;
  FBoundary.ClearReleasesMemory := False; { TBaseList +$19 }
  FDistToGroups := 35; FField0140 := 2500; FField0141 := 0; FField0138 := 0.0001; FField0142 := 3;
  FDynamicFocalLength := False;
  FMinFocalLength := 45; FMaxFocalLength := 50; FField0796 := FMinFocalLength; FField0247 := FMaxFocalLength;
  FFocalLengthPower := 0.5; FDynamicDOF := False;
  FPowerDOF := 0.5; FMinLengthDOF := 128; FMaxLengthDOF := 128; FField0423 := FMaxLengthDOF;
  FField0797 := FMinLengthDOF; FField0248 := FMaxLengthDOF;
  FField0524 := 256; FMinNearDOF := FField0524; FMaxNearDOF := FField0524; FField0798 := FMinNearDOF;
  FField0249 := FMaxNearDOF;
  FField0279 := 256; FMinFarDOF := FField0279; FMaxFarDOF := FField0279; FField0795 := FMinFarDOF;
  FField0246 := FMaxFarDOF;
  FField0847 := -1; FMaxTargetHeight := FRestrictInfo.SphereLength; FField0782 := FRestrictInfo.SphereLength;
  FField0223 := 0; FFogDistance := 0; FField0241 := False;
  FDynFogStart := 1; FDynFogEnd := 1; FDynFogDensity := 1; FDynFogPower := 0.5; FDynFogOffset := 0;
  Sub_007A5728;
end;

procedure TXCamera.Sub_007A5728;
var P: TOSWBaseSceneObject;
begin
  Direction.Sub_00890910(Sub_004A2224(0, 0, -1));
  Up.Sub_00890910(Sub_004A2224(0, 1, 0));
  CameraStyle := TOSWCameraStyle(0);
  SceneScaleX := 2;
  SceneScaleY := 2;
  Position.Sub_00890CD0(Sub_004A2224(0, 12, 6));
  FCameraPosition := Sub_004A2144(0, 12, 6);
  FocalLength := 50;
  DepthOfView := 50;
  FField0501 := 1;
  FField0712 := 1;
  P := TargetObject;
  if P <> nil then
  begin
    P.Position.Sub_00890CD0(Sub_004A2224(0, 0, 0));
    FTargetPosition := Sub_004A2144(0, 0, 0);
  end;
  FField0609 := True;
  Sub_007A58B4;
  Sub_007A8DE8(nil);
  Sub_007A8C0C(0);
  FProgressEnabled := True;
end;

destructor TXCamera.Destroy;
begin
  if PortCameras <> nil then
    PortCameras.Remove(Self);
  FBoundary.Free;
  inherited Destroy;
end;

procedure TXCamera.Sub_007A58B4;
begin
  FElasticTargetObject := nil;
  FField0502 := 0;
  FField0503 := 0;
  FField0497 := 0;
  FField0498 := 0;
  FField0506 := False;
  FField0957 := False;
  FField0242 := True;
  FMoveTime := 0;
  FField0496 := 1;
  FField0501 := 1;
  FField0712 := 0.1;
  FRelativeMarkQuarter := 0;
  FMoveToMarkObject := False;
  FTurnToMarkObject := False;
  FTracking := False;
  FField0294 := 1;
  FField0298 := '';
  FField0296 := '';
  FField0295 := False;
  FField0297 := nil;
  FMoveDirection := XVector;
  Sub_007A8DCC(YVector);
  FField0151 := Position.Sub_00890D28;
  if TargetObject <> nil then
    FField0848 := TargetObject.Position.Sub_00890D28
  else
    FField0848 := NullVector;
  FRestrictInfo.MinX := -(Sub_007A6240 / 2 - 0.0);
  FRestrictInfo.MaxX := Sub_007A6240 / 2 - 0.0;
  FRestrictInfo.MinZ := -(Sub_007A6258 / 2 - 0.0);
  FRestrictInfo.MaxZ := Sub_007A6258 / 2 - 0.0;
  Sub_007AB6BC;
end;

procedure TXCamera.Sub_007A5AB0;
var S: Single; R: TVector;
begin
  S := Sub_007AF50C(TargetObject.Position.X + Position.X, TargetObject.Position.Z + Position.Z);
  if Sub_004CA428[1] < S + 1 then
  begin
    R := Sub_004CA428;
    R[1] := S + 1;
    Sub_004CA444(R);
  end;
end;

procedure TXCamera.Sub_007A5B38;
var V: Single; R2: TVector;
begin
  if not FMoveToMarkObject and not FTurnToMarkObject and not FTracking and not FField0506 then
  begin
    V := Sub_007AF50C(TargetObject.Position.X + Position.X, TargetObject.Position.Z + Position.Z);
    TargetObject.Position.Y := V;
    if Sub_004CA428[1] < V + 1 then
    begin
      R2 := Sub_004CA428;
      R2[1] := V + 1;
      Sub_004CA444(R2);
    end;
  end;
end;

procedure TXCamera.Sub_007A5C08(Value: Single);
begin
  TargetObject.Position.X := Value;
  Sub_007A5B38;
end;

procedure TXCamera.Sub_007A5C30(Value: Single);
begin
  TargetObject.Position.Z := Value;
  Sub_007A5B38;
end;

procedure TXCamera.Sub_007A5C58(Value: Single);
begin
  if FMoveToMarkObject then Exit;
  if FTurnToMarkObject then Exit;
  if FTracking then Exit;
  if FField0506 then Exit;
  TargetObject.Position.X := Value;
end;

procedure TXCamera.Sub_007A5C98(Value: Single);
begin
  if FMoveToMarkObject then Exit;
  if FTurnToMarkObject then Exit;
  if FTracking then Exit;
  if FField0506 then Exit;
  TargetObject.Position.Z := Value;
end;

function TXCamera.Sub_007A5CDC: Single;
begin
  Result := TargetObject.Position.X;
end;

function TXCamera.Sub_007A5CF4: Single;
begin
  Result := TargetObject.Position.Z;
end;

procedure TXCamera.Sub_007A5D0C(Value: Single);
begin
  TargetObject.Position.Y := Value;
end;

function TXCamera.Sub_007A5D2C: Single;
begin
  Result := TargetObject.Position.Y;
end;

procedure TXCamera.Sub_007A5D44(Value: Boolean);
var Height: Single; NearlySameTarget: Boolean; Temp: TAffineVector;
begin
  if Value then
  begin
    FField0506 := False;
    Sub_007A8C14(False); Sub_007A8D6C(False); Sub_007A8D94(False);
    NearlySameTarget := Sub_004A3910(FField0845, FField0848) < 0.000001;
    FField0960 := 0;
    FField0149 := Position.Sub_00890D28;
    FField0845 := TargetObject.Position.Sub_00890D28;
    Sub_007ADC74(FField0845, FField0848, FField0149, FField0151);
    if not NearlySameTarget then
    begin
      FField0796 := FocalLength; FField0797 := FField0423;
      FField0798 := FField0524; FField0795 := FField0279;
    end;
    if FField0322 then
    begin
      Sub_007AE2A4(FField0845, FField0149);
      Sub_007AE2A4(FField0848, FField0151);
    end;
    if FBounded then
    begin
      Temp := FField0848;
      Sub_007AD5D8(FField0845, Temp);
      if Sub_005103E0(FField0848, Temp) > 0.000001 then
      begin
        Height := Sub_007AF50C(Temp[0], Temp[2]);
        Temp[1] := Height + FHeightTarget;
        FField0848 := Temp;
        if not FField0100 then
        begin
          if FField0322 then
          begin
            Temp := FField0151; Sub_004A328C(Temp); Sub_004A35D4(Temp, 0.1);
            FField0151 := Temp;
          end
          else
          begin
            Height := Sub_007AF50C(FField0848[0] + FField0151[0], FField0848[2] + FField0151[2]);
            FField0151[1] := Height + 2;
          end;
        end
        else if not FField0322 then
          FField0151[1] := Sub_007AC19C(FField0151[0], FField0151[2]);
      end;
    end;
  end
  else if FField0322 then
  begin
    Height := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]);
    FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
    FField0782 := FMaxTargetHeight;
    if FTargetPosition[1] > FMaxTargetHeight then FField0782 := FTargetPosition[1]
    else FField0782 := FMaxTargetHeight;
    FField0244 := FField0244 - [4];
    FElasticDistance := FTargetPosition[1] - Height;
  end;
  FField0957 := Value;
end;

procedure TXCamera.Sub_007A60B8(Value: Boolean);
var Height: Single; TS, TD: TAffineVector;
begin
  if Value then
  begin
    FField0957 := False; Sub_007A8C14(False); Sub_007A8D6C(False); Sub_007A8D94(False);
    TS := Sub_004A2144(FField0502, FTargetPosition[1], FField0503);
    TD := Sub_004A2144(FField0497, FTargetPosition[1], FField0498);
    Sub_007ADC74(TS, TD, FCameraPosition, FCameraPosition);
  end
  else if FField0322 then
  begin
    Height := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]);
    FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
    if FMaxTargetHeight > FTargetPosition[1] then
    begin
      FField0782 := FMaxTargetHeight; Sub_007AB56C(FTargetPosition[1] - Height);
      FField1028 := (FElasticDistance - FRestrictInfo.Member1075) /
        (FRestrictInfo.SphereLength - FRestrictInfo.Member1075);
    end
    else
    begin
      FField0782 := FTargetPosition[1]; Sub_007AB56C(FRestrictInfo.SphereLength); FField1028 := 1;
    end;
  end;
  FField0506 := Value; FMoveTime := 0;
  FField0502 := TargetObject.Position.X;
  FField0503 := TargetObject.Position.Z;
  FField0244 := FField0244 - [0, 1, 2];
end;

function TXCamera.Sub_007A6240: Integer;
begin
  if FOwner <> nil then Result := CameraList.FMapW else Result := 1;
end;

function TXCamera.Sub_007A6258: Integer;
begin
  if FOwner <> nil then Result := CameraList.FMapH else Result := 1;
end;

procedure TXCamera.Sub_007A6270(Relative, Target: Boolean);
var TH, RH, Offset: Single; Temp, TP, P: TAffineVector;
begin
  if FOwner <> nil then
  begin
    if TXProject(CameraList.FProject).GetTerrain <> nil then
    begin
      TP := TargetObject.Position.Sub_00890D28;
      P := Position.Sub_00890D28;
      TH := Sub_007AF50C(TP[0], TP[2]);
      RH := Sub_007AF50C(TP[0] + P[0], TP[2] + P[2]);
    end
    else begin TH := 0; RH := 0; end;
  end
  else begin TH := 0; RH := 0; end;
  if Target then
  begin
    if not FField0322 then Offset := FHeightTarget else Offset := FRestrictInfo.Member1075;
    if FTargetPosition[1] < TH + Offset + 0.000001 then
    begin
      Temp := FTargetPosition; Temp[1] := TH + Offset; FTargetPosition := Temp;
    end;
  end;
  if Relative then
  begin
    if RH + FRestrictInfo.Member1074 > FCameraPosition[1] + FTargetPosition[1] then
      FCameraPosition[1] := RH + FRestrictInfo.Member1074 - FTargetPosition[1];
  end;
end;

procedure TXCamera.Sub_00890850(const progressTime: TProgressTimes);
var Times: TProgressTimes;
begin
  inherited Sub_00890850(progressTime);
  Times := progressTime;
  if FProgressEnabled then
  begin
    FCameraPosition := Position.Sub_00890D28;
    FTargetPosition := TargetObject.Position.Sub_00890D28;
    if FBounded then
    begin
      FField0141 := TXDateTimeManager(TXProject(GlobalProject).GetDateTimeManager).GetCurrentIntervalFactor *
        (Times.deltaTime * 1000) / FField0140 + FField0141;
      if FField0141 > 1 then
      begin
        Sub_007AC700; Sub_007ACAF4; FField0141 := Sub_004A69FC(FField0141);
      end;
    end;
    if FField0506 then
    begin
      FField0609 := True; Sub_007A79B8(Times);
      if FField0322 then Sub_007A8388(True, Times.deltaTime) else Sub_007A7048(True, Times.deltaTime);
    end
    else if FField0957 then
    begin
      FField0609 := True; Sub_007A66D0(Times.deltaTime);
    end
    else if FMoveToMarkObject or FTurnToMarkObject or FTracking then
    begin
      FField0609 := True; Sub_007A68DC(Times);
    end
    else if FField0100 and FField0322 then
    begin
      if FField0609 then Sub_007AB6F0;
      Sub_007A8388(False, Times.deltaTime);
    end
    else if FField0100 then
    begin
      if FField0609 then Sub_007AB6BC;
      Sub_007A7048(False, Times.deltaTime);
    end
    else if FElasticTargetObject <> nil then
    begin
      Sub_007A6E28(Times.deltaTime); Sub_007A7048(True, Times.deltaTime);
    end
    else Exit;
    if not FField0230 then
    begin
      if FField0957 then
      begin
        if FField0322 then Sub_007A6270(False, 5 in FField0244)
        else Sub_007A6270(6 in FField0244, False);
      end
      else if FField0506 then Sub_007A6270(True, True);
    end;
    if FDynamicFocalLength or FDynamicDOF or FField0957 or FField0506 then Sub_007AD9B4;
    Position.Sub_00890D00(FCameraPosition);
    TargetObject.Position.Sub_00890D00(FTargetPosition);
  end;
end;

procedure TXCamera.Sub_007A66D0(var DeltaTime: Double);
var T: Single;
begin
  if FField0957 then
  begin
    FField0960 := FField0960 + DeltaTime;
    if FField0960 > CameraList.FSmoothingTime / 1000 then
    begin
      FField0960 := CameraList.FSmoothingTime / 1000; Sub_007A5D44(False);
    end;
    T := -Cos(FField0960 / (CameraList.FSmoothingTime / 1000) * Pi) / 2 + 0.5;
    FCameraPosition := Sub_004A2C00(FField0149, FField0151, T);
    if FBounded then Sub_007AD5D8(FField0845, FField0848);
    T := -Cos(FField0960 / (CameraList.FSmoothingTime / 1000) * Pi) / 2 + 0.5;
    FTargetPosition := Sub_004A2C00(FField0845, FField0848, T);
    if Sub_0050FD08(FCameraPosition, FField0151, 0.0033) and
       Sub_0050FD08(FTargetPosition, FField0848, 0.0033) and
       (Abs(FocalLength - FField0247) < 0.0033) then
    begin
      FField0960 := CameraList.FSmoothingTime / 1000; Sub_007A5D44(False);
    end;
    if FField0322 then FField1028 := Sub_007AC51C(FTargetPosition);
  end;
end;

procedure TXCamera.Sub_007A68DC(const progressTime: TProgressTimes);
var BeforeAngle, AfterAngle, Angle: Single;
  Pos, Dir, NextTarget, NextRelative, DestRelative, Rel, Dest: TAffineVector; Saved: TVector;
  Tracked: TObject;
begin
  FillChar(Pos, SizeOf(Pos), 0); FillChar(Dir, SizeOf(Dir), 0); FillChar(Saved, SizeOf(Saved), 0);
  Tracked := Sub_007A8E94;
  if Tracked <> nil then
  begin
    if Tracked is TXGameObject then
    begin
      Pos := TXGameObject(Tracked).Position.Sub_00890D28;
      case FRelativeMarkQuarter of
        0: Dir := TXGameObject(Tracked).Sub_007CC45C;
        2: Dir := Sub_004A3564(TXGameObject(Tracked).Sub_007CC45C);
        1: Dir := Sub_004A3C30(TXGameObject(Tracked).Sub_007CC45C, Pi / 2);
        3: Dir := Sub_004A3C30(TXGameObject(Tracked).Sub_007CC45C, -Pi / 2);
      end;
      Dir := Sub_004A3308(Dir);
    end;
    if not FMoveToMarkObject and FTurnToMarkObject and not FTracking then Saved := Sub_004CA428;
    if FTracking or FMoveToMarkObject or FTurnToMarkObject then
    begin
      if not Sub_0050FD4C(Pos, FTargetPosition) then
      begin
        NextTarget := Sub_004A2338(FTargetPosition, Sub_004A368C(Sub_004A3308(Sub_004A2504(Pos, FTargetPosition)),
          FField0501 * progressTime.deltaTime));
        if Sub_004A3528(Sub_004A2504(Pos, FTargetPosition), Sub_004A2504(Pos, NextTarget)) <= 0 then
          FTargetPosition := Pos
        else FTargetPosition := NextTarget;
      end;
    end;
    if FTracking then
    begin
      DestRelative := Sub_004A2338(Sub_004A368C(Dir, FField0294), FField0299);
      if not Sub_0050FD4C(DestRelative, FCameraPosition) then
      begin
        NextRelative := Sub_004A2338(FCameraPosition, Sub_004A368C(Sub_004A3308(Sub_004A2504(DestRelative,
          FCameraPosition)), FField0501 * progressTime.deltaTime));
        if Sub_004A3528(Sub_004A2504(DestRelative, FCameraPosition), Sub_004A2504(DestRelative, NextRelative)) <= 0 then
          FCameraPosition := DestRelative
        else FCameraPosition := NextRelative;
      end;
    end;
    if FMoveToMarkObject and FTurnToMarkObject and not FTracking then
    begin
      Rel := Sub_004A2144(FCameraPosition[0], 0, FCameraPosition[2]);
      Dest := Sub_004A2144(Dir[0], 0, Dir[2]);
      Dest := Sub_004A368C(Sub_004A3308(Dest), Sub_004A31FC(Rel));
      BeforeAngle := Sub_004A2A60(Rel, Dest)[1];
      Angle := Sub_004A6E64(FField0712 * progressTime.deltaTime, 0, Pi);
      if BeforeAngle > 0 then Rel := Sub_004A3C30(Rel, Angle) else Rel := Sub_004A3C30(Rel, -Angle);
      AfterAngle := Sub_004A2A60(Rel, Dest)[1];
      if BeforeAngle * AfterAngle > 0 then begin Rel[1] := FCameraPosition[1]; FCameraPosition := Rel; end
      else begin Dest[1] := FCameraPosition[1]; FCameraPosition := Dest; end;
    end;
    if not FMoveToMarkObject and FTurnToMarkObject and not FTracking then Sub_004CA444(Saved);
    if FField0295 then Sub_007A5AB0;
  end;
end;

procedure TXCamera.Sub_007A6E28(DeltaTime: Double);
var Y: Single; Unused, P: TAffineVector;
begin
  if (FElasticTargetObject <> nil) and (FElasticTargetObject.Sub_007C7EAC or
    FElasticTargetObject.FObjectData.MainProperty.TargetObject) then
  begin
    Y := 0; DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime; if DeltaTime > 1 then DeltaTime := 1;
    if FField0100 then Y := FTargetPosition[1];
    P := FElasticTargetObject.Position.Sub_00890D28;
    Unused[0] := P[0]; Unused[1] := 0; Unused[2] := P[2];
    FTargetPosition := Sub_004A2C00(FTargetPosition, FElasticTargetObject.Position.Sub_00890D28, DeltaTime);
    if FField0100 then FTargetPosition[1] := Y;
    if (8 in FField0244) and not FField0100 then
    begin
      FCameraPosition := Sub_004A2C00(FCameraPosition, FField0300, DeltaTime * FElasticInfo.RotationVelocity);
      if Sub_0050FD4C(FCameraPosition, FField0300) then FField0244 := FField0244 - [8];
    end;
  end
  else FElasticTargetObject := nil;
end;

procedure TXCamera.Sub_007A7048(Moving: Boolean; DeltaTime: Double);
var Amount, Len, NewLen, Height, DesiredHeight, BaseHeight: Single; Active: Boolean; Hit: TVector;
  Bound, Dir: TAffineVector;

  { 7A6FD4: nested step timer }
  function Sub_007A6FD4(var Time: Double; Period: Single): Boolean;
  begin
    if Period <= 0.000001 then Result := False
    else
    begin
      Time := Time + DeltaTime;
      if Time > Period then
      begin
        Amount := Sub_004A698C(Time / Period) * Period; Time := Time - Amount; Result := True;
      end
      else Result := False;
    end;
  end;

begin
  Amount := 0;
  if not Moving then Sub_007A6E28(DeltaTime);
  DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime; Active := False;
  if (FElasticTargetObject = nil) and (2 in FField0244) and not Moving then
  begin
    Active := True;
    if Sub_007A6FD4(FField0243[1], FElasticInfo.StepTimeMoveDirection) then
    begin
      if Amount > 1 then Amount := 1;
      FField0228 := Sub_004A2E78(FField0228, FField0958, Amount); Sub_004A328C(FField0228);
    end;
    if 0 in FField0244 then
    begin
      if Sub_007A6FD4(FField0243[2], FElasticInfo.StepTimeMoveAccel) then
      begin
        FField0195 := FField0195 + Amount;
        if FField0195 > FElasticInfo.MoveVelocity then
        begin FField0195 := FElasticInfo.MoveVelocity; FField0244 := FField0244 - [0]; end;
      end;
    end
    else if 1 in FField0244 then
    begin
      if Sub_007A6FD4(FField0243[3], FElasticInfo.StepTimeMoveDecel) then
      begin
        FField0195 := FField0195 - Amount;
        if FField0195 <= 0 then begin FField0195 := 0; FField0244 := FField0244 - [1, 2]; end;
      end;
    end;
    if Sub_007A6FD4(FField0243[0], FElasticInfo.StepTimeMove) then
    begin
      Height := Sub_007AF50C(FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]);
      Height := FTargetPosition[1] + FCameraPosition[1] - Height;
      if Height < FRestrictInfo.Member1074 then Height := FRestrictInfo.Member1074
      else if Height > FRestrictInfo.SphereHeight then Height := FRestrictInfo.SphereHeight;
      Height := (Height - FRestrictInfo.Member1074) / (FRestrictInfo.SphereHeight - FRestrictInfo.Member1074);
      FTargetPosition := Sub_004A2338(FTargetPosition, Sub_004A368C(FField0228,
        (FElasticInfo.HeightVelocityFactor * Height + FField0195) * Amount * FElasticMoveFactor));
    end;
  end;
  if (3 in FField0244) and not Moving then
  begin
    if Sub_007A6FD4(FField0243[4], FElasticInfo.StepTimeRotation) then
      Sub_004A3B9C(FCameraPosition, FElasticRotateFactor * Amount * FElasticInfo.RotationVelocity);
  end;
  if (4 in FField0244) and not Moving then
  begin
    if Sub_007A6FD4(FField0243[7], FElasticInfo.StepTimeCameraDistance) then
    begin
      Len := Sub_004A31C8(FCameraPosition[0], FCameraPosition[2]);
      if Abs(Len - FElasticDistance) > 0.000001 then
      begin
        if Amount > 1 then Amount := 1; NewLen := Sub_004A2B6C(Len, FElasticDistance, Amount);
      end
      else begin FField0244 := FField0244 - [4]; NewLen := FElasticDistance; end;
      FCameraPosition[0] := FCameraPosition[0] * NewLen / Len; FCameraPosition[2] := FCameraPosition[2] * NewLen / Len;
    end;
  end;
  Len := Sub_004A31C8(FCameraPosition[0], FCameraPosition[2]);
  if (Len < FRestrictInfo.Member1075) and not Moving then
  begin
    if Len < 0.000001 then begin FCameraPosition[0] := 0; FCameraPosition[2] := FRestrictInfo.Member1075; end
    else
    begin
      FCameraPosition[0] := FCameraPosition[0] * FRestrictInfo.Member1075 / Len;
      FCameraPosition[2] := FCameraPosition[2] * FRestrictInfo.Member1075 / Len;
    end;
  end;
  if 7 in FField0244 then
  begin
    if FTargetPosition[0] < FRestrictInfo.MinX then FTargetPosition[0] := FRestrictInfo.MinX;
    if FTargetPosition[0] > FRestrictInfo.MaxX then FTargetPosition[0] := FRestrictInfo.MaxX;
    if FTargetPosition[2] < FRestrictInfo.MinZ then FTargetPosition[2] := FRestrictInfo.MinZ;
    if FTargetPosition[2] > FRestrictInfo.MaxZ then FTargetPosition[2] := FRestrictInfo.MaxZ;
  end;
  if (5 in FField0244) and not FField0230 then
  begin
    Height := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]);
    DesiredHeight := Height + FHeightTarget + FField0508;
    if 4 in FField0244 then FTargetPosition[1] := DesiredHeight - FField0508
    else if Sub_007A6FD4(FField0243[5], FElasticInfo.StepTimeTargetRaycast) then
    begin
      if Amount > 1 then Amount := 1; FTargetPosition[1] := Sub_004A2B6C(FTargetPosition[1], DesiredHeight, Amount);
    end;
    if Height + FRestrictInfo.MinTargetHeight > FTargetPosition[1] then
      FTargetPosition[1] := Height + FRestrictInfo.MinTargetHeight;
  end;
  BaseHeight := Sub_007AC19C(FCameraPosition[0], FCameraPosition[2]);
  if (6 in FField0244) and not FField0230 then
  begin
    Height := Sub_007AF50C(FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]) -
      FTargetPosition[1];
    DesiredHeight := Height + BaseHeight + FField0507;
    if 4 in FField0244 then FCameraPosition[1] := DesiredHeight - FField0507
    else if Sub_007A6FD4(FField0243[6], FElasticInfo.StepTimeCameraRaycast) then
    begin
      if Amount > 1 then Amount := 1; FCameraPosition[1] := Sub_004A2B6C(FCameraPosition[1], DesiredHeight, Amount);
    end;
    if Height + FRestrictInfo.Member1074 > FCameraPosition[1] then FCameraPosition[1] := Height + FRestrictInfo.Member1074
    else if Height + FRestrictInfo.SphereHeight < FCameraPosition[1] then
      FCameraPosition[1] := Height + FRestrictInfo.SphereHeight;
    if Sub_007AF3B0(Height, Hit, FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]) then
    begin
      Height := Height + 1;
      if FTargetPosition[1] + FCameraPosition[1] < Height then FCameraPosition[1] := Height - FTargetPosition[1];
    end;
  end
  else if not Moving then FCameraPosition[1] := BaseHeight;
  if FBounded and not Moving and (FElasticTargetObject = nil) then
  begin
    Bound := Sub_007AD3B8;
    if Sub_005103E0(FTargetPosition, Bound) > 0.000001 then
    begin
      if Active = True then FTargetPosition := Bound
      else
      begin
        FField0502 := FTargetPosition[0]; FField0503 := FTargetPosition[2];
        Dir := Sub_004A2504(Bound, FTargetPosition); Dir[1] := 0; Sub_004A328C(Dir);
        Bound := Sub_004A2338(Bound, Sub_004A368C(Dir, FField0142));
        FField0497 := Bound[0]; FField0498 := Bound[2]; Sub_007A60B8(True);
      end;
    end;
  end;
end;

function Sub_007A7864(A, B: Single): Single;
begin
  if Abs(A) < 1E-6 then
  begin
    if 1E-6 < B then Result := Pi / 2
    else Result := 3 * Pi / 2;
  end
  else if Abs(B) < 1E-6 then
  begin
    if 1E-6 < A then Result := 0
    else Result := Pi;
  end
  else if (A > 0) and (B > 0) then
    Result := ArcTan(B / A)
  else if (A < 0) and (B > 0) then
    Result := Pi - ArcTan(Abs(B / A))
  else if (A > 0) and (B < 0) then
    Result := 2 * Pi - ArcTan(Abs(B / A))
  else
    Result := ArcTan(B / A) + Pi;
end;

procedure TXCamera.Sub_007A79B8(const progressTime: TProgressTimes);
var Height, Rotation, C, S, OldAngle, NewAngle: Single;
  OldRelative, Forward_, Start, Dest, CurrentRelative, Cr: TAffineVector; Absolute: TVector;
begin
  OldAngle := 0; Forward_ := Sub_004A2144(1, 0, 0);
  if FBounded then
  begin
    Dest[0] := FField0497; Dest[1] := 0; Dest[2] := FField0498;
    Start[0] := FField0502; Start[1] := 0; Start[2] := FField0503;
    Sub_007AD5D8(Start, Dest); FField0497 := Dest[0]; FField0498 := Dest[2];
  end;
  if FField0302 then
  begin
    OldRelative := FMoveDirection; C := Sub_004A29D0(OldRelative, Forward_);
    Cr := Sub_004A2A60(OldRelative, Forward_);
    S := Sub_004A6AF8(Cr[1]) * Sub_004A31FC(Cr);
    OldAngle := Sub_007A7864(C, S); OldAngle := Sub_004A6530(OldAngle);
  end;
  if FField0242 = True then
  begin
    FMoveTime := FMoveTime + progressTime.deltaTime;
    if FMoveTime * FField0496 > 1 then
    begin
      FTargetPosition[0] := FField0497; FTargetPosition[2] := FField0498; Sub_007A60B8(False);
      if FField0302 then
      begin
        CurrentRelative := Sub_004A2144(Sub_004CA428[0] - FTargetPosition[0], 0, Sub_004CA428[2] - FTargetPosition[2]);
        Sub_004A328C(CurrentRelative);
        C := Sub_004A29D0(CurrentRelative, Forward_); Cr := Sub_004A2A60(CurrentRelative, Forward_);
        S := Sub_004A6AF8(Cr[1]) * Sub_004A31FC(Cr);
        NewAngle := Sub_007A7864(C, S); NewAngle := Sub_004A6530(NewAngle);
        if Abs(NewAngle - OldAngle) > Pi then
        begin
          if NewAngle > 0 then NewAngle := NewAngle - 2 * Pi else NewAngle := NewAngle + 2 * Pi;
        end;
        Rotation := OldAngle - NewAngle;
        Rotation := Sub_004A6530(-Rotation); C := Cos(Rotation); S := Sin(Rotation);
        Sub_004A225C(Absolute,
          (KeepExt(Sub_004CA428[0]) - FTargetPosition[0]) * C + TargetObject.Position.X + (Sub_004CA428[2] - FTargetPosition[2]) * S,
          Sub_004CA428[1],
          (KeepExt(Sub_004CA428[2]) - FTargetPosition[2]) * C + TargetObject.Position.Z - (Sub_004CA428[0] - FTargetPosition[0]) * S,
          1);
        Sub_004CA444(Absolute);
      end;
    end
    else
    begin
      FTargetPosition[0] := Sub_004A2B6C(FField0502, FField0497, FMoveTime * FField0496);
      FTargetPosition[2] := Sub_004A2B6C(FField0503, FField0498, FMoveTime * FField0496);
      if FField0302 then
      begin
        CurrentRelative := Sub_004A2144(Sub_004CA428[0] - FTargetPosition[0], 0, Sub_004CA428[2] - FTargetPosition[2]);
        Sub_004A328C(CurrentRelative);
        C := Sub_004A29D0(CurrentRelative, Forward_); Cr := Sub_004A2A60(CurrentRelative, Forward_);
        S := Sub_004A6AF8(Cr[1]) * Sub_004A31FC(Cr);
        NewAngle := Sub_007A7864(C, S); NewAngle := Sub_004A6530(NewAngle);
        if Abs(NewAngle - OldAngle) > Pi then
        begin
          if NewAngle > 0 then NewAngle := NewAngle - 2 * Pi else NewAngle := NewAngle + 2 * Pi;
        end;
        Rotation := Sub_004A2B88(NewAngle, OldAngle, FMoveTime * FField0496) - NewAngle;
        Rotation := Sub_004A6530(-Rotation); C := Cos(Rotation); S := Sin(Rotation);
        Sub_004A225C(Absolute,
          (KeepExt(Sub_004CA428[0]) - FTargetPosition[0]) * C + FTargetPosition[0] + (Sub_004CA428[2] - FTargetPosition[2]) * S,
          Sub_004CA428[1],
          (KeepExt(Sub_004CA428[2]) - FTargetPosition[2]) * C + FTargetPosition[2] - (Sub_004CA428[0] - FTargetPosition[0]) * S,
          1);
        Sub_004CA444(Absolute);
      end;
    end;
    if not FField0230 and not FField0322 then
    begin
      Height := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]); FTargetPosition[1] := Height + FHeightTarget;
    end;
  end;
end;

procedure TXCamera.Sub_007A8124(DeltaTime: Double);
var Y: Single; V: TAffineVector;
begin
  if (FElasticTargetObject <> nil) and (FElasticTargetObject.Sub_007C7EAC or
    FElasticTargetObject.FObjectData.MainProperty.TargetObject) then
  begin
    V := FCameraPosition;
    V[1] := 0;
    Sub_004A328C(V);
    Sub_007AE178;
    Sub_004A35D4(V, -FField0847);
    FTargetPosition := Sub_004A2338(FTargetPosition, V);
    if DeltaTime > 1 then DeltaTime := 1;
    Y := FTargetPosition[1];
    FTargetPosition := Sub_004A2C00(FTargetPosition, FElasticTargetObject.Position.Sub_00890D28, DeltaTime);
    FTargetPosition[1] := Y;
    if (8 in FField0244) and not FField0100 then
    begin
      FCameraPosition := Sub_004A2C00(FCameraPosition, FField0300, DeltaTime * FElasticInfo.RotationVelocity);
      if Sub_0050FD4C(FCameraPosition, FField0300) then FField0244 := FField0244 - [8];
    end;
    FTargetPosition := Sub_004A2504(FTargetPosition, V);
  end
  else
  begin
    FElasticTargetObject := nil;
    FField0847 := -1;
  end;
end;

procedure TXCamera.Sub_007A8388(Moving: Boolean; DeltaTime: Double);
var Amount, Height, Shaped, Terrain, DesiredHeight, NewHeight, Distance: Single; Active: Boolean;
  Bound, Dir: TAffineVector; Hit: TVector;

  { 7A8314: nested step timer }
  function Sub_007A8314(var Time: Double; Period: Single): Boolean;
  begin
    if Period <= 0.000001 then Result := False
    else
    begin
      Time := Time + DeltaTime;
      if Time > Period then
      begin
        Amount := Sub_004A698C(Time / Period) * Period; Time := Time - Amount; Result := True;
      end
      else Result := False;
    end;
  end;

begin
  Amount := 0;
  DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime; Active := False;
  if (FElasticTargetObject = nil) and (2 in FField0244) and not Moving then
  begin
    Active := True;
    if Sub_007A8314(FField0243[1], FElasticInfo.StepTimeMoveDirection) then
    begin
      if Amount > 1 then Amount := 1;
      FField0228 := Sub_004A2E78(FField0228, FField0958, Amount); Sub_004A328C(FField0228);
    end;
    if 0 in FField0244 then
    begin
      if Sub_007A8314(FField0243[2], FElasticInfo.StepTimeMoveAccel) then
      begin
        FField0195 := FField0195 + Amount;
        if FField0195 > FElasticInfo.MoveVelocity then
        begin FField0195 := FElasticInfo.MoveVelocity; FField0244 := FField0244 - [0]; end;
      end;
    end
    else if 1 in FField0244 then
    begin
      if Sub_007A8314(FField0243[3], FElasticInfo.StepTimeMoveDecel) then
      begin
        FField0195 := FField0195 - Amount;
        if FField0195 <= 0 then begin FField0195 := 0; FField0244 := FField0244 - [1, 2]; end;
      end;
    end;
    if Sub_007A8314(FField0243[0], FElasticInfo.StepTimeMove) and not Moving then
    begin
      Height := Sub_007AF50C(FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]);
      Height := FTargetPosition[1] + FCameraPosition[1] - Height;
      if Height < FRestrictInfo.Member1074 then Height := FRestrictInfo.Member1074
      else if Height > FRestrictInfo.SphereHeight then Height := FRestrictInfo.SphereHeight;
      Height := (Height - FRestrictInfo.Member1074) / (FRestrictInfo.SphereHeight - FRestrictInfo.Member1074);
      FTargetPosition := Sub_004A2338(FTargetPosition, Sub_004A368C(FField0228,
        (FElasticInfo.HeightVelocityFactor * Height + FField0195) * Amount * FElasticMoveFactor));
    end;
  end;
  if 5 in FField0244 then
  begin
    Terrain := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]);
    if FElasticTargetObject = nil then Height := Terrain else Height := FElasticTargetObject.Position.Y;
  end
  else begin Terrain := 0; Height := 0; end;
  FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
  if Abs(FMaxTargetHeight - FField0782) > 0.01 then
  begin
    FField0782 := Sub_004A2B6C(FField0782, FMaxTargetHeight, DeltaTime * FFreeRotationInfo.MaxHeightLerpFactor);
    if FTargetPosition[1] < FMaxTargetHeight then
    begin
      FField0782 := FMaxTargetHeight;
      FField1028 := (FTargetPosition[1] - FRestrictInfo.Member1075 - Height) /
        (FField0782 - FRestrictInfo.Member1075 - Height);
    end
    else if FTargetPosition[1] < FField0782 then FField0782 := FTargetPosition[1]
    else FTargetPosition[1] := FField0782;
  end
  else FField0782 := FMaxTargetHeight;
  if (3 in FField0244) and not Moving then
  begin
    if Sub_007A8314(FField0243[4], FElasticInfo.StepTimeRotation) then
      Sub_004A3B9C(FCameraPosition, FElasticRotateFactor * Amount * FElasticInfo.RotationVelocity);
  end;
  if (9 in FField0244) and not Moving then
  begin
    if Sub_007A8314(FField0243[4], FElasticInfo.StepTimeRotation) then
    begin
      Sub_004A3A84(FCameraPosition, FField0384, FElasticVRotateFactor * Amount * FElasticInfo.RotationVelocity);
      FPitchAngle := FPitchAngle + Sub_004A64F4(FElasticVRotateFactor * Amount * FElasticInfo.RotationVelocity);
      Sub_007AC46C;
    end;
  end;
  if (4 in FField0244) and not Moving then
  begin
    if Sub_007A8314(FField0243[7], FElasticInfo.StepTimeCameraDistance) then
    begin
      if Sub_004A6BEC(Height, Terrain) + FRestrictInfo.Member1075 - 0.000001 > FField0223 then
        FField0223 := Sub_004A6BEC(Height, Terrain) + FRestrictInfo.Member1075;
      if Abs(FTargetPosition[1] - FField0223) > 0.000001 then
      begin
        if Amount > 1 then Amount := 1; NewHeight := Sub_004A2B6C(FTargetPosition[1], FField0223, Amount);
      end
      else begin FField0244 := FField0244 - [4]; NewHeight := FField0223; end;
      FTargetPosition[1] := NewHeight;
    end;
  end;
  FField1028 := (FTargetPosition[1] - FRestrictInfo.Member1075 - Height) / (FField0782 - FRestrictInfo.Member1075 - Height);
  FField1028 := Sub_004A6E64(FField1028, 0, 1); Shaped := Sub_004A6410(FField1028, FFreeRotationInfo.AngleLerpPower);
  FField0602 := Sub_004A2B6C(FFreeRotationInfo.MinHeightMinAngle, FFreeRotationInfo.MaxHeightMinAngle, Shaped);
  FField0601 := Sub_004A2B6C(FFreeRotationInfo.MinHeightMaxAngle, FFreeRotationInfo.MaxHeightMaxAngle, Shaped);
  Sub_007AC46C; if not Moving then Sub_007A8124(DeltaTime);
  if 7 in FField0244 then
  begin
    if FTargetPosition[0] < FRestrictInfo.MinX then FTargetPosition[0] := FRestrictInfo.MinX;
    if FTargetPosition[0] > FRestrictInfo.MaxX then FTargetPosition[0] := FRestrictInfo.MaxX;
    if FTargetPosition[2] < FRestrictInfo.MinZ then FTargetPosition[2] := FRestrictInfo.MinZ;
    if FTargetPosition[2] > FRestrictInfo.MaxZ then FTargetPosition[2] := FRestrictInfo.MaxZ;
  end;
  if 5 in FField0244 then
  begin
    DesiredHeight := Terrain + FRestrictInfo.Member1075;
    if DesiredHeight > FTargetPosition[1] then FTargetPosition[1] := DesiredHeight;
    if FTargetPosition[1] > FField0782 then FTargetPosition[1] := FField0782;
    if Sub_007AF3B0(DesiredHeight, Hit, FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]) then
    begin
      DesiredHeight := DesiredHeight + 1;
      if FTargetPosition[1] + FCameraPosition[1] < DesiredHeight then
        FTargetPosition[1] := DesiredHeight - FCameraPosition[1];
    end;
  end;
  if not (4 in FField0244) then
  begin
    FElasticDistance := FTargetPosition[1] - Height;
    FElasticDistance := Sub_004A6E64(FElasticDistance, FRestrictInfo.Member1075, FRestrictInfo.SphereLength);
  end;
  if FBounded and not Moving and (FElasticTargetObject = nil) then
  begin
    Bound := Sub_007AD3B8;
    Distance := Sub_005103E0(FTargetPosition, Bound);
    if Distance > 0.000001 then
    begin
      if Active = True then FTargetPosition := Bound
      else
      begin
        FField0502 := FTargetPosition[0]; FField0503 := FTargetPosition[2];
        Dir := Sub_004A2504(Bound, FTargetPosition); Dir[1] := 0; Sub_004A328C(Dir);
        Bound := Sub_004A2338(Bound, Sub_004A368C(Dir, FField0142));
        FField0497 := Bound[0]; FField0498 := Bound[2]; Sub_007A60B8(True);
      end;
    end;
  end;
end;

procedure TXCamera.Sub_007A8C0C(Value: Byte);
begin
  FRelativeMarkQuarter := Value;
end;

procedure TXCamera.Sub_007A8C14(Value: Boolean);
begin
  if Value then begin Sub_007A5D44(False); Sub_007A60B8(False); end;
  FMoveToMarkObject := Value;
end;

procedure TXCamera.Sub_007A8C3C(Value: Boolean);
begin
  if Value then
  begin
    if 2 in FField0244 then
    begin
      if not (1 in FField0244) then Exit;
      FField0244 := FField0244 - [1];
    end
    else
    begin
      FField0195 := 0;
      FField0228 := FField0958;
    end;
    if 1E-6 > FElasticInfo.StepTimeMoveAccel then
    begin
      FField0195 := FElasticInfo.MoveVelocity;
      FField0244 := FField0244 + [2];
    end
    else
      FField0244 := FField0244 + [0, 2];
    FField0508 := FElasticInfo.TargetOffset;
    FField0507 := FElasticInfo.CameraOffset;
  end
  else if (2 in FField0244) and not (1 in FField0244) then
  begin
    FField0244 := FField0244 - [0];
    FField0244 := FField0244 + [1];
    FField0508 := 0;
    FField0507 := 0;
  end;
end;

procedure TXCamera.Sub_007A8D6C(Value: Boolean);
begin
  if Value then begin Sub_007A5D44(False); Sub_007A60B8(False); end;
  FTurnToMarkObject := Value;
end;

procedure TXCamera.Sub_007A8D94(Value: Boolean);
begin
  if Value then begin Sub_007A5D44(False); Sub_007A60B8(False); end;
  FTracking := Value;
end;

procedure TXCamera.Sub_007A8DBC(Value: Single);
begin
  FField0294 := Value;
end;

procedure TXCamera.Sub_007A8DCC(const Value: TAffineVector);
begin
  FField0299 := Value;
end;

procedure TXCamera.Sub_007A8DE8(Value: TObject);
begin
  FField0297 := Value;
  FField0296 := '';
  FField0298 := '';
  if not (FField0297 is TXGameObject) then Exit;
  FField0296 := TXGameObject(Sub_007A8E94).Sub_007C7E58;
  FField0298 := TXGameObject(Sub_007A8E94).Sub_007C7D48;
end;

function TXCamera.Sub_007A8E94: TObject;
begin
  if (FField0297 = nil) and (Length(FField0296) > 0) and (Length(FField0298) > 0) then
    Sub_007A8EDC(FField0296, FField0298);
  Result := FField0297;
end;

procedure TXCamera.Sub_007A8EDC(const PlayerName, ObjectName: String);
var List: TXCameraList; Player: TObject; PName, OName: String;
begin
  { the arguments are the two name fields cleared below: keep copies }
  PName := PlayerName; OName := ObjectName;
  FField0298 := '';
  FField0296 := '';
  List := CameraList;
  if List = nil then Exit;
  if not (List.FProject is TXProject) then Exit;
  Player := TXProject(List.FProject).FPlayers.Sub_0078F90C(PName);
  if Player = nil then Exit;
  Sub_007A8DE8(TXPlayer(Player).Sub_0078E3F4(OName));
  if not (Sub_007A8E94 is TXGameObject) then Exit;
  FField0298 := TXGameObject(Sub_007A8E94).Sub_007C7D48;
  FField0296 := TXGameObject(Sub_007A8E94).Sub_007C7E58;
end;

procedure TXCamera.Sub_007A8FDC;
var S: Single; Up3: TVector;
begin
  FField1001 := Sub_004CD2F4;
  if Sub_004A3224(FField1001) = 0 then
    FField1001 := ZHmgVector;
  Sub_004A3418(FField1001);
  Up3 := Sub_004A2224(Up.X, Up.Y, Up.Z); { the cross products below read X, Y, Z of Up only }
  FField1004 := Sub_004A2A94(FField1001, Up3);
  if 1E-5 > Sub_004A3224(FField1004) then
  begin
    FField1004 := Sub_004A2A94(ZHmgVector, Up3);
    if 1E-5 > Sub_004A3224(FField1004) then
      FField1004 := Sub_004A2A94(XHmgVector, Up3);
  end;
  FField1005 := Sub_004A2A94(FField1004, FField1001);
  Sub_004A3418(FField1005);
  FField1003 := Sub_004A2A94(FField1005, FField1001);
  Sub_004A3418(FField1004);
  Sub_004A3418(FField1003);
  S := Sub_004A323C(FField1003[0], FField1003[2]);
  FField0384[0] := FField1003[0] * S;
  FField0384[1] := 0;
  FField0384[2] := FField1003[2] * S;
  S := Sub_004A323C(FField1001[0], FField1001[2]);
  FField0383[1] := 0;
  if 1E-6 > S then
  begin
    S := Sub_004A6934(Sub_004A323C(FField1005[0], FField1005[2]));
    FField0383[0] := FField1005[0] * S;
    FField0383[2] := FField1005[2] * S;
  end
  else
  begin
    S := Sub_004A6934(S);
    FField0383[0] := FField1001[0] * S;
    FField0383[2] := FField1001[2] * S;
  end;
end;

procedure TXCamera.Sub_007A9228(Dt: Single);
var A, Len: Single; P, Dir, Ax, R: TAffineVector;
begin
  if FField0506 or FField0957 or FMoveToMarkObject or FTurnToMarkObject or FTracking then Exit;
  P := Position.Sub_00890D28;
  Dir := P;
  Len := Sub_004A31FC(Dir);
  Sub_004A35D4(Dir, 1 / Len);
  Ax := Sub_004A2A60(Up.Sub_00890D28, Dir);
  if Sub_004A3264(Ax) < 0.001 * 0.001 then
    Ax := XVector
  else
    Sub_004A328C(Ax);
  A := Sub_004A67B8(Sub_004A29D0(Up.Sub_00890D28, Dir));
  A := Sub_004A6E64(A, 0.025, 3.1165926456451416);
  Dir := Up.Sub_00890D28;
  Sub_004A3A84(Dir, Ax, -A);
  Sub_004A3A84(Dir, Up.Sub_00890D28, -Sub_004A64E4(Dt));
  R := Sub_004A368C(Dir, Len);
  Position.Sub_00890D00(R);
  if FElasticTargetObject <> nil then
    FField0300 := Position.Sub_00890D28;
  Sub_007AB6BC;
end;

procedure TXCamera.Sub_007A93EC(Value: Boolean);
begin
  FBounded := Value;
  FField0525 := -1;
end;

function TXCamera.Sub_007A9400(Value: PXCameraInfo): Boolean;
begin
  if Value <> nil then
  begin
    FName := Value^.Name;
    TargetObject.Position.X := Value^.TargetX;
    TargetObject.Position.Y := Value^.TargetY;
    TargetObject.Position.Z := Value^.TargetZ;
    FTargetPosition := TargetObject.Position.Sub_00890D28;
    Position.X := Value^.PosX;
    Position.Y := Value^.PosY;
    Position.Z := Value^.PosZ;
    FCameraPosition := Position.Sub_00890D28;
    Direction.X := Value^.DirX;
    Direction.Y := Value^.DirY;
    Direction.Z := Value^.DirZ;
    Up.X := Value^.UpX;
    Up.Y := Value^.UpY;
    Up.Z := Value^.UpZ;
    FocalLength := Value^.FocalLength; DepthOfView := Value^.DepthOfView;
    FField0501 := Value^.Member1078; FField0712 := Value^.Member1140;
    Sub_007A8C0C(Value^.RelativeMarkQuarter); Sub_007A8C14(Value^.MoveToMarkObject);
    Sub_007A8D6C(Value^.TurnToMarkObject); Sub_007A8D94(Value^.Tracking);
    Sub_007A8DBC(Value^.Member0535);
    FField0299[0] := Value^.TrackingOffsetX; FField0299[1] := Value^.TrackingOffsetY;
    FField0299[2] := Value^.TrackingOffsetZ;
    FField0298 := Value^.Member0538; FField0296 := Value^.Member0537;
    FField0295 := Value^.Member0536; FField0297 := nil;
    Result := True;
  end
  else Result := False;
end;

function TXCamera.Sub_007A95E8(Dest: PXCameraInfo): Boolean;
begin
  if Dest <> nil then
  begin
    Dest^.TargetX := TargetObject.Position.X;
    Dest^.TargetY := TargetObject.Position.Y;
    Dest^.TargetZ := TargetObject.Position.Z;
    Dest^.PosX := Position.X;
    Dest^.PosY := Position.Y;
    Dest^.PosZ := Position.Z;
    Dest^.DirX := Direction.X;
    Dest^.DirY := Direction.Y;
    Dest^.DirZ := Direction.Z;
    Dest^.UpX := Up.X;
    Dest^.UpY := Up.Y;
    Dest^.UpZ := Up.Z;
    Dest^.FocalLength := FocalLength;
    Dest^.DepthOfView := DepthOfView;
    Dest^.Member1078 := FField0501;
    Dest^.Member1140 := FField0712;
    Dest^.RelativeMarkQuarter := FRelativeMarkQuarter;
    Dest^.MoveToMarkObject := FMoveToMarkObject;
    Dest^.TurnToMarkObject := FTurnToMarkObject;
    Dest^.Member0538 := FField0298;
    Dest^.Member0537 := FField0296;
    Dest^.Member0536 := FField0295;
    Dest^.TrackingOffsetX := FField0299[0];
    Dest^.TrackingOffsetY := FField0299[1];
    Dest^.TrackingOffsetZ := FField0299[2];
    Dest^.Tracking := FTracking;
    Dest^.Member0535 := FField0294;
    Result := True; Exit;
  end;
  Result := False;
end;

procedure TXCamera.Sub_007A9710(Stream: TStream);
var Scalar: Single; Flag: Boolean; AName: TCamString;
begin
  FElasticTargetObject := nil; Stream.Read(AName, 21); FName := AName;
  Stream.Read(Scalar, 4); TargetObject.Position.X := Scalar;
  Stream.Read(Scalar, 4); TargetObject.Position.Z := Scalar;
  Stream.Read(Scalar, 4); TargetObject.Position.Y := Scalar;
  Stream.Read(Scalar, 4); Position.X := Scalar;
  Stream.Read(Scalar, 4); Position.Y := Scalar;
  Stream.Read(Scalar, 4); Position.Z := Scalar;
  Stream.Read(Scalar, 4); Direction.X := Scalar;
  Stream.Read(Scalar, 4); Direction.Y := Scalar;
  Stream.Read(Scalar, 4); Direction.Z := Scalar;
  Stream.Read(Scalar, 4); Up.X := Scalar;
  Stream.Read(Scalar, 4); Up.Y := Scalar;
  Stream.Read(Scalar, 4); Up.Z := Scalar;
  Stream.Read(Scalar, 4); FocalLength := Scalar;
  Stream.Read(Scalar, 4); DepthOfView := Scalar;
  FField0848 := TargetObject.Position.Sub_00890D28;
  FField0151 := Position.Sub_00890D28;
  Stream.Read(Scalar, 4); FField0501 := Scalar;
  Stream.Read(Scalar, 4); FField0712 := Scalar;
  Stream.Read(FRelativeMarkQuarter, 1);
  Stream.Read(Flag, 1); FMoveToMarkObject := Flag;
  Stream.Read(Flag, 1); Sub_007A8D6C(Flag);
  Stream.Read(Flag, 1); FField0295 := Flag;
  Stream.Read(Flag, 1); Sub_007A8D94(Flag);
  FField0296 := ValueReader.Sub_00846A44(Stream);
  FField0298 := ValueReader.Sub_00846A44(Stream);
  FField0297 := nil;
  Stream.Read(FField0151, 12); Stream.Read(FField0848, 12);
  Stream.Read(Flag, 1); Sub_007A5D44(Flag);
  Stream.Read(FField0302, 1); Stream.Read(FField0242, 1);
  Stream.Read(FField0497, 4); Stream.Read(FField0498, 4);
  Stream.Read(Flag, 1); FField0302 := Flag;
  Stream.Read(Flag, 1); Sub_007A60B8(Flag);
  Stream.Read(FRestrictInfo, 36); Stream.Read(FElasticInfo, 56);
  Stream.Read(FHeightTarget, 4);
end;

procedure TXCamera.Sub_007A9B4C(Stream: TStream);
var Scalar: Single; Flag: Boolean; V: TAffineVector;
begin
  Stream.Write(FName, 21);
  Scalar := Sub_007A5CDC; Stream.Write(Scalar, 4);
  Scalar := Sub_007A5CF4; Stream.Write(Scalar, 4);
  Scalar := Sub_007A5D2C; Stream.Write(Scalar, 4);
  V := Position.Sub_00890D28; Stream.Write(V[0], 4); Stream.Write(V[1], 4); Stream.Write(V[2], 4);
  V := Direction.Sub_00890D28; Stream.Write(V[0], 4); Stream.Write(V[1], 4); Stream.Write(V[2], 4);
  V := Up.Sub_00890D28; Stream.Write(V[0], 4); Stream.Write(V[1], 4); Stream.Write(V[2], 4);
  Scalar := FocalLength; Stream.Write(Scalar, 4);
  Scalar := DepthOfView; Stream.Write(Scalar, 4);
  Scalar := FField0501; Stream.Write(Scalar, 4);
  Scalar := FField0712; Stream.Write(Scalar, 4);
  Stream.Write(FRelativeMarkQuarter, 1);
  Stream.Write(FMoveToMarkObject, 1);
  Stream.Write(FTurnToMarkObject, 1);
  Stream.Write(FField0295, 1);
  Stream.Write(FTracking, 1);
  ValueReader.Sub_00846A88(Stream, FField0296); ValueReader.Sub_00846A88(Stream, FField0298);
  Stream.Write(FField0151, 12); Stream.Write(FField0848, 12);
  Flag := FField0957; Stream.Write(Flag, 1);
  Stream.Write(FField0302, 1); Stream.Write(FField0242, 1);
  Stream.Write(FField0497, 4); Stream.Write(FField0498, 4);
  Flag := FField0302; Stream.Write(Flag, 1);
  Flag := FField0506; Stream.Write(Flag, 1);
  Stream.Write(FRestrictInfo, 36); Stream.Write(FElasticInfo, 56);
  Stream.Write(FHeightTarget, 4);
end;


procedure TXCamera.Sub_004CB948(Sender: TOSWCoordinates);
begin
  inherited Sub_004CB948(Sender);
  Sub_007A8FDC;
end;

procedure TXCamera.Sub_007AB56C(Value: Single);
var T, D, R: Single;
begin
  if Value < FRestrictInfo.Member1075 then Value := FRestrictInfo.Member1075
  else if Value > FRestrictInfo.SphereLength then Value := FRestrictInfo.SphereLength;
  if FField0322 then
  begin
    if FElasticTargetObject = nil then
      D := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2])
    else
      D := FElasticTargetObject.Position.Y;
    T := (Value - FRestrictInfo.Member1075) / (FRestrictInfo.SphereLength - FRestrictInfo.Member1075);
    R := Sub_004A2B6C(FRestrictInfo.Member1075 + D, FField0782, T);
    FField0223 := R;
  end;
  FElasticDistance := Value;
  FField0244 := FField0244 + [4];
end;

procedure TXCamera.Sub_007AB648(const Value: TXCameraRestrictInfo);
begin
  FRestrictInfo := Value;
  if FElasticDistance < FRestrictInfo.Member1075 then
    FElasticDistance := FRestrictInfo.Member1075
  else if FElasticDistance > FRestrictInfo.SphereLength then
    FElasticDistance := FRestrictInfo.SphereLength;
  if FHeightTarget < FRestrictInfo.MinTargetHeight then
    FHeightTarget := FRestrictInfo.MinTargetHeight;
end;

procedure TXCamera.Sub_007AB6BC;
begin
  FField0609 := False;
  FField0508 := 0;
  FField0507 := 0;
  FElasticDistance := Sub_004A31C8(Position.X, Position.Z);
end;

procedure TXCamera.Sub_007AB6F0;
begin
  if FField0322 then FField0609 := False;
end;

procedure TXCamera.Sub_007AB704(Values: TOSWParserStruct);
var Section: TOSWParserStruct;
begin
  if Values <> nil then
  begin
    Section := Values.Sub_008959F8('RestrictInfo');
    if Section <> nil then
    begin
      FHeightTarget := Section.Sub_00896B1C('HeightTarget', 0.10000000149011612);
      FRestrictInfo.MinTargetHeight := Section.Sub_00896B1C('HeightTargetMin', 0.10000000149011612);
      FRestrictInfo.SphereHeight := Section.Sub_00896B1C('SphereHeight', 10.0);
      FRestrictInfo.Member1074 := Section.Sub_00896B1C('SphereHeightMin', 0.5);
      FRestrictInfo.SphereLength := Section.Sub_00896B1C('SphereLength', 10.0);
      FRestrictInfo.Member1075 := Section.Sub_00896B1C('SphereLengthMin', 1.0);
    end;
    Section := Values.Sub_008959F8('ElasticInfo');
    if Section <> nil then
    begin
      FElasticInfo.MoveVelocity := Section.Sub_00896B1C('MoveVelocity', 1.0);
      FElasticInfo.HeightVelocityFactor := Section.Sub_00896B1C('HeightVelocityFactor', 0.0);
      FElasticInfo.RotationVelocity := Section.Sub_00896B1C('RotationVelocity', 0.20000000298023224);
      FElasticInfo.TargetOffset := Section.Sub_00896B1C('TargetOffset', -0.20000000298023224);
      FElasticInfo.CameraOffset := Section.Sub_00896B1C('CameraOffset', 2.0);
      FElasticInfo.IntervalTime := Section.Sub_00896A8C('IntervalTime', 500);
      FElasticInfo.StepTimeMove := Section.Sub_00896B1C('StepTimeMove', 0.05000000074505806);
      FElasticInfo.StepTimeMoveDirection := Section.Sub_00896B1C('StepTimeMoveDirection', 0.05000000074505806);
      FElasticInfo.StepTimeMoveAccel := Section.Sub_00896B1C('StepTimeMoveAccel', 0.05000000074505806);
      FElasticInfo.StepTimeMoveDecel := Section.Sub_00896B1C('StepTimeMoveDecel', 0.05000000074505806);
      FElasticInfo.StepTimeRotation := Section.Sub_00896B1C('StepTimeRotation', 0.05000000074505806);
      FElasticInfo.StepTimeTargetRaycast := Section.Sub_00896B1C('StepTimeTargetRaycast', 0.05000000074505806);
      FElasticInfo.StepTimeCameraRaycast := Section.Sub_00896B1C('StepTimeCameraRaycast', 0.05000000074505806);
      FElasticInfo.StepTimeCameraDistance := Section.Sub_00896B1C('StepTimeCameraDistance', 0.05000000074505806);
    end;
    Section := Values.Sub_008959F8('FreeRotationInfo');
    if Section <> nil then
    begin
      FFreeRotationInfo.MinHeightMinAngle := Section.Sub_00896B1C('MinHeightMinAngle', -20.0);
      FFreeRotationInfo.MinHeightMaxAngle := Section.Sub_00896B1C('MinHeightMaxAngle', 80.0);
      FFreeRotationInfo.MaxHeightMinAngle := Section.Sub_00896B1C('MaxHeightMinAngle', -60.0);
      FFreeRotationInfo.MaxHeightMaxAngle := Section.Sub_00896B1C('MaxHeightMaxAngle', 40.0);
      FFreeRotationInfo.AngleLerpPower := Section.Sub_00896B1C('AngleLerpPower', 0.30000001192092896);
      FFreeRotationInfo.MinDistToTargetObject := Section.Sub_00896B1C('MinDistToTargetObject', 4.0);
      FFreeRotationInfo.MaxDistToTargetObject := Section.Sub_00896B1C('MaxDistToTargetObject', 10.0);
      FFreeRotationInfo.MaxHeightLerpFactor := Section.Sub_00896B1C('MaxHeightLerpFactor', 0.10000000149011612);
    end;
    FBounded := Values.Sub_008967B4('Bounded', False);
    FDistToGroups := Values.Sub_00896B1C('DistToGroups', 10.0);
    FMinFocalLength := Values.Sub_00896B1C('MinFocalLength', 30.0);
    FMaxFocalLength := Values.Sub_00896B1C('MaxFocalLength', 50.0);
    FFocalLengthPower := Values.Sub_00896B1C('FocalLengthPower', 0.5);
    Sub_007AC1F4(Values.Sub_008967B4('FreeRotationMode', False));
    Sub_007AE9D0(Values.Sub_008967B4('ElasticTargetRaycastMode', True));
    Sub_007AE994(Values.Sub_008967B4('ElasticCameraRaycastMode', True));
    FPowerDOF := Values.Sub_00896B1C('PowerDOF', 0.5);
    FMinLengthDOF := Values.Sub_00896B1C('MinLengthDOF', 128.0);
    FMaxLengthDOF := Values.Sub_00896B1C('MaxLengthDOF', 128.0);
    FMinNearDOF := Values.Sub_00896B1C('MinNearDOF', 256.0);
    FMaxNearDOF := Values.Sub_00896B1C('MaxNearDOF', 256.0);
    FMinFarDOF := Values.Sub_00896B1C('MinFarDOF', 256.0);
    FMaxFarDOF := Values.Sub_00896B1C('MaxFarDOF', 256.0);
    FField0241 := Values.Sub_008967B4('DynFogDepth', False);
    FDynFogStart := Values.Sub_00896B1C('DynFogStart', 1.0);
    FDynFogEnd := Values.Sub_00896B1C('DynFogEnd', 1.0);
    FDynFogDensity := Values.Sub_00896B1C('DynFogDensity', 1.0);
    FDynFogPower := Values.Sub_00896B1C('DynFogPower', 0.5);
    FDynFogOffset := Values.Sub_00896B1C('DynFogOffset', 0.0);
    FocalLength := Sub_004A6E64(FocalLength, FMinFocalLength, FMaxFocalLength);
  end;
end;

procedure TXCamera.Sub_007AC124(Value: Boolean);
begin
  if Value <> FField0100 then
  begin
    FField0300 := Position.Sub_00890D28;
    FField0100 := Value;
    if FField0100 then
    begin
      Sub_007AB6BC;
      FField0244 := FField0244 - [8];
      Sub_007AC1F4(FField0322);
    end;
  end;
end;

function TXCamera.Sub_007AC19C(X, Z: Single): Single;
begin
  Result := (Sin(Sub_004A31C8(X, Z) * (Pi / 2) / FRestrictInfo.SphereLength - (Pi / 2)) + 1) *
    FRestrictInfo.SphereHeight;
end;

procedure TXCamera.Sub_007AC1F4(Value: Boolean);
var U, T: Single; V1, V2, V3: TAffineVector;
begin
  FField0322 := Value;
  if FField0100 and FField0322 then
  begin
    V1 := TargetObject.Position.Sub_00890D28;
    V2 := Position.Sub_00890D28;
    Sub_007AE2A4(V1, V2);
    TargetObject.Position.Sub_00890D00(V1);
    Position.Sub_00890D00(V2);
    T := Sub_007AF50C(FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]);
    FMaxTargetHeight := T + FRestrictInfo.SphereLength;
    FField0782 := FMaxTargetHeight;
    V3 := TargetObject.Position.Sub_00890D28;
    FField1028 := Sub_007AC51C(V3);
    U := Sub_004A6410(FField1028, FFreeRotationInfo.AngleLerpPower);
    FField0602 := Sub_004A2B6C(FFreeRotationInfo.MinHeightMinAngle, FFreeRotationInfo.MaxHeightMinAngle, U);
    FField0601 := Sub_004A2B6C(FFreeRotationInfo.MinHeightMaxAngle, FFreeRotationInfo.MaxHeightMaxAngle, U);
    FElasticDistance := FTargetPosition[1] - T;
    FPitchAngle := Sub_007AC3A4;
    V3 := Position.Sub_00890D28;
    FCameraPosition := V3;
    Sub_007AC46C;
    Position.Sub_00890D00(FCameraPosition);
    FField0244 := FField0244 - [4];
  end;
end;

function TXCamera.Sub_007AC3A4: Single;
var S, C: Single; D, H: TAffineVector;
begin
  D := Sub_004A3564(Position.Sub_00890D28);
  H := D;
  H[1] := 0;
  Sub_004A328C(D);
  Sub_004A328C(H);
  S := Sub_004A6AF8(D[1]) * Sub_004A31FC(Sub_004A2A60(D, H));
  C := Sub_004A29D0(D, H);
  Result := Sub_004A6520(Sub_0050DBF0(S, C));
end;

procedure TXCamera.Sub_007AC46C;
var T: Extended;
begin
  if FPitchAngle > FField0601 then
  begin
    T := Sub_004A64B8(FPitchAngle - FField0601);
    Sub_004A3A84(FCameraPosition, FField0384, -T);
    FPitchAngle := FField0601;
  end
  else if FPitchAngle < FField0602 then
  begin
    T := Sub_004A64B8(FField0602 - FPitchAngle);
    Sub_004A3A84(FCameraPosition, FField0384, T);
    FPitchAngle := FField0602;
  end;
end;

function TXCamera.Sub_007AC51C(const V: TAffineVector): Single;
var Y, Height: Single;
begin
  if V[1] > FField0782 then Result := 1
  else
  begin
    Height := Sub_007AF50C(V[0], V[2]); Y := V[1] - Height;
    Result := (Y - FRestrictInfo.Member1075) / (FField0782 - FRestrictInfo.Member1075 - Height);
    Result := Sub_004A6E64(Result, 0, 1);
  end;
end;

procedure TXCamera.Sub_007AC598(A, B: Single);
var C, D: TAffineVector;
begin
  if FElasticTargetObject <> nil then
  begin
    D := Position.Sub_00890D28;
    D[1] := 0;
    Sub_004A328C(D);
    Sub_004A35D4(D, -FField0847);
    C := Sub_004A2338(TargetObject.Position.Sub_00890D28, D);
    Sub_004CE6A4(A, B);
    FPitchAngle := Sub_007AC3A4;
    FCameraPosition := Position.Sub_00890D28;
    Sub_007AC46C;
    Position.Sub_00890D00(FCameraPosition);
    D := Position.Sub_00890D28;
    D[1] := 0;
    Sub_004A328C(D);
    Sub_004A35D4(D, -FField0847);
    TargetObject.Position.Sub_00890D00(Sub_004A2504(C, D));
  end
  else
  begin
    Sub_004CE6A4(A, B);
    FPitchAngle := Sub_007AC3A4;
    FCameraPosition := Position.Sub_00890D28;
    Sub_007AC46C;
    Position.Sub_00890D00(FCameraPosition);
  end;
end;

{ the groups collection of a player (+$30) and one group of it }
function PlayerGroups(Player: TObject): TCollection;
begin
  Result := TXPlayer(Player).FGroups; // PORT: TXPlayer field at +$30 (a TCollection of TXGroup)
end;

function GroupAt(Groups: TCollection; Index: Integer): TXGroup;
begin
  Result := TXGroups(Groups).Sub_007C00F0(Index);
end;

procedure TXCamera.Sub_007AC700;
var First, Next, Current, Zone: TXGroup; Distance, Dot, MinX, MaxDot: Single; I, J: Integer;
  Root, Scene: TObject; Pos, Dir: TAffineVector;
begin
  FBoundary.Sub_004A96C4; MinX := 3.4E38;
  if (FField0139 <> nil) and (PlayerGroups(FField0139) <> nil) then
  begin
    Root := FField0139;
    Current := nil;
    for I := TXPlayer(Root).Sub_0078EB70 - 1 downto -1 do
    begin
      if I = -1 then Scene := FField0139 else Scene := TXPlayer(Root).Sub_0078E380(I);
      for J := 0 to PlayerGroups(Scene).Count - 1 do
      begin
        if GroupAt(PlayerGroups(Scene), J).FEnabled and (GroupAt(PlayerGroups(Scene), J).FTagControl <> 8) then
        begin
          Zone := GroupAt(PlayerGroups(Scene), J); Zone.Sub_007B3C28;
          if Zone.FPosition[0] < MinX then begin Current := Zone; MinX := Current.FPosition[0]; end;
        end;
      end;
    end;
    if Current <> nil then
    begin
      First := Current; Pos := First.FPosition; Pos[1] := 0; FBoundary.Sub_004A9C10(Pos);
      Next := nil; Dir := ZVector;
      while Next <> First do
      begin
        MaxDot := -1.1; Pos := Current.FPosition; Distance := 0;
        for I := TXPlayer(Root).Sub_0078EB70 - 1 downto -1 do
        begin
          if I = -1 then Scene := FField0139 else Scene := TXPlayer(Root).Sub_0078E380(I);
          for J := 0 to PlayerGroups(Scene).Count - 1 do
          begin
            if GroupAt(PlayerGroups(Scene), J).FEnabled and (GroupAt(PlayerGroups(Scene), J).FTagControl <> 8) then
            begin
              Zone := GroupAt(PlayerGroups(Scene), J);
              if Zone <> Current then
              begin
                if Sub_0050FD4C(Zone.FPosition, Pos) then Dot := 0
                else Dot := Sub_004A3528(Dir, Sub_004A2504(Zone.FPosition, Pos));
                if Dot - MaxDot > -0.000001 then
                begin
                  if Abs(Dot - MaxDot) > 0.000001 then
                  begin
                    Next := Zone; Distance := Sub_004A31FC(Sub_004A2504(Next.FPosition, Pos)); MaxDot := Dot;
                  end
                  else if Sub_004A31FC(Sub_004A2504(Zone.FPosition, Pos)) > Distance then
                  begin
                    Distance := Sub_004A31FC(Sub_004A2504(Zone.FPosition, Pos)); Next := Zone;
                  end;
                end;
              end;
            end;
          end;
        end;
        if Next <> nil then
        begin
          if Sub_0050FD4C(Next.FPosition, Current.FPosition) then Dir := XVector
          else Dir := Sub_004A3308(Sub_004A2504(Next.FPosition, Current.FPosition));
          Current := Next;
          if Current <> First then begin Pos := Current.FPosition; Pos[1] := 0; FBoundary.Sub_004A9C10(Pos); end;
        end
        else Break;
      end;
    end;
  end;
end;

procedure TXCamera.Sub_007ACAF4;
var List: TAffineVectorList; I, N: Integer; Len, D: Single;
  Segment, Normal, Point, Center, Start, Prev, Corner, NextDir, PrevDir, Bisector: TAffineVector;
begin
  List := FBoundary; D := FDistToGroups;
  if List.Count >= 1 then
  begin
    if List.Count = 1 then
    begin
      Center := List.Sub_004A9D98(0); FBoundary.Sub_004A96C4;
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(XVector, D), Sub_004A368C(ZVector, D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(XVector, D), Sub_004A368C(ZVector, -D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(XVector, -D), Sub_004A368C(ZVector, -D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(XVector, -D), Sub_004A368C(ZVector, D)));
      FBoundary.Sub_004A9C10(Point);
    end
    else if List.Count = 2 then
    begin
      Segment := Sub_004A2504(List.Sub_004A9D98(0), FBoundary.Sub_004A9D98(1)); Sub_004A328C(Segment);
      Normal := Sub_004A3C30(Segment, Pi / 2);
      Len := Sub_005103E0(FBoundary.Sub_004A9D98(0), FBoundary.Sub_004A9D98(1)); Len := Len / 2 + D;
      Center := Sub_004A27D0(FBoundary.Sub_004A9D98(0), FBoundary.Sub_004A9D98(1), 0.5, 0.5); FBoundary.Sub_004A96C4;
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(Segment, Len), Sub_004A368C(Normal, D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(Segment, Len), Sub_004A368C(Normal, -D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(Segment, -Len), Sub_004A368C(Normal, -D)));
      FBoundary.Sub_004A9C10(Point);
      Point := Sub_004A2338(Center, Sub_004A2338(Sub_004A368C(Segment, -Len), Sub_004A368C(Normal, D)));
      FBoundary.Sub_004A9C10(Point);
    end
    else
    begin
      N := List.Count; Point := NullVector;
      for I := 0 to N - 1 do
      begin
        Start := FBoundary.Sub_004A9D98(I);
        NextDir := Sub_004A2504(FBoundary.Sub_004A9D98((I + 1) mod N), FBoundary.Sub_004A9D98(I)); NextDir[1] := 0;
        Sub_004A328C(NextDir); Normal := Sub_004A3C30(NextDir, -Pi / 2);
        Start := Sub_004A2338(Start, Sub_004A368C(Normal, D));
        Prev := FBoundary.Sub_004A9D98((I + N - 1) mod N);
        PrevDir := Sub_004A2504(FBoundary.Sub_004A9D98(I), FBoundary.Sub_004A9D98((I + N - 1) mod N)); PrevDir[1] := 0;
        Sub_004A328C(PrevDir); Normal := Sub_004A3C30(PrevDir, -Pi / 2);
        Prev := Sub_004A2338(Prev, Sub_004A368C(Normal, D));
        if Sub_004A29D0(NextDir, PrevDir) > 0 then
        begin
          Sub_0050E24C(Point[0], Point[2], Start[0], Start[2], Start[0] + NextDir[0], Start[2] + NextDir[2],
            Prev[0], Prev[2], Prev[0] + PrevDir[0], Prev[2] + PrevDir[2]);
          FBoundary.Sub_004A9C10(Point);
        end
        else
        begin
          Corner := FBoundary.Sub_004A9D98(I); Bisector := Sub_004A2338(NextDir, PrevDir);
          if Sub_004A31FC(Bisector) > 0.000001 then Sub_004A328C(Bisector)
          else Bisector := Sub_004A3C30(NextDir, -Pi / 2);
          Normal := Sub_004A3C30(Bisector, -Pi / 2); Corner := Sub_004A2338(Corner, Sub_004A368C(Normal, D));
          Sub_0050E24C(Point[0], Point[2], Prev[0], Prev[2], Prev[0] + PrevDir[0], Prev[2] + PrevDir[2],
            Corner[0], Corner[2], Corner[0] + Bisector[0], Corner[2] + Bisector[2]);
          FBoundary.Sub_004A9C10(Point);
          Sub_0050E24C(Point[0], Point[2], Start[0], Start[2], Start[0] + NextDir[0], Start[2] + NextDir[2],
            Corner[0], Corner[2], Corner[0] + Bisector[0], Corner[2] + Bisector[2]);
          FBoundary.Sub_004A9C10(Point);
        end;
      end;
      FBoundary.Sub_004A9728(0, N);
    end;
  end;
end;

function TXCamera.Sub_007AD3B8: TAffineVector;
var N, I: Integer; MinDistance: Single; Closest, Start, Finish, Center, Pos, Nearest, GroundPoint, Dir: TAffineVector;
begin
  Result := FTargetPosition; N := FBoundary.Count;
  if N > 0 then
  begin
    Pos := FTargetPosition; GroundPoint := Pos; GroundPoint[1] := 0; Center := NullVector;
    Nearest := NullVector; Dir := NullVector;
    for I := 0 to N - 1 do Sub_004A23F8(Center, FBoundary.Sub_004A9D98(I));
    Sub_004A35D4(Center, 1 / N);
    if not Sub_00510A48(FBoundary, Pos) then
    begin
      MinDistance := 3.4E38;
      for I := 0 to N - 1 do
      begin
        Start := FBoundary.Sub_004A9D98(I); Finish := FBoundary.Sub_004A9D98((I + 1) mod N);
        Closest := Sub_004A5A20(GroundPoint, Start, Finish);
        if Sub_005103E0(GroundPoint, Closest) < MinDistance then
        begin
          MinDistance := Sub_005103E0(GroundPoint, Closest); Nearest := Closest; Dir := Sub_004A2504(Start, Finish);
        end;
      end;
      Sub_004A3B9C(Dir, -Pi / 2); Nearest := Sub_004A2338(Nearest, Sub_004A368C(Dir, FField0138));
      Pos[0] := Nearest[0]; Pos[2] := Nearest[2]; Result := Pos;
    end;
  end;
end;

procedure TXCamera.Sub_007AD5D8(const Start: TAffineVector; var Dest: TAffineVector);
var X, Z, BestDistance: Single; N, I: Integer; Unused, Point, Chosen, EdgeA, EdgeB, Side: TAffineVector;
begin
  if FBoundary.Count > 0 then
  begin
    N := FBoundary.Count;
    if not Sub_00510A48(FBoundary, Dest) then
    begin
      if Sub_00510A48(FBoundary, Start) then
      begin
        X := 0; Z := 0;
        for I := 0 to N - 1 do
        begin
          EdgeA := FBoundary.Sub_004A9D98(I);
          EdgeB := FBoundary.Sub_004A9D98((I + 1) mod N);
          if Sub_0050DFF8(X, Z, EdgeA[0], EdgeA[2], EdgeB[0], EdgeB[2], Start[0], Start[2], Dest[0], Dest[2]) then
          begin
            Sub_004A2170(Chosen, X, 0, Z);
            Side := Sub_004A2504(EdgeA, EdgeB);
            Sub_004A3B9C(Side, -Pi / 2);
            Chosen := Sub_004A2338(Chosen, Sub_004A368C(Side, FField0138));
            Dest[0] := Chosen[0]; Dest[2] := Chosen[2]; Exit;
          end;
        end;
      end
      else
      begin
        BestDistance := 3.4E38; Chosen := Dest;
        for I := 0 to N - 1 do
        begin
          EdgeA := FBoundary.Sub_004A9D98(I);
          EdgeB := FBoundary.Sub_004A9D98((I + 1) mod N);
          Sub_004A5B0C(Start, Dest, EdgeA, EdgeB, Unused, Point);
          if Sub_004A5AD4(Point, Start, Dest) < BestDistance then
          begin
            BestDistance := Sub_004A5AD4(Point, Start, Dest); Chosen := Point;
          end;
        end;
        Dest := Chosen;
      end;
    end;
  end;
end;

procedure TXCamera.Sub_007AD7E0;
begin
  FBoundary.Sub_004A96C4; Sub_007AC700; Sub_007ACAF4;
end;

procedure TXCamera.Sub_007AD800(const Start, Dest: TAffineVector);
var Factor, Shaped: Single; V, D: TAffineVector;
begin
  V := Sub_004A2504(FTargetPosition, Start); V[1] := 0;
  D := Sub_004A2504(Dest, Start); D[1] := 0;
  if Sub_004A31FC(D) > 0.000001 then
  begin
    Factor := Sub_004A31FC(V) / Sub_004A31FC(D); Factor := Sub_004A6E64(Factor, 0, 1);
    if FDynamicFocalLength or FField0957 or FField0506 then
    begin
      Shaped := Sub_004A6410(Factor, FFocalLengthPower); FocalLength := Sub_004A2B6C(FField0796, FField0247, Shaped);
    end;
    if FDynamicDOF then
    begin
      Shaped := Sub_004A6410(Factor, FPowerDOF); FField0423 := Sub_004A2B6C(FField0797, FField0248, Shaped);
      FField0524 := Sub_004A2B6C(FField0798, FField0249, Shaped); FField0279 := Sub_004A2B6C(FField0795, FField0246, Shaped);
    end;
  end
  else
  begin
    if FDynamicFocalLength or FField0957 or FField0506 then FocalLength := FField0247;
    if FDynamicDOF then begin FField0423 := FField0248; FField0524 := FField0249; FField0279 := FField0246; end;
  end;
end;

procedure TXCamera.Sub_007AD9B4;
var Y, Low, High, Height, Factor, Shaped: Single;
begin
  if not FField0957 and not FField0506 then
  begin
    if not FField0230 then
    begin
      if FField0322 then
      begin
        Height := Sub_007AF50C(FTargetPosition[0], FTargetPosition[2]);
        Y := FTargetPosition[1]; Low := Height + FRestrictInfo.Member1075; High := FField0782;
      end
      else
      begin
        Height := Sub_007AF50C(FTargetPosition[0] + FCameraPosition[0], FTargetPosition[2] + FCameraPosition[2]);
        Y := FCameraPosition[1] + FTargetPosition[1]; Low := Height + FRestrictInfo.Member1074;
        High := Height + FRestrictInfo.SphereHeight;
      end;
      if Low < High then
      begin
        Y := Sub_004A6E64(Y, Low, High); Factor := (Y - Low) / (High - Low);
        if FDynamicFocalLength then
        begin
          Shaped := Sub_004A6410(Factor, FFocalLengthPower);
          FocalLength := Sub_004A2B6C(FMinFocalLength, FMaxFocalLength, Shaped);
        end;
        if FDynamicDOF then
        begin
          Shaped := Sub_004A6410(Factor, FPowerDOF); FField0423 := Sub_004A2B6C(FMinLengthDOF, FMaxLengthDOF, Shaped);
          FField0524 := Sub_004A2B6C(FMinNearDOF, FMaxNearDOF, Shaped);
          FField0279 := Sub_004A2B6C(FMinFarDOF, FMaxFarDOF, Shaped);
        end;
      end
      else
      begin
        if FDynamicFocalLength then FocalLength := FMaxFocalLength;
        if FDynamicDOF then begin FField0423 := FMaxLengthDOF; FField0524 := FMaxNearDOF; FField0279 := FMaxFarDOF; end;
      end;
      FField0796 := -1; FField0247 := -1; FField0797 := -1; FField0248 := -1;
      FField0798 := -1; FField0249 := -1; FField0795 := -1; FField0246 := -1;
    end;
  end
  else
  begin
    if FField0957 then Sub_007AD800(FField0845, FField0848);
    if FField0506 then
      Sub_007AD800(Sub_004A2144(FField0502, 0, FField0503), Sub_004A2144(FField0497, 0, FField0498));
  end;
end;

procedure TXCamera.Sub_007ADC74(const TargetStart, TargetDest, RelativeStart, RelativeDest: TAffineVector);

  procedure Range(const T, R: TAffineVector; Elastic: Boolean; var Focal, LenDOF, NearDOF, FarDOF: Single);
  var Height, Y, Low, High, Factor, Shaped: Single;
  begin
    if Elastic then
    begin
      Height := Sub_007AF50C(T[0], T[2]);
      Low := Height + FRestrictInfo.Member1075;
      High := Height + FRestrictInfo.SphereLength;
      Y := T[1];
    end
    else
    begin
      Height := Sub_007AF50C(T[0] + R[0], T[2] + R[2]);
      Low := Height + FRestrictInfo.Member1074;
      High := Height + FRestrictInfo.SphereHeight;
      Y := T[1] + R[1];
    end;
    if Low < High then
    begin
      Y := Sub_004A6E64(Y, Low, High); Factor := (Y - Low) / (High - Low);
      Shaped := Sub_004A6410(Factor, FFocalLengthPower);
      Focal := Sub_004A2B6C(FMinFocalLength, FMaxFocalLength, Shaped);
      Shaped := Sub_004A6410(Factor, FPowerDOF);
      LenDOF := Sub_004A2B6C(FMinLengthDOF, FMaxLengthDOF, Shaped);
      NearDOF := Sub_004A2B6C(FMinNearDOF, FMaxNearDOF, Shaped);
      FarDOF := Sub_004A2B6C(FMinFarDOF, FMaxFarDOF, Shaped);
    end
    else
    begin
      Focal := FMaxFocalLength; LenDOF := FMaxLengthDOF; NearDOF := FMaxNearDOF; FarDOF := FMaxFarDOF;
    end;
  end;

begin
  { start values first, then destination values, as in the original }
  Range(TargetStart, RelativeStart, FField0322, FField0796, FField0797, FField0798, FField0795);
  Range(TargetDest, RelativeDest, FField0322, FField0247, FField0248, FField0249, FField0246);
end;

procedure TXCamera.Sub_007AE178;
var S: Single; V, Q: TAffineVector;
begin
  if FField0847 > 0 then
  begin
    V := FCameraPosition;
    V[1] := 0;
    Sub_004A328C(V);
    Q := Sub_004A368C(V, -FField0847);
    FTargetPosition := Sub_004A2338(FTargetPosition, Q);
    S := Sub_004A2B6C(FFreeRotationInfo.MinDistToTargetObject, FFreeRotationInfo.MaxDistToTargetObject, FField1028);
    Q := Sub_004A368C(V, -S);
    FTargetPosition := Sub_004A2504(FTargetPosition, Q);
    FField0847 := S;
  end
  else
    FField0847 := Sub_004A2B6C(FFreeRotationInfo.MinDistToTargetObject, FFreeRotationInfo.MaxDistToTargetObject,
      FField1028);
end;

procedure TXCamera.Sub_007AE2A4(var Target, Relative: TAffineVector);
var Sum, Temp: TAffineVector;
begin
  Sum := Sub_004A2338(Target, Relative);
  Temp := Relative; Sub_004A328C(Temp); Sub_004A35D4(Temp, 0.1); Relative := Temp;
  Target := Sub_004A2504(Sum, Relative);
end;

procedure TXCamera.Sub_007AE320(B1: Boolean; A: PSingle; var C, D: Single);

  function SegmentHit(var X, Z: Single; const P0, P1: TAffineVector; const LAC: array of TAffineVector): Boolean;
  var I: Integer;
  begin
    Result := False;
    for I := 0 to 3 do
      if Sub_0050DFF8(X, Z, P0[0], P0[2], P1[0], P1[2], LAC[I][0], LAC[I][2],
        LAC[(I + 1) mod 4][0], LAC[(I + 1) mod 4][2]) then
      begin
        Result := True;
        Break;
      end;
  end;

var Cnt: Integer; L10, L14, W, H, R0, R1, R2: Single;
  L34, L40, L4C, L58, L64, L70, L7C: TAffineVector; LAC: array[0..3] of TAffineVector; B: Boolean;
  Corners: TXRenderFrustumCorners;
begin
  L10 := 0; L14 := 0;
  L34 := Sub_004A215C(Sub_004CA428);
  L40 := Sub_004A3564(Position.Sub_00890D28);
  L40[1] := 0;
  B := True;
  W := Sub_007A6240;
  H := Sub_007A6258;
  if Abs(L34[0]) > W * 0.5 then begin W := Abs(L34[0]) * 2; B := False; end;
  if Abs(L34[2]) > H * 0.5 then begin H := Abs(L34[2]) * 2; B := False; end;
  A^ := Sub_004A6BA4(W * 0.5, H * 0.5) + FDynFogOffset;
  if B then FFogDistance := A^;
  if Sub_004A31FC(L40) > 1E-6 then
    if B then
    begin
      Sub_004A2188(LAC[0], -W * 0.5, 0, -H * 0.5);
      Sub_004A2188(LAC[1], W * 0.5, 0, -H * 0.5);
      Sub_004A2188(LAC[2], W * 0.5, 0, H * 0.5);
      Sub_004A2188(LAC[3], -W * 0.5, 0, H * 0.5);
      Sub_004A328C(L40);
      L4C := Sub_004A2338(L34, Sub_004A368C(L40, H + W));
      if not B1 then
      begin
        if SegmentHit(L10, L14, L34, L4C, LAC) then
          FFogDistance := Sub_005103E0(L34, Sub_004A2144(L10, 0, L14));
      end
      else
      begin
        { the view corners of the render tree (GetRenderTree+$C4 -> +$174, vectors at +$64..+$B8) }
        Corners := Sub_FrustumCorners(TXProject(CameraList.FProject).GetRenderTree);
        L58 := Sub_004A27D0(Corners.V64, Corners.V94, 0.5, 0.5);
        L64 := Sub_004A27D0(Corners.V70, Corners.VA0, 0.5, 0.5);
        L70 := Sub_004A27D0(Corners.V88, Corners.VB8, 0.5, 0.5);
        L7C := Sub_004A27D0(Corners.V7C, Corners.VAC, 0.5, 0.5);
        L40 := Sub_004A2504(L64, L58);
        L40[1] := 0;
        Sub_004A328C(L40);
        L64 := Sub_004A2338(L58, Sub_004A368C(L40, H + W));
        L40 := Sub_004A2504(L7C, L70);
        L40[1] := 0;
        Sub_004A328C(L40);
        L7C := Sub_004A2338(L70, Sub_004A368C(L40, H + W));
        Cnt := 0;
        R0 := 0;
        if SegmentHit(L10, L14, L58, L64, LAC) then
        begin
          R0 := Sub_005103E0(L58, Sub_004A2144(L10, 0, L14));
          FFogDistance := Sub_004A6B7C(FFogDistance, R0);
          Inc(Cnt);
        end;
        R1 := 0;
        if SegmentHit(L10, L14, L70, L7C, LAC) then
        begin
          R1 := Sub_005103E0(L70, Sub_004A2144(L10, 0, L14));
          FFogDistance := Sub_004A6B7C(FFogDistance, R1);
          Inc(Cnt);
        end;
        R2 := 0;
        if SegmentHit(L10, L14, L34, L4C, LAC) then
        begin
          R2 := Sub_005103E0(L34, Sub_004A2144(L10, 0, L14));
          FFogDistance := Sub_004A6B7C(FFogDistance, R2);
          Inc(Cnt);
        end;
        FFogDistance := (R0 + R1 + R2 + FFogDistance) / (Cnt + 1);
      end;
    end;
  C := Sub_004A6E64(FFogDistance + FDynFogOffset, 0, A^);
  D := Sub_004A6410((A^ - C) / A^, FDynFogPower);
end;

procedure TXCamera.Sub_007AE994(Value: Boolean);
begin
  if Value then FField0244 := FField0244 + [6] else FField0244 := FField0244 - [6];
end;

procedure TXCamera.Sub_007AE9D0(Value: Boolean);
begin
  if Value then
  begin
    FField0244 := FField0244 + [5];
    Exit;
  end;
  FField0244 := FField0244 - [5];
end;

procedure TXCamera.Sub_007AEA0C(const FileName: String);
var L0: TOSWParserEx;
begin
  L0 := TOSWParserEx.Create;
  if L0.Sub_008990CC(FileName) then
    Sub_007AB704(L0.Sub_008990A4(0));
  L0.Free;
end;

procedure TXCamera.Sub_007AEA4C(Value: Boolean);
begin
  if Value then
  begin
    FField0244 := FField0244 + [3];
    Exit;
  end;
  FField0244 := FField0244 - [3];
end;

procedure TXCamera.Sub_007AEA88(Value: Boolean);
begin
  if Value then
  begin
    FField0244 := FField0244 + [9];
    Exit;
  end;
  FField0244 := FField0244 - [9];
end;

procedure TXCamera.Sub_007AEAC4(const Value: TAffineVector);
var S: Single;
begin
  S := Sub_004A3264(Value);
  if 0.000001 > S then Exit;
  FField0958 := Sub_004A368C(Value, 1.0 / Sqrt(S));
end;

function TXCamera.Sub_007AEB38: Single;
var L1, L2: TAffineVector;
begin
  L1 := TargetObject.Position.Sub_00890D28;
  L2 := Position.Sub_00890D28;
  Result := (L1[1] + L2[1]) - Sub_007AF50C(L1[0] + L2[0], L1[2] + L2[2]);
end;

procedure TXCamera.Sub_007AEB98(Value: PXCameraInfo);
var Height, Y, BaseHeight: Single; T, R: TAffineVector; Hit: TVector;
begin
  if Value <> nil then
  begin
    T := Sub_004A2144(Value^.TargetX, Value^.TargetY, Value^.TargetZ);
    R := Sub_004A2144(Value^.PosX, Value^.PosY, Value^.PosZ);
    if 7 in FField0244 then
    begin
      if T[0] + R[0] < FRestrictInfo.MinX then T[0] := FRestrictInfo.MinX - R[0];
      if T[0] + R[0] > FRestrictInfo.MaxX then T[0] := FRestrictInfo.MaxX - R[0];
      if T[2] + R[2] < FRestrictInfo.MinZ then T[2] := FRestrictInfo.MinZ - R[2];
      if T[2] + R[2] > FRestrictInfo.MaxZ then T[2] := FRestrictInfo.MaxZ - R[2];
    end;
    if 5 in FField0244 then
    begin
      Height := Sub_007AF50C(T[0], T[2]); Y := Height + FHeightTarget + FField0508; T[1] := Y;
      if Height + FRestrictInfo.MinTargetHeight > T[1] then T[1] := Height + FRestrictInfo.MinTargetHeight;
    end;
    BaseHeight := Sub_007AC19C(R[0], R[2]);
    if 6 in FField0244 then
    begin
      Height := Sub_007AF50C(T[0] + R[0], T[2] + R[2]) - T[1];
      Y := Height + BaseHeight + FField0507; R[1] := Y;
      if Height + FRestrictInfo.Member1074 > R[1] then R[1] := Height + FRestrictInfo.Member1074
      else if Height + FRestrictInfo.SphereHeight < R[1] then R[1] := Height + FRestrictInfo.SphereHeight;
      if Sub_007AF3B0(Height, Hit, T[0] + R[0], T[2] + R[2]) then
      begin
        Height := Height + 1; if T[1] + R[1] < Height then R[1] := Height - T[1];
      end;
    end
    else R[1] := BaseHeight;
    Value^.TargetX := T[0]; Value^.TargetY := T[1]; Value^.TargetZ := T[2];
    Value^.PosX := R[0]; Value^.PosY := R[1]; Value^.PosZ := R[2];
  end;
end;

procedure TXCamera.Sub_007AEDFC(Value: PXCameraInfo);
var Height: Single; T, R: TAffineVector;
begin
  if Value <> nil then
  begin
    T := Sub_004A2144(Value^.TargetX, Value^.TargetY, Value^.TargetZ);
    R := Sub_004A2144(Value^.PosX, Value^.PosY, Value^.PosZ);
    Sub_007AE2A4(T, R);
    if 7 in FField0244 then
    begin
      if T[0] + R[0] < FRestrictInfo.MinX then T[0] := FRestrictInfo.MinX - R[0];
      if T[0] + R[0] > FRestrictInfo.MaxX then T[0] := FRestrictInfo.MaxX - R[0];
      if T[2] + R[2] < FRestrictInfo.MinZ then T[2] := FRestrictInfo.MinZ - R[2];
      if T[2] + R[2] > FRestrictInfo.MaxZ then T[2] := FRestrictInfo.MaxZ - R[2];
    end;
    if 5 in FField0244 then
    begin
      Height := Sub_007AF50C(T[0], T[2]);
      if Height + FRestrictInfo.MinTargetHeight > T[1] then T[1] := Height + FRestrictInfo.MinTargetHeight;
    end;
    Value^.TargetX := T[0]; Value^.TargetY := T[1]; Value^.TargetZ := T[2];
    Value^.PosX := R[0]; Value^.PosY := R[1]; Value^.PosZ := R[2];
  end;
end;

procedure TXCamera.Sub_007AEF44(Value: TXGameObject);
var D: Single; V, W: TAffineVector; H: TObject; I: Integer;
begin
  if Value = FElasticTargetObject then Exit;
  if Value <> nil then
  begin
    if FBounded and (FField0139 <> nil) then
    begin
      H := Value.FOwnerPlayer;
      for I := TXPlayer(FField0139).Sub_0078EBD0 - 1 downto 0 do
        if H = TXPlayer(FField0139).Sub_0078E3A8(I) then Exit;
    end;
    Sub_007A60B8(False);
    Sub_007A5D44(False);
  end;
  FElasticTargetObject := Value;
  if FElasticTargetObject <> nil then
    FField0300 := Position.Sub_00890D28;
  if FBounded and (Value = nil) then
  begin
    V := Sub_007AD3B8;
    D := Sub_005103E0(FTargetPosition, V);
    if D > 1E-6 then
    begin
      FField0502 := FTargetPosition[0];
      FField0503 := FTargetPosition[2];
      W := Sub_004A2504(V, FTargetPosition);
      W[1] := 0;
      Sub_004A328C(W);
      V := Sub_004A2338(V, Sub_004A368C(W, FField0142));
      FField0497 := V[0];
      FField0498 := V[2];
      Sub_007A60B8(True);
    end;
  end;
end;

function TXCamera.Sub_007AF0DC: Single;
var V: TAffineVector;
begin
  V := Sub_004A2144(Position.X, 0, Position.Z);
  Result := Sub_004A67B8(Sub_004A3528(V, XVector));
end;

function TXCamera.Sub_007AF120: Single;
begin
  Result := Sub_004A31FC(Sub_004A2144(Position.X, 0, Position.Z));
end;

procedure TXCamera.Sub_007AF154(A: Single);
var V1, V2: TAffineVector;
begin
  V1 := Sub_004A3C30(XVector, A);
  FField0300[1] := 0;
  V2 := Sub_004A368C(V1, Sub_004A31FC(FField0300));
  FField0300 := V2;
  FField0300[1] := Sub_007AC19C(FField0300[0], FField0300[2]);
  FField0244 := FField0244 + [8];
end;

procedure TXCamera.Sub_007AF1E8(S: Single);
begin
  FField0300[1] := 0;
  FField0300 := Sub_004A368C(FField0300, S / Sub_004A31FC(FField0300));
  FField0300[1] := Sub_007AC19C(FField0300[0], FField0300[2]);
  FField0244 := FField0244 + [8];
end;

function TXCamera.Sub_007AF3B0(var Height: Single; var Hit: TVector; X, Z: Single): Boolean;
var Found: Boolean;

  { one ray cast from (X, top of the object's bounds, Z) straight down }
  procedure Probe(Obj: TXGameObject);
  var Start, Normal, Point: TVector; Abs3, Ext: TAffineVector; Radius: Single;
  begin
    Sub_004A21E8(Start, X, 1, Z, 1);
    Sub_004A21A0(Abs3, Obj.Sub_004CA218);
    Ext := Obj.FActor.Sub_00569C0C;
    Radius := Sub_004A6D94(Sub_004A3724(Abs3, Ext));
    Start[1] := Obj.Sub_004CA428[1] + Start[1] + Radius;
    if Obj.Sub_007CD1E0(Start, DownVector, @Point, @Normal) then
    begin
      if Point[1] > Height then
      begin
        Height := Point[1];
        Hit := Normal;
      end;
      Found := True;
    end;
  end;

  { 7AF270: the game objects below Obj (recursive) }
  procedure Sub_007AF270(Obj: TOSWBaseSceneObject);
  var J: Integer; Sub: TOSWBaseSceneObject;
  begin
    for J := 0 to Obj.Sub_004C9D90 - 1 do
    begin
      Sub := Obj.Sub_004C9D70(J);
      if Sub is TXGameObject then
      begin
        Probe(TXGameObject(Sub));
        Sub_007AF270(Sub);
      end;
    end;
  end;

var List: TPersistentObjectList; I: Integer; Child: TXSpaceChild; Obj: TXGameObject;
begin
  Found := False;
  Height := -3.4E38;
  List := TPersistentObjectList.Create;
  TXSpacePartition(TXProject(CameraList.FProject).GetSpacePartition).FilterDecalsAt(List, X, Z, 0.5);
  for I := 0 to List.Count - 1 do
  begin
    Child := TXSpaceChild(List.Sub_0089DF30(I));
    if Child.CameraCollision then
    begin
      Obj := TXGameObject(Child.SceneObject);
      Probe(Obj);
      Sub_007AF270(Obj);
    end;
  end;
  List.Free;
  Result := Found;
end;

function TXCamera.Sub_007AF50C(X, Z: Single): Single;
var Terrain: TXTerrain; Cell: TXWaterProxy;
begin
  Terrain := TXTerrain(TXProject(CameraList.FProject).GetTerrain);
  Result := Terrain.Sub_0080FFE0(X, -Z);
  // PORT: TXTerrain fields at +$C8 (terrain data), +$D4 and +$D8 (map width and height)
  Cell := TXWaterProxy(Terrain.FTerrainData.Sub_0082F214(Sub_004A6AA0(X) + Terrain.FWidth div 2,
    Sub_004A6AA0(Z) + Terrain.FHeight div 2));
  if Cell <> nil then
  begin
    if Cell.GetWaterOffset + Cell.Position.Y > Result then
      Result := Cell.GetWaterOffset + Cell.Position.Y;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXCameraList }

constructor TXCameraList.Create(AOwner: TOSWBaseSceneObject);
begin
  inherited Create;
  FSceneObject := AOwner;
  FMapW := 1;
  FMapH := 1;
  AOwner.Position.Sub_00890CA4(0, 0, 0);
  FMainCamera := TXCamera(AOwner.Sub_004C9EE4(TXCamera));
  FMainCamera.TargetObject := AOwner;
  FMainCamera.FOwner := Self;
  FSmoothingChange := True;
  FSmoothingTime := 3000;
  FDistToGroups := 30;
  Sub_007A9ED8(@FCurrentState);
  Sub_007A9ED8(@FPreviousState);
end;

function TXCameraList.Sub_007A9ED8(Value: PXCameraInfo): Boolean;
begin
  if Value <> nil then
  begin
    with Value^ do
    begin
      TargetX := 0; TargetY := 0; TargetZ := 0;
      PosX := 0; PosY := 12; PosZ := 6;
      DirX := 0; DirY := 0; DirZ := -1;
      UpX := 0; UpY := 1; UpZ := 0;
      FocalLength := 50; DepthOfView := 50; Member1078 := 1; Member1140 := 0.1;
      RelativeMarkQuarter := 0; Tracking := False; MoveToMarkObject := False; TurnToMarkObject := False;
      Member0536 := False;
      Member0535 := 1; TrackingOffsetX := 0; TrackingOffsetY := 1; TrackingOffsetZ := 0;
      Member0538 := ''; Member0537 := '';
    end;
    Result := True; Exit;
  end;
  Result := False;
end;

procedure TXCameraList.Sub_007A9F88;
begin
  Sub_007AA008;
  FMainCamera.Sub_007A5728;
  FMapW := 1;
  FMapH := 1;
  FSceneObject.Position.Sub_00890CA4(0.0, 0.0, 0.0);
  Sub_007A9ED8(@FCurrentState);
  Sub_007A9ED8(@FPreviousState);
end;

destructor TXCameraList.Destroy;
begin
  Sub_007AA008;
  inherited Destroy;
end;

procedure TXCameraList.Sub_007AA008;
var I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Dispose(PXCameraInfo(Items[I]));
    Delete(I);
  end;
  Clear;
end;

function TXCameraList.Sub_007AA044(const SearchName: ShortString): Integer;
var I: Integer; Value: PXCameraInfo;
begin
  Result := -1;
  for I := 0 to Count - 1 do
  begin
    Value := PXCameraInfo(Get(I));
    if (Value <> nil) and SameText(String(Value^.Name), String(SearchName)) then
    begin
      Result := I;
      Break;
    end;
  end;
end;

function TXCameraList.Sub_007AA0EC(const Name: ShortString): Integer;
var Value: PXCameraInfo;
begin
  if Sub_007AA044(Name) = -1 then
  begin
    New(Value); Sub_007A9ED8(Value); Value^.Name := Copy(Name, 1, 20); Add(Value); Result := Count - 1;
  end
  else Result := -1;
end;

function TXCameraList.Sub_007AA13C(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index <= Count - 1) then
  begin
    Dispose(PXCameraInfo(Get(Index))); Delete(Index); Result := True;
  end
  else Result := False;
end;

function TXCameraList.Sub_007AA178(const Name: ShortString): Boolean;
var Index: Integer;
begin
  Index := Sub_007AA044(Name);
  if Index > -1 then begin Sub_007AA13C(Index); Result := True; end
  else Result := False;
end;

function TXCameraList.Sub_007AA198(const Name: ShortString): PXCameraInfo;
var Index: Integer;
begin
  Index := Sub_007AA044(Name);
  if Index > -1 then Result := PXCameraInfo(Get(Index)) else Result := @FCurrentState;
end;

function TXCameraList.Sub_007AA1B8(Index: Integer): PXCameraInfo;
begin
  if (Index >= 0) and (Index < Count) then Result := PXCameraInfo(Get(Index))
  else Result := @FCurrentState;
end;

function TXCameraList.Sub_007AA1CC(Source, Dest: PXCameraInfo): Boolean;
var Name: TCamString;
begin
  if (Source <> nil) and (Dest <> nil) then
  begin
    Name := Dest^.Name; Dest^ := Source^; Dest^.Name := Name; Result := True;
  end
  else Result := False;
end;

function TXCameraList.Sub_007AA210(const Name: ShortString): Boolean;
var L0: Integer;
begin
  L0 := Sub_007AA044(Name);
  if L0 > -1 then
  begin
    Result := Sub_007AA23C(PXCameraInfo(Get(L0)));
    Exit;
  end;
  Result := False;
end;

{ the coordinates of a TOSWCoordinates as a homogeneous point (scene positions keep W = 1) }
function CoordsVector(C: TOSWCoordinates): TVector;
begin
  Result := Sub_004A2224(C.X, C.Y, C.Z);
end;

function TXCameraList.Sub_007AA23C(Value: PXCameraInfo): Boolean;
var FocalLength: Single; OldTarget, OldRelative: TVector; Target, Relative: TAffineVector; View: TXCamera;
begin
  if Value <> nil then
  begin
    FillChar(OldTarget, SizeOf(OldTarget), 0); FillChar(OldRelative, SizeOf(OldRelative), 0);
    if FSmoothingChange then
    begin
      View := FMainCamera;
      OldTarget := CoordsVector(View.TargetObject.Position);
      OldRelative := View.Sub_004CA428;
    end;
    FPreviousState := FCurrentState;
    Sub_007AA1CC(Value, @FCurrentState);
    FocalLength := FMainCamera.FocalLength;
    FMainCamera.Sub_007A9400(Value);
    if FSmoothingChange then
    begin
      FMainCamera.FocalLength := FocalLength;
      FMainCamera.TargetObject.Position.Sub_00890CD0(OldTarget);
      FMainCamera.Sub_004CA444(OldRelative);
      FMainCamera.FTargetPosition := Sub_004A215C(OldTarget);
      FMainCamera.FCameraPosition := Sub_004A215C(OldRelative);
      if not FMainCamera.FTracking and not FMainCamera.FMoveToMarkObject and not FMainCamera.FTurnToMarkObject then
      begin
        Target := Sub_004A2144(Value^.TargetX, Value^.TargetY, Value^.TargetZ);
        Relative := Sub_004A2144(Value^.PosX, Value^.PosY, Value^.PosZ);
        FMainCamera.FField0848 := Target;
        FMainCamera.FField0151 := Relative;
        FMainCamera.Sub_007A5D44(True);
        FMainCamera.FField0247 := Value^.FocalLength;
      end;
    end
    else if FMainCamera.FField0957 then
    begin
      Target := Sub_004A2144(Value^.TargetX, Value^.TargetY, Value^.TargetZ);
      Relative := Sub_004A2144(Value^.PosX, Value^.PosY, Value^.PosZ);
      FMainCamera.FField0848 := Target;
      FMainCamera.FField0151 := Relative;
      FMainCamera.Sub_007A5D44(False);
    end;
    Result := True;
  end
  else Result := False;
end;

procedure TXCameraList.Sub_007AA644(Stream: TStream);
var I: Integer; N: LongInt; P: PXCameraInfo;

  { 7AA490: one preset, field by field (the on-disk layout of the game) }
  procedure Sub_007AA490(P: PXCameraInfo);
  begin
    with P^ do
    begin
      Stream.Write(Name, 21);
      Stream.Write(TargetX, 4); Stream.Write(TargetY, 4); Stream.Write(TargetZ, 4);
      Stream.Write(PosX, 4); Stream.Write(PosY, 4); Stream.Write(PosZ, 4);
      Stream.Write(DirX, 4); Stream.Write(DirY, 4); Stream.Write(DirZ, 4);
      Stream.Write(UpX, 4); Stream.Write(UpY, 4); Stream.Write(UpZ, 4);
      Stream.Write(FocalLength, 4); Stream.Write(DepthOfView, 4);
      Stream.Write(Member1078, 4); Stream.Write(Member1140, 4);
      Stream.Write(RelativeMarkQuarter, 1); Stream.Write(MoveToMarkObject, 1);
      Stream.Write(TurnToMarkObject, 1); Stream.Write(Tracking, 1);
      Stream.Write(Member0535, 4); Stream.Write(TrackingOffsetX, 4);
      Stream.Write(TrackingOffsetY, 4); Stream.Write(TrackingOffsetZ, 4);
      ValueReader.Sub_00846A88(Stream, Member0538); ValueReader.Sub_00846A88(Stream, Member0537);
      Stream.Write(Member0536, 1);
    end;
  end;

begin
  N := Count; Stream.Write(N, 4);
  for I := 0 to Count - 1 do
  begin
    P := PXCameraInfo(Items[I]);
    Sub_007AA490(P);
  end;
  Stream.Write(FSmoothingChange, 1); Stream.Write(FSmoothingTime, 4);
end;

procedure TXCameraList.Sub_007AA8AC(Stream: TStream; ClearExisting: Boolean);
var N: LongInt; I: Integer; P: PXCameraInfo; Flag: Boolean;

  { 7AA6AC }
  procedure Sub_007AA6AC(P: PXCameraInfo);
  begin
    with P^ do
    begin
      Stream.Read(Name, 21);
      Stream.Read(TargetX, 4); Stream.Read(TargetY, 4); Stream.Read(TargetZ, 4);
      Stream.Read(PosX, 4); Stream.Read(PosY, 4); Stream.Read(PosZ, 4);
      Stream.Read(DirX, 4); Stream.Read(DirY, 4); Stream.Read(DirZ, 4);
      Stream.Read(UpX, 4); Stream.Read(UpY, 4); Stream.Read(UpZ, 4);
      Stream.Read(FocalLength, 4); Stream.Read(DepthOfView, 4);
      Stream.Read(Member1078, 4); Stream.Read(Member1140, 4);
      Stream.Read(RelativeMarkQuarter, 1); Stream.Read(MoveToMarkObject, 1);
      Stream.Read(TurnToMarkObject, 1); Stream.Read(Tracking, 1);
      Stream.Read(Member0535, 4); Stream.Read(TrackingOffsetX, 4);
      Stream.Read(TrackingOffsetY, 4); Stream.Read(TrackingOffsetZ, 4);
      Member0538 := ValueReader.Sub_00846A44(Stream); Member0537 := ValueReader.Sub_00846A44(Stream);
      Stream.Read(Member0536, 1);
    end;
  end;

begin
  Stream.Read(N, 4);
  if ClearExisting then Sub_007AA008;
  for I := 0 to N - 1 do
  begin
    New(P); Sub_007A9ED8(P); Sub_007AA6AC(P); Add(P);
  end;
  Stream.Read(FSmoothingChange, 1); Stream.Read(FSmoothingTime, 4);
  if N > 0 then
  begin
    Flag := FSmoothingChange; FSmoothingChange := False; Sub_007AA23C(PXCameraInfo(Items[0]));
    FSmoothingChange := Flag;
  end
  else
  begin
    Sub_007A9ED8(@FCurrentState); Sub_007AA23C(@FCurrentState);
  end;
end;

procedure TXCameraList.Sub_007AA988(const FileName: String);
var L0: TOSWParserEx;
begin
  if FileName = '' then Exit;
  L0 := TOSWParserEx.Create;
  Sub_007AB48C(L0.Sub_00899DBC(nil, '', '', ''));
  L0.Sub_0089940C(FileName);
  L0.Free;
end;

procedure TXCameraList.Sub_007AA9D0(const FileName: String; Reset: Boolean);
var L0: TOSWParserEx;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then Exit;
  L0 := TOSWParserEx.Create;
  L0.Sub_008990CC(FileName);
  if L0.Sub_008990A4(0) <> nil then
    Sub_007AAF10(L0.Sub_008990A4(0), Reset);
  L0.Free;
end;

procedure TXCameraList.Sub_007AAF10(Node: TOSWParserStruct; Reset: Boolean);
var Reader: TOSWParserStruct;

  { 7AAA2C: reads one camera from the current Reader node }
  procedure Sub_007AAA2C(R: PXCameraInfo);
  begin
    R^.Name := Copy(Reader.Sub_00896BAC('Name', ''), 1, 20);
    R^.TargetX := Reader.Sub_00896B1C('TargetX', 0);
    R^.TargetY := Reader.Sub_00896B1C('TargetY', 0);
    R^.TargetZ := Reader.Sub_00896B1C('TargetZ', 0);
    R^.PosX := Reader.Sub_00896B1C('PosX', 0);
    R^.PosY := Reader.Sub_00896B1C('PosY', 0);
    R^.PosZ := Reader.Sub_00896B1C('PosZ', 0);
    R^.DirX := Reader.Sub_00896B1C('DirX', 0);
    R^.DirY := Reader.Sub_00896B1C('DirY', 0);
    R^.DirZ := Reader.Sub_00896B1C('DirZ', 0);
    R^.UpX := Reader.Sub_00896B1C('UpX', 0);
    R^.UpY := Reader.Sub_00896B1C('UpY', 0);
    R^.UpZ := Reader.Sub_00896B1C('UpZ', 0);
    R^.FocalLength := Reader.Sub_00896B1C('FocalLength', 0);
    R^.DepthOfView := Reader.Sub_00896B1C('DepthOfView', 0);
    R^.Member1078 := Reader.Sub_00896B1C('MoveSpeedToMark', 0);
    R^.Member1140 := Reader.Sub_00896B1C('TurnSpeedToMark', 0);
    R^.RelativeMarkQuarter := ValueReader.Sub_008471A4(Reader.Sub_00896BAC('RelativeMarkQuarter', ''));
    R^.MoveToMarkObject := Reader.Sub_008967B4('MoveToMarkObject', False);
    R^.TurnToMarkObject := Reader.Sub_008967B4('TurnToMarkObject', False);
    R^.Tracking := Reader.Sub_008967B4('Tracking', False);
    R^.Member0535 := Reader.Sub_00896B1C('TrackingDistance', 0);
    R^.TrackingOffsetX := Reader.Sub_00896B1C('TrackingOffsetX', 0);
    R^.TrackingOffsetY := Reader.Sub_00896B1C('TrackingOffsetY', 0);
    R^.TrackingOffsetZ := Reader.Sub_00896B1C('TrackingOffsetZ', 0);
    R^.Member0538 := Reader.Sub_00896BAC('MarkCustomName', '');
    R^.Member0537 := Reader.Sub_00896BAC('MarkPlayerName', '');
    R^.Member0536 := Reader.Sub_008967B4('AutoRayCast', False);
  end;

var Lst: TOSWParserStruct; I: Integer; B: Boolean; M: PXCameraInfo;
begin
  if Node = nil then Exit;
  if Reset then Sub_007AA008;
  Lst := Node.Sub_008959F8('Cameras');
  if Lst <> nil then
    for I := 0 to Lst.Sub_008959B0 - 1 do
    begin
      Reader := Lst.Sub_00895D5C(I);
      New(M);
      Sub_007A9ED8(M);
      Sub_007AAA2C(M);
      Add(M);
    end;
  FSmoothingChange := Node.Sub_008967B4('SmoothingChange', False);
  FSmoothingTime := Node.Sub_00896B1C('SmoothingTime', 0);
  if Lst.Sub_008959B0 > 0 then
  begin
    B := FSmoothingChange;
    FSmoothingChange := False;
    Sub_007AA23C(PXCameraInfo(Get(0)));
    FSmoothingChange := B;
  end
  else
  begin
    Sub_007A9ED8(@FCurrentState);
    Sub_007AA23C(@FCurrentState);
  end;
end;

procedure TXCameraList.Sub_007AB48C(Node: TOSWParserStruct);
var C, N: TOSWParserStruct; I: Integer;

  { 7AB060: writes one camera into the node C }
  procedure Sub_007AB060(P: PXCameraInfo);
  begin
    C.Sub_008971C4('Name', String(P^.Name));
    C.Sub_0089713C('TargetX', P^.TargetX);
    C.Sub_0089713C('TargetY', P^.TargetY);
    C.Sub_0089713C('TargetZ', P^.TargetZ);
    C.Sub_0089713C('PosX', P^.PosX);
    C.Sub_0089713C('PosY', P^.PosY);
    C.Sub_0089713C('PosZ', P^.PosZ);
    C.Sub_0089713C('DirX', P^.DirX);
    C.Sub_0089713C('DirY', P^.DirY);
    C.Sub_0089713C('DirZ', P^.DirZ);
    C.Sub_0089713C('UpX', P^.UpX);
    C.Sub_0089713C('UpY', P^.UpY);
    C.Sub_0089713C('UpZ', P^.UpZ);
    C.Sub_0089713C('FocalLength', P^.FocalLength);
    C.Sub_0089713C('DepthOfView', P^.DepthOfView);
    C.Sub_0089713C('MoveSpeedToMark', P^.Member1078);
    C.Sub_0089713C('TurnSpeedToMark', P^.Member1140);
    C.Sub_008971C4('RelativeMarkQuarter', ValueReader.Sub_00847184(P^.RelativeMarkQuarter));
    C.Sub_00896E90('MoveToMarkObject', P^.MoveToMarkObject);
    C.Sub_00896E90('TurnToMarkObject', P^.TurnToMarkObject);
    C.Sub_00896E90('Tracking', P^.Tracking);
    C.Sub_0089713C('TrackingDistance', P^.Member0535);
    C.Sub_0089713C('TrackingOffsetX', P^.TrackingOffsetX);
    C.Sub_0089713C('TrackingOffsetY', P^.TrackingOffsetY);
    C.Sub_0089713C('TrackingOffsetZ', P^.TrackingOffsetZ);
    C.Sub_008971C4('MarkCustomName', P^.Member0538);
    C.Sub_008971C4('MarkPlayerName', P^.Member0537);
    C.Sub_00896E90('AutoRayCast', P^.Member0536);
  end;

begin
  if Node <> nil then
  begin
    N := Node.Sub_00895430('Cameras');
    for I := 0 to Count - 1 do
    begin
      C := N.Sub_00895430('*');
      Sub_007AB060(PXCameraInfo(Get(I)));
    end;
    Node.Sub_00896E90('SmoothingChange', FSmoothingChange);
    Node.Sub_0089713C('SmoothingTime', FSmoothingTime);
  end;
end;

end.
