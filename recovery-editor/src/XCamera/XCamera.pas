unit XCamera;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWVectorLists, OSWSerializer, OSWScene, XTypes, XGameObject;

type
  TXCamera = class;
  TXCameraList = class;
  PXCameraInfo = ^TXCameraInfo;
  TCamString = string[20];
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
    Member1078: Single;
    Member1140: Single;
    RelativeMarkQuarter: TXRelativeQuarter;
    MoveToMarkObject: Boolean;
    TurnToMarkObject: Boolean;
    Tracking: Boolean;
    Member0535: Single;
    TrackingOffsetX: Single;
    TrackingOffsetY: Single;
    TrackingOffsetZ: Single;
    Member0538: string;
    Member0537: string;
    Member0536: Boolean;
  end;
  TXElasticMode = (emMoveAcceleration, emMoveDeceleration, emMovement, emRotation, emDistance, emTargetRaycast,
    emCameraRaycast, emCameraRestrict, emTargetObjRotate, emVRotation);
  TXElasticModes = set of TXElasticMode;
  TXCameraRestrictInfo = record
    MinX: Single;
    MaxX: Single;
    MinZ: Single;
    MaxZ: Single;
    MinTargetHeight: Single;
    SphereHeight: Single;
    SphereHeightMin: Single;
    SphereLength: Single;
    SphereLengthMin: Single;
  end;
  TXCameraElasticInfo = record
    HeightVelocityFactor: Single;
    MoveVelocity: Single;
    RotationVelocity: Single;
    TargetOffset: Single;
    CameraOffset: Single;
    IntervalTime: Integer;
    StepTimeMove: Single;
    StepTimeMoveDirection: Single;
    StepTimeMoveAccel: Single;
    StepTimeMoveDecel: Single;
    StepTimeRotation: Single;
    StepTimeTargetRaycast: Single;
    StepTimeCameraRaycast: Single;
    StepTimeCameraDistance: Single;
  end;
  TXCameraFreeRotationInfo = record
    MinHeightMinAngle: Single;
    MinHeightMaxAngle: Single;
    MaxHeightMinAngle: Single;
    MaxHeightMaxAngle: Single;
    AngleLerpPower: Single;
    MinDistToTargetObject: Single;
    MaxDistToTargetObject: Single;
    MaxHeightLerpFactor: Single;
  end;

  { InstanceSize 980 }
  TXCamera = class(TOSWCamera)
  public
    FOwner: TList; // +E8
    Name: array[0..5] of Integer; // +EC
    FField0502: Single; // +104
    FField0503: Single; // +108
    FField0497: Single; // +10C
    FField0498: Single; // +110
    FField0506: Boolean; // +114
    FField0242: Boolean; // +115
    FMoveTime: Single; // +118
    FField0496: Single; // +11C
    FField0302: Boolean; // +120
    MoveDirection: TAffineVector; // +124
    FField0960: Single; // +130
    FField0149: TAffineVector; // +134
    FField0845: TAffineVector; // +140
    FField0151: TAffineVector; // +14C
    FField0848: TAffineVector; // +158
    FField0957: Boolean; // +164
    FField1001: TVector; // +168
    FField1005: TVector; // +178
    FField1004: TVector; // +188
    FField1003: TVector; // +198
    FField0384: TAffineVector; // +1A8
    FField0383: TAffineVector; // +1B4
    FField0501: Single; // +1C0
    FField0712: Single; // +1C4
    FRelativeMarkQuarter: Byte; // +1C8
    FMoveToMarkObject: Boolean; // +1C9
    FTurnToMarkObject: Boolean; // +1CA
    FTracking: Boolean; // +1CB
    FField0294: Single; // +1CC
    FField0299: TAffineVector; // +1D0
    FField0297: TObject; // +1DC
    FField0295: Boolean; // +1E0
    FField0298: string; // +1E4
    FField0296: string; // +1E8
    FField0609: Boolean; // +1EC
    FRestrictInfo: TXCameraRestrictInfo; // +1F0
    ElasticInfo: TXCameraElasticInfo; // +214
    FreeRotationInfo: TXCameraFreeRotationInfo; // +24C
    FField0100: Boolean; // +26C
    FField0958: TAffineVector; // +270
    FField0228: TAffineVector; // +27C
    FField0195: Single; // +288
    FField0508: Single; // +28C
    FField0507: Single; // +290
    FElasticDistance: Single; // +294
    FHeightTarget: Single; // +298
    FElasticModes: TXElasticModes; // +29C
    FElasticRotateFactor: Single; // +2A0
    FElasticVRotateFactor: Single; // +2A4
    FElasticMoveFactor: Single; // +2A8
    FField0243: array[0..7] of Double; // +2B0
    FElasticTargetObject: TXGameObject; // +2F0
    FField0300: TAffineVector; // +2F4
    CameraPosition: TAffineVector; // +300
    TargetPosition: TAffineVector; // +30C
    FField0525: Integer; // +318
    FBounded: Boolean; // +31C
    FField0230: Boolean; // +31D
    FProgressEnabled: Boolean; // +31E
    FFreeRotationMode: Boolean; // +31F
    FField1028: Single; // +320
    FPitchAngle: Single; // +324
    FField0602: Single; // +328
    FField0601: Single; // +32C
    FField0139: TObject; // +330
    FBoundary: TAffineVectorList; // +334
    FDistToGroups: Single; // +338
    FField0140: Single; // +33C
    FField0141: Single; // +340
    FField0138: Single; // +344
    FField0142: Single; // +348
    FDynamicFocalLength: Boolean; // +34C
    FMinFocalLength: Single; // +350
    FMaxFocalLength: Single; // +354
    FField0796: Single; // +358
    FField0247: Single; // +35C
    FFocalLengthPower: Single; // +360
    FDynamicDOF: Boolean; // +364
    FPowerDOF: Single; // +368
    FField0423: Single; // +36C
    FMinLengthDOF: Single; // +370
    FMaxLengthDOF: Single; // +374
    FField0797: Single; // +378
    FField0248: Single; // +37C
    FField0524: Single; // +380
    FMinNearDOF: Single; // +384
    FMaxNearDOF: Single; // +388
    FField0798: Single; // +38C
    FField0249: Single; // +390
    FField0279: Single; // +394
    FMinFarDOF: Single; // +398
    FMaxFarDOF: Single; // +39C
    FField0795: Single; // +3A0
    FField0246: Single; // +3A4
    FField0847: Single; // +3A8
    FMaxTargetHeight: Single; // +3AC
    FField0782: Single; // +3B0
    FField0223: Single; // +3B4
    FFogDistance: Single; // +3B8
    FDynFogDepth: Boolean; // +3BC
    FDynFogStart: Single; // +3C0
    FDynFogEnd: Single; // +3C4
    FDynFogDensity: Single; // +3C8
    FDynFogPower: Single; // +3CC
    FDynFogOffset: Single; // +3D0
    constructor Create(AOwner: TComponent); override; // @00918078
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00919264
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @0091E3C0
    destructor Destroy; override; // @009186B8
    procedure ResetCamera; // @0091855C
    procedure InitDefaultProperties; // @009186E8
    procedure DoRaycastCameraOffset; // @009188E4
    procedure DoRaycastTargetOffset; // @0091896C
    procedure SetRaycastTargetx(Value: Single); // @00918A3C
    procedure SetRaycastTargety(Value: Single); // @00918A64
    procedure SetTargetx(Value: Single); // @00918A8C
    procedure SetTargety(Value: Single); // @00918ACC
    function GetTargetx: Single; // @00918B10
    function GetTargety: Single; // @00918B28
    procedure SetTargetz(Value: Single); // @00918B40
    function GetTargetz: Single; // @00918B60
    procedure SetMoveToPosition(Value: Boolean); // @00918B78
    procedure SetMoveToTarget(Value: Boolean); // @00918EEC
    function GetMapw: Integer; // @00919074
    function GetMaph: Integer; // @0091908C
    procedure DoRaycastOffset(Relative, Target: Boolean); // @009190A4
    procedure DoMoveToPosition(var DeltaTime: TProgressTimes); // @00919504
    procedure DoMoveToMark(const progressTime: TProgressTimes); // @00919710
    procedure DoMoveElasticTarget(DeltaTime: Double); // @00919C5C
    procedure DoMoveElastic(Moving: Double; DeltaTime: Boolean); // @00919E7C
    procedure DoMoveToTarget(const progressTime: TProgressTimes); // @0091A7EC
    procedure DoMoveFreeRotationTarget(DeltaTime: Double); // @0091AF58
    procedure DoMoveFreeRotation(Moving: Double; DeltaTime: Boolean); // @0091B1BC
    procedure SetRelativeMarkQuarter(Value: TXRelativeQuarter); // @0091BA40
    procedure SetMoveToMarkObject(Value: Boolean); // @0091BA48
    procedure SetElasticMoveMode(Value: Boolean); // @0091BA70
    procedure SetTurnToMarkObject(Value: Boolean); // @0091BBA0
    procedure SetTracking(Value: Boolean); // @0091BBC8
    procedure SetTrackingDistance(Value: Single); // @0091BBF0
    procedure SetTrackingOffset(const Value: TAffineVector); // @0091BC00
    procedure SetMarkObject(Value: TObject); // @0091BC1C
    function GetMarkObject: TObject; // @0091BCC8
    procedure SetMarkObjectPlayerNameCustomName(const S, S2: string); // @0091BD10
    procedure CalculateDirectionVectors; // @0091BE10
    procedure MoveCameraAround(Value: Single); // @0091C05C
    procedure SetBounded(Value: Boolean); // @0091C220
    function SetPropertiesFromInfo(Value: PXCameraInfo): Boolean; // @0091C234
    function SetPropertiesToInfo(Value: PXCameraInfo): Boolean; // @0091C41C
    procedure LoadFromStream(Stream: TStream); // @0091C544
    procedure SaveToStream(Stream: TStream); // @0091C980
    procedure SetElasticCameraDist(Value: Single); // @0091E3D4
    procedure SetRestrictInfo(const Value: TXCameraRestrictInfo); // @0091E4B0
    procedure ResetElasticMode; // @0091E524
    procedure ResetFreeRotationMode; // @0091E558
    procedure SetHeightTarget(Value: Single); // @0091E56C
    procedure LoadFromStruct(Values: TOSWParserStruct); // @0091E5AC
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @0091EFCC
    procedure SetAllowElasticMode(Value: Boolean); // @0091F8D0
    function GetElasticCameraHeight(Value, Value2: Single): Single; // @0091F948
    procedure SetFreeRotationMode(Value: Boolean); // @0091F9A0
    function GetAngleByDir: Single; // @0091FB50
    procedure RestrictPitchAngle; // @0091FC18
    function GetHeightFactorByPosition(const V: TAffineVector): Single; // @0091FCC8
    procedure MoveFreeRotationAroundTarget(Value, Value2: Single); // @0091FD44
    procedure CalcRestrictPolygon; // @0091FEAC
    procedure EnLargeRestrictPolygon; // @009202A0
    procedure RestrictCamera(const V: TAffineVector); // @00920B64
    procedure RestrictAIMPosition(const Start: TAffineVector; var Dest: TAffineVector); // @00920D84
    procedure PrepareBoundedMode; // @00920F8C
    procedure LerpFocalLength(const Start, Dest: TAffineVector); // @00920FAC
    procedure ModifyFocalLength; // @00921160
    procedure SetFocalLengthBounds(const TargetStart, TargetDest, RelativeStart, RelativeDest: TAffineVector); // @00921420
    procedure ReCalculateTargetObjectDistance; // @00921924
    procedure NormalizeFreeRotationPosition(var Target, Relative: TAffineVector); // @00921A50
    procedure CalcDynFogDistance(Value: Boolean; var Value2, Value3, Value4: Single); // @00921ACC
    function GetElasticCameraraStrictMode: Boolean; // @00922140
    function GetElasticCameraRaycastMode: Boolean; // @0092214C
    function GetElasticTargetRaycastMode: Boolean; // @00922158
    procedure SetElasticCameraraStrictMode(Value: Boolean); // @00922164
    procedure SetElasticCameraRaycastMode(Value: Boolean); // @009221A0
    procedure SetElasticTargetRaycastMode(Value: Boolean); // @009221DC
    procedure LoadFromFile(const FileName: string); // @00922218
    procedure SaveToFile(const S: string); // @00922258
    function GetElasticRotateMode: Boolean; // @0092229C
    procedure SetElasticvRotateMode(Value: Boolean); // @009222D8
    procedure SetElasticMoveDir(const Value: TAffineVector); // @00922314
    function GetCurrentTrnHeight: Single; // @00922388
    procedure NormAIlzeInfoToElastic(Value: PXCameraInfo); // @009223E8
    procedure NormalizeInfoToFreeRotation(Value: PXCameraInfo); // @0092264C
    procedure SetElasticTargetObject(Value: TXGameObject); // @00922794
    function GetElastictObjCamAngle: Single; // @0092292C
    function GetElastictObjCamDistance: Single; // @00922970
    procedure SetElastictObjCamAngle(Value: Single); // @009229A4
    procedure SetElastictObjCamDistance(Value: Single); // @00922A38
    function ObjectRaycastByPosition(var Height, Hit: Single; Value: Single; const V: TVector): Boolean; // @00922C00
    function TerrainRaycastByPosition(Value, Value2: Single): Single; // @00922D5C
    property Targetx: Single read GetTargetx write SetTargetx;
    property Targety: Single read GetTargety write SetTargety;
    property Targetz: Single read GetTargetz write SetTargetz;
    property Mapw: Integer read GetMapw; // ?
    property Maph: Integer read GetMaph; // ?
    property MarkObject: TObject read GetMarkObject write SetMarkObject;
    property AngleByDir: Single read GetAngleByDir; // ?
    property HeightFactorByPosition[const V: TAffineVector]: Single read GetHeightFactorByPosition; // ?
    property ElasticCameraraStrictMode: Boolean read GetElasticCameraraStrictMode write SetElasticCameraraStrictMode;
    property ElasticCameraRaycastMode: Boolean read GetElasticCameraRaycastMode write SetElasticCameraRaycastMode;
    property ElasticTargetRaycastMode: Boolean read GetElasticTargetRaycastMode write SetElasticTargetRaycastMode;
    property ElasticRotateMode: Boolean read GetElasticRotateMode; // ?
    property CurrentTrnHeight: Single read GetCurrentTrnHeight; // ?
    property ElastictObjCamAngle: Single read GetElastictObjCamAngle write SetElastictObjCamAngle;
    property ElastictObjCamDistance: Single read GetElastictObjCamDistance write SetElastictObjCamDistance;
    property Boundary: TAffineVectorList read FBoundary write FBoundary; // ?
    property Bounded: Boolean read FBounded write SetBounded;
    property DistToGroups: Single read FDistToGroups write FDistToGroups; // ?
    property DynamicDOF: Boolean read FDynamicDOF write FDynamicDOF; // ?
    property DynamicFocalLength: Boolean read FDynamicFocalLength write FDynamicFocalLength; // ?
    property DynFogDensity: Single read FDynFogDensity write FDynFogDensity;
    property DynFogDepth: Boolean read FDynFogDepth write FDynFogDepth;
    property DynFogEnd: Single read FDynFogEnd write FDynFogEnd;
    property DynFogOffset: Single read FDynFogOffset write FDynFogOffset; // ?
    property DynFogPower: Single read FDynFogPower write FDynFogPower; // ?
    property DynFogStart: Single read FDynFogStart write FDynFogStart;
    property ElasticDistance: Single read FElasticDistance write FElasticDistance; // ?
    property ElasticMoveFactor: Single read FElasticMoveFactor write FElasticMoveFactor; // ?
    property ElasticRotateFactor: Single read FElasticRotateFactor write FElasticRotateFactor; // ?
    property ElasticTargetObject: TXGameObject read FElasticTargetObject write SetElasticTargetObject;
    property ElasticVRotateFactor: Single read FElasticVRotateFactor write FElasticVRotateFactor; // ?
    property FocalLengthPower: Single read FFocalLengthPower write FFocalLengthPower; // ?
    property FogDistance: Single read FFogDistance write FFogDistance; // ?
    property HeightTarget: Single read FHeightTarget write SetHeightTarget;
    property MaxFarDOF: Single read FMaxFarDOF write FMaxFarDOF; // ?
    property MaxFocalLength: Single read FMaxFocalLength write FMaxFocalLength; // ?
    property MaxLengthDOF: Single read FMaxLengthDOF write FMaxLengthDOF; // ?
    property MaxNearDOF: Single read FMaxNearDOF write FMaxNearDOF; // ?
    property MaxTargetHeight: Single read FMaxTargetHeight write FMaxTargetHeight; // ?
    property MinFarDOF: Single read FMinFarDOF write FMinFarDOF; // ?
    property MinFocalLength: Single read FMinFocalLength write FMinFocalLength; // ?
    property MinLengthDOF: Single read FMinLengthDOF write FMinLengthDOF; // ?
    property MinNearDOF: Single read FMinNearDOF write FMinNearDOF; // ?
    property MoveTime: Single read FMoveTime write FMoveTime; // ?
    property MoveToMarkObject: Boolean read FMoveToMarkObject write SetMoveToMarkObject;
    property Owner: TList read FOwner write FOwner; // ?
    property PitchAngle: Single read FPitchAngle write FPitchAngle; // ?
    property PowerDOF: Single read FPowerDOF write FPowerDOF; // ?
    property ProgressEnabled: Boolean read FProgressEnabled write FProgressEnabled; // ?
    property RelativeMarkQuarter: Byte read FRelativeMarkQuarter write FRelativeMarkQuarter; // ?
    property RestrictInfo: TXCameraRestrictInfo read FRestrictInfo write SetRestrictInfo;
    property ScriptBounded: Boolean read FBounded write FBounded;
    property ScriptDynamicDOF: Boolean read FDynamicDOF write FDynamicDOF;
    property ScriptDynamicFocalLength: Boolean read FDynamicFocalLength write FDynamicFocalLength;
    property ScriptDynFogDensity: Single read FDynFogDensity write FDynFogDensity;
    property ScriptDynFogDepth: Boolean read FDynFogDepth write FDynFogDepth;
    property ScriptDynFogEnd: Single read FDynFogEnd write FDynFogEnd;
    property ScriptDynFogOffset: Single read FDynFogOffset write FDynFogOffset;
    property ScriptDynFogPower: Single read FDynFogPower write FDynFogPower;
    property ScriptDynFogStart: Single read FDynFogStart write FDynFogStart;
    property ScriptElasticDistance: Single read FElasticDistance write FElasticDistance;
    property ScriptElasticMoveFactor: Single read FElasticMoveFactor write FElasticMoveFactor;
    property ScriptElasticRotateFactor: Single read FElasticRotateFactor write FElasticRotateFactor;
    property ScriptElasticTargetObject: TXGameObject read FElasticTargetObject write FElasticTargetObject;
    property ScriptElasticVRotateFactor: Single read FElasticVRotateFactor write FElasticVRotateFactor;
    property ScriptField0151: TAffineVector read FField0151 write FField0151;
    property ScriptField0295: Boolean read FField0295 write FField0295;
    property ScriptField0302: Boolean read FField0302 write FField0302;
    property ScriptField0322: Boolean read FFreeRotationMode write FFreeRotationMode;
    property ScriptField0383: TAffineVector read FField0383 write FField0383;
    property ScriptField0384: TAffineVector read FField0384 write FField0384;
    property ScriptField0496: Single read FField0496 write FField0496;
    property ScriptField0497: Single read FField0497 write FField0497;
    property ScriptField0498: Single read FField0498 write FField0498;
    property ScriptField0501: Single read FField0501 write FField0501;
    property ScriptField0506: Boolean read FField0506 write FField0506;
    property ScriptField0712: Single read FField0712 write FField0712;
    property ScriptField0848: TAffineVector read FField0848 write FField0848;
    property ScriptField0957: Boolean read FField0957 write FField0957;
    property ScriptFocalLengthPower: Single read FFocalLengthPower write FFocalLengthPower;
    property ScriptHeightTarget: Single read FHeightTarget write FHeightTarget;
    property ScriptMaxFocalLength: Single read FMaxFocalLength write FMaxFocalLength;
    property ScriptMinFocalLength: Single read FMinFocalLength write FMinFocalLength;
    property ScriptMoveToMarkObject: Boolean read FMoveToMarkObject write FMoveToMarkObject;
    property ScriptProgressEnabled: Boolean read FProgressEnabled write FProgressEnabled;
    property ScriptRelativeMarkQuarter: Byte read FRelativeMarkQuarter write FRelativeMarkQuarter;
    property ScriptRestrictInfo: TXCameraRestrictInfo read FRestrictInfo write FRestrictInfo;
    property ScriptTracking: Boolean read FTracking write FTracking;
    property ScriptTurnToMarkObject: Boolean read FTurnToMarkObject write FTurnToMarkObject;
    property Tracking: Boolean read FTracking write SetTracking;
    property TurnToMarkObject: Boolean read FTurnToMarkObject write SetTurnToMarkObject;
    property RaycastTargetx: Single write SetRaycastTargetx; // ?
    property RaycastTargety: Single write SetRaycastTargety; // ?
    property MoveToPosition: Boolean write SetMoveToPosition; // ?
    property MoveToTarget: Boolean write SetMoveToTarget; // ?
    property ElasticMoveMode: Boolean write SetElasticMoveMode; // ?
    property TrackingDistance: Single write SetTrackingDistance; // ?
    property TrackingOffset: TAffineVector write SetTrackingOffset; // ?
    property ElasticCameraDist: Single write SetElasticCameraDist; // ?
    property AllowElasticMode: Boolean write SetAllowElasticMode; // ?
    property FreeRotationMode: Boolean write SetFreeRotationMode; // ?
    property ElasticvRotateMode: Boolean write SetElasticvRotateMode; // ?
    property ElasticMoveDir: TAffineVector write SetElasticMoveDir; // ?
  end;

  { InstanceSize 288 }
  TXCameraList = class(TList)
  public
    FSceneObject: TOSWSceneObject; // +10
    CurrentState: TXCameraInfo; // +14
    PreviousState: TXCameraInfo; // +8C
    FMapW: Integer; // +104
    FMapH: Integer; // +108
    FProject: TObject; // +10C
    FSmoothingChange: Boolean; // +110
    FSmoothingTime: Single; // +114
    FDistToGroups: Single; // +118
    FMainCamera: TXCamera; // +11C
    destructor Destroy; override; // @0091CE10
    constructor Create(AOwner: TOSWBaseSceneObject); // @0091CC48
    function InitDefaultValues(Value: PXCameraInfo): Boolean; // @0091CD0C
    procedure ResetCameraList; // @0091CDBC
    procedure ClearInfoList; // @0091CE3C
    function GetCameraIndexByName(const AValue: TCamString): Integer; // @0091CE78 ?
    function AddCamera(const Name: TCamString): Integer; // @0091CF20 ?
    function RemoveCamera(Index: Integer): Boolean; overload; // @0091CF70
    function RemoveCamera(const Name: TCamString): Boolean; overload; // @0091CFAC ?
    function ReadFromCamera(const AValue: TCamString; AValue2: PXCameraInfo): Boolean; // @0091CFCC ?
    function GetCamera(const Name: TCamString): PXCameraInfo; overload; // @0091D000 ?
    function GetCamera(Index: Integer): PXCameraInfo; overload; // @0091D020
    function CopyCamera(Source, Dest: PXCameraInfo): Boolean; // @0091D034
    function SetCurrentCamera(const Value: TCamString): Boolean; overload; // @0091D078 ?
    function SetCurrentCamera(Value: PXCameraInfo): Boolean; overload; // @0091D0A4
    procedure SaveToStream(Stream: TStream); // @0091D4AC
    procedure LoadFromStream(Stream: TStream; ClearExisting: Boolean); // @0091D714
    procedure SaveToTextFile(const FileName: string); // @0091D7F0
    procedure LoadFromTextFile(const FileName: string; Reset: Boolean); // @0091D838
    procedure FromParserStruct(Node: TOSWParserStruct; Reset: Boolean); // @0091DD78
    procedure ToParserStruct(Node: TOSWParserStruct); // @0091E2F4
    property CameraIndexByName[const AValue: TCamString]: Integer read GetCameraIndexByName; // ?
    property DistToGroups: Single read FDistToGroups write FDistToGroups; // ?
    property MainCamera: TXCamera read FMainCamera write FMainCamera;
    property MapH: Integer read FMapH write FMapH; // ?
    property MapW: Integer read FMapW write FMapW; // ?
    property Project: TObject read FProject write FProject;
    property SceneObject: TOSWSceneObject read FSceneObject write FSceneObject;
    property ScriptDistToGroups: Single read FDistToGroups write FDistToGroups;
    property ScriptSmoothingChange: Boolean read FSmoothingChange write FSmoothingChange;
    property ScriptSmoothingTime: Single read FSmoothingTime write FSmoothingTime;
    property SmoothingChange: Boolean read FSmoothingChange write FSmoothingChange; // ?
    property SmoothingTime: Single read FSmoothingTime write FSmoothingTime; // ?
  end;


