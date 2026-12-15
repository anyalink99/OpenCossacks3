unit XCamera;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface
uses OSWVectorTypes, Classes, OSWMisc, OSWScene, OSWGeometry, OSWVectorLists,
  OSWSerializer, SysUtils, XMath, XTypes, XGameObject{$IFDEF FPC}, XCameraModern{$ENDIF};
type
  TCamString = string[20];
  TXElasticMode = (emMoveAcceleration, emMoveDeceleration, emMovement, emRotation,
    emDistance, emTargetRaycast, emCameraRaycast, emCameraRestrict, emTargetObjRotate,
    emVRotation); // @size $01
  TXElasticModes = set of TXElasticMode; // @size $02
  TXCameraRestrictInfo = record // @size $24
    MinX: Single; // @offset $00
    MaxX: Single; // @offset $04
    MinZ: Single; // @offset $08
    MaxZ: Single; // @offset $0C
    MinTargetHeight: Single; // @offset $10
    SphereHeight: Single; // @offset $14
    MinSphereHeight: Single; // @offset $18
    SphereLength: Single; // @offset $1C
    MinSphereLength: Single; // @offset $20
  end;
  TXCameraElasticInfo = record // @size $38
    HeightVelocityFactor: Single; // @offset $00
    MoveVelocity: Single; // @offset $04
    RotationVelocity: Single; // @offset $08
    TargetOffset: Single; // @offset $0C
    CameraOffset: Single; // @offset $10
    IntervalTime: Integer; // @offset $14
    StepTimeMove: Single; // @offset $18
    StepTimeMoveDirection: Single; // @offset $1C
    StepTimeMoveAccel: Single; // @offset $20
    StepTimeMoveDecel: Single; // @offset $24
    StepTimeRotation: Single; // @offset $28
    StepTimeTargetRaycast: Single; // @offset $2C
    StepTimeCameraRaycast: Single; // @offset $30
    StepTimeCameraDistance: Single; // @offset $34
  end;
  TXCameraFreeRotationInfo = record // @size $20
    MinHeightMinAngle: Single; // @offset $00
    MinHeightMaxAngle: Single; // @offset $04
    MaxHeightMinAngle: Single; // @offset $08
    MaxHeightMaxAngle: Single; // @offset $0C
    AngleLerpPower: Single; // @offset $10
    MinDistToTargetObject: Single; // @offset $14
    MaxDistToTargetObject: Single; // @offset $18
    MaxHeightLerpFactor: Single; // @offset $1C
  end;
  TXCameraInfo = record // @size $78
    Name: TCamString; // @offset $00
    TargetX: Single; // @offset $18
    TargetY: Single; // @offset $1C
    TargetZ: Single; // @offset $20
    PosX: Single; // @offset $24
    PosY: Single; // @offset $28
    PosZ: Single; // @offset $2C
    DirX: Single; // @offset $30
    DirY: Single; // @offset $34
    DirZ: Single; // @offset $38
    UpX: Single; // @offset $3C
    UpY: Single; // @offset $40
    UpZ: Single; // @offset $44
    FocalLength: Single; // @offset $48
    DepthOfView: Single; // @offset $4C
    MoveScale: Single; // @offset $50
    RotateScale: Single; // @offset $54
    RelativeMarkQuarter: TXRelativeQuarter; // @offset $58
    MoveToMarkObject: Boolean; // @offset $59
    TurnToMarkObject: Boolean; // @offset $5A
    Tracking: Boolean; // @offset $5B
    FollowDistance: Single; // @offset $5C
    TrackingOffsetX: Single; // @offset $60
    TrackingOffsetY: Single; // @offset $64
    TrackingOffsetZ: Single; // @offset $68
    FollowObjectName: AnsiString; // @offset $6C
    FollowGroupName: AnsiString; // @offset $70
    FollowEnabled: Boolean; // @offset $74
  end;
  PXCameraInfo = ^TXCameraInfo;
  TXCamera = class;
  TXCameraList = class;

  TXCamera = class(TOSWCamera) // @size $3D4
  public
    function GetElasticCameraRastrictMode: Boolean; // @unbound
    function GetElasticCameraRaycastMode: Boolean; // @unbound
    function GetElasticTargetRaycastMode: Boolean; // @unbound
    function GetElasticMoveMode: Boolean; // @unbound
    function GetElasticRotateMode: Boolean; // @unbound
    procedure SetElasticCameraRastrictMode(Value: Boolean); // @unbound
    procedure SetPositionY(Value: Single); // @unbound
    function GetPositionY: Single; // @unbound
    function GetElasticTObjCamHeight: Single; // @unbound
    procedure SetHeightTarget(Value: Single); // @unbound
    procedure SetElasticTObjCamPos(const Value: TAffineVector); // @unbound
    function GetTracePosition(GroupIndex: Integer; X, Z: Single): TAffineVector; // @unbound
    procedure CorrectAimPosition; overload; // @unbound
    procedure CorrectAimPosition(var X, Z: Single; var Aim: TAffineVector); overload; // @unbound
    procedure Free; // @unbound
    procedure CalculateNearestGroupIndex; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure DoRayCastOffset(AdjustCamera, AdjustTarget: Boolean); // @addr $7A6270
    procedure SetElasticMoveMode(Enabled: Boolean); // @addr $7A8C3C
    procedure SetMarkObjectPlayerNameCustomName(const PlayerName, ObjectName: AnsiString); // @addr $7A8EDC
    procedure ResetFreeRotationMode; // @addr $7AB6F0
    procedure SetAllowElasticMode(Value: Boolean); // @addr $7AC124
    procedure LerpFocalLength(const StartPoint, EndPoint: TAffineVector); // @addr $7AD800
    procedure ModifyFocalLength; // @addr $7AD9B4
    procedure RecalculateTargetObjectDistance; // @addr $7AE178
    procedure CalcDynFogDistance(UseFrustum: Boolean; var MaximumDistance, Distance, Blend: Single); // @addr $7AE320
    procedure LoadFromFile(const FileName: AnsiString); // @addr $7AEA0C
    procedure SetElasticRotateMode(Enabled: Boolean); // @addr $7AEA4C
    procedure SetElasticVRotateMode(Enabled: Boolean); // @addr $7AEA88
    procedure NormailzeInfoToElastic(State: PXCameraInfo); // @addr $7AEB98
    procedure NormalizeInfoToFreeRotation(State: PXCameraInfo); // @addr $7AEDFC
    procedure SetElasticMoveDir(const Direction: TAffineVector); // @addr $7AEAC4
    function GetCurrentTrnHeight: Single; // @addr $7AEB38
    procedure SetRestrictInfo(const Bounds: TXCameraRestrictInfo); // @addr $7AB648
    procedure CalcRestrictPolygon; // @addr $7AC700
    procedure PrepareBoundedMode; // @addr $7AD7E0
    procedure DoMoveToMark(const Times: TProgressTimes); // @addr $7A68DC
    procedure DoMoveToTarget(const Times: TProgressTimes); // @addr $7A79B8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $7AB704
  public
    FOwner: TXCameraList; // @offset $0E8
    FName: TCamString; // @offset $0EC
    FMoveStartX: Single; // @offset $104
    FMoveStartZ: Single; // @offset $108
    FMoveEndX: Single; // @offset $10C
    FMoveEndZ: Single; // @offset $110
    FMoveToTarget: Boolean; // @offset $114
    FEaseMovement: Boolean; // @offset $115
    FMoveTime: Single; // @offset $118
    FMoveDuration: Single; // @offset $11C
    FFollowTerrain: Boolean; // @offset $120
    FMoveDirection: TAffineVector; // @offset $124
    FTransitionTime: Single; // @offset $130
    FCameraFrom: TAffineVector; // @offset $134
    FTargetFrom: TAffineVector; // @offset $140
    FCameraTo: TAffineVector; // @offset $14C
    FTargetTo: TAffineVector; // @offset $158
    FTransitionActive: Boolean; // @offset $164
    FViewDirection: TVector4f; // @offset $168
    FViewUp: TVector4f; // @offset $178
    FViewRight: TVector4f; // @offset $188
    FViewLeft: TVector4f; // @offset $198
    FHorizontalLeft: TAffineVector; // @offset $1A8
    FHorizontalForward: TAffineVector; // @offset $1B4
    FMoveScale: Single; // @offset $1C0
    FRotateScale: Single; // @offset $1C4
    FRelativeMarkQuarter: TXRelativeQuarter; // @offset $1C8
    FMoveToMarkObject: Boolean; // @offset $1C9
    FTurnToMarkObject: Boolean; // @offset $1CA
    FTracking: Boolean; // @offset $1CB
    FFollowDistance: Single; // @offset $1CC
    FFollowOffset: TAffineVector; // @offset $1D0
    FFollowObject: TObject; // @offset $1DC
    FFollowEnabled: Boolean; // @offset $1E0
    FFollowObjectName: AnsiString; // @offset $1E4
    FFollowGroupName: AnsiString; // @offset $1E8
    FPositionDirty: Boolean; // @offset $1EC
    FRestrictInfo: TXCameraRestrictInfo; // @offset $1F0
    FElasticInfo: TXCameraElasticInfo; // @offset $214
    FFreeRotationInfo: TXCameraFreeRotationInfo; // @offset $24C
    FAllowElasticMode: Boolean; // @offset $26C
    FTransitionDirection: TAffineVector; // @offset $270
    FDirectionFrom: TAffineVector; // @offset $27C
    FCurrentMoveVelocity: Single; // @offset $288
    FMovingTargetOffset: Single; // @offset $28C
    FMovingCameraOffset: Single; // @offset $290
    FElasticDistance: Single; // @offset $294
    FHeightTarget: Single; // @offset $298
    FElasticModes: TXElasticModes; // @offset $29C
    FElasticRotateFactor: Single; // @offset $2A0
    FElasticVRotateFactor: Single; // @offset $2A4
    FElasticMoveFactor: Single; // @offset $2A8
    FElapsedStepTime: array[0..7] of Double; // @offset $2B0
    FElasticTargetObject: TXGameObject; // @offset $2F0
    FFollowPosition: TAffineVector; // @offset $2F4
    FCameraPosition: TAffineVector; // @offset $300
    FTargetPosition: TAffineVector; // @offset $30C
    FNearestGroupIndex: Integer; // @offset $318
    FBounded: Boolean; // @offset $31C
    FDisableAutoHeight: Boolean; // @offset $31D
    FProgressEnabled: Boolean; // @offset $31E
    FFreeRotation: Boolean; // @offset $31F
    FZoomRatio: Single; // @offset $320
    FPitchAngle: Single; // @offset $324
    FPitchMinimum: Single; // @offset $328
    FPitchMaximum: Single; // @offset $32C
    FBoundaryPlayer: TObject; // @offset $330
    FBoundary: TAffineVectorList; // @offset $334
    FDistToGroups: Single; // @offset $338
    FBoundaryRefreshInterval: Single; // @offset $33C
    FBoundaryRefreshProgress: Single; // @offset $340
    FBoundaryInsetFactor: Single; // @offset $344
    FBoundaryReturnDistance: Single; // @offset $348
    FDynamicFocalLength: Boolean; // @offset $34C
    FMinFocalLength: Single; // @offset $350
    FMaxFocalLength: Single; // @offset $354
    FStartFocalLength: Single; // @offset $358
    FEndFocalLength: Single; // @offset $35C
    FFocalLengthPower: Single; // @offset $360
    FDynamicDOF: Boolean; // @offset $364
    FPowerDOF: Single; // @offset $368
    FLengthDOF: Single; // @offset $36C
    FMinLengthDOF: Single; // @offset $370
    FMaxLengthDOF: Single; // @offset $374
    FStartLengthDOF: Single; // @offset $378
    FEndLengthDOF: Single; // @offset $37C
    FNearDOF: Single; // @offset $380
    FMinNearDOF: Single; // @offset $384
    FMaxNearDOF: Single; // @offset $388
    FStartNearDOF: Single; // @offset $38C
    FEndNearDOF: Single; // @offset $390
    FFarDOF: Single; // @offset $394
    FMinFarDOF: Single; // @offset $398
    FMaxFarDOF: Single; // @offset $39C
    FStartFarDOF: Single; // @offset $3A0
    FEndFarDOF: Single; // @offset $3A4
    FTargetObjectDistance: Single; // @offset $3A8
    FMaxTargetHeight: Single; // @offset $3AC
    FSmoothedMaxTargetHeight: Single; // @offset $3B0
    FDesiredTargetHeight: Single; // @offset $3B4
    FFogDistance: Single; // @offset $3B8
    FDynamicFogDepth: Boolean; // @offset $3BC
    FDynFogStart: Single; // @offset $3C0
    FDynFogEnd: Single; // @offset $3C4
    FDynFogDensity: Single; // @offset $3C8
    FDynFogPower: Single; // @offset $3CC
    FDynFogOffset: Single; // @offset $3D0
    constructor Create(AOwner: TComponent); override; // @addr $7A5244 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7A6430 @slot $30
    procedure ResetCamera; // @addr $7A5728
    destructor Destroy; override; // @addr $7A5884
    procedure InitDefaultProperties; // @addr $7A58B4
    procedure DoRayCastCameraOffset; // @addr $7A5AB0
    procedure DoRayCastTargetOffset; // @addr $7A5B38
    procedure SetRayCastTargetX(Value: Single); // @addr $7A5C08
    procedure SetRayCastTargetY(Value: Single); // @addr $7A5C30
    procedure SetTargetX(Value: Single); // @addr $7A5C58
    procedure SetTargetY(Value: Single); // @addr $7A5C98
    function GetTargetX: Single; // @addr $7A5CDC
    function GetTargetY: Single; // @addr $7A5CF4
    procedure SetTargetZ(Value: Single); // @addr $7A5D0C
    function GetTargetZ: Single; // @addr $7A5D2C
    procedure SetMoveToPosition(Value: Boolean); // @addr $7A5D44
    procedure SetMoveToTarget(Value: Boolean); // @addr $7A60B8
    function GetMapW: Integer; // @addr $7A6240
    function GetMapH: Integer; // @addr $7A6258
    procedure SetRelativeMarkQuarter(Value: TXRelativeQuarter); // @addr $7A8C0C
    procedure SetMoveToMarkObject(Value: Boolean); // @addr $7A8C14
    procedure SetTurnToMarkObject(Value: Boolean); // @addr $7A8D6C
    procedure SetTracking(Value: Boolean); // @addr $7A8D94
    procedure SetTrackingDistance(Value: Single); // @addr $7A8DBC
    procedure SetTrackingOffset(const Value: TAffineVector); // @addr $7A8DCC
    procedure SetMarkObject(Value: TObject); // @addr $7A8DE8
    procedure LoadFromStream(Stream: TStream); // @addr $7A9710
    procedure SaveToStream(Stream: TStream); // @addr $7A9B4C
    procedure CalculateDirectionVectors; // @addr $7A8FDC
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @addr $7AB558 @slot $A4
    procedure MoveCameraAround(Value: Single); // @addr $7A9228
    function SetPropertiesFromInfo(State: PXCameraInfo): Boolean; // @addr $7A9400
    function SetPropertiesToInfo(State: PXCameraInfo): Boolean; // @addr $7A95E8
    procedure RestrictCamera(var Target: TAffineVector); // @addr $7AD3B8
    procedure RestrictAimPosition(const FromPoint: TAffineVector; var ToPoint: TAffineVector); // @addr $7AD5D8
    procedure DoMoveToPosition(const Times: TProgressTimes); // @addr $7A66D0
    function GetHeightFactorByPosition(const Point: TAffineVector): Single; // @addr $7AC51C
    function TerrainRayCastByPosition(X, Z: Single): Single; // @addr $7AF50C
    function GetElasticCameraHeight(X, Z: Single): Single; // @addr $7AC19C
    procedure SetElasticCameraDist(Value: Single); // @addr $7AB56C
    procedure SetFreeRotationMode(Value: Boolean); // @addr $7AC1F4
    function GetAngleByDir: Single; // @addr $7AC3A4
    procedure RestrictPitchAngle; // @addr $7AC46C
    procedure SetFocalLengthBounds(const FromTarget, ToTarget: TAffineVector; const FromCamera, ToCamera: TAffineVector); // @addr $7ADC74
    procedure NormalizeFreeRotationPosition(var Target, Camera: TAffineVector); // @addr $7AE2A4
    procedure DoMoveElastic(DeltaTime: Double; Passive: Boolean); // @addr $7A7048
    procedure DoMoveFreeRotation(DeltaTime: Double; Passive: Boolean); // @addr $7A8388
    procedure DoMoveFreeRotationTarget(DeltaTime: Double); // @addr $7A8124
    procedure DoMoveElasticTarget(DeltaTime: Double); // @addr $7A6E28
    function ObjectRayCastByPosition(X, Z: Single; var Height: Single; var Plane: TVector4f): Boolean; // @addr $7AF3B0
    procedure EnlargeRestrictPolygon; // @addr $7ACAF4
    procedure ResetElasticMode; // @addr $7AB6BC
    procedure SetBounded(Bounded: Boolean); // @addr $7A93EC
    procedure SetElasticCameraRaycastMode(Val: Boolean); // @addr $7AE994
    procedure SetElasticTargetRaycastMode(Val: Boolean); // @addr $7AE9D0
    function GetMarkObject: TObject; // @addr $7A8E94
    function GetElasticTObjCamAngle: Single; // @addr $7AF0DC
    function GetElasticTObjCamDistance: Single; // @addr $7AF120
    procedure SetElasticTObjCamAngle(Angle: Single); // @addr $7AF154
    procedure SetElasticTObjCamDistance(Distance: Single); // @addr $7AF1E8
    procedure SetElasticTargetObject(Value: TXGameObject); // @addr $7AEF44
    procedure MoveFreeRotationAroundTarget(Pitch, Turn: Single); // @addr $7AC598
{$IFDEF FPC}
  public
    FModernController: TModernCameraController;
    FModernConfigGen: LongWord;
    FModernVanillaFocalLength: Single;
    FModernAppliedFocalLength: Single;
    FModernFocalLengthApplied: Boolean;
    FRayCastCandidates: TObject;
    procedure SyncModernCameraConfig;
    function IsModernCameraEnabled: Boolean;
    function IsCameraTrackPlaying: Boolean;
    function IsModernCameraInteractive: Boolean;
    procedure ApplyModernRestrictCeiling;
    procedure ApplyModernCameraOptics;
    property ModernController: TModernCameraController read FModernController;
{$ENDIF}
  end;

  TXCameraList = class(TList) // @size $120
  public
    function ReadFromCamera(const Name: TCamString; State: PXCameraInfo): Boolean; // @unbound
    function WriteToCamera(const Name: TCamString; State: PXCameraInfo): Boolean; // @unbound
    function GetCurrentCamera: PXCameraInfo; // @unbound
    function ResetToLastView: Boolean; // @unbound
    procedure Free; // @unbound
    constructor Create(SceneObject: TOSWBaseSceneObject); // @addr $7A9E14
    function InitDefaultValues(State: PXCameraInfo): Boolean; // @addr $7A9ED8
    procedure ResetCameraList; // @addr $7A9F88
    destructor Destroy; override; // @addr $7A9FDC
    procedure ClearInfoList; // @addr $7AA008
    function GetCameraIndexByName(const Name: TCamString): Integer; // @addr $7AA044
    function AddCamera(const Name: TCamString): Integer; // @addr $7AA0EC
    function RemoveCamera(Index: Integer): Boolean; overload; // @addr $7AA13C
    function RemoveCamera(const Name: TCamString): Boolean; overload; // @addr $7AA178 @identity RemoveCameraByName
    function GetCamera(const Name: TCamString): PXCameraInfo; overload; // @addr $7AA198 @identity GetCameraByName
    function GetCamera(Index: Integer): PXCameraInfo; overload; // @addr $7AA1B8
    function CopyCamera(Source, Dest: PXCameraInfo): Boolean; // @addr $7AA1CC
    function SetCurrentCamera(const Name: TCamString): Boolean; overload; // @addr $7AA210 @identity SetCurrentCameraByName
    function SetCurrentCamera(State: PXCameraInfo): Boolean; overload; // @addr $7AA23C
    procedure SaveToStream(Stream: TStream); // @addr $7AA644
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $7AB48C
    procedure LoadFromStream(Stream: TStream; Replace: Boolean); // @addr $7AA8AC
    procedure FromParserStruct(Node: TOSWParserStruct; Replace: Boolean); // @addr $7AAF10
    procedure SaveToTextFile(const FileName: AnsiString); // @addr $7AA988
    procedure LoadFromTextFile(const FileName: AnsiString; Replace: Boolean); // @addr $7AA9D0
  public
    FSceneObject: TOSWBaseSceneObject; // @offset $10
    FCurrentState: TXCameraInfo; // @offset $14
    FPreviousState: TXCameraInfo; // @offset $8C
    FMapWidth: Integer; // @offset $104
    FMapHeight: Integer; // @offset $108
    FProject: TObject; // @offset $10C
    FInfoSmoothingChange: Boolean; // @offset $110
    FTransitionDuration: Single; // @offset $114
    FDistToGroups: Single; // @offset $118
    FCamera: TXCamera; // @offset $11C
  published
    property MapW: Integer read FMapWidth write FMapWidth;
    property MapH: Integer read FMapHeight write FMapHeight;
    property Project: TObject read FProject write FProject;
    property SmoothingChange: Boolean read FInfoSmoothingChange write FInfoSmoothingChange;
    property SmoothingTime: Single read FTransitionDuration write FTransitionDuration;
    property DistToGroups: Single read FDistToGroups write FDistToGroups;
    property MainCamera: TXCamera read FCamera;
  end;

type
  TXMovingStyle = (movConstantSpeed, movConstantTime); // @size $01

{$IFDEF FPC}
function GetModernCameraConfig: TModernCameraConfig;
procedure ReloadModernCameraConfig(const IniFileName: string = 'cossacks.ini');
{$ENDIF}

implementation

uses OSWPersistentClasses, XCliff, XGroup, XLODProxyActor,
  XPlayer, XProject, XSpacePartition, XTerrain, XViewFrustum, OSWApplicationFileIO, XMisc
  {$IFDEF FPC}, IniFiles, XCameraTrack{$ENDIF};

const
  CameraProbeDirection: TVector = (0, -1, 0, 0); // @addr $8FA5A4

{$IFDEF FPC}
var
  gModernCameraConfigLoaded: Boolean = False;
  gModernCameraConfigGen: LongWord = 0;
  gModernCameraConfig: TModernCameraConfig;

function ResolveModernCameraIniPath(const IniFileName: string): string;
var
  ExeLocalPath: string;
begin
  Result := IniFileName;
  if (Result <> '') and FileExists(Result) then
    Exit;
  if (IniFileName <> '') and (ExtractFilePath(IniFileName) = '') then
  begin
    ExeLocalPath := ExtractFilePath(ParamStr(0)) + IniFileName;
    if FileExists(ExeLocalPath) then
      Result := ExeLocalPath;
  end;
end;

procedure ReloadModernCameraConfig(const IniFileName: string);
var
  ResolvedPath: string;
  Ini: TMemIniFile;
begin
  gModernCameraConfig := DefaultModernCameraConfig;
  ResolvedPath := ResolveModernCameraIniPath(IniFileName);
  if (ResolvedPath <> '') and FileExists(ResolvedPath) then
  begin
    Ini := TMemIniFile.Create(ResolvedPath);
    try
      // Support both 0/1 and true/false/yes/no/on/off in cossacks.ini
      Ini.SetBoolStringValues(True, ['1', 'true', 'yes', 'on']);
      Ini.SetBoolStringValues(False, ['0', 'false', 'no', 'off']);
      LoadModernCameraConfigFromIni(Ini, gModernCameraConfig);
    finally
      Ini.Free;
    end;
  end;
  Inc(gModernCameraConfigGen);
  gModernCameraConfigLoaded := True;
end;

function GetModernCameraConfig: TModernCameraConfig;
begin
  if not gModernCameraConfigLoaded then
    ReloadModernCameraConfig('cossacks.ini');
  Result := gModernCameraConfig;
end;
{$ENDIF}

