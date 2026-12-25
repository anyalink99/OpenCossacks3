unit XTrackPoint;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWScene, XTrackPointPreset, XTypes;

type
  TXTrackPointPointInfo = class;
  TXTrackPoint = class;

  { InstanceSize 24 }
  TXTrackPointPointInfo = class(TObject)
  public
    Position: TAffineVector; // +4
    F10: Integer; // +10
    F14: Boolean; // +14
    procedure Release; // @00944284
    class function New: TXTrackPointPointInfo; // @00944294
  end;

  { InstanceSize 376 }
  TXTrackPointFlag = (tpfPassed, tpfAnimated, tpfLinked);
  TXTrackPointFlags = set of TXTrackPointFlag;

  TXTrackPoint = class(TObject)
  public
    F4: Boolean; // +4
    F8: TObject; // +8
    FC: TPersistentObjectList; // +C
    F10: TAffineVector; // +10
    F1C: Boolean; // +1C
    F20: TAffineVector; // +20
    F2C: Integer; // +2C
    F30: Single; // +30
    F34: Integer; // +34
    F38: Single; // +38
    F3C: Single; // +3C
    F40: Single; // +40
    F44: Integer; // +44
    FMoveMode: Byte; // +48
    FFlags: TXTrackPointFlags; // +49
    F4C: string; // +4C
    F50: string; // +50
    F54: Single; // +54
    F58: string; // +58
    F5C: string; // +5C
    F60: string; // +60
    F64: string; // +64
    F68: string; // +68
    F6C: Integer; // +6C
    F70: Integer; // +70
    F74: string; // +74
    F78: TObject; // +78
    F7C: Byte; // +7C
    F80: TAffineVector; // +80
    F8C: TAffineVector; // +8C
    F98: string; // +98
    F9C: Boolean; // +9C
    FA0: TAffineVector; // +A0
    FAC: TAffineVector; // +AC
    FB8: TAffineVector; // +B8
    FC4: Single; // +C4
    FC8: Single; // +C8
    FCC: Single; // +CC
    FD0: Single; // +D0
    FD4: Single; // +D4
    FD8: Single; // +D8
    FDC: Boolean; // +DC
    FE0: string; // +E0
    FE4: Single; // +E4
    FE8: Integer; // +E8
    FEC: TXTrackPointPreset; // +EC
    FF0: Single; // +F0
    FF4: Single; // +F4
    FF8: Single; // +F8
    FFC: Byte; // +FC
    FFD: Byte; // +FD
    FFE: Byte; // +FE
    FFF: Boolean; // +FF
    F100: TXTrackPointMoveInfo; // +100
    F104: TXTrackPointMoveInfo; // +104
    F108: Boolean; // +108
    F10C: Single; // +10C
    F110: Single; // +110
    F114: Boolean; // +114
    F115: Boolean; // +115
    F118: string; // +118
    F11C: TXTrackPointPreset; // +11C
    F120: string; // +120
    F124: Single; // +124
    F128: Integer; // +128
    F12C: Integer; // +12C
    F130: TAffineVectorList; // +130
    F134: Boolean; // +134
    F138: Single; // +138
    F13C: Single; // +13C
    F140: Single; // +140
    F144: Single; // +144
    F148: Single; // +148
    F14C: string; // +14C
    F150: string; // +150
    F154: string; // +154
    F158: Boolean; // +158
    F15C: TObject; // +15C
    F160: TObject; // +160
    F164: TObject; // +164
    F168: Boolean; // +168
    F16C: Single; // +16C
    F170: Single; // +170
    F174: Integer; // +174
    function ToString: string; virtual; // @00949720
    destructor Destroy; override; // @009467B0
    procedure VirtualTurn(Value: Single); // @009442C4
    procedure DoLerpMove(var AValue: Double); // @00944398
    function DoLerpTurn(Value: Single; AValue: Double): Boolean; overload; // @00944488
    function DoLerpTurn(const Value: Single; AValue: Double; const V: TAffineVector): Boolean; overload; // @00944598
    procedure DoMovementPreset_Move(var P1: Double); // @00944694
    procedure DoMovementPreset_Turn(var AValue: Double); // @00944E54
    procedure DoMovementPreset_Strafe(var AValue: Double); // @00944FCC
    function IsEndPointIndex: Boolean; // @009451D8
    function IsGreenPointIndex: Boolean; // @0094531C
    function IsStartPointIndex: Boolean; // @009453D8
    procedure SetMovementMode(AMovementMode: TXMovementMode); // @00945454
    function GetMovementMode: TXMovementMode; // @009456AC
    procedure SetCurrentPointIndex(Index: Integer); // @009456E8
    procedure SetCurrentPointIndexAfter(Value: Integer); // @00945760
    function GetPointCount: Integer; // @009457D4
    function GetStartPointIndex: Integer; // @009457DC
    function GetEndPointIndex: Integer; // @009457E0
    procedure SwitchToFrameAnimation(Index: Integer; ARandom: Boolean); // @009457E8
    procedure SwitchToFrameAnimationController(const Name: string; ARandom: Boolean); overload; // @00945848
    procedure SwitchToFrameAnimationController(Index: Integer; ARandom: Boolean); overload; // @009458B4
    function GetCurrentAnimation: string; // @00945920
    procedure SetCurrentAnimation(const Value: string); // @00945968
    procedure SetOnStateEndPointReached(const Value: string); // @00945A6C
    procedure SetOnStateCollectingPointReached(const Value: string); // @00945A88
    function GetIndexStateEndPointReached: Integer; // @00945AA4
    function GetIndexStateCollectingPointReached: Integer; // @00945ACC
    procedure SetNewPreset(ATrackPointPreset: TXTrackPointPreset); // @00945AF4
    procedure SetCurrentPreset(ATrackPointPreset: TXTrackPointPreset); // @00945B40
    procedure GetCurrentTargetPoint; // @00945C38
    procedure SetCurrentTargetPoint(Value: TAffineVector); // @00945D0C
    procedure SetEXTPointEnabled(Value: Boolean); // @00945DC8
    procedure SetEXTPoint(Value: TAffineVector); // @00945DD4
    function GetObservationTargetVector: TAffineVector; // @00945E00
    procedure ObservationDirectionReached(Sender: TObject); // @00945E38
    function IsObservationRotatingEnd: Boolean; // @00945E54
    function ObservationRotatingEndAngle(Mode: TXObservationRotatingMode): Single; // @00945F6C
    function ObservationRotatingEndLeftSide(Mode: TXObservationRotatingMode): Boolean; // @00946074
    procedure SetObservationRotatingMode(Value: TXObservationRotatingMode); // @00946184
    procedure ArrowTargetReached(AObject: TObject); // @00946378
    procedure RecalcMoveDistance; // @00946394
    constructor Create(AOwner: TOSWBaseSceneObject); // @00946584
    procedure Assign(ATrackPoint: TXTrackPoint); // @00946834
    function NextPointIndex: Integer; // @00946A5C
    function GetCollectingIndex(Identifier: Integer): Integer; // @00946B14
    procedure Move(DT: Double); // @00946B68
    procedure Stop; // @00946BCC
    procedure DoMoveNormal(DT: Double); // @00946BF4
    procedure DoMovePreset(DT: Double); // @00947238
    procedure DoMovePresetSwitchPoint; // @00947794
    procedure DoMovePresetSolve; // @009478FC
    procedure DoPresetEndFrameReached(var Done: Boolean); // @00947AE4
    procedure ForceAnimationFrameUpdate; // @00948110
    procedure OnPresetEndFrameReached(Sender: TObject; var Done: Boolean); // @0094812C
    procedure Observation(DT: Double); // @009481A4
    procedure Arrow(DT: Double); // @00948368
    function GetPointDirection(Index: Integer): TAffineVector; // @00948640
    function GetCurrentPointDirection: TAffineVector; // @00948774
    procedure LoadFromBinStream(Stream: TStream); // @009487D0
    procedure SaveToBinStream(Stream: TStream); // @00948E90
    function GetPointsInfo(Index: Integer): TXTrackPointPointInfo; // @00949428
    function AddPoint(const V: TAffineVector): TXTrackPointPointInfo; // @0094943C
    function InsertPoint(Index: Integer; const V: TAffineVector): TXTrackPointPointInfo; // @0094944C
    procedure DeletePoint(Index: Integer); // @00949488
    procedure ClearPoints; // @009494BC
    procedure SetNeedMoveStep(Value: Single); // @009494EC
    procedure SetTargetMoveStep(Value: Single); // @00949584
    procedure PresetResolve; // @009495FC
    procedure SetMoveStep(Value: Single); // @009496F0
    function GetMoveRelativeQuarter: TXRelativeQuarter; // @00949708
    procedure AddFollowPoint(const V: TAffineVector); // @00949734
    function GetFollowPoint(Index: Integer): TAffineVector; // @00949774
    procedure ClearFollowPoint; // @009497C4
    procedure DoMoveFollowTheFlagman(DT: Double); // @009497D8
    procedure BlockEDByVolume(V, V2, V3, V4: TAffineVector); // @00949D44
    function BypassCollision(Index: Integer; P2, P3: TAffineVector; A2: Integer): Boolean; // @00949E5C
    procedure CheckSkipPoints(Index: Integer); // @0094A364
    procedure SetWantWallCell(Value: TObject); // @0094A86C
    property MovementMode: TXMovementMode read GetMovementMode write SetMovementMode;
    property PointCount: Integer read GetPointCount; // ?
    property StartPointIndex: Integer read GetStartPointIndex; // ?
    property EndPointIndex: Integer read GetEndPointIndex; // ?
    property CurrentAnimation: string read GetCurrentAnimation write SetCurrentAnimation;
    property IndexStateEndPointReached: Integer read GetIndexStateEndPointReached; // ?
    property IndexStateCollectingPointReached: Integer read GetIndexStateCollectingPointReached; // ?
    property ObservationTargetVector: TAffineVector read GetObservationTargetVector; // ?
    property CollectingIndex[Identifier: Integer]: Integer read GetCollectingIndex; // ?
    property PointDirection[Index: Integer]: TAffineVector read GetPointDirection; // ?
    property CurrentPointDirection: TAffineVector read GetCurrentPointDirection; // ?
    property PointsInfo[Index: Integer]: TXTrackPointPointInfo read GetPointsInfo; // ?
    property MoveRelativeQuarter: TXRelativeQuarter read GetMoveRelativeQuarter; // ?
    property FollowPoint[Index: Integer]: TAffineVector read GetFollowPoint; // ?
    property FFieldF8: Single read FF8 write FF8;
    property FField_44: Integer read F44 write F44;
    property MoveMode: Byte read FMoveMode write FMoveMode; // ?
    property CurrentPointIndex: Integer write SetCurrentPointIndex; // ?
    property CurrentPointIndexAfter: Integer write SetCurrentPointIndexAfter; // ?
    property OnStateEndPointReached: string write SetOnStateEndPointReached; // ?
    property OnStateCollectingPointReached: string write SetOnStateCollectingPointReached; // ?
    property NewPreset: TXTrackPointPreset write SetNewPreset; // ?
    property CurrentPreset: TXTrackPointPreset write SetCurrentPreset; // ?
    property CurrentTargetPoint: TAffineVector write SetCurrentTargetPoint; // ?
    property EXTPointEnabled: Boolean write SetEXTPointEnabled; // ?
    property EXTPoint: TAffineVector write SetEXTPoint; // ?
    property ObservationRotatingMode: TXObservationRotatingMode write SetObservationRotatingMode; // ?
    property NeedMoveStep: Single write SetNeedMoveStep; // ?
    property TargetMoveStep: Single write SetTargetMoveStep; // ?
    property MoveStep: Single write SetMoveStep; // ?
    property WantWallCell: TObject write SetWantWallCell; // ?
  end;


