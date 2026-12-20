unit XTrackPoint;
interface
uses Classes, OSWGeometry, OSWScene, OSWPersistentClasses, OSWVectorLists, XTrackPointPreset, XTypes{$IFDEF FPC}{$IFNDEF LINUX}, OSWMisc, XCollisionMask{$ENDIF}{$ENDIF};
type
  TXTrackPointState = (tpsUseTreeCycles, tpsRandomFrame, tpsArrowNotRaycast); // @size $01
  TXTrackPointStates = set of TXTrackPointState; // @size $01
  TXTrackPointAction = (tpaSolve, tpaStrafeLeft, tpaStrafeRight, tpaStrafeForward, tpaStrafeBackward,
    tpaMove, tpaTurnLeft, tpaTurnRight); // @size $01
  TXTrackPointActionState = (tpasStart, tpasProgress, tpasStop); // @size $01
  TXTrackPointPointInfo = class(TObject) // @size $18
  public
    Position: TAffineVector; // @offset $04
    GroupStep: Integer; // @offset $10
    Flag: Byte; // @offset $14
    procedure Release; // @addr $7D08D0
    class function New: TXTrackPointPointInfo; // @addr $7D08E0
  end;
  TXTrackPoint = class(TObject) // @size $178
  public
    FMoveFlag: Boolean; // @offset $04
    FOwner: TOSWBaseSceneObject; // @offset $08
    FPoints: TPersistentObjectList; // @offset $0C
    FOverridePosition: TAffineVector; // @offset $10
    FUseOverride: Boolean; // @offset $1C
    FTargetPosition: TAffineVector; // @offset $20
    FMoveRate: Integer; // @offset $2C
    FSpeed: Single; // @offset $30
    FTurnRate: Integer; // @offset $34
    FTurnSpeed: Single; // @offset $38
    FArrivalRadius: Single; // @offset $3C
    FDirectionCosine: Single; // @offset $40
    FCurrentIndex: Cardinal; // @offset $44
    FMode: TXMovementMode; // @offset $48
    FTurnMode: TXTrackPointStates; // @offset $49
    FMoveAnimation: AnsiString; // @offset $4C
    FStopAnimation: AnsiString; // @offset $50
    FStateDistance: Single; // @offset $54
    FStartScript: AnsiString; // @offset $58
    FStopState: AnsiString; // @offset $5C
    FPointScript: AnsiString; // @offset $60
    FEndScript: AnsiString; // @offset $64
    FOverrideScript: AnsiString; // @offset $68
    FStopStateIndex: Integer; // @offset $6C
    FMoveStateIndex: Integer; // @offset $70
    FMoveState: AnsiString; // @offset $74
    FTargetObject: TOSWBaseSceneObject; // @offset $78
    FFacingMode: TXObservationRotatingMode; // @offset $7C
    FFacingOrigin: TAffineVector; // @offset $80
    FFacingDirection: TAffineVector; // @offset $8C
    FFacingScript: AnsiString; // @offset $98
    FUseTurnPosition: Boolean; // @offset $9C
    FTurnOrigin: TAffineVector; // @offset $A0
    FTurnTarget: TAffineVector; // @offset $AC
    FTurnDirection: TAffineVector; // @offset $B8
    FArrowAngle: Single; // @offset $C4
    FArrowStartSpeed: Single; // @offset $C8
    FArrowSpeedFactor: Single; // @offset $CC
    FTurnValueD0: Single; // @offset $D0
    FArrowTime: Single; // @offset $D4
    FArrowTargetEpsilonDistance: Single; // @offset $D8
    FArrowAutoChangeDirection: Boolean; // @offset $DC
    FTurnScript: AnsiString; // @offset $E0
    FMovementTimeLeft: Single; // @offset $E4
    FPathIndex: Integer; // @offset $E8
    FPreset: TXTrackPointPreset; // @offset $EC
    FPresetPosition: Single; // @offset $F0
    FRemainingDistance: Single; // @offset $F4
    FGroupDistance: Single; // @offset $F8
    FPresetPhase: TXTrackPointAction; // @offset $FC
    FPresetTransition: TXTrackPointActionState; // @offset $FD
    FPreviousPresetPhase: TXTrackPointAction; // @offset $FE
    FAnimationMode: Boolean; // @offset $FF
    FPreviousMove: TXTrackPointMoveInfo; // @offset $100
    FCurrentMove: TXTrackPointMoveInfo; // @offset $104
    FSelectBySpeed: Boolean; // @offset $108
    FMoveSpeed: Single; // @offset $10C
    FRequestedSpeed: Single; // @offset $110
    FAlignmentToFlagman: Boolean; // @offset $114
    FUsingFlagmanSpeed: Boolean; // @offset $115
    FPresetScript: AnsiString; // @offset $118
    FPendingPreset: TXTrackPointPreset; // @offset $11C
    FPendingAnimation: AnsiString; // @offset $120
    FTurnAlignment: Single; // @offset $124
    // Facing changes save the angle in degrees. Preset turns save its cosine.
    FTurnAnimationCycles: Integer; // @offset $128
    FFormationIndex: Integer; // @offset $12C
    FFormationPoints: TAffineVectorList; // @offset $130
    FTrackPointFollowAutoMovement: Boolean; // @offset $134
    FTrackPointFollowMinMoveStep: Single; // @offset $138
    FTrackPointFollowMaxMoveStep: Single; // @offset $13C
    FTrackPointFollowMinTurnStep: Single; // @offset $140
    FTrackPointFollowMaxTurnStep: Single; // @offset $144
    FTrackPointFollowMoveMaxRange: Single; // @offset $148
    FTrackPointFollowAnimMove: AnsiString; // @offset $14C
    FTrackPointFollowAnimStand: AnsiString; // @offset $150
    FOnStateFollowTargetMoveAway: AnsiString; // @offset $154
    FFollowTargetMovedAway: Boolean; // @offset $158
    FActiveWallCell: TObject; // @offset $15C
    FWantWallCell: TObject; // @offset $160
    FTargetWallCell: TObject; // @offset $164
    FUseSpeedScale: Boolean; // @offset $168
    FSpeedScale: Single; // @offset $16C
    FSpeedOffset: Single; // @offset $170
    FSpeedIndex: Integer; // @offset $174
    procedure ObservationDirectionReached(Sender: TObject); // @addr $7D243C
    procedure ArrowTargetReached(Sender: TObject); // @addr $7D297C
    function GetIndexStateEndPointReached: Integer; // @addr $7D20A8
    function GetIndexStateCollectingPointReached: Integer; // @addr $7D20D0
    procedure SetCurrentPointIndexAfter(Index: Integer); // @addr $7D1DAC
    procedure SetCurrentPreset(Value: TXTrackPointPreset); // @addr $7D2144
    procedure SetNewPreset(Value: TXTrackPointPreset); // @addr $7D20F8
    procedure SetWantWallCell(Cell: TObject); // @addr $7D6E70
    function GetObservationTargetVector: TAffineVector; // @addr $7D2404 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCurrentPointDirection: TAffineVector; // @addr $7D4D78 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetFollowPoint(Index: Integer): TAffineVector; // @addr $7D5D78 @ida "void __usercall $name(void *Self@<eax>, int Index@<edx>, float *Result@<ecx>);"
    function ObservationRotatingEndAngle(Mode: TXObservationRotatingMode): Single; // @addr $7D2570
    function ObservationRotatingEndLeftSide(Mode: TXObservationRotatingMode): Boolean; // @addr $7D2678
    procedure ForceAnimationFrameUpdate; // @addr $7D4714
    procedure DoPresetEndFrameReached(var Handled: Boolean); // @addr $7D40E8
    procedure SwitchToFrameAnimationController(const AnimationName: AnsiString; RandomFrame: Boolean); overload; // @addr $7D1E94
    procedure RecalcMoveDistance; // @addr $7D2998
    procedure PresetResolve; // @addr $7D5C00
    procedure SwitchToFrameAnimation(const AnimationName: AnsiString; RandomFrame: Boolean); overload; // @unbound
    function GetCurrentAnimation: AnsiString; // @unbound
    function PrevPointIndex: Integer; // @unbound
    function CheckSkipCurrentPoint(Position: TAffineVector; MaxAngle: Single): Boolean; // @unbound
    procedure SwitchToFrameAnimation(Index: Integer; RandomFrame: Boolean); overload; // @addr $7D1E34 @identity SwitchToFrameAnimationByIndex
    procedure SwitchToFrameAnimationController(Index: Integer; RandomFrame: Boolean); overload; // @addr $7D1F00 @identity SwitchToFrameAnimationControllerByIndex
    procedure VirtualTurn(Angle: Single); // @addr $7D0910
    function DoLerpTurn(Sign: Single; Delta: Double): Boolean; overload; // @addr $7D0AD4
    function DoLerpTurn(Sign: Single; Delta: Double; Direction: TAffineVector): Boolean; overload; // @addr $7D0BE4 @ida "bool __userpurge $name@<al>(void *Self@<eax>, float *Direction@<edx>, double Delta@<^0>, float Sign@<^8>);" @identity DoLerpTurnToDirection
    procedure SetMovementMode(Mode: TXMovementMode); // @addr $7D1AA0
    procedure SetCurrentAnimation(const AnimationName: AnsiString); // @addr $7D1F6C
    procedure SetObservationRotatingMode(Mode: TXObservationRotatingMode); // @addr $7D2788
    procedure Observation(Delta: Double); // @addr $7D47A8
    procedure DoMoveNormal(Delta: Double); // @addr $7D31F8
    procedure DoMovePreset(Delta: Double); // @addr $7D383C
    procedure DoMoveFollowTheFlagman(Delta: Double); // @addr $7D5DDC
    procedure Move(Delta: Double); // @addr $7D316C
    procedure Stop; // @addr $7D31D0
    procedure BlockedByVolume(StartPos, EndPos, Position, Normal: TAffineVector); // @addr $7D6348 @ida "void __userpurge $name(void *Self@<eax>, float *StartPos@<edx>, float *EndPos@<ecx>, float *Normal@<^0>, float *Position@<^4>);"
    function GetPointCount: Integer; // @addr $7D1E20
    function IsEndPointIndex: Boolean; // @addr $7D1824
    function GetPointsInfo(Index: Integer): TXTrackPointPointInfo; // @addr $7D5A2C
    function GetStartPointIndex: Integer; // @addr $7D1E28
    function GetEndPointIndex: Integer; // @addr $7D1E2C
    function AddPoint(const Position: TAffineVector): TXTrackPointPointInfo; // @addr $7D5A40
    function InsertPoint(Index: Integer; const Position: TAffineVector): TXTrackPointPointInfo; // @addr $7D5A50
    procedure DeletePoint(Index: Integer); // @addr $7D5A8C
    procedure ClearPoints; // @addr $7D5AC0
    procedure GetCurrentTargetPoint; // @addr $7D223C
    procedure SetExtPointEnabled(Value: Boolean); // @addr $7D23CC
    procedure SetExtPoint(Value: TAffineVector); // @addr $7D23D8 @ida "void __usercall $name(TXTrackPoint *Self@<eax>, TAffineVector *Value@<edx>);"
    procedure SetOnStateEndPointReached(const Name: AnsiString); // @addr $7D2070
    procedure SetOnStateCollectingPointReached(const Name: AnsiString); // @addr $7D208C
    procedure SetMoveStep(Value: Single); // @addr $7D5CF4
    function ToString: AnsiString; virtual; // @addr $7D5D24 @slot $00
    function GetMoveRelativeQuarter: TXRelativeQuarter; // @addr $7D5D0C
    procedure AddFollowPoint(Value: TAffineVector); // @addr $7D5D38 @ida "void __usercall $name(TXTrackPoint *Self@<eax>, TAffineVector *Value@<edx>);"
    procedure ClearFollowPoint; // @addr $7D5DC8
    function GetMovementMode: TXMovementMode; // @addr $7D1CF8
    function NextPointIndex: Integer; // @addr $7D3060
    procedure SetTargetMoveStep(Value: Single); // @addr $7D5B88
    procedure SetNeedMoveStep(Value: Single); // @addr $7D5AF0
    procedure SetCurrentTargetPoint(Value: TAffineVector); // @addr $7D2310 @ida "void __usercall $name(TXTrackPoint *Self@<eax>, TAffineVector *Value@<edx>);"
    constructor Create(Owner: TOSWBaseSceneObject); // @addr $7D2B88
    destructor Destroy; override; // @addr $7D2DB4
    procedure Assign(Source: TXTrackPoint); // @addr $7D2E38
    procedure SaveToBinStream(Stream: TStream); // @addr $7D5494
    procedure OnPresetEndFrameReached(Sender: TObject; var Handled: Boolean); // @addr $7D4730
    procedure LoadFromBinStream(Stream: TStream); // @addr $7D4DD4
    function IsGreenPointIndex: Boolean; // @addr $7D1968
    function IsStartPointIndex: Boolean; // @addr $7D1A24
    procedure SetCurrentPointIndex(Currentpointindex: Integer); // @addr $7D1D34
    function IsObservationRotatingEnd: Boolean; // @addr $7D2458
    procedure DoMovePresetSwitchPoint; // @addr $7D3D98
    procedure DoMovePresetSolve; // @addr $7D3F00
    function GetCollectingIndex(Step: Integer): Integer; // @addr $7D3118
    procedure DoLerpMove(var Delta: Double); // @addr $7D09E4
    procedure DoMovementPreset_Turn(var Delta: Double); // @addr $7D14A0
    procedure DoMovementPreset_Strafe(var Delta: Double); // @addr $7D1618
    procedure DoMovementPreset_Move(var Delta: Double); // @addr $7D0CE0
    function GetPointDirection(Index: Integer): TAffineVector; // @addr $7D4C44 @ida "void __usercall $name(void *Self@<eax>, int Index@<edx>, float *Result@<ecx>);"
    procedure CheckSkipPoints(PriorityIndex: Integer); // @addr $7D6968
    function BypassCollision(Level: Integer; Start, Finish: TAffineVector; PointIndex: Integer): Boolean; // @addr $7D6460 @ida "bool __userpurge $name@<al>(TXTrackPoint *Self@<eax>, int Level@<edx>, TAffineVector *Start@<ecx>, TAffineVector *Finish@<^4>, int PointIndex@<^0>);"
    procedure Arrow(Delta: Double); // @addr $7D496C
  end;

{$IFDEF FPC}
{$IFNDEF LINUX}
const
  MOVE_PREP_NONE        = 0;
  MOVE_PREP_NORMAL      = 1;
  MOVE_PREP_PRESET_MOVE = 2;

  SKIP_PREP_NONE           = 0;
  SKIP_PREP_FALLBACK       = 1;
  SKIP_PREP_SET_SPEED1     = 2;
  SKIP_PREP_SET_SPEED0     = 3;
  SKIP_PREP_HALF_SPEED     = 4;
  SKIP_PREP_UPDATE_CUR_POS = 5;
  SKIP_PREP_SET_INDEX      = 6;

type
  PMovePrepResult = ^TMovePrepResult;
  TMovePrepResult = record
    Kind: Byte;
    HasTerrainY: Byte;
    HasLocalMatrix: Byte;
    HasAbsMatrix: Byte;
    NextPresetPhase: TXTrackPointAction;
    NextSelectBySpeed: Boolean;
    HasNewIntervalFactor: Boolean;
    DidTurn: Boolean;
    SnapMode: TXMovementMode;
    SnapUseOverride: Boolean;
    SnapPresetPhase: TXTrackPointAction;
    SnapPresetTransition: TXTrackPointActionState;
    SnapPrevPresetPhase: TXTrackPointAction;
    SnapSelectBySpeed: Boolean;
    SnapAnimationMode: Boolean;
    SkipKind: Byte;
    SnapUseSpeedScale: Boolean;
    SnapSpeedIndex: Integer;
    SnapSpeedScale: Single;
    SnapWorldGen: Cardinal;
    SnapWorld: TObject;
    SnapWidth, SnapHeight, SnapDepth: Integer;
    SnapSpeedOffset, SnapTraceDist: Single;
    SnapPoints: array[0..2] of record
      Position: TAffineVector;
      Flag: Byte;
    end;
    DirectTrace: TMoveTrace;
    SkipTargetIndex: Integer;
    SkipNewCurPos: TAffineVector;
    SnapPosX: Single;
    SnapPosY: Single;
    SnapPosZ: Single;
    SnapTargetX: Single;
    SnapTargetZ: Single;
    SnapLastStateTime: Double;
    SnapNewTime: Double;
    SnapCurrentIndex: Cardinal;
    SnapPtCount: Integer;
    SnapCurFrame: Integer;
    SnapGroupAlignIdx: Integer;
    SnapGroupCollectIdx: Integer;
    SnapTerrainGen: Cardinal;
    SnapPresetPos: Single;
    SnapMoveSpeed: Single;
    SnapSpeed, SnapFactor, SnapTurnSpeed, SnapArrivalRadius: Single;
    SnapDirectionCosine, SnapStateDistance: Single;
    SnapMoveRate, SnapTurnRate: Integer;
    SnapHasEndScript: Boolean;
    SnapRemainingDist: Single;
    SnapMovementTimeLeft: Single;
    SnapCurMove: TXTrackPointMoveInfo;
    SnapUp: TVector;
    SnapDir: TVector;
    SnapScale: TVector;
    NewPos: TAffineVector;
    TerrainY: Single;
    NewUp: TVector;
    NewRollAngle: Single;
    NewCachedDir: TAffineVector;
    NewCachedUp: TAffineVector;
    NewTimeLeft: Double;
    NewPresetPos: Single;
    NewRemainingDist: Single;
    NewGroupDist: Single;
    NewIntervalFactor: Single;
    LocalMatrix: TMatrix;
    AbsMatrix: TMatrix;
  end;

procedure PrepareMoveStepThreadSafe(
  TP: TXTrackPoint;
  const Times: TProgressTimes;
  TimeFactor: Single;
  TerrainObj: TObject;
  GroundRayCastCode: Pointer;
  SpacePart: TOSWBaseSceneObject;
  const ParentAbsMat: TMatrix;
  TerrainGen: Cardinal;
  out Prep: TMovePrepResult;
  AnimationMode: Boolean = True);

function TryApplyPreparedMove(
  TP: TXTrackPoint;
  const Times: TProgressTimes;
  const Prep: TMovePrepResult): Boolean;
{$ENDIF}
{$ENDIF}
var
  gTPAddTraceDist: Single = 0; // @addr $8FA5E8 @indirect $8FCAF8

implementation

uses XCastleCollection, XGameObject, XGroup, XMisc, XProject, XMath, XDateTimeManager, XAnimation, XRecordManager, XMap, XWorld, XTopology, {$IFNDEF FPC}XCollisionMask, {$ELSE}{$IFDEF LINUX}XCollisionMask, {$ENDIF}{$ENDIF}XTerrain{$IFDEF FPC}{$IFNDEF LINUX}, XHeightField, XTerrainData, XScriptPerfTelemetry{$ELSE}, OSWMisc{$ENDIF}{$ELSE}, OSWMisc{$ENDIF}, OSWApplicationFileIO;

var
  TurnGravity: Single = 9.8; // @addr $8FA5EC

var
  RecycledTrackPoints: TPersistentObjectList; // @addr $9051F4

function FastTPIntervalFactor: Single; {$IFDEF FPC}inline;{$ENDIF}
var
  Mgr: TXDateTimeManager;
  Spd, Norm: Single;
begin
  Mgr := ActiveManager;
  Spd := Mgr.FSpeedFactor;
  Norm := Mgr.FNormalSpeedFactor;
  if Spd = Norm then
    Result := 1.0
  else
  begin
    if Spd = 0 then Spd := 200.0;
    if Norm = 0 then Norm := 200.0;
    Result := Spd / Norm;
  end;
end;

{$IFDEF FPC}

function IsDist2DLessThan(DX, DZ, Radius: Single): Boolean; inline;
var
  DistSq, RadiusSq: Single;
begin
  if Radius <= 0 then
  begin
    Result := False;
    Exit;
  end;
  DistSq := Sqr(DX) + Sqr(DZ);
  RadiusSq := Radius * Radius;
  if DistSq > RadiusSq * 1.0001 then
    Result := False
  else if DistSq < RadiusSq * 0.9999 then
    Result := True
  else
    Result := System.Sqrt(DistSq) < Radius;
end;

function IsDist2DGreaterThan(DX, DZ, Radius: Single): Boolean; inline;
var
  DistSq, RadiusSq: Single;
begin
  DistSq := Sqr(DX) + Sqr(DZ);
  if Radius <= 0 then
  begin
    if Radius < 0 then Result := DistSq >= 0
    else Result := DistSq > 0;
    Exit;
  end;
  RadiusSq := Radius * Radius;
  if DistSq > RadiusSq * 1.0001 then
    Result := True
  else if DistSq < RadiusSq * 0.9999 then
    Result := False
  else
    Result := System.Sqrt(DistSq) > Radius;
end;

function IsDist2DGreaterThanZero(DX, DZ: Single): Boolean; inline;
begin
  Result := (Sqr(DX) + Sqr(DZ)) > 0;
end;

function RecalcMoveDistanceWithTarget(TP: TXTrackPoint): Single;
var
  Group: TXGroup;
  I, PtCount, AlignIdx, CollectIdx: Integer;
  PointsList: PPointerObjectList;
  Point, NextPoint: TXTrackPointPointInfo;
  OwnerPos: PAffineVector;
  Distance, TargetDist, RemDist, GrpDist: Single;
  CountGroupDistance: Boolean;
begin
  CountGroupDistance := True;
  RemDist := 0;
  GrpDist := 0;
  Group := TXGroup(TXGameObject(TP.FOwner).FGroup);
  OwnerPos := PAffineVector(@TP.FOwner.FPosition.FCoords);
  PtCount := TP.FPoints.Count;
  if (PtCount <= 0) or (TP.FCurrentIndex >= Cardinal(PtCount)) then
  begin
    if TP.FUseOverride then
    begin
      Distance := VectorDistance2D(TP.FOverridePosition, OwnerPos^);
      RemDist := Distance;
      GrpDist := Distance;
    end;
    TargetDist := VectorDistance2D(TP.FTargetPosition, OwnerPos^);
  end
  else
  begin
    PointsList := TP.FPoints.List;
    if Integer(TP.FCurrentIndex) <= PtCount - 2 then
    begin
      if Group <> nil then
      begin
        AlignIdx := Group.FAlignIndex;
        CollectIdx := Group.FCollectingIndex;
      end
      else
      begin
        AlignIdx := 0;
        CollectIdx := 0;
      end;
      Point := TXTrackPointPointInfo(PointsList^[Integer(TP.FCurrentIndex)]);
      for I := Integer(TP.FCurrentIndex) to PtCount - 2 do
      begin
        if (Point.GroupStep > 0) and (Group <> nil) then
        begin
          if Point.GroupStep >= AlignIdx then CountGroupDistance := False;
          if Point.GroupStep >= CollectIdx then
          begin
            if Point.GroupStep > CollectIdx then RemDist := 0;
            Break;
          end;
        end;
        NextPoint := TXTrackPointPointInfo(PointsList^[I + 1]);
        Distance := VectorDistance2D(NextPoint.Position, Point.Position);
        RemDist := RemDist + Distance;
        if CountGroupDistance then GrpDist := GrpDist + Distance;
        Point := NextPoint;
      end;
    end;
    TargetDist := VectorDistance2D(TP.FTargetPosition, OwnerPos^);
    if TP.FUseOverride then
      Distance := TargetDist + VectorDistance2D(TP.FOverridePosition, TXTrackPointPointInfo(PointsList^[Integer(TP.FCurrentIndex)]).Position)
    else
      Distance := TargetDist;
    RemDist := RemDist + Distance;
    GrpDist := GrpDist + Distance;
  end;
  TP.FRemainingDistance := RemDist;
  TP.FGroupDistance := GrpDist;
  Result := TargetDist;
end;

{$IFNDEF LINUX}
procedure ComputeVirtualDirReadOnly(Obj: TXGameObject; out CachedDir, CachedUp: TAffineVector); inline;
var
  Mat: TMatrix;
begin
  if not Obj.FDirectionCacheDirty then
  begin
    CachedDir := Obj.FCachedDirection;
    CachedUp := Obj.FCachedUp;
    Exit;
  end;
  SetVector(Mat[0], VectorCrossProduct(Obj.FUp.FCoords, Obj.FDirection.FCoords));
  SetVector(Mat[1], Obj.FUp.FCoords);
  SetVector(Mat[2], Obj.FDirection.FCoords);
  SetVector(Mat[3], 0, 0, 0, 0);
  Mat[0][3] := 0;
  Mat[1][3] := 0;
  Mat[2][3] := 0;
  Mat[3][3] := 0;
  NormalizeVector(Mat[0]);
  NormalizeVector(Mat[1]);
  NormalizeVector(Mat[2]);
  CachedDir := VectorTransform(Obj.FLocalDirection, Mat);
  CachedUp := VectorTransform(Obj.FLocalUp, Mat);
end;

procedure ComputeVirtualTurnReadOnly(
  const CurUp, CurDir: TVector;
  const LocalDir, LocalUp: TAffineVector;
  AngleDeg: Single;
  out NewUp: TVector;
  out NewRollAngle: Single;
  out NewCachedDir, NewCachedUp: TAffineVector);
var
  Rad: Single;
  RightVec: TVector;
  Mat: TMatrix;
begin
  Rad := DegToRad(AngleDeg);
  NewUp := VectorRotate(CurUp, CurDir, Rad);
  RightVec := VectorCrossProduct(CurDir, NewUp);
  NewRollAngle := -RadToDeg(OSWGeometry.ArcTan2(RightVec[1], VectorLength(RightVec[0], RightVec[2])));
  if RightVec[0] < 0 then
    if RightVec[1] < 0 then NewRollAngle := 180 - NewRollAngle
    else NewRollAngle := -180 - NewRollAngle;
  SetVector(Mat[0], VectorCrossProduct(NewUp, CurDir));
  SetVector(Mat[1], NewUp);
  SetVector(Mat[2], CurDir);
  SetVector(Mat[3], 0, 0, 0, 0);
  Mat[0][3] := 0;
  Mat[1][3] := 0;
  Mat[2][3] := 0;
  Mat[3][3] := 0;
  NormalizeVector(Mat[0]);
  NormalizeVector(Mat[1]);
  NormalizeVector(Mat[2]);
  NewCachedDir := VectorTransform(LocalDir, Mat);
  NewCachedUp := VectorTransform(LocalUp, Mat);
end;

function CheckCliffCacheReadOnly(HF: TXHeightField; CX, CY, MaxW2, MaxH2: Integer; out Ramped: Boolean): Boolean; inline;
var
  Lvl: ShortInt;
begin
  if (CX < 0) or (CY < 0) or (CX >= MaxW2) or (CY >= MaxH2) then
  begin
    Ramped := False;
    Result := True;
    Exit;
  end;
  Lvl := HF.CliffCache[CX, CY];
  if Lvl > -1 then
  begin
    Ramped := Boolean(Lvl);
    Result := True;
  end
  else
  begin
    Ramped := False;
    Result := False;
  end;
end;

function SafeReadOnlyRayCastGround(Terrain: TXTerrain; X, Z, Offset: Single; out OutY: Single): Boolean;
var
  TD: TXTerrainData;
  HF: TXHeightField;
  Y, WorldX, WorldY: Single;
  W, H, HalfW, HalfH, MaxW2, MaxH2: Integer;
  FloorX, FloorY, GridX, GridY, SubX, SubY, CornerX, CornerY: Integer;
  R0, R1, R2, R3, R4: Boolean;
  A, B, C: TAffineVector;
  Plane: TVector;
begin
  Result := False;
  if Terrain = nil then Exit;
  TD := Terrain.FTerrainData;
  HF := Terrain.FHeightField;
  if (TD = nil) or (HF = nil) then Exit;
  W := Terrain.FWidth;
  H := Terrain.FHeight;
  Y := Z;
  if (X < -W * 0.5) or (X > W * 0.5) or (Y < -H * 0.5) or (Y > H * 0.5) then
    Exit;
  MaxW2 := TD.Width * 2;
  MaxH2 := TD.Height * 2;
  if (Length(HF.CliffCache) < MaxW2) or (MaxW2 <= 0) or (Length(HF.CliffCache[0]) < MaxH2) then
    Exit;

  SubX := OSWGeometry.Floor(2 * X + W);
  SubY := OSWGeometry.Floor(2 * Y + H);
  if not CheckCliffCacheReadOnly(HF, SubX, SubY, MaxW2, MaxH2, R0) then Exit;
  if R0 then Exit;
  if not CheckCliffCacheReadOnly(HF, SubX - 2, SubY, MaxW2, MaxH2, R1) then Exit;
  if R1 then Exit;
  if not CheckCliffCacheReadOnly(HF, SubX + 2, SubY, MaxW2, MaxH2, R2) then Exit;
  if R2 then Exit;
  if not CheckCliffCacheReadOnly(HF, SubX, SubY - 2, MaxW2, MaxH2, R3) then Exit;
  if R3 then Exit;
  if not CheckCliffCacheReadOnly(HF, SubX, SubY + 2, MaxW2, MaxH2, R4) then Exit;
  if R4 then Exit;

  HalfW := W div 2;
  HalfH := H div 2;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  GridX := FloorX + HalfW;
  GridY := OSWGeometry.Floor(-Y) + HalfH;
  SetVector(A, FloorX + 1, TD.GetHeightData(GridX + 1, GridY), FloorY + 1);
  SetVector(B, FloorX, TD.GetHeightData(GridX, GridY + 1), FloorY);
  if X - FloorX > Y - FloorY then
    SetVector(C, FloorX + 1, TD.GetHeightData(GridX + 1, GridY + 1), FloorY)
  else
    SetVector(C, FloorX, TD.GetHeightData(GridX, GridY), FloorY + 1);

  Plane := PlaneMake(A, B, C);
  if Plane[1] = 0 then Exit;
  OutY := -(Plane[0] * X + Plane[2] * Y + Plane[3]) / Plane[1];

  WorldX := X + HalfW;
  WorldY := Y + HalfH;
  GridX := OSWGeometry.Trunc(WorldX);
  GridY := OSWGeometry.Trunc(WorldY);
  if WorldY - GridY > 0.5 then CornerY := 1 else CornerY := 0;
  if WorldX - GridX > 0.5 then CornerX := 1 else CornerX := 0;
  OutY := OutY + TD.GetCliffInf(GridX, GridY).Corners[CornerX, CornerY] + Offset;
  Result := True;
end;

procedure RecalcMoveDistanceReadOnly(
  TP: TXTrackPoint;
  const TestPos: TAffineVector;
  Group: TXGroup;
  out OutRemDist, OutGrpDist, OutTargetDist: Single);
var
  I, PtCount, AlignIdx, CollectIdx: Integer;
  PointsList: PPointerObjectList;
  Point, NextPoint: TXTrackPointPointInfo;
  Distance, RemDist, GrpDist: Single;
  CountGroupDistance: Boolean;