{ @routine $7A5244 TXCamera_Create }
constructor TXCamera.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := nil;
  FAllowElasticMode := False;
  FElapsedStepTime[0] := 0;
  FElapsedStepTime[1] := 0;
  FElapsedStepTime[2] := 0;
  FElapsedStepTime[3] := 0;
  FElapsedStepTime[4] := 0;
  FElapsedStepTime[5] := 0;
  FElapsedStepTime[6] := 0;
  FElapsedStepTime[7] := 0;
  FRestrictInfo.MinX := -(GetMapW / 2.0 - 0);
  FRestrictInfo.MaxX := GetMapW / 2.0 - 0;
  FRestrictInfo.MinZ := -(GetMapH / 2.0 - 0);
  FRestrictInfo.MaxZ := GetMapH / 2.0 - 0;
  FRestrictInfo.MinTargetHeight := 0.1;
  FRestrictInfo.SphereHeight := 10;
  FRestrictInfo.SphereLength := 10;
  FRestrictInfo.MinSphereHeight := 0.5;
  FRestrictInfo.MinSphereLength := 1;
  FTransitionDirection := XVector;
  FDirectionFrom := XVector;
  FFollowPosition := XYZVector;
  FElasticInfo.MoveVelocity := 8;
  FElasticInfo.HeightVelocityFactor := 0.1;
  FElasticInfo.RotationVelocity := 0.2;
  FElasticInfo.TargetOffset := -0.2;
  FElasticInfo.CameraOffset := 2;
  FElasticInfo.IntervalTime := 500;
  FElasticInfo.StepTimeMove := 0.05;
  FElasticInfo.StepTimeMoveDirection := 0.05;
  FElasticInfo.StepTimeMoveAccel := 0.05;
  FElasticInfo.StepTimeMoveDecel := 0.05;
  FElasticInfo.StepTimeRotation := 0.05;
  FElasticInfo.StepTimeTargetRaycast := 0.05;
  FElasticInfo.StepTimeCameraRaycast := 0.05;
  FElasticInfo.StepTimeCameraDistance := 0.05;
  FFreeRotation := False;
  FFreeRotationInfo.MinHeightMinAngle := -20;
  FFreeRotationInfo.MinHeightMaxAngle := 80;
  FFreeRotationInfo.MaxHeightMinAngle := -60;
  FFreeRotationInfo.MaxHeightMaxAngle := 40;
  FFreeRotationInfo.AngleLerpPower := 0.3;
  FFreeRotationInfo.MinDistToTargetObject := 4;
  FFreeRotationInfo.MaxDistToTargetObject := 15;
  FFreeRotationInfo.MaxHeightLerpFactor := 0.1;
  FElasticModes := [emTargetRaycast, emCameraRaycast, emCameraRestrict];
  FElasticRotateFactor := 0;
  FElasticVRotateFactor := 0;
  FElasticMoveFactor := 0;
  FNearestGroupIndex := -1;
  FBounded := True;
  FDisableAutoHeight := False;
  FZoomRatio := 0;
  FPitchAngle := 0;
  FPitchMinimum := FFreeRotationInfo.MinHeightMinAngle;
  FPitchMaximum := FFreeRotationInfo.MinHeightMaxAngle;
  FBoundaryPlayer := nil;
  FBoundary := TAffineVectorList.Create;
  FBoundary.ReleaseOnClear := False;
  FDistToGroups := 35;
  FBoundaryRefreshInterval := 2500;
  FBoundaryRefreshProgress := 0;
  FBoundaryInsetFactor := 0.0001;
  FBoundaryReturnDistance := 3;
  FDynamicFocalLength := False;
  FMinFocalLength := 45;
  FMaxFocalLength := 50;
  FStartFocalLength := FMinFocalLength;
  FEndFocalLength := FMaxFocalLength;
  FFocalLengthPower := 0.5;
  FDynamicDOF := False;
  FPowerDOF := 0.5;
  FMinLengthDOF := 128;
  FMaxLengthDOF := 128;
  FLengthDOF := FMaxLengthDOF;
  FStartLengthDOF := FMinLengthDOF;
  FEndLengthDOF := FMaxLengthDOF;
  FNearDOF := 256;
  FMinNearDOF := FNearDOF;
  FMaxNearDOF := FNearDOF;
  FStartNearDOF := FMinNearDOF;
  FEndNearDOF := FMaxNearDOF;
  FFarDOF := 256;
  FMinFarDOF := FFarDOF;
  FMaxFarDOF := FFarDOF;
  FStartFarDOF := FMinFarDOF;
  FEndFarDOF := FMaxFarDOF;
  FTargetObjectDistance := -1;
  FMaxTargetHeight := FRestrictInfo.SphereLength;
  FSmoothedMaxTargetHeight := FRestrictInfo.SphereLength;
  FDesiredTargetHeight := 0;
  FFogDistance := 0;
  FDynamicFogDepth := False;
  FDynFogStart := 1;
  FDynFogEnd := 1;
  FDynFogDensity := 1;
  FDynFogPower := 0.5;
  FDynFogOffset := 0;
{$IFDEF FPC}
  FModernController := TModernCameraController.CreateWithConfig(GetModernCameraConfig);
  FModernConfigGen := gModernCameraConfigGen;
  FModernVanillaFocalLength := 50;
  FModernAppliedFocalLength := 50;
  FModernFocalLengthApplied := False;
  FRayCastCandidates := TPersistentObjectList.Create;
{$ENDIF}
  ResetCamera;
end;
{ @end $7A5244 }

{ @routine $7A5728 TXCamera_ResetCamera }
procedure TXCamera.ResetCamera;
begin
  FDirection.Initialize(PointMake(0, 0, -1));
  FUp.Initialize(PointMake(0, 1, 0));
  SetCameraStyle(csPerspective);
  SetSceneScaleX(2);
  SetSceneScaleY(2);
  FPosition.SetAsVector(PointMake(0, 12, 6));
  FCameraPosition := AffineVectorMake(0, 12, 6);
  SetFocalLength(50);
{$IFDEF FPC}
  FModernVanillaFocalLength := 50;
  FModernFocalLengthApplied := False;
{$ENDIF}
  SetDepthOfView(50);
  FMoveScale := 1;
  FRotateScale := 1;
  if TargetObject <> nil then
  begin
    TargetObject.FPosition.SetAsVector(PointMake(0, 0, 0));
    FTargetPosition := AffineVectorMake(0, 0, 0);
  end;
  FPositionDirty := True;
  InitDefaultProperties;
  SetMarkObject(nil);
  SetRelativeMarkQuarter(rqBack);
  FProgressEnabled := True;
end;
{ @end $7A5728 }

{ @routine $7A5884 TXCamera_Destroy }
destructor TXCamera.Destroy;
begin
{$IFDEF FPC}
  FreeAndNil(FModernController);
  FreeAndNil(FRayCastCandidates);
{$ENDIF}
  FBoundary.Free;
  inherited Destroy;
end;
{ @end $7A5884 }

{ @routine $7A58B4 TXCamera_InitDefaultProperties }
procedure TXCamera.InitDefaultProperties;
begin
  FElasticTargetObject := nil;
  FMoveStartX := 0;
  FMoveStartZ := 0;
  FMoveEndX := 0;
  FMoveEndZ := 0;
  FMoveToTarget := False;
  FTransitionActive := False;
  FEaseMovement := True;
  FMoveTime := 0;
  FMoveDuration := 1;
  FMoveScale := 1;
  FRotateScale := 0.1;
  FRelativeMarkQuarter := rqBack;
  FMoveToMarkObject := False;
  FTurnToMarkObject := False;
  FTracking := False;
  FFollowDistance := 1;
  FFollowObjectName := '';
  FFollowGroupName := '';
  FFollowEnabled := False;
  FFollowObject := nil;
  FMoveDirection := XVector;
  SetTrackingOffset(YVector);
  FCameraTo := FPosition.GetAsAffineVector;
  if TargetObject <> nil then FTargetTo := TargetObject.FPosition.GetAsAffineVector
  else FTargetTo := NullVector;
  FRestrictInfo.MinX := -(GetMapW / 2.0 - 0);
  FRestrictInfo.MaxX := GetMapW / 2.0 - 0;
  FRestrictInfo.MinZ := -(GetMapH / 2.0 - 0);
  FRestrictInfo.MaxZ := GetMapH / 2.0 - 0;
{$IFDEF FPC}
  ApplyModernRestrictCeiling;
{$ENDIF}
  ResetElasticMode;
end;
{ @end $7A58B4 }

{ @routine $7A5AB0 TXCamera_DoRayCastCameraOffset }
procedure TXCamera.DoRayCastCameraOffset;
var
  Height: Single;
  AbsolutePosition: TVector;
begin
  Height := TerrainRayCastByPosition(TargetObject.FPosition.FCoords[0] + FPosition.FCoords[0],
    TargetObject.FPosition.FCoords[2] + FPosition.FCoords[2]);
  if Height + 1 > GetAbsolutePosition[1] then
  begin
    AbsolutePosition := GetAbsolutePosition;
    AbsolutePosition[1] := Height + 1;
    SetAbsolutePosition(AbsolutePosition);
  end;
end;
{ @end $7A5AB0 }

{ @routine $7A5B38 TXCamera_DoRayCastTargetOffset }
procedure TXCamera.DoRayCastTargetOffset;
var
  Height: Single;
  AbsolutePosition: TVector;
begin
  if not FMoveToMarkObject and not FTurnToMarkObject and not FTracking and not FMoveToTarget then
  begin
    Height := TerrainRayCastByPosition(TargetObject.FPosition.FCoords[0] + FPosition.FCoords[0],
      TargetObject.FPosition.FCoords[2] + FPosition.FCoords[2]);
    TargetObject.FPosition.SetCoordinate(1, Height);
    if Height + 1 > GetAbsolutePosition[1] then
    begin
      AbsolutePosition := GetAbsolutePosition;
      AbsolutePosition[1] := Height + 1;
      SetAbsolutePosition(AbsolutePosition);
    end;
  end;
end;
{ @end $7A5B38 }

{ @routine $7A5C08 TXCamera_SetRayCastTargetX }
procedure TXCamera.SetRayCastTargetX(Value: Single);
begin
  TargetObject.FPosition.SetCoordinate(0, Value);
  DoRayCastTargetOffset;
end;
{ @end $7A5C08 }

{ @routine $7A5C30 TXCamera_SetRayCastTargetY }
procedure TXCamera.SetRayCastTargetY(Value: Single);
begin
  TargetObject.FPosition.SetCoordinate(2, Value);
  DoRayCastTargetOffset;
end;
{ @end $7A5C30 }

{ @routine $7A5C58 TXCamera_SetTargetX }
procedure TXCamera.SetTargetX(Value: Single);
begin
  if not FMoveToMarkObject and not FTurnToMarkObject and not FTracking and not FMoveToTarget then
    TargetObject.FPosition.SetCoordinate(0, Value);
end;
{ @end $7A5C58 }

{ @routine $7A5C98 TXCamera_SetTargetY }
procedure TXCamera.SetTargetY(Value: Single);
begin
  if not FMoveToMarkObject and not FTurnToMarkObject and not FTracking and not FMoveToTarget then
    TargetObject.FPosition.SetCoordinate(2, Value);
end;
{ @end $7A5C98 }

{ @routine $7A5CDC TXCamera_GetTargetX }
function TXCamera.GetTargetX: Single;
begin
  Result := TargetObject.FPosition.FCoords[0];
end;
{ @end $7A5CDC }

{ @routine $7A5CF4 TXCamera_GetTargetY }
function TXCamera.GetTargetY: Single;
begin
  Result := TargetObject.FPosition.FCoords[2];
end;
{ @end $7A5CF4 }

{ @routine $7A5D0C TXCamera_SetTargetZ }
procedure TXCamera.SetTargetZ(Value: Single);
begin
  TargetObject.FPosition.SetCoordinate(1, Value);
end;
{ @end $7A5D0C }

{ @routine $7A5D2C TXCamera_GetTargetZ }
function TXCamera.GetTargetZ: Single;
begin
  Result := TargetObject.FPosition.FCoords[1];
end;
{ @end $7A5D2C }

procedure TXCamera.Free;
var
  Target: TOSWBaseSceneObject;
begin
  if Self <> nil then
  begin
    Target := TargetObject;
    inherited Free;
    Target.Free;
  end;
end;

{ @routine $7A5D44 TXCamera_SetMoveToPosition }
procedure TXCamera.SetMoveToPosition(Value: Boolean);
var Height: Single; SameTarget: Boolean; Point: TAffineVector;
begin
  if Value then
  begin
    FMoveToTarget := False;
    SetMoveToMarkObject(False);
    SetTurnToMarkObject(False);
    SetTracking(False);
    if VectorDistance(FTargetFrom, FTargetTo) < 0.000001 then
      SameTarget := True
    else SameTarget := False;
    FTransitionTime := 0;
    FCameraFrom := FPosition.GetAsAffineVector;
    FTargetFrom := TargetObject.FPosition.GetAsAffineVector;
    SetFocalLengthBounds(FTargetFrom, FTargetTo, FCameraFrom, FCameraTo);
    if not SameTarget then
    begin
      FStartFocalLength := FocalLength;
      FStartLengthDOF := FLengthDOF;
      FStartNearDOF := FNearDOF;
      FStartFarDOF := FFarDOF;
    end;
    if FFreeRotation then
    begin
      NormalizeFreeRotationPosition(FTargetFrom, FCameraFrom);
      NormalizeFreeRotationPosition(FTargetTo, FCameraTo);
    end;
    if FBounded then
    begin
      Point := FTargetTo;
      RestrictAimPosition(FTargetFrom, Point);
      if VectorDistance2D(FTargetTo, Point) > 0.000001 then
      begin
        Height := TerrainRayCastByPosition(Point[0], Point[2]);
        Point[1] := Height + FHeightTarget;
        FTargetTo := Point;
        if not FAllowElasticMode then
        begin
          if FFreeRotation then
          begin
            Point := FCameraTo;
            NormalizeVector(Point);
            ScaleVector(Point, 0.1);
            FCameraTo := Point;
          end
          else
          begin
            Height := TerrainRayCastByPosition(FTargetTo[0] + FCameraTo[0],
              FTargetTo[2] + FCameraTo[2]);
            FCameraTo[1] := Height + 2;
          end;
        end
        else if not FFreeRotation then
          FCameraTo[1] := GetElasticCameraHeight(FCameraTo[0], FCameraTo[2]);
      end;
    end;
  end
  else if FFreeRotation then
  begin
    Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
    FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
    FSmoothedMaxTargetHeight := FMaxTargetHeight;
    if FTargetPosition[1] > FMaxTargetHeight then FSmoothedMaxTargetHeight := FTargetPosition[1]
    else FSmoothedMaxTargetHeight := FMaxTargetHeight;
    FElasticModes := FElasticModes - [emDistance];
    FElasticDistance := FTargetPosition[1] - Height;
  end;
  FTransitionActive := Value;
end;
{ @end $7A5D44 }

{ @routine $7A60B8 TXCamera_SetMoveToTarget }
procedure TXCamera.SetMoveToTarget(Value: Boolean);
var
  StartPoint, EndPoint: TAffineVector;
  Height: Single;
begin
  if Value then
  begin
    FTransitionActive := False;
    SetMoveToMarkObject(False);
    SetTurnToMarkObject(False);
    SetTracking(False);
    StartPoint := AffineVectorMake(FMoveStartX, FTargetPosition[1], FMoveStartZ);
    EndPoint := AffineVectorMake(FMoveEndX, FTargetPosition[1], FMoveEndZ);
    SetFocalLengthBounds(StartPoint, EndPoint, FCameraPosition, FCameraPosition);
  end
  else if FFreeRotation then
  begin
    Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
    FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
    if FMaxTargetHeight > FTargetPosition[1] then
    begin
      FSmoothedMaxTargetHeight := FMaxTargetHeight;
      SetElasticCameraDist(FTargetPosition[1] - Height);
      if FRestrictInfo.SphereLength - FRestrictInfo.MinSphereLength > 0.000001 then
        FZoomRatio := (FElasticDistance - FRestrictInfo.MinSphereLength) / (FRestrictInfo.SphereLength - FRestrictInfo.MinSphereLength)
      else
        FZoomRatio := 0;
    end
    else
    begin
      FSmoothedMaxTargetHeight := FTargetPosition[1];
      SetElasticCameraDist(FRestrictInfo.SphereLength);
      FZoomRatio := 1;
    end;
  end;
  FMoveToTarget := Value;
  FMoveTime := 0;
  FMoveStartX := TargetObject.FPosition.FCoords[0];
  FMoveStartZ := TargetObject.FPosition.FCoords[2];
  FElasticModes := FElasticModes - [emMoveAcceleration, emMoveDeceleration, emMovement];
end;
{ @end $7A60B8 }

{ @routine $7A6240 TXCamera_GetMapW }
function TXCamera.GetMapW: Integer;
begin
  if FOwner <> nil then Result := FOwner.FMapWidth
  else Result := 1;
end;
{ @end $7A6240 }

{ @routine $7A6258 TXCamera_GetMapH }
function TXCamera.GetMapH: Integer;
begin
  if FOwner <> nil then Result := FOwner.FMapHeight
  else Result := 1;
end;
{ @end $7A6258 }

{ @routine $7A6270 TXCamera_DoRayCastOffset }
procedure TXCamera.DoRayCastOffset(AdjustCamera, AdjustTarget: Boolean);
var
  TargetHeight, CameraHeight, TargetOffset: Single;
  Target: TAffineVector;
begin
  if Assigned(FOwner) then
  begin
    if TXProject(FOwner.FProject).GetTerrain <> nil then
    begin
      TargetHeight := TerrainRayCastByPosition(TargetObject.FPosition.GetAsAffineVector[0],
        TargetObject.FPosition.GetAsAffineVector[2]);
      CameraHeight := TerrainRayCastByPosition(
        TargetObject.FPosition.GetAsAffineVector[0] + FPosition.GetAsAffineVector[0],
        TargetObject.FPosition.GetAsAffineVector[2] + FPosition.GetAsAffineVector[2]);
    end
    else
    begin
      TargetHeight := 0;
      CameraHeight := 0;
    end;
  end
  else
  begin
    TargetHeight := 0;
    CameraHeight := 0;
  end;
  if AdjustTarget then
  begin
    if not FFreeRotation then TargetOffset := FHeightTarget
    else TargetOffset := FRestrictInfo.MinSphereLength;
    if TargetHeight + TargetOffset + 0.000001 > FTargetPosition[1] then
    begin
      Target := FTargetPosition;
      Target[1] := TargetHeight + TargetOffset;
      FTargetPosition := Target;
    end;
  end;
  if AdjustCamera then
    if CameraHeight + FRestrictInfo.MinSphereHeight > FCameraPosition[1] + FTargetPosition[1] then
      FCameraPosition[1] := CameraHeight + FRestrictInfo.MinSphereHeight - FTargetPosition[1];
end;
{ @end $7A6270 }

{ @routine $7A6430 TXCamera_DoProgress }
procedure TXCamera.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  if FProgressEnabled and (TargetObject <> nil) then
  begin
    FCameraPosition := FPosition.GetAsAffineVector;
    FTargetPosition := TargetObject.FPosition.GetAsAffineVector;
    if FBounded and Assigned(gProject) and (gProject.GetDateTimeManager <> nil) and
       (FBoundaryRefreshInterval > 0.000001) then
    begin
      FBoundaryRefreshProgress := gProject.GetDateTimeManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000) / FBoundaryRefreshInterval + FBoundaryRefreshProgress;
      if FBoundaryRefreshProgress > 1 then
      begin
        CalcRestrictPolygon;
        EnlargeRestrictPolygon;
        FBoundaryRefreshProgress := Frac(FBoundaryRefreshProgress);
      end;
    end;
    if FMoveToTarget then
    begin
      FPositionDirty := True;
      DoMoveToTarget(Times);
      if FFreeRotation then DoMoveFreeRotation(Times.DeltaTime, True)
      else DoMoveElastic(Times.DeltaTime, True);
    end
    else if FTransitionActive then
    begin
      FPositionDirty := True;
      DoMoveToPosition(Times);
    end
    else if FMoveToMarkObject or FTurnToMarkObject or FTracking then
    begin
      FPositionDirty := True;
      DoMoveToMark(Times);
    end
    else if FAllowElasticMode and FFreeRotation then
    begin
      if FPositionDirty then ResetFreeRotationMode;
      DoMoveFreeRotation(Times.DeltaTime, False);
    end
    else if FAllowElasticMode then
    begin
      if FPositionDirty then ResetElasticMode;
      DoMoveElastic(Times.DeltaTime, False);
    end
    else
    begin
      if FElasticTargetObject = nil then Exit;
      DoMoveElasticTarget(Times.DeltaTime);
      DoMoveElastic(Times.DeltaTime, True);
    end;
    if not FDisableAutoHeight then
    begin
      if FTransitionActive then
      begin
        if FFreeRotation then DoRayCastOffset(False, emTargetRaycast in FElasticModes)
        else DoRayCastOffset(emCameraRaycast in FElasticModes, False);
      end
      else if FMoveToTarget then DoRayCastOffset(True, True);
    end;
    if FDynamicFocalLength or FDynamicDOF or FTransitionActive or FMoveToTarget then ModifyFocalLength;
{$IFDEF FPC}
    ApplyModernCameraOptics;
{$ENDIF}
    FPosition.SetAsAffineVector(FCameraPosition);
    TargetObject.FPosition.SetAsAffineVector(FTargetPosition);
  end;
end;
{ @end $7A6430 }

{ @routine $7A66D0 TXCamera_DoMoveToPosition }
procedure TXCamera.DoMoveToPosition(const Times: TProgressTimes);
var
  DurationSec: Double;
begin
  if FTransitionActive then
  begin
    if (FOwner = nil) or (FOwner.FTransitionDuration <= 0.000001) then
    begin
      if FBounded then RestrictAimPosition(FTargetFrom, FTargetTo);
      FCameraPosition := FCameraTo;
      FTargetPosition := FTargetTo;
      FTransitionTime := 0;
      SetMoveToPosition(False);
      if FFreeRotation then FZoomRatio := GetHeightFactorByPosition(FTargetPosition);
      Exit;
    end;
    DurationSec := FOwner.FTransitionDuration / 1000;
    FTransitionTime := FTransitionTime + Times.DeltaTime;
    if FTransitionTime > DurationSec then
    begin
      FTransitionTime := DurationSec;
      SetMoveToPosition(False);
    end;
    FCameraPosition := VectorLerp(FCameraFrom, FCameraTo,
      -Cos(FTransitionTime / DurationSec * Pi) / 2 + 0.5);
    if FBounded then RestrictAimPosition(FTargetFrom, FTargetTo);
    FTargetPosition := VectorLerp(FTargetFrom, FTargetTo,
      -Cos(FTransitionTime / DurationSec * Pi) / 2 + 0.5);
    if VectorEqualsEpsilon(FCameraPosition, FCameraTo, 0.0033) and
      VectorEqualsEpsilon(FTargetPosition, FTargetTo, 0.0033) and
      (Abs(FocalLength - FEndFocalLength) < 0.0033) then
    begin
      FTransitionTime := DurationSec;
      SetMoveToPosition(False);
    end;
    if FFreeRotation then FZoomRatio := GetHeightFactorByPosition(FTargetPosition);
  end;
end;
{ @end $7A66D0 }

{ @routine $7A68DC TXCamera_DoMoveToMark }
procedure TXCamera.DoMoveToMark(const Times: TProgressTimes);
var
  MarkPosition, MarkDirection, Target, Candidate, DesiredOffset: TAffineVector;
  OriginalPosition: TVector;
  CameraGround, MarkGround: TAffineVector;
  CrossY, RotatedCrossY, Angle: Single;
begin
  if GetMarkObject <> nil then
  begin
    if GetMarkObject is TXGameObject then
    begin
      MarkPosition := TXGameObject(GetMarkObject).FPosition.GetAsAffineVector;
      case FRelativeMarkQuarter of
        rqBack: MarkDirection := TXGameObject(GetMarkObject).GetVirtualDirectionTransformed;
        rqFront: MarkDirection := VectorNegate(TXGameObject(GetMarkObject).GetVirtualDirectionTransformed);
        rqLeft: MarkDirection := VectorRotateAroundY(TXGameObject(GetMarkObject).GetVirtualDirectionTransformed, Pi / 2);
        rqRight: MarkDirection := VectorRotateAroundY(TXGameObject(GetMarkObject).GetVirtualDirectionTransformed, -Pi / 2);
      end;
      MarkDirection := VectorNormalize(MarkDirection);
    end;
    if not FMoveToMarkObject and FTurnToMarkObject and not FTracking then
      OriginalPosition := GetAbsolutePosition;
    if (FTracking or FMoveToMarkObject or FTurnToMarkObject) and
      not VectorEqualsEpsilon(MarkPosition, FTargetPosition) then
    begin
      Target := VectorAdd(FTargetPosition, VectorScale(
        VectorNormalize(VectorSubtract(MarkPosition, FTargetPosition)), FMoveScale * Times.DeltaTime));
      if VectorAngleCosine(VectorSubtract(MarkPosition, FTargetPosition),
        VectorSubtract(MarkPosition, Target)) <= 0 then FTargetPosition := MarkPosition
      else FTargetPosition := Target;
    end;
    if FTracking then
    begin
      DesiredOffset := VectorAdd(VectorScale(MarkDirection, FFollowDistance), FFollowOffset);
      if not VectorEqualsEpsilon(DesiredOffset, FCameraPosition) then
      begin
        Candidate := VectorAdd(FCameraPosition, VectorScale(
          VectorNormalize(VectorSubtract(DesiredOffset, FCameraPosition)), FMoveScale * Times.DeltaTime));
        if VectorAngleCosine(VectorSubtract(DesiredOffset, FCameraPosition),
          VectorSubtract(DesiredOffset, Candidate)) <= 0 then FCameraPosition := DesiredOffset
        else FCameraPosition := Candidate;
      end;
    end;
    if FMoveToMarkObject and FTurnToMarkObject and not FTracking then
    begin
      SetVector(CameraGround, FCameraPosition[0], 0, FCameraPosition[2]);
      SetVector(MarkGround, MarkDirection[0], 0, MarkDirection[2]);
      MarkGround := VectorScale(VectorNormalize(MarkGround), VectorLength(CameraGround));
      CrossY := VectorCrossProduct(CameraGround, MarkGround)[1];
      Angle := ClampValue(FRotateScale * Times.DeltaTime, 0, Pi);
      if CrossY > 0 then CameraGround := VectorRotateAroundY(CameraGround, Angle)
      else CameraGround := VectorRotateAroundY(CameraGround, -Angle);
      RotatedCrossY := VectorCrossProduct(CameraGround, MarkGround)[1];
      if CrossY * RotatedCrossY > 0 then
      begin
        CameraGround[1] := FCameraPosition[1];
        FCameraPosition := CameraGround;
      end
      else
      begin
        MarkGround[1] := FCameraPosition[1];
        FCameraPosition := MarkGround;
      end;
    end;
    if not FMoveToMarkObject and FTurnToMarkObject and not FTracking then SetAbsolutePosition(OriginalPosition);
    if FFollowEnabled then DoRayCastCameraOffset;
  end;