implementation

uses
  XGameObject, XAnimation;


procedure TXTrackPointPointInfo.Release; {@00944284}
begin
end;

class function TXTrackPointPointInfo.New: TXTrackPointPointInfo; {@00944294}
begin
end;

procedure TXTrackPoint.VirtualTurn(Value: Single); {@009442C4}
begin
end;

procedure TXTrackPoint.DoLerpMove(var AValue: Double); {@00944398}
begin
end;

function TXTrackPoint.DoLerpTurn(Value: Single; AValue: Double): Boolean; {@00944488}
begin
end;

function TXTrackPoint.DoLerpTurn(const Value: Single; AValue: Double; const V: TAffineVector): Boolean; {@00944598}
begin
end;

procedure TXTrackPoint.DoMovementPreset_Move(var P1: Double); {@00944694}
begin
end;

procedure TXTrackPoint.DoMovementPreset_Turn(var AValue: Double); {@00944E54}
begin
end;

procedure TXTrackPoint.DoMovementPreset_Strafe(var AValue: Double); {@00944FCC}
begin
end;

function TXTrackPoint.IsEndPointIndex: Boolean; {@009451D8}
begin
end;

function TXTrackPoint.IsGreenPointIndex: Boolean; {@0094531C}
begin
end;

function TXTrackPoint.IsStartPointIndex: Boolean; {@009453D8}
begin
end;