implementation


constructor TXCamera.Create(AOwner: TComponent); {@00918078}
begin
end;

procedure TXCamera.ResetCamera; {@0091855C}
begin
end;

destructor TXCamera.Destroy; {@009186B8}
begin
end;

procedure TXCamera.InitDefaultProperties; {@009186E8}
begin
end;

procedure TXCamera.DoRaycastCameraOffset; {@009188E4}
begin
end;

procedure TXCamera.DoRaycastTargetOffset; {@0091896C}
begin
end;

procedure TXCamera.SetRaycastTargetx(Value: Single); {@00918A3C}
begin
end;

procedure TXCamera.SetRaycastTargety(Value: Single); {@00918A64}
begin
end;

procedure TXCamera.SetTargetx(Value: Single); {@00918A8C}
begin
end;

procedure TXCamera.SetTargety(Value: Single); {@00918ACC}
begin
end;

function TXCamera.GetTargetx: Single; {@00918B10}
begin
end;

function TXCamera.GetTargety: Single; {@00918B28}
begin
end;

procedure TXCamera.SetTargetz(Value: Single); {@00918B40}
begin
end;

function TXCamera.GetTargetz: Single; {@00918B60}
begin
end;

procedure TXCamera.SetMoveToPosition(Value: Boolean); {@00918B78}
begin
end;