end;
{ @end $7A68DC }

{ @routine $7A6E28 TXCamera_DoMoveElasticTarget }
procedure TXCamera.DoMoveElasticTarget(DeltaTime: Double);
var
  TargetHeight: Single;
  GroundTarget: TAffineVector;
begin
  if (FElasticTargetObject is TXGameObject) and (FElasticTargetObject.GetPlayableObject or
    FElasticTargetObject.FObjectData.FMain.FTargetObject) then
  begin
    TargetHeight := 0;
    if FElasticInfo.IntervalTime > 0 then
      DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime
    else
      DeltaTime := 1;
    if DeltaTime > 1 then DeltaTime := 1;
    if FAllowElasticMode then TargetHeight := FTargetPosition[1];
    GroundTarget[0] := FElasticTargetObject.FPosition.GetAsAffineVector[0];
    GroundTarget[1] := 0;
    GroundTarget[2] := FElasticTargetObject.FPosition.GetAsAffineVector[2];
    FTargetPosition := VectorLerp(FTargetPosition, FElasticTargetObject.FPosition.GetAsAffineVector, DeltaTime);
    if FAllowElasticMode then FTargetPosition[1] := TargetHeight;
    if (emTargetObjRotate in FElasticModes) and not FAllowElasticMode then
    begin
      FCameraPosition := VectorLerp(FCameraPosition, FFollowPosition, DeltaTime * FElasticInfo.RotationVelocity);
      if VectorEqualsEpsilon(FCameraPosition, FFollowPosition) then
        FElasticModes := FElasticModes - [emTargetObjRotate];
    end;
  end
  else FElasticTargetObject := nil;
end;
{ @end $7A6E28 }

{ @routine $7A7048 TXCamera_DoMoveElastic }
procedure TXCamera.DoMoveElastic(DeltaTime: Double; Passive: Boolean);
var
  Step, Radius, NewRadius, Height, TargetHeight, Relative: Single;
  ManualMove: Boolean;
  Plane: TVector4f;
  ClampedTarget, Delta: TAffineVector;

  // @nested $7A6FD4 CalcFrameDelta
  function CalcFrameDelta(var Counter: Double; Interval: Single): Boolean; // @addr $7A6FD4
  begin
    if Interval <= 0.000001 then
    begin
      Result := False;
      Exit;
    end;
    Counter := Counter + DeltaTime;
    if Counter > Interval then
    begin
      Step := Trunc(Counter / Interval) * Interval;
      Counter := Counter - Step;
      Result := True;
    end
    else Result := False;
  end;

begin
  if not Passive then DoMoveElasticTarget(DeltaTime);
  if FElasticInfo.IntervalTime > 0 then
    DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime
  else
    DeltaTime := 0;
  ManualMove := False;
  if (FElasticTargetObject = nil) and (emMovement in FElasticModes) and not Passive then
  begin
    ManualMove := True;
    if CalcFrameDelta(FElapsedStepTime[1], FElasticInfo.StepTimeMoveDirection) then
    begin
      if Step > 1 then Step := 1;
      FDirectionFrom := VectorAngleLerp(FDirectionFrom, FTransitionDirection, Step);
      NormalizeVector(FDirectionFrom);
    end;
    if emMoveAcceleration in FElasticModes then
    begin
      if CalcFrameDelta(FElapsedStepTime[2], FElasticInfo.StepTimeMoveAccel) then
      begin
        FCurrentMoveVelocity := FCurrentMoveVelocity + Step;
        if FCurrentMoveVelocity > FElasticInfo.MoveVelocity then
        begin
          FCurrentMoveVelocity := FElasticInfo.MoveVelocity;
          FElasticModes := FElasticModes - [emMoveAcceleration];
        end;
      end;
    end
    else if emMoveDeceleration in FElasticModes then
    begin
      if CalcFrameDelta(FElapsedStepTime[3], FElasticInfo.StepTimeMoveDecel) then
      begin
        FCurrentMoveVelocity := FCurrentMoveVelocity - Step;
        if FCurrentMoveVelocity <= 0 then
        begin
          FCurrentMoveVelocity := 0;
          FElasticModes := FElasticModes - [emMoveDeceleration, emMovement];
        end;
      end;
    end;
    if CalcFrameDelta(FElapsedStepTime[0], FElasticInfo.StepTimeMove) then
    begin
      Height := TerrainRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
        FTargetPosition[2] + FCameraPosition[2]);
      Height := FTargetPosition[1] + FCameraPosition[1] - Height;
      if Height < FRestrictInfo.MinSphereHeight then Height := FRestrictInfo.MinSphereHeight
      else if Height > FRestrictInfo.SphereHeight then Height := FRestrictInfo.SphereHeight;
      if FRestrictInfo.SphereHeight - FRestrictInfo.MinSphereHeight > 0.000001 then
        Height := (Height - FRestrictInfo.MinSphereHeight) / (FRestrictInfo.SphereHeight - FRestrictInfo.MinSphereHeight)
      else
        Height := 0;
      FTargetPosition := VectorAdd(FTargetPosition, VectorScale(FDirectionFrom,
        (FElasticInfo.HeightVelocityFactor * Height + FCurrentMoveVelocity) * Step * FElasticMoveFactor));
    end;
  end;
  if (emRotation in FElasticModes) and not Passive then
    if CalcFrameDelta(FElapsedStepTime[4], FElasticInfo.StepTimeRotation) then
      RotateVectorAroundY(FCameraPosition, FElasticRotateFactor * Step * FElasticInfo.RotationVelocity);
  if (emDistance in FElasticModes) and not Passive then
    if CalcFrameDelta(FElapsedStepTime[7], FElasticInfo.StepTimeCameraDistance) then
    begin
      Radius := VectorLength(FCameraPosition[0], FCameraPosition[2]);
      if Abs(Radius - FElasticDistance) > 0.000001 then
      begin
        if Step > 1 then Step := 1;
        NewRadius := OSWGeometry.Lerp(Radius, FElasticDistance, Step);
      end
      else
      begin
        FElasticModes := FElasticModes - [emDistance];
        NewRadius := FElasticDistance;
      end;
      if Radius > 0.000001 then
      begin
        FCameraPosition[0] := FCameraPosition[0] * NewRadius / Radius;
        FCameraPosition[2] := FCameraPosition[2] * NewRadius / Radius;
      end
      else
      begin
        FCameraPosition[0] := 0;
        FCameraPosition[2] := NewRadius;
      end;
    end;
  Radius := VectorLength(FCameraPosition[0], FCameraPosition[2]);
  if (Radius < FRestrictInfo.MinSphereLength) and not Passive then
  begin
    if Radius < 0.000001 then
    begin
      FCameraPosition[0] := 0;
      FCameraPosition[2] := FRestrictInfo.MinSphereLength;
    end
    else
    begin
      FCameraPosition[0] := FCameraPosition[0] * FRestrictInfo.MinSphereLength / Radius;
      FCameraPosition[2] := FCameraPosition[2] * FRestrictInfo.MinSphereLength / Radius;
    end;
  end;
  if emCameraRestrict in FElasticModes then
  begin
    if FTargetPosition[0] < FRestrictInfo.MinX then FTargetPosition[0] := FRestrictInfo.MinX;
    if FTargetPosition[0] > FRestrictInfo.MaxX then FTargetPosition[0] := FRestrictInfo.MaxX;
    if FTargetPosition[2] < FRestrictInfo.MinZ then FTargetPosition[2] := FRestrictInfo.MinZ;
    if FTargetPosition[2] > FRestrictInfo.MaxZ then FTargetPosition[2] := FRestrictInfo.MaxZ;
  end;
  if (emTargetRaycast in FElasticModes) and not FDisableAutoHeight then
  begin
    Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
    TargetHeight := Height + FHeightTarget + FMovingTargetOffset;
    if emDistance in FElasticModes then
      FTargetPosition[1] := TargetHeight - FMovingTargetOffset
    else if CalcFrameDelta(FElapsedStepTime[5], FElasticInfo.StepTimeTargetRaycast) then
    begin
      if Step > 1 then Step := 1;
      FTargetPosition[1] := OSWGeometry.Lerp(FTargetPosition[1], TargetHeight, Step);
    end;
    if Height + FRestrictInfo.MinTargetHeight > FTargetPosition[1] then
      FTargetPosition[1] := Height + FRestrictInfo.MinTargetHeight;
  end;
  Relative := GetElasticCameraHeight(FCameraPosition[0], FCameraPosition[2]);
  if (emCameraRaycast in FElasticModes) and not FDisableAutoHeight then
  begin
    Height := TerrainRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
      FTargetPosition[2] + FCameraPosition[2]) - FTargetPosition[1];
    TargetHeight := Height + Relative + FMovingCameraOffset;
    if emDistance in FElasticModes then
      FCameraPosition[1] := TargetHeight - FMovingCameraOffset
    else if CalcFrameDelta(FElapsedStepTime[6], FElasticInfo.StepTimeCameraRaycast) then
    begin
      if Step > 1 then Step := 1;
      FCameraPosition[1] := OSWGeometry.Lerp(FCameraPosition[1], TargetHeight, Step);
    end;
    if Height + FRestrictInfo.MinSphereHeight > FCameraPosition[1] then
      FCameraPosition[1] := Height + FRestrictInfo.MinSphereHeight
    else if Height + FRestrictInfo.SphereHeight < FCameraPosition[1] then
      FCameraPosition[1] := Height + FRestrictInfo.SphereHeight;
    if ObjectRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
      FTargetPosition[2] + FCameraPosition[2], Height, Plane) then
    begin
      Height := Height + 1;
      if FTargetPosition[1] + FCameraPosition[1] < Height then
        FCameraPosition[1] := Height - FTargetPosition[1];
    end;
  end
  else if not Passive then FCameraPosition[1] := Relative;
  if FBounded then
    if not Passive and (FElasticTargetObject = nil) then
    begin
      RestrictCamera(ClampedTarget);
      if VectorDistance2D(FTargetPosition, ClampedTarget) > 0.000001 then
      begin
        if ManualMove = True then FTargetPosition := ClampedTarget
        else
        begin
          FMoveStartX := FTargetPosition[0];
          FMoveStartZ := FTargetPosition[2];
          Delta := VectorSubtract(ClampedTarget, FTargetPosition);
          Delta[1] := 0;
          NormalizeVector(Delta);
          ClampedTarget := VectorAdd(ClampedTarget, VectorScale(Delta, FBoundaryReturnDistance));
          FMoveEndX := ClampedTarget[0];
          FMoveEndZ := ClampedTarget[2];
          SetMoveToTarget(True);
        end;
      end;
    end;
end;
{ @end $7A7048 }

{ @routine $7A79B8 TXCamera_DoMoveToTarget }
procedure TXCamera.DoMoveToTarget(const Times: TProgressTimes);
var
  Terrain, Rotation, Cosine, Sine: Single;
  Direction, InitialOffset, Forward, StartPoint, EndPoint: TAffineVector;
  UpdatedPosition: TVector;
  RelativePosition: TAffineVector;
  Heading, DesiredHeading: Single;

  // @nested $7A7864 GetAngle
  function GetAngle(Cosine, Sine: Single): Single; // @addr $7A7864
  begin
    if Abs(Cosine) < 0.000001 then
    begin
      if Sine > 0.000001 then Result := Pi / 2
      else Result := 3 * Pi / 2;
    end
    else if Abs(Sine) < 0.000001 then
    begin
      if Cosine > 0.000001 then Result := 0
      else Result := Pi;
    end
    else if (Cosine > 0) and (Sine > 0) then Result := ArcTan(Sine / Cosine)
    else if (Cosine < 0) and (Sine > 0) then Result := Pi - ArcTan(Abs(Sine / Cosine))
    else if (Cosine > 0) and (Sine < 0) then Result := 2 * Pi - ArcTan(Abs(Sine / Cosine))
    else Result := Pi + ArcTan(Sine / Cosine);
  end;

  function NormalizeAngle1(Angle: Single): Single;
  begin
    Result := Angle;
    if Angle < 0 then Result := Result + 2 * Pi;
  end;
begin
  Heading := 0;
  SetVector(Forward, 1, 0, 0);
  if FBounded then
  begin
    EndPoint[0] := FMoveEndX;
    EndPoint[1] := 0;
    EndPoint[2] := FMoveEndZ;
    StartPoint[0] := FMoveStartX;
    StartPoint[1] := 0;
    StartPoint[2] := FMoveStartZ;
    RestrictAimPosition(StartPoint, EndPoint);
    FMoveEndX := EndPoint[0];
    FMoveEndZ := EndPoint[2];
  end;
  if FFollowTerrain then
  begin
    Direction := FMoveDirection;
    Cosine := VectorAngleCosine(Direction, Forward);
    Sine := VectorLength(VectorCrossProduct(Direction, Forward)) *
      Sign(VectorCrossProduct(Direction, Forward)[1]);
    Heading := GetAngle(Cosine, Sine);
    Heading := NormalizeAngle(Heading);
    SetVector(InitialOffset, GetAbsolutePosition[0] - FTargetPosition[0],
      0, GetAbsolutePosition[2] - FTargetPosition[2]);
  end;
  if Byte(FEaseMovement) = 1 then
  begin
    FMoveTime := FMoveTime + Times.DeltaTime;
    if FMoveTime * FMoveDuration > 1 then
    begin
      FTargetPosition[0] := FMoveEndX;
      FTargetPosition[2] := FMoveEndZ;
      SetMoveToTarget(False);
      if FFollowTerrain then
      begin
        SetVector(RelativePosition, GetAbsolutePosition[0] - FTargetPosition[0],
          0, GetAbsolutePosition[2] - FTargetPosition[2]);
        NormalizeVector(RelativePosition);
        Cosine := VectorAngleCosine(RelativePosition, Forward);
        Sine := VectorLength(VectorCrossProduct(RelativePosition, Forward)) *
          Sign(VectorCrossProduct(RelativePosition, Forward)[1]);
        DesiredHeading := GetAngle(Cosine, Sine);
        DesiredHeading := NormalizeAngle(DesiredHeading);
        if Abs(DesiredHeading - Heading) > Pi then
        begin
          if DesiredHeading > 0 then DesiredHeading := DesiredHeading - 2 * Pi
          else DesiredHeading := DesiredHeading + 2 * Pi;
        end;
        Rotation := Heading - DesiredHeading;
        Rotation := NormalizeAngle(-Rotation);
        Cosine := Cos(Rotation);
        Sine := Sin(Rotation);
        SetVector(UpdatedPosition,
          TargetObject.FPosition.FCoords[0] +
            (GetAbsolutePosition[0] - FTargetPosition[0]) * Cosine +
            (GetAbsolutePosition[2] - FTargetPosition[2]) * Sine,
          GetAbsolutePosition[1],
          TargetObject.FPosition.FCoords[2] +
            (GetAbsolutePosition[2] - FTargetPosition[2]) * Cosine -
            (GetAbsolutePosition[0] - FTargetPosition[0]) * Sine, 1);
        SetAbsolutePosition(UpdatedPosition);
      end;
    end
    else
    begin
      FTargetPosition[0] := OSWGeometry.Lerp(FMoveStartX, FMoveEndX, FMoveTime * FMoveDuration);
      FTargetPosition[2] := OSWGeometry.Lerp(FMoveStartZ, FMoveEndZ, FMoveTime * FMoveDuration);
      if FFollowTerrain then
      begin
        SetVector(RelativePosition, GetAbsolutePosition[0] - FTargetPosition[0],
          0, GetAbsolutePosition[2] - FTargetPosition[2]);
        NormalizeVector(RelativePosition);
        Cosine := VectorAngleCosine(RelativePosition, Forward);
        Sine := VectorLength(VectorCrossProduct(RelativePosition, Forward)) *
          Sign(VectorCrossProduct(RelativePosition, Forward)[1]);
        DesiredHeading := GetAngle(Cosine, Sine);
        DesiredHeading := NormalizeAngle(DesiredHeading);
        if Abs(DesiredHeading - Heading) > Pi then
        begin
          if DesiredHeading > 0 then DesiredHeading := DesiredHeading - 2 * Pi
          else DesiredHeading := DesiredHeading + 2 * Pi;
        end;
        Rotation := OSWGeometry.AngleLerp(DesiredHeading, Heading, FMoveTime * FMoveDuration) - DesiredHeading;
        Rotation := NormalizeAngle(-Rotation);
        Cosine := Cos(Rotation);
        Sine := Sin(Rotation);
        SetVector(UpdatedPosition,
          (GetAbsolutePosition[0] - FTargetPosition[0]) * Cosine +
            FTargetPosition[0] +
            (GetAbsolutePosition[2] - FTargetPosition[2]) * Sine,
          GetAbsolutePosition[1],
          (GetAbsolutePosition[2] - FTargetPosition[2]) * Cosine +
            FTargetPosition[2] -
            (GetAbsolutePosition[0] - FTargetPosition[0]) * Sine, 1);
        SetAbsolutePosition(UpdatedPosition);
      end;
    end;
    if not FDisableAutoHeight and not FFreeRotation then
    begin
      Terrain := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
      FTargetPosition[1] := Terrain + FHeightTarget;
    end;
  end;
end;
{ @end $7A79B8 }

{ @routine $7A8124 TXCamera_DoMoveFreeRotationTarget }
procedure TXCamera.DoMoveFreeRotationTarget(DeltaTime: Double);
var
  TargetHeight: Single;
  Offset: TAffineVector;
begin
  if (FElasticTargetObject is TXGameObject) and (FElasticTargetObject.GetPlayableObject or
    FElasticTargetObject.FObjectData.FMain.FTargetObject) then
  begin
    Offset := FCameraPosition;
    Offset[1] := 0;
    NormalizeVector(Offset);
    RecalculateTargetObjectDistance;
    ScaleVector(Offset, -FTargetObjectDistance);
    FTargetPosition := VectorAdd(FTargetPosition, Offset);
    if DeltaTime > 1 then DeltaTime := 1;
    TargetHeight := FTargetPosition[1];
    FTargetPosition := VectorLerp(FTargetPosition, FElasticTargetObject.FPosition.GetAsAffineVector, DeltaTime);
    FTargetPosition[1] := TargetHeight;
    if (emTargetObjRotate in FElasticModes) and not FAllowElasticMode then
    begin
      FCameraPosition := VectorLerp(FCameraPosition, FFollowPosition, DeltaTime * FElasticInfo.RotationVelocity);
      if VectorEqualsEpsilon(FCameraPosition, FFollowPosition) then
        FElasticModes := FElasticModes - [emTargetObjRotate];
    end;
    FTargetPosition := VectorSubtract(FTargetPosition, Offset);
  end
  else
  begin
    FElasticTargetObject := nil;
    FTargetObjectDistance := -1;
  end;
end;
{ @end $7A8124 }

{ @routine $7A8388 TXCamera_DoMoveFreeRotation }
procedure TXCamera.DoMoveFreeRotation(DeltaTime: Double; Passive: Boolean);
var
  Step, RotStep, Height, Powered, Terrain, Limit, NewHeight, Distance, HeightSpan: Single;
  ManualMove, DidRotateStep: Boolean;
  ClampedTarget, Delta: TAffineVector;
  Plane: TVector4f;

  // @nested $7A8314 CalcFrameDelta
  function CalcFrameDelta(var Counter: Double; Interval: Single): Boolean; // @addr $7A8314
  begin
    if Interval <= 0.000001 then
    begin
      Result := False;
      Exit;
    end;
    Counter := Counter + DeltaTime;
    if Counter > Interval then
    begin
      Step := Trunc(Counter / Interval) * Interval;
      Counter := Counter - Step;
      Result := True;
    end
    else Result := False;
  end;

begin
  if FElasticInfo.IntervalTime > 0 then
    DeltaTime := DeltaTime * 1000 / FElasticInfo.IntervalTime
  else
    DeltaTime := 0;
  ManualMove := False;
  if (FElasticTargetObject = nil) and (emMovement in FElasticModes) and not Passive then
  begin
    ManualMove := True;
    if CalcFrameDelta(FElapsedStepTime[1], FElasticInfo.StepTimeMoveDirection) then
    begin
      if Step > 1 then Step := 1;
      FDirectionFrom := VectorAngleLerp(FDirectionFrom, FTransitionDirection, Step);
      NormalizeVector(FDirectionFrom);
    end;
    if emMoveAcceleration in FElasticModes then
    begin
      if CalcFrameDelta(FElapsedStepTime[2], FElasticInfo.StepTimeMoveAccel) then
      begin
        FCurrentMoveVelocity := FCurrentMoveVelocity + Step;
        if FCurrentMoveVelocity > FElasticInfo.MoveVelocity then
        begin
          FCurrentMoveVelocity := FElasticInfo.MoveVelocity;
          FElasticModes := FElasticModes - [emMoveAcceleration];
        end;
      end;
    end
    else if emMoveDeceleration in FElasticModes then
    begin
      if CalcFrameDelta(FElapsedStepTime[3], FElasticInfo.StepTimeMoveDecel) then
      begin
        FCurrentMoveVelocity := FCurrentMoveVelocity - Step;
        if FCurrentMoveVelocity <= 0 then
        begin
          FCurrentMoveVelocity := 0;
          FElasticModes := FElasticModes - [emMoveDeceleration, emMovement];
        end;
      end;
    end;
    if CalcFrameDelta(FElapsedStepTime[0], FElasticInfo.StepTimeMove) and not Passive then
    begin
      Height := TerrainRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
        FTargetPosition[2] + FCameraPosition[2]);
      Height := FTargetPosition[1] + FCameraPosition[1] - Height;
      if Height < FRestrictInfo.MinSphereHeight then Height := FRestrictInfo.MinSphereHeight
      else if Height > FRestrictInfo.SphereHeight then Height := FRestrictInfo.SphereHeight;
      if FRestrictInfo.SphereHeight - FRestrictInfo.MinSphereHeight > 0.000001 then
        Height := (Height - FRestrictInfo.MinSphereHeight) / (FRestrictInfo.SphereHeight - FRestrictInfo.MinSphereHeight)
      else
        Height := 0;
      FTargetPosition := VectorAdd(FTargetPosition, VectorScale(FDirectionFrom,
        (FElasticInfo.HeightVelocityFactor * Height + FCurrentMoveVelocity) * Step * FElasticMoveFactor));
    end;
  end;
  if emTargetRaycast in FElasticModes then
  begin
    Terrain := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
    if FElasticTargetObject = nil then Height := Terrain
    else Height := FElasticTargetObject.FPosition.FCoords[1];
  end
  else
  begin
    Terrain := 0;
    Height := 0;
  end;
  FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
  if Abs(FMaxTargetHeight - FSmoothedMaxTargetHeight) > 0.01 then
  begin
    FSmoothedMaxTargetHeight := OSWGeometry.Lerp(FSmoothedMaxTargetHeight, FMaxTargetHeight, DeltaTime * FFreeRotationInfo.MaxHeightLerpFactor);
    if FTargetPosition[1] < FMaxTargetHeight then
    begin
      FSmoothedMaxTargetHeight := FMaxTargetHeight;
      HeightSpan := FSmoothedMaxTargetHeight - FRestrictInfo.MinSphereLength - Height;
      if HeightSpan > 0.000001 then
        FZoomRatio := (FTargetPosition[1] - FRestrictInfo.MinSphereLength - Height) / HeightSpan
      else
        FZoomRatio := 0;
    end
    else if FTargetPosition[1] < FSmoothedMaxTargetHeight then FSmoothedMaxTargetHeight := FTargetPosition[1]
    else FTargetPosition[1] := FSmoothedMaxTargetHeight;
  end
  else FSmoothedMaxTargetHeight := FMaxTargetHeight;
  DidRotateStep := False;
  RotStep := 0;
  if (emRotation in FElasticModes) and not Passive then
    if CalcFrameDelta(FElapsedStepTime[4], FElasticInfo.StepTimeRotation) then
    begin
      DidRotateStep := True;
      RotStep := Step;
      RotateVectorAroundY(FCameraPosition, FElasticRotateFactor * Step * FElasticInfo.RotationVelocity);
    end;
  if (emVRotation in FElasticModes) and not Passive then
  begin
    if not DidRotateStep then
    begin
      if CalcFrameDelta(FElapsedStepTime[4], FElasticInfo.StepTimeRotation) then
      begin
        DidRotateStep := True;
        RotStep := Step;
      end;
    end;
    if DidRotateStep then
    begin
      RotateVector(FCameraPosition, FHorizontalLeft, FElasticVRotateFactor * RotStep * FElasticInfo.RotationVelocity);
      FPitchAngle := FPitchAngle + OSWGeometry.RadToDeg(FElasticVRotateFactor * RotStep * FElasticInfo.RotationVelocity);
      RestrictPitchAngle;
    end;
  end;
  if (emDistance in FElasticModes) and not Passive then
    if CalcFrameDelta(FElapsedStepTime[7], FElasticInfo.StepTimeCameraDistance) then
    begin
      if MaxFloat(Height, Terrain) + FRestrictInfo.MinSphereLength - 0.000001 > FDesiredTargetHeight then
        FDesiredTargetHeight := MaxFloat(Height, Terrain) + FRestrictInfo.MinSphereLength;
      if Abs(FTargetPosition[1] - FDesiredTargetHeight) > 0.000001 then
      begin
        if Step > 1 then Step := 1;
        NewHeight := OSWGeometry.Lerp(FTargetPosition[1], FDesiredTargetHeight, Step);
      end
      else
      begin
        FElasticModes := FElasticModes - [emDistance];
        NewHeight := FDesiredTargetHeight;
      end;
      FTargetPosition[1] := NewHeight;
    end;
  HeightSpan := FSmoothedMaxTargetHeight - FRestrictInfo.MinSphereLength - Height;
  if HeightSpan > 0.000001 then
    FZoomRatio := (FTargetPosition[1] - FRestrictInfo.MinSphereLength - Height) / HeightSpan
  else
    FZoomRatio := 0;
  FZoomRatio := ClampValue(FZoomRatio, 0, 1);
  Powered := OSWGeometry.Power(FZoomRatio, FFreeRotationInfo.AngleLerpPower);
  FPitchMinimum := OSWGeometry.Lerp(FFreeRotationInfo.MinHeightMinAngle, FFreeRotationInfo.MaxHeightMinAngle, Powered);
  FPitchMaximum := OSWGeometry.Lerp(FFreeRotationInfo.MinHeightMaxAngle, FFreeRotationInfo.MaxHeightMaxAngle, Powered);
  RestrictPitchAngle;
  if not Passive then DoMoveFreeRotationTarget(DeltaTime);
  if emCameraRestrict in FElasticModes then
  begin
    if FTargetPosition[0] < FRestrictInfo.MinX then FTargetPosition[0] := FRestrictInfo.MinX;
    if FTargetPosition[0] > FRestrictInfo.MaxX then FTargetPosition[0] := FRestrictInfo.MaxX;
    if FTargetPosition[2] < FRestrictInfo.MinZ then FTargetPosition[2] := FRestrictInfo.MinZ;
    if FTargetPosition[2] > FRestrictInfo.MaxZ then FTargetPosition[2] := FRestrictInfo.MaxZ;
  end;
  if emTargetRaycast in FElasticModes then
  begin
    Limit := Terrain + FRestrictInfo.MinSphereLength;
    if Limit > FTargetPosition[1] then FTargetPosition[1] := Limit;
    if FTargetPosition[1] > FSmoothedMaxTargetHeight then FTargetPosition[1] := FSmoothedMaxTargetHeight;
    if ObjectRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
      FTargetPosition[2] + FCameraPosition[2], Limit, Plane) then
    begin
      Limit := Limit + 1;
      if FTargetPosition[1] + FCameraPosition[1] < Limit then
        FTargetPosition[1] := Limit - FCameraPosition[1];
    end;
  end;
  if not (emDistance in FElasticModes) then
  begin
    FElasticDistance := FTargetPosition[1] - Height;
    FElasticDistance := ClampValue(FElasticDistance, FRestrictInfo.MinSphereLength, FRestrictInfo.SphereLength);
  end;
  if FBounded then
    if not Passive and (FElasticTargetObject = nil) then
    begin
      RestrictCamera(ClampedTarget);
      Distance := VectorDistance2D(FTargetPosition, ClampedTarget);
      if Distance > 0.000001 then
      begin
        if ManualMove = True then FTargetPosition := ClampedTarget
        else
        begin
          FMoveStartX := FTargetPosition[0];
          FMoveStartZ := FTargetPosition[2];
          Delta := VectorSubtract(ClampedTarget, FTargetPosition);
          Delta[1] := 0;
          NormalizeVector(Delta);
          ClampedTarget := VectorAdd(ClampedTarget, VectorScale(Delta, FBoundaryReturnDistance));
          FMoveEndX := ClampedTarget[0];
          FMoveEndZ := ClampedTarget[2];
          SetMoveToTarget(True);
        end;
      end;
    end;