procedure TXTrackPoint.SetMovementMode(AMovementMode: TXMovementMode); {@00945454}
begin
end;

function TXTrackPoint.GetMovementMode: TXMovementMode; {@009456AC}
begin
end;

procedure TXTrackPoint.SetCurrentPointIndex(Index: Integer); {@009456E8}
begin
end;

procedure TXTrackPoint.SetCurrentPointIndexAfter(Value: Integer); {@00945760}
begin
end;

function TXTrackPoint.GetPointCount: Integer; {@009457D4}
begin
end;

function TXTrackPoint.GetStartPointIndex: Integer; {@009457DC}
begin
end;

function TXTrackPoint.GetEndPointIndex: Integer; {@009457E0}
begin
end;

procedure TXTrackPoint.SwitchToFrameAnimation(Index: Integer; ARandom: Boolean); {@009457E8}
begin
end;

procedure TXTrackPoint.SwitchToFrameAnimationController(const Name: string; ARandom: Boolean); {@00945848}
begin
end;

procedure TXTrackPoint.SwitchToFrameAnimationController(Index: Integer; ARandom: Boolean); {@009458B4}
begin
end;

function TXTrackPoint.GetCurrentAnimation: string;
begin
  if (tpfPassed in FFlags) and (TXGameObject(F8).FAnimationController.Current <> nil) then
    Result := TXAnimationCycles(TXGameObject(F8).FAnimationController.Current).FName
  else
    Result := TXGameObject(F8).FActor.GetFrameAnimationName;