procedure TXCamera.SetMoveToTarget(Value: Boolean); {@00918EEC}
begin
end;

function TXCamera.GetMapw: Integer; {@00919074}
begin
end;

function TXCamera.GetMaph: Integer; {@0091908C}
begin
end;

procedure TXCamera.DoRaycastOffset(Relative, Target: Boolean); {@009190A4}
begin
end;

procedure TXCamera.DoProgress(const ProgressTime: TProgressTimes); {@00919264}
begin
end;

procedure TXCamera.DoMoveToPosition(var DeltaTime: TProgressTimes); {@00919504}
begin
end;

procedure TXCamera.DoMoveToMark(const progressTime: TProgressTimes); {@00919710}
begin
end;

procedure TXCamera.DoMoveElasticTarget(DeltaTime: Double); {@00919C5C}
begin
end;

procedure TXCamera.DoMoveElastic(Moving: Double; DeltaTime: Boolean); {@00919E7C}
begin
end;

procedure TXCamera.DoMoveToTarget(const progressTime: TProgressTimes); {@0091A7EC}
begin
end;

procedure TXCamera.DoMoveFreeRotationTarget(DeltaTime: Double); {@0091AF58}
begin
end;

procedure TXCamera.DoMoveFreeRotation(Moving: Double; DeltaTime: Boolean); {@0091B1BC}
begin
end;