end;
{ @end $7A8388 }

{ @routine $7A8C0C TXCamera_SetRelativeMarkQuarter }
procedure TXCamera.SetRelativeMarkQuarter(Value: TXRelativeQuarter);
begin
  FRelativeMarkQuarter := Value;
end;
{ @end $7A8C0C }

{ @routine $7A8C14 TXCamera_SetMoveToMarkObject }
procedure TXCamera.SetMoveToMarkObject(Value: Boolean);
begin
  if Value then
  begin
    SetMoveToPosition(False);
    SetMoveToTarget(False);
  end;
  FMoveToMarkObject := Value;
end;
{ @end $7A8C14 }

{ @routine $7A8C3C TXCamera_SetElasticMoveMode }
procedure TXCamera.SetElasticMoveMode(Enabled: Boolean);
begin
  if Enabled then
  begin
    if emMovement in FElasticModes then
    begin
      if not (emMoveDeceleration in FElasticModes) then Exit;
      FElasticModes := FElasticModes - [emMoveDeceleration];
    end
    else
    begin
      FCurrentMoveVelocity := 0;
      FDirectionFrom := FTransitionDirection;
    end;
    if FElasticInfo.StepTimeMoveAccel < 0.000001 then
    begin
      FCurrentMoveVelocity := FElasticInfo.MoveVelocity;
      FElasticModes := FElasticModes + [emMovement];
    end
    else FElasticModes := FElasticModes + [emMoveAcceleration, emMovement];
    FMovingTargetOffset := FElasticInfo.TargetOffset;
    FMovingCameraOffset := FElasticInfo.CameraOffset;
  end
  else if emMovement in FElasticModes then
    if not (emMoveDeceleration in FElasticModes) then
    begin
      FElasticModes := FElasticModes - [emMoveAcceleration];
      FElasticModes := FElasticModes + [emMoveDeceleration];
      FMovingTargetOffset := 0;
      FMovingCameraOffset := 0;
    end;
end;
{ @end $7A8C3C }

{ @routine $7A8D6C TXCamera_SetTurnToMarkObject }
procedure TXCamera.SetTurnToMarkObject(Value: Boolean);
begin
  if Value then
  begin
    SetMoveToPosition(False);
    SetMoveToTarget(False);
  end;
  FTurnToMarkObject := Value;
end;
{ @end $7A8D6C }

{ @routine $7A8D94 TXCamera_SetTracking }
procedure TXCamera.SetTracking(Value: Boolean);
begin
  if Value then
  begin
    SetMoveToPosition(False);
    SetMoveToTarget(False);
  end;
  FTracking := Value;
end;
{ @end $7A8D94 }

{ @routine $7A8DBC TXCamera_SetTrackingDistance }
procedure TXCamera.SetTrackingDistance(Value: Single);
begin
  FFollowDistance := Value;
end;
{ @end $7A8DBC }

{ @routine $7A8DCC TXCamera_SetTrackingOffset }
procedure TXCamera.SetTrackingOffset(const Value: TAffineVector);
begin
  FFollowOffset := Value;
end;
{ @end $7A8DCC }

{ @routine $7A8DE8 TXCamera_SetMarkObject }
procedure TXCamera.SetMarkObject(Value: TObject);
begin
  FFollowObject := Value;
  FFollowGroupName := '';
  FFollowObjectName := '';
  if FFollowObject is TXGameObject then
  begin
    FFollowGroupName := TXGameObject(GetMarkObject).GetPlayerName;
    FFollowObjectName := TXGameObject(GetMarkObject).GetCustomName;
  end;
end;
{ @end $7A8DE8 }

{ @routine $7A8E94 TXCamera_GetMarkObject }
function TXCamera.GetMarkObject: TObject;
begin
  if (FFollowObject = nil) and (Length(FFollowGroupName) > 0) and (Length(FFollowObjectName) > 0) then
    SetMarkObjectPlayerNameCustomName(FFollowGroupName, FFollowObjectName);
  Result := FFollowObject;
end;
{ @end $7A8E94 }

{ @routine $7A8EDC TXCamera_SetMarkObjectPlayerNameCustomName }
procedure TXCamera.SetMarkObjectPlayerNameCustomName(const PlayerName, ObjectName: AnsiString);
var
  Player: TXPlayer;
begin
  FFollowObjectName := '';
  FFollowGroupName := '';
  if Assigned(FOwner) then
    if FOwner.FProject is TXProject then
    begin
      Player := TXProject(FOwner.FProject).FPlayers.GetPlayerByName(PlayerName);
      if Assigned(Player) then
      begin
        SetMarkObject(Player.GetGameObjectByCustomName(ObjectName));
        if GetMarkObject is TXGameObject then
        begin
          FFollowObjectName := TXGameObject(GetMarkObject).GetCustomName;
          FFollowGroupName := TXGameObject(GetMarkObject).GetPlayerName;
        end;
      end;
    end;
end;
{ @end $7A8EDC }

{ @routine $7A8FDC TXCamera_CalculateDirectionVectors }
procedure TXCamera.CalculateDirectionVectors;
var Factor: Single;
begin
  FViewDirection := AbsoluteVectorToTarget;
  if VectorLength(FViewDirection) = 0 then FViewDirection := ZHmgVector;
  NormalizeVector(FViewDirection);
  FViewRight := VectorCrossProduct(FViewDirection, FUp.FCoords);
  if VectorLength(FViewRight) < 0.00001 then
  begin
    FViewRight := VectorCrossProduct(ZHmgVector, FUp.FCoords);
    if VectorLength(FViewRight) < 0.00001 then
      FViewRight := VectorCrossProduct(XHmgVector, FUp.FCoords);
  end;
  FViewUp := VectorCrossProduct(FViewRight, FViewDirection);
  NormalizeVector(FViewUp);
  FViewLeft := VectorCrossProduct(FViewUp, FViewDirection);
  NormalizeVector(FViewRight);
  NormalizeVector(FViewLeft);
  Factor := VectorNorm(FViewLeft[0], FViewLeft[2]);
  FHorizontalLeft[0] := FViewLeft[0] * Factor;
  FHorizontalLeft[1] := 0;
  FHorizontalLeft[2] := FViewLeft[2] * Factor;
  Factor := VectorNorm(FViewDirection[0], FViewDirection[2]);
  FHorizontalForward[1] := 0;
  if Factor < 0.000001 then
  begin
    Factor := VectorNorm(FViewUp[0], FViewUp[2]);
    if Factor > 1e-12 then
    begin
      Factor := RSqrt(Factor);
      FHorizontalForward[0] := FViewUp[0] * Factor;
      FHorizontalForward[2] := FViewUp[2] * Factor;
    end
    else
    begin
      FHorizontalForward[0] := 0;
      FHorizontalForward[2] := -1;
    end;
  end
  else
  begin
    Factor := RSqrt(Factor);
    FHorizontalForward[0] := FViewDirection[0] * Factor;
    FHorizontalForward[2] := FViewDirection[2] * Factor;
  end;
end;
{ @end $7A8FDC }

{ @routine $7A9228 TXCamera_MoveCameraAround }
procedure TXCamera.MoveCameraAround(Value: Single);
var
  OriginalPosition, V, Axis, Scaled: TAffineVector;
  Angle, Distance: Single;
begin
  if not FMoveToTarget and not FTransitionActive and not FMoveToMarkObject and
    not FTurnToMarkObject and not FTracking then
  begin
    OriginalPosition := FPosition.GetAsAffineVector;
    V := OriginalPosition;
    Distance := VectorLength(V);
    if Distance <= 0.000001 then Exit;
    ScaleVector(V, 1 / Distance);
    Axis := VectorCrossProduct(FUp.GetAsAffineVector, V);
    if VectorNorm(Axis) < 0.001 * 0.001 then Axis := XVector
    else NormalizeVector(Axis);
    Angle := ArcCos(ClampValue(VectorDotProduct(FUp.GetAsAffineVector, V), -1, 1));
    Angle := ClampValue(Angle, 0.025, Pi - 0.025);
    V := FUp.GetAsAffineVector;
    RotateVector(V, Axis, -Angle);
    RotateVector(V, FUp.GetAsAffineVector, -DegToRad(Value));
    Scaled := VectorScale(V, Distance);
    FPosition.SetAsAffineVector(Scaled);
    if FElasticTargetObject <> nil then FFollowPosition := FPosition.GetAsAffineVector;
    ResetElasticMode;
  end;
end;
{ @end $7A9228 }

procedure TXCamera.SetPositionY(Value: Single);
begin
  if not FMoveToMarkObject and not FTurnToMarkObject and not FTracking and
    not FMoveToTarget and not FAllowElasticMode then FPosition.SetCoordinate(1, Value);
end;

function TXCamera.GetPositionY: Single;
begin
  Result := FPosition.FCoords[1];
end;

{ @routine $7A93EC TXCamera_SetBounded }
procedure TXCamera.SetBounded(Bounded: Boolean);
begin
  FBounded := Bounded;
  FNearestGroupIndex := -1;
end;
{ @end $7A93EC }

{ @routine $7A9400 TXCamera_SetPropertiesFromInfo }
function TXCamera.SetPropertiesFromInfo(State: PXCameraInfo): Boolean;
begin
  if State <> nil then
  begin
  FName := State.Name;
  TargetObject.FPosition.SetCoordinate(0, State.TargetX);
  TargetObject.FPosition.SetCoordinate(1, State.TargetY);
  TargetObject.FPosition.SetCoordinate(2, State.TargetZ);
  FTargetPosition := TargetObject.FPosition.GetAsAffineVector;
  FPosition.SetCoordinate(0, State.PosX);
  FPosition.SetCoordinate(1, State.PosY);
  FPosition.SetCoordinate(2, State.PosZ);
  FCameraPosition := FPosition.GetAsAffineVector;
  FDirection.SetCoordinate(0, State.DirX);
  FDirection.SetCoordinate(1, State.DirY);
  FDirection.SetCoordinate(2, State.DirZ);
  FUp.SetCoordinate(0, State.UpX);
  FUp.SetCoordinate(1, State.UpY);
  FUp.SetCoordinate(2, State.UpZ);
  SetFocalLength(State.FocalLength);
{$IFDEF FPC}
  FModernVanillaFocalLength := State.FocalLength;
  FModernFocalLengthApplied := False;
{$ENDIF}
  SetDepthOfView(State.DepthOfView);
  FMoveScale := State.MoveScale;
  FRotateScale := State.RotateScale;
  SetRelativeMarkQuarter(State.RelativeMarkQuarter);
  SetMoveToMarkObject(State.MoveToMarkObject);
  SetTurnToMarkObject(State.TurnToMarkObject);
  SetTracking(State.Tracking);
  SetTrackingDistance(State.FollowDistance);
  FFollowOffset[0] := State.TrackingOffsetX;
  FFollowOffset[1] := State.TrackingOffsetY;
  FFollowOffset[2] := State.TrackingOffsetZ;
  FFollowObjectName := State.FollowObjectName;
  FFollowGroupName := State.FollowGroupName;
  FFollowEnabled := State.FollowEnabled;
  FFollowObject := nil;
  Result := True;
  end
  else Result := False;
end;
{ @end $7A9400 }

{ @routine $7A95E8 TXCamera_SetPropertiesToInfo }
function TXCamera.SetPropertiesToInfo(State: PXCameraInfo): Boolean;
begin
  if State <> nil then
  begin
  State.TargetX := TargetObject.FPosition.FCoords[0];
  State.TargetY := TargetObject.FPosition.FCoords[1];
  State.TargetZ := TargetObject.FPosition.FCoords[2];
  State.PosX := FPosition.FCoords[0];
  State.PosY := FPosition.FCoords[1];
  State.PosZ := FPosition.FCoords[2];
  State.DirX := FDirection.FCoords[0];
  State.DirY := FDirection.FCoords[1];
  State.DirZ := FDirection.FCoords[2];
  State.UpX := FUp.FCoords[0];
  State.UpY := FUp.FCoords[1];
  State.UpZ := FUp.FCoords[2];
{$IFDEF FPC}
  if FModernFocalLengthApplied and (FModernVanillaFocalLength > 0) then
    State.FocalLength := FModernVanillaFocalLength
  else
    State.FocalLength := FocalLength;
{$ELSE}
  State.FocalLength := FocalLength;
{$ENDIF}
  State.DepthOfView := DepthOfView;
  State.MoveScale := FMoveScale;
  State.RotateScale := FRotateScale;
  State.RelativeMarkQuarter := FRelativeMarkQuarter;
  State.MoveToMarkObject := FMoveToMarkObject;
  State.TurnToMarkObject := FTurnToMarkObject;
  State.FollowObjectName := FFollowObjectName;
  State.FollowGroupName := FFollowGroupName;
  State.FollowEnabled := FFollowEnabled;
  State.TrackingOffsetX := FFollowOffset[0];
  State.TrackingOffsetY := FFollowOffset[1];
  State.TrackingOffsetZ := FFollowOffset[2];
  State.Tracking := FTracking;
  State.FollowDistance := FFollowDistance;
  Result := True;
  end
  else Result := False;
end;
{ @end $7A95E8 }

{ @routine $7A9710 TXCamera_LoadFromStream }
procedure TXCamera.LoadFromStream(Stream: TStream);
var
  Value: Single;
  Name: TCamString;
  Flag: Boolean;
begin
  FElasticTargetObject := nil;
  Stream.Read(Name, 21);
  FName := Name;
  Stream.Read(Value, 4); TargetObject.FPosition.SetCoordinate(0, Value);
  Stream.Read(Value, 4); TargetObject.FPosition.SetCoordinate(2, Value);
  Stream.Read(Value, 4); TargetObject.FPosition.SetCoordinate(1, Value);
  Stream.Read(Value, 4); FPosition.SetCoordinate(0, Value);
  Stream.Read(Value, 4); FPosition.SetCoordinate(1, Value);
  Stream.Read(Value, 4); FPosition.SetCoordinate(2, Value);
  Stream.Read(Value, 4); FDirection.SetCoordinate(0, Value);
  Stream.Read(Value, 4); FDirection.SetCoordinate(1, Value);
  Stream.Read(Value, 4); FDirection.SetCoordinate(2, Value);
  Stream.Read(Value, 4); FUp.SetCoordinate(0, Value);
  Stream.Read(Value, 4); FUp.SetCoordinate(1, Value);
  Stream.Read(Value, 4); FUp.SetCoordinate(2, Value);
  Stream.Read(Value, 4); SetFocalLength(Value);
{$IFDEF FPC}
  FModernVanillaFocalLength := Value;
  FModernFocalLengthApplied := False;
{$ENDIF}
  Stream.Read(Value, 4); SetDepthOfView(Value);
  FTargetTo := TargetObject.FPosition.GetAsAffineVector;
  FCameraTo := FPosition.GetAsAffineVector;
  Stream.Read(Value, 4); FMoveScale := Value;
  Stream.Read(Value, 4); FRotateScale := Value;
  Stream.Read(FRelativeMarkQuarter, 1);
  Stream.Read(Flag, 1); FMoveToMarkObject := Flag;
  Stream.Read(Flag, 1); SetTurnToMarkObject(Flag);
  Stream.Read(Flag, 1); FFollowEnabled := Flag;
  Stream.Read(Flag, 1); SetTracking(Flag);
  FFollowGroupName := LoadStrStream(Stream);
  FFollowObjectName := LoadStrStream(Stream);
  FFollowObject := nil;
  Stream.Read(FCameraTo, 12);
  Stream.Read(FTargetTo, 12);
  Stream.Read(Flag, 1); SetMoveToPosition(Flag);
  Stream.Read(FFollowTerrain, 1);
  Stream.Read(FEaseMovement, 1);
  Stream.Read(FMoveEndX, 4);
  Stream.Read(FMoveEndZ, 4);
  Stream.Read(Flag, 1); FFollowTerrain := Flag;
  Stream.Read(Flag, 1); SetMoveToTarget(Flag);
  Stream.Read(FRestrictInfo, SizeOf(FRestrictInfo));
  Stream.Read(FElasticInfo, SizeOf(FElasticInfo));
  Stream.Read(FHeightTarget, 4);
end;
{ @end $7A9710 }

{ @routine $7A9B4C TXCamera_SaveToStream }
procedure TXCamera.SaveToStream(Stream: TStream);
var Value: Single; Flag: Boolean;
begin
  Stream.Write(FName, 21);
  Value := GetTargetX; Stream.Write(Value, 4);
  Value := GetTargetY; Stream.Write(Value, 4);
  Value := GetTargetZ; Stream.Write(Value, 4);
  Stream.Write(FPosition.FCoords[0], 4);
  Stream.Write(FPosition.FCoords[1], 4);
  Stream.Write(FPosition.FCoords[2], 4);
  Stream.Write(FDirection.FCoords[0], 4);
  Stream.Write(FDirection.FCoords[1], 4);
  Stream.Write(FDirection.FCoords[2], 4);
  Stream.Write(FUp.FCoords[0], 4);
  Stream.Write(FUp.FCoords[1], 4);
  Stream.Write(FUp.FCoords[2], 4);
{$IFDEF FPC}
  if FModernFocalLengthApplied and (FModernVanillaFocalLength > 0) then
    Value := FModernVanillaFocalLength
  else
    Value := FocalLength;
  Stream.Write(Value, 4);
{$ELSE}
  Stream.Write(FocalLength, 4);
{$ENDIF}
  Stream.Write(DepthOfView, 4);
  Value := FMoveScale; Stream.Write(Value, 4);
  Value := FRotateScale; Stream.Write(Value, 4);
  Stream.Write(FRelativeMarkQuarter, 1);
  Stream.Write(FMoveToMarkObject, 1);
  Stream.Write(FTurnToMarkObject, 1);
  Stream.Write(FFollowEnabled, 1);
  Stream.Write(FTracking, 1);
  SaveStrStream(Stream, FFollowGroupName);
  SaveStrStream(Stream, FFollowObjectName);
  Stream.Write(FCameraTo, 12);
  Stream.Write(FTargetTo, 12);
  Flag := FTransitionActive; Stream.Write(Flag, 1);
  Stream.Write(FFollowTerrain, 1);
  Stream.Write(FEaseMovement, 1);
  Stream.Write(FMoveEndX, 4);
  Stream.Write(FMoveEndZ, 4);
  Flag := FFollowTerrain; Stream.Write(Flag, 1);
  Flag := FMoveToTarget; Stream.Write(Flag, 1);
  Stream.Write(FRestrictInfo, SizeOf(FRestrictInfo));
  Stream.Write(FElasticInfo, SizeOf(FElasticInfo));
  Stream.Write(FHeightTarget, 4);
end;
{ @end $7A9B4C }

{ @routine $7A9E14 TXCameraList_Create }
constructor TXCameraList.Create(SceneObject: TOSWBaseSceneObject);
begin
  inherited Create;
  FSceneObject := SceneObject;
  FMapWidth := 1;
  FMapHeight := 1;
  SceneObject.FPosition.SetPoint(0, 0, 0);
  FCamera := TXCamera(SceneObject.AddNewChild(TXCamera));
  FCamera.SetTargetObject(SceneObject);
  FCamera.FOwner := Self;
  FInfoSmoothingChange := True;
  FTransitionDuration := 3000;
  FDistToGroups := 30;
  InitDefaultValues(@FCurrentState);
  InitDefaultValues(@FPreviousState);
end;
{ @end $7A9E14 }

{ @routine $7A9ED8 TXCameraList_InitDefaultValues }
function TXCameraList.InitDefaultValues(State: PXCameraInfo): Boolean;
begin
  if Assigned(State) then
  begin
    with State^ do
    begin
      TargetX := 0;
      TargetY := 0;
      TargetZ := 0;
      PosX := 0;
      PosY := 12;
      PosZ := 6;
      DirX := 0;
      DirY := 0;
      DirZ := -1;
      UpX := 0;
      UpY := 1;
      UpZ := 0;
      FocalLength := 50;
      DepthOfView := 50;
      MoveScale := 1;
      RotateScale := 0.1;
      RelativeMarkQuarter := rqBack;
      Tracking := False;
      MoveToMarkObject := False;
      TurnToMarkObject := False;
      FollowEnabled := False;
      FollowDistance := 1;
      TrackingOffsetX := 0;
      TrackingOffsetY := 1;
      TrackingOffsetZ := 0;
      FollowObjectName := '';
      FollowGroupName := '';
    end;
    Result := True;
  end
  else Result := False;
end;
{ @end $7A9ED8 }

{ @routine $7A9F88 TXCameraList_ResetCameraList }
procedure TXCameraList.ResetCameraList;
begin
  ClearInfoList;
  FCamera.ResetCamera;
  FMapWidth := 1;
  FMapHeight := 1;
  FSceneObject.FPosition.SetPoint(0, 0, 0);
  InitDefaultValues(@FCurrentState);
  InitDefaultValues(@FPreviousState);