begin
  CountGroupDistance := True;
  RemDist := 0;
  GrpDist := 0;
  PtCount := TP.FPoints.Count;
  if (PtCount <= 0) or (TP.FCurrentIndex >= Cardinal(PtCount)) then
  begin
    if TP.FUseOverride then
    begin
      Distance := VectorDistance2D(TP.FOverridePosition, TestPos);
      RemDist := Distance;
      GrpDist := Distance;
    end;
    OutTargetDist := VectorDistance2D(TP.FTargetPosition, TestPos);
  end
  else
  begin
    PointsList := TP.FPoints.List;
    if Integer(TP.FCurrentIndex) <= PtCount - 2 then
    begin
      if Group <> nil then
      begin
        AlignIdx := Group.FAlignIndex;
        CollectIdx := Group.FCollectingIndex;
      end
      else
      begin
        AlignIdx := 0;
        CollectIdx := 0;
      end;
      Point := TXTrackPointPointInfo(PointsList^[Integer(TP.FCurrentIndex)]);
      for I := Integer(TP.FCurrentIndex) to PtCount - 2 do
      begin
        if (Point.GroupStep > 0) and (Group <> nil) then
        begin
          if Point.GroupStep >= AlignIdx then CountGroupDistance := False;
          if Point.GroupStep >= CollectIdx then
          begin
            if Point.GroupStep > CollectIdx then RemDist := 0;
            Break;
          end;
        end;
        NextPoint := TXTrackPointPointInfo(PointsList^[I + 1]);
        Distance := VectorDistance2D(NextPoint.Position, Point.Position);
        RemDist := RemDist + Distance;
        if CountGroupDistance then GrpDist := GrpDist + Distance;
        Point := NextPoint;
      end;
    end;
    OutTargetDist := VectorDistance2D(TP.FTargetPosition, TestPos);
    if TP.FUseOverride then
      Distance := OutTargetDist + VectorDistance2D(TP.FOverridePosition, TXTrackPointPointInfo(PointsList^[Integer(TP.FCurrentIndex)]).Position)
    else
      Distance := OutTargetDist;
    RemDist := RemDist + Distance;
    GrpDist := GrpDist + Distance;
  end;
  OutRemDist := RemDist;
  OutGrpDist := GrpDist;
end;

procedure PrepareMoveStepThreadSafe(
  TP: TXTrackPoint;
  const Times: TProgressTimes;
  TimeFactor: Single;
  TerrainObj: TObject;
  GroundRayCastCode: Pointer;
  SpacePart: TOSWBaseSceneObject;
  const ParentAbsMat: TMatrix;
  TerrainGen: Cardinal;
  out Prep: TMovePrepResult;
  AnimationMode: Boolean = True);
var
  OwnerObj: TXGameObject;
  Group: TXGroup;
  Preset: TXTrackPointPreset;
  CurMove: TXTrackPointMoveInfo;
  PtCount, CurGroupStep, StartFrame, EndFrame, FrameSpan, OrignInterval: Integer;
  Delta, TimeLeft, RateScale, Elapsed, TurnDelta: Double;
  OwnerPos, TargetDirection, Facing, WorldDirection, TurnOffset, LeftCenter, RightCenter: TAffineVector;
  CurCachedDir, CurCachedUp, PostPos: TAffineVector;
  Cosine, TurnRadius, LeftDistance, RightDistance, TurnSign, TurnAngle, TurnStep, Step, DistSq: Single;
  PreviousSpeed, AccelStart, AccelStop, MoveTime, PeakSpeed, AccelDistance, StopDistance: Single;
  AccelTime, StopTime, CruiseDistance, CruiseTime, RequiredTime, MoveDistance, Distance: Single;
  AnimationTime, RemainingAnimation, PostDist, ArrivalRadius, FinalY, OffsetY: Single;
  DoInstantTurn, IsAtCollectOrEnd, HasAutoExt, HasGroundRC: Boolean;
  LeftVec: TVector;
  GroundM: TMethod;
  WorldObj: TXWorld;
  SkipPrioIdx, SkipI, SkipTargetIdx: Integer;
  SkipCurPt, SkipNextPt: TXTrackPointPointInfo;
  SkipPtsList: PPointerObjectList;
  SkipCurPos, SkipNextPos, SkipDir, SkipA, SkipB: TAffineVector;
  SkipDist, SkipTotal, SkipInvLen: Single;
  SkipKeep, SkipBlocked: Boolean;
begin
  Prep.Kind := MOVE_PREP_NONE;
  Prep.HasTerrainY := 0;
  Prep.HasLocalMatrix := 0;
  Prep.HasAbsMatrix := 0;
  Prep.SkipKind := SKIP_PREP_NONE;
  Prep.SnapUseSpeedScale := False;
  Prep.SnapSpeedIndex := 0;
  Prep.SnapSpeedScale := 0;
  Prep.SnapWorldGen := 0;
  Prep.SnapWorld := nil;
  Prep.DirectTrace.Count := 0;
  Prep.SkipTargetIndex := 0;
  if (TP = nil) or (TP.FOwner = nil) then Exit;
  OwnerObj := TXGameObject(TP.FOwner);
  if (not OwnerObj.FActive) or (Times.NewTime <= OwnerObj.FLastStateTime) or
     (TP.FMode = mmNone) or (TP.FFormationIndex >= 0) or
     (ocCollision in OwnerObj.FChanges) then
  begin
    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(0);
    Exit;
  end;
  if (TP.FMoveRate <= 0) or (TP.FTurnRate <= 0) then
  begin
    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(1);
    Exit;
  end;

  PtCount := TP.FPoints.Count;
  if not (((PtCount > 0) and (TP.FCurrentIndex < Cardinal(PtCount))) or TP.FUseOverride) then
  begin
    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(1);
    Exit;
  end;

  Delta := Times.NewTime - OwnerObj.FLastStateTime;
  TimeLeft := Delta + TP.FMovementTimeLeft;
  if TimeLeft <= XMath.Epsilon then
  begin
    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(1);
    Exit;
  end;

  OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
  Group := TXGroup(OwnerObj.FGroup);

  { Populate validation snapshot }
  Prep.SnapMode := TP.FMode;
  Prep.SnapUseOverride := TP.FUseOverride;
  Prep.SnapPosX := OwnerPos[0];
  Prep.SnapPosY := OwnerPos[1];
  Prep.SnapPosZ := OwnerPos[2];
  Prep.SnapTargetX := TP.FTargetPosition[0];
  Prep.SnapTargetZ := TP.FTargetPosition[2];
  Prep.SnapLastStateTime := OwnerObj.FLastStateTime;
  Prep.SnapNewTime := Times.NewTime;
  Prep.SnapCurrentIndex := TP.FCurrentIndex;
  Prep.SnapPtCount := PtCount;
  Prep.SnapSpeed := TP.FSpeed;
  Prep.SnapFactor := TimeFactor;
  Prep.SnapMoveRate := TP.FMoveRate;
  Prep.SnapTurnRate := TP.FTurnRate;
  Prep.SnapTurnSpeed := TP.FTurnSpeed;
  Prep.SnapArrivalRadius := TP.FArrivalRadius;
  Prep.SnapStateDistance := TP.FStateDistance;
  Prep.SnapHasEndScript := TP.FEndScript <> '';
  Prep.SnapDirectionCosine := TP.FDirectionCosine;
  Prep.SnapMovementTimeLeft := TP.FMovementTimeLeft;
  Prep.SnapUp := OwnerObj.FUp.FCoords;
  Prep.SnapDir := OwnerObj.FDirection.FCoords;
  Prep.SnapScale := OwnerObj.FScale.FCoords;
  Prep.SnapTerrainGen := TerrainGen;

  Preset := TP.FPreset;
  if (Preset = nil) or (Preset.Moves = nil) or (Preset.Moves.Count <= 0) then
  begin
    { --- DoMoveNormal single-step read-only precomputation --- }
    if TP.FTurnSpeed = 0 then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(3);
      Exit;
    end;

    TargetDirection[0] := TP.FTargetPosition[0] - OwnerPos[0];
    TargetDirection[1] := 0;
    TargetDirection[2] := TP.FTargetPosition[2] - OwnerPos[2];
    ComputeVirtualDirReadOnly(OwnerObj, CurCachedDir, CurCachedUp);
    WorldDirection := CurCachedDir;
    WorldDirection[1] := 0;
    Facing := WorldDirection;
    NormalizeVector(Facing);
    if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
    Cosine := ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1);

    DoInstantTurn := True;
    if Cosine < TP.FDirectionCosine then
    begin
      TurnRadius := (TP.FSpeed / TP.FMoveRate) / (DegToRad(TP.FTurnSpeed) / TP.FTurnRate);
      TurnOffset := VectorRotateAroundY(WorldDirection, Pi / 2);
      TurnOffset := VectorScale(TurnOffset, TurnRadius);
      LeftCenter[0] := OwnerPos[0] + TurnOffset[0];
      LeftCenter[1] := 0;
      LeftCenter[2] := OwnerPos[2] + TurnOffset[2];
      LeftDistance := VectorDistance2D(TP.FTargetPosition, LeftCenter) - TP.FArrivalRadius;
      if LeftDistance >= TurnRadius then
      begin
        RightCenter[0] := OwnerPos[0] - TurnOffset[0];
        RightCenter[1] := 0;
        RightCenter[2] := OwnerPos[2] - TurnOffset[2];
        RightDistance := VectorDistance2D(TP.FTargetPosition, RightCenter) - TP.FArrivalRadius;
        if RightDistance >= TurnRadius then
          DoInstantTurn := False;
      end;
    end;

    if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
      TurnSign := 1
    else
      TurnSign := -1;

    TurnAngle := RadToDeg(ArcCos(Cosine));
    if not DoInstantTurn then
    begin
      TurnStep := (TimeLeft * 1000) * TimeFactor * TP.FTurnSpeed / TP.FTurnRate;
      if TurnStep < TurnAngle then
        TurnAngle := TurnStep;
    end;

    if (TurnAngle = 0) and (not OwnerObj.FDirectionCacheDirty) then
    begin
      Prep.DidTurn := False;
      Prep.NewUp := OwnerObj.FUp.FCoords;
      Prep.NewRollAngle := OwnerObj.FRotation.FCoords[2];
      Prep.NewCachedDir := CurCachedDir;
      Prep.NewCachedUp := CurCachedUp;
    end
    else
    begin
      Prep.DidTurn := True;
      ComputeVirtualTurnReadOnly(
        OwnerObj.FUp.FCoords, OwnerObj.FDirection.FCoords,
        OwnerObj.FLocalDirection, OwnerObj.FLocalUp,
        TurnAngle * TurnSign,
        Prep.NewUp, Prep.NewRollAngle, Prep.NewCachedDir, Prep.NewCachedUp);
    end;

    Step := (TimeLeft * 1000) * TimeFactor * TP.FSpeed / TP.FMoveRate;
    DistSq := Sqr(OwnerPos[0] - TP.FTargetPosition[0]) + Sqr(OwnerPos[2] - TP.FTargetPosition[2]);
    if (Step > 0) and (DistSq <= Step * Step * 1.0001) and (System.Sqrt(DistSq) < Step) then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(4);
      Exit; { Waypoint reached: let main thread handle arrival/script }
    end;

    Prep.NewTimeLeft := 0;
    PostPos := VectorCombine(OwnerPos, Prep.NewCachedDir, Step);
    PostDist := System.Sqrt(Sqr(TP.FTargetPosition[0] - PostPos[0]) + Sqr(TP.FTargetPosition[2] - PostPos[2]));
    if (PostDist <= TP.FArrivalRadius) or
       ((PostDist <= TP.FStateDistance) and (not TP.FUseOverride) and (TP.FEndScript <> '')) then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(4);
      Exit;
    end;

    Prep.NewPos := PostPos;
    Prep.Kind := MOVE_PREP_NORMAL;

    { Thread-safe CheckSkipPoints precomputation across worker threads }
    Prep.SnapUseSpeedScale := TP.FUseSpeedScale;
    if TP.FUseSpeedScale then
    begin
      SkipPrioIdx := TP.FSpeedIndex;
      Prep.SnapSpeedIndex := SkipPrioIdx;
      Prep.SnapSpeedScale := TP.FSpeedScale;
      if (gProject <> nil) and (gProject.FMap <> nil) and (gProject.FMap.FWorld <> nil) then
      begin
        WorldObj := gProject.FMap.FWorld;
        Prep.SnapWorldGen := WorldObj.FWorldMutationGen;
        Prep.SnapWorld := WorldObj;
        Prep.SnapWidth := WorldObj.Width;
        Prep.SnapHeight := WorldObj.Height;
        Prep.SnapSpeedOffset := TP.FSpeedOffset;
        Prep.SnapTraceDist := gTPAddTraceDist;
        Prep.SkipKind := SKIP_PREP_FALLBACK;
        if (SkipPrioIdx >= 0) and (SkipPrioIdx <= High(WorldObj.FPriorityLevels)) and
           (TP.FCurrentIndex < Cardinal(PtCount)) and
           (PtCount - Integer(TP.FCurrentIndex) <= Length(Prep.SnapPoints)) then
        begin
          Prep.SnapDepth := Length(WorldObj.FPriorityLevels[SkipPrioIdx].Blocks);
          SkipPtsList := TP.FPoints.List;
          for SkipI := 0 to PtCount - 1 - Integer(TP.FCurrentIndex) do
          begin
            SkipNextPt := TXTrackPointPointInfo(SkipPtsList^[Integer(TP.FCurrentIndex) + SkipI]);
            Prep.SnapPoints[SkipI].Flag := SkipNextPt.Flag;
            Prep.SnapPoints[SkipI].Position := SkipNextPt.Position;
          end;
          SkipCurPt := TXTrackPointPointInfo(SkipPtsList^[Integer(TP.FCurrentIndex)]);
          if SkipCurPt.Flag <> 0 then
            Prep.SkipKind := SKIP_PREP_NONE
          else
          begin
            SkipCurPos := SkipCurPt.Position;
            if not TestPositionWithWorldThreadSafe(WorldObj, WorldObj.FPriorityProbe, PostPos,
              WorldObj.FPriorityLevels[SkipPrioIdx].Priority,
              WorldObj.FPriorityLevels[SkipPrioIdx].Comparison) then
            begin
              Prep.SkipKind := SKIP_PREP_FALLBACK;
            end
            else if (TP.FSpeedScale = 0) or (PtCount - 1 = Integer(TP.FCurrentIndex)) then
            begin
              if not IsDist2DGreaterThanZero(PostPos[0] - SkipCurPos[0], PostPos[2] - SkipCurPos[2]) then
                Prep.SkipKind := SKIP_PREP_FALLBACK
              else if not TraceLineQuadTreeThreadSafe(WorldObj, WorldObj.FPriorityProbe, SkipPrioIdx, PostPos, SkipCurPos, @Prep.DirectTrace) then
                Prep.SkipKind := SKIP_PREP_FALLBACK
              else
              begin
                SkipBlocked := False;
                if (gTPAddTraceDist > 0) and (Integer(TP.FCurrentIndex) < PtCount - 1) then
                begin
                  SkipTotal := 0;
                  for SkipI := Integer(TP.FCurrentIndex) to PtCount - 2 do
                  begin
                    SkipA := TXTrackPointPointInfo(SkipPtsList^[SkipI]).Position;
                    SkipB := TXTrackPointPointInfo(SkipPtsList^[SkipI + 1]).Position;
                    SkipDist := VectorDistance2D(SkipA, SkipB);
                    if SkipDist + SkipTotal < gTPAddTraceDist then
                    begin
                      if (SkipDist > 0) and
                         (not TraceLineQuadTreeThreadSafe(WorldObj, WorldObj.FPriorityProbe, SkipPrioIdx, SkipA, SkipB)) then
                      begin
                        SkipBlocked := True;
                        Break;
                      end;
                      SkipTotal := SkipDist + SkipTotal;
                    end
                    else
                    begin
                      if SkipDist > 0 then
                      begin
                        SkipDir[0] := SkipB[0] - SkipA[0];
                        SkipDir[1] := 0;
                        SkipDir[2] := SkipB[2] - SkipA[2];
                        SkipInvLen := 1.0 / SkipDist;
                        SkipDir[0] := SkipDir[0] * SkipInvLen;
                        SkipDir[2] := SkipDir[2] * SkipInvLen;
                        SkipDist := gTPAddTraceDist - SkipTotal;
                        if SkipDist > 0 then
                        begin
                          SkipB := VectorCombine(SkipA, SkipDir, SkipDist);
                          if not TraceLineQuadTreeThreadSafe(WorldObj, WorldObj.FPriorityProbe, SkipPrioIdx, SkipA, SkipB) then
                            SkipBlocked := True;
                        end;
                      end;
                      Break;
                    end;
                  end;
                end;
                if SkipBlocked then
                  Prep.SkipKind := SKIP_PREP_FALLBACK
                else
                  Prep.SkipKind := SKIP_PREP_SET_SPEED1;
              end;
            end
            else if TP.FSpeedScale < 1 then
            begin
              SkipDir := VectorSubtract(TXTrackPointPointInfo(SkipPtsList^[Integer(TP.FCurrentIndex) + 1]).Position, SkipCurPos);
              ScaleVector(SkipDir, TP.FSpeedScale);
              if IsDist2DGreaterThan(SkipDir[0], SkipDir[2], TP.FSpeedOffset) then
              begin
                SkipNextPos := VectorAdd(SkipCurPos, SkipDir);
                if TraceLineQuadTreeThreadSafe(WorldObj, WorldObj.FPriorityProbe, SkipPrioIdx, PostPos, SkipNextPos) then
                begin
                  Prep.SkipKind := SKIP_PREP_UPDATE_CUR_POS;
                  Prep.SkipNewCurPos := SkipNextPos;
                end
                else
                  Prep.SkipKind := SKIP_PREP_HALF_SPEED;
              end
              else
                Prep.SkipKind := SKIP_PREP_SET_SPEED0;
            end
            else
            begin
              SkipKeep := False;
              SkipTargetIdx := Integer(TP.FCurrentIndex);
              for SkipI := Integer(TP.FCurrentIndex) + 1 to PtCount - 1 do
              begin
                SkipNextPt := TXTrackPointPointInfo(SkipPtsList^[SkipI]);
                if SkipNextPt.Flag <> 0 then Break;
                SkipNextPos := SkipNextPt.Position;
                if not TraceLineQuadTreeThreadSafe(WorldObj, WorldObj.FPriorityProbe, SkipPrioIdx, PostPos, SkipNextPos) then
                begin
                  if SkipI = Integer(TP.FCurrentIndex) + 1 then
                    Prep.SkipKind := SKIP_PREP_HALF_SPEED
                  else
                  begin
                    Prep.SkipKind := SKIP_PREP_SET_INDEX;
                    Prep.SkipTargetIndex := SkipTargetIdx;
                  end;
                  SkipKeep := True;
                  Break;
                end;
                SkipTargetIdx := SkipI;
              end;
              if not SkipKeep then
              begin
                if SkipTargetIdx > Integer(TP.FCurrentIndex) then
                begin
                  Prep.SkipKind := SKIP_PREP_SET_INDEX;
                  Prep.SkipTargetIndex := SkipTargetIdx;
                end
                else
                  Prep.SkipKind := SKIP_PREP_SET_SPEED0;
              end;
            end;
          end;
        end;
      end
      else
        Prep.SkipKind := SKIP_PREP_FALLBACK;
    end;

    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(10);
  end
  else
  begin
    { --- DoMovePreset (tpaMove / tpasProgress steady-move) single-step read-only precomputation --- }
    if (TP.FPresetPhase <> tpaMove) or (TP.FPreviousPresetPhase <> tpaMove) or
       (TP.FPresetTransition <> tpasProgress) then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(5);
      Exit;
    end;
    if TP.FMoveSpeed <> TP.FSpeed then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(6);
      Exit;
    end;
    CurMove := TP.FCurrentMove;
    if (CurMove = nil) or (CurMove.AccelStart <= 0) or (CurMove.AccelStop <= 0) or (CurMove.MinSpeed <= 0) or
       (OwnerObj.FActor = nil) or (OwnerObj.FActor.FMasterObject = nil) or (TP.FMoveSpeed <= 0) then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(7);
      Exit;
    end;

    Prep.SnapPresetPhase := TP.FPresetPhase;
    Prep.SnapPresetTransition := TP.FPresetTransition;
    Prep.SnapPrevPresetPhase := TP.FPreviousPresetPhase;
    Prep.SnapSelectBySpeed := TP.FSelectBySpeed;
    Prep.SnapCurFrame := OwnerObj.FActor.FCurrentFrame;
    Prep.SnapPresetPos := TP.FPresetPosition;
    Prep.SnapMoveSpeed := TP.FMoveSpeed;
    Prep.SnapRemainingDist := TP.FRemainingDistance;
    Prep.SnapCurMove := CurMove;
    if Group <> nil then
    begin
      Prep.SnapGroupAlignIdx := Group.FAlignIndex;
      Prep.SnapGroupCollectIdx := Group.FCollectingIndex;
    end
    else
    begin
      Prep.SnapGroupAlignIdx := 0;
      Prep.SnapGroupCollectIdx := 0;
    end;

    PreviousSpeed := TP.FPresetPosition;
    AccelStart := CurMove.AccelStart;
    AccelStop := CurMove.AccelStop;
    RateScale := TimeFactor * 1000 / TP.FMoveRate;
    MoveTime := RateScale * TimeLeft;
    PeakSpeed := TP.FMoveSpeed;
    AccelDistance := (PeakSpeed * PeakSpeed - PreviousSpeed * PreviousSpeed) / (2 * AccelStart);
    StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
    if AccelDistance + StopDistance < TP.FRemainingDistance then
    begin
      AccelTime := (PeakSpeed - PreviousSpeed) / AccelStart;
      StopTime := PeakSpeed / AccelStop;
      CruiseDistance := TP.FRemainingDistance - AccelDistance - StopDistance;
      CruiseTime := CruiseDistance / PeakSpeed;
      RequiredTime := AccelTime + CruiseTime + StopTime;
    end
    else
    begin
      PeakSpeed := Sqrt((TP.FRemainingDistance * 2 * AccelStart * AccelStop +
        AccelStop * PreviousSpeed * PreviousSpeed) / (AccelStart + AccelStop));
      AccelTime := (PeakSpeed - PreviousSpeed) / AccelStart;
      StopTime := PeakSpeed / AccelStop;
      StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
      RequiredTime := AccelTime + StopTime;
    end;

    Prep.NextPresetPhase := TP.FPreviousPresetPhase;
    if StopDistance >= TP.FRemainingDistance then
    begin
      Prep.NewPresetPos := PreviousSpeed - AccelStop * MoveTime;
      if Prep.NewPresetPos < 0 then
      begin
        MoveTime := PreviousSpeed / AccelStop;
        Prep.NewPresetPos := 0;
        Prep.NextPresetPhase := tpaSolve;
      end;
      MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStop * MoveTime * MoveTime;
    end
    else if PreviousSpeed < TP.FMoveSpeed then
    begin
      Prep.NewPresetPos := AccelStart * MoveTime + PreviousSpeed;
      if Prep.NewPresetPos > TP.FMoveSpeed then
      begin
        MoveTime := (TP.FMoveSpeed - PreviousSpeed) / AccelStart;
        Prep.NewPresetPos := TP.FMoveSpeed;
      end;
      MoveDistance := PreviousSpeed * MoveTime + 0.5 * AccelStart * MoveTime * MoveTime;
    end
    else if PreviousSpeed > TP.FMoveSpeed then
    begin
      Prep.NewPresetPos := PreviousSpeed - AccelStart * MoveTime;
      if Prep.NewPresetPos < TP.FMoveSpeed then
      begin
        MoveTime := (PreviousSpeed - TP.FMoveSpeed) / AccelStart;
        Prep.NewPresetPos := TP.FMoveSpeed;
      end;
      MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStart * MoveTime * MoveTime;
    end
    else
    begin
      Prep.NewPresetPos := TP.FMoveSpeed;
      MoveDistance := Prep.NewPresetPos * MoveTime;
    end;

    Elapsed := MoveTime / RateScale;
    Prep.NewTimeLeft := TimeLeft - Elapsed;
    if Prep.NewTimeLeft > XMath.Epsilon then
      Exit; { Multi-iteration tick: let main thread run full while loop }

    TargetDirection[0] := TP.FTargetPosition[0] - OwnerPos[0];
    TargetDirection[1] := 0;
    TargetDirection[2] := TP.FTargetPosition[2] - OwnerPos[2];
    Distance := VectorLengthXZ(TargetDirection);

    ComputeVirtualDirReadOnly(OwnerObj, CurCachedDir, CurCachedUp);
    if Distance > CurMove.TurnRadius then
    begin
      Facing := CurCachedDir;
      Facing[1] := 0;
      NormalizeVector(Facing);
      if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        TurnSign := 1
      else
        TurnSign := -1;
      TurnDelta := (CurMove.TurnRadius / Distance + 1) * Elapsed;
      TurnAngle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1)));
      TurnStep := (TurnDelta * 1000) * TimeFactor * TP.FTurnSpeed / TP.FTurnRate;
      if TurnStep < TurnAngle then
        TurnAngle := TurnStep;
      if (TurnAngle = 0) and (not OwnerObj.FDirectionCacheDirty) then
      begin
        Prep.DidTurn := False;
        Prep.NewUp := OwnerObj.FUp.FCoords;
        Prep.NewRollAngle := OwnerObj.FRotation.FCoords[2];
        Prep.NewCachedDir := CurCachedDir;
        Prep.NewCachedUp := CurCachedUp;
      end
      else
      begin
        Prep.DidTurn := True;
        ComputeVirtualTurnReadOnly(
          OwnerObj.FUp.FCoords, OwnerObj.FDirection.FCoords,
          OwnerObj.FLocalDirection, OwnerObj.FLocalUp,
          TurnAngle * TurnSign,
          Prep.NewUp, Prep.NewRollAngle, Prep.NewCachedDir, Prep.NewCachedUp);
      end;
      { Restore original TargetDirection in case it was replaced with Facing }
      TargetDirection[0] := TP.FTargetPosition[0] - OwnerPos[0];
      TargetDirection[1] := 0;
      TargetDirection[2] := TP.FTargetPosition[2] - OwnerPos[2];
    end
    else
    begin
      Prep.DidTurn := False;
      Prep.NewUp := OwnerObj.FUp.FCoords;
      Prep.NewRollAngle := OwnerObj.FRotation.FCoords[2];
      Prep.NewCachedDir := CurCachedDir;
      Prep.NewCachedUp := CurCachedUp;
    end;

    Prep.SnapAnimationMode := AnimationMode;
    if Distance <= MoveDistance then
      PostPos := TP.FTargetPosition
    else if AnimationMode or (Distance < CurMove.TurnRadius) then
      PostPos := VectorCombine(OwnerPos, TargetDirection, MoveDistance / Distance)
    else
      PostPos := VectorCombine(OwnerPos, Prep.NewCachedDir, MoveDistance);

    { Animation speed factor computation }
    Prep.NextSelectBySpeed := TP.FSelectBySpeed;
    Prep.HasNewIntervalFactor := TP.FSelectBySpeed;
    Prep.NewIntervalFactor := 1.0;
    StartFrame := OwnerObj.FActor.AnimationStartFrame;
    EndFrame := OwnerObj.FActor.AnimationEndFrame;
    FrameSpan := EndFrame - StartFrame;
    OrignInterval := OwnerObj.FActor.FMasterObject.FOrignInterval;
    AnimationTime := FrameSpan;
    AnimationTime := (AnimationTime * 2) * OrignInterval / 1000;
    if AnimationTime <= RequiredTime then
      Prep.NextSelectBySpeed := True;
    if Prep.NextSelectBySpeed then
    begin
      RemainingAnimation := EndFrame - OwnerObj.FActor.FCurrentFrame;
      if (FrameSpan div 2) >= RemainingAnimation then
        RemainingAnimation := EndFrame + RemainingAnimation - StartFrame;
      RemainingAnimation := RemainingAnimation * OrignInterval / 1000;
      AnimationTime := FrameSpan;
      AnimationTime := (1.6 * AnimationTime) * OrignInterval / 1000;
      if (RemainingAnimation <= RequiredTime) and (AnimationTime >= RequiredTime) then
      begin
        if RequiredTime <= 0 then Exit;
        Prep.NewIntervalFactor := RemainingAnimation / RequiredTime;
        Prep.NextSelectBySpeed := False;
        Prep.HasNewIntervalFactor := True;
      end
      else
      begin
        RemainingAnimation := Prep.NewPresetPos / CurMove.MinSpeed;
        if RemainingAnimation < CurMove.IntervalMin then
          RemainingAnimation := CurMove.IntervalMin
        else if RemainingAnimation > CurMove.IntervalMax then
          RemainingAnimation := CurMove.IntervalMax;
        Prep.NewIntervalFactor := RemainingAnimation;
        Prep.HasNewIntervalFactor := True;
      end;
    end;

    RecalcMoveDistanceReadOnly(TP, PostPos, Group, Prep.NewRemainingDist, Prep.NewGroupDist, PostDist);
    if (Group <> nil) and (PtCount > 0) and (TP.FCurrentIndex < Cardinal(PtCount)) then
    begin
      CurGroupStep := TXTrackPointPointInfo(TP.FPoints.List^[Integer(TP.FCurrentIndex)]).GroupStep;
      IsAtCollectOrEnd := (CurGroupStep = Group.FCollectingIndex) or (Cardinal(PtCount - 1) = TP.FCurrentIndex);
    end
    else
      IsAtCollectOrEnd := True;

    if (Group = nil) or IsAtCollectOrEnd then
      ArrivalRadius := XMath.Epsilon
    else
      ArrivalRadius := TP.FArrivalRadius;

    if (PostDist < ArrivalRadius) and (TP.FUseOverride or (Group = nil) or not IsAtCollectOrEnd) then
    begin
      if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(8);
      Exit; { Waypoint switch: let main thread call DoMovePresetSwitchPoint }
    end;

    Prep.NewPos := PostPos;
    Prep.Kind := MOVE_PREP_PRESET_MOVE;
    if gScriptPerfCaptureActive then ScriptPerfRecordMovePrepReject(11);
  end;

  { --- Read-only terrain height & pre-baked Local/Absolute matrix --- }
  HasAutoExt := (OwnerObj.FObjectData <> nil) and (OwnerObj.FObjectData.FOffset <> nil) and
                OwnerObj.FObjectData.FOffset.FAutoExt;
  HasGroundRC := Assigned(OwnerObj.FGroundHeight) and (not TP.FUseTurnPosition);
  FinalY := Prep.NewPos[1];

  if HasGroundRC then
  begin
    GroundM := TMethod(OwnerObj.FGroundHeight);
    if (not HasAutoExt) and (TerrainObj <> nil) and
       (GroundM.Code = GroundRayCastCode) and
       (GroundM.Data = TerrainObj) and
       (OwnerObj.FHeightCollisionCount = 0) and
       ((OwnerObj.FGroupValue = 0) or (not OwnerObj.GetBVTestEnabled)) and
       (OwnerObj.FObjectData <> nil) and (OwnerObj.FObjectData.FOffset <> nil) then
    begin
      OffsetY := OwnerObj.FObjectData.FOffset.FOffset[1];
      if SafeReadOnlyRayCastGround(TXTerrain(TerrainObj), Prep.NewPos[0], Prep.NewPos[2], OffsetY, FinalY) then
      begin
        Prep.TerrainY := FinalY;
        Prep.HasTerrainY := 1;
      end;
    end;
  end;

  if (not HasAutoExt) and ((not HasGroundRC) or (Prep.HasTerrainY = 1)) then
  begin
    LeftVec := VectorCrossProduct(Prep.NewUp, OwnerObj.FDirection.FCoords);
    VectorScale(LeftVec, OwnerObj.FScale.FCoords[0], Prep.LocalMatrix[0]);
    VectorScale(Prep.NewUp, OwnerObj.FScale.FCoords[1], Prep.LocalMatrix[1]);
    VectorScale(OwnerObj.FDirection.FCoords, OwnerObj.FScale.FCoords[2], Prep.LocalMatrix[2]);
    Prep.LocalMatrix[3][0] := Prep.NewPos[0];
    Prep.LocalMatrix[3][1] := FinalY;
    Prep.LocalMatrix[3][2] := Prep.NewPos[2];
    Prep.LocalMatrix[3][3] := 1.0;
    Prep.HasLocalMatrix := 1;

    if (OwnerObj.FAbsoluteMatrix <> nil) and (not (osIdentityMatrix in OwnerObj.ObjectStyle)) then
    begin
      if (OwnerObj.FParent = nil) or (OwnerObj.FParent.ClassType = TOSWSceneRootObject) then
      begin
        Prep.AbsMatrix := Prep.LocalMatrix;
        Prep.HasAbsMatrix := 1;
      end
      else if (SpacePart <> nil) and (OwnerObj.FParent = SpacePart) then
      begin
        MatrixMultiply(Prep.LocalMatrix, ParentAbsMat, Prep.AbsMatrix);
        Prep.HasAbsMatrix := 1;
      end;
    end;
  end;