procedure TXCamera.SetRelativeMarkQuarter(Value: TXRelativeQuarter); {@0091BA40}
begin
end;

procedure TXCamera.SetMoveToMarkObject(Value: Boolean); {@0091BA48}
begin
end;

procedure TXCamera.SetElasticMoveMode(Value: Boolean); {@0091BA70}
begin
end;

procedure TXCamera.SetTurnToMarkObject(Value: Boolean); {@0091BBA0}
begin
end;

procedure TXCamera.SetTracking(Value: Boolean); {@0091BBC8}
begin
end;

procedure TXCamera.SetTrackingDistance(Value: Single); {@0091BBF0}
begin
end;

procedure TXCamera.SetTrackingOffset(const Value: TAffineVector); {@0091BC00}
begin
end;

procedure TXCamera.SetMarkObject(Value: TObject); {@0091BC1C}
begin
end;

function TXCamera.GetMarkObject: TObject; {@0091BCC8}
begin
end;

procedure TXCamera.SetMarkObjectPlayerNameCustomName(const S, S2: string); {@0091BD10}
begin
end;

procedure TXCamera.CalculateDirectionVectors; {@0091BE10}
begin
end;

procedure TXCamera.MoveCameraAround(Value: Single); {@0091C05C}
begin
end;

procedure TXCamera.SetBounded(Value: Boolean); {@0091C220}
begin
end;