end;
{ @end $7A9F88 }

{ @routine $7A9FDC TXCameraList_Destroy }
destructor TXCameraList.Destroy;
begin
  ClearInfoList;
  inherited Destroy;
end;
{ @end $7A9FDC }

procedure TXCameraList.Free;
begin
  if Self <> nil then Destroy;
end;

{ @routine $7AA008 TXCameraList_ClearInfoList }
procedure TXCameraList.ClearInfoList;
var
  I: Integer;
  State: PXCameraInfo;
begin
  for I := Count - 1 downto 0 do
  begin
    State := Items[I];
    Dispose(State);
    Delete(I);
  end;
  Clear;
end;
{ @end $7AA008 }

{ @routine $7AA044 TXCameraList_GetCameraIndexByName }
function TXCameraList.GetCameraIndexByName(const Name: TCamString): Integer;
var
  I: Integer;
  State: PXCameraInfo;
begin
  Result := -1;
  for I := 0 to Count - 1 do
  begin
    State := Items[I];
    if Assigned(State) and SameText(State.Name, Name) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $7AA044 }

{ @routine $7AA0EC TXCameraList_AddCamera }
function TXCameraList.AddCamera(const Name: TCamString): Integer;
var
  State: PXCameraInfo;
begin
  Result := GetCameraIndexByName(Name);
  if Result = -1 then
  begin
    New(State);
    InitDefaultValues(State);
    State.Name := Name;
    Add(State);
    Result := Count - 1;
  end
  else Result := -1;
end;
{ @end $7AA0EC }

{ @routine $7AA13C TXCameraList_RemoveCamera }
function TXCameraList.RemoveCamera(Index: Integer): Boolean;
var
  State: PXCameraInfo;
begin
  if (Index >= 0) and (Index <= Count - 1) then
  begin
    State := Items[Index];
    Dispose(State);
    Delete(Index);
    Result := True;
  end
  else Result := False;
end;
{ @end $7AA13C }

{ @routine $7AA178 TXCameraList_RemoveCameraByName }
function TXCameraList.RemoveCamera(const Name: TCamString): Boolean; // @identity RemoveCameraByName
var
  Index: Integer;
begin
  Index := GetCameraIndexByName(Name);
  if Index > -1 then
  begin
    RemoveCamera(Index);
    Result := True;
  end
  else Result := False;
end;
{ @end $7AA178 }

function TXCameraList.WriteToCamera(const Name: TCamString; State: PXCameraInfo): Boolean;
var
  Index: Integer;
  Destination: PXCameraInfo;
begin
  Index := GetCameraIndexByName(Name);
  if Assigned(State) and (Index > -1) then
  begin
    Destination := Items[Index];
    CopyCamera(State, Destination);
    Result := True;
  end
  else Result := False;
end;

function TXCameraList.ReadFromCamera(const Name: TCamString; State: PXCameraInfo): Boolean;
var
  Index: Integer;
begin
  Index := GetCameraIndexByName(Name);
  if Assigned(State) and (Index > -1) then
  begin
    CopyCamera(Items[Index], State);
    Result := True;
  end
  else Result := False;
end;

{ @routine $7AA198 TXCameraList_GetCameraByName }
function TXCameraList.GetCamera(const Name: TCamString): PXCameraInfo; // @identity GetCameraByName
var
  Index: Integer;
begin
  Index := GetCameraIndexByName(Name);
  if Index > -1 then Result := Items[Index]
  else Result := @FCurrentState;
end;
{ @end $7AA198 }

{ @routine $7AA1B8 TXCameraList_GetCamera }
function TXCameraList.GetCamera(Index: Integer): PXCameraInfo;
begin
  if (Index >= 0) and (Index < Count) then Result := Items[Index]
  else Result := @FCurrentState;
end;
{ @end $7AA1B8 }

{ @routine $7AA1CC TXCameraList_CopyCamera }
function TXCameraList.CopyCamera(Source, Dest: PXCameraInfo): Boolean;
var
  Name: TCamString;
begin
  if Assigned(Source) and Assigned(Dest) then
  begin
    Name := Dest.Name;
    Dest^ := Source^;
    Dest.Name := Name;
    Result := True;
  end
  else Result := False;
end;
{ @end $7AA1CC }

{ @routine $7AA210 TXCameraList_SetCurrentCameraByName }
function TXCameraList.SetCurrentCamera(const Name: TCamString): Boolean; // @identity SetCurrentCameraByName
var
  Index: Integer;
begin
  Index := GetCameraIndexByName(Name);
  if Index > -1 then Result := SetCurrentCamera(Items[Index])
  else Result := False;
end;
{ @end $7AA210 }

{ @routine $7AA23C TXCameraList_SetCurrentCamera }
function TXCameraList.SetCurrentCamera(State: PXCameraInfo): Boolean;
var
  Target, Position: TVector;
  ToTarget, ToCamera: TAffineVector;
  OldFocalLength: Single;
begin
  if Assigned(State) then
  begin
    if FInfoSmoothingChange then
    begin
      Target := FCamera.TargetObject.FPosition.AsVector;
      Position := FCamera.GetAbsolutePosition;
    end;
    FPreviousState := FCurrentState;
    CopyCamera(State, @FCurrentState);
    OldFocalLength := FCamera.FocalLength;
    FCamera.SetPropertiesFromInfo(State);
    if FInfoSmoothingChange then
    begin
      FCamera.SetFocalLength(OldFocalLength);
      FCamera.TargetObject.FPosition.SetAsVector(Target);
      FCamera.SetAbsolutePosition(Position);
      FCamera.FTargetPosition := AffineVectorMake(Target);
      FCamera.FCameraPosition := AffineVectorMake(Position);
      if not FCamera.FTracking and not FCamera.FMoveToMarkObject and not FCamera.FTurnToMarkObject then
      begin
        SetVector(ToTarget, State.TargetX, State.TargetY, State.TargetZ);
        SetVector(ToCamera, State.PosX, State.PosY, State.PosZ);
        FCamera.FTargetTo := ToTarget;
        FCamera.FCameraTo := ToCamera;
        FCamera.SetMoveToPosition(True);
        FCamera.FEndFocalLength := State.FocalLength;
      end;
    end
    else if FCamera.FTransitionActive then
    begin
      SetVector(ToTarget, State.TargetX, State.TargetY, State.TargetZ);
      SetVector(ToCamera, State.PosX, State.PosY, State.PosZ);
      FCamera.FTargetTo := ToTarget;
      FCamera.FCameraTo := ToCamera;
      FCamera.SetMoveToPosition(False);
    end;
    Result := True;
  end
  else Result := False;
end;
{ @end $7AA23C }

function TXCameraList.GetCurrentCamera: PXCameraInfo;
begin
  Result := @FCurrentState;
end;

function TXCameraList.ResetToLastView: Boolean;
begin
  if Assigned(@FPreviousState) then
  begin
    SetCurrentCamera(@FPreviousState);
    FCamera.SetPropertiesFromInfo(@FCurrentState);
    Result := True;
  end
  else Result := False;
end;

{ @routine $7AA644 TXCameraList_SaveToStream }
procedure TXCameraList.SaveToStream(Stream: TStream);
  // @nested $7AA490 SaveInfo
  procedure SaveInfo(State: PXCameraInfo); // @addr $7AA490
  begin
    with State^ do
    begin
      Stream.Write(Name, SizeOf(Name));
      Stream.Write(TargetX, SizeOf(TargetX));
      Stream.Write(TargetY, SizeOf(TargetY));
      Stream.Write(TargetZ, SizeOf(TargetZ));
      Stream.Write(PosX, SizeOf(PosX));
      Stream.Write(PosY, SizeOf(PosY));
      Stream.Write(PosZ, SizeOf(PosZ));
      Stream.Write(DirX, SizeOf(DirX));
      Stream.Write(DirY, SizeOf(DirY));
      Stream.Write(DirZ, SizeOf(DirZ));
      Stream.Write(UpX, SizeOf(UpX));
      Stream.Write(UpY, SizeOf(UpY));
      Stream.Write(UpZ, SizeOf(UpZ));
      Stream.Write(FocalLength, SizeOf(FocalLength));
      Stream.Write(DepthOfView, SizeOf(DepthOfView));
      Stream.Write(MoveScale, SizeOf(MoveScale));
      Stream.Write(RotateScale, SizeOf(RotateScale));
      Stream.Write(RelativeMarkQuarter, SizeOf(RelativeMarkQuarter));
      Stream.Write(MoveToMarkObject, SizeOf(MoveToMarkObject));
      Stream.Write(TurnToMarkObject, SizeOf(TurnToMarkObject));
      Stream.Write(Tracking, SizeOf(Tracking));
      Stream.Write(FollowDistance, SizeOf(FollowDistance));
      Stream.Write(TrackingOffsetX, SizeOf(TrackingOffsetX));
      Stream.Write(TrackingOffsetY, SizeOf(TrackingOffsetY));
      Stream.Write(TrackingOffsetZ, SizeOf(TrackingOffsetZ));
      SaveStrStream(Stream, FollowObjectName);
      SaveStrStream(Stream, FollowGroupName);
      Stream.Write(FollowEnabled, SizeOf(FollowEnabled));
    end;
  end;

var
  I: Integer;
  State: PXCameraInfo;
begin
  Stream.Write(Count, SizeOf(Count));
  for I := 0 to Count - 1 do
  begin
    State := Items[I];
    SaveInfo(State);
  end;
  Stream.Write(FInfoSmoothingChange, SizeOf(FInfoSmoothingChange));
  Stream.Write(FTransitionDuration, SizeOf(FTransitionDuration));
end;
{ @end $7AA644 }

{ @routine $7AA8AC TXCameraList_LoadFromStream }
procedure TXCameraList.LoadFromStream(Stream: TStream; Replace: Boolean);
  // @nested $7AA6AC LoadInfo
  procedure LoadInfo(State: PXCameraInfo); // @addr $7AA6AC
  begin
    with State^ do
    begin
      Stream.Read(Name, SizeOf(Name));
      Stream.Read(TargetX, SizeOf(TargetX));
      Stream.Read(TargetY, SizeOf(TargetY));
      Stream.Read(TargetZ, SizeOf(TargetZ));
      Stream.Read(PosX, SizeOf(PosX));
      Stream.Read(PosY, SizeOf(PosY));
      Stream.Read(PosZ, SizeOf(PosZ));
      Stream.Read(DirX, SizeOf(DirX));
      Stream.Read(DirY, SizeOf(DirY));
      Stream.Read(DirZ, SizeOf(DirZ));
      Stream.Read(UpX, SizeOf(UpX));
      Stream.Read(UpY, SizeOf(UpY));
      Stream.Read(UpZ, SizeOf(UpZ));
      Stream.Read(FocalLength, SizeOf(FocalLength));
      Stream.Read(DepthOfView, SizeOf(DepthOfView));
      Stream.Read(MoveScale, SizeOf(MoveScale));
      Stream.Read(RotateScale, SizeOf(RotateScale));
      Stream.Read(RelativeMarkQuarter, SizeOf(RelativeMarkQuarter));
      Stream.Read(MoveToMarkObject, SizeOf(MoveToMarkObject));
      Stream.Read(TurnToMarkObject, SizeOf(TurnToMarkObject));
      Stream.Read(Tracking, SizeOf(Tracking));
      Stream.Read(FollowDistance, SizeOf(FollowDistance));
      Stream.Read(TrackingOffsetX, SizeOf(TrackingOffsetX));
      Stream.Read(TrackingOffsetY, SizeOf(TrackingOffsetY));
      Stream.Read(TrackingOffsetZ, SizeOf(TrackingOffsetZ));
      FollowObjectName := LoadStrStream(Stream);
      FollowGroupName := LoadStrStream(Stream);
      Stream.Read(FollowEnabled, SizeOf(FollowEnabled));
    end;
  end;

var
  I, N: Integer;
  State: PXCameraInfo;
  Smooth: Boolean;
begin
  Stream.Read(N, SizeOf(N));
  if Replace then ClearInfoList;
  for I := 0 to N - 1 do
  begin
    New(State);
    InitDefaultValues(State);
    LoadInfo(State);
    Add(State);
  end;
  Stream.Read(FInfoSmoothingChange, SizeOf(FInfoSmoothingChange));
  Stream.Read(FTransitionDuration, SizeOf(FTransitionDuration));
  if N > 0 then
  begin
    Smooth := FInfoSmoothingChange;
    FInfoSmoothingChange := False;
    SetCurrentCamera(Items[0]);
    FInfoSmoothingChange := Smooth;
  end
  else
  begin
    InitDefaultValues(@FCurrentState);
    SetCurrentCamera(@FCurrentState);
  end;
end;
{ @end $7AA8AC }

{ @routine $7AA988 TXCameraList_SaveToTextFile }
procedure TXCameraList.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    try
      ToParserStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToFile(FileName);
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $7AA988 }

{ @routine $7AA9D0 TXCameraList_LoadFromTextFile }
procedure TXCameraList.LoadFromTextFile(const FileName: AnsiString; Replace: Boolean);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromFile(FileName);
      if Assigned(Parser.GetSection(0)) then FromParserStruct(Parser.GetSection(0), Replace);
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $7AA9D0 }

{ @routine $7AAF10 TXCameraList_FromParserStruct }
procedure TXCameraList.FromParserStruct(Node: TOSWParserStruct; Replace: Boolean);
var
  ItemNode: TOSWParserStruct;

  // @nested $7AAA2C LoadInfo
  procedure LoadInfo(State: PXCameraInfo); // @addr $7AAA2C
  begin
    with State^ do
    begin
      Name := ItemNode.ReadAsString('Name', '');
      TargetX := ItemNode.ReadAsSingle('TargetX', 0);
      TargetY := ItemNode.ReadAsSingle('TargetY', 0);
      TargetZ := ItemNode.ReadAsSingle('TargetZ', 0);
      PosX := ItemNode.ReadAsSingle('PosX', 0);
      PosY := ItemNode.ReadAsSingle('PosY', 0);
      PosZ := ItemNode.ReadAsSingle('PosZ', 0);
      DirX := ItemNode.ReadAsSingle('DirX', 0);
      DirY := ItemNode.ReadAsSingle('DirY', 0);
      DirZ := ItemNode.ReadAsSingle('DirZ', 0);
      UpX := ItemNode.ReadAsSingle('UpX', 0);
      UpY := ItemNode.ReadAsSingle('UpY', 0);
      UpZ := ItemNode.ReadAsSingle('UpZ', 0);
      FocalLength := ItemNode.ReadAsSingle('FocalLength', 0);
      DepthOfView := ItemNode.ReadAsSingle('DepthOfView', 0);
      MoveScale := ItemNode.ReadAsSingle('MoveSpeedToMark', 0);
      RotateScale := ItemNode.ReadAsSingle('TurnSpeedToMark', 0);
      RelativeMarkQuarter := StringToRelativeQuarter(ItemNode.ReadAsString('RelativeMarkQuarter', ''));
      MoveToMarkObject := ItemNode.ReadAsBoolean('MoveToMarkObject', False);
      TurnToMarkObject := ItemNode.ReadAsBoolean('TurnToMarkObject', False);
      Tracking := ItemNode.ReadAsBoolean('Tracking', False);
      FollowDistance := ItemNode.ReadAsSingle('TrackingDistance', 0);
      TrackingOffsetX := ItemNode.ReadAsSingle('TrackingOffsetX', 0);
      TrackingOffsetY := ItemNode.ReadAsSingle('TrackingOffsetY', 0);
      TrackingOffsetZ := ItemNode.ReadAsSingle('TrackingOffsetZ', 0);
      FollowObjectName := ItemNode.ReadAsString('MarkCustomName', '');
      FollowGroupName := ItemNode.ReadAsString('MarkPlayerName', '');
      FollowEnabled := ItemNode.ReadAsBoolean('AutoRayCast', False);
    end;
  end;

var
  I: Integer;
  Group: TOSWParserStruct;
  State: PXCameraInfo;
  Smooth: Boolean;
begin
  if Assigned(Node) then
  begin
    if Replace then ClearInfoList;
    Group := Node.GetChild('Cameras');
    if Assigned(Group) then
      for I := 0 to Group.GetCount - 1 do
      begin
        ItemNode := Group.GetChildByIndex(I);
        New(State);
        InitDefaultValues(State);
        LoadInfo(State);
        Add(State);
      end;
    FInfoSmoothingChange := Node.ReadAsBoolean('SmoothingChange', False);
    FTransitionDuration := Node.ReadAsSingle('SmoothingTime', 0);
    if Assigned(Group) and (Group.GetCount > 0) then
    begin
      Smooth := FInfoSmoothingChange;
      FInfoSmoothingChange := False;
      SetCurrentCamera(Items[0]);
      FInfoSmoothingChange := Smooth;
    end
    else
    begin
      InitDefaultValues(@FCurrentState);
      SetCurrentCamera(@FCurrentState);
    end;
  end;
end;
{ @end $7AAF10 }

{ @routine $7AB48C TXCameraList_ToParserStruct }
procedure TXCameraList.ToParserStruct(Node: TOSWParserStruct);
var
  ItemNode: TOSWParserStruct;

  // @nested $7AB060 SaveInfo
  procedure SaveInfo(State: PXCameraInfo); // @addr $7AB060
  begin
    with State^ do
    begin
      ItemNode.WriteAsString('Name', Name);
      ItemNode.WriteAsSingle('TargetX', TargetX);
      ItemNode.WriteAsSingle('TargetY', TargetY);
      ItemNode.WriteAsSingle('TargetZ', TargetZ);
      ItemNode.WriteAsSingle('PosX', PosX);
      ItemNode.WriteAsSingle('PosY', PosY);
      ItemNode.WriteAsSingle('PosZ', PosZ);
      ItemNode.WriteAsSingle('DirX', DirX);
      ItemNode.WriteAsSingle('DirY', DirY);
      ItemNode.WriteAsSingle('DirZ', DirZ);
      ItemNode.WriteAsSingle('UpX', UpX);
      ItemNode.WriteAsSingle('UpY', UpY);
      ItemNode.WriteAsSingle('UpZ', UpZ);
      ItemNode.WriteAsSingle('FocalLength', FocalLength);
      ItemNode.WriteAsSingle('DepthOfView', DepthOfView);
      ItemNode.WriteAsSingle('MoveSpeedToMark', MoveScale);
      ItemNode.WriteAsSingle('TurnSpeedToMark', RotateScale);
      ItemNode.WriteAsString('RelativeMarkQuarter', RelativeQuarterToString(RelativeMarkQuarter));
      ItemNode.WriteAsBoolean('MoveToMarkObject', MoveToMarkObject);
      ItemNode.WriteAsBoolean('TurnToMarkObject', TurnToMarkObject);
      ItemNode.WriteAsBoolean('Tracking', Tracking);
      ItemNode.WriteAsSingle('TrackingDistance', FollowDistance);
      ItemNode.WriteAsSingle('TrackingOffsetX', TrackingOffsetX);
      ItemNode.WriteAsSingle('TrackingOffsetY', TrackingOffsetY);
      ItemNode.WriteAsSingle('TrackingOffsetZ', TrackingOffsetZ);
      ItemNode.WriteAsString('MarkCustomName', FollowObjectName);
      ItemNode.WriteAsString('MarkPlayerName', FollowGroupName);
      ItemNode.WriteAsBoolean('AutoRayCast', FollowEnabled);
    end;
  end;

var
  I: Integer;
  State: PXCameraInfo;
  Group: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Group := Node.AddChild('Cameras');
    for I := 0 to Count - 1 do
    begin
      ItemNode := Group.AddChild('*');
      State := Items[I];
      SaveInfo(State);
    end;
    Node.WriteAsBoolean('SmoothingChange', FInfoSmoothingChange);
    Node.WriteAsSingle('SmoothingTime', FTransitionDuration);
  end;
end;
{ @end $7AB48C }

function TXCamera.GetElasticMoveMode: Boolean;
begin
  Result := FAllowElasticMode and (emMovement in FElasticModes);
end;

{ @routine $7AB558 TXCamera_CoordinateChanged }
procedure TXCamera.CoordinateChanged(Sender: TOSWCoordinates);
begin
  inherited CoordinateChanged(Sender);
  CalculateDirectionVectors;
end;
{ @end $7AB558 }

{ @routine $7AB56C TXCamera_SetElasticCameraDist }
procedure TXCamera.SetElasticCameraDist(Value: Single);
var Ratio, Height, Distance: Single;
begin
  if Value < FRestrictInfo.MinSphereLength then Value := FRestrictInfo.MinSphereLength
  else if Value > FRestrictInfo.SphereLength then Value := FRestrictInfo.SphereLength;
  if FFreeRotation then
  begin
    if FElasticTargetObject = nil then Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2])
    else Height := FElasticTargetObject.FPosition.FCoords[1];
    if FRestrictInfo.SphereLength - FRestrictInfo.MinSphereLength > 0.000001 then
      Ratio := (Value - FRestrictInfo.MinSphereLength) / (FRestrictInfo.SphereLength - FRestrictInfo.MinSphereLength)
    else
      Ratio := 0;
    Distance := OSWGeometry.Lerp(FRestrictInfo.MinSphereLength + Height, FSmoothedMaxTargetHeight, Ratio);
    FDesiredTargetHeight := Distance;
  end;
  FElasticDistance := Value;
  FElasticModes := FElasticModes + [emDistance];
end;
{ @end $7AB56C }

{ @routine $7AB648 TXCamera_SetRestrictInfo }
procedure TXCamera.SetRestrictInfo(const Bounds: TXCameraRestrictInfo);
begin
  FRestrictInfo := Bounds;
{$IFDEF FPC}
  ApplyModernRestrictCeiling;
{$ENDIF}
  if FElasticDistance < FRestrictInfo.MinSphereLength then FElasticDistance := FRestrictInfo.MinSphereLength
  else if FElasticDistance > FRestrictInfo.SphereLength then FElasticDistance := FRestrictInfo.SphereLength;
  if FHeightTarget < FRestrictInfo.MinTargetHeight then FHeightTarget := FRestrictInfo.MinTargetHeight;
end;
{ @end $7AB648 }

{ @routine $7AB6BC TXCamera_ResetElasticMode }
procedure TXCamera.ResetElasticMode;
begin
  FPositionDirty := False;
  FMovingTargetOffset := 0;
  FMovingCameraOffset := 0;
  FElasticDistance := VectorLength(FPosition.FCoords[0], FPosition.FCoords[2]);
end;
{ @end $7AB6BC }

{ @routine $7AB6F0 TXCamera_ResetFreeRotationMode }
procedure TXCamera.ResetFreeRotationMode;
begin
  if FFreeRotation then FPositionDirty := False;
end;
{ @end $7AB6F0 }

procedure TXCamera.SetHeightTarget(Value: Single);
begin
  if FHeightTarget <> Value then
  begin
    FHeightTarget := Value;
    if FHeightTarget < FRestrictInfo.MinTargetHeight then
      FHeightTarget := FRestrictInfo.MinTargetHeight;
  end;
end;

{ @routine $7AB704 TXCamera_LoadFromStruct }
procedure TXCamera.LoadFromStruct(Node: TOSWParserStruct);
var
  Group: TOSWParserStruct;