end;

function SkipInputsMatch(TP: TXTrackPoint; Grid: TXWorld; const Prep: TMovePrepResult): Boolean; inline;
var
  I, Remaining: Integer;
  Point: TXTrackPointPointInfo;
begin
  Result := False;
  if (Grid = nil) or (Grid <> Prep.SnapWorld) or (Grid.Width <> Prep.SnapWidth) or
     (Grid.Height <> Prep.SnapHeight) or
     (Cardinal(TP.FSpeedIndex) >= Cardinal(Length(Grid.FPriorityLevels))) or
     (Length(Grid.FPriorityLevels[TP.FSpeedIndex].Blocks) <> Prep.SnapDepth) or
     (TP.FSpeedOffset <> Prep.SnapSpeedOffset) or (gTPAddTraceDist <> Prep.SnapTraceDist) then Exit;
  Remaining := TP.FPoints.Count - Integer(TP.FCurrentIndex);
  if (Remaining <= 0) or (Remaining > Length(Prep.SnapPoints)) then Exit;
  for I := 0 to Remaining - 1 do
  begin
    Point := TXTrackPointPointInfo(TP.FPoints.List^[Integer(TP.FCurrentIndex) + I]);
    if (Point.Flag <> Prep.SnapPoints[I].Flag) or
       (not VectorEquals(Point.Position, Prep.SnapPoints[I].Position)) then Exit;
  end;
  Result := True;
end;

function CanReuseDirectTrace(TP: TXTrackPoint; Grid: TXWorld; const Prep: TMovePrepResult): Boolean; inline;
begin
  { Only a successful single-segment trace has a complete read set. The
    initial position probe uses different rounding at cell boundaries. }
  Result := False;
  if (Prep.SkipKind <> SKIP_PREP_SET_SPEED1) or (Prep.DirectTrace.Count <= 0) or
     (Integer(TP.FCurrentIndex) <> TP.FPoints.Count - 1) then Exit;
  with Grid.FPriorityLevels[TP.FSpeedIndex] do
    Result := TestPositionWithWorldThreadSafe(Grid, Grid.FPriorityProbe, Prep.NewPos, Priority, Comparison)
      and MoveTraceStillClear(Grid, TP.FSpeedIndex, Prep.DirectTrace);
end;

function TryApplyPreparedMove(
  TP: TXTrackPoint;
  const Times: TProgressTimes;
  const Prep: TMovePrepResult): Boolean;
var
  OwnerObj: TXGameObject;
  Group: TXGroup;
  Preset: TXTrackPointPreset;
  Flagman: TXGameObject;
  FlagmanMove: TXTrackPoint;
  FlagmanStopped: Boolean;
  PerfStart: Int64;
  RecalcSlot: Integer;
  CanReuseSkip, CanReuseTransform: Boolean;
begin
  Result := False;
  if (Prep.Kind = MOVE_PREP_NONE) or (TP = nil) or (TP.FOwner = nil) then Exit;
  OwnerObj := TXGameObject(TP.FOwner);

  { O(1) validation against any mutation since Pre-Pass }
  if (not OwnerObj.FActive) or
     (OwnerObj.FLastStateTime <> Prep.SnapLastStateTime) or
     (Times.NewTime <> Prep.SnapNewTime) or
     (TP.FFormationIndex >= 0) or
     ((Prep.Kind = MOVE_PREP_PRESET_MOVE) and (TP.FAnimationMode <> Prep.SnapAnimationMode)) or
     (TP.FMode <> Prep.SnapMode) or
     (TP.FUseOverride <> Prep.SnapUseOverride) or
     (TP.FCurrentIndex <> Prep.SnapCurrentIndex) or
     (TP.FPoints.Count <> Prep.SnapPtCount) or
     (TP.FSpeed <> Prep.SnapSpeed) or (FastTPIntervalFactor <> Prep.SnapFactor) or
     (TP.FMoveRate <> Prep.SnapMoveRate) or (TP.FTurnRate <> Prep.SnapTurnRate) or
     (TP.FTurnSpeed <> Prep.SnapTurnSpeed) or (TP.FArrivalRadius <> Prep.SnapArrivalRadius) or
     (TP.FDirectionCosine <> Prep.SnapDirectionCosine) or
     (TP.FStateDistance <> Prep.SnapStateDistance) or
     ((TP.FEndScript <> '') <> Prep.SnapHasEndScript) or
     (TP.FMovementTimeLeft <> Prep.SnapMovementTimeLeft) or
     (ocCollision in OwnerObj.FChanges) or
     (OwnerObj.FPosition.FCoords[0] <> Prep.SnapPosX) or
     (OwnerObj.FPosition.FCoords[1] <> Prep.SnapPosY) or
     (OwnerObj.FPosition.FCoords[2] <> Prep.SnapPosZ) or
     (TP.FTargetPosition[0] <> Prep.SnapTargetX) or
     (TP.FTargetPosition[2] <> Prep.SnapTargetZ) or
     (OwnerObj.FUp.FCoords[0] <> Prep.SnapUp[0]) or
     (OwnerObj.FUp.FCoords[1] <> Prep.SnapUp[1]) or
     (OwnerObj.FUp.FCoords[2] <> Prep.SnapUp[2]) or
     (OwnerObj.FDirection.FCoords[0] <> Prep.SnapDir[0]) or
     (OwnerObj.FDirection.FCoords[1] <> Prep.SnapDir[1]) or
     (OwnerObj.FDirection.FCoords[2] <> Prep.SnapDir[2]) or
     (OwnerObj.FScale.FCoords[0] <> Prep.SnapScale[0]) or
     (OwnerObj.FScale.FCoords[1] <> Prep.SnapScale[1]) or
     (OwnerObj.FScale.FCoords[2] <> Prep.SnapScale[2]) then
    Exit;

  Group := TXGroup(OwnerObj.FGroup);

  if Prep.Kind = MOVE_PREP_NORMAL then
  begin
    if (TP.FPreset <> nil) and (TP.FPreset.Moves.Count > 0) then
      Exit;

    if Prep.DidTurn then
    begin
      OwnerObj.FUp.FCoords := Prep.NewUp;
      OwnerObj.FRotation.FCoords[2] := Prep.NewRollAngle;
      OwnerObj.FCachedDirection := Prep.NewCachedDir;
      OwnerObj.FCachedUp := Prep.NewCachedUp;
      OwnerObj.FDirectionCacheDirty := False;
    end;
    OwnerObj.FPosition.SetDirectAffine(Prep.NewPos);
    { Match DoMoveNormal: CheckSkipPoints observes the old occupancy,
      then collision registration and transformation callbacks run once. }
    TP.FMovementTimeLeft := 0;
    CanReuseTransform := not TP.FUseSpeedScale;
    if TP.FUseSpeedScale then
    begin
      CanReuseSkip := Prep.SnapUseSpeedScale and
         (TP.FSpeedIndex = Prep.SnapSpeedIndex) and
         (TP.FSpeedScale = Prep.SnapSpeedScale) and
         (Prep.SkipKind <> SKIP_PREP_FALLBACK) and
         (gProject <> nil) and (gProject.FMap <> nil) and SkipInputsMatch(TP, gProject.FMap.FWorld, Prep);
      if CanReuseSkip and ((gProject.FMap.FWorld.FWorldMutationGen = Prep.SnapWorldGen) or
          CanReuseDirectTrace(TP, gProject.FMap.FWorld, Prep)) then
      begin
        if gScriptPerfCaptureActive then
        begin
          Inc(gPerfSkipReused);
          if gProject.FMap.FWorld.FWorldMutationGen <> Prep.SnapWorldGen then Inc(gPerfSkipLocal);
        end;
        CanReuseTransform := Prep.SkipKind <> SKIP_PREP_SET_INDEX;
        case Prep.SkipKind of
          SKIP_PREP_SET_SPEED1:
            begin
              TP.FSpeedScale := 1;
              TP.GetCurrentTargetPoint;
            end;
          SKIP_PREP_SET_SPEED0:
            begin
              TP.FSpeedScale := 0;
              TP.GetCurrentTargetPoint;
            end;
          SKIP_PREP_HALF_SPEED:
            begin
              TP.FSpeedScale := TP.FSpeedScale / 2;
              TP.GetCurrentTargetPoint;
            end;
          SKIP_PREP_UPDATE_CUR_POS:
            begin
              TXTrackPointPointInfo(TP.FPoints.List^[Integer(TP.FCurrentIndex)]).Position := Prep.SkipNewCurPos;
              TP.FSpeedScale := 1;
              TP.GetCurrentTargetPoint;
            end;
          SKIP_PREP_SET_INDEX:
            begin
              TP.SetCurrentPointIndex(Prep.SkipTargetIndex);
              TP.GetCurrentTargetPoint;
            end;
        end;
      end
      else if gScriptPerfCaptureActive then
      begin
        { World is the sole failed guard if all other conditions passed. }
        if CanReuseSkip then RecalcSlot := SIM_SUB_SKIP_WORLD
        else RecalcSlot := SIM_SUB_SKIP_OTHER;
        PerfStart := ScriptPerfNowTicks;
        TP.CheckSkipPoints(TP.FSpeedIndex);
        ScriptPerfRecordSimSub(RecalcSlot, ScriptPerfNowTicks - PerfStart);
      end
      else
        TP.CheckSkipPoints(TP.FSpeedIndex);
    end;
    if OwnerObj.FCollisionParticipation then
      OwnerObj.FCollisionInertia.CollisionChanged;
    if gScriptPerfCaptureActive then PerfStart := ScriptPerfNowTicks else PerfStart := 0;
    { Changing point or falling back to CheckSkipPoints can run scripts. }
    if CanReuseTransform then OwnerObj.ApplyPreparedMoveCoordinateChanged(Prep)
    else OwnerObj.CoordinateChanged(OwnerObj.FPosition);
    if PerfStart <> 0 then
      ScriptPerfRecordSimSub(SIM_SUB_PREP_COORD, ScriptPerfNowTicks - PerfStart);
    TP.FMovementTimeLeft := Prep.NewTimeLeft;
    Result := True;
  end
  else if Prep.Kind = MOVE_PREP_PRESET_MOVE then
  begin
    Preset := TP.FPreset;
    if (Preset = nil) or (Preset.Moves.Count <= 0) or
       (TP.FPresetPhase <> Prep.SnapPresetPhase) or
       (TP.FPresetTransition <> Prep.SnapPresetTransition) or
       (TP.FPreviousPresetPhase <> Prep.SnapPrevPresetPhase) or
       (TP.FSelectBySpeed <> Prep.SnapSelectBySpeed) or
       (TP.FPresetPosition <> Prep.SnapPresetPos) or
       (TP.FMoveSpeed <> Prep.SnapMoveSpeed) or
       (TP.FRemainingDistance <> Prep.SnapRemainingDist) or
       (TP.FCurrentMove <> Prep.SnapCurMove) or
       (OwnerObj.FActor = nil) or
       (OwnerObj.FActor.FCurrentFrame <> Prep.SnapCurFrame) then
      Exit;
    if Group <> nil then
    begin
      if (Group.FAlignIndex <> Prep.SnapGroupAlignIdx) or
         (Group.FCollectingIndex <> Prep.SnapGroupCollectIdx) then
        Exit;
    end
    else if (Prep.SnapGroupAlignIdx <> 0) or (Prep.SnapGroupCollectIdx <> 0) then
      Exit;

    TP.FPresetPosition := Prep.NewPresetPos;
    TP.FPreviousPresetPhase := Prep.NextPresetPhase;
    TP.FSelectBySpeed := Prep.NextSelectBySpeed;
    if Prep.HasNewIntervalFactor then
      OwnerObj.FActor.FIntervalFactor := Prep.NewIntervalFactor;
    if Prep.DidTurn then
    begin
      OwnerObj.FUp.FCoords := Prep.NewUp;
      OwnerObj.FRotation.FCoords[2] := Prep.NewRollAngle;
      OwnerObj.FCachedDirection := Prep.NewCachedDir;
      OwnerObj.FCachedUp := Prep.NewCachedUp;
      OwnerObj.FDirectionCacheDirty := False;
    end;
    OwnerObj.FPosition.SetDirectAffine(Prep.NewPos);
    TP.FRemainingDistance := Prep.NewRemainingDist;
    TP.FGroupDistance := Prep.NewGroupDist;
    TP.FMovementTimeLeft := Prep.NewTimeLeft;

    { Main-thread Flagman alignment (exact original order) }
    if Group <> nil then
    begin
      Flagman := Group.Flagman;
      if Flagman = OwnerObj then
      begin
        if (Preset.SlowSpeedDist > XMath.Epsilon) and
          (TP.FRemainingDistance <= Preset.SlowSpeedDist) then
          TP.SetTargetMoveStep(TXTrackPointMoveInfo(Preset.Moves.List^[0]).MinSpeed)
        else
          TP.SetTargetMoveStep(TP.FRequestedSpeed);
      end
      else if Flagman <> nil then
      begin
        if TP.FAlignmentToFlagman or Group.FAlignmentToFlagman then
        begin
          FlagmanMove := Flagman.FMoveData;
          FlagmanStopped := (FlagmanMove.FMode = mmNone) or
            (not FlagmanMove.FUseOverride and (FlagmanMove.FFormationIndex < 0) and
              ((FlagmanMove.FPoints.Count <= 0) or (FlagmanMove.FCurrentIndex >= Cardinal(FlagmanMove.FPoints.Count))));
          if FlagmanStopped then
          begin
            if TP.FGroupDistance > Preset.SlowSpeedDist then
            begin
              TP.FUsingFlagmanSpeed := True;
              TP.SetTargetMoveStep(Preset.MaxSpeed);
            end
            else
            begin
              TP.FUsingFlagmanSpeed := False;
              TP.SetTargetMoveStep(TP.FRequestedSpeed);
            end;
          end
          else if TP.FGroupDistance > Group.MinY then
          begin
            if (FlagmanMove.FGroupDistance > Group.MinY) and
              (FlagmanMove.FMoveSpeed > XMath.Epsilon) then
            begin
              TP.FUsingFlagmanSpeed := True;
              TP.SetTargetMoveStep(TP.FGroupDistance * FlagmanMove.FMoveSpeed /
                FlagmanMove.FGroupDistance);
            end;
          end;
        end
        else if TP.FUsingFlagmanSpeed then
        begin
          TP.SetTargetMoveStep(TP.FRequestedSpeed);
          TP.FUsingFlagmanSpeed := False;
        end;
      end;
    end;

    if OwnerObj.FCollisionParticipation then
      OwnerObj.FCollisionInertia.CollisionChanged;
    OwnerObj.ApplyPreparedMoveCoordinateChanged(Prep);

    if Group <> nil then
    begin
      if (Group.FUnitMinAlign = nil) or (Group.FUnitMinAlign.FMoveData.FGroupDistance > TP.FGroupDistance) then
        Group.FUnitMinAlign := OwnerObj;
      if (Group.FUnitMaxAlign = nil) or (Group.FUnitMaxAlign.FMoveData.FGroupDistance < TP.FGroupDistance) then
        Group.FUnitMaxAlign := OwnerObj;
    end;

    Result := True;
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $7D08D0 TXTrackPointPointInfo_Release }
procedure TXTrackPointPointInfo.Release;
begin
  RecycledTrackPoints.Add(Self);
end;
{ @end $7D08D0 }

{ @routine $7D08E0 TXTrackPointPointInfo_New }
class function TXTrackPointPointInfo.New: TXTrackPointPointInfo;
begin
  if RecycledTrackPoints.Count > 0 then
    Result := TXTrackPointPointInfo(RecycledTrackPoints.Pop)
  else
    Result := TXTrackPointPointInfo.Create;
  Result.GroupStep := 0;
  Result.Flag := 0;
end;
{ @end $7D08E0 }

{ @routine $7D0910 TXTrackPoint_VirtualTurn }
procedure TXTrackPoint.VirtualTurn(Angle: Single);
var
  NewRollAngle: Single;
  RightVector: TVector;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  if (Angle = 0) and (not OwnerObj.FDirectionCacheDirty) then
    Exit;
  Angle := DegToRad(Angle);
  OwnerObj.FUp.FCoords := VectorRotate(OwnerObj.FUp.FCoords, OwnerObj.FDirection.FCoords, Angle);
  RightVector := OwnerObj.Right;
  NewRollAngle := -RadToDeg(OSWGeometry.ArcTan2(RightVector[1], VectorLength(RightVector[0], RightVector[2])));
  if RightVector[0] < 0 then
    if RightVector[1] < 0 then NewRollAngle := 180 - NewRollAngle
    else NewRollAngle := -180 - NewRollAngle;
  OwnerObj.FRotation.FCoords[2] := NewRollAngle;
  OwnerObj.FDirectionCacheDirty := True;
{$ELSE}
  Angle := DegToRad(Angle);
  with TXGameObject(FOwner) do
  begin
    FUp.FCoords := VectorRotate(FUp.FCoords, FDirection.FCoords, Angle);
    RightVector := Right;
    NewRollAngle := -RadToDeg(OSWGeometry.ArcTan2(RightVector[1], VectorLength(RightVector[0], RightVector[2])));
    if RightVector[0] < 0 then
      if RightVector[1] < 0 then NewRollAngle := 180 - NewRollAngle
      else NewRollAngle := -180 - NewRollAngle;
    FRotation.FCoords[2] := NewRollAngle;
    FDirectionCacheDirty := True;
  end;
{$ENDIF}
end;
{ @end $7D0910 }

{ @routine $7D09E4 TXTrackPoint_DoLerpMove }
procedure TXTrackPoint.DoLerpMove(var Delta: Double);
var
  Distance, Step: Single;
  Position, Target: TAffineVector;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  OwnerPos: TAffineVector;
  DistSq: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  Step := (Delta * 1000) * FastTPIntervalFactor * FSpeed / FMoveRate;
  OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
  DistSq := Sqr(OwnerPos[0] - FTargetPosition[0]) + Sqr(OwnerPos[2] - FTargetPosition[2]);
  if (Step > 0) and (DistSq <= Step * Step * 1.0001) then
  begin
    Distance := System.Sqrt(DistSq);
    if Distance < Step then
    begin
      Delta := (1 - Distance / Step) * Delta;
      Target[0] := FTargetPosition[0];
      Target[1] := 0;
      Target[2] := FTargetPosition[2];
      OwnerObj.FPosition.SetDirectAffine(Target);
      Exit;
    end;
  end;
  Delta := 0;
  OwnerObj.FPosition.SetDirectAffine(VectorCombine(OwnerPos, OwnerObj.GetVirtualDirectionTransformed, Step));
{$ELSE}
  Step := (Delta * 1000) * ActiveManager.GetCurrentIntervalFactor * FSpeed / FMoveRate;
  Position := FOwner.FPosition.GetAsAffineVector;
  Position[1] := 0;
  Target := FTargetPosition;
  Target[1] := 0;
  Distance := VectorDistance2D(Position, Target);
  if Distance < Step then
  begin
    Delta := (1 - Distance / Step) * Delta;
    FOwner.FPosition.SetDirectAffine(Target);
  end
  else
  begin
    Delta := 0;
    with TXGameObject(FOwner) do
      FPosition.SetDirectAffine(VectorCombine(FPosition.GetDirectAffine, GetVirtualDirectionTransformed, Step));
  end;
{$ENDIF}
end;
{ @end $7D09E4 }

{ @routine $7D0AD4 TXTrackPoint_DoLerpTurn }
function TXTrackPoint.DoLerpTurn(Sign: Single; Delta: Double): Boolean;
var
  Angle, Step: Single;
  Target, Facing: TAffineVector;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  Target[0] := FTargetPosition[0] - OwnerObj.FPosition.FCoords[0];
  Target[1] := 0;
  Target[2] := FTargetPosition[2] - OwnerObj.FPosition.FCoords[2];
  Facing := OwnerObj.GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
  Step := (Delta * 1000) * FastTPIntervalFactor * FTurnSpeed / FTurnRate;
  Result := Step < Angle;
  if Result then VirtualTurn(Step * Sign)
  else VirtualTurn(Angle * Sign);
{$ELSE}
  VectorSubtract(FTargetPosition, FOwner.FPosition.AsAffineVector, Target);
  Target[1] := 0;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
  Step := (Delta * 1000) * FastTPIntervalFactor * FTurnSpeed / FTurnRate;
  Result := Step < Angle;
  if Result then VirtualTurn(Step * Sign)
  else VirtualTurn(Angle * Sign);
{$ENDIF}
end;
{ @end $7D0AD4 }

{ @routine $7D0BE4 TXTrackPoint_DoLerpTurnToDirection }
function TXTrackPoint.DoLerpTurn(Sign: Single; Delta: Double; Direction: TAffineVector): Boolean; // @identity DoLerpTurnToDirection
var
  Angle: Single;
  Facing: TAffineVector;
  Step: Single;
begin
  Direction[1] := 0;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Direction, NullVector) then Direction := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Direction, Facing), -1, 1)));
  Step := FTurnSpeed * ((Delta * 1000) * ActiveManager.GetCurrentIntervalFactor) / FTurnRate;
  Result := Step < Angle;
  if Result then VirtualTurn(Step * Sign)
  else VirtualTurn(Angle * Sign);
end;
{ @end $7D0BE4 }

{ @routine $7D0CE0 TXTrackPoint_DoMovementPreset_Move }
procedure TXTrackPoint.DoMovementPreset_Move(var Delta: Double);
var
  Direction, Facing: TAffineVector;
  PreviousSpeed, MoveDistance, MoveTime: Single;
  Elapsed: Double;
  AccelTime, AccelDistance, StopTime, StopDistance, CruiseTime, CruiseDistance,
    RequiredTime, AccelStart, AccelStop: Single;
  TargetOffset: TAffineVector;
  Distance, PeakSpeed, AnimationTime, RemainingAnimation: Single;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  CurMove: TXTrackPointMoveInfo;
  OwnerPos: TAffineVector;
  IntervalFactor, TurnAngle, TurnStep, TurnSign: Single;
  RateScale, TurnDelta: Double;
  StartFrame, EndFrame, FrameSpan, OrignInterval: Integer;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  CurMove := FCurrentMove;
  PreviousSpeed := FPresetPosition;
  AccelStart := CurMove.AccelStart;
  AccelStop := CurMove.AccelStop;
  IntervalFactor := FastTPIntervalFactor;
  RateScale := IntervalFactor * 1000 / FMoveRate;
  MoveTime := RateScale * Delta;
  PeakSpeed := FMoveSpeed;
  AccelDistance := (PeakSpeed * PeakSpeed - FPresetPosition * FPresetPosition) / (2 * AccelStart);
  StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
  if AccelDistance + StopDistance < FRemainingDistance then
  begin
    AccelTime := (PeakSpeed - FPresetPosition) / AccelStart;
    StopTime := PeakSpeed / AccelStop;
    CruiseDistance := FRemainingDistance - AccelDistance - StopDistance;
    CruiseTime := CruiseDistance / PeakSpeed;
    RequiredTime := AccelTime + CruiseTime + StopTime;
  end
  else
  begin
    PeakSpeed := Sqrt((FRemainingDistance * 2 * AccelStart * AccelStop +
      AccelStop * FPresetPosition * FPresetPosition) / (AccelStart + AccelStop));
    AccelTime := (PeakSpeed - FPresetPosition) / AccelStart;
    StopTime := PeakSpeed / AccelStop;
    StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
    RequiredTime := AccelTime + StopTime;
  end;

  if StopDistance >= FRemainingDistance then
  begin
    FPresetPosition := FPresetPosition - AccelStop * MoveTime;
    if FPresetPosition < 0 then
    begin
      MoveTime := PreviousSpeed / AccelStop;
      FPresetPosition := 0;
      FPreviousPresetPhase := tpaSolve;
    end;
    MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStop * MoveTime * MoveTime;
  end
  else if FPresetPosition < FMoveSpeed then
  begin
    FPresetPosition := AccelStart * MoveTime + FPresetPosition;
    if FPresetPosition > FMoveSpeed then
    begin
      MoveTime := (FMoveSpeed - PreviousSpeed) / AccelStart;
      FPresetPosition := FMoveSpeed;
    end;
    MoveDistance := PreviousSpeed * MoveTime + 0.5 * AccelStart * MoveTime * MoveTime;
  end
  else if FPresetPosition > FMoveSpeed then
  begin
    FPresetPosition := FPresetPosition - AccelStart * MoveTime;
    if FPresetPosition < FMoveSpeed then
    begin
      MoveTime := (PreviousSpeed - FMoveSpeed) / AccelStart;
      FPresetPosition := FMoveSpeed;
    end;
    MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStart * MoveTime * MoveTime;
  end
  else
  begin
    FPresetPosition := FMoveSpeed;
    MoveDistance := FPresetPosition * MoveTime;
  end;

  Elapsed := MoveTime / RateScale;
  Delta := Delta - Elapsed;
  OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
  TargetOffset[0] := FTargetPosition[0] - OwnerPos[0];
  TargetOffset[1] := 0;
  TargetOffset[2] := FTargetPosition[2] - OwnerPos[2];
  Distance := VectorLengthXZ(TargetOffset);

  if Distance > CurMove.TurnRadius then
  begin
    Direction := TargetOffset;
    Facing := OwnerObj.GetVirtualDirectionTransformed;
    Facing[1] := 0;
    NormalizeVector(Facing);
    if VectorEqualsEpsilon(Direction, NullVector) then Direction := Facing;
    if VectorCrossProduct(Direction, Facing)[1] > 0 then
      TurnSign := 1
    else
      TurnSign := -1;
    TurnDelta := (CurMove.TurnRadius / Distance + 1) * Elapsed;
    TurnAngle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Direction, Facing), -1, 1)));
    TurnStep := (TurnDelta * 1000) * IntervalFactor * FTurnSpeed / FTurnRate;
    if TurnStep < TurnAngle then VirtualTurn(TurnStep * TurnSign)
    else VirtualTurn(TurnAngle * TurnSign);
  end;

  if Distance <= MoveDistance then OwnerObj.FPosition.SetDirectAffine(FTargetPosition)
  else
  begin
    if OwnerObj.FCollisionParticipation and (ocCollision in OwnerObj.FChanges) and
      (OwnerObj.FCollisionInertia.FCIIntersectRadius + XMath.Epsilon > Distance) then
      OwnerObj.FPosition.SetDirectAffine(VectorCombine(OwnerPos, TargetOffset, MoveDistance / Distance))
    else if FAnimationMode or (Distance < CurMove.TurnRadius) then
      OwnerObj.FPosition.SetDirectAffine(VectorCombine(OwnerPos, TargetOffset, MoveDistance / Distance))
    else
      OwnerObj.FPosition.SetDirectAffine(VectorCombine(OwnerPos, OwnerObj.GetVirtualDirectionTransformed, MoveDistance));
  end;

  if CurMove <> nil then
  begin
    StartFrame := OwnerObj.FActor.AnimationStartFrame;
    EndFrame := OwnerObj.FActor.AnimationEndFrame;
    FrameSpan := EndFrame - StartFrame;
    OrignInterval := OwnerObj.FActor.FMasterObject.FOrignInterval;
    AnimationTime := FrameSpan;
    AnimationTime := (AnimationTime * 2) * OrignInterval / 1000;
    if AnimationTime <= RequiredTime then FSelectBySpeed := True;
    if FSelectBySpeed then
    begin
      RemainingAnimation := EndFrame - OwnerObj.FActor.FCurrentFrame;
      if (FrameSpan div 2) >= RemainingAnimation then
        RemainingAnimation := EndFrame + RemainingAnimation - StartFrame;
      RemainingAnimation := RemainingAnimation * OrignInterval / 1000;
      AnimationTime := FrameSpan;
      AnimationTime := (1.6 * AnimationTime) * OrignInterval / 1000;
      if (RemainingAnimation <= RequiredTime) and (AnimationTime >= RequiredTime) then
      begin
        OwnerObj.FActor.FIntervalFactor := RemainingAnimation / RequiredTime;
        FSelectBySpeed := False;
      end
      else
      begin
        RemainingAnimation := FPresetPosition / CurMove.MinSpeed;
        if RemainingAnimation < CurMove.IntervalMin then
          RemainingAnimation := CurMove.IntervalMin
        else if RemainingAnimation > CurMove.IntervalMax then
          RemainingAnimation := CurMove.IntervalMax;
        OwnerObj.FActor.FIntervalFactor := RemainingAnimation;
      end;
    end;
  end;
{$ELSE}
  PreviousSpeed := FPresetPosition;
  AccelStart := FCurrentMove.AccelStart;
  AccelStop := FCurrentMove.AccelStop;
  MoveTime := ActiveManager.GetCurrentIntervalFactor * 1000 / FMoveRate * Delta;
  PeakSpeed := FMoveSpeed;
  AccelDistance := (PeakSpeed * PeakSpeed - FPresetPosition * FPresetPosition) / (2 * AccelStart);
  StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
  if AccelDistance + StopDistance < FRemainingDistance then
  begin
    AccelTime := (PeakSpeed - FPresetPosition) / AccelStart;
    StopTime := PeakSpeed / AccelStop;
    CruiseDistance := FRemainingDistance - AccelDistance - StopDistance;
    CruiseTime := CruiseDistance / PeakSpeed;
    RequiredTime := AccelTime + CruiseTime + StopTime;
  end
  else
  begin
    PeakSpeed := Sqrt((FRemainingDistance * 2 * AccelStart * AccelStop +
      AccelStop * FPresetPosition * FPresetPosition) / (AccelStart + AccelStop));
    AccelTime := (PeakSpeed - FPresetPosition) / AccelStart;
    AccelDistance := (PeakSpeed * PeakSpeed - FPresetPosition * FPresetPosition) / (2 * AccelStart);
    StopTime := PeakSpeed / AccelStop;
    StopDistance := PeakSpeed * PeakSpeed / (2 * AccelStop);
    CruiseTime := 0;
    CruiseDistance := 0;
    RequiredTime := AccelTime + CruiseTime + StopTime;
  end;

  if StopDistance >= FRemainingDistance then
  begin
    FPresetPosition := FPresetPosition - AccelStop * MoveTime;
    if FPresetPosition < 0 then
    begin
      MoveTime := PreviousSpeed / AccelStop;
      FPresetPosition := 0;
      FPreviousPresetPhase := tpaSolve;
    end;
    MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStop * MoveTime * MoveTime;
  end
  else if FPresetPosition < FMoveSpeed then
  begin
    FPresetPosition := AccelStart * MoveTime + FPresetPosition;
    if FPresetPosition > FMoveSpeed then
    begin
      MoveTime := (FMoveSpeed - PreviousSpeed) / AccelStart;
      FPresetPosition := FMoveSpeed;
    end;
    MoveDistance := PreviousSpeed * MoveTime + 0.5 * AccelStart * MoveTime * MoveTime;
  end
  else if FPresetPosition > FMoveSpeed then
  begin
    FPresetPosition := FPresetPosition - AccelStart * MoveTime;
    if FPresetPosition < FMoveSpeed then
    begin
      MoveTime := (PreviousSpeed - FMoveSpeed) / AccelStart;
      FPresetPosition := FMoveSpeed;
    end;
    MoveDistance := PreviousSpeed * MoveTime - 0.5 * AccelStart * MoveTime * MoveTime;
  end
  else
  begin
    FPresetPosition := FMoveSpeed;
    MoveDistance := FPresetPosition * MoveTime;
  end;

  Elapsed := MoveTime / (ActiveManager.GetCurrentIntervalFactor * 1000 / FMoveRate);
  Delta := Delta - Elapsed;
  TargetOffset := VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector);
  TargetOffset[1] := 0;
  Distance := VectorLengthXZ(TargetOffset);
  Direction := TargetOffset;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Direction, NullVector) then Direction := Facing;

  if Distance > FCurrentMove.TurnRadius then
  begin
    if VectorCrossProduct(Direction, Facing)[1] > 0 then
      DoLerpTurn(1, (FCurrentMove.TurnRadius / Distance + 1) * Elapsed)
    else
      DoLerpTurn(-1, (FCurrentMove.TurnRadius / Distance + 1) * Elapsed);
  end;

  if Distance <= MoveDistance then FOwner.FPosition.SetDirectAffine(FTargetPosition)
  else
  begin
    if TXGameObject(FOwner).FCollisionParticipation and (ocCollision in FOwner.FChanges) and
      (TXGameObject(FOwner).FCollisionInertia.FCIIntersectRadius + XMath.Epsilon > Distance) then
      FOwner.FPosition.SetDirectAffine(VectorCombine(FOwner.FPosition.GetDirectAffine,
        TargetOffset, MoveDistance / Distance))
    else if FAnimationMode or (Distance < FCurrentMove.TurnRadius) then
      FOwner.FPosition.SetDirectAffine(VectorCombine(FOwner.FPosition.GetDirectAffine,
        TargetOffset, MoveDistance / Distance))
    else
      FOwner.FPosition.SetDirectAffine(VectorCombine(FOwner.FPosition.GetDirectAffine,
        TXGameObject(FOwner).GetVirtualDirectionTransformed, MoveDistance));
  end;

  if FCurrentMove <> nil then
  begin
    AnimationTime := TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetStartFrame;
    AnimationTime := (AnimationTime * 2) * TXGameObject(FOwner).GetLODActor.FOrignInterval / 1000;
    if AnimationTime <= RequiredTime then FSelectBySpeed := True;
    if FSelectBySpeed then
    begin
      RemainingAnimation := TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetCurrentFrame;
      if ((TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetStartFrame) div 2) >= RemainingAnimation then
        RemainingAnimation := TXGameObject(FOwner).GetEndFrame + RemainingAnimation -
          TXGameObject(FOwner).GetStartFrame;
      RemainingAnimation := RemainingAnimation * TXGameObject(FOwner).GetLODActor.FOrignInterval / 1000;
      AnimationTime := TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetStartFrame;
      AnimationTime := (1.6 * AnimationTime) * TXGameObject(FOwner).GetLODActor.FOrignInterval / 1000;
      if (RemainingAnimation <= RequiredTime) and (AnimationTime >= RequiredTime) then
      begin
        TXGameObject(FOwner).FActor.FIntervalFactor := RemainingAnimation / RequiredTime;
        FSelectBySpeed := False;
      end
      else
      begin
        RemainingAnimation := FPresetPosition / FCurrentMove.MinSpeed;
        if RemainingAnimation < FCurrentMove.IntervalMin then
          RemainingAnimation := FCurrentMove.IntervalMin
        else if RemainingAnimation > FCurrentMove.IntervalMax then
          RemainingAnimation := FCurrentMove.IntervalMax;
        TXGameObject(FOwner).FActor.FIntervalFactor := RemainingAnimation;
      end;
    end;
  end;
{$ENDIF}
end;
{ @end $7D0CE0 }