function TXCamera.SetPropertiesFromInfo(Value: PXCameraInfo): Boolean; {@0091C234}
begin
end;

function TXCamera.SetPropertiesToInfo(Value: PXCameraInfo): Boolean; {@0091C41C}
begin
end;

procedure TXCamera.LoadFromStream(Stream: TStream); {@0091C544}
begin
end;

procedure TXCamera.SaveToStream(Stream: TStream); {@0091C980}
begin
end;

constructor TXCameraList.Create(AOwner: TOSWBaseSceneObject); {@0091CC48}
begin
end;

function TXCameraList.InitDefaultValues(Value: PXCameraInfo): Boolean; {@0091CD0C}
begin
end;

procedure TXCameraList.ResetCameraList; {@0091CDBC}
begin
end;

destructor TXCameraList.Destroy; {@0091CE10}
begin
end;

procedure TXCameraList.ClearInfoList; {@0091CE3C}
begin
end;

function TXCameraList.GetCameraIndexByName(const AValue: TCamString): Integer; {@0091CE78}
begin
end;

function TXCameraList.AddCamera(const Name: TCamString): Integer; {@0091CF20}
begin
end;

function TXCameraList.RemoveCamera(Index: Integer): Boolean; {@0091CF70}
begin
end;

function TXCameraList.RemoveCamera(const Name: TCamString): Boolean; {@0091CFAC}
begin
end;