end;

procedure TXTrackPoint.SetCurrentAnimation(const Value: string); {@00945968}
begin
end;

procedure TXTrackPoint.SetOnStateEndPointReached(const Value: string); {@00945A6C}
begin
end;

procedure TXTrackPoint.SetOnStateCollectingPointReached(const Value: string); {@00945A88}
begin
end;

function TXTrackPoint.GetIndexStateEndPointReached: Integer; {@00945AA4}
begin
end;

function TXTrackPoint.GetIndexStateCollectingPointReached: Integer; {@00945ACC}
begin
end;

procedure TXTrackPoint.SetNewPreset(ATrackPointPreset: TXTrackPointPreset); {@00945AF4}
begin
end;

procedure TXTrackPoint.SetCurrentPreset(ATrackPointPreset: TXTrackPointPreset); {@00945B40}
begin
end;

procedure TXTrackPoint.GetCurrentTargetPoint; {@00945C38}
begin
end;

procedure TXTrackPoint.SetCurrentTargetPoint(Value: TAffineVector); {@00945D0C}
begin
end;

procedure TXTrackPoint.SetEXTPointEnabled(Value: Boolean); {@00945DC8}
begin
end;

procedure TXTrackPoint.SetEXTPoint(Value: TAffineVector); {@00945DD4}
begin
end;

function TXTrackPoint.GetObservationTargetVector: TAffineVector; {@00945E00}
begin
end;

procedure TXTrackPoint.ObservationDirectionReached(Sender: TObject); {@00945E38}
begin
end;

function TXTrackPoint.IsObservationRotatingEnd: Boolean; {@00945E54}
begin
end;

function TXTrackPoint.ObservationRotatingEndAngle(Mode: TXObservationRotatingMode): Single; {@00945F6C}
begin
end;

function TXTrackPoint.ObservationRotatingEndLeftSide(Mode: TXObservationRotatingMode): Boolean; {@00946074}
begin
end;

procedure TXTrackPoint.SetObservationRotatingMode(Value: TXObservationRotatingMode); {@00946184}
begin
end;

procedure TXTrackPoint.ArrowTargetReached(AObject: TObject); {@00946378}
begin
end;