{ @routine $7D14A0 TXTrackPoint_DoMovementPreset_Turn }
procedure TXTrackPoint.DoMovementPreset_Turn(var Delta: Double);
var
  Angle: Single;
  Direction, Facing: TAffineVector;
  Turning: Boolean;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  Step, Sign: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  Direction[0] := FTargetPosition[0] - OwnerObj.FPosition.FCoords[0];
  Direction[1] := 0;
  Direction[2] := FTargetPosition[2] - OwnerObj.FPosition.FCoords[2];
  Facing := OwnerObj.GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Direction, NullVector) then Direction := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Direction, Facing), -1, 1)));
  if VectorCrossProduct(Direction, Facing)[1] > 0 then Sign := 1
  else Sign := -1;
  Step := FTurnSpeed * ((Delta * 1000) * FastTPIntervalFactor) / FTurnRate;
  Turning := Step < Angle;
  if Turning then VirtualTurn(Step * Sign)
  else VirtualTurn(Angle * Sign);
  OwnerObj.CoordinateChanged(OwnerObj.FDirection);
  Delta := 0;
  if not Turning then
  begin
    FPresetPosition := 0;
    FPreviousPresetPhase := tpaSolve;
    FSelectBySpeed := True;
    OwnerObj.FActor.FIntervalFactor := 1;
    OwnerObj.SetCurrentFramePosition(1);
  end
  else
  begin
    FSelectBySpeed := False;
    OwnerObj.FActor.FIntervalFactor := 1;
  end;
{$ELSE}
  VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector, Direction);
  Direction[1] := 0;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Direction, NullVector) then Direction := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Direction, Facing), -1, 1)));
  if VectorCrossProduct(Direction, Facing)[1] > 0 then
    Turning := DoLerpTurn(1, Delta, Direction)
  else
    Turning := DoLerpTurn(-1, Delta, Direction);
  FOwner.CoordinateChanged(FOwner.FDirection);
  Delta := 0;
  if not Turning then
  begin
    FPresetPosition := 0;
    FPreviousPresetPhase := tpaSolve;
    FSelectBySpeed := True;
    TXGameObject(FOwner).FActor.FIntervalFactor := 1;
    TXGameObject(FOwner).SetCurrentFramePosition(1);
  end
  else
  begin
    FSelectBySpeed := False;
    TXGameObject(FOwner).FActor.FIntervalFactor := 1;
  end;
{$ENDIF}
end;
{ @end $7D14A0 }

{ @routine $7D1618 TXTrackPoint_DoMovementPreset_Strafe }
procedure TXTrackPoint.DoMovementPreset_Strafe(var Delta: Double);
var
  Direction: TAffineVector;
  MoveDistance: Single;
  StepDelta, ConsumedDelta: Double;
  AnimationTime: Single;
  StartTime, StartDistance, StopTime, StopDistance, CruiseTime, Distance, RequiredTime: Single;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  OwnerPos: TAffineVector;
  RateScale: Double;
  DirLen, InvLen: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  RateScale := FastTPIntervalFactor * 1000 / FMoveRate;
  StepDelta := RateScale * Delta;
  FPresetPosition := FPreset.StrafeMoveStep;
  MoveDistance := FPresetPosition * StepDelta;
  ConsumedDelta := StepDelta / RateScale;
  Delta := Delta - ConsumedDelta;

  OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
  Direction[0] := FTargetPosition[0] - OwnerPos[0];
  Direction[1] := 0;
  Direction[2] := FTargetPosition[2] - OwnerPos[2];
  if MoveDistance > FRemainingDistance then MoveDistance := FRemainingDistance;
  DirLen := VectorLengthXZ(Direction);
  if (DirLen <= MoveDistance) or VectorEqualsEpsilon(Direction, NullVector) then
  begin
    FPreviousPresetPhase := tpaSolve;
    OwnerObj.FPosition.SetDirectAffine(FTargetPosition);
  end
  else
  begin
    InvLen := 1.0 / DirLen;
    Direction[0] := Direction[0] * InvLen;
    Direction[2] := Direction[2] * InvLen;
    OwnerObj.FPosition.SetDirectAffine(VectorCombine(OwnerPos, Direction, MoveDistance));
  end;

  if FSelectBySpeed then
  begin
    RequiredTime := FRemainingDistance / FPreset.StrafeMoveStep;
    AnimationTime := OwnerObj.FActor.AnimationEndFrame - OwnerObj.FActor.AnimationStartFrame;
    AnimationTime := AnimationTime * OwnerObj.FActor.FMasterObject.FOrignInterval / 1000;
    OwnerObj.FActor.FIntervalFactor :=
      (OSWGeometry.Trunc(RequiredTime / (AnimationTime * 1.5)) + 1) * (AnimationTime / RequiredTime);
    FSelectBySpeed := False;
  end;
{$ELSE}
  StepDelta := ActiveManager.GetCurrentIntervalFactor * 1000 / FMoveRate * Delta;
  StartDistance := 0;
  StopDistance := 0;
  StartTime := 0;
  StopTime := 0;
  Distance := FRemainingDistance;
  CruiseTime := Distance / FPreset.StrafeMoveStep;
  RequiredTime := StartTime + CruiseTime + StopTime;
  FPresetPosition := FPreset.StrafeMoveStep;
  MoveDistance := FPresetPosition * StepDelta;
  ConsumedDelta := StepDelta / (ActiveManager.GetCurrentIntervalFactor * 1000 / FMoveRate);
  Delta := Delta - ConsumedDelta;

  Direction := VectorSubtract(FTargetPosition, FOwner.FPosition.GetDirectAffine);
  Direction[1] := 0;
  if MoveDistance > FRemainingDistance then MoveDistance := FRemainingDistance;
  if (VectorLengthXZ(Direction) <= MoveDistance) or VectorEqualsEpsilon(Direction, NullVector) then
  begin
    FPreviousPresetPhase := tpaSolve;
    FOwner.FPosition.SetDirectAffine(FTargetPosition);
  end
  else
  begin
    Direction := VectorNormalize(Direction);
    FOwner.FPosition.SetDirectAffine(VectorCombine(FOwner.FPosition.GetDirectAffine, Direction, MoveDistance));
  end;

  if FSelectBySpeed then
  begin
    AnimationTime := TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetStartFrame;
    AnimationTime := AnimationTime * TXGameObject(FOwner).GetLODActor.FOrignInterval / 1000;
    TXGameObject(FOwner).FActor.FIntervalFactor :=
      (OSWGeometry.Trunc(RequiredTime / (AnimationTime * 1.5)) + 1) * (AnimationTime / RequiredTime);
    FSelectBySpeed := False;
  end;
{$ENDIF}
end;
{ @end $7D1618 }

{ @routine $7D1824 TXTrackPoint_IsEndPointIndex }
function TXTrackPoint.IsEndPointIndex: Boolean;
var
  Margin: Single;
  Position, Destination: TAffineVector;
{$IFDEF FPC}
  Group: TXGroup;
  PtCount: Integer;
{$ENDIF}
begin
{$IFDEF FPC}
  if FUseOverride then
  begin
    Result := False;
    Exit;
  end;
  if FFormationIndex >= 0 then
  begin
    Result := IsDist2DLessThan(FTargetPosition[0] - FOwner.FPosition.FCoords[0],
      FTargetPosition[2] - FOwner.FPosition.FCoords[2], FArrivalRadius);
    Exit;
  end;
  PtCount := FPoints.Count;
  if Integer(FCurrentIndex) >= PtCount then Result := True
  else if (Integer(FCurrentIndex) = PtCount - 1) and (Integer(FCurrentIndex) >= 0) then
  begin
    Destination := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).Position;
    Group := TXGroup(TXGameObject(FOwner).FGroup);
    if (Group <> nil) and Group.FRandomOffset then
      Margin := VectorLength(Group.FOffsetX, Group.FOffsetY)
    else Margin := 0;
    Result := IsDist2DLessThan(Destination[0] - FOwner.FPosition.FCoords[0],
      Destination[2] - FOwner.FPosition.FCoords[2], FArrivalRadius + Margin);
  end
  else Result := False;
{$ELSE}
  if FUseOverride then
  begin
    Result := False;
    Exit;
  end;
  if FFormationIndex >= 0 then
  begin
    SetVector(Position, FOwner.FPosition.AsAffineVector);
    Position[1] := 0;
    Destination := FTargetPosition;
    Destination[1] := 0;
    Result := VectorDistance(Destination, Position) < FArrivalRadius;
  end
  else if Integer(FCurrentIndex) >= FPoints.Count then Result := True
  else if (Integer(FCurrentIndex) = GetEndPointIndex) and (Integer(FCurrentIndex) >= 0) then
  begin
    SetVector(Position, FOwner.FPosition.AsAffineVector);
    Position[1] := 0;
    Destination := TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position;
    Destination[1] := 0;
    if (TXGroup(TXGameObject(FOwner).FGroup) <> nil) and
      TXGroup(TXGameObject(FOwner).FGroup).FRandomOffset then
      Margin := VectorLength(TXGroup(TXGameObject(FOwner).FGroup).FOffsetX,
        TXGroup(TXGameObject(FOwner).FGroup).FOffsetY)
    else Margin := 0;
    if FArrivalRadius + Margin > VectorDistance(Destination, Position) then Result := True
    else Result := False;
  end
  else Result := False;
{$ENDIF}
end;
{ @end $7D1824 }

{ @routine $7D1968 TXTrackPoint_IsGreenPointIndex }
function TXTrackPoint.IsGreenPointIndex: Boolean;
var Position, Target: TAffineVector;
{$IFDEF FPC}
  Pt: TXTrackPointPointInfo;
{$ENDIF}
begin
{$IFDEF FPC}
  if (FFormationIndex >= 0) or FUseOverride then
  begin
    Result := False;
    Exit;
  end;
  if (FPoints.Count > 0) and (Cardinal(FCurrentIndex - 1) < Cardinal(FPoints.Count)) then
  begin
    Pt := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex - 1)]);
    if Pt.GroupStep > 0 then
      Result := IsDist2DLessThan(Pt.Position[0] - FOwner.FPosition.FCoords[0],
        Pt.Position[2] - FOwner.FPosition.FCoords[2], FArrivalRadius)
    else Result := False;
  end
  else Result := False;
{$ELSE}
  if (FFormationIndex >= 0) or FUseOverride then
  begin
    Result := False;
    Exit;
  end;
  if (Cardinal(FCurrentIndex - 1) < FPoints.Count) and (TXTrackPointPointInfo(FPoints[FCurrentIndex - 1]).GroupStep > 0) then
  begin
    SetVector(Position, FOwner.FPosition.AsAffineVector);
    Position[1] := 0;
    Target := TXTrackPointPointInfo(FPoints[FCurrentIndex - 1]).Position;
    Target[1] := 0;
    if VectorDistance(Target, Position) < FArrivalRadius then Result := True
    else Result := False;
  end
  else Result := False;
{$ENDIF}
end;
{ @end $7D1968 }

{ @routine $7D1A24 TXTrackPoint_IsStartPointIndex }
function TXTrackPoint.IsStartPointIndex: Boolean;
var Position, Target: TAffineVector;
begin
{$IFDEF FPC}
  if Integer(FCurrentIndex) = 0 then
  begin
    Target := TXTrackPointPointInfo(FPoints.List^[0]).Position;
    Result := IsDist2DLessThan(Target[0] - FOwner.FPosition.FCoords[0],
      Target[2] - FOwner.FPosition.FCoords[2], FArrivalRadius);
  end
  else Result := False;
{$ELSE}
  if Integer(FCurrentIndex) = GetStartPointIndex then
  begin
    SetVector(Position, FOwner.FPosition.AsAffineVector);
    Position[1] := 0;
    Target := TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position;
    Target[1] := 0;
    if VectorDistance(Target, Position) < FArrivalRadius then Result := True
    else Result := False;
  end
  else Result := False;
{$ENDIF}
end;
{ @end $7D1A24 }

{ @routine $7D1AA0 TXTrackPoint_SetMovementMode }
procedure TXTrackPoint.SetMovementMode(Mode: TXMovementMode);
var
  Elapsed: Single;
  IdleStop: Integer;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  Group: TXGroup;
  WallPos: TAffineVector;
{$ENDIF}
begin
  if Mode <> FMode then
  begin
{$IFDEF FPC}
    OwnerObj := TXGameObject(FOwner);
    Group := TXGroup(OwnerObj.FGroup);
    FSelectBySpeed := True;
    OwnerObj.FActor.FIntervalFactor := 1;
    if Group <> nil then
      Group.GameObjectMovementModeChanged(OwnerObj, Mode);
    FMode := Mode;
    if Group <> nil then
      gProject.FRecordManager.ActionRecordGameObjectTrackPoint(OwnerObj);
    Elapsed := gProject.Time - OwnerObj.FLastStateTime;
    if FMode = mmNone then
    begin
      if FWantWallCell <> nil then
      begin
        WallPos := TXCastleWallCell(FWantWallCell).Position;
        if IsDist2DLessThan(WallPos[0] - OwnerObj.FPosition.FCoords[0],
          WallPos[2] - OwnerObj.FPosition.FCoords[2], 0.2) then
        begin
          FActiveWallCell := FWantWallCell;
          TXCastleWallCell(FActiveWallCell).SetGameObject(OwnerObj);
        end;
      end;
      OwnerObj.FAnimationController.SetOnEndFrameReached(nil);
      if (FPreset <> nil) and (FPresetTransition = tpasProgress) and (FPreviousPresetPhase = FPresetPhase) and
        (FPresetPhase in [tpaStrafeLeft..tpaMove]) then IdleStop := FPreset.GetAnimIndexIdleStop(FOwner)
      else IdleStop := -1;
      FPresetPosition := 0;
      FCurrentMove := nil;
      FPreviousMove := nil;
      FPreviousPresetPhase := tpaSolve;
      FPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
      FUsingFlagmanSpeed := False;
      SetCurrentPreset(FPreset);
      if FFormationIndex >= 0 then FStopAnimation := FTrackPointFollowAnimStand;
      if (FStopAnimation <> '') and (FFacingMode = trmNone) then SetCurrentAnimation(FStopAnimation);
      if IdleStop >= 0 then OwnerObj.FAnimationController.SetFBFrameAnimation(IdleStop);
    end
    else
    begin
      if FActiveWallCell <> nil then
      begin
        TXCastleWallCell(FActiveWallCell).SetGameObject(nil);
        FActiveWallCell := nil;
      end;
      GetCurrentTargetPoint;
      FPresetPosition := 0;
      FCurrentMove := nil;
      FPreviousMove := nil;
      FPreviousPresetPhase := tpaSolve;
      FPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
      FUsingFlagmanSpeed := False;
      FMovementTimeLeft := -Elapsed;
      SetObservationRotatingMode(trmNone);
      if FFormationIndex >= 0 then FMoveAnimation := FTrackPointFollowAnimMove;
      if FMoveAnimation <> '' then SetCurrentAnimation(FMoveAnimation);
      SetCurrentPreset(FPreset);
      PresetResolve;
    end;
{$ELSE}
    FSelectBySpeed := True;
    TXGameObject(FOwner).FActor.FIntervalFactor := 1;
    if TXGroup(TXGameObject(FOwner).FGroup) <> nil then
      TXGroup(TXGameObject(FOwner).FGroup).GameObjectMovementModeChanged(TXGameObject(FOwner), Mode);
    FMode := Mode;
    if TXGameObject(FOwner).FGroup <> nil then
      gProject.FRecordManager.ActionRecordGameObjectTrackPoint(TXGameObject(FOwner));
    Elapsed := gProject.Time - TXGameObject(FOwner).FLastStateTime;
    if FMode = mmNone then
    begin
      if FWantWallCell <> nil then
        if VectorDistance2D(TXCastleWallCell(FWantWallCell).Position, FOwner.FPosition.AsAffineVector) < 0.2 then
        begin
          FActiveWallCell := FWantWallCell;
          TXCastleWallCell(FActiveWallCell).SetGameObject(TXGameObject(FOwner));
        end;
      TXGameObject(FOwner).FAnimationController.SetOnEndFrameReached(nil);
      if (FPreset <> nil) and (FPresetTransition = tpasProgress) and (FPreviousPresetPhase = FPresetPhase) and
        (FPresetPhase in [tpaStrafeLeft..tpaMove]) then IdleStop := FPreset.GetAnimIndexIdleStop(FOwner)
      else IdleStop := -1;
      FPresetPosition := 0;
      FCurrentMove := nil;
      FPreviousMove := nil;
      FPreviousPresetPhase := tpaSolve;
      FPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
      FUsingFlagmanSpeed := False;
      SetCurrentPreset(FPreset);
      if FFormationIndex >= 0 then FStopAnimation := FTrackPointFollowAnimStand;
      if (FStopAnimation <> '') and (FFacingMode = trmNone) then SetCurrentAnimation(FStopAnimation);
      if IdleStop >= 0 then TXGameObject(FOwner).FAnimationController.SetFBFrameAnimation(IdleStop);
    end
    else
    begin
      if FActiveWallCell <> nil then
      begin
        TXCastleWallCell(FActiveWallCell).SetGameObject(nil);
        FActiveWallCell := nil;
      end;
      GetCurrentTargetPoint;
      FPresetPosition := 0;
      FCurrentMove := nil;
      FPreviousMove := nil;
      FPreviousPresetPhase := tpaSolve;
      FPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
      FUsingFlagmanSpeed := False;
      FMovementTimeLeft := -Elapsed;
      SetObservationRotatingMode(trmNone);
      if FFormationIndex >= 0 then FMoveAnimation := FTrackPointFollowAnimMove;
      if FMoveAnimation <> '' then SetCurrentAnimation(FMoveAnimation);
      SetCurrentPreset(FPreset);
      PresetResolve;
    end;
{$ENDIF}
  end;
end;
{ @end $7D1AA0 }

{ @routine $7D1CF8 TXTrackPoint_GetMovementMode }
function TXTrackPoint.GetMovementMode: TXMovementMode;
begin
  if FUseOverride or (FFormationIndex >= 0) or (FCurrentIndex < FPoints.Count) then
    Result := FMode
  else Result := mmNone;
end;
{ @end $7D1CF8 }

{ @routine $7D1D34 TXTrackPoint_SetCurrentPointIndex }
procedure TXTrackPoint.SetCurrentPointIndex(Currentpointindex: Integer);
begin
  if CurrentPointIndex <> Integer(FCurrentIndex) then
  begin
    if CurrentPointIndex > GetPointCount - 1 then FCurrentIndex := GetPointCount - 1
    else if CurrentPointIndex < 0 then FCurrentIndex := 0
    else FCurrentIndex := CurrentPointIndex;
    if FStartScript <> '' then TXGameObject(FOwner).ExecuteState(FStartScript);
    if (FPointScript <> '') and (FCurrentIndex = 0) then TXGameObject(FOwner).ExecuteState(FPointScript);
    if FUseSpeedScale then FSpeedScale := 1;
    GetCurrentTargetPoint;
  end;
end;
{ @end $7D1D34 }

{ @routine $7D1DAC TXTrackPoint_SetCurrentPointIndexAfter }
procedure TXTrackPoint.SetCurrentPointIndexAfter(Index: Integer);
var Previous: Cardinal;
begin
  Previous := FCurrentIndex;
  if Index > GetPointCount - 1 then FCurrentIndex := GetPointCount - 1
  else if Index < 0 then FCurrentIndex := 0
  else FCurrentIndex := Index;
  FCurrentIndex := NextPointIndex;
  if Previous <> FCurrentIndex then
  begin
    if FStartScript <> '' then TXGameObject(FOwner).ExecuteState(FStartScript);
    if (FPointScript <> '') and (FCurrentIndex = 0) then TXGameObject(FOwner).ExecuteState(FPointScript);
    GetCurrentTargetPoint;
  end;
end;
{ @end $7D1DAC }

{ @routine $7D1E20 TXTrackPoint_GetPointCount }
function TXTrackPoint.GetPointCount: Integer;
begin
  Result := FPoints.Count;
end;
{ @end $7D1E20 }

{ @routine $7D1E28 TXTrackPoint_GetStartPointIndex }
function TXTrackPoint.GetStartPointIndex: Integer;
begin
  Result := 0;
end;
{ @end $7D1E28 }

{ @routine $7D1E2C TXTrackPoint_GetEndPointIndex }
function TXTrackPoint.GetEndPointIndex: Integer;
begin
  Result := FPoints.Count - 1;
end;
{ @end $7D1E2C }

procedure TXTrackPoint.SwitchToFrameAnimation(const AnimationName: AnsiString; RandomFrame: Boolean);
var
  Deferred: Boolean;
begin
  if FPreset = nil then TXGameObject(FOwner).SwitchToFrameAnimation(AnimationName, RandomFrame, True)
  else with TXGameObject(FOwner) do
  begin
    Deferred := FActor.FDeferredFrameBlend;
    FActor.FDeferredFrameBlend := False;
    FActor.DoBlendAnimationLessEnd;
    SwitchToFrameAnimation(AnimationName, RandomFrame, False);
    FActor.FDeferredFrameBlend := Deferred;
  end;
end;

{ @routine $7D1E34 TXTrackPoint_SwitchToFrameAnimationByIndex }
procedure TXTrackPoint.SwitchToFrameAnimation(Index: Integer; RandomFrame: Boolean); // @identity SwitchToFrameAnimationByIndex
var Deferred: Boolean;
begin
  if FPreset = nil then TXGameObject(FOwner).SwitchToFrameAnimation(Index, RandomFrame, True)
  else with TXGameObject(FOwner) do
  begin
    Deferred := FActor.FDeferredFrameBlend;
    FActor.FDeferredFrameBlend := False;
    FActor.DoBlendAnimationLessEnd;
    SwitchToFrameAnimation(Index, RandomFrame, False);
    FActor.FDeferredFrameBlend := Deferred;
  end;
end;
{ @end $7D1E34 }

{ @routine $7D1E94 TXTrackPoint_SwitchToFrameAnimationController }
procedure TXTrackPoint.SwitchToFrameAnimationController(const AnimationName: AnsiString; RandomFrame: Boolean);
var Deferred: Boolean;
begin
  if FPreset = nil then TXGameObject(FOwner).FAnimationController.SwitchToFrameAnimation(AnimationName, RandomFrame, True)
  else with TXGameObject(FOwner) do
  begin
    Deferred := FActor.FDeferredFrameBlend;
    FActor.FDeferredFrameBlend := False;
    FActor.DoBlendAnimationLessEnd;
    FAnimationController.SwitchToFrameAnimation(AnimationName, RandomFrame, False);
    FActor.FDeferredFrameBlend := Deferred;
  end;
end;
{ @end $7D1E94 }

{ @routine $7D1F00 TXTrackPoint_SwitchToFrameAnimationControllerByIndex }
procedure TXTrackPoint.SwitchToFrameAnimationController(Index: Integer; RandomFrame: Boolean); // @identity SwitchToFrameAnimationControllerByIndex
var Deferred: Boolean;
begin
  if FPreset = nil then TXGameObject(FOwner).FAnimationController.SwitchToFrameAnimation(Index, RandomFrame, True)
  else with TXGameObject(FOwner) do
  begin
    Deferred := FActor.FDeferredFrameBlend;
    FActor.FDeferredFrameBlend := False;
    FActor.DoBlendAnimationLessEnd;
    FAnimationController.SwitchToFrameAnimation(Index, RandomFrame, False);
    FActor.FDeferredFrameBlend := Deferred;
  end;
end;
{ @end $7D1F00 }

function TXTrackPoint.GetCurrentAnimation: AnsiString;
begin
  if (tpsUseTreeCycles in FTurnMode) and (TXGameObject(FOwner).FAnimationController.Current <> nil) then
    Result := TXGameObject(FOwner).FAnimationController.Current.Name
  else Result := TXGameObject(FOwner).FActor.GetFrameAnimationName;
end;

{ @routine $7D1F6C TXTrackPoint_SetCurrentAnimation }
procedure TXTrackPoint.SetCurrentAnimation(const AnimationName: AnsiString);
var
  Deferred: Boolean;
  Frame, FirstFrame, LastFrame: Integer;
begin
  if tpsUseTreeCycles in FTurnMode then
  begin
    if FPreset = nil then TXGameObject(FOwner).FAnimationController.SwitchToTreeAnimationCycles(AnimationName, acsaDefault, acsaDefault, acsaDefault, acsaDefault)
    else
      with TXGameObject(FOwner) do
      begin
        Deferred := FActor.FDeferredFrameBlend;
        FActor.FDeferredFrameBlend := False;
        FActor.DoBlendAnimationLessEnd;
        FActor.GetFrameBlendFields(Frame, FirstFrame, LastFrame);
        FAnimationController.SwitchToTreeAnimationCycles(AnimationName, acsaDefault, acsaDefault, acsaDefault, acsaDefault);
        FActor.SetFrameBlendFields(Frame, FirstFrame, LastFrame);
        FActor.FDeferredFrameBlend := Deferred;
      end;
  end
  else if FPreset = nil then TXGameObject(FOwner).SwitchToFrameAnimation(AnimationName, False, True)
  else
    with TXGameObject(FOwner) do
    begin
      Deferred := FActor.FDeferredFrameBlend;
      FActor.FDeferredFrameBlend := False;
      FActor.DoBlendAnimationLessEnd;
      SwitchToFrameAnimation(AnimationName, False, False);
      FActor.FDeferredFrameBlend := Deferred;
    end;
end;
{ @end $7D1F6C }

{ @routine $7D2070 TXTrackPoint_SetOnStateEndPointReached }
procedure TXTrackPoint.SetOnStateEndPointReached(const Name: AnsiString);
begin
  FStopStateIndex := -1;
  FStopState := Name;
end;
{ @end $7D2070 }

{ @routine $7D208C TXTrackPoint_SetOnStateCollectingPointReached }
procedure TXTrackPoint.SetOnStateCollectingPointReached(const Name: AnsiString);
begin
  FMoveStateIndex := -1;
  FMoveState := Name;
end;
{ @end $7D208C }

{ @routine $7D20A8 TXTrackPoint_GetIndexStateEndPointReached }
function TXTrackPoint.GetIndexStateEndPointReached: Integer;
begin
  if FStopStateIndex < 0 then
    FStopStateIndex := TXGameObject(FOwner).FObjectData.FStateMachine.FStateMachine.IndexOfState(FStopState);
  Result := FStopStateIndex;
end;
{ @end $7D20A8 }

{ @routine $7D20D0 TXTrackPoint_GetIndexStateCollectingPointReached }
function TXTrackPoint.GetIndexStateCollectingPointReached: Integer;
begin
  if FMoveStateIndex < 0 then
    FMoveStateIndex := TXGameObject(FOwner).FObjectData.FStateMachine.FStateMachine.IndexOfState(FMoveState);
  Result := FMoveStateIndex;
end;
{ @end $7D20D0 }

{ @routine $7D20F8 TXTrackPoint_SetNewPreset }
procedure TXTrackPoint.SetNewPreset(Value: TXTrackPointPreset);
begin
  if (Value <> FPreset) and (FFormationIndex < 0) then
    if (Value <> nil) and ((FPreset = nil) or (GetMovementMode = mmNone) or (FPresetPhase = tpaSolve)) then SetCurrentPreset(Value)
    else FPendingPreset := Value;
end;
{ @end $7D20F8 }