function TXCameraList.ReadFromCamera(const AValue: TCamString; AValue2: PXCameraInfo): Boolean;
var
  Index: Integer;
  Info: PXCameraInfo;
begin
  Index := GetCameraIndexByName(AValue);
  if (AValue2 <> nil) and (Index > -1) then
  begin
    Info := Items[Index];
    CopyCamera(AValue2, Info);
    Result := True;
  end
  else
    Result := False;
end;

function TXCameraList.GetCamera(const Name: TCamString): PXCameraInfo; {@0091D000}
begin
end;

function TXCameraList.GetCamera(Index: Integer): PXCameraInfo; {@0091D020}
begin
end;

function TXCameraList.CopyCamera(Source, Dest: PXCameraInfo): Boolean; {@0091D034}
begin
end;

function TXCameraList.SetCurrentCamera(const Value: TCamString): Boolean; {@0091D078}
begin
end;

function TXCameraList.SetCurrentCamera(Value: PXCameraInfo): Boolean; {@0091D0A4}
begin
end;

procedure TXCameraList.SaveToStream(Stream: TStream); {@0091D4AC}
begin
end;

procedure TXCameraList.LoadFromStream(Stream: TStream; ClearExisting: Boolean); {@0091D714}
begin
end;

procedure TXCameraList.SaveToTextFile(const FileName: string); {@0091D7F0}
begin
end;