begin
  if not Assigned(Node) then Exit;
  Group := Node.GetChild('RestrictInfo');
  if Assigned(Group) then
  begin
    FHeightTarget := Group.ReadAsSingle('HeightTarget', 0.1);
    FRestrictInfo.MinTargetHeight := Group.ReadAsSingle('HeightTargetMin', 0.1);
    FRestrictInfo.SphereHeight := Group.ReadAsSingle('SphereHeight', 10);
    FRestrictInfo.MinSphereHeight := Group.ReadAsSingle('SphereHeightMin', 0.5);
    FRestrictInfo.SphereLength := Group.ReadAsSingle('SphereLength', 10);
    FRestrictInfo.MinSphereLength := Group.ReadAsSingle('SphereLengthMin', 1);
  end;
  Group := Node.GetChild('ElasticInfo');
  if Assigned(Group) then
  begin
    FElasticInfo.MoveVelocity := Group.ReadAsSingle('MoveVelocity', 1);
    FElasticInfo.HeightVelocityFactor := Group.ReadAsSingle('HeightVelocityFactor', 0);
    FElasticInfo.RotationVelocity := Group.ReadAsSingle('RotationVelocity', 0.2);
    FElasticInfo.TargetOffset := Group.ReadAsSingle('TargetOffset', -0.2);
    FElasticInfo.CameraOffset := Group.ReadAsSingle('CameraOffset', 2);
    FElasticInfo.IntervalTime := Group.ReadAsInteger('IntervalTime', 500);
    FElasticInfo.StepTimeMove := Group.ReadAsSingle('StepTimeMove', 0.05);
    FElasticInfo.StepTimeMoveDirection := Group.ReadAsSingle('StepTimeMoveDirection', 0.05);
    FElasticInfo.StepTimeMoveAccel := Group.ReadAsSingle('StepTimeMoveAccel', 0.05);
    FElasticInfo.StepTimeMoveDecel := Group.ReadAsSingle('StepTimeMoveDecel', 0.05);
    FElasticInfo.StepTimeRotation := Group.ReadAsSingle('StepTimeRotation', 0.05);
    FElasticInfo.StepTimeTargetRaycast := Group.ReadAsSingle('StepTimeTargetRaycast', 0.05);
    FElasticInfo.StepTimeCameraRaycast := Group.ReadAsSingle('StepTimeCameraRaycast', 0.05);
    FElasticInfo.StepTimeCameraDistance := Group.ReadAsSingle('StepTimeCameraDistance', 0.05);
  end;
  Group := Node.GetChild('FreeRotationInfo');
  if Assigned(Group) then
  begin
    with FFreeRotationInfo do
    begin
      MinHeightMinAngle := Group.ReadAsSingle('MinHeightMinAngle', -20);
      MinHeightMaxAngle := Group.ReadAsSingle('MinHeightMaxAngle', 80);
      MaxHeightMinAngle := Group.ReadAsSingle('MaxHeightMinAngle', -60);
      MaxHeightMaxAngle := Group.ReadAsSingle('MaxHeightMaxAngle', 40);
      AngleLerpPower := Group.ReadAsSingle('AngleLerpPower', 0.3);
      MinDistToTargetObject := Group.ReadAsSingle('MinDistToTargetObject', 4);
      MaxDistToTargetObject := Group.ReadAsSingle('MaxDistToTargetObject', 10);
      MaxHeightLerpFactor := Group.ReadAsSingle('MaxHeightLerpFactor', 0.1);
    end;
  end;
  FBounded := Node.ReadAsBoolean('Bounded', False);
  FDistToGroups := Node.ReadAsSingle('DistToGroups', 10);
  FMinFocalLength := Node.ReadAsSingle('MinFocalLength', 30);
  FMaxFocalLength := Node.ReadAsSingle('MaxFocalLength', 50);
  FFocalLengthPower := Node.ReadAsSingle('FocalLengthPower', 0.5);
  SetFreeRotationMode(Node.ReadAsBoolean('FreeRotationMode', False));
  SetElasticTargetRaycastMode(Node.ReadAsBoolean('ElasticTargetRaycastMode', True));
  SetElasticCameraRaycastMode(Node.ReadAsBoolean('ElasticCameraRaycastMode', True));
  FPowerDOF := Node.ReadAsSingle('PowerDOF', 0.5);
  FMinLengthDOF := Node.ReadAsSingle('MinLengthDOF', 128);
  FMaxLengthDOF := Node.ReadAsSingle('MaxLengthDOF', 128);
  FMinNearDOF := Node.ReadAsSingle('MinNearDOF', 256);
  FMaxNearDOF := Node.ReadAsSingle('MaxNearDOF', 256);
  FMinFarDOF := Node.ReadAsSingle('MinFarDOF', 256);
  FMaxFarDOF := Node.ReadAsSingle('MaxFarDOF', 256);
  FDynamicFogDepth := Node.ReadAsBoolean('DynFogDepth', False);
  FDynFogStart := Node.ReadAsSingle('DynFogStart', 1);
  FDynFogEnd := Node.ReadAsSingle('DynFogEnd', 1);
  FDynFogDensity := Node.ReadAsSingle('DynFogDensity', 1);
  FDynFogPower := Node.ReadAsSingle('DynFogPower', 0.5);
  FDynFogOffset := Node.ReadAsSingle('DynFogOffset', 0);
  SetFocalLength(ClampValue(FocalLength, FMinFocalLength, FMaxFocalLength));
{$IFDEF FPC}
  FModernVanillaFocalLength := FocalLength;
  FModernFocalLengthApplied := False;
  ApplyModernRestrictCeiling;
{$ENDIF}
end;
{ @end $7AB704 }

procedure TXCamera.SaveToStruct(Node: TOSWParserStruct);
var
  Group: TOSWParserStruct;
begin
  if not Assigned(Node) then Exit;
  Group := Node.AddChild('RestrictInfo');
  if Assigned(Group) then
  begin
    Group.WriteAsSingle('HeightTarget', FHeightTarget);
    Group.WriteAsSingle('HeightTargetMin', FRestrictInfo.MinTargetHeight);
    Group.WriteAsSingle('SphereHeight', FRestrictInfo.SphereHeight);
    Group.WriteAsSingle('SphereHeightMin', FRestrictInfo.MinSphereHeight);
    Group.WriteAsSingle('SphereLength', FRestrictInfo.SphereLength);
    Group.WriteAsSingle('SphereLengthMin', FRestrictInfo.MinSphereLength);
  end;
  Group := Node.AddChild('ElasticInfo');
  if Assigned(Group) then
  begin
    Group.WriteAsSingle('MoveVelocity', FElasticInfo.MoveVelocity);
    Group.WriteAsSingle('HeightVelocityFactor', FElasticInfo.HeightVelocityFactor);
    Group.WriteAsSingle('RotationVelocity', FElasticInfo.RotationVelocity);
    Group.WriteAsSingle('TargetOffset', FElasticInfo.TargetOffset);
    Group.WriteAsSingle('CameraOffset', FElasticInfo.CameraOffset);
    Group.WriteAsInteger('IntervalTime', FElasticInfo.IntervalTime);
    Group.WriteAsSingle('StepTimeMove', FElasticInfo.StepTimeMove);
    Group.WriteAsSingle('StepTimeMoveDirection', FElasticInfo.StepTimeMoveDirection);
    Group.WriteAsSingle('StepTimeMoveAccel', FElasticInfo.StepTimeMoveAccel);
    Group.WriteAsSingle('StepTimeMoveDecel', FElasticInfo.StepTimeMoveDecel);
    Group.WriteAsSingle('StepTimeRotation', FElasticInfo.StepTimeRotation);
    Group.WriteAsSingle('StepTimeTargetRaycast', FElasticInfo.StepTimeTargetRaycast);
    Group.WriteAsSingle('StepTimeCameraRaycast', FElasticInfo.StepTimeCameraRaycast);
    Group.WriteAsSingle('StepTimeCameraDistance', FElasticInfo.StepTimeCameraDistance);
  end;
  if FFreeRotation then
  begin
    Node.WriteAsBoolean('FreeRotationMode', FFreeRotation);
    Group := Node.AddChild('FreeRotationInfo');
    if Assigned(Group) then
    begin
      Group.WriteAsSingle('MinHeightMinAngle', FFreeRotationInfo.MinHeightMinAngle);
      Group.WriteAsSingle('MinHeightMaxAngle', FFreeRotationInfo.MinHeightMaxAngle);
      Group.WriteAsSingle('MaxHeightMinAngle', FFreeRotationInfo.MaxHeightMinAngle);
      Group.WriteAsSingle('MaxHeightMaxAngle', FFreeRotationInfo.MaxHeightMaxAngle);
      Group.WriteAsSingle('AngleLerpPower', FFreeRotationInfo.AngleLerpPower);
      Group.WriteAsSingle('MinDistToTargetObject', FFreeRotationInfo.MinDistToTargetObject);
      Group.WriteAsSingle('MaxDistToTargetObject', FFreeRotationInfo.MaxDistToTargetObject);
      Group.WriteAsSingle('MaxHeightLerpFactor', FFreeRotationInfo.MaxHeightLerpFactor);
    end;
  end;
  Node.WriteAsBoolean('Bounded', FBounded);
  Node.WriteAsSingle('DistToGroups', FDistToGroups);
  Node.WriteAsSingle('MinFocalLength', FMinFocalLength);
  Node.WriteAsSingle('MaxFocalLength', FMaxFocalLength);
  Node.WriteAsSingle('FocalLengthPower', FFocalLengthPower);
  Node.WriteAsBoolean('ElasticTargetRaycastMode', GetElasticTargetRaycastMode);
  Node.WriteAsBoolean('ElasticCameraRaycastMode', GetElasticCameraRaycastMode);
  Node.WriteAsSingle('PowerDOF', FPowerDOF);
  Node.WriteAsSingle('MinLengthDOF', FMinLengthDOF);
  Node.WriteAsSingle('MaxLengthDOF', FMaxLengthDOF);
  Node.WriteAsSingle('MinNearDOF', FMinNearDOF);
  Node.WriteAsSingle('MaxNearDOF', FMaxNearDOF);
  Node.WriteAsSingle('MinFarDOF', FMinFarDOF);
  Node.WriteAsSingle('MaxFarDOF', FMaxFarDOF);
  Node.WriteAsBoolean('DynFogDepth', FDynamicFogDepth);
  Node.WriteAsSingle('DynFogStart', FDynFogStart);
  Node.WriteAsSingle('DynFogEnd', FDynFogEnd);
  Node.WriteAsSingle('DynFogDensity', FDynFogDensity);
  Node.WriteAsSingle('DynFogPower', FDynFogPower);
  Node.WriteAsSingle('DynFogOffset', FDynFogOffset);
end;

{ @routine $7AC124 TXCamera_SetAllowElasticMode }
procedure TXCamera.SetAllowElasticMode(Value: Boolean);
begin
  if Value <> FAllowElasticMode then
  begin
    FFollowPosition := FPosition.GetAsAffineVector;
    FAllowElasticMode := Value;
    if FAllowElasticMode then
    begin
      ResetElasticMode;
      FElasticModes := FElasticModes - [emTargetObjRotate];
      SetFreeRotationMode(FFreeRotation);
    end;
  end;
end;
{ @end $7AC124 }

{ @routine $7AC19C TXCamera_GetElasticCameraHeight }
function TXCamera.GetElasticCameraHeight(X, Z: Single): Single;
begin
  if FRestrictInfo.SphereLength > 0.000001 then
    Result := (Sin(VectorLength(X, Z) * (Pi / 2) / FRestrictInfo.SphereLength - Pi / 2) + 1) * FRestrictInfo.SphereHeight
  else
    Result := FRestrictInfo.SphereHeight;
end;
{ @end $7AC19C }

procedure TXCamera.CalculateNearestGroupIndex;
var
  Player: TXPlayer;
  I: Integer;
  Distance: Single;
begin
  Player := TXProject(FOwner.FProject).FPlayers.GetGameManagerPlayer('');
  if Assigned(Player) then
  begin
    Distance := 3.4E38;
    FNearestGroupIndex := -1;
    for I := 0 to Player.FGroups.Count - 1 do
      if VectorDistance2D(VectorAdd(FTargetPosition, FCameraPosition),
        TXGroups(Player.FGroups).GetItems(I).Position) < Distance then
      begin
        Distance := VectorDistance2D(VectorAdd(FTargetPosition, FCameraPosition),
          TXGroups(Player.FGroups).GetItems(I).Position);
        FNearestGroupIndex := I;
      end;
  end;
end;

function TXCamera.GetTracePosition(GroupIndex: Integer; X, Z: Single): TAffineVector;
var
  Player: TXPlayer;
  Camera, Direction, Center, Projection: TAffineVector;
  Distance: Single;
begin
  Player := TXProject(FOwner.FProject).FPlayers.GetGameManagerPlayer('');
  if Player = nil then Exit;
  Center := TXGroups(Player.FGroups).GetItems(GroupIndex).Position;
  Camera := VectorAdd(FPosition.AsAffineVector, TargetObject.FPosition.AsAffineVector);
  Direction := VectorSubtract(Camera, AffineVectorMake(X, 0, Z));
  if VectorLength(Direction) > 0.01 then NormalizeVector(Direction)
  else Direction := XVector;
  Projection := ProjectPointOnLine(Center, Camera, Direction);
  if VectorDistance2D(AffineVectorMake(X, 0, Z), Center) - FOwner.DistToGroups > -0.01 then
  begin
    Distance := VectorDistance2D(Projection, AffineVectorMake(X, 0, Z));
    Result := VectorAdd(Projection, VectorScale(Direction, Distance));
    if FOwner.DistToGroups - VectorDistance2D(Result, Center) < 0.01 then
      Result := AffineVectorMake(X, 0, Z);
  end
  else
  begin
    Distance := Sqrt(Sqr(FOwner.DistToGroups) - Sqr(PointLineDistance(Center, Camera, Direction)));
    Result := VectorAdd(Projection, VectorScale(Direction, Distance));
  end;
end;

procedure TXCamera.CorrectAimPosition;
var
  Player: TXPlayer;
  I, Nearest: Integer;
  Radius, Distance, PreviousHeight: Single;
  CurrentCamera, Direction, Target: TAffineVector;
begin
  Player := TXProject(FOwner.FProject).FPlayers.GetGameManagerPlayer('');
  if Player = nil then Exit;
  if FNearestGroupIndex = -1 then CalculateNearestGroupIndex;
  Radius := FOwner.DistToGroups;
  PreviousHeight := FTargetPosition[1];
  CurrentCamera := VectorAdd(TargetObject.FPosition.AsAffineVector, FPosition.AsAffineVector);
  Distance := 3.4E38;
  Nearest := -1;
  for I := 0 to Player.FGroups.Count - 1 do
    if TXGroups(Player.FGroups).GetItems(I).CountGameObjects > 0 then
      if VectorDistance2D(VectorAdd(FTargetPosition, FCameraPosition),
        TXGroups(Player.FGroups).GetItems(I).Position) < Distance then
      begin
        Distance := VectorDistance2D(VectorAdd(FTargetPosition, FCameraPosition),
          TXGroups(Player.FGroups).GetItems(I).Position);
        Nearest := I;
      end;
  if (Nearest = -1) or (Distance - Radius < 0.001) then Exit;
  Direction := VectorSubtract(VectorAdd(FTargetPosition, FCameraPosition),
    TXGroups(Player.FGroups).GetItems(Nearest).Position);
  Direction[1] := 0;
  if VectorLength(Direction) < 0.01 then Exit;
  NormalizeVector(Direction);
  Target := VectorAdd(TXGroups(Player.FGroups).GetItems(Nearest).Position, VectorScale(Direction, Radius));
  Target[1] := 0;
  FTargetPosition := VectorSubtract(Target, FCameraPosition);
  FTargetPosition[1] := PreviousHeight;
  if FNearestGroupIndex <> Nearest then
  begin
    FNearestGroupIndex := Nearest;
    Target := FTargetPosition;
    Target[1] := TargetObject.FPosition.AsAffineVector[1];
    TargetObject.FPosition.AsAffineVector := Target;
  end;
end;

procedure TXCamera.CorrectAimPosition(var X, Z: Single; var Aim: TAffineVector);
var
  Player: TXPlayer;
  I, Nearest: Integer;
  Desired, Direction, Target, Traced, CurrentCamera: TAffineVector;
  Radius, Distance, Height: Single;
begin
  Player := TXProject(FOwner.FProject).FPlayers.GetGameManagerPlayer('');
  if Player = nil then Exit;
  if FNearestGroupIndex = -1 then CalculateNearestGroupIndex;
  Radius := FOwner.DistToGroups;
  Distance := 3.4E38;
  Nearest := -1;
  Desired := VectorAdd(AffineVectorMake(Aim[0], 0, Aim[2]), FCameraPosition);
  CurrentCamera := VectorAdd(TargetObject.FPosition.AsAffineVector, FPosition.AsAffineVector);
  for I := 0 to Player.FGroups.Count - 1 do
    if TXGroups(Player.FGroups).GetItems(I).CountGameObjects > 0 then
      if VectorDistance2D(Desired, TXGroups(Player.FGroups).GetItems(I).Position) < Distance then
      begin
        Distance := VectorDistance2D(Desired, TXGroups(Player.FGroups).GetItems(I).Position);
        Nearest := I;
      end;
  if FNearestGroupIndex = -1 then FNearestGroupIndex := Nearest;
  if Nearest = -1 then Exit;
  Distance := VectorDistance2D(Desired, TXGroups(Player.FGroups).GetItems(Nearest).Position);
  if Distance - Radius > 0.01 then
  begin
    Direction := VectorSubtract(Desired, TXGroups(Player.FGroups).GetItems(Nearest).Position);
    Direction[1] := 0;
    if VectorLength(Direction) < 0.01 then Exit;
    NormalizeVector(Direction);
    Desired := VectorAdd(TXGroups(Player.FGroups).GetItems(Nearest).Position, VectorScale(Direction, Radius));
    Aim[0] := VectorSubtract(Desired, FCameraPosition)[0];
    Aim[2] := VectorSubtract(Desired, FCameraPosition)[2];
    Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
    Aim[1] := Height + FHeightTarget;
  end;
  if FNearestGroupIndex <> Nearest then
  begin
    Distance := VectorDistance2D(CurrentCamera, TXGroups(Player.FGroups).GetItems(Nearest).Position);
    FNearestGroupIndex := Nearest;
    if Distance - Radius > 0.01 then
    begin
      Traced := GetTracePosition(Nearest, Desired[0], Desired[2]);
      Desired := Traced;
      Target := VectorSubtract(Desired, FCameraPosition);
      X := Target[0];
      Z := Target[2];
      TargetObject.FPosition.AsAffineVector := AffineVectorMake(Target[0], TargetObject.FPosition.AsAffineVector[1], Target[2]);
      Height := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
      FTargetPosition[1] := Height + FHeightTarget;
    end;
  end;
  Distance := 3.4E38;
  Desired := VectorAdd(AffineVectorMake(Aim[0], 0, Aim[2]), FCameraPosition);
  for I := 0 to Player.FGroups.Count - 1 do
    if TXGroups(Player.FGroups).GetItems(I).CountGameObjects > 0 then
      if VectorDistance2D(Desired, TXGroups(Player.FGroups).GetItems(I).Position) < Distance then
        Distance := VectorDistance2D(Desired, TXGroups(Player.FGroups).GetItems(I).Position);
end;

{ @routine $7AC1F4 TXCamera_SetFreeRotationMode }
procedure TXCamera.SetFreeRotationMode(Value: Boolean);
var Ratio, Height: Single; Target, Camera: TAffineVector;
begin
  FFreeRotation := Value;
  if FAllowElasticMode and FFreeRotation then
  begin
    Target := TargetObject.FPosition.GetAsAffineVector;
    Camera := FPosition.GetAsAffineVector;
    NormalizeFreeRotationPosition(Target, Camera);
    TargetObject.FPosition.SetAsAffineVector(Target);
    FPosition.SetAsAffineVector(Camera);
    Height := TerrainRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
      FTargetPosition[2] + FCameraPosition[2]);
    FMaxTargetHeight := Height + FRestrictInfo.SphereLength;
    FSmoothedMaxTargetHeight := FMaxTargetHeight;
    FZoomRatio := GetHeightFactorByPosition(TargetObject.FPosition.GetAsAffineVector);
    Ratio := OSWGeometry.Power(FZoomRatio, FFreeRotationInfo.AngleLerpPower);
    FPitchMinimum := OSWGeometry.Lerp(FFreeRotationInfo.MinHeightMinAngle, FFreeRotationInfo.MaxHeightMinAngle, Ratio);
    FPitchMaximum := OSWGeometry.Lerp(FFreeRotationInfo.MinHeightMaxAngle, FFreeRotationInfo.MaxHeightMaxAngle, Ratio);
    FElasticDistance := FTargetPosition[1] - Height;
    FPitchAngle := GetAngleByDir;
    FCameraPosition := FPosition.GetAsAffineVector;
    RestrictPitchAngle;
    FPosition.SetAsAffineVector(FCameraPosition);
    FElasticModes := FElasticModes - [emDistance];
  end;
end;
{ @end $7AC1F4 }

{ @routine $7AC3A4 TXCamera_GetAngleByDir }
function TXCamera.GetAngleByDir: Single;
var
  Direction, Horizontal: TAffineVector;
  Sine, Cosine, Angle: Single;
begin
  Direction := VectorNegate(FPosition.GetAsAffineVector);
  Horizontal := Direction;
  Horizontal[1] := 0;
  NormalizeVector(Direction);
  NormalizeVector(Horizontal);
  Sine := VectorLength(VectorCrossProduct(Direction, Horizontal)) * Sign(Direction[1]);
  Cosine := VectorDotProduct(Direction, Horizontal);
  Angle := RadToDeg(AngleBySinCos(Sine, Cosine));
  Result := Angle;
end;
{ @end $7AC3A4 }

{ @routine $7AC46C TXCamera_RestrictPitchAngle }
procedure TXCamera.RestrictPitchAngle;
var
  Angle: Single;
begin
  if FPitchAngle > FPitchMaximum then
  begin
    Angle := OSWGeometry.DegToRad(FPitchAngle - FPitchMaximum);
    RotateVector(FCameraPosition, FHorizontalLeft, -Angle);
    FPitchAngle := FPitchMaximum;
  end
  else if FPitchAngle < FPitchMinimum then
  begin
    Angle := OSWGeometry.DegToRad(FPitchMinimum - FPitchAngle);
    RotateVector(FCameraPosition, FHorizontalLeft, Angle);
    FPitchAngle := FPitchMinimum;
  end;
end;
{ @end $7AC46C }

{ @routine $7AC51C TXCamera_GetHeightFactorByPosition }
function TXCamera.GetHeightFactorByPosition(const Point: TAffineVector): Single;
var AboveTerrain, Height, Span: Single;
begin
  if Point[1] > FSmoothedMaxTargetHeight then Result := 1
  else
  begin
    Height := TerrainRayCastByPosition(Point[0], Point[2]);
    AboveTerrain := Point[1] - Height;
    Span := FSmoothedMaxTargetHeight - FRestrictInfo.MinSphereLength - Height;
    if Span > 0.000001 then
      Result := (AboveTerrain - FRestrictInfo.MinSphereLength) / Span
    else
      Result := 0;
    Result := ClampValue(Result, 0, 1);
  end;
end;
{ @end $7AC51C }

{ @routine $7AC598 TXCamera_MoveFreeRotationAroundTarget }
procedure TXCamera.MoveFreeRotationAroundTarget(Pitch, Turn: Single);
var
  Anchor, Horizontal: TAffineVector;
begin
  if FElasticTargetObject <> nil then
  begin
    Horizontal := FPosition.AsAffineVector;
    Horizontal[1] := 0;
    NormalizeVector(Horizontal);
    ScaleVector(Horizontal, -FTargetObjectDistance);
    Anchor := VectorAdd(TargetObject.FPosition.AsAffineVector, Horizontal);
    MoveAroundParentTarget(Pitch, Turn);
    FPitchAngle := GetAngleByDir;
    FCameraPosition := FPosition.AsAffineVector;
    RestrictPitchAngle;
    FPosition.AsAffineVector := FCameraPosition;
    Horizontal := FPosition.AsAffineVector;
    Horizontal[1] := 0;
    NormalizeVector(Horizontal);
    ScaleVector(Horizontal, -FTargetObjectDistance);
    TargetObject.FPosition.AsAffineVector := VectorSubtract(Anchor, Horizontal);
  end
  else
  begin
    MoveAroundParentTarget(Pitch, Turn);
    FPitchAngle := GetAngleByDir;
    FCameraPosition := FPosition.AsAffineVector;
    RestrictPitchAngle;
    FPosition.AsAffineVector := FCameraPosition;
  end;
end;
{ @end $7AC598 }

{ @routine $7AC700 TXCamera_CalcRestrictPolygon }
procedure TXCamera.CalcRestrictPolygon;
var
  FirstGroup, NextGroup, CurrentGroup: TXGroup;
  BestDistance, Score, LeftmostX, BestScore: Single;
  AllyIndex: Integer;
  Player: TXPlayer;
  Position, Travel: TAffineVector;
  Group: TXGroup;
  Ally: TXPlayer;
  GroupIndex: Integer;
begin
  FBoundary.Clear;
  LeftmostX := 3.4e38;
  if Assigned(FBoundaryPlayer) and Assigned(TXPlayer(FBoundaryPlayer).FGroups) then
  begin
    Player := TXPlayer(FBoundaryPlayer);
    CurrentGroup := nil;
    for AllyIndex := Player.CountOfFriendPlayers - 1 downto -1 do
    begin
      if AllyIndex = -1 then Ally := TXPlayer(FBoundaryPlayer)
      else Ally := Player.GetFriendPlayer(AllyIndex);
      for GroupIndex := 0 to Ally.FGroups.Count - 1 do
      begin
        if TXGroups(Ally.FGroups).GetItems(GroupIndex).Enabled and
          (TXGroups(Ally.FGroups).GetItems(GroupIndex).TagControl <> 8) then
        begin
          Group := TXGroups(Ally.FGroups).GetItems(GroupIndex);
          Group.FastCalcCentralPosition;
          if Group.Position[0] < LeftmostX then
          begin
            CurrentGroup := Group;
            LeftmostX := CurrentGroup.Position[0];
          end;
        end;
      end;
    end;
    if Assigned(CurrentGroup) then
    begin
      FirstGroup := CurrentGroup;
      Position := FirstGroup.Position;
      Position[1] := 0;
      FBoundary.Add(Position);
      NextGroup := nil;
      Position := CurrentGroup.Position;
      Travel := ZVector;
      while NextGroup <> FirstGroup do
      begin
        BestScore := -1.1;
        Position := CurrentGroup.Position;
        BestDistance := 0;
        for AllyIndex := Player.CountOfFriendPlayers - 1 downto -1 do
        begin
          if AllyIndex = -1 then Ally := TXPlayer(FBoundaryPlayer)
          else Ally := Player.GetFriendPlayer(AllyIndex);
          for GroupIndex := 0 to Ally.FGroups.Count - 1 do
          begin
            if TXGroups(Ally.FGroups).GetItems(GroupIndex).Enabled and
              (TXGroups(Ally.FGroups).GetItems(GroupIndex).TagControl <> 8) then
            begin
              Group := TXGroups(Ally.FGroups).GetItems(GroupIndex);
              if Group <> CurrentGroup then
              begin
                if VectorEqualsEpsilon(Group.Position, Position) then Score := 0
                else Score := VectorAngleCosine(Travel, VectorSubtract(Group.Position, Position));
                if Score - BestScore > -0.000001 then
                begin
                  if Abs(Score - BestScore) > 0.000001 then
                  begin
                    NextGroup := Group;
                    BestDistance := VectorLength(VectorSubtract(NextGroup.Position, Position));
                    BestScore := Score;
                  end
                  else if VectorLength(VectorSubtract(Group.Position, Position)) > BestDistance then
                  begin
                    BestDistance := VectorLength(VectorSubtract(Group.Position, Position));
                    NextGroup := Group;
                  end;
                end;
              end;
            end;
          end;
        end;
        if NextGroup = nil then Break;
        if VectorEqualsEpsilon(NextGroup.Position, CurrentGroup.Position) then Travel := XVector
        else Travel := VectorNormalize(VectorSubtract(NextGroup.Position, CurrentGroup.Position));
        CurrentGroup := NextGroup;
        if CurrentGroup <> FirstGroup then
        begin
          Position := CurrentGroup.Position;
          Position[1] := 0;
          FBoundary.Add(Position);
        end;
      end;
    end;
  end;