procedure TXTrackPoint.RecalcMoveDistance; {@00946394}
begin
end;

constructor TXTrackPoint.Create(AOwner: TOSWBaseSceneObject); {@00946584}
begin
end;

destructor TXTrackPoint.Destroy; {@009467B0}
begin
end;

procedure TXTrackPoint.Assign(ATrackPoint: TXTrackPoint); {@00946834}
begin
end;

function TXTrackPoint.NextPointIndex: Integer; {@00946A5C}
begin
end;

function TXTrackPoint.GetCollectingIndex(Identifier: Integer): Integer; {@00946B14}
begin
end;

procedure TXTrackPoint.Move(DT: Double); {@00946B68}
begin
end;

procedure TXTrackPoint.Stop; {@00946BCC}
begin
end;

procedure TXTrackPoint.DoMoveNormal(DT: Double); {@00946BF4}
begin
end;

procedure TXTrackPoint.DoMovePreset(DT: Double); {@00947238}
begin
end;

procedure TXTrackPoint.DoMovePresetSwitchPoint; {@00947794}
begin
end;

procedure TXTrackPoint.DoMovePresetSolve; {@009478FC}
begin
end;

procedure TXTrackPoint.DoPresetEndFrameReached(var Done: Boolean); {@00947AE4}
begin
end;

procedure TXTrackPoint.ForceAnimationFrameUpdate; {@00948110}
begin
end;

procedure TXTrackPoint.OnPresetEndFrameReached(Sender: TObject; var Done: Boolean); {@0094812C}
begin
end;

procedure TXTrackPoint.Observation(DT: Double); {@009481A4}
begin
end;

procedure TXTrackPoint.Arrow(DT: Double); {@00948368}
begin
end;

function TXTrackPoint.GetPointDirection(Index: Integer): TAffineVector; {@00948640}
begin
end;

function TXTrackPoint.GetCurrentPointDirection: TAffineVector; {@00948774}
begin
end;

procedure TXTrackPoint.LoadFromBinStream(Stream: TStream); {@009487D0}
begin
end;

procedure TXTrackPoint.SaveToBinStream(Stream: TStream); {@00948E90}
begin
end;

function TXTrackPoint.GetPointsInfo(Index: Integer): TXTrackPointPointInfo; {@00949428}
begin
end;

function TXTrackPoint.AddPoint(const V: TAffineVector): TXTrackPointPointInfo; {@0094943C}
begin
end;

function TXTrackPoint.InsertPoint(Index: Integer; const V: TAffineVector): TXTrackPointPointInfo; {@0094944C}
begin
end;

procedure TXTrackPoint.DeletePoint(Index: Integer); {@00949488}
begin
end;

procedure TXTrackPoint.ClearPoints; {@009494BC}
begin
end;

procedure TXTrackPoint.SetNeedMoveStep(Value: Single); {@009494EC}
begin
end;

procedure TXTrackPoint.SetTargetMoveStep(Value: Single); {@00949584}
begin
end;

procedure TXTrackPoint.PresetResolve; {@009495FC}
begin
end;

procedure TXTrackPoint.SetMoveStep(Value: Single); {@009496F0}
begin
end;

function TXTrackPoint.GetMoveRelativeQuarter: TXRelativeQuarter; {@00949708}
begin
end;

function TXTrackPoint.ToString: string; {@00949720}
begin
end;

procedure TXTrackPoint.AddFollowPoint(const V: TAffineVector); {@00949734}
begin
end;

function TXTrackPoint.GetFollowPoint(Index: Integer): TAffineVector; {@00949774}
begin
end;

procedure TXTrackPoint.ClearFollowPoint; {@009497C4}
begin
end;

procedure TXTrackPoint.DoMoveFollowTheFlagman(DT: Double); {@009497D8}
begin
end;

procedure TXTrackPoint.BlockEDByVolume(V, V2, V3, V4: TAffineVector); {@00949D44}
begin
end;

function TXTrackPoint.BypassCollision(Index: Integer; P2, P3: TAffineVector; A2: Integer): Boolean; {@00949E5C}
begin
end;

procedure TXTrackPoint.CheckSkipPoints(Index: Integer); {@0094A364}
begin
end;

procedure TXTrackPoint.SetWantWallCell(Value: TObject); {@0094A86C}
begin
end;

end.