procedure TXCameraList.LoadFromTextFile(const FileName: string; Reset: Boolean); {@0091D838}
begin
end;

procedure TXCameraList.FromParserStruct(Node: TOSWParserStruct; Reset: Boolean); {@0091DD78}
begin
end;

procedure TXCameraList.ToParserStruct(Node: TOSWParserStruct); {@0091E2F4}
begin
end;

procedure TXCamera.CoordinateChanged(Sender: TOSWCoordinates); {@0091E3C0}
begin
end;

procedure TXCamera.SetElasticCameraDist(Value: Single); {@0091E3D4}
begin
end;

procedure TXCamera.SetRestrictInfo(const Value: TXCameraRestrictInfo); {@0091E4B0}
begin
end;

procedure TXCamera.ResetElasticMode; {@0091E524}
begin
end;

procedure TXCamera.ResetFreeRotationMode; {@0091E558}
begin
end;

procedure TXCamera.SetHeightTarget(Value: Single);
begin
  if FHeightTarget <> Value then
  begin
    FHeightTarget := Value;
    if FHeightTarget < FRestrictInfo.MinTargetHeight then
      FHeightTarget := FRestrictInfo.MinTargetHeight;
  end;
end;

procedure TXCamera.LoadFromStruct(Values: TOSWParserStruct); {@0091E5AC}
begin
end;

procedure TXCamera.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  Node: TOSWParserStruct;
begin
  if AParserStruct <> nil then
  begin
    Node := AParserStruct.AddChild('RestrictInfo');
    if Node <> nil then
    begin
      Node.WriteAsSingle('HeightTarget', FHeightTarget);
      Node.WriteAsSingle('HeightTargetMin', FRestrictInfo.MinTargetHeight);
      Node.WriteAsSingle('SphereHeight', FRestrictInfo.SphereHeight);
      Node.WriteAsSingle('SphereHeightMin', FRestrictInfo.SphereHeightMin);
      Node.WriteAsSingle('SphereLength', FRestrictInfo.SphereLength);
      Node.WriteAsSingle('SphereLengthMin', FRestrictInfo.SphereLengthMin);
    end;
    Node := AParserStruct.AddChild('ElasticInfo');
    if Node <> nil then
    begin
      Node.WriteAsSingle('MoveVelocity', ElasticInfo.MoveVelocity);
      Node.WriteAsSingle('HeightVelocityFactor', ElasticInfo.HeightVelocityFactor);
      Node.WriteAsSingle('RotationVelocity', ElasticInfo.RotationVelocity);
      Node.WriteAsSingle('TargetOffset', ElasticInfo.TargetOffset);
      Node.WriteAsSingle('CameraOffset', ElasticInfo.CameraOffset);
      Node.WriteAsInteger('IntervalTime', ElasticInfo.IntervalTime);
      Node.WriteAsSingle('StepTimeMove', ElasticInfo.StepTimeMove);
      Node.WriteAsSingle('StepTimeMoveDirection', ElasticInfo.StepTimeMoveDirection);
      Node.WriteAsSingle('StepTimeMoveAccel', ElasticInfo.StepTimeMoveAccel);
      Node.WriteAsSingle('StepTimeMoveDecel', ElasticInfo.StepTimeMoveDecel);
      Node.WriteAsSingle('StepTimeRotation', ElasticInfo.StepTimeRotation);
      Node.WriteAsSingle('StepTimeTargetRaycast', ElasticInfo.StepTimeTargetRaycast);
      Node.WriteAsSingle('StepTimeCameraRaycast', ElasticInfo.StepTimeCameraRaycast);
      Node.WriteAsSingle('StepTimeCameraDistance', ElasticInfo.StepTimeCameraDistance);
    end;
    if FFreeRotationMode then
    begin
      AParserStruct.WriteAsBoolean('FreeRotationMode', FFreeRotationMode);
      Node := AParserStruct.AddChild('FreeRotationInfo');
      if Node <> nil then
      begin
        Node.WriteAsSingle('MinHeightMinAngle', FreeRotationInfo.MinHeightMinAngle);
        Node.WriteAsSingle('MinHeightMaxAngle', FreeRotationInfo.MinHeightMaxAngle);
        Node.WriteAsSingle('MaxHeightMinAngle', FreeRotationInfo.MaxHeightMinAngle);
        Node.WriteAsSingle('MaxHeightMaxAngle', FreeRotationInfo.MaxHeightMaxAngle);
        Node.WriteAsSingle('AngleLerpPower', FreeRotationInfo.AngleLerpPower);
        Node.WriteAsSingle('MinDistToTargetObject', FreeRotationInfo.MinDistToTargetObject);
        Node.WriteAsSingle('MaxDistToTargetObject', FreeRotationInfo.MaxDistToTargetObject);
        Node.WriteAsSingle('MaxHeightLerpFactor', FreeRotationInfo.MaxHeightLerpFactor);
      end;
    end;
    AParserStruct.WriteAsBoolean('Bounded', FBounded);
    AParserStruct.WriteAsSingle('DistToGroups', FDistToGroups);
    AParserStruct.WriteAsSingle('MinFocalLength', FMinFocalLength);
    AParserStruct.WriteAsSingle('MaxFocalLength', FMaxFocalLength);
    AParserStruct.WriteAsSingle('FocalLengthPower', FFocalLengthPower);
    AParserStruct.WriteAsBoolean('ElasticTargetRaycastMode', ElasticTargetRaycastMode);
    AParserStruct.WriteAsBoolean('ElasticCameraRaycastMode', ElasticCameraRaycastMode);
    AParserStruct.WriteAsSingle('PowerDOF', FPowerDOF);
    AParserStruct.WriteAsSingle('MinLengthDOF', FMinLengthDOF);
    AParserStruct.WriteAsSingle('MaxLengthDOF', FMaxLengthDOF);
    AParserStruct.WriteAsSingle('MinNearDOF', FMinNearDOF);
    AParserStruct.WriteAsSingle('MaxNearDOF', FMaxNearDOF);
    AParserStruct.WriteAsSingle('MinFarDOF', FMinFarDOF);
    AParserStruct.WriteAsSingle('MaxFarDOF', FMaxFarDOF);
    AParserStruct.WriteAsBoolean('DynFogDepth', FDynFogDepth);
    AParserStruct.WriteAsSingle('DynFogStart', FDynFogStart);
    AParserStruct.WriteAsSingle('DynFogEnd', FDynFogEnd);
    AParserStruct.WriteAsSingle('DynFogDensity', FDynFogDensity);
    AParserStruct.WriteAsSingle('DynFogPower', FDynFogPower);
    AParserStruct.WriteAsSingle('DynFogOffset', FDynFogOffset);
  end;