end;
{ @end $7AC700 }

{ @routine $7ACAF4 TXCamera_EnlargeRestrictPolygon }
procedure TXCamera.EnlargeRestrictPolygon;
var
  I, N: Integer;
  EdgeDirection, Normal, Intersection, Center, PointA, PointB, PointC, DirectionA, DirectionB, DirectionC: TAffineVector;
  HalfLength: Single;
begin
  if FBoundary.Count < 1 then Exit;
  if FBoundary.Count = 1 then
  begin
    Center := FBoundary[0];
    FBoundary.Clear;
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(XVector, FDistToGroups), VectorScale(ZVector, FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(XVector, FDistToGroups), VectorScale(ZVector, -FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(XVector, -FDistToGroups), VectorScale(ZVector, -FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(XVector, -FDistToGroups), VectorScale(ZVector, FDistToGroups)));
    FBoundary.Add(Intersection);
  end
  else if FBoundary.Count = 2 then
  begin
    EdgeDirection := VectorSubtract(FBoundary[0], FBoundary[1]);
    NormalizeVector(EdgeDirection);
    Normal := VectorRotateAroundY(EdgeDirection, Pi / 2);
    HalfLength := VectorDistance2D(FBoundary[0], FBoundary[1]);
    HalfLength := HalfLength / 2 + FDistToGroups;
    Center := VectorCombine(FBoundary[0], FBoundary[1], 0.5, 0.5);
    FBoundary.Clear;
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(EdgeDirection, HalfLength), VectorScale(Normal, FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(EdgeDirection, HalfLength), VectorScale(Normal, -FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(EdgeDirection, -HalfLength), VectorScale(Normal, -FDistToGroups)));
    FBoundary.Add(Intersection);
    Intersection := VectorAdd(Center,
      VectorAdd(VectorScale(EdgeDirection, -HalfLength), VectorScale(Normal, FDistToGroups)));
    FBoundary.Add(Intersection);
  end
  else
  begin
    N := FBoundary.Count;
    Intersection := NullVector;
    for I := 0 to N - 1 do
    begin
      PointA := FBoundary[I];
      DirectionA := VectorSubtract(FBoundary[(I + 1) mod N], FBoundary[I]);
      DirectionA[1] := 0;
      NormalizeVector(DirectionA);
      Normal := VectorRotateAroundY(DirectionA, -Pi / 2);
      PointA := VectorAdd(PointA, VectorScale(Normal, FDistToGroups));
      PointB := FBoundary[(I + N - 1) mod N];
      DirectionB := VectorSubtract(FBoundary[I], FBoundary[(I + N - 1) mod N]);
      DirectionB[1] := 0;
      NormalizeVector(DirectionB);
      Normal := VectorRotateAroundY(DirectionB, -Pi / 2);
      PointB := VectorAdd(PointB, VectorScale(Normal, FDistToGroups));
      if VectorDotProduct(DirectionA, DirectionB) > 0 then
      begin
        InfiniteLineIntersection(PointA[0], PointA[2], PointA[0] + DirectionA[0],
          PointA[2] + DirectionA[2], PointB[0], PointB[2],
          PointB[0] + DirectionB[0], PointB[2] + DirectionB[2],
          Intersection[0], Intersection[2]);
        FBoundary.Add(Intersection);
      end
      else
      begin
        PointC := FBoundary[I];
        DirectionC := VectorAdd(DirectionA, DirectionB);
        if VectorLength(DirectionC) > 0.000001 then NormalizeVector(DirectionC)
        else DirectionC := VectorRotateAroundY(DirectionA, -Pi / 2);
        Normal := VectorRotateAroundY(DirectionC, -Pi / 2);
        PointC := VectorAdd(PointC, VectorScale(Normal, FDistToGroups));
        InfiniteLineIntersection(PointB[0], PointB[2], PointB[0] + DirectionB[0],
          PointB[2] + DirectionB[2], PointC[0], PointC[2],
          PointC[0] + DirectionC[0], PointC[2] + DirectionC[2],
          Intersection[0], Intersection[2]);
        FBoundary.Add(Intersection);
        InfiniteLineIntersection(PointA[0], PointA[2], PointA[0] + DirectionA[0],
          PointA[2] + DirectionA[2], PointC[0], PointC[2],
          PointC[0] + DirectionC[0], PointC[2] + DirectionC[2],
          Intersection[0], Intersection[2]);
        FBoundary.Add(Intersection);
      end;
    end;
    FBoundary.DeleteItems(0, N);
  end;
end;
{ @end $7ACAF4 }

{ @routine $7AD3B8 TXCamera_RestrictCamera }
procedure TXCamera.RestrictCamera(var Target: TAffineVector);
var
  I, N: Integer;
  Candidate, EdgeA, EdgeB, Center, Point, Closest, Planar, Normal: TAffineVector;
  Minimum: Single;
begin
  Target := FTargetPosition;
  N := FBoundary.Count;
  if N > 0 then
  begin
    Point := FTargetPosition;
    Planar := Point;
    Planar[1] := 0;
    Center := NullVector;
    for I := 0 to N - 1 do AddVector(Center, FBoundary[I]);
    ScaleVector(Center, 1 / N);
    if not IsPointInPolygon(FBoundary, Point) then
    begin
      Minimum := 3.4E38;
      for I := 0 to N - 1 do
      begin
        EdgeA := FBoundary[I];
        EdgeB := FBoundary[(I + 1) mod N];
        Candidate := PointSegmentClosestPoint(Planar, EdgeA, EdgeB);
        if VectorDistance2D(Planar, Candidate) < Minimum then
        begin
          Minimum := VectorDistance2D(Planar, Candidate);
          Closest := Candidate;
          Normal := VectorSubtract(EdgeA, EdgeB);
        end;
      end;
      RotateVectorAroundY(Normal, -Pi / 2);
      Closest := VectorAdd(Closest, VectorScale(Normal, FBoundaryInsetFactor));
      Point[0] := Closest[0];
      Point[2] := Closest[2];
      Target := Point;
    end;
  end;
end;
{ @end $7AD3B8 }

{ @routine $7AD5D8 TXCamera_RestrictAimPosition }
procedure TXCamera.RestrictAimPosition(const FromPoint: TAffineVector; var ToPoint: TAffineVector);
var
  OnTrack, OnBoundary, Intersection, EdgeA, EdgeB, Normal: TAffineVector;
 X, Z, Minimum: Single;
 N, I: Integer;
begin
  if FBoundary.Count > 0 then
  begin
    N := FBoundary.Count;
    if not IsPointInPolygon(FBoundary, ToPoint) then
    begin
      if IsPointInPolygon(FBoundary, FromPoint) then
      begin
        for I := 0 to N - 1 do
        begin
          EdgeA := FBoundary[I];
          EdgeB := FBoundary[(I + 1) mod N];
          if LineIntersection(EdgeA[0], EdgeA[2], EdgeB[0], EdgeB[2],
            FromPoint[0], FromPoint[2], ToPoint[0], ToPoint[2], X, Z) then
          begin
            SetAffineVector(Intersection, X, 0, Z);
            Normal := VectorSubtract(EdgeA, EdgeB);
            RotateVectorAroundY(Normal, -Pi / 2);
            Intersection := VectorAdd(Intersection, VectorScale(Normal, FBoundaryInsetFactor));
            ToPoint[0] := Intersection[0];
            ToPoint[2] := Intersection[2];
            Break;
          end;
        end;
      end
      else
      begin
        Minimum := 3.4E38;
        for I := 0 to N - 1 do
        begin
          EdgeA := FBoundary[I];
          EdgeB := FBoundary[(I + 1) mod N];
          SegmentSegmentClosestPoint(FromPoint, ToPoint, EdgeA, EdgeB, OnTrack, OnBoundary);
          if PointSegmentDistance(OnBoundary, FromPoint, ToPoint) < Minimum then
          begin
            Minimum := PointSegmentDistance(OnBoundary, FromPoint, ToPoint);
            Intersection := OnBoundary;
          end;
        end;
        ToPoint := Intersection;
      end;
    end;
  end;
end;
{ @end $7AD5D8 }

{ @routine $7AD7E0 TXCamera_PrepareBoundedMode }
procedure TXCamera.PrepareBoundedMode;
begin
  FBoundary.Clear;
  CalcRestrictPolygon;
  EnlargeRestrictPolygon;
end;
{ @end $7AD7E0 }

{ @routine $7AD800 TXCamera_LerpFocalLength }
procedure TXCamera.LerpFocalLength(const StartPoint, EndPoint: TAffineVector);
var
  Offset, Path: TAffineVector;
  Ratio, Factor: Single;
begin
  Offset := VectorSubtract(FTargetPosition, StartPoint);
  Offset[1] := 0;
  Path := VectorSubtract(EndPoint, StartPoint);
  Path[1] := 0;
  if VectorLength(Path) > 0.000001 then
  begin
    Ratio := VectorLength(Offset) / VectorLength(Path);
    Ratio := ClampValue(Ratio, 0, 1);
    if FDynamicFocalLength or FTransitionActive or FMoveToTarget then
    begin
      Factor := OSWGeometry.Power(Ratio, FFocalLengthPower);
      SetFocalLength(OSWGeometry.Lerp(FStartFocalLength, FEndFocalLength, Factor));
{$IFDEF FPC}
      FModernVanillaFocalLength := FocalLength;
      FModernFocalLengthApplied := False;
{$ENDIF}
    end;
    if FDynamicDOF then
    begin
      Factor := OSWGeometry.Power(Ratio, FPowerDOF);
      FLengthDOF := OSWGeometry.Lerp(FStartLengthDOF, FEndLengthDOF, Factor);
      FNearDOF := OSWGeometry.Lerp(FStartNearDOF, FEndNearDOF, Factor);
      FFarDOF := OSWGeometry.Lerp(FStartFarDOF, FEndFarDOF, Factor);
    end;
  end
  else
  begin
    if FDynamicFocalLength or FTransitionActive or FMoveToTarget then
    begin
      SetFocalLength(FEndFocalLength);
{$IFDEF FPC}
      FModernVanillaFocalLength := FocalLength;
      FModernFocalLengthApplied := False;
{$ENDIF}
    end;
    if FDynamicDOF then
    begin
      FLengthDOF := FEndLengthDOF;
      FNearDOF := FEndNearDOF;
      FFarDOF := FEndFarDOF;
    end;
  end;
end;
{ @end $7AD800 }

{ @routine $7AD9B4 TXCamera_ModifyFocalLength }
procedure TXCamera.ModifyFocalLength;
var
  Height, Minimum, Maximum, Terrain, Ratio, Factor: Single;
begin
  if not (FTransitionActive or FMoveToTarget) then
  begin
    if FDisableAutoHeight then Exit;
    if FFreeRotation then
    begin
      Terrain := TerrainRayCastByPosition(FTargetPosition[0], FTargetPosition[2]);
      Height := FTargetPosition[1];
      Minimum := Terrain + FRestrictInfo.MinSphereLength;
      Maximum := FSmoothedMaxTargetHeight;
    end
    else
    begin
      Terrain := TerrainRayCastByPosition(FTargetPosition[0] + FCameraPosition[0],
        FTargetPosition[2] + FCameraPosition[2]);
      Height := FCameraPosition[1] + FTargetPosition[1];
      Minimum := Terrain + FRestrictInfo.MinSphereHeight;
      Maximum := Terrain + FRestrictInfo.SphereHeight;
    end;
    if Minimum < Maximum then
    begin
      Height := ClampValue(Height, Minimum, Maximum);
      Ratio := (Height - Minimum) / (Maximum - Minimum);
      if FDynamicFocalLength then
      begin
        Factor := OSWGeometry.Power(Ratio, FFocalLengthPower);
        SetFocalLength(OSWGeometry.Lerp(FMinFocalLength, FMaxFocalLength, Factor));
{$IFDEF FPC}
        FModernVanillaFocalLength := FocalLength;
        FModernFocalLengthApplied := False;
{$ENDIF}
      end;
      if FDynamicDOF then
      begin
        Factor := OSWGeometry.Power(Ratio, FPowerDOF);
        FLengthDOF := OSWGeometry.Lerp(FMinLengthDOF, FMaxLengthDOF, Factor);
        FNearDOF := OSWGeometry.Lerp(FMinNearDOF, FMaxNearDOF, Factor);
        FFarDOF := OSWGeometry.Lerp(FMinFarDOF, FMaxFarDOF, Factor);
      end;
    end
    else
    begin
      if FDynamicFocalLength then
      begin
        SetFocalLength(FMaxFocalLength);
{$IFDEF FPC}
        FModernVanillaFocalLength := FocalLength;
        FModernFocalLengthApplied := False;
{$ENDIF}
      end;
      if FDynamicDOF then
      begin
        FLengthDOF := FMaxLengthDOF;
        FNearDOF := FMaxNearDOF;
        FFarDOF := FMaxFarDOF;
      end;
    end;
    FStartFocalLength := -1;
    FEndFocalLength := -1;
    FStartLengthDOF := -1;
    FEndLengthDOF := -1;
    FStartNearDOF := -1;
    FEndNearDOF := -1;
    FStartFarDOF := -1;
    FEndFarDOF := -1;
  end
  else
  begin
    if FTransitionActive then LerpFocalLength(FTargetFrom, FTargetTo);
    if FMoveToTarget then LerpFocalLength(
      AffineVectorMake(FMoveStartX, 0, FMoveStartZ),
      AffineVectorMake(FMoveEndX, 0, FMoveEndZ));
  end;
end;
{ @end $7AD9B4 }

{ @routine $7ADC74 TXCamera_SetFocalLengthBounds }
procedure TXCamera.SetFocalLengthBounds(const FromTarget, ToTarget: TAffineVector;
  const FromCamera, ToCamera: TAffineVector);
var Height, Clamped, Minimum, Maximum, Ratio, Powered: Single;
begin
  if FFreeRotation then
  begin
    Height := TerrainRayCastByPosition(FromTarget[0], FromTarget[2]);
    Minimum := Height + FRestrictInfo.MinSphereLength;
    Maximum := Height + FRestrictInfo.SphereLength;
    if Minimum < Maximum then
    begin
      Clamped := FromTarget[1];
      Clamped := ClampValue(Clamped, Minimum, Maximum);
      Ratio := (Clamped - Minimum) / (Maximum - Minimum);
      Powered := OSWGeometry.Power(Ratio, FFocalLengthPower);
      FStartFocalLength := OSWGeometry.Lerp(FMinFocalLength, FMaxFocalLength, Powered);
      Powered := OSWGeometry.Power(Ratio, FPowerDOF);
      FStartLengthDOF := OSWGeometry.Lerp(FMinLengthDOF, FMaxLengthDOF, Powered);
      FStartNearDOF := OSWGeometry.Lerp(FMinNearDOF, FMaxNearDOF, Powered);
      FStartFarDOF := OSWGeometry.Lerp(FMinFarDOF, FMaxFarDOF, Powered);
    end
    else
    begin
      FStartFocalLength := FMaxFocalLength;
      FStartLengthDOF := FMaxLengthDOF;
      FStartNearDOF := FMaxNearDOF;
      FStartFarDOF := FMaxFarDOF;
    end;
    Height := TerrainRayCastByPosition(ToTarget[0], ToTarget[2]);
    Minimum := Height + FRestrictInfo.MinSphereLength;
    Maximum := Height + FRestrictInfo.SphereLength;
    if Minimum < Maximum then
    begin
      Clamped := ToTarget[1];
      Clamped := ClampValue(Clamped, Minimum, Maximum);
      Ratio := (Clamped - Minimum) / (Maximum - Minimum);
      Powered := OSWGeometry.Power(Ratio, FFocalLengthPower);
      FEndFocalLength := OSWGeometry.Lerp(FMinFocalLength, FMaxFocalLength, Powered);
      Powered := OSWGeometry.Power(Ratio, FPowerDOF);
      FEndLengthDOF := OSWGeometry.Lerp(FMinLengthDOF, FMaxLengthDOF, Powered);
      FEndNearDOF := OSWGeometry.Lerp(FMinNearDOF, FMaxNearDOF, Powered);
      FEndFarDOF := OSWGeometry.Lerp(FMinFarDOF, FMaxFarDOF, Powered);
    end
    else
    begin
      FEndFocalLength := FMaxFocalLength;
      FEndLengthDOF := FMaxLengthDOF;
      FEndNearDOF := FMaxNearDOF;
      FEndFarDOF := FMaxFarDOF;
    end;
  end
  else
  begin
    Height := TerrainRayCastByPosition(FromTarget[0] + FromCamera[0], FromTarget[2] + FromCamera[2]);
    Minimum := Height + FRestrictInfo.MinSphereHeight;
    Maximum := Height + FRestrictInfo.SphereHeight;
    if Minimum < Maximum then
    begin
      Clamped := FromTarget[1] + FromCamera[1];
      Clamped := ClampValue(Clamped, Minimum, Maximum);
      Ratio := (Clamped - Minimum) / (Maximum - Minimum);
      Powered := OSWGeometry.Power(Ratio, FFocalLengthPower);
      FStartFocalLength := OSWGeometry.Lerp(FMinFocalLength, FMaxFocalLength, Powered);
      Powered := OSWGeometry.Power(Ratio, FPowerDOF);
      FStartLengthDOF := OSWGeometry.Lerp(FMinLengthDOF, FMaxLengthDOF, Powered);
      FStartNearDOF := OSWGeometry.Lerp(FMinNearDOF, FMaxNearDOF, Powered);
      FStartFarDOF := OSWGeometry.Lerp(FMinFarDOF, FMaxFarDOF, Powered);
    end
    else
    begin
      FStartFocalLength := FMaxFocalLength;
      FStartLengthDOF := FMaxLengthDOF;
      FStartNearDOF := FMaxNearDOF;
      FStartFarDOF := FMaxFarDOF;
    end;
    Height := TerrainRayCastByPosition(ToTarget[0] + ToCamera[0], ToTarget[2] + ToCamera[2]);
    Minimum := Height + FRestrictInfo.MinSphereHeight;
    Maximum := Height + FRestrictInfo.SphereHeight;
    if Minimum < Maximum then
    begin
      Clamped := ToTarget[1] + ToCamera[1];
      Clamped := ClampValue(Clamped, Minimum, Maximum);
      Ratio := (Clamped - Minimum) / (Maximum - Minimum);
      Powered := OSWGeometry.Power(Ratio, FFocalLengthPower);
      FEndFocalLength := OSWGeometry.Lerp(FMinFocalLength, FMaxFocalLength, Powered);
      Powered := OSWGeometry.Power(Ratio, FPowerDOF);
      FEndLengthDOF := OSWGeometry.Lerp(FMinLengthDOF, FMaxLengthDOF, Powered);
      FEndNearDOF := OSWGeometry.Lerp(FMinNearDOF, FMaxNearDOF, Powered);
      FEndFarDOF := OSWGeometry.Lerp(FMinFarDOF, FMaxFarDOF, Powered);
    end
    else
    begin
      FEndFocalLength := FMaxFocalLength;
      FEndLengthDOF := FMaxLengthDOF;
      FEndNearDOF := FMaxNearDOF;
      FEndFarDOF := FMaxFarDOF;
    end;
  end;
end;
{ @end $7ADC74 }

{ @routine $7AE178 TXCamera_RecalculateTargetObjectDistance }
procedure TXCamera.RecalculateTargetObjectDistance;
var
  Offset, ScaledOffset: TAffineVector;
  Distance: Single;
begin
  if FTargetObjectDistance > 0 then
  begin
    Offset := FCameraPosition;
    Offset[1] := 0;
    NormalizeVector(Offset);
    ScaledOffset := VectorScale(Offset, -FTargetObjectDistance);
    FTargetPosition := VectorAdd(FTargetPosition, ScaledOffset);
    Distance := OSWGeometry.Lerp(FFreeRotationInfo.MinDistToTargetObject,
      FFreeRotationInfo.MaxDistToTargetObject, FZoomRatio);
    ScaledOffset := VectorScale(Offset, -Distance);
    FTargetPosition := VectorSubtract(FTargetPosition, ScaledOffset);
    FTargetObjectDistance := Distance;
  end
  else
    FTargetObjectDistance := OSWGeometry.Lerp(FFreeRotationInfo.MinDistToTargetObject,
      FFreeRotationInfo.MaxDistToTargetObject, FZoomRatio);
end;
{ @end $7AE178 }

{ @routine $7AE2A4 TXCamera_NormalizeFreeRotationPosition }
procedure TXCamera.NormalizeFreeRotationPosition(var Target, Camera: TAffineVector);
var WorldPosition, Direction: TAffineVector;
begin
  WorldPosition := VectorAdd(Target, Camera);
  Direction := Camera;
  NormalizeVector(Direction);
  ScaleVector(Direction, 0.1);
  Camera := Direction;
  Target := VectorSubtract(WorldPosition, Camera);
end;
{ @end $7AE2A4 }

{ @routine $7AE320 TXCamera_CalcDynFogDistance }
procedure TXCamera.CalcDynFogDistance(UseFrustum: Boolean; var MaximumDistance, Distance, Blend: Single);
var
  InsideMap: Boolean;
  Index, Count: Integer;
  Position, Direction, EndPoint, LeftStart, LeftEnd, RightStart, RightEnd: TAffineVector;
  Corners: TQuad;
  // The native frame has a 48-byte gap between the map corners and intersection coordinates.
  UnreferencedFrameBytes: packed array[0..47] of Byte;
  X, Z, Width, Height, LeftDistance, RightDistance, CenterDistance: Single;
begin
  Position := AffineVectorMake(GetAbsolutePosition);
  Direction := VectorNegate(FPosition.GetAsAffineVector);
  Direction[1] := 0;
  InsideMap := True;
  Width := GetMapW;
  Height := GetMapH;
  if Abs(Position[0]) > Width * 0.5 then
  begin
    Width := Abs(Position[0]) * 2;
    InsideMap := False;
  end;
  if Abs(Position[2]) > Height * 0.5 then
  begin
    Height := Abs(Position[2]) * 2;
    InsideMap := False;
  end;
  MaximumDistance := OSWGeometry.MinFloat(Width * 0.5, Height * 0.5) + FDynFogOffset;
  if InsideMap then FFogDistance := MaximumDistance;
  if (VectorLength(Direction) > 0.000001) and (InsideMap <> False) then
  begin
    SetVector(Corners[0], -Width * 0.5, 0, -Height * 0.5);
    SetVector(Corners[1], Width * 0.5, 0, -Height * 0.5);
    SetVector(Corners[2], Width * 0.5, 0, Height * 0.5);
    SetVector(Corners[3], -Width * 0.5, 0, Height * 0.5);
    NormalizeVector(Direction);
    EndPoint := VectorAdd(Position, VectorScale(Direction, Height + Width));
    if not UseFrustum then
    begin
      for Index := 0 to 3 do
        if LineIntersection(Position[0], Position[2], EndPoint[0], EndPoint[2],
           Corners[Index][0], Corners[Index][2],
           Corners[(Index + 1) mod 4][0], Corners[(Index + 1) mod 4][2], X, Z) then
        begin
          FFogDistance := VectorDistance2D(Position, AffineVectorMake(X, 0, Z));
          Break;
        end;
    end
    else if Assigned(FOwner) and (FOwner.FProject is TXProject) and
            (TXProject(FOwner.FProject).RenderTree <> nil) and
            Assigned(TXProject(FOwner.FProject).RenderTree.FShadowMap) then
    begin
      with TXProject(FOwner.FProject).RenderTree.FShadowMap.FFrustum do
      begin
        LeftStart := VectorCombine(Corners[0], Corners[4], 0.5, 0.5);
        LeftEnd := VectorCombine(Corners[1], Corners[5], 0.5, 0.5);
        RightStart := VectorCombine(Corners[3], Corners[7], 0.5, 0.5);
        RightEnd := VectorCombine(Corners[2], Corners[6], 0.5, 0.5);
      end;
      Direction := VectorSubtract(LeftEnd, LeftStart);
      Direction[1] := 0;
      NormalizeVector(Direction);
      LeftEnd := VectorAdd(LeftStart, VectorScale(Direction, Height + Width));
      Direction := VectorSubtract(RightEnd, RightStart);
      Direction[1] := 0;
      NormalizeVector(Direction);
      RightEnd := VectorAdd(RightStart, VectorScale(Direction, Height + Width));
      Count := 0;
      LeftDistance := 0;
      for Index := 0 to 3 do
        if LineIntersection(LeftStart[0], LeftStart[2], LeftEnd[0], LeftEnd[2],
           Corners[Index][0], Corners[Index][2],
           Corners[(Index + 1) mod 4][0], Corners[(Index + 1) mod 4][2], X, Z) then
        begin
          LeftDistance := VectorDistance2D(LeftStart, AffineVectorMake(X, 0, Z));
          FFogDistance := MinFloat(FFogDistance, LeftDistance);
          Count := Count + 1;
          Break;
        end;
      RightDistance := 0;
      for Index := 0 to 3 do
        if LineIntersection(RightStart[0], RightStart[2], RightEnd[0], RightEnd[2],
           Corners[Index][0], Corners[Index][2],
           Corners[(Index + 1) mod 4][0], Corners[(Index + 1) mod 4][2], X, Z) then
        begin
          RightDistance := VectorDistance2D(RightStart, AffineVectorMake(X, 0, Z));
          FFogDistance := MinFloat(FFogDistance, RightDistance);
          Count := Count + 1;
          Break;
        end;
      CenterDistance := 0;
      for Index := 0 to 3 do
        if LineIntersection(Position[0], Position[2], EndPoint[0], EndPoint[2],
           Corners[Index][0], Corners[Index][2],
           Corners[(Index + 1) mod 4][0], Corners[(Index + 1) mod 4][2], X, Z) then
        begin
          CenterDistance := VectorDistance2D(Position, AffineVectorMake(X, 0, Z));
          FFogDistance := MinFloat(FFogDistance, CenterDistance);
          Count := Count + 1;
          Break;
        end;
      FFogDistance := (LeftDistance + RightDistance + CenterDistance + FFogDistance) / (Count + 1);
    end;
  end;
  if MaximumDistance > 0.000001 then
  begin
    Distance := ClampValue(FFogDistance + FDynFogOffset, 0, MaximumDistance);
    Blend := OSWGeometry.Power((MaximumDistance - Distance) / MaximumDistance, FDynFogPower);
  end
  else
  begin
    Distance := 0;
    Blend := 0;
  end;
end;
{ @end $7AE320 }

function TXCamera.GetElasticCameraRastrictMode: Boolean;
begin
  Result := emCameraRestrict in FElasticModes;
end;

function TXCamera.GetElasticCameraRaycastMode: Boolean;
begin
  Result := emCameraRaycast in FElasticModes;
end;

function TXCamera.GetElasticTargetRaycastMode: Boolean;
begin
  Result := emTargetRaycast in FElasticModes;
end;

procedure TXCamera.SetElasticCameraRastrictMode(Value: Boolean);
begin
  if Value then FElasticModes := FElasticModes + [emCameraRestrict]
  else FElasticModes := FElasticModes - [emCameraRestrict];
end;

{ @routine $7AE994 TXCamera_SetElasticCameraRaycastMode }
procedure TXCamera.SetElasticCameraRaycastMode(Val: Boolean);
begin
  if Val then FElasticModes := FElasticModes + [emCameraRaycast]
  else FElasticModes := FElasticModes - [emCameraRaycast];
end;
{ @end $7AE994 }

{ @routine $7AE9D0 TXCamera_SetElasticTargetRaycastMode }
procedure TXCamera.SetElasticTargetRaycastMode(Val: Boolean);
begin
  if Val then FElasticModes := FElasticModes + [emTargetRaycast]
  else FElasticModes := FElasticModes - [emTargetRaycast];
end;
{ @end $7AE9D0 }

{ @routine $7AEA0C TXCamera_LoadFromFile }
procedure TXCamera.LoadFromFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    if Parser.LoadFromFile(FileName) then LoadFromStruct(Parser.GetSection(0));
  finally
    Parser.Free;
  end;
end;
{ @end $7AEA0C }

procedure TXCamera.SaveToFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
  finally
    Parser.Free;
  end;
end;

function TXCamera.GetElasticRotateMode: Boolean;
begin
  Result := FAllowElasticMode and (emRotation in FElasticModes);
end;

{ @routine $7AEA4C TXCamera_SetElasticRotateMode }
procedure TXCamera.SetElasticRotateMode(Enabled: Boolean);
begin
  if Enabled then FElasticModes := FElasticModes + [emRotation]
  else FElasticModes := FElasticModes - [emRotation];
end;
{ @end $7AEA4C }

{ @routine $7AEA88 TXCamera_SetElasticVRotateMode }
procedure TXCamera.SetElasticVRotateMode(Enabled: Boolean);
begin
  if Enabled then FElasticModes := FElasticModes + [emVRotation]
  else FElasticModes := FElasticModes - [emVRotation];
end;
{ @end $7AEA88 }

{ @routine $7AEAC4 TXCamera_SetElasticMoveDir }
procedure TXCamera.SetElasticMoveDir(const Direction: TAffineVector);
var
  LengthSquared: Single;
begin
  LengthSquared := VectorNorm(Direction);
  if not (LengthSquared >= 0.000001) then Exit;
  FTransitionDirection := VectorScale(Direction, 1 / Sqrt(LengthSquared));
end;
{ @end $7AEAC4 }

{ @routine $7AEB38 TXCamera_GetCurrentTrnHeight }
function TXCamera.GetCurrentTrnHeight: Single;
var
  TargetPosition, CameraPosition: TAffineVector;
begin
  TargetPosition := TargetObject.FPosition.GetAsAffineVector;
  CameraPosition := FPosition.GetAsAffineVector;
  Result := TargetPosition[1] + CameraPosition[1] - TerrainRayCastByPosition(
    TargetPosition[0] + CameraPosition[0], TargetPosition[2] + CameraPosition[2]);
end;
{ @end $7AEB38 }

{ @routine $7AEB98 TXCamera_NormailzeInfoToElastic }
procedure TXCamera.NormailzeInfoToElastic(State: PXCameraInfo);
var
  Target, Camera: TAffineVector;
  Plane: TVector4f;
  Height, DesiredHeight, Relative: Single;
begin
  if State <> nil then
  begin
    Target := AffineVectorMake(State^.TargetX, State^.TargetY, State^.TargetZ);
    Camera := AffineVectorMake(State^.PosX, State^.PosY, State^.PosZ);
    if emCameraRestrict in FElasticModes then
    begin
      if Target[0] + Camera[0] < FRestrictInfo.MinX then
        Target[0] := FRestrictInfo.MinX - Camera[0];
      if Target[0] + Camera[0] > FRestrictInfo.MaxX then
        Target[0] := FRestrictInfo.MaxX - Camera[0];
      if Target[2] + Camera[2] < FRestrictInfo.MinZ then
        Target[2] := FRestrictInfo.MinZ - Camera[2];
      if Target[2] + Camera[2] > FRestrictInfo.MaxZ then
        Target[2] := FRestrictInfo.MaxZ - Camera[2];
    end;
    if emTargetRaycast in FElasticModes then
    begin
      Height := TerrainRayCastByPosition(Target[0], Target[2]);
      DesiredHeight := Height + FHeightTarget + FMovingTargetOffset;
      Target[1] := DesiredHeight;
      if Height + FRestrictInfo.MinTargetHeight > Target[1] then
        Target[1] := Height + FRestrictInfo.MinTargetHeight;
    end;
    Relative := GetElasticCameraHeight(Camera[0], Camera[2]);
    if emCameraRaycast in FElasticModes then
    begin
      Height := TerrainRayCastByPosition(Target[0] + Camera[0], Target[2] + Camera[2]) - Target[1];
      DesiredHeight := Height + Relative + FMovingCameraOffset;
      Camera[1] := DesiredHeight;
      if Height + FRestrictInfo.MinSphereHeight > Camera[1] then
        Camera[1] := Height + FRestrictInfo.MinSphereHeight
      else if Height + FRestrictInfo.SphereHeight < Camera[1] then
        Camera[1] := Height + FRestrictInfo.SphereHeight;
      if ObjectRayCastByPosition(Target[0] + Camera[0], Target[2] + Camera[2], Height, Plane) then
      begin
        Height := Height + 1;
        if Target[1] + Camera[1] < Height then Camera[1] := Height - Target[1];
      end;
    end
    else Camera[1] := Relative;
    State^.TargetX := Target[0];
    State^.TargetY := Target[1];
    State^.TargetZ := Target[2];
    State^.PosX := Camera[0];
    State^.PosY := Camera[1];
    State^.PosZ := Camera[2];
  end;
end;
{ @end $7AEB98 }

{ @routine $7AEDFC TXCamera_NormalizeInfoToFreeRotation }
procedure TXCamera.NormalizeInfoToFreeRotation(State: PXCameraInfo);
var
  Target, Camera: TAffineVector;
  Height, DesiredHeight: Single;
begin
  if State <> nil then
  begin
    Target := AffineVectorMake(State^.TargetX, State^.TargetY, State^.TargetZ);
    Camera := AffineVectorMake(State^.PosX, State^.PosY, State^.PosZ);
    NormalizeFreeRotationPosition(Target, Camera);
    if emCameraRestrict in FElasticModes then
    begin
      if Target[0] + Camera[0] < FRestrictInfo.MinX then
        Target[0] := FRestrictInfo.MinX - Camera[0];
      if Target[0] + Camera[0] > FRestrictInfo.MaxX then
        Target[0] := FRestrictInfo.MaxX - Camera[0];
      if Target[2] + Camera[2] < FRestrictInfo.MinZ then
        Target[2] := FRestrictInfo.MinZ - Camera[2];
      if Target[2] + Camera[2] > FRestrictInfo.MaxZ then
        Target[2] := FRestrictInfo.MaxZ - Camera[2];
    end;
    if emTargetRaycast in FElasticModes then
    begin
      Height := TerrainRayCastByPosition(Target[0], Target[2]);
      if Height + FRestrictInfo.MinTargetHeight > Target[1] then
        Target[1] := Height + FRestrictInfo.MinTargetHeight;
    end;
    State^.TargetX := Target[0];
    State^.TargetY := Target[1];
    State^.TargetZ := Target[2];
    State^.PosX := Camera[0];
    State^.PosY := Camera[1];
    State^.PosZ := Camera[2];
  end;
end;
{ @end $7AEDFC }

{ @routine $7AEF44 TXCamera_SetElasticTargetObject }
procedure TXCamera.SetElasticTargetObject(Value: TXGameObject);
var
  I: Integer;
  Player: TXPlayer;
  Target, Direction: TAffineVector;
  Distance: Single;
begin
  if Value = FElasticTargetObject then Exit;
  if Value <> nil then
  begin
    if FBounded and (FBoundaryPlayer <> nil) then
    begin
      Player := TXPlayer(Value.FOwnerPlayer);
      for I := TXPlayer(FBoundaryPlayer).CountOfEnemyPlayers - 1 downto 0 do
        if Player = TXPlayer(FBoundaryPlayer).GetEnemyPlayer(I) then Exit;
    end;
    SetMoveToTarget(False);
    SetMoveToPosition(False);
  end;
  FElasticTargetObject := Value;
  if FElasticTargetObject <> nil then FFollowPosition := FPosition.AsAffineVector;
  if FBounded and (Value = nil) then
  begin
    RestrictCamera(Target);
    Distance := VectorDistance2D(FTargetPosition, Target);
    if Distance > 0.000001 then
    begin
      FMoveStartX := FTargetPosition[0];
      FMoveStartZ := FTargetPosition[2];
      Direction := VectorSubtract(Target, FTargetPosition);
      Direction[1] := 0;
      NormalizeVector(Direction);
      Target := VectorAdd(Target, VectorScale(Direction, FBoundaryReturnDistance));
      FMoveEndX := Target[0];
      FMoveEndZ := Target[2];
      SetMoveToTarget(True);
    end;
  end;
end;
{ @end $7AEF44 }

{ @routine $7AF0DC TXCamera_GetElasticTObjCamAngle }
function TXCamera.GetElasticTObjCamAngle: Single;
begin
  Result := ArcCos(ClampValue(VectorAngleCosine(
    AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2]), XVector), -1, 1));