{ @routine $7D2144 TXTrackPoint_SetCurrentPreset }
procedure TXTrackPoint.SetCurrentPreset(Value: TXTrackPointPreset);
begin
  FPendingPreset := nil;
  if FFormationIndex >= 0 then Exit;
  if (FPreset <> Value) and (Value <> nil) and (FPreset <> nil) then
    if (FCurrentMove <> nil) and (FCurrentMove.Index < Value.GetCount) then
      FCurrentMove := Value.GetItemByIndex(FCurrentMove.Index)
    else FCurrentMove := Value.GetItemByIndex(0);
  FPreset := Value;
  if FPreset <> nil then
  begin
    if FSpeed < FPreset.MinSpeed then FSpeed := FPreset.MinSpeed
    else if FSpeed > FPreset.MaxSpeed then FSpeed := FPreset.MaxSpeed;
    if FCurrentMove = nil then SetNeedMoveStep(FMoveSpeed);
  end;
  if (FPreset <> nil) and (FMode <> mmNone) then TXGameObject(FOwner).FAnimationController.SetOnEndFrameReached(OnPresetEndFrameReached)
  else TXGameObject(FOwner).FAnimationController.SetOnEndFrameReached(nil);
end;
{ @end $7D2144 }

{ @routine $7D223C TXTrackPoint_GetCurrentTargetPoint }
procedure TXTrackPoint.GetCurrentTargetPoint;
var Leader: TXGameObject;
{$IFDEF FPC}
  Group: TXGroup;
{$ENDIF}
begin
{$IFDEF FPC}
  if FUseOverride then FTargetPosition := FOverridePosition
  else
  begin
    Group := TXGroup(TXGameObject(FOwner).FGroup);
    if (FFormationIndex >= 0) and (Group <> nil) then
    begin
      Leader := Group.Flagman;
      if (Leader <> nil) and (Leader <> FOwner) then
        FTargetPosition := Leader.FMoveData.GetFollowPoint(FFormationIndex)
      else FTargetPosition := PAffineVector(@FOwner.FPosition.FCoords)^;
    end
    else if (Integer(FCurrentIndex) >= 0) and (Integer(FCurrentIndex) < FPoints.Count) then
      FTargetPosition := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).Position;
  end;
{$ELSE}
  if FUseOverride then FTargetPosition := FOverridePosition
  else if (FFormationIndex >= 0) and (TXGameObject(FOwner).FGroup <> nil) then
  begin
    Leader := TXGroup(TXGameObject(FOwner).FGroup).Flagman;
    if (Leader <> nil) and (Leader <> FOwner) then
      FTargetPosition := Leader.FMoveData.GetFollowPoint(FFormationIndex)
    else FTargetPosition := FOwner.FPosition.AsAffineVector;
  end
  else if (Integer(FCurrentIndex) >= 0) and (Integer(FCurrentIndex) < GetPointCount) then
    FTargetPosition := TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position;
{$ENDIF}
end;
{ @end $7D223C }

{ @routine $7D2310 TXTrackPoint_SetCurrentTargetPoint }
procedure TXTrackPoint.SetCurrentTargetPoint(Value: TAffineVector);
begin
  FTargetPosition := Value;
  if FUseOverride then FOverridePosition := Value
  else if FCurrentIndex < GetPointCount then
    TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position := Value
  else if GetPointCount > 0 then
    TXTrackPointPointInfo(FPoints[GetPointCount - 1]).Position := Value;
end;
{ @end $7D2310 }

{ @routine $7D23CC TXTrackPoint_SetExtPointEnabled }
procedure TXTrackPoint.SetExtPointEnabled(Value: Boolean);
begin
  FUseOverride := Value;
  GetCurrentTargetPoint;
end;
{ @end $7D23CC }

{ @routine $7D23D8 TXTrackPoint_SetExtPoint }
procedure TXTrackPoint.SetExtPoint(Value: TAffineVector);
begin
  FOverridePosition := Value;
  GetCurrentTargetPoint;
end;
{ @end $7D23D8 }

{ @routine $7D2404 TXTrackPoint_GetObservationTargetVector }
function TXTrackPoint.GetObservationTargetVector: TAffineVector;
begin
  if FTargetObject <> nil then Result := FTargetObject.FPosition.AsAffineVector
  else Result := FFacingOrigin;
end;
{ @end $7D2404 }

{ @routine $7D243C TXTrackPoint_ObservationDirectionReached }
procedure TXTrackPoint.ObservationDirectionReached(Sender: TObject);
begin
  if FFacingScript <> '' then TXGameObject(FOwner).ExecuteState(FFacingScript);
end;
{ @end $7D243C }

{ @routine $7D2458 TXTrackPoint_IsObservationRotatingEnd }
function TXTrackPoint.IsObservationRotatingEnd: Boolean;
var
  Cosine: Single;
  Target, Facing: TAffineVector;