end;

procedure TXCamera.SetAllowElasticMode(Value: Boolean); {@0091F8D0}
begin
end;

function TXCamera.GetElasticCameraHeight(Value, Value2: Single): Single; {@0091F948}
begin
end;

procedure TXCamera.SetFreeRotationMode(Value: Boolean); {@0091F9A0}
begin
end;

function TXCamera.GetAngleByDir: Single; {@0091FB50}
begin
end;

procedure TXCamera.RestrictPitchAngle; {@0091FC18}
begin
end;

function TXCamera.GetHeightFactorByPosition(const V: TAffineVector): Single; {@0091FCC8}
begin
end;

procedure TXCamera.MoveFreeRotationAroundTarget(Value, Value2: Single); {@0091FD44}
begin
end;

procedure TXCamera.CalcRestrictPolygon; {@0091FEAC}
begin
end;

procedure TXCamera.EnLargeRestrictPolygon; {@009202A0}
begin
end;

procedure TXCamera.RestrictCamera(const V: TAffineVector); {@00920B64}
begin
end;

procedure TXCamera.RestrictAIMPosition(const Start: TAffineVector; var Dest: TAffineVector); {@00920D84}
begin
end;

procedure TXCamera.PrepareBoundedMode; {@00920F8C}
begin
end;

procedure TXCamera.LerpFocalLength(const Start, Dest: TAffineVector); {@00920FAC}
begin
end;

procedure TXCamera.ModifyFocalLength; {@00921160}
begin
end;

procedure TXCamera.SetFocalLengthBounds(const TargetStart, TargetDest, RelativeStart, RelativeDest: TAffineVector); {@00921420}
begin
end;

procedure TXCamera.ReCalculateTargetObjectDistance; {@00921924}
begin
end;

procedure TXCamera.NormalizeFreeRotationPosition(var Target, Relative: TAffineVector); {@00921A50}
begin
end;

procedure TXCamera.CalcDynFogDistance(Value: Boolean; var Value2, Value3, Value4: Single); {@00921ACC}
begin
end;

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
  if Value then
    FElasticModes := FElasticModes + [emCameraRestrict]
  else
    FElasticModes := FElasticModes - [emCameraRestrict];
end;

procedure TXCamera.SetElasticCameraRaycastMode(Value: Boolean); {@009221A0}
begin
end;

procedure TXCamera.SetElasticTargetRaycastMode(Value: Boolean); {@009221DC}
begin
end;

procedure TXCamera.LoadFromFile(const FileName: string); {@00922218}
begin
end;

procedure TXCamera.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(S);
  Parser.Free;
end;

function TXCamera.GetElasticRotateMode: Boolean; {@0092229C}
begin
end;

procedure TXCamera.SetElasticvRotateMode(Value: Boolean); {@009222D8}
begin
end;

procedure TXCamera.SetElasticMoveDir(const Value: TAffineVector); {@00922314}
begin
end;

function TXCamera.GetCurrentTrnHeight: Single; {@00922388}
begin
end;

procedure TXCamera.NormAIlzeInfoToElastic(Value: PXCameraInfo); {@009223E8}
begin
end;

procedure TXCamera.NormalizeInfoToFreeRotation(Value: PXCameraInfo); {@0092264C}
begin
end;

procedure TXCamera.SetElasticTargetObject(Value: TXGameObject); {@00922794}
begin
end;

function TXCamera.GetElastictObjCamAngle: Single; {@0092292C}
begin
end;

function TXCamera.GetElastictObjCamDistance: Single; {@00922970}
begin
end;

procedure TXCamera.SetElastictObjCamAngle(Value: Single); {@009229A4}
begin
end;

procedure TXCamera.SetElastictObjCamDistance(Value: Single); {@00922A38}
begin
end;

function TXCamera.ObjectRaycastByPosition(var Height, Hit: Single; Value: Single; const V: TVector): Boolean; {@00922C00}
begin
end;

function TXCamera.TerrainRaycastByPosition(Value, Value2: Single): Single; {@00922D5C}
begin
end;

end.