end;
{ @end $7AF0DC }

{ @routine $7AF120 TXCamera_GetElasticTObjCamDistance }
function TXCamera.GetElasticTObjCamDistance: Single;
begin
  Result := VectorLength(AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2]));
end;
{ @end $7AF120 }

function TXCamera.GetElasticTObjCamHeight: Single;
begin
  Result := FPosition.FCoords[1];
end;

{ @routine $7AF154 TXCamera_SetElasticTObjCamAngle }
procedure TXCamera.SetElasticTObjCamAngle(Angle: Single);
var
  Direction: TAffineVector;
begin
  Direction := VectorRotateAroundY(XVector, Angle);
  FFollowPosition[1] := 0;
  FFollowPosition := VectorScale(Direction, VectorLength(FFollowPosition));
  FFollowPosition[1] := GetElasticCameraHeight(FFollowPosition[0], FFollowPosition[2]);
  FElasticModes := FElasticModes + [emTargetObjRotate];
end;
{ @end $7AF154 }

procedure TXCamera.SetElasticTObjCamPos(const Value: TAffineVector);
begin
  FFollowPosition := Value;
  FFollowPosition[1] := GetElasticCameraHeight(FFollowPosition[0], FFollowPosition[2]);
  Include(FElasticModes, emTargetObjRotate);
end;

{ @routine $7AF1E8 TXCamera_SetElasticTObjCamDistance }
procedure TXCamera.SetElasticTObjCamDistance(Distance: Single);
var
  CurLen: Single;
begin
  FFollowPosition[1] := 0;
  CurLen := VectorLength(FFollowPosition);
  if CurLen > 0.000001 then
    FFollowPosition := VectorScale(FFollowPosition, Distance / CurLen)
  else
  begin
    FFollowPosition[0] := 0;
    FFollowPosition[2] := Distance;
  end;
  FFollowPosition[1] := GetElasticCameraHeight(FFollowPosition[0], FFollowPosition[2]);
  FElasticModes := FElasticModes + [emTargetObjRotate];
end;
{ @end $7AF1E8 }

{ @routine $7AF3B0 TXCamera_ObjectRayCastByPosition }
function TXCamera.ObjectRayCastByPosition(X, Z: Single; var Height: Single; var Plane: TVector4f): Boolean;
var
  Point, Origin: TVector;
  Scale: TAffineVector;
  I: Integer;
  Candidate: TXSpaceChild;
  Candidates: TPersistentObjectList;

  // @nested $7AF270 DoChildrenRayCastIntersect
  procedure DoChildrenRayCastIntersect(Parent: TXGameObject); // @addr $7AF270
  var
    Origin, Point: TVector;
    Scale: TAffineVector;
    I: Integer;
    ChildObj: TXGameObject;
  begin
    for I := 0 to Parent.GetCount - 1 do
      if Parent.Get(I) is TXGameObject then
      begin
        ChildObj := TXGameObject(Parent.Get(I));
        if Assigned(ChildObj.FActor) then
        begin
          Origin := VectorMake(X, 1, Z, 1);
          SetVector(Scale, ChildObj.GetAbsoluteScale);
          Origin[1] := Origin[1] + ChildObj.GetAbsolutePosition[1] +
            MaxXYZComponent(VectorScale(ChildObj.FActor.GetMaxExtent, Scale));
          if ChildObj.OctreeRayCastIntersect(Origin, CameraProbeDirection, @Point, @Origin) then
          begin
            if Point[1] > Height then
            begin
              Height := Point[1];
              Plane := Origin;
            end;
            Result := True;
          end;
        end;
        DoChildrenRayCastIntersect(ChildObj);
      end;
  end;
begin
  Result := False;
  Height := -3.4e38;
  if not (Assigned(FOwner) and (FOwner.FProject is TXProject) and
          (TXProject(FOwner.FProject).GetSpacePartition <> nil)) then
    Exit;
{$IFDEF FPC}
  if FRayCastCandidates = nil then
    FRayCastCandidates := TPersistentObjectList.Create;
  Candidates := TPersistentObjectList(FRayCastCandidates);
  Candidates.Clear;
{$ELSE}
  Candidates := TPersistentObjectList.Create;
{$ENDIF}
  try
    TXProject(FOwner.FProject).GetSpacePartition.GetSpaceChildrenInPoint(X, Z, Candidates, 0.5);
    for I := 0 to Candidates.Count - 1 do
    begin
      Candidate := TXSpaceChild(Candidates[I]);
      if Assigned(Candidate) and Candidate.GetCameraCollider and
         (Candidate.FSceneObject is TXGameObject) then
      begin
        if Assigned(TXGameObject(Candidate.FSceneObject).FActor) then
        begin
          Origin := VectorMake(X, 1, Z, 1);
          SetVector(Scale, Candidate.FSceneObject.GetAbsoluteScale);
          Origin[1] := Origin[1] + Candidate.FSceneObject.GetAbsolutePosition[1] +
            MaxXYZComponent(VectorScale(TXGameObject(Candidate.FSceneObject).FActor.GetMaxExtent, Scale));
          if TXGameObject(Candidate.FSceneObject).OctreeRayCastIntersect(Origin, CameraProbeDirection, @Point, @Origin) then
          begin
            if Point[1] > Height then
            begin
              Height := Point[1];
              Plane := Origin;
            end;
            Result := True;
          end;
        end;
        DoChildrenRayCastIntersect(TXGameObject(Candidate.FSceneObject));
      end;
    end;
  finally
{$IFDEF FPC}
    Candidates.Clear;
{$ELSE}
    Candidates.Free;
{$ENDIF}
  end;
end;
{ @end $7AF3B0 }

{ @routine $7AF50C TXCamera_TerrainRayCastByPosition }
function TXCamera.TerrainRayCastByPosition(X, Z: Single): Single;
var
  Terrain: TXTerrain;
  Overlay: TXWaterProxy;
begin
  Result := 0;
  if not (Assigned(FOwner) and (FOwner.FProject is TXProject)) then Exit;
  Terrain := TXProject(FOwner.FProject).GetTerrain;
  if not Assigned(Terrain) then Exit;
  Result := Terrain.RayCastIntersect(X, -Z);
  if Terrain.TerrainData <> nil then
  begin
    Overlay := Terrain.TerrainData.GetWaterProxy(OSWGeometry.Floor(X) + Terrain.Width div 2,
      OSWGeometry.Floor(Z) + Terrain.Height div 2);
    if Assigned(Overlay) and (Overlay.GetWaterOffset + Overlay.FPosition.FCoords[1] > Result) then
      Result := Overlay.GetWaterOffset + Overlay.FPosition.FCoords[1];
  end;
end;
{ @end $7AF50C }

{$IFDEF FPC}
procedure TXCamera.SyncModernCameraConfig;
var
  Cfg: TModernCameraConfig;
begin
  Cfg := GetModernCameraConfig;
  if FModernController = nil then
  begin
    FModernController := TModernCameraController.CreateWithConfig(Cfg);
    FModernConfigGen := gModernCameraConfigGen;
  end
  else if FModernConfigGen <> gModernCameraConfigGen then
  begin
    FModernController.SetConfig(Cfg);
    FModernConfigGen := gModernCameraConfigGen;
  end;
end;

function TXCamera.IsModernCameraEnabled: Boolean;
begin
  SyncModernCameraConfig;
  Result := (FModernController <> nil) and FModernController.Config.Enabled;
end;

function TXCamera.IsCameraTrackPlaying: Boolean;
var
  Proj: TXProject;
  TrackList: TXCameraTrackList;
  ActiveTrack: TXCameraTrack;
begin
  Result := False;
  if (FOwner = nil) or not (FOwner.FProject is TXProject) then
    Exit;
  Proj := TXProject(FOwner.FProject);
  if Proj.FMap = nil then
    Exit;
  TrackList := Proj.GetCameraTrackList;
  if (TrackList <> nil) and TrackList.FActive then
  begin
    ActiveTrack := TrackList.Get(TrackList.FCurrentIndex);
    if (ActiveTrack <> nil) and (ActiveTrack.GetMovementMode <> mmNone) then
      Result := True;
  end;
end;

function TXCamera.IsModernCameraInteractive: Boolean;
begin
  Result := IsModernCameraEnabled and
            FAllowElasticMode and
            (not FMoveToTarget) and
            (not FTransitionActive) and
            (not FMoveToMarkObject) and
            (not FTurnToMarkObject) and
            (not FTracking) and
            (not IsCameraTrackPlaying);
end;

procedure TXCamera.ApplyModernRestrictCeiling;
var
  Cfg: TModernCameraConfig;
begin
  if not IsModernCameraEnabled then
    Exit;
  Cfg := FModernController.Config;
  if FRestrictInfo.SphereHeight < Cfg.MaxHeight then
    FRestrictInfo.SphereHeight := Cfg.MaxHeight;
  if FRestrictInfo.SphereLength < Cfg.MaxHeight then
    FRestrictInfo.SphereLength := Cfg.MaxHeight;
  FModernController.SetMapBounds(
    FRestrictInfo.MinX,
    FRestrictInfo.MaxX,
    FRestrictInfo.MinZ,
    FRestrictInfo.MaxZ,
    emCameraRestrict in FElasticModes
  );
end;

procedure TXCamera.ApplyModernCameraOptics;
var
  ViewW, ViewH: Integer;
  BaseFL, EffFL: Double;
begin
  if not IsModernCameraEnabled then
  begin
    if FModernFocalLengthApplied and (FModernVanillaFocalLength > 0) and
       (Abs(FocalLength - FModernAppliedFocalLength) < 0.01) then
      SetFocalLength(FModernVanillaFocalLength);
    FModernFocalLengthApplied := False;
    Exit;
  end;

  // Keep controller synchronized with engine pose even during cutscenes/scripts
  FModernController.SyncFromEngine(
    FTargetPosition[0], FTargetPosition[1], FTargetPosition[2],
    FCameraPosition[0], FCameraPosition[1], FCameraPosition[2]
  );

  // Yield completely to CameraInfo* transitions, scripted locks, and cutscenes.
  // Restore vanilla focal length if untouched by the cutscene so exiting never compounds.
  if not IsModernCameraInteractive then
  begin
    if FModernFocalLengthApplied and (FModernVanillaFocalLength > 0) and
       (Abs(FocalLength - FModernAppliedFocalLength) < 0.01) then
      SetFocalLength(FModernVanillaFocalLength);
    FModernFocalLengthApplied := False;
    Exit;
  end;

  // Refresh viewport dimensions from active viewer
  ViewW := 0;
  ViewH := 0;
  if (FOwner <> nil) and (FOwner.FProject is TXProject) and
     (TXProject(FOwner.FProject).FViewer <> nil) then
  begin
    ViewW := TXProject(FOwner.FProject).FViewer.GetWidth;
    ViewH := TXProject(FOwner.FProject).FViewer.GetHeight;
  end
  else if (gProject <> nil) and (gProject.FViewer <> nil) then
  begin
    ViewW := gProject.FViewer.GetWidth;
    ViewH := gProject.FViewer.GetHeight;
  end;
  if (ViewW > 0) and (ViewH > 0) then
    FModernController.SetViewportSize(ViewW, ViewH);

  // Ultrawide Hor+ FOV & TOSWCamera.FocalLength compensation (strictly non-compounding)
  if FModernController.Config.UltrawideFOVCompensation then
  begin
    if (not FModernFocalLengthApplied) or
       (Abs(FocalLength - FModernAppliedFocalLength) >= 0.01) then
      FModernVanillaFocalLength := FocalLength;
    BaseFL := FModernVanillaFocalLength;
    if BaseFL <= 0 then
      BaseFL := FModernController.Config.BaseFocalLength;

    EffFL := ComputeCompensatedFocalLength(
      BaseFL,
      FModernController.Config.ReferenceViewportHeight,
      FModernController.Config.BaseVerticalFOVDeg,
      FModernController.EffectiveVFOVDeg,
      FModernController.ViewportHeight
    );
    if EffFL > 0 then
    begin
      SetFocalLength(EffFL);
      FModernAppliedFocalLength := FocalLength;
      FModernFocalLengthApplied := True;
    end;
  end
  else if FModernFocalLengthApplied then
  begin
    if (FModernVanillaFocalLength > 0) and
       (Abs(FocalLength - FModernAppliedFocalLength) < 0.01) then
      SetFocalLength(FModernVanillaFocalLength);
    FModernFocalLengthApplied := False;
  end;

  // Extend far clip / DepthOfView dynamically when zoomed out to unlocked altitudes
  if DepthOfView < FModernController.EffectiveFarClip then
    SetDepthOfView(FModernController.EffectiveFarClip);
end;
{$ENDIF}

// @unit-initialization $7AF5E0
// @unit-finalization $7AF5B0
initialization
end.