begin
{$IFDEF FPC}
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Target := Facing;
  case FFacingMode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         Target[0] := FTargetObject.FPosition.FCoords[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FTargetObject.FPosition.FCoords[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetCoordinates: begin
         Target[0] := FFacingDirection[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FFacingDirection[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetDirectionVector: begin
         Target[0] := FFacingOrigin[0];
         Target[1] := 0;
         Target[2] := FFacingOrigin[2];
       end;
  end;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Cosine := VectorAngleCosine(Target, Facing);
  Result := Cosine >= FDirectionCosine;
{$ELSE}
  Target := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  case FFacingMode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         VectorSubtract(FTargetObject.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetCoordinates: begin
         VectorSubtract(FFacingDirection, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetDirectionVector: begin
         Target := FFacingOrigin;
         Target[1] := 0;
       end;
  end;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Cosine := VectorAngleCosine(Target, Facing);
  if Cosine < FDirectionCosine then Result := False
  else Result := True;
{$ENDIF}
end;
{ @end $7D2458 }

{ @routine $7D2570 TXTrackPoint_ObservationRotatingEndAngle }
function TXTrackPoint.ObservationRotatingEndAngle(Mode: TXObservationRotatingMode): Single;
var
  Target, Facing: TAffineVector;
begin
{$IFDEF FPC}
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Target := Facing;
  case Mode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         Target[0] := FTargetObject.FPosition.FCoords[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FTargetObject.FPosition.FCoords[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetCoordinates: begin
         Target[0] := FFacingDirection[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FFacingDirection[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetDirectionVector: begin
         Target[0] := FFacingOrigin[0];
         Target[1] := 0;
         Target[2] := FFacingOrigin[2];
       end;
  end;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Result := VectorAngleCosine(Target, Facing);
{$ELSE}
  Target := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  case Mode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         VectorSubtract(FTargetObject.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetCoordinates: begin
         VectorSubtract(FFacingDirection, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetDirectionVector: begin
         Target := FFacingOrigin;
         Target[1] := 0;
       end;
  end;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Result := VectorAngleCosine(Target, Facing);
{$ENDIF}
end;
{ @end $7D2570 }

{ @routine $7D2678 TXTrackPoint_ObservationRotatingEndLeftSide }
function TXTrackPoint.ObservationRotatingEndLeftSide(Mode: TXObservationRotatingMode): Boolean;
var
  Target, Facing: TAffineVector;
begin
{$IFDEF FPC}
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  Target := Facing;
  case Mode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         Target[0] := FTargetObject.FPosition.FCoords[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FTargetObject.FPosition.FCoords[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetCoordinates: begin
         Target[0] := FFacingDirection[0] - FOwner.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FFacingDirection[2] - FOwner.FPosition.FCoords[2];
       end;
    trmToTargetDirectionVector: begin
         Target[0] := FFacingOrigin[0];
         Target[1] := 0;
         Target[2] := FFacingOrigin[2];
       end;
  end;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Result := VectorCrossProduct(Target, Facing)[1] < 0;
{$ELSE}
  Target := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  case Mode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         VectorSubtract(FTargetObject.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetCoordinates: begin
         VectorSubtract(FFacingDirection, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetDirectionVector: begin
         Target := FFacingOrigin;
         Target[1] := 0;
       end;
  end;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Result := VectorCrossProduct(Target, Facing)[1] < 0;
{$ENDIF}
end;
{ @end $7D2678 }

{ @routine $7D2788 TXTrackPoint_SetObservationRotatingMode }
procedure TXTrackPoint.SetObservationRotatingMode(Mode: TXObservationRotatingMode);
var Target, Facing: TAffineVector;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
{$ENDIF}
begin
  if Mode = FFacingMode then Exit;
  FFacingMode := Mode;
  FSelectBySpeed := True;
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  OwnerObj.FActor.FIntervalFactor := 1;
  if FTurnAnimationCycles < 1 then FTurnAnimationCycles := 1;
  if FFacingMode = trmNone then
  begin
    FTurnAnimationCycles := 1;
    if (FStopAnimation <> '') and (FMode = mmNone) then
    begin
      if FPresetScript = '' then SwitchToFrameAnimation(OwnerObj.FActor.CurrentAnimationIndex, False);
      SetCurrentAnimation(FStopAnimation);
    end;
  end
  else
  begin
    SetMovementMode(mmNone);
    if FMoveAnimation <> '' then SetCurrentAnimation(FMoveAnimation);
    Facing := OwnerObj.GetVirtualDirectionTransformed;
    Target := Facing;
    case FFacingMode of
      trmToTargetObject: if FTargetObject <> nil then
         begin
           Target[0] := FTargetObject.FPosition.FCoords[0] - OwnerObj.FPosition.FCoords[0];
           Target[1] := 0;
           Target[2] := FTargetObject.FPosition.FCoords[2] - OwnerObj.FPosition.FCoords[2];
         end;
      trmToTargetCoordinates: begin
           Target[0] := FFacingDirection[0] - OwnerObj.FPosition.FCoords[0];
           Target[1] := 0;
           Target[2] := FFacingDirection[2] - OwnerObj.FPosition.FCoords[2];
         end;
      trmToTargetDirectionVector: begin
           Target[0] := FFacingOrigin[0];
           Target[1] := 0;
           Target[2] := FFacingOrigin[2];
         end;
    end;
    if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
    FTurnAlignment := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
    if FMoveAnimation <> '' then
    begin
      FSelectBySpeed := False;
      OwnerObj.FActor.FIntervalFactor := 1;
    end;
  end;
{$ELSE}
  TXGameObject(FOwner).FActor.FIntervalFactor := 1;
  if FTurnAnimationCycles < 1 then FTurnAnimationCycles := 1;
  if FFacingMode = trmNone then
  begin
    FTurnAnimationCycles := 1;
    if (FStopAnimation <> '') and (FMode = mmNone) then
    begin
      if FPresetScript = '' then SwitchToFrameAnimation(TXGameObject(FOwner).FActor.CurrentAnimationIndex, False);
      SetCurrentAnimation(FStopAnimation);
    end;
  end
  else
  begin
    SetMovementMode(mmNone);
    if FMoveAnimation <> '' then SetCurrentAnimation(FMoveAnimation);
    Target := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    case FFacingMode of
      trmToTargetObject: if FTargetObject <> nil then
         begin
           VectorSubtract(FTargetObject.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector, Target);
           Target[1] := 0;
         end;
      trmToTargetCoordinates: begin
           VectorSubtract(FFacingDirection, FOwner.FPosition.AsAffineVector, Target);
           Target[1] := 0;
         end;
      trmToTargetDirectionVector: begin
           Target := FFacingOrigin;
           Target[1] := 0;
         end;
    end;
    Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
    FTurnAlignment := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
    if FMoveAnimation <> '' then
    begin
      FSelectBySpeed := False;
      TXGameObject(FOwner).FActor.FIntervalFactor := 1;
    end;
  end;
{$ENDIF}
end;
{ @end $7D2788 }

{ @routine $7D297C TXTrackPoint_ArrowTargetReached }
procedure TXTrackPoint.ArrowTargetReached(Sender: TObject);
begin
  if FTurnScript <> '' then TXGameObject(FOwner).ExecuteState(FTurnScript);
end;
{ @end $7D297C }

{ @routine $7D2998 TXTrackPoint_RecalcMoveDistance }
procedure TXTrackPoint.RecalcMoveDistance;
var
  Group: TXGroup;
  I: Integer;
  Point: TXTrackPointPointInfo;
  Distance: Single;
  CountGroupDistance: Boolean;
{$IFDEF FPC}
  PtCount, AlignIdx, CollectIdx: Integer;
  PointsList: PPointerObjectList;
  NextPoint: TXTrackPointPointInfo;
  OwnerPos: PAffineVector;
  RemDist, GrpDist: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  CountGroupDistance := True;
  RemDist := 0;
  GrpDist := 0;
  Group := TXGroup(TXGameObject(FOwner).FGroup);
  OwnerPos := PAffineVector(@FOwner.FPosition.FCoords);
  PtCount := FPoints.Count;
  if (PtCount <= 0) or (FCurrentIndex >= Cardinal(PtCount)) then
  begin
    if FUseOverride then
    begin
      Distance := VectorDistance2D(FOverridePosition, OwnerPos^);
      RemDist := Distance;
      GrpDist := Distance;
    end;
  end
  else
  begin
    PointsList := FPoints.List;
    if Integer(FCurrentIndex) <= PtCount - 2 then
    begin
      if Group <> nil then
      begin
        AlignIdx := Group.FAlignIndex;
        CollectIdx := Group.FCollectingIndex;
      end
      else
      begin
        AlignIdx := 0;
        CollectIdx := 0;
      end;
      Point := TXTrackPointPointInfo(PointsList^[Integer(FCurrentIndex)]);
      for I := Integer(FCurrentIndex) to PtCount - 2 do
      begin
        if (Point.GroupStep > 0) and (Group <> nil) then
        begin
          if Point.GroupStep >= AlignIdx then CountGroupDistance := False;
          if Point.GroupStep >= CollectIdx then
          begin
            if Point.GroupStep > CollectIdx then RemDist := 0;
            Break;
          end;
        end;
        NextPoint := TXTrackPointPointInfo(PointsList^[I + 1]);
        Distance := VectorDistance2D(NextPoint.Position, Point.Position);
        RemDist := RemDist + Distance;
        if CountGroupDistance then GrpDist := GrpDist + Distance;
        Point := NextPoint;
      end;
    end;
    if FUseOverride then
      Distance := VectorDistance2D(FTargetPosition, OwnerPos^) +
        VectorDistance2D(FOverridePosition, TXTrackPointPointInfo(PointsList^[Integer(FCurrentIndex)]).Position)
    else
      Distance := VectorDistance2D(FTargetPosition, OwnerPos^);
    RemDist := RemDist + Distance;
    GrpDist := GrpDist + Distance;
  end;
  FRemainingDistance := RemDist;
  FGroupDistance := GrpDist;
{$ELSE}
  CountGroupDistance := True;
  FRemainingDistance := 0;
  FGroupDistance := 0;
  Group := TXGroup(TXGameObject(FOwner).FGroup);
  if (FCurrentIndex >= FPoints.Count) or (FPoints.Count = 0) then
  begin
    if FUseOverride then
    begin
      Distance := VectorDistance2D(FOverridePosition, FOwner.FPosition.AsAffineVector);
      FRemainingDistance := FRemainingDistance + Distance;
      if CountGroupDistance then FGroupDistance := FGroupDistance + Distance;
    end;
  end
  else
  begin
    for I := FCurrentIndex to FPoints.Count - 2 do
    begin
      Point := TXTrackPointPointInfo(FPoints[I]);
      if (Point.GroupStep > 0) and (Group <> nil) then
      begin
        if Point.GroupStep >= Group.FAlignIndex then CountGroupDistance := False;
        if Point.GroupStep >= Group.FCollectingIndex then
        begin
          if Point.GroupStep > Group.FCollectingIndex then FRemainingDistance := 0;
          Break;
        end;
      end;
      Distance := VectorDistance2D(TXTrackPointPointInfo(FPoints[I + 1]).Position, Point.Position);
      FRemainingDistance := FRemainingDistance + Distance;
      if CountGroupDistance then FGroupDistance := FGroupDistance + Distance;
    end;
    if FUseOverride then
    begin
      Distance := VectorDistance2D(FTargetPosition, FOwner.FPosition.AsAffineVector) +
        VectorDistance2D(FOverridePosition, TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position);
      FRemainingDistance := FRemainingDistance + Distance;
      FGroupDistance := FGroupDistance + Distance;
    end
    else
    begin
      Distance := VectorDistance2D(FTargetPosition, FOwner.FPosition.AsAffineVector);
      FRemainingDistance := FRemainingDistance + Distance;
      FGroupDistance := FGroupDistance + Distance;
    end;
  end;
{$ENDIF}
end;
{ @end $7D2998 }

{ @routine $7D2B88 TXTrackPoint_Create }
constructor TXTrackPoint.Create(Owner: TOSWBaseSceneObject);
begin
  FMoveFlag := False;
  FOwner := Owner;
  FPoints := TPersistentObjectList.Create;
  FPoints.ReleaseStorageOnClear := False;
  FMoveRate := 100;
  FSpeed := 1;
  FTurnRate := 100;
  FTurnSpeed := 10;
  FArrivalRadius := 1;
  FDirectionCosine := 0.988;
  FCurrentIndex := 0;
  FMode := mmNone;
  FTurnMode := [tpsRandomFrame];
  FMoveAnimation := '';
  FStopAnimation := '';
  FStateDistance := 0;
  FStartScript := '';
  FStopState := '';
  FPointScript := '';
  FEndScript := '';
  FMoveState := '';
  FOverrideScript := '';
  FTargetObject := nil;
  FFacingMode := trmNone;
  FFacingOrigin := NullVector;
  FFacingDirection := NullVector;
  FFacingScript := '';
  FUseTurnPosition := False;
  FTurnOrigin := NullVector;
  FTurnTarget := NullVector;
  FTurnDirection := XVector;
  FArrowAngle := 0;
  FArrowStartSpeed := 0;
  FArrowSpeedFactor := 0;
  FTurnValueD0 := 0;
  FArrowTime := 0;
  FArrowTargetEpsilonDistance := 0;
  FArrowAutoChangeDirection := True;
  FTurnScript := '';
  FUseOverride := False;
  FOverridePosition := NullVector;
  FPathIndex := 0;
  FStopStateIndex := -1;
  FMoveStateIndex := -1;
  FFormationIndex := -1;
  FUseSpeedScale := False;
  FSpeedScale := 1;
  FSpeedOffset := 0;
  FSpeedIndex := -1;
end;
{ @end $7D2B88 }

{ @routine $7D2DB4 TXTrackPoint_Destroy }
destructor TXTrackPoint.Destroy;
begin
  if FActiveWallCell <> nil then
  begin
    TXCastleWallCell(FActiveWallCell).SetGameObject(nil);
    FActiveWallCell := nil;
  end;
  if (FMode <> mmNone) and (TXGameObject(FOwner).FGroup <> nil) then
  begin
    TXGroup(TXGameObject(FOwner).FGroup).GameObjectMovementModeChanged(TXGameObject(FOwner), mmNone);
    FMode := mmNone;
  end;
  ClearPoints;
  FPoints.Destroy;
  FFormationPoints.Free;
  inherited Destroy;
end;
{ @end $7D2DB4 }

{ @routine $7D2E38 TXTrackPoint_Assign }
procedure TXTrackPoint.Assign(Source: TXTrackPoint);
begin
  if Source = nil then Exit;
  FMoveFlag := Source.FMoveFlag;
  FPoints.Assign(Source.FPoints);
  FMoveRate := Source.FMoveRate;
  FSpeed := Source.FSpeed;
  FTurnRate := Source.FTurnRate;
  FTurnSpeed := Source.FTurnSpeed;
  FArrivalRadius := Source.FArrivalRadius;
  FDirectionCosine := Source.FDirectionCosine;
  FCurrentIndex := Source.FCurrentIndex;
  FMode := Source.FMode;
  FTurnMode := Source.FTurnMode;
  FMoveAnimation := Source.FMoveAnimation;
  FStopAnimation := Source.FStopAnimation;
  FStateDistance := Source.FStateDistance;
  FStartScript := Source.FStartScript;
  FStopState := Source.FStopState;
  FPointScript := Source.FPointScript;
  FEndScript := Source.FEndScript;
  FMoveState := Source.FMoveState;
  FOverrideScript := Source.FOverrideScript;
  FTargetObject := Source.FTargetObject;
  FFacingMode := Source.FFacingMode;
  FFacingOrigin := Source.FFacingOrigin;
  FFacingDirection := Source.FFacingDirection;
  FFacingScript := Source.FFacingScript;
  FUseOverride := Source.FUseOverride;
  FOverridePosition := Source.FOverridePosition;
  FPathIndex := Source.FPathIndex;
  FUseTurnPosition := Source.FUseTurnPosition;
  FTurnOrigin := Source.FTurnOrigin;
  FTurnTarget := Source.FTurnTarget;
  FTurnDirection := Source.FTurnDirection;
  FArrowAngle := Source.FArrowAngle;
  FArrowStartSpeed := Source.FArrowStartSpeed;
  FArrowSpeedFactor := Source.FArrowSpeedFactor;
  FTurnValueD0 := Source.FTurnValueD0;
  FArrowTime := Source.FArrowTime;
  FArrowTargetEpsilonDistance := Source.FArrowTargetEpsilonDistance;
  FTurnScript := Source.FTurnScript;
  FStopStateIndex := Source.FStopStateIndex;
  FMoveStateIndex := Source.FMoveStateIndex;
  FFormationIndex := Source.FFormationIndex;
end;
{ @end $7D2E38 }

{ @routine $7D3060 TXTrackPoint_NextPointIndex }
function TXTrackPoint.NextPointIndex: Integer;
{$IFDEF FPC}
var
  EndIdx: Integer;
  CurMode: TXMovementMode;
{$ENDIF}
begin
{$IFDEF FPC}
  EndIdx := FPoints.Count - 1;
  if FUseOverride or (FFormationIndex >= 0) or ((FPoints.Count > 0) and (FCurrentIndex < Cardinal(FPoints.Count))) then
    CurMode := FMode
  else CurMode := mmNone;
  case CurMode of
    mmDoTrackListLoop, mmDoTrackListBounceForward:
      begin
        Result := Integer(FCurrentIndex) + 1;
        if Result > EndIdx then
        begin
          Result := Result - EndIdx - 1;
          if Result > EndIdx then Result := EndIdx;
        end;
      end;
    mmNone, mmDoTrackOnce:
      begin
        Result := Integer(FCurrentIndex) + 1;
        if Result > EndIdx then Result := EndIdx;
      end;
    mmDoTrackListBounceBackward:
      begin
        Result := Integer(FCurrentIndex) - 1;
        if Result < 0 then
        begin
          Result := EndIdx - (-Result - 1);
          if Result < 0 then Result := 0;
        end;
      end;
  else
    Result := Integer(FCurrentIndex);
  end;
{$ELSE}
  case GetMovementMode of
    mmDoTrackListLoop, mmDoTrackListBounceForward:
      begin
        Result := FCurrentIndex + 1;
        if Result > GetEndPointIndex then
        begin
          Result := GetStartPointIndex + (Result - GetEndPointIndex - 1);
          if Result > GetEndPointIndex then Result := GetEndPointIndex;
        end;
      end;
    mmNone, mmDoTrackOnce:
      begin
        Result := FCurrentIndex + 1;
        if Result > GetEndPointIndex then Result := GetEndPointIndex;
      end;
    mmDoTrackListBounceBackward:
      begin
        Result := FCurrentIndex - 1;
        if Result < GetStartPointIndex then
        begin
          Result := GetEndPointIndex - (GetStartPointIndex - Result - 1);
          if Result < GetStartPointIndex then Result := GetStartPointIndex;
        end;
      end;
  else
    Result := FCurrentIndex;
  end;
{$ENDIF}
end;
{ @end $7D3060 }

function TXTrackPoint.PrevPointIndex: Integer;
begin
  case GetMovementMode of
    mmDoTrackListLoop, mmDoTrackListBounceForward:
      begin
        Result := FCurrentIndex - 1;
        if Result < GetStartPointIndex then
        begin
          Result := GetEndPointIndex - (GetStartPointIndex - Result - 1);
          if Result < GetStartPointIndex then Result := GetStartPointIndex;
        end;
      end;
    mmNone, mmDoTrackOnce:
      begin
        Result := FCurrentIndex - 1;
        if Result < GetStartPointIndex then Result := GetStartPointIndex;
      end;
    mmDoTrackListBounceBackward:
      begin
        Result := FCurrentIndex + 1;
        if Result > GetEndPointIndex then
        begin
          Result := GetStartPointIndex + (Result - GetEndPointIndex - 1);
          if Result > GetEndPointIndex then Result := GetEndPointIndex;
        end;
      end;
  else
    Result := FCurrentIndex;
  end;
end;

{ @routine $7D3118 TXTrackPoint_GetCollectingIndex }
function TXTrackPoint.GetCollectingIndex(Step: Integer): Integer;
var
  I: Integer;
{$IFDEF FPC}
  PointsList: PPointerObjectList;
  GS: Integer;
{$ENDIF}
begin
{$IFDEF FPC}
  PointsList := FPoints.List;
  for I := 0 to FPoints.Count - 1 do
  begin
    GS := TXTrackPointPointInfo(PointsList^[I]).GroupStep;
    if (GS > 0) and (GS = Step) then
    begin
      Result := I;
      Exit;
    end;
  end;
  Result := -1;
{$ELSE}
  for I := 0 to FPoints.Count - 1 do
    if TXTrackPointPointInfo(FPoints[I]).GroupStep > 0 then
      if OSWGeometry.Round(TXTrackPointPointInfo(FPoints[I]).GroupStep) = Step then
      begin
        Result := I;
        Exit;
      end;
  Result := -1;
{$ENDIF}
end;
{ @end $7D3118 }

{ @routine $7D316C TXTrackPoint_Move }
procedure TXTrackPoint.Move(Delta: Double);
begin
{$IFDEF FPC}
  if (FFormationIndex >= 0) and (TXGameObject(FOwner).FGroup <> nil) then DoMoveFollowTheFlagman(Delta)
  else if (FPreset = nil) or (FPreset.Moves.Count <= 0) then DoMoveNormal(Delta)
  else DoMovePreset(Delta);
{$ELSE}
  if (FFormationIndex >= 0) and (TXGameObject(FOwner).FGroup <> nil) then DoMoveFollowTheFlagman(Delta)
  else if (FPreset = nil) or not FPreset.GetIsValid then DoMoveNormal(Delta)
  else DoMovePreset(Delta);
{$ENDIF}
end;
{ @end $7D316C }

{ @routine $7D31D0 TXTrackPoint_Stop }
procedure TXTrackPoint.Stop;
begin
  SetMovementMode(mmNone);
  if FStopState <> '' then TXGameObject(FOwner).ExecuteStateByIndex(GetIndexStateEndPointReached);
end;
{ @end $7D31D0 }

{ @routine $7D31F8 TXTrackPoint_DoMoveNormal }
procedure TXTrackPoint.DoMoveNormal(Delta: Double);
var
  Position, Target: TAffineVector;
  Distance, BeforeDistance: Single;
  TimeLeft: Double;
  Step: Integer;
  LastPosition: TAffineVector;
  Moved, ScriptRan: Boolean;
  Cosine: Single;
  TargetDirection, Facing, WorldDirection, LeftCenter, RightCenter, TurnOffset: TAffineVector;
  TurnRadius, LeftDistance, RightDistance: Single;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  Group: TXGroup;
  OwnerPos: TAffineVector;
  BeforePosX, BeforePosZ, BeforeTargetX, BeforeTargetZ: Single;
  TurnSign, TurnAngle, TurnStep: Single;
  DoInstantTurn, BeforeDistanceComputed: Boolean;
  EndIdx: Integer;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  Moved := False;
  TimeLeft := Delta + FMovementTimeLeft;
  FMovementTimeLeft := 0;
  ScriptRan := False;
  while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and not ScriptRan and
    (((FPoints.Count > 0) and (FCurrentIndex < Cardinal(FPoints.Count))) or FUseOverride) do
  begin
    Moved := True;
    OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
    BeforePosX := OwnerPos[0];
    BeforePosZ := OwnerPos[2];
    BeforeTargetX := FTargetPosition[0];
    BeforeTargetZ := FTargetPosition[2];
    TargetDirection[0] := BeforeTargetX - BeforePosX;
    TargetDirection[1] := 0;
    TargetDirection[2] := BeforeTargetZ - BeforePosZ;
    WorldDirection := OwnerObj.GetVirtualDirectionTransformed;
    WorldDirection[1] := 0;
    Facing := WorldDirection;
    NormalizeVector(Facing);
    if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
    Cosine := ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1);

    DoInstantTurn := True;
    if Cosine < FDirectionCosine then
    begin
      TurnRadius := (FSpeed / FMoveRate) / (DegToRad(FTurnSpeed) / FTurnRate);
      TurnOffset := VectorRotateAroundY(WorldDirection, Pi / 2);
      TurnOffset := VectorScale(TurnOffset, TurnRadius);
      LeftCenter[0] := OwnerPos[0] + TurnOffset[0];
      LeftCenter[1] := 0;
      LeftCenter[2] := OwnerPos[2] + TurnOffset[2];
      LeftDistance := VectorDistance2D(FTargetPosition, LeftCenter) - FArrivalRadius;
      if LeftDistance >= TurnRadius then
      begin
        RightCenter[0] := OwnerPos[0] - TurnOffset[0];
        RightCenter[1] := 0;
        RightCenter[2] := OwnerPos[2] - TurnOffset[2];
        RightDistance := VectorDistance2D(FTargetPosition, RightCenter) - FArrivalRadius;
        if RightDistance >= TurnRadius then
          DoInstantTurn := False;
      end;
    end;

    if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
      TurnSign := 1
    else
      TurnSign := -1;

    TurnAngle := RadToDeg(ArcCos(Cosine));
    if DoInstantTurn then
      VirtualTurn(TurnAngle * TurnSign)
    else
    begin
      TurnStep := (TimeLeft * 1000) * FastTPIntervalFactor * FTurnSpeed / FTurnRate;
      if TurnStep < TurnAngle then VirtualTurn(TurnStep * TurnSign)
      else VirtualTurn(TurnAngle * TurnSign);
    end;

    DoLerpMove(TimeLeft);
    OwnerPos := PAffineVector(@OwnerObj.FPosition.FCoords)^;
    Position[0] := OwnerPos[0];
    Position[1] := 0;
    Position[2] := OwnerPos[2];
    Distance := VectorDistance2D(FTargetPosition, Position);

    BeforeDistanceComputed := False;
    BeforeDistance := 0;
    if (Distance <= FStateDistance) and not FUseOverride and (FEndScript <> '') then
    begin
      BeforeDistance := System.Sqrt(Sqr(BeforeTargetX - BeforePosX) + Sqr(BeforeTargetZ - BeforePosZ));
      BeforeDistanceComputed := True;
      if BeforeDistance > FStateDistance then
      begin
        EndIdx := FPoints.Count - 1;
        if EndIdx >= 0 then
          LastPosition := TXTrackPointPointInfo(FPoints.List^[EndIdx]).Position
        else
          LastPosition := FTargetPosition;
        LastPosition[1] := 0;
        if ((EndIdx = Integer(FCurrentIndex)) and (FStateDistance > VectorDistance2D(LastPosition, Position))) or
          ((Distance < FStateDistance) and (TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).GroupStep > 0)) then
        begin
          OwnerObj.ExecuteState(FEndScript);
          Distance := VectorDistance2D(FTargetPosition, Position);
        end;
      end;
    end;

    if Distance <= FArrivalRadius then
    begin
      if FUseOverride then
      begin
        SetExtPointEnabled(False);
        if FOverrideScript <> '' then
        begin
          OwnerObj.ExecuteState(FOverrideScript);
          ScriptRan := True;
        end;
      end
      else
      begin
        if (FMode <> mmDoTrackPosition) or
          (BeforeDistanceComputed and (BeforeDistance > FArrivalRadius)) or
          (not BeforeDistanceComputed and IsDist2DGreaterThan(BeforeTargetX - BeforePosX, BeforeTargetZ - BeforePosZ, FArrivalRadius)) then
        begin
          if (TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).GroupStep <> 0) and (FMoveState <> '') then
          begin
            OwnerObj.ExecuteStateByIndex(GetIndexStateCollectingPointReached);
            ScriptRan := True;
          end;
          case FMode of
            mmDoTrackOnce: if FPoints.Count - 1 = Integer(FCurrentIndex) then Stop;
            mmDoTrackListBounceForward: if FPoints.Count - 1 = Integer(FCurrentIndex) then SetMovementMode(mmDoTrackListBounceBackward);
            mmDoTrackListBounceBackward: if Integer(FCurrentIndex) = 0 then SetMovementMode(mmDoTrackListBounceForward);
          end;
          Step := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).GroupStep;
          SetCurrentPointIndex(NextPointIndex);
          Group := TXGroup(OwnerObj.FGroup);
          if Group <> nil then
          begin
            if Step <> 0 then
              Group.GameObjectCollectingReached(OwnerObj, Step);
            gProject.FRecordManager.ActionRecordGameObjectTrackPoint(OwnerObj);
          end;
        end
        else
        begin
          TimeLeft := 0;
          Break;
        end;
      end;
    end;
    if FUseSpeedScale then CheckSkipPoints(FSpeedIndex);
  end;
  if Moved or (ocCollision in OwnerObj.FChanges) then
  begin
    if OwnerObj.FCollisionParticipation then OwnerObj.FCollisionInertia.CollisionChanged;
    OwnerObj.CoordinateChanged(OwnerObj.FPosition);
  end;
  FMovementTimeLeft := TimeLeft;
{$ELSE}
  Moved := False;
  TimeLeft := Delta + FMovementTimeLeft;
  FMovementTimeLeft := 0;
  ScriptRan := False;
  while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and not ScriptRan and
    ((FCurrentIndex < FPoints.Count) or (FUseOverride = True)) do
  begin
    Moved := True;
    SetVector(Position, FOwner.FPosition.GetAsAffineVector);
    Position[1] := 0;
    Target := FTargetPosition;
    Target[1] := 0;
    BeforeDistance := VectorDistance2D(Target, Position);
    TurnRadius := (FSpeed / FMoveRate) / (DegToRad(FTurnSpeed) / FTurnRate);
    WorldDirection := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    WorldDirection[1] := 0;
    TurnOffset := VectorRotateAroundY(WorldDirection, Pi / 2);
    VectorNormalize(TurnOffset);
    TurnOffset := VectorScale(TurnOffset, TurnRadius);
    LeftCenter := VectorAdd(FOwner.FPosition.GetAsAffineVector, TurnOffset);
    LeftCenter[1] := 0;
    LeftDistance := VectorDistance2D(FTargetPosition, LeftCenter) - FArrivalRadius;
    RightCenter := VectorSubtract(FOwner.FPosition.GetAsAffineVector, TurnOffset);
    RightCenter[1] := 0;
    RightDistance := VectorDistance2D(FTargetPosition, RightCenter) - FArrivalRadius;
    VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector, TargetDirection);
    TargetDirection[1] := 0;
    Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    Facing[1] := 0;
    NormalizeVector(Facing);
    if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
    Cosine := ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1);
    if (LeftDistance < TurnRadius) or (RightDistance < TurnRadius) then
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        VirtualTurn(RadToDeg(ArcCos(Cosine)))
      else
        VirtualTurn(-RadToDeg(ArcCos(Cosine)));
    end
    else if Cosine < FDirectionCosine then
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        DoLerpTurn(1, TimeLeft)
      else
        DoLerpTurn(-1, TimeLeft);
    end
    else
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        VirtualTurn(RadToDeg(ArcCos(Cosine)))
      else
        VirtualTurn(-RadToDeg(ArcCos(Cosine)));
    end;

    DoLerpMove(TimeLeft);
    SetVector(Position, FOwner.FPosition.GetAsAffineVector);
    Position[1] := 0;
    Target := FTargetPosition;
    Target[1] := 0;
    Distance := VectorDistance2D(Target, Position);
    if FPoints.Count > 0 then LastPosition := TXTrackPointPointInfo(FPoints[GetEndPointIndex]).Position
    else LastPosition := FTargetPosition;
    LastPosition[1] := 0;
    if (BeforeDistance > FStateDistance) and (Distance <= FStateDistance) then
      if not FUseOverride and (FEndScript <> '') then
        if ((FStateDistance > VectorDistance2D(LastPosition, Position)) and (GetEndPointIndex = Integer(FCurrentIndex))) or
          ((VectorDistance2D(Target, Position) < FStateDistance) and (TXTrackPointPointInfo(FPoints[FCurrentIndex]).GroupStep > 0)) then
          TXGameObject(FOwner).ExecuteState(FEndScript);
    Distance := VectorDistance2D(FTargetPosition, Position);
    if Distance <= FArrivalRadius then
    begin
      if FUseOverride then
      begin
        SetExtPointEnabled(False);
        if FOverrideScript <> '' then
        begin
          TXGameObject(FOwner).ExecuteState(FOverrideScript);
          ScriptRan := True;
        end;
      end
      else
      begin
        if (BeforeDistance > FArrivalRadius) or (FMode <> mmDoTrackPosition) then
        begin
          if (TXTrackPointPointInfo(FPoints[FCurrentIndex]).GroupStep <> 0) and (FMoveState <> '') then
          begin
            TXGameObject(FOwner).ExecuteStateByIndex(GetIndexStateCollectingPointReached);
            ScriptRan := True;
          end;
          case FMode of
            mmDoTrackOnce: if GetEndPointIndex = Integer(FCurrentIndex) then Stop;
            mmDoTrackListBounceForward: if GetEndPointIndex = Integer(FCurrentIndex) then SetMovementMode(mmDoTrackListBounceBackward);
            mmDoTrackListBounceBackward: if GetStartPointIndex = Integer(FCurrentIndex) then SetMovementMode(mmDoTrackListBounceForward);
          end;
          Step := OSWGeometry.Round(TXTrackPointPointInfo(FPoints[FCurrentIndex]).GroupStep);
          SetCurrentPointIndex(NextPointIndex);
          if TXGroup(TXGameObject(FOwner).FGroup) <> nil then
          begin
            if Step <> 0 then
              TXGroup(TXGameObject(FOwner).FGroup).GameObjectCollectingReached(TXGameObject(FOwner), Step);
            gProject.FRecordManager.ActionRecordGameObjectTrackPoint(TXGameObject(FOwner));
          end;
        end
        else
        begin
          TimeLeft := 0;
          Break;
        end;
      end;
    end;
    if FUseSpeedScale then CheckSkipPoints(FSpeedIndex);
  end;
  if Moved or (ocCollision in FOwner.FChanges) then
    with TXGameObject(FOwner) do
    begin
      if FCollisionParticipation then FCollisionInertia.CollisionChanged;
      CoordinateChanged(FPosition);
    end;
  FMovementTimeLeft := TimeLeft;
{$ENDIF}
end;
{ @end $7D31F8 }

{ @routine $7D383C TXTrackPoint_DoMovePreset }
procedure TXTrackPoint.DoMovePreset(Delta: Double);
var
  OwnerObject: TXGameObject;
  Position, Target: TAffineVector;
  Distance, ArrivalRadius: Single;
  TimeLeft: Double;
  Group: TXGroup;
  Moved: Boolean;
{$IFDEF FPC}
  Preset: TXTrackPointPreset;
  Flagman: TXGameObject;
  FlagmanMove: TXTrackPoint;
  PtCount: Integer;
  CurGroupStep: Integer;
  IsAtCollectOrEnd: Boolean;
  FlagmanStopped: Boolean;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObject := TXGameObject(FOwner);
  if FSelectBySpeed then OwnerObject.FActor.FIntervalFactor := 1;
  Moved := False;
  TimeLeft := Delta + FMovementTimeLeft;
  FMovementTimeLeft := 0;
  Group := TXGroup(OwnerObject.FGroup);
  if FMode <> mmNone then
  begin
    if (FPreviousPresetPhase = tpaMove) and (FPresetPhase = tpaMove) and (FMoveSpeed <> FSpeed) then
    begin
      Distance := OwnerObject.FActor.AnimationEndFrame - OwnerObject.FActor.FCurrentFrame;
      Distance := Distance * (OwnerObject.FActor.FMasterObject.FInterval / 1000);
      if Distance < TimeLeft then
      begin
        FMovementTimeLeft := Distance - TimeLeft;
        TimeLeft := Distance;
      end;
    end;

    while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and
      (((FPoints.Count > 0) and (FCurrentIndex < Cardinal(FPoints.Count))) or FUseOverride) do
    begin
      Moved := True;
      if (FPresetTransition = tpasProgress) and (FPreviousPresetPhase = FPresetPhase) then
      begin
        case FPresetPhase of
          tpaStrafeLeft..tpaStrafeBackward: DoMovementPreset_Strafe(TimeLeft);
          tpaMove: DoMovementPreset_Move(TimeLeft);
          tpaTurnLeft..tpaTurnRight: DoMovementPreset_Turn(TimeLeft);
        else
          TimeLeft := 0;
        end;
      end
      else
        TimeLeft := 0;

      Distance := RecalcMoveDistanceWithTarget(Self);
      PtCount := FPoints.Count;
      if (Group <> nil) and (PtCount > 0) and (FCurrentIndex < Cardinal(PtCount)) then
      begin
        CurGroupStep := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).GroupStep;
        IsAtCollectOrEnd := (CurGroupStep = Group.FCollectingIndex) or (Cardinal(PtCount - 1) = FCurrentIndex);
      end
      else
        IsAtCollectOrEnd := True;

      if OwnerObject.FCollisionParticipation and (ocCollision in OwnerObject.FChanges) then
        ArrivalRadius := OwnerObject.FCollisionInertia.FCIIntersectRadius + XMath.Epsilon
      else if (Group = nil) or IsAtCollectOrEnd then
        ArrivalRadius := XMath.Epsilon
      else
        ArrivalRadius := FArrivalRadius;

      if (Distance < ArrivalRadius) and (FUseOverride or (Group = nil) or not IsAtCollectOrEnd) then
        DoMovePresetSwitchPoint;
    end;

    if Moved then
    begin
      FMovementTimeLeft := TimeLeft;
      Preset := FPreset;
      if Preset <> nil then
      begin
        if Group <> nil then
        begin
          Flagman := Group.Flagman;
          if Flagman = OwnerObject then
          begin
            if (Preset.SlowSpeedDist > XMath.Epsilon) and
              (FRemainingDistance <= Preset.SlowSpeedDist) then
              SetTargetMoveStep(TXTrackPointMoveInfo(Preset.Moves.List^[0]).MinSpeed)
            else
              SetTargetMoveStep(FRequestedSpeed);
          end
          else if Flagman <> nil then
          begin
            if FAlignmentToFlagman or Group.FAlignmentToFlagman then
            begin
              FlagmanMove := Flagman.FMoveData;
              FlagmanStopped := (FlagmanMove.FMode = mmNone) or
                (not FlagmanMove.FUseOverride and (FlagmanMove.FFormationIndex < 0) and
                  ((FlagmanMove.FPoints.Count <= 0) or (FlagmanMove.FCurrentIndex >= Cardinal(FlagmanMove.FPoints.Count))));
              if FlagmanStopped then
              begin
                if FGroupDistance > Preset.SlowSpeedDist then
                begin
                  FUsingFlagmanSpeed := True;
                  SetTargetMoveStep(Preset.MaxSpeed);
                end
                else
                begin
                  FUsingFlagmanSpeed := False;
                  SetTargetMoveStep(FRequestedSpeed);
                end;
              end
              else if FGroupDistance > Group.MinY then
              begin
                if (FlagmanMove.FGroupDistance > Group.MinY) and
                  (FlagmanMove.FMoveSpeed > XMath.Epsilon) then
                begin
                  FUsingFlagmanSpeed := True;
                  SetTargetMoveStep(FGroupDistance * FlagmanMove.FMoveSpeed /
                    FlagmanMove.FGroupDistance);
                end;
              end;
            end
            else if FUsingFlagmanSpeed then
            begin
              SetTargetMoveStep(FRequestedSpeed);
              FUsingFlagmanSpeed := False;
            end;
          end;
        end;
      end;
    end;
  end;

  if Moved or (ocCollision in OwnerObject.FChanges) then
  begin
    if OwnerObject.FCollisionParticipation then OwnerObject.FCollisionInertia.CollisionChanged;
    TOSWBaseSceneObject(OwnerObject).CoordinateChanged(OwnerObject.FPosition);
  end;
  if Group <> nil then
  begin
    if (Group.FUnitMinAlign = nil) or (Group.FUnitMinAlign.FMoveData.FGroupDistance > FGroupDistance) then
      Group.FUnitMinAlign := OwnerObject;
    if (Group.FUnitMaxAlign = nil) or (Group.FUnitMaxAlign.FMoveData.FGroupDistance < FGroupDistance) then
      Group.FUnitMaxAlign := OwnerObject;
  end;
{$ELSE}
  if FSelectBySpeed then TXGameObject(FOwner).FActor.FIntervalFactor := 1;
  Moved := False;
  TimeLeft := Delta + FMovementTimeLeft;
  FMovementTimeLeft := 0;
  Group := TXGroup(TXGameObject(FOwner).FGroup);
  if FMode <> mmNone then
  begin
    if (FPreviousPresetPhase = tpaMove) and (FPresetPhase = tpaMove) and (FMoveSpeed <> FSpeed) then
    begin
      Distance := TXGameObject(FOwner).GetEndFrame - TXGameObject(FOwner).GetCurrentFrame;
      Distance := Distance * (TXGameObject(FOwner).GetLODActor.FInterval / 1000);
      if Distance < TimeLeft then
      begin
        FMovementTimeLeft := Distance - TimeLeft;
        TimeLeft := Distance;
      end;
    end;

    while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and
      ((FCurrentIndex < FPoints.Count) or (FUseOverride = True)) do
    begin
      Moved := True;
      SetVector(Position, FOwner.FPosition.GetAsAffineVector);
      Position[1] := 0;
      Target := FTargetPosition;
      Target[1] := 0;
      if (FPresetTransition = tpasProgress) and (FPreviousPresetPhase = FPresetPhase) then
      begin
        case FPresetPhase of
          tpaStrafeLeft..tpaStrafeBackward: DoMovementPreset_Strafe(TimeLeft);
          tpaMove: DoMovementPreset_Move(TimeLeft);
          tpaTurnLeft..tpaTurnRight: DoMovementPreset_Turn(TimeLeft);
        else
          TimeLeft := 0;
        end;
      end
      else
        TimeLeft := 0;

      RecalcMoveDistance;
      SetVector(Position, FOwner.FPosition.GetAsAffineVector);
      Position[1] := 0;
      Target := FTargetPosition;
      Target[1] := 0;
      Distance := VectorDistance2D(Target, Position);

      if TXGameObject(FOwner).FCollisionParticipation and (ocCollision in FOwner.FChanges) then
        ArrivalRadius := TXGameObject(FOwner).FCollisionInertia.FCIIntersectRadius + XMath.Epsilon
      else if (Group = nil) or (FPoints.Count <= Integer(FCurrentIndex)) or
        (TXTrackPointPointInfo(FPoints.Get(FCurrentIndex)).GroupStep = Group.FCollectingIndex) or
        (Cardinal(GetEndPointIndex) = FCurrentIndex) then
        ArrivalRadius := XMath.Epsilon
      else
        ArrivalRadius := FArrivalRadius;

      if (Distance < ArrivalRadius) and
        (FUseOverride or (Group = nil) or ((FCurrentIndex < FPoints.Count) and
          (TXTrackPointPointInfo(FPoints.Get(FCurrentIndex)).GroupStep <> Group.FCollectingIndex) and
          (Cardinal(GetEndPointIndex) <> FCurrentIndex))) then
      begin
        if FUseOverride or (Group = nil) then
          DoMovePresetSwitchPoint
        else if (FCurrentIndex < FPoints.Count) and
          (TXTrackPointPointInfo(FPoints.Get(FCurrentIndex)).GroupStep <> Group.FCollectingIndex) then
          DoMovePresetSwitchPoint;
      end;
    end;

    if Moved then
    begin
      FMovementTimeLeft := TimeLeft;
      if FPreset <> nil then
      begin
        if (Group <> nil) and (Group.Flagman = FOwner) then
        begin
          if (FPreset.SlowSpeedDist > XMath.Epsilon) and
            (FRemainingDistance <= FPreset.SlowSpeedDist) then
            SetTargetMoveStep(FPreset.GetItemByIndex(0).MinSpeed)
          else
            SetTargetMoveStep(FRequestedSpeed);
        end
        else if (Group <> nil) and (Group.Flagman <> nil) then
        begin
          if FAlignmentToFlagman or Group.FAlignmentToFlagman then
          begin
            if Group.Flagman.FMoveData.GetMovementMode = mmNone then
            begin
              if FGroupDistance > FPreset.SlowSpeedDist then
              begin
                FUsingFlagmanSpeed := True;
                SetTargetMoveStep(FPreset.MaxSpeed);
              end
              else
              begin
                FUsingFlagmanSpeed := False;
                SetTargetMoveStep(FRequestedSpeed);
              end;
            end
            else if FGroupDistance > Group.MinY then
            begin
              if (Group.Flagman.FMoveData.FGroupDistance > Group.MinY) and
                (Group.Flagman.FMoveData.FMoveSpeed > XMath.Epsilon) then
              begin
                FUsingFlagmanSpeed := True;
                SetTargetMoveStep(FGroupDistance * Group.Flagman.FMoveData.FMoveSpeed /
                  Group.Flagman.FMoveData.FGroupDistance);
              end;
            end;
          end
          else if FUsingFlagmanSpeed then
          begin
            SetTargetMoveStep(FRequestedSpeed);
            FUsingFlagmanSpeed := False;
          end;
        end;
      end;
    end;
  end;

  if Moved or (ocCollision in FOwner.FChanges) then
  begin
    OwnerObject := TXGameObject(FOwner);
    if OwnerObject.FCollisionParticipation then OwnerObject.FCollisionInertia.CollisionChanged;
    TOSWBaseSceneObject(OwnerObject).CoordinateChanged(OwnerObject.FPosition);
  end;
  if Group <> nil then
  begin
    if (Group.FUnitMinAlign = nil) or (Group.FUnitMinAlign.FMoveData.FGroupDistance > FGroupDistance) then
      Group.FUnitMinAlign := TXGameObject(FOwner);
    if (Group.FUnitMaxAlign = nil) or (Group.FUnitMaxAlign.FMoveData.FGroupDistance < FGroupDistance) then
      Group.FUnitMaxAlign := TXGameObject(FOwner);
  end;
{$ENDIF}
end;
{ @end $7D383C }

{ @routine $7D3D98 TXTrackPoint_DoMovePresetSwitchPoint }
procedure TXTrackPoint.DoMovePresetSwitchPoint;
var
  Step: Integer;
  Group: TXGroup;
begin
  if FUseOverride then
  begin
    SetExtPointEnabled(False);
    if FOverrideScript <> '' then TXGameObject(FOwner).ExecuteState(FOverrideScript);
  end
  else
  begin
    case FMode of
      mmDoTrackOnce: if (Integer(FCurrentIndex) = GetEndPointIndex) or (FCurrentIndex >= FPoints.Count) then Stop;
      mmDoTrackListBounceForward: if GetEndPointIndex = Integer(FCurrentIndex) then SetMovementMode(mmDoTrackListBounceBackward);
      mmDoTrackListBounceBackward: if GetStartPointIndex = Integer(FCurrentIndex) then SetMovementMode(mmDoTrackListBounceForward);
    end;
    if FCurrentIndex >= FPoints.Count then Exit;
    Step := TXTrackPointPointInfo(FPoints[FCurrentIndex]).GroupStep;
    SetCurrentPointIndex(NextPointIndex);
    if (Step > 0) and (TXGameObject(FOwner).FGroup <> nil) then
    begin
      Group := TXGroup(TXGameObject(FOwner).FGroup);
      if Step = Group.FAlignIndex then Group.GameObjectAlignReached(TXGameObject(FOwner), Step);
      SetTargetMoveStep(FRequestedSpeed);
      RecalcMoveDistance;
      if Step = Group.FCollectingIndex then
      begin
        if FMoveState <> '' then TXGameObject(FOwner).ExecuteStateByIndex(GetIndexStateCollectingPointReached);
        Group.GameObjectCollectingReached(TXGameObject(FOwner), Step);
      end;
      gProject.FRecordManager.ActionRecordGameObjectTrackPoint(TXGameObject(FOwner));
    end;
  end;
end;
{ @end $7D3D98 }

{ @routine $7D3F00 TXTrackPoint_DoMovePresetSolve }
procedure TXTrackPoint.DoMovePresetSolve;
var
  Cosine: Single;
  Target, ForwardDirection: TAffineVector;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  RecalcMoveDistance;
  if FRemainingDistance <= FArrivalRadius then
  begin
    DoMovePresetSwitchPoint;
    if GetMovementMode = mmNone then Exit;
    RecalcMoveDistance;
  end;
  if (FPreviousPresetPhase = tpaSolve) and (FPreset.StrafeMoveStep > XMath.Epsilon) and
    (Cardinal(FPoints.Count - 1) = FCurrentIndex) and (FRemainingDistance < FPreset.MaxStrafeDist) then
    case OwnerObj.GetRelativeQuarterExt(FTargetPosition[0], FTargetPosition[1], FTargetPosition[2], 90) of
      rqLeft: FPreviousPresetPhase := tpaStrafeLeft;
      rqFront: FPreviousPresetPhase := tpaStrafeForward;
      rqRight: FPreviousPresetPhase := tpaStrafeRight;
    else
      FPreviousPresetPhase := tpaStrafeBackward;
    end;
  if (FPreviousPresetPhase = tpaSolve) and (FPreset.MaxTurnAngle > XMath.Epsilon) then
  begin
    Target[0] := FTargetPosition[0] - OwnerObj.FPosition.FCoords[0];
    Target[1] := 0;
    Target[2] := FTargetPosition[2] - OwnerObj.FPosition.FCoords[2];
    ForwardDirection := OwnerObj.GetVirtualDirectionTransformed;
    ForwardDirection[1] := 0;
    NormalizeVector(ForwardDirection);
    if VectorEqualsEpsilon(Target, NullVector) then Target := ForwardDirection;
    Cosine := ClampValue(VectorAngleCosine(Target, ForwardDirection), -1, 1);
    if FPreset.MaxTurnAngle * cPIdiv180 < ArcCos(Cosine) then
    begin
      FTurnAlignment := Cosine;
      if VectorCrossProduct(Target, ForwardDirection)[1] > 0 then FPreviousPresetPhase := tpaTurnLeft
      else FPreviousPresetPhase := tpaTurnRight;
    end;
  end;
  if FPreviousPresetPhase = tpaSolve then FPreviousPresetPhase := tpaMove;
{$ELSE}
  RecalcMoveDistance;
  if FRemainingDistance <= FArrivalRadius then
  begin
    DoMovePresetSwitchPoint;
    if GetMovementMode = mmNone then Exit;
    RecalcMoveDistance;
  end;
  if (FPreviousPresetPhase = tpaSolve) and (FPreset.StrafeMoveStep > XMath.Epsilon) and
    (Cardinal(GetEndPointIndex) = FCurrentIndex) and (FRemainingDistance < FPreset.MaxStrafeDist) then
    case TXGameObject(FOwner).GetRelativeQuarterExt(FTargetPosition[0], FTargetPosition[1], FTargetPosition[2], 90) of
      rqLeft: FPreviousPresetPhase := tpaStrafeLeft;
      rqFront: FPreviousPresetPhase := tpaStrafeForward;
      rqRight: FPreviousPresetPhase := tpaStrafeRight;
    else
      FPreviousPresetPhase := tpaStrafeBackward;
    end;
  if (FPreviousPresetPhase = tpaSolve) and (FPreset.MaxTurnAngle > XMath.Epsilon) then
  begin
    VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector, Target);
    Target[1] := 0;
    ForwardDirection := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    ForwardDirection[1] := 0;
    NormalizeVector(ForwardDirection);
    if VectorEqualsEpsilon(Target, NullVector) then Target := ForwardDirection;
    Cosine := ClampValue(VectorAngleCosine(Target, ForwardDirection), -1, 1);
    if FPreset.MaxTurnAngle * cPIdiv180 < ArcCos(Cosine) then
    begin
      FTurnAlignment := Cosine;
      if VectorCrossProduct(Target, ForwardDirection)[1] > 0 then FPreviousPresetPhase := tpaTurnLeft
      else FPreviousPresetPhase := tpaTurnRight;
    end;
  end;
  if FPreviousPresetPhase = tpaSolve then FPreviousPresetPhase := tpaMove;
{$ENDIF}
end;
{ @end $7D3F00 }

{ @routine $7D40E8 TXTrackPoint_DoPresetEndFrameReached }
procedure TXTrackPoint.DoPresetEndFrameReached(var Handled: Boolean);
var
  Target, ForwardDirection: TAffineVector;
  Cosine: Single;
  AnimationIndex: Integer;
  NewMove: TXTrackPointMoveInfo;
begin
  Handled := False;
  if FPreset = nil then Exit;
  if FPresetPhase = tpaMove then
  begin
    if FPreviousPresetPhase = tpaMove then
    begin
      if FMoveSpeed <> FSpeed then
      begin
        if FCurrentMove = nil then SetNeedMoveStep(FSpeed)
        else if FPresetPosition < FPreset.MinSpeed then
        begin
          // Keep the current move below the preset minimum.
        end
        else
        begin
          if FCurrentMove.MinSpeed > FSpeed then
          begin
            NewMove := FCurrentMove.GetPrev;
            if NewMove = FCurrentMove then FMoveSpeed := FSpeed
            else FMoveSpeed := FCurrentMove.MinSpeed;
            FCurrentMove := NewMove;
          end
          else if FCurrentMove.MaxSpeed <= FSpeed then
          begin
            NewMove := FCurrentMove.GetNext;
            if NewMove = FCurrentMove then FMoveSpeed := FSpeed
            else FMoveSpeed := FCurrentMove.MinSpeed;
            FCurrentMove := NewMove;
          end
          else FMoveSpeed := FSpeed;
        end;
      end;
      Handled := True;
      FPresetTransition := tpasProgress;
      AnimationIndex := -1;
      if FRemainingDistance < XMath.Epsilon then
      begin
        AnimationIndex := FCurrentMove.GetAnimIndexStop(FOwner);
        FPresetTransition := tpasStop;
        FPreviousPresetPhase := tpaSolve;
      end
      else if FCurrentMove.MaxTurnAngle > XMath.Epsilon then
      begin
        VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector, Target);
        Target[1] := 0;
        ForwardDirection := TXGameObject(FOwner).GetVirtualDirectionTransformed;
        ForwardDirection[1] := 0;
        NormalizeVector(ForwardDirection);
        if VectorEqualsEpsilon(Target, NullVector) then Target := ForwardDirection;
        Cosine := ClampValue(VectorAngleCosine(Target, ForwardDirection), -1, 1);
        if FCurrentMove.MaxTurnAngle * cPIdiv180 < ArcCos(Cosine) then
        begin
          if VectorCrossProduct(Target, ForwardDirection)[1] < 0 then
            AnimationIndex := FCurrentMove.GetAnimIndexTLeft(FOwner)
          else AnimationIndex := FCurrentMove.GetAnimIndexTRight(FOwner);
        end;
      end;
      if AnimationIndex < 0 then
      begin
        if (FPreviousMove = FCurrentMove) or (FPreviousMove = nil) then
          AnimationIndex := FCurrentMove.GetAnimIndexCycle(FOwner)
        else if FPreviousMove.Owner <> FCurrentMove.Owner then
          AnimationIndex := FCurrentMove.GetAnimIndexCycle(FOwner)
        else if FPreviousMove.MinSpeed > FCurrentMove.MinSpeed then
          AnimationIndex := FPreviousMove.GetAnimIndexDec(FOwner)
        else AnimationIndex := FPreviousMove.GetAnimIndexInc(FOwner);
      end;
      FPreviousMove := FCurrentMove;
      if (AnimationIndex >= 0) and (AnimationIndex <> TXGameObject(FOwner).FActor.CurrentAnimationIndex) then
        SwitchToFrameAnimationController(AnimationIndex, FAnimationMode);
      Exit;
    end;
    FSelectBySpeed := True;
    if FPresetTransition = tpasProgress then
    begin
      AnimationIndex := FCurrentMove.GetAnimIndexStop(FOwner);
      if AnimationIndex <> TXGameObject(FOwner).FActor.CurrentAnimationIndex then
      begin
        Handled := True;
        FPresetTransition := tpasStop;
        FPreviousPresetPhase := tpaSolve;
        FPreviousMove := FCurrentMove;
        if AnimationIndex >= 0 then SwitchToFrameAnimationController(AnimationIndex, FAnimationMode);
        Exit;
      end;
    end;
    FPresetTransition := tpasStart;
    FPresetPhase := tpaSolve;
  end
  else if FPresetPhase in [tpaTurnLeft, tpaTurnRight] then
  begin
    if FPreviousPresetPhase in [tpaTurnLeft, tpaTurnRight] then
    begin
      Handled := True;
      FPresetTransition := tpasProgress;
      FPresetPhase := FPreviousPresetPhase;
      if FPresetPhase = tpaTurnLeft then AnimationIndex := FPreset.GetAnimIndexIdleTurnLeft(FOwner)
      else AnimationIndex := FPreset.GetAnimIndexIdleTurnRight(FOwner);
      FPreviousMove := FCurrentMove;
      if (AnimationIndex >= 0) and (AnimationIndex <> TXGameObject(FOwner).FActor.CurrentAnimationIndex) then
        SwitchToFrameAnimationController(AnimationIndex, FAnimationMode);
      Exit;
    end;
    FPresetTransition := tpasStart;
    FPresetPhase := tpaSolve;
  end
  else if FPresetPhase in [tpaStrafeLeft..tpaStrafeBackward] then
  begin
    Handled := True;
    if FPreviousPresetPhase in [tpaStrafeLeft..tpaStrafeBackward] then
    begin
      if FMoveSpeed <> FSpeed then SetNeedMoveStep(FSpeed);
      Handled := True;
      FPresetPhase := FPreviousPresetPhase;
      FPresetTransition := tpasProgress;
      if FRemainingDistance > FArrivalRadius then
        case FPresetPhase of
          tpaStrafeLeft: AnimationIndex := FPreset.GetAnimIndexLeft(FOwner);
          tpaStrafeRight: AnimationIndex := FPreset.GetAnimIndexRight(FOwner);
          tpaStrafeBackward: AnimationIndex := FPreset.GetAnimIndexBackward(FOwner);
        else
          AnimationIndex := FPreset.GetAnimIndexForward(FOwner);
        end
      else AnimationIndex := FPreset.GetAnimIndexIdle(FOwner);
      if (AnimationIndex >= 0) and (AnimationIndex <> TXGameObject(FOwner).FActor.CurrentAnimationIndex) then
        SwitchToFrameAnimationController(AnimationIndex, FAnimationMode);
      FPreviousMove := FCurrentMove;
      Exit;
    end;
    FPresetTransition := tpasStart;
    FPresetPhase := tpaSolve;
  end;
  if FPresetPhase = tpaSolve then
  begin
    FSelectBySpeed := True;
    if FPreviousPresetPhase = tpaMove then
    begin
      Handled := True;
      FPresetTransition := tpasStart;
      FPresetPhase := tpaMove;
      FUsingFlagmanSpeed := False;
      if FPreset.ZeroStart then SetNeedMoveStep(FPreset.GetItemByIndex(0).MinSpeed)
      else SetNeedMoveStep(FSpeed);
      AnimationIndex := FCurrentMove.GetAnimIndexStart(FOwner);
      FPreviousMove := FCurrentMove;
      if (AnimationIndex >= 0) and (AnimationIndex <> TXGameObject(FOwner).FActor.CurrentAnimationIndex) then
        SwitchToFrameAnimationController(AnimationIndex, FAnimationMode);
      Exit;
    end;
    if FPreviousPresetPhase in [tpaTurnLeft, tpaTurnRight] then
    begin
      FPresetTransition := tpasStart;
      FPresetPhase := FPreviousPresetPhase;
      DoPresetEndFrameReached(Handled);
      Exit;
    end;
    if FPreviousPresetPhase in [tpaStrafeLeft..tpaStrafeBackward] then
    begin
      FPresetTransition := tpasStart;
      FPresetPhase := FPreviousPresetPhase;
      DoPresetEndFrameReached(Handled);
      Exit;
    end;
    if FPreviousPresetPhase = tpaSolve then
    begin
      DoMovePresetSolve;
      if FPreviousPresetPhase <> tpaSolve then DoPresetEndFrameReached(Handled);
    end;
  end;
end;
{ @end $7D40E8 }

{ @routine $7D4714 TXTrackPoint_ForceAnimationFrameUpdate }
procedure TXTrackPoint.ForceAnimationFrameUpdate;
var Handled: Boolean;
begin
  if FPreset <> nil then OnPresetEndFrameReached(TXGameObject(FOwner).FAnimationController, Handled);
end;
{ @end $7D4714 }

{ @routine $7D4730 TXTrackPoint_OnPresetEndFrameReached }
procedure TXTrackPoint.OnPresetEndFrameReached(Sender: TObject; var Handled: Boolean);
begin
  if FPendingPreset <> nil then
  begin
    FPendingAnimation := '';
    if FPresetScript <> '' then TXGameObject(FOwner).ExecuteState(FPresetScript);
    SetCurrentPreset(FPendingPreset);
  end;
  if FPendingAnimation <> '' then
  begin
    Handled := True;
    SwitchToFrameAnimationController(FPendingAnimation, FAnimationMode);
    FPendingAnimation := '';
  end
  else DoPresetEndFrameReached(Handled);
end;
{ @end $7D4730 }

{ @routine $7D47A8 TXTrackPoint_Observation }
procedure TXTrackPoint.Observation(Delta: Double);
var
  Target, Facing: TAffineVector;
  Angle: Single;
  Turning: Boolean;
{$IFDEF FPC}
  OwnerObj: TXGameObject;
  Step, Sign: Single;
{$ENDIF}
begin
  if FFacingMode = trmNone then Exit;
{$IFDEF FPC}
  OwnerObj := TXGameObject(FOwner);
  Facing := OwnerObj.GetVirtualDirectionTransformed;
  Target := Facing;
  case FFacingMode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         Target[0] := FTargetObject.FPosition.FCoords[0] - OwnerObj.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FTargetObject.FPosition.FCoords[2] - OwnerObj.FPosition.FCoords[2];
       end;
    trmToTargetCoordinates: begin
         Target[0] := FFacingDirection[0] - OwnerObj.FPosition.FCoords[0];
         Target[1] := 0;
         Target[2] := FFacingDirection[2] - OwnerObj.FPosition.FCoords[2];
       end;
    trmToTargetDirectionVector: begin
         Target[0] := FFacingOrigin[0];
         Target[1] := 0;
         Target[2] := FFacingOrigin[2];
       end;
  end;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  if VectorCrossProduct(Target, Facing)[1] > 0 then Sign := 1
  else Sign := -1;
  Target[1] := 0;
  Facing[1] := 0;
  NormalizeVector(Facing);
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
  Step := FTurnSpeed * ((Delta * 1000) * FastTPIntervalFactor) / FTurnRate;
  Turning := Step < Angle;
  if Turning then VirtualTurn(Step * Sign)
  else VirtualTurn(Angle * Sign);
  OwnerObj.CoordinateChanged(OwnerObj.FDirection);
  if not Turning or (FTurnSpeed < XMath.Epsilon) then
  begin
    SetObservationRotatingMode(trmNone);
    ObservationDirectionReached(Self);
  end
  else if FMoveAnimation <> '' then
  begin
    FSelectBySpeed := False;
    OwnerObj.FActor.FIntervalFactor := 1;
  end;
{$ELSE}
  Target := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  case FFacingMode of
    trmToTargetObject: if FTargetObject <> nil then
       begin
         VectorSubtract(FTargetObject.FPosition.AsAffineVector, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetCoordinates: begin
         VectorSubtract(FFacingDirection, FOwner.FPosition.AsAffineVector, Target);
         Target[1] := 0;
       end;
    trmToTargetDirectionVector: begin
         Target := FFacingOrigin;
         Target[1] := 0;
       end;
  end;
  Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
  if VectorEqualsEpsilon(Target, NullVector) then Target := Facing;
  Angle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(Target, Facing), -1, 1)));
  if VectorCrossProduct(Target, Facing)[1] > 0 then Turning := DoLerpTurn(1, Delta, Target)
  else Turning := DoLerpTurn(-1, Delta, Target);
  FOwner.CoordinateChanged(FOwner.FDirection);
  if not Turning or (FTurnSpeed < XMath.Epsilon) then
  begin
    SetObservationRotatingMode(trmNone);
    ObservationDirectionReached(Self);
  end
  else if FMoveAnimation <> '' then
  begin
    FSelectBySpeed := False;
    TXGameObject(FOwner).FActor.FIntervalFactor := 1;
  end;
{$ENDIF}
end;
{ @end $7D47A8 }

{ @routine $7D496C TXTrackPoint_Arrow }
procedure TXTrackPoint.Arrow(Delta: Double);
{$IFDEF FPC}
var
  OwnerObj: TXGameObject;
  AngleRad, DistSq, SpeedTime: Single;
  CosA, SinA, HorizSpeed, TravelDist, TotalTime: Double;
  Arrived: Boolean;
{$ENDIF}
begin
  if FUseTurnPosition then
  begin
{$IFDEF FPC}
    FArrowTime := Delta * ActiveManager.GetCurrentIntervalFactor * FArrowSpeedFactor + FArrowTime;
    if FArrowTime > 0 then
    begin
      OwnerObj := TXGameObject(FOwner);
      AngleRad := DegToRad(FArrowAngle);
      CosA := Cos(AngleRad);
      HorizSpeed := CosA * FArrowStartSpeed;
      DistSq := Sqr(FTurnOrigin[0] - FTurnTarget[0]) + Sqr(FTurnOrigin[2] - FTurnTarget[2]);
      Arrived := False;
      TotalTime := 0;
      if HorizSpeed > 0 then
      begin
        TravelDist := HorizSpeed * FArrowTime;
        if DistSq <= TravelDist * TravelDist * 1.0001 then
        begin
          TotalTime := System.Sqrt(DistSq) / HorizSpeed;
          Arrived := TotalTime < FArrowTime;
        end;
      end
      else
      begin
        TotalTime := System.Sqrt(DistSq) / HorizSpeed;
        Arrived := TotalTime < FArrowTime;
      end;

      if Arrived then
      begin
        FUseTurnPosition := False;
        FArrowTime := TotalTime;
        OwnerObj.FPosition.FCoords[0] := FTurnTarget[0];
        OwnerObj.FPosition.FCoords[2] := FTurnTarget[2];
        if tpsArrowNotRaycast in FTurnMode then
          OwnerObj.FPosition.FCoords[1] := FTurnTarget[1]
        else
          OwnerObj.FPosition.FCoords[1] := gProject.GetTerrain.RayCastIntersect2(
            OwnerObj.FPosition.FCoords[0], -OwnerObj.FPosition.FCoords[2]);
        FTurnDirection[1] := FTurnDirection[1] - Random - 0.1;
        NormalizeVector(FTurnDirection);
        OwnerObj.FDirection.SetDirectAffine(FTurnDirection);
        OwnerObj.PositionChanged;
        OwnerObj.CoordinateChanged(OwnerObj.FDirection);
        ArrowTargetReached(Self);
      end
      else
      begin
        SinA := Sin(AngleRad);
        SpeedTime := FArrowStartSpeed * FArrowTime;
        OwnerObj.FPosition.FCoords[0] := CosA * (SpeedTime * FTurnDirection[0]) + FTurnOrigin[0];
        OwnerObj.FPosition.FCoords[1] := SinA * SpeedTime -
          Sqr(FArrowTime) * TurnGravity / 2 + FTurnOrigin[1];
        OwnerObj.FPosition.FCoords[2] := CosA * (SpeedTime * FTurnDirection[2]) + FTurnOrigin[2];
        if FArrowAutoChangeDirection then
        begin
          FTurnDirection[1] := (SinA * FArrowStartSpeed - FArrowTime * TurnGravity) / HorizSpeed;
          OwnerObj.FDirection.FCoords[0] := FTurnDirection[0];
          OwnerObj.FDirection.FCoords[1] := FTurnDirection[1];
          OwnerObj.FDirection.FCoords[2] := FTurnDirection[2];
        end;
        OwnerObj.PositionChanged;
        OwnerObj.CoordinateChanged(OwnerObj.FDirection);
      end;
    end;
{$ELSE}
    FArrowTime := Delta * ActiveManager.GetCurrentIntervalFactor * FArrowSpeedFactor + FArrowTime;
    if FArrowTime > 0 then
    begin
      if VectorDistance2D(FTurnOrigin, FTurnTarget) / (Cos(DegToRad(FArrowAngle)) * FArrowStartSpeed) < FArrowTime then
      begin
        FUseTurnPosition := False;
        FArrowTime := VectorDistance2D(FTurnOrigin, FTurnTarget) / (Cos(DegToRad(FArrowAngle)) * FArrowStartSpeed);
        FOwner.FPosition.FCoords[0] := FTurnTarget[0];
        FOwner.FPosition.FCoords[2] := FTurnTarget[2];
        if tpsArrowNotRaycast in FTurnMode then
          FOwner.FPosition.FCoords[1] := FTurnTarget[1]
        else
          FOwner.FPosition.FCoords[1] := gProject.GetTerrain.RayCastIntersect2(
            FOwner.FPosition.FCoords[0], -FOwner.FPosition.FCoords[2]);
        FTurnDirection[1] := FTurnDirection[1] - Random - 0.1;
        NormalizeVector(FTurnDirection);
        FOwner.FDirection.SetDirectAffine(FTurnDirection);
        TXGameObject(FOwner).PositionChanged;
        FOwner.CoordinateChanged(FOwner.FDirection);
        ArrowTargetReached(Self);
      end
      else
      begin
        FOwner.FPosition.FCoords[0] := Cos(DegToRad(FArrowAngle)) *
          (FArrowStartSpeed * FArrowTime * FTurnDirection[0]) + FTurnOrigin[0];
        FOwner.FPosition.FCoords[1] := Sin(DegToRad(FArrowAngle)) * (FArrowStartSpeed * FArrowTime) -
          Sqr(FArrowTime) * TurnGravity / 2 + FTurnOrigin[1];
        FOwner.FPosition.FCoords[2] := Cos(DegToRad(FArrowAngle)) *
          (FArrowStartSpeed * FArrowTime * FTurnDirection[2]) + FTurnOrigin[2];
        if FArrowAutoChangeDirection then
        begin
          FTurnDirection[1] := (Sin(DegToRad(FArrowAngle)) * FArrowStartSpeed - FArrowTime * TurnGravity) /
            (Cos(DegToRad(FArrowAngle)) * FArrowStartSpeed);
          FOwner.FDirection.FCoords[0] := FTurnDirection[0];
          FOwner.FDirection.FCoords[1] := FTurnDirection[1];
          FOwner.FDirection.FCoords[2] := FTurnDirection[2];
        end;
        TXGameObject(FOwner).PositionChanged;
        FOwner.CoordinateChanged(FOwner.FDirection);
      end;
    end;
{$ENDIF}
  end;
end;
{ @end $7D496C }

{ @routine $7D4C44 TXTrackPoint_GetPointDirection }
function TXTrackPoint.GetPointDirection(Index: Integer): TAffineVector;
var
  First, Next: Integer;
begin
  if (Index >= 0) and (Index < FPoints.Count) then
  begin
    First := Index;
    case GetMovementMode of
      mmDoTrackListLoop, mmDoTrackListBounceForward:
        begin
          Next := Index + 1;
          if Next > GetEndPointIndex then
          begin
            Next := GetStartPointIndex + (Next - GetEndPointIndex - 1);
            if Next > GetEndPointIndex then Next := GetEndPointIndex;
          end;
        end;
      mmNone, mmDoTrackOnce:
        begin
          Next := Index + 1;
          if Next > GetEndPointIndex then
          begin
            Next := GetEndPointIndex;
            First := GetEndPointIndex - 1;
            if First < 0 then First := 0;
          end;
        end;
      mmDoTrackListBounceBackward:
        begin
          Next := Index - 1;
          if Next < GetStartPointIndex then
          begin
            Next := GetEndPointIndex - (GetStartPointIndex - Next - 1);
            if Next < GetStartPointIndex then Next := GetStartPointIndex;
          end;
        end;
    else
      Next := Index;
    end;
    if Next <> First then
    begin
      Result := VectorSubtract(TXTrackPointPointInfo(FPoints[Next]).Position, TXTrackPointPointInfo(FPoints[First]).Position);
      Result[1] := 0;
      NormalizeVector(Result);
    end
    else Result := XVector;
  end
  else Result := XVector;
end;
{ @end $7D4C44 }

{ @routine $7D4D78 TXTrackPoint_GetCurrentPointDirection }
function TXTrackPoint.GetCurrentPointDirection: TAffineVector;
begin
  if Integer(FCurrentIndex) > 0 then
  begin
    Result := VectorSubtract(TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position,
      TXTrackPointPointInfo(FPoints[FCurrentIndex - 1]).Position);
    Result[1] := 0;
    NormalizeVector(Result);
  end
  else Result := XVector;
end;
{ @end $7D4D78 }

{ @routine $7D4DD4 TXTrackPoint_LoadFromBinStream }
procedure TXTrackPoint.LoadFromBinStream(Stream: TStream);
var
  I, N, Version: Integer;
  X, Y, Z: Single;
  Name: AnsiString;
begin
  if Stream = nil then Exit;
  ClearPoints;
  Stream.Read(N, SizeOf(N));
  for I := 0 to N - 1 do
  begin
    Stream.Read(X, SizeOf(X));
    Stream.Read(Y, SizeOf(Y));
    Stream.Read(Z, SizeOf(Z));
    AddPoint(AffineVectorMake(X, Y, Z));
  end;
  Stream.Read(FMoveRate, SizeOf(FMoveRate));
  Stream.Read(FSpeed, SizeOf(FSpeed));
  Stream.Read(FTurnRate, SizeOf(FTurnRate));
  Stream.Read(FTurnSpeed, SizeOf(FTurnSpeed));
  FMoveAnimation := LoadStrStream(Stream);
  FStopAnimation := LoadStrStream(Stream);
  Stream.Read(FCurrentIndex, SizeOf(FCurrentIndex));
  Stream.Read(FMode, SizeOf(FMode));
  Stream.Read(FArrivalRadius, SizeOf(FArrivalRadius));
  Stream.Read(FDirectionCosine, SizeOf(FDirectionCosine));
  Stream.Read(FTurnMode, SizeOf(FTurnMode));
  FStartScript := LoadStrStream(Stream);
  FStopState := LoadStrStream(Stream);
  FPointScript := LoadStrStream(Stream);
  FMoveState := LoadStrStream(Stream);
  FEndScript := LoadStrStream(Stream);
  Stream.Read(N, SizeOf(N));
  if N <> 0 then
  begin
    FOverrideScript := LoadStrStream(Stream);
    Stream.Read(FUseOverride, SizeOf(FUseOverride));
    Stream.Read(FOverridePosition, SizeOf(FOverridePosition));
  end;
  Stream.Read(FStateDistance, SizeOf(FStateDistance));
  Stream.Read(FMoveFlag, SizeOf(FMoveFlag));
  Stream.Read(FFacingMode, SizeOf(FFacingMode));
  Stream.Read(FFacingOrigin, SizeOf(FFacingOrigin));
  Stream.Read(FFacingDirection, SizeOf(FFacingDirection));
  FFacingScript := LoadStrStream(Stream);
  Stream.Read(FUseTurnPosition, SizeOf(FUseTurnPosition));
  Stream.Read(FTurnOrigin, SizeOf(FTurnOrigin));
  Stream.Read(FTurnTarget, SizeOf(FTurnTarget));
  Stream.Read(FTurnDirection, SizeOf(FTurnDirection));
  Stream.Read(FArrowAngle, SizeOf(FArrowAngle));
  Stream.Read(FArrowStartSpeed, SizeOf(FArrowStartSpeed));
  Stream.Read(FArrowSpeedFactor, SizeOf(FArrowSpeedFactor));
  Stream.Read(FTurnValueD0, SizeOf(FTurnValueD0));
  Stream.Read(FArrowTime, SizeOf(FArrowTime));
  Stream.Read(FArrowTargetEpsilonDistance, SizeOf(FArrowTargetEpsilonDistance));
  FTurnScript := LoadStrStream(Stream);
  Stream.Read(I, SizeOf(I));
  if I = 1 then
  begin
    for I := 0 to FPoints.Count - 1 do
      Stream.Read(TXTrackPointPointInfo(FPoints[I]).GroupStep, SizeOf(Integer));
    Name := LoadStrStream(Stream);
    FPreset := gProject.Resources.TrackPointPresets.GetItemByName(Name);
    Stream.Read(I, SizeOf(I));
    if (I >= 0) and (FPreset <> nil) then FPreviousMove := FPreset.GetItemByIndex(I)
    else FPreviousMove := nil;
    Stream.Read(I, SizeOf(I));
    if (I >= 0) and (FPreset <> nil) then FCurrentMove := FPreset.GetItemByIndex(I)
    else FCurrentMove := nil;
    Name := LoadStrStream(Stream);
    FPendingPreset := gProject.Resources.TrackPointPresets.GetItemByName(Name);
    Stream.Read(FPresetPosition, SizeOf(FPresetPosition));
    Stream.Read(FRemainingDistance, SizeOf(FRemainingDistance));
    Stream.Read(FGroupDistance, SizeOf(FGroupDistance));
    Stream.Read(FPresetPhase, SizeOf(FPresetPhase));
    Stream.Read(FPresetTransition, SizeOf(FPresetTransition));
    Stream.Read(FPreviousPresetPhase, SizeOf(FPreviousPresetPhase));
    Stream.Read(FAnimationMode, SizeOf(FAnimationMode));
    Stream.Read(FSelectBySpeed, SizeOf(FSelectBySpeed));
    Stream.Read(FMoveSpeed, SizeOf(FMoveSpeed));
    Stream.Read(FRequestedSpeed, SizeOf(FRequestedSpeed));
    Stream.Read(FAlignmentToFlagman, SizeOf(FAlignmentToFlagman));
    Stream.Read(FUsingFlagmanSpeed, SizeOf(FUsingFlagmanSpeed));
    FPresetScript := LoadStrStream(Stream);
    FPendingAnimation := LoadStrStream(Stream);
    Stream.Read(FTurnAlignment, SizeOf(FTurnAlignment));
    Stream.Read(FTurnAnimationCycles, SizeOf(FTurnAnimationCycles));
    if (FPreset <> nil) and (FMode <> mmNone) then
      TXGameObject(FOwner).FAnimationController.SetOnEndFrameReached(OnPresetEndFrameReached)
    else
      TXGameObject(FOwner).FAnimationController.SetOnEndFrameReached(nil);
  end;
  Stream.Read(FMovementTimeLeft, SizeOf(FMovementTimeLeft));
  Stream.Read(FPathIndex, SizeOf(FPathIndex));
  Stream.Read(Version, SizeOf(Version));
  if Version >= 1 then
  begin
    Stream.Read(FUseSpeedScale, SizeOf(FUseSpeedScale));
    Stream.Read(FSpeedScale, SizeOf(FSpeedScale));
    Stream.Read(FSpeedOffset, SizeOf(FSpeedOffset));
    Stream.Read(FSpeedIndex, SizeOf(FSpeedIndex));
    Stream.Seek(Int64(4), soCurrent);
  end;
  if Version >= 2 then
    for I := 0 to FPoints.Count - 1 do
      Stream.Read(TXTrackPointPointInfo(FPoints[I]).Flag, SizeOf(Byte));
  GetCurrentTargetPoint;
end;
{ @end $7D4DD4 }

{ @routine $7D5494 TXTrackPoint_SaveToBinStream }
procedure TXTrackPoint.SaveToBinStream(Stream: TStream);
var
  I, N, Version: Integer;
  X, Y, Z: Single;
  Point: TXTrackPointPointInfo;
begin
  if Stream <> nil then
  begin
    N := FPoints.Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to FPoints.Count - 1 do
    begin
      Point := TXTrackPointPointInfo(FPoints[I]);
      X := Point.Position[0];
      Y := Point.Position[1];
      Z := Point.Position[2];
      Stream.Write(X, SizeOf(X));
      Stream.Write(Y, SizeOf(Y));
      Stream.Write(Z, SizeOf(Z));
    end;
    Stream.Write(FMoveRate, SizeOf(FMoveRate));
    Stream.Write(FSpeed, SizeOf(FSpeed));
    Stream.Write(FTurnRate, SizeOf(FTurnRate));
    Stream.Write(FTurnSpeed, SizeOf(FTurnSpeed));
    SaveStrStream(Stream, FMoveAnimation);
    SaveStrStream(Stream, FStopAnimation);
    Stream.Write(FCurrentIndex, SizeOf(FCurrentIndex));
    Stream.Write(FMode, SizeOf(FMode));
    Stream.Write(FArrivalRadius, SizeOf(FArrivalRadius));
    Stream.Write(FDirectionCosine, SizeOf(FDirectionCosine));
    Stream.Write(FTurnMode, SizeOf(FTurnMode));
    SaveStrStream(Stream, FStartScript);
    SaveStrStream(Stream, FStopState);
    SaveStrStream(Stream, FPointScript);
    SaveStrStream(Stream, FMoveState);
    SaveStrStream(Stream, FEndScript);
    N := 1;
    Stream.Write(N, SizeOf(N));
    SaveStrStream(Stream, FOverrideScript);
    Stream.Write(FUseOverride, SizeOf(FUseOverride));
    Stream.Write(FOverridePosition, SizeOf(FOverridePosition));
    Stream.Write(FStateDistance, SizeOf(FStateDistance));
    Stream.Write(FMoveFlag, SizeOf(FMoveFlag));
    Stream.Write(FFacingMode, SizeOf(FFacingMode));
    Stream.Write(FFacingOrigin, SizeOf(FFacingOrigin));
    Stream.Write(FFacingDirection, SizeOf(FFacingDirection));
    SaveStrStream(Stream, FFacingScript);
    Stream.Write(FUseTurnPosition, SizeOf(FUseTurnPosition));
    Stream.Write(FTurnOrigin, SizeOf(FTurnOrigin));
    Stream.Write(FTurnTarget, SizeOf(FTurnTarget));
    Stream.Write(FTurnDirection, SizeOf(FTurnDirection));
    Stream.Write(FArrowAngle, SizeOf(FArrowAngle));
    Stream.Write(FArrowStartSpeed, SizeOf(FArrowStartSpeed));
    Stream.Write(FArrowSpeedFactor, SizeOf(FArrowSpeedFactor));
    Stream.Write(FTurnValueD0, SizeOf(FTurnValueD0));
    Stream.Write(FArrowTime, SizeOf(FArrowTime));
    Stream.Write(FArrowTargetEpsilonDistance, SizeOf(FArrowTargetEpsilonDistance));
    SaveStrStream(Stream, FTurnScript);
    I := 1;
    Stream.Write(I, SizeOf(I));
    for I := 0 to FPoints.Count - 1 do
      Stream.Write(TXTrackPointPointInfo(FPoints[I]).GroupStep, SizeOf(Integer));
    if (FPreset <> nil) and (FPreset.Name <> '') then
    begin
      SaveStrStream(Stream, FPreset.Name);
      I := FPreset.IndexOf(FPreviousMove);
      Stream.Write(I, SizeOf(I));
      I := FPreset.IndexOf(FCurrentMove);
      Stream.Write(I, SizeOf(I));
    end
    else
    begin
      SaveStrStream(Stream, '');
      I := -1;
      Stream.Write(I, SizeOf(I));
      Stream.Write(I, SizeOf(I));
    end;
    if FPendingPreset <> nil then SaveStrStream(Stream, FPendingPreset.Name)
    else SaveStrStream(Stream, '');
    Stream.Write(FPresetPosition, SizeOf(FPresetPosition));
    Stream.Write(FRemainingDistance, SizeOf(FRemainingDistance));
    Stream.Write(FGroupDistance, SizeOf(FGroupDistance));
    Stream.Write(FPresetPhase, SizeOf(FPresetPhase));
    Stream.Write(FPresetTransition, SizeOf(FPresetTransition));
    Stream.Write(FPreviousPresetPhase, SizeOf(FPreviousPresetPhase));
    Stream.Write(FAnimationMode, SizeOf(FAnimationMode));
    Stream.Write(FSelectBySpeed, SizeOf(FSelectBySpeed));
    Stream.Write(FMoveSpeed, SizeOf(FMoveSpeed));
    Stream.Write(FRequestedSpeed, SizeOf(FRequestedSpeed));
    Stream.Write(FAlignmentToFlagman, SizeOf(FAlignmentToFlagman));
    Stream.Write(FUsingFlagmanSpeed, SizeOf(FUsingFlagmanSpeed));
    SaveStrStream(Stream, FPresetScript);
    SaveStrStream(Stream, FPendingAnimation);
    Stream.Write(FTurnAlignment, SizeOf(FTurnAlignment));
    Stream.Write(FTurnAnimationCycles, SizeOf(FTurnAnimationCycles));
    Stream.Write(FMovementTimeLeft, SizeOf(FMovementTimeLeft));
    Stream.Write(FPathIndex, SizeOf(FPathIndex));
    Version := 2;
    Stream.Write(Version, SizeOf(Version));
    Stream.Write(FUseSpeedScale, SizeOf(FUseSpeedScale));
    Stream.Write(FSpeedScale, SizeOf(FSpeedScale));
    Stream.Write(FSpeedOffset, SizeOf(FSpeedOffset));
    Stream.Write(FSpeedIndex, SizeOf(FSpeedIndex));
    FillStreamZeroBytes(Stream, 4);
    for I := 0 to FPoints.Count - 1 do
      Stream.Write(TXTrackPointPointInfo(FPoints[I]).Flag, SizeOf(Byte));
  end;
end;
{ @end $7D5494 }

{ @routine $7D5A2C TXTrackPoint_GetPointsInfo }
function TXTrackPoint.GetPointsInfo(Index: Integer): TXTrackPointPointInfo;
begin
  Result := TXTrackPointPointInfo(FPoints[Index]);
end;
{ @end $7D5A2C }

{ @routine $7D5A40 TXTrackPoint_AddPoint }
function TXTrackPoint.AddPoint(const Position: TAffineVector): TXTrackPointPointInfo;
begin
  Result := InsertPoint(FPoints.Count, Position);
end;
{ @end $7D5A40 }

{ @routine $7D5A50 TXTrackPoint_InsertPoint }
function TXTrackPoint.InsertPoint(Index: Integer; const Position: TAffineVector): TXTrackPointPointInfo;
begin
  Result := TXTrackPointPointInfo.New;
  FPoints.Insert(Index, Result);
  Result.Position := Position;
end;
{ @end $7D5A50 }

{ @routine $7D5A8C TXTrackPoint_DeletePoint }
procedure TXTrackPoint.DeletePoint(Index: Integer);
begin
  if (Index >= 0) and (Index < GetPointCount) then
  begin
    TXTrackPointPointInfo(FPoints[Index]).Release;
    FPoints.Delete(Index);
  end;
end;
{ @end $7D5A8C }

{ @routine $7D5AC0 TXTrackPoint_ClearPoints }
procedure TXTrackPoint.ClearPoints;
var I: Integer;
begin
  for I := FPoints.Count - 1 downto 0 do TXTrackPointPointInfo(FPoints[I]).Release;
  FPoints.Clear;
end;
{ @end $7D5AC0 }

{ @routine $7D5AF0 TXTrackPoint_SetNeedMoveStep }
procedure TXTrackPoint.SetNeedMoveStep(Value: Single);
var I: Integer;
begin
  FMoveSpeed := Value;
  if FSelectBySpeed or (FCurrentMove = nil) then
    if (FPreset <> nil) and (FPreset.GetCount > 0) then
    begin
      for I := FPreset.GetCount - 1 downto 0 do
      begin
        FCurrentMove := FPreset.GetItemByIndex(I);
        if FCurrentMove.MinSpeed <= FMoveSpeed then Exit;
      end;
      FCurrentMove := FPreset.GetItemByIndex(0);
    end
    else FCurrentMove := nil;
end;
{ @end $7D5AF0 }

{ @routine $7D5B88 TXTrackPoint_SetTargetMoveStep }
procedure TXTrackPoint.SetTargetMoveStep(Value: Single);
begin
  if FPreset <> nil then
    if Value < FPreset.MinSpeed then Value := FPreset.MinSpeed
    else if Value > FPreset.MaxSpeed then Value := FPreset.MaxSpeed;
  FSpeed := Value;
  if FCurrentMove <> nil then
    if (FCurrentMove.MinSpeed <= FSpeed) and (FCurrentMove.MaxSpeed > FSpeed) then
      FMoveSpeed := FSpeed;
end;
{ @end $7D5B88 }

{ @routine $7D5C00 TXTrackPoint_PresetResolve }
procedure TXTrackPoint.PresetResolve;
begin
  if (GetMovementMode <> mmNone) and (FPreset <> nil) and (FFormationIndex < 0) then
  begin
    RecalcMoveDistance;
    FSelectBySpeed := True;
    if FPresetPhase <> tpaMove then
    begin
      FUsingFlagmanSpeed := False;
      if FPreset.ZeroStart then SetNeedMoveStep(FPreset.GetItemByIndex(0).MinSpeed)
      else SetNeedMoveStep(FSpeed);
      FPresetPhase := tpaSolve;
      FPreviousPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
      ForceAnimationFrameUpdate;
    end
    else if FPresetTransition = tpasStop then
    begin
      FUsingFlagmanSpeed := False;
      if FPreset.ZeroStart then SetNeedMoveStep(FPreset.GetItemByIndex(0).MinSpeed)
      else SetNeedMoveStep(FSpeed);
      FPresetPhase := tpaSolve;
      FPreviousPresetPhase := tpaSolve;
      FPresetTransition := tpasStart;
    end
    else SetNeedMoveStep(FSpeed);
  end;
end;
{ @end $7D5C00 }

{ @routine $7D5CF4 TXTrackPoint_SetMoveStep }
procedure TXTrackPoint.SetMoveStep(Value: Single);
begin
  FSpeed := Value;
  FRequestedSpeed := Value;
end;
{ @end $7D5CF4 }

{ @routine $7D5D0C TXTrackPoint_GetMoveRelativeQuarter }
function TXTrackPoint.GetMoveRelativeQuarter: TXRelativeQuarter;
begin
  Result := TXGameObject(FOwner).GetRelativeQuarterExt(FTargetPosition[0], FTargetPosition[1], FTargetPosition[2], 90);
end;
{ @end $7D5D0C }

{ @routine $7D5D24 TXTrackPoint_ToString }
function TXTrackPoint.ToString: AnsiString;
begin
  Result := FOwner.ToString;
end;
{ @end $7D5D24 }

{ @routine $7D5D38 TXTrackPoint_AddFollowPoint }
procedure TXTrackPoint.AddFollowPoint(Value: TAffineVector);
begin
  if FFormationPoints = nil then FFormationPoints := TAffineVectorList.Create;
  FFormationPoints.Add(Value);
end;
{ @end $7D5D38 }

{ @routine $7D5D78 TXTrackPoint_GetFollowPoint }
function TXTrackPoint.GetFollowPoint(Index: Integer): TAffineVector;
begin
  if (FFormationPoints <> nil) and (FFormationPoints.Count > Index) then
    Result := FOwner.LocalToAbsolute(FFormationPoints[Index])
  else Result := FOwner.LocalToAbsolute(NullVector);
end;
{ @end $7D5D78 }

{ @routine $7D5DC8 TXTrackPoint_ClearFollowPoint }
procedure TXTrackPoint.ClearFollowPoint;
begin
  if FFormationPoints <> nil then FFormationPoints.Clear;
end;
{ @end $7D5DC8 }

{ @routine $7D5DDC TXTrackPoint_DoMoveFollowTheFlagman }
procedure TXTrackPoint.DoMoveFollowTheFlagman(Delta: Double);
var
  Position, Target: TAffineVector;
  Distance, BeforeDistance: Single;
  TimeLeft: Double;
  Moved, Arrived: Boolean;
  LastPosition: TAffineVector;
  Cosine: Single;
  TargetDirection, Facing, WorldDirection, LeftCenter, RightCenter, TurnOffset: TAffineVector;
  TurnRadius, LeftDistance, RightDistance: Single;
  OwnerObject, Flagman: TXGameObject;
{$IFDEF FPC}
  OwnerPos: TAffineVector;
  DX, DZ, SpeedRatioSq, TurnSign, TurnAngle, TurnStep: Single;
  DoInstantTurn, HaveDistance: Boolean;
{$ENDIF}
begin
{$IFDEF FPC}
  OwnerObject := TXGameObject(FOwner);
  GetCurrentTargetPoint;
  Moved := False;
  TimeLeft := Delta;
  Arrived := False;
  HaveDistance := False;
  Distance := 0;

  if (FMode = mmNone) and FTrackPointFollowAutoMovement and
    (FFormationIndex >= 0) and (FOnStateFollowTargetMoveAway <> '') then
  begin
    DX := FTargetPosition[0] - OwnerObject.FPosition.FCoords[0];
    DZ := FTargetPosition[2] - OwnerObject.FPosition.FCoords[2];
    if IsDist2DGreaterThan(DX, DZ, FArrivalRadius * 2) then
    begin
      Distance := System.Sqrt(Sqr(DX) + Sqr(DZ));
      HaveDistance := True;
      FFollowTargetMovedAway := True;
      OwnerObject.ExecuteState(FOnStateFollowTargetMoveAway);
    end;
  end;

  if (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) then
  begin
    Flagman := TXGroup(OwnerObject.FGroup).Flagman;
    if not HaveDistance then
      Distance := VectorDistance2D(FTargetPosition, PAffineVector(@OwnerObject.FPosition.FCoords)^);

    while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and not Arrived do
    begin
      FFollowTargetMovedAway := False;
      SpeedRatioSq := Sqr(Distance / FTrackPointFollowMoveMaxRange);
      SetMoveStep(ClampValue(SpeedRatioSq,
        FTrackPointFollowMinMoveStep, FTrackPointFollowMaxMoveStep));
      FTurnSpeed := ClampValue(SpeedRatioSq,
        FTrackPointFollowMinTurnStep, FTrackPointFollowMaxTurnStep);
      Moved := True;

      OwnerPos := PAffineVector(@OwnerObject.FPosition.FCoords)^;
      TargetDirection[0] := FTargetPosition[0] - OwnerPos[0];
      TargetDirection[1] := 0;
      TargetDirection[2] := FTargetPosition[2] - OwnerPos[2];
      WorldDirection := OwnerObject.GetVirtualDirectionTransformed;
      WorldDirection[1] := 0;
      Facing := WorldDirection;
      NormalizeVector(Facing);
      if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
      Cosine := ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1);

      DoInstantTurn := True;
      if Cosine < FDirectionCosine then
      begin
        TurnRadius := (FSpeed / FMoveRate) / (DegToRad(FTurnSpeed) / FTurnRate);
        TurnOffset := VectorRotateAroundY(WorldDirection, Pi / 2);
        TurnOffset := VectorScale(TurnOffset, TurnRadius);
        LeftCenter[0] := OwnerPos[0] + TurnOffset[0];
        LeftCenter[1] := 0;
        LeftCenter[2] := OwnerPos[2] + TurnOffset[2];
        LeftDistance := VectorDistance2D(FTargetPosition, LeftCenter) - FArrivalRadius;
        if LeftDistance >= TurnRadius then
        begin
          RightCenter[0] := OwnerPos[0] - TurnOffset[0];
          RightCenter[1] := 0;
          RightCenter[2] := OwnerPos[2] - TurnOffset[2];
          RightDistance := VectorDistance2D(FTargetPosition, RightCenter) - FArrivalRadius;
          if RightDistance >= TurnRadius then
            DoInstantTurn := False;
        end;
      end;

      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        TurnSign := 1
      else
        TurnSign := -1;

      TurnAngle := RadToDeg(ArcCos(Cosine));
      if DoInstantTurn then
        VirtualTurn(TurnAngle * TurnSign)
      else
      begin
        TurnStep := (TimeLeft * 1000) * ActiveManager.GetCurrentIntervalFactor * FTurnSpeed / FTurnRate;
        if TurnStep < TurnAngle then VirtualTurn(TurnStep * TurnSign)
        else VirtualTurn(TurnAngle * TurnSign);
      end;

      DoLerpMove(TimeLeft);
      Distance := VectorDistance2D(FTargetPosition, PAffineVector(@OwnerObject.FPosition.FCoords)^);

      if Distance <= FArrivalRadius then
      begin
        if FUseOverride then
        begin
          SetExtPointEnabled(False);
          if FOverrideScript <> '' then OwnerObject.ExecuteState(FOverrideScript);
        end
        else
        begin
          if (Flagman = nil) or (Flagman.FMoveData.GetMovementMode = mmNone) then
          begin
            SetMovementMode(mmNone);
            if FStopState <> '' then OwnerObject.ExecuteState(FStopState);
          end;
          Arrived := True;
        end;
      end;
    end;
  end;

  if Moved or (ocCollision in OwnerObject.FChanges) then
  begin
    if OwnerObject.FCollisionParticipation then OwnerObject.FCollisionInertia.CollisionChanged;
    TOSWBaseSceneObject(OwnerObject).CoordinateChanged(OwnerObject.FPosition);
  end;
{$ELSE}
  GetCurrentTargetPoint;
  Moved := False;
  TimeLeft := Delta;
  Arrived := False;
  Flagman := TXGroup(TXGameObject(FOwner).FGroup).Flagman;
  SetVector(Position, FOwner.FPosition.GetAsAffineVector);
  Position[1] := 0;
  Target := FTargetPosition;
  Target[1] := 0;
  Distance := VectorDistance2D(Target, Position);
  if (FMode = mmNone) and FTrackPointFollowAutoMovement and
    (FArrivalRadius * 2 < Distance) and (FFormationIndex >= 0) and
    (FOnStateFollowTargetMoveAway <> '') then
  begin
    FFollowTargetMovedAway := True;
    TXGameObject(FOwner).ExecuteState(FOnStateFollowTargetMoveAway);
  end;
  while (FMode <> mmNone) and (TimeLeft > XMath.Epsilon) and not Arrived do
  begin
    FFollowTargetMovedAway := False;
    SetMoveStep(ClampValue(Sqr(Distance / FTrackPointFollowMoveMaxRange),
      FTrackPointFollowMinMoveStep, FTrackPointFollowMaxMoveStep));
    FTurnSpeed := ClampValue(Sqr(Distance / FTrackPointFollowMoveMaxRange),
      FTrackPointFollowMinTurnStep, FTrackPointFollowMaxTurnStep);
    Moved := True;

    SetVector(Position, FOwner.FPosition.GetAsAffineVector);
    Position[1] := 0;
    Target := FTargetPosition;
    Target[1] := 0;
    BeforeDistance := VectorDistance2D(Target, Position);

    TurnRadius := (FSpeed / FMoveRate) / (DegToRad(FTurnSpeed) / FTurnRate);
    WorldDirection := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    WorldDirection[1] := 0;
    TurnOffset := VectorRotateAroundY(WorldDirection, Pi / 2);
    VectorNormalize(TurnOffset);
    TurnOffset := VectorScale(TurnOffset, TurnRadius);

    LeftCenter := VectorAdd(FOwner.FPosition.GetAsAffineVector, TurnOffset);
    LeftCenter[1] := 0;
    LeftDistance := VectorDistance2D(FTargetPosition, LeftCenter) - FArrivalRadius;
    RightCenter := VectorSubtract(FOwner.FPosition.GetAsAffineVector, TurnOffset);
    RightCenter[1] := 0;
    RightDistance := VectorDistance2D(FTargetPosition, RightCenter) - FArrivalRadius;

    VectorSubtract(FTargetPosition, FOwner.FPosition.GetAsAffineVector, TargetDirection);
    TargetDirection[1] := 0;
    Facing := TXGameObject(FOwner).GetVirtualDirectionTransformed;
    Facing[1] := 0;
    NormalizeVector(Facing);
    if VectorEqualsEpsilon(TargetDirection, NullVector) then TargetDirection := Facing;
    Cosine := ClampValue(VectorAngleCosine(TargetDirection, Facing), -1, 1);

    if (LeftDistance < TurnRadius) or (RightDistance < TurnRadius) then
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        VirtualTurn(RadToDeg(ArcCos(Cosine)))
      else
        VirtualTurn(-RadToDeg(ArcCos(Cosine)));
    end
    else if Cosine < FDirectionCosine then
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        DoLerpTurn(1, TimeLeft)
      else
        DoLerpTurn(-1, TimeLeft);
    end
    else
    begin
      if VectorCrossProduct(TargetDirection, Facing)[1] > 0 then
        VirtualTurn(RadToDeg(ArcCos(Cosine)))
      else
        VirtualTurn(-RadToDeg(ArcCos(Cosine)));
    end;

    DoLerpMove(TimeLeft);
    SetVector(Position, FOwner.FPosition.GetAsAffineVector);
    Position[1] := 0;
    Target := FTargetPosition;
    Target[1] := 0;
    Distance := VectorDistance2D(Target, Position);

    if Distance <= FArrivalRadius then
    begin
      if FUseOverride then
      begin
        SetExtPointEnabled(False);
        if FOverrideScript <> '' then TXGameObject(FOwner).ExecuteState(FOverrideScript);
      end
      else
      begin
        if (Flagman = nil) or (Flagman.FMoveData.GetMovementMode = mmNone) then
        begin
          SetMovementMode(mmNone);
          if FStopState <> '' then TXGameObject(FOwner).ExecuteState(FStopState);
        end;
        Arrived := True;
      end;
    end;
  end;

  if Moved or (ocCollision in FOwner.FChanges) then
  begin
    OwnerObject := TXGameObject(FOwner);
    if OwnerObject.FCollisionParticipation then OwnerObject.FCollisionInertia.CollisionChanged;
    TOSWBaseSceneObject(OwnerObject).CoordinateChanged(OwnerObject.FPosition);
  end;
{$ENDIF}
end;
{ @end $7D5DDC }

{ @routine $7D6348 TXTrackPoint_BlockedByVolume }
procedure TXTrackPoint.BlockedByVolume(StartPos, EndPos, Position, Normal: TAffineVector);
var
  Travel, Offset: TAffineVector;
begin
  if FMode = mmNone then Exit;
  if Abs(VectorDotProduct(Normal, YVector)) > 0.34 then Exit;
  Travel := VectorSubtract(EndPos, StartPos);
  Travel[1] := 0;
  if VectorNorm(Travel) < XMath.Epsilon then Exit;
  Offset := VectorSubtract(FTargetPosition, StartPos);
  Offset[1] := 0;
  if VectorDotProduct(Offset, Normal) > 0 then Exit;
  Offset := VectorSubtract(Position, StartPos);
  Offset[1] := 0;
  Normal[1] := 0;
  FTargetPosition := VectorCombine(FTargetPosition, Normal, VectorLength(Travel) - VectorLength(Offset));
end;
{ @end $7D6348 }

function TXTrackPoint.CheckSkipCurrentPoint(Position: TAffineVector; MaxAngle: Single): Boolean;
var
  Current, Following: TAffineVector;
  Angle: Single;
begin
  if Integer(FCurrentIndex) < FPoints.Count - 1 then
  begin
    if FUseOverride then
    begin
      Current := FOverridePosition;
      Following := TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position;
    end
    else
    begin
      Current := TXTrackPointPointInfo(FPoints[FCurrentIndex]).Position;
      Following := TXTrackPointPointInfo(FPoints[FCurrentIndex + 1]).Position;
    end;
    Angle := GetAngleBetweenVectors(VectorSubtract(Position, Current), VectorSubtract(Following, Current));
    Result := Angle < MaxAngle;
  end
  else Result := False;
end;

{ @routine $7D6460 TXTrackPoint_BypassCollision }
function TXTrackPoint.BypassCollision(Level: Integer; Start, Finish: TAffineVector; PointIndex: Integer): Boolean;
var
  Previous, Next, SegmentStart, RetryStart, OriginalPoint, LastPassable, SegmentFinish: TAffineVector;
  Cell, NextCell: TCellPoint;
  Skipped, I, Zone, NextZone, Region, NextRegion: Integer;
  Points: TXTopTrackPoints;
  IsCurrentPoint, Retry: Boolean;
{$IFDEF FPC}
  PtCount: Integer;
  PointsList: PPointerObjectList;
{$ENDIF}
begin
{$IFDEF FPC}
  PtCount := FPoints.Count;
  if IsInRangeI(PointIndex, 0, PtCount - 1) and
    IsDist2DGreaterThanZero(Start[0] - Finish[0], Start[2] - Finish[2]) then
    with gProject.FMap.FWorld do
    begin
      IsCurrentPoint := Integer(FCurrentIndex) = PointIndex;
      with FPriorityProbe do
      begin
        Result := not TraceLineQuadTree(Level, Start, Finish, True, Previous, Next);
        if Result then
        begin
          OriginalPoint := TXTrackPointPointInfo(FPoints.List^[PointIndex]).Position;
          if IsDist2DGreaterThanZero(Finish[0] - OriginalPoint[0], Finish[2] - OriginalPoint[2]) then
            TraceLineQuadTree(Level, Start, OriginalPoint, True, Previous, Next);
          Retry := True;
          while Retry do
          begin
            if TestPositionWithWorld(Next) then Skipped := 1
            else
            begin
              Skipped := 2;
              Retry := False;
              PointsList := FPoints.List;
              for I := PointIndex to FPoints.Count - 2 do
              begin
                SegmentStart := TXTrackPointPointInfo(PointsList^[I]).Position;
                SegmentFinish := TXTrackPointPointInfo(PointsList^[I + 1]).Position;
                TraceLineQuadTree(Level, SegmentStart, SegmentFinish, True, LastPassable, Next);
                if TestPositionWithWorld(Next) then Break;
                Skipped := Skipped + 1;
              end;
            end;
            Cell := PositionToWorld(Previous);
            NextCell := PositionToWorld(Next);
            if (Abs(Cell.X - NextCell.X) > 1) or (Abs(Cell.Y - NextCell.Y) > 1) then
            begin
              if not TestPositionWithWorld(Next) then
              begin
                if FPoints.Count - 1 > PointIndex then
                begin
                  TXTrackPointPointInfo(FPoints.List^[PointIndex]).Position := LastPassable;
                  for I := FPoints.Count - 1 downto PointIndex + 1 do DeletePoint(I);
                end;
              end
              else
              begin
                SetLength(Points, Skipped + 1);
                Points[0].X := Start[0];
                Points[0].Y := Start[2];
                Points[0].Flags := 1;
                PointsList := FPoints.List;
                for I := 0 to Skipped - 1 do
                begin
                  Points[I + 1].X := TXTrackPointPointInfo(PointsList^[PointIndex + I]).Position[0];
                  Points[I + 1].Y := TXTrackPointPointInfo(PointsList^[PointIndex + I]).Position[2];
                  Points[I + 1].Flags := 1;
                end;
                if FTopology <> nil then with FTopology do
                begin
                  Zone := GetTopZonesMap(Cell.X, Cell.Y);
                  if Zone >= 0 then Region := FZones[Zone].FRegion else Region := -1;
                  NextZone := GetTopZonesMap(NextCell.X, NextCell.Y);
                  if NextZone >= 0 then NextRegion := FZones[NextZone].FRegion else NextRegion := -1;
                  if not AvoidIrregularCollision(Points, Level) then
                  begin
                    if (Region >= 0) and (NextRegion >= 0) and (Region <> NextRegion) then Stop;
                    Break;
                  end;
                end;
                for I := PointIndex + Skipped - 2 downto PointIndex do DeletePoint(I);
                for I := 1 to High(Points) - 1 do
                begin
                  LastPassable := AffineVectorMake(Points[I].X, 0, Points[I].Y);
                  InsertPoint(PointIndex + I - 1, LastPassable);
                end;
              end;
              if IsCurrentPoint then FSpeedScale := 1;
            end
            else
            begin
              if IsCurrentPoint then FSpeedScale := 0;
              if (Abs(Cell.X - NextCell.X) > 0) or (Abs(Cell.Y - NextCell.Y) > 0) then Result := False;
            end;
            if Retry then
            begin
              RetryStart := Next;
              Retry := not TraceLineQuadTree(Level, RetryStart, OriginalPoint, True, Previous, Next) and
                (IsDist2DGreaterThanZero(Previous[0] - OriginalPoint[0], Previous[2] - OriginalPoint[2]) or
                 IsDist2DGreaterThanZero(Next[0] - OriginalPoint[0], Next[2] - OriginalPoint[2]));
            end;
          end;
        end
        else if IsCurrentPoint then FSpeedScale := 1;
      end;
    end
  else Result := False;
{$ELSE}
  if IsInRangeI(PointIndex, 0, GetPointCount - 1) and (VectorDistance2D(Start, Finish) > 0) then
    with gProject.FMap.FWorld do
    begin
      IsCurrentPoint := Integer(FCurrentIndex) = PointIndex;
      with FPriorityProbe do
      begin
        Result := not TraceLineQuadTree(Level, Start, Finish, True, Previous, Next);
        if Result then
        begin
          OriginalPoint := GetPointsInfo(PointIndex).Position;
          if VectorDistance2D(Finish, GetPointsInfo(PointIndex).Position) > 0 then
            TraceLineQuadTree(Level, Start, GetPointsInfo(PointIndex).Position, True, Previous, Next);
          Retry := True;
          while Retry do
          begin
            if TestPositionWithWorld(Next) then Skipped := 1
            else
            begin
              Skipped := 2;
              Retry := False;
              for I := PointIndex to GetPointCount - 2 do
              begin
                SegmentStart := GetPointsInfo(I).Position;
                SegmentFinish := GetPointsInfo(I + 1).Position;
                TraceLineQuadTree(Level, SegmentStart, SegmentFinish, True, LastPassable, Next);
                if TestPositionWithWorld(Next) then Break;
                Skipped := Skipped + 1;
              end;
            end;
            Cell := PositionToWorld(Previous);
            NextCell := PositionToWorld(Next);
            if (Abs(Cell.X - NextCell.X) > 1) or (Abs(Cell.Y - NextCell.Y) > 1) then
            begin
              if not TestPositionWithWorld(Next) then
              begin
                if GetPointCount - 1 > PointIndex then
                begin
                  GetPointsInfo(PointIndex).Position := LastPassable;
                  for I := GetPointCount - 1 downto PointIndex + 1 do DeletePoint(I);
                end;
              end
              else
              begin
                SetLength(Points, Skipped + 1);
                Points[0].X := Start[0];
                Points[0].Y := Start[2];
                Points[0].Flags := 1;
                for I := 0 to Skipped - 1 do
                begin
                  Points[I + 1].X := GetPointsInfo(PointIndex + I).Position[0];
                  Points[I + 1].Y := GetPointsInfo(PointIndex + I).Position[2];
                  Points[I + 1].Flags := 1;
                end;
                if FTopology <> nil then with FTopology do
                begin
                  Zone := GetTopZonesMap(Cell.X, Cell.Y);
                  if Zone >= 0 then Region := FZones[Zone].FRegion else Region := -1;
                  NextZone := GetTopZonesMap(NextCell.X, NextCell.Y);
                  if NextZone >= 0 then NextRegion := FZones[NextZone].FRegion else NextRegion := -1;
                  if not AvoidIrregularCollision(Points, Level) then
                  begin
                    if (Region >= 0) and (NextRegion >= 0) and (Region <> NextRegion) then Stop;
                    Break;
                  end;
                end;
                for I := PointIndex + Skipped - 2 downto PointIndex do DeletePoint(I);
                for I := 1 to High(Points) - 1 do
                begin
                  LastPassable := AffineVectorMake(Points[I].X, 0, Points[I].Y);
                  InsertPoint(PointIndex + I - 1, LastPassable);
                end;
              end;
              if IsCurrentPoint then FSpeedScale := 1;
            end
            else
            begin
              if IsCurrentPoint then FSpeedScale := 0;
              if (Abs(Cell.X - NextCell.X) > 0) or (Abs(Cell.Y - NextCell.Y) > 0) then Result := False;
            end;
            if Retry then
            begin
              RetryStart := Next;
              Retry := not TraceLineQuadTree(Level, RetryStart, OriginalPoint, True, Previous, Next) and
                ((VectorDistance2D(Previous, OriginalPoint) > 0) or (VectorDistance2D(Next, OriginalPoint) > 0));
            end;
          end;
        end
        else if IsCurrentPoint then FSpeedScale := 1;
      end;
    end
  else Result := False;
{$ENDIF}
end;
{ @end $7D6460 }

{ @routine $7D6968 TXTrackPoint_CheckSkipPoints }
procedure TXTrackPoint.CheckSkipPoints(PriorityIndex: Integer);
var
  Position, Next, Current, Direction, A, B: TAffineVector;
  TargetIndex, OldPriority: Integer;
  OldComparison: TXCollisionTestPriorityOption;
  NextCell, CurrentCell: TCellPoint;
  KeepPoint: Boolean;
  Distance, Total: Single;
  I: Integer;
{$IFDEF FPC}
  CurPoint, NextPt: TXTrackPointPointInfo;
  PointsList: PPointerObjectList;
  InvLen: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  if (FOwner <> nil) and (PriorityIndex >= 0) and (PriorityIndex <= High(gProject.FMap.FWorld.FPriorityLevels)) then
  begin
    CurPoint := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]);
    if CurPoint.Flag <> 0 then Exit;
    Position := PAffineVector(@FOwner.FPosition.FCoords)^;
    Current := CurPoint.Position;
    KeepPoint := True;
    with gProject.FMap.FWorld do
    begin
      OldPriority := FPriorityProbe.Priority;
      OldComparison := FPriorityProbe.PriorityComparison;
      FPriorityProbe.Priority := FPriorityLevels[PriorityIndex].Priority;
      FPriorityProbe.PriorityComparison := FPriorityLevels[PriorityIndex].Comparison;
      if FPriorityProbe.TestPositionWithWorld(Position) then
      begin
        if (FSpeedScale = 0) or (FPoints.Count - 1 = Integer(FCurrentIndex)) then
        begin
          Next := Current;
          if not BypassCollision(PriorityIndex, Position, Next, Integer(FCurrentIndex)) and (gTPAddTraceDist > 0) then
          begin
            Total := 0;
            for I := Integer(FCurrentIndex) to FPoints.Count - 2 do
            begin
              A := TXTrackPointPointInfo(FPoints.List^[I]).Position;
              B := TXTrackPointPointInfo(FPoints.List^[I + 1]).Position;
              Distance := VectorDistance2D(A, B);
              if Distance + Total < gTPAddTraceDist then
              begin
                BypassCollision(PriorityIndex, A, B, I + 1);
                Total := Distance + Total;
              end
              else
              begin
                Direction[0] := B[0] - A[0];
                Direction[1] := 0;
                Direction[2] := B[2] - A[2];
                InvLen := 1.0 / Distance;
                Direction[0] := Direction[0] * InvLen;
                Direction[2] := Direction[2] * InvLen;
                Distance := gTPAddTraceDist - Total;
                B := VectorCombine(A, Direction, Distance);
                BypassCollision(PriorityIndex, A, B, I + 1);
                Break;
              end;
            end;
          end;
        end
        else if FSpeedScale < 1 then
        begin
          Direction := VectorSubtract(TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex) + 1]).Position, Current);
          ScaleVector(Direction, FSpeedScale);
          if IsDist2DGreaterThan(Direction[0], Direction[2], FSpeedOffset) then
          begin
            Next := VectorAdd(Current, Direction);
            if FPriorityProbe.TraceLineQuadTree(PriorityIndex, Position, Next) then
            begin
              CurPoint.Position := Next;
              FSpeedScale := 1;
            end
            else FSpeedScale := FSpeedScale / 2;
          end
          else FSpeedScale := 0;
        end
        else
        begin
          KeepPoint := False;
          TargetIndex := Integer(FCurrentIndex);
          PointsList := FPoints.List;
          for I := Integer(FCurrentIndex) + 1 to FPoints.Count - 1 do
          begin
            NextPt := TXTrackPointPointInfo(PointsList^[I]);
            if NextPt.Flag <> 0 then Break;
            Next := NextPt.Position;
            if not FPriorityProbe.TraceLineQuadTree(PriorityIndex, Position, Next) then
            begin
              if I = Integer(FCurrentIndex + 1) then FSpeedScale := FSpeedScale / 2
              else SetCurrentPointIndex(TargetIndex);
              KeepPoint := True;
              Break;
            end;
            TargetIndex := I;
            Current := Next;
          end;
          if not KeepPoint then
          begin
            if TargetIndex > Integer(FCurrentIndex) then SetCurrentPointIndex(TargetIndex)
            else FSpeedScale := 0;
          end;
        end;
        FPriorityProbe.Priority := OldPriority;
        FPriorityProbe.PriorityComparison := OldComparison;
      end
      else if IsInRangeI(Integer(FCurrentIndex) + 1, 0, FPoints.Count - 1) then
      begin
        A := TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex) + 1]).Position;
        BypassCollision(PriorityIndex, Current, A, Integer(FCurrentIndex) + 1);
      end;
    end;
    if not KeepPoint and (FSpeedScale < 1) then TXTrackPointPointInfo(FPoints.List^[Integer(FCurrentIndex)]).Position := Current;
    GetCurrentTargetPoint;
  end;
{$ELSE}
  if (FOwner <> nil) and (PriorityIndex >= 0) and (PriorityIndex <= High(gProject.FMap.FWorld.FPriorityLevels)) and
    (GetPointsInfo(FCurrentIndex).Flag = 0) then
  begin
    Position := FOwner.FPosition.GetAsAffineVector;
    Current := GetPointsInfo(FCurrentIndex).Position;
    KeepPoint := True;
    with gProject.FMap.FWorld do
    begin
      OldPriority := FPriorityProbe.Priority;
      OldComparison := FPriorityProbe.PriorityComparison;
      FPriorityProbe.Priority := FPriorityLevels[PriorityIndex].Priority;
      FPriorityProbe.PriorityComparison := FPriorityLevels[PriorityIndex].Comparison;
      if FPriorityProbe.TestPositionWithWorld(Position) then
      begin
        if (FSpeedScale = 0) or (FPoints.Count - 1 = Integer(FCurrentIndex)) then
        begin
          with FPriorityProbe do Next := Current;
          if not BypassCollision(PriorityIndex, Position, Next, FCurrentIndex) and (gTPAddTraceDist > 0) then
          begin
            Total := 0;
            for I := FCurrentIndex to GetPointCount - 2 do
            begin
              A := GetPointsInfo(I).Position;
              B := GetPointsInfo(I + 1).Position;
              Distance := VectorDistance2D(A, B);
              if Distance + Total < gTPAddTraceDist then
                BypassCollision(PriorityIndex, A, B, I + 1)
              else
              begin
                Direction := VectorSubtract(B, A);
                Direction[1] := 0;
                NormalizeVector(Direction);
                Distance := gTPAddTraceDist - Total;
                B := VectorCombine(A, Direction, Distance);
                BypassCollision(PriorityIndex, A, B, I + 1);
                Break;
              end;
              Total := VectorDistance2D(A, B) + Total;
            end;
          end;
        end
        else if FSpeedScale < 1 then
        begin
          Direction := VectorSubtract(GetPointsInfo(FCurrentIndex + 1).Position, GetPointsInfo(FCurrentIndex).Position);
          ScaleVector(Direction, FSpeedScale);
          Total := VectorLengthXZ(Direction);
          if Total > FSpeedOffset then
          begin
            Next := VectorAdd(GetPointsInfo(FCurrentIndex).Position, Direction);
            if FPriorityProbe.TraceLineQuadTree(PriorityIndex, Position, Next) then
            begin
              GetPointsInfo(FCurrentIndex).Position := Next;
              FSpeedScale := 1;
            end
            else FSpeedScale := FSpeedScale / 2;
          end
          else FSpeedScale := 0;
        end
        else
        begin
          KeepPoint := False;
          TargetIndex := FCurrentIndex;
          for I := FCurrentIndex + 1 to FPoints.Count - 1 do
          begin
            if GetPointsInfo(I).Flag <> 0 then Break;
            Next := GetPointsInfo(I).Position;
            NextCell := gProject.FMap.FWorld.PositionToWorld(Next);
            CurrentCell := gProject.FMap.FWorld.PositionToWorld(Current);
            if not FPriorityProbe.TraceLineQuadTree(PriorityIndex, Position, Next) then
            begin
              if I = Integer(FCurrentIndex + 1) then FSpeedScale := FSpeedScale / 2
              else SetCurrentPointIndex(TargetIndex);
              KeepPoint := True;
              Break;
            end;
            TargetIndex := I;
            Current := Next;
          end;
          if not KeepPoint then
          begin
            if TargetIndex > Integer(FCurrentIndex) then SetCurrentPointIndex(TargetIndex)
            else FSpeedScale := 0;
          end;
        end;
        FPriorityProbe.Priority := OldPriority;
        FPriorityProbe.PriorityComparison := OldComparison;
      end
      else if IsInRangeI(FCurrentIndex + 1, 0, FPoints.Count - 1) then
      begin
        A := GetPointsInfo(FCurrentIndex + 1).Position;
        BypassCollision(PriorityIndex, Current, A, FCurrentIndex + 1);
      end;
    end;
    if not KeepPoint and (FSpeedScale < 1) then GetPointsInfo(FCurrentIndex).Position := Current;
    GetCurrentTargetPoint;
  end;
{$ENDIF}
end;
{ @end $7D6968 }

{ @routine $7D6E70 TXTrackPoint_SetWantWallCell }
procedure TXTrackPoint.SetWantWallCell(Cell: TObject);
begin
  if (TXCastleWallCell(FActiveWallCell) <> nil) and (Cell <> nil) then
  begin
    TXCastleWallCell(FActiveWallCell).SetGameObject(nil);
    FActiveWallCell := nil;
  end;
  FWantWallCell := Cell;
end;
{ @end $7D6E70 }

// @unit-initialization $7D6ED8
// @unit-finalization $7D6E9C
initialization
  RecycledTrackPoints := TPersistentObjectList.Create;
  RecycledTrackPoints.ReleaseStorageOnClear := False;
finalization
  RecycledTrackPoints.CleanFree;
end.
