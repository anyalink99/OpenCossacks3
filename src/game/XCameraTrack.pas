unit XCameraTrack;

interface

uses Classes, SysUtils, OSWMisc, OSWCadencer, OSWScene, OSWGeometry, OSWSpline,
  XDateTimeManager, XTypes;

type
  TXCameraTrack = class;
  TXCameraTrackList = class;

  TXCameraTrackPoint = class(TObject) // @size $28
  public
    FTrack: TXCameraTrack; // @offset $04
    FAction: TXRotationMode; // @offset $08
    FPositionInterpolation: TXLerpMode; // @offset $09
    FTargetInterpolation: TXLerpMode; // @offset $0A
    FPositionEase: TXAccelerationMode; // @offset $0B
    FTargetEase: TXAccelerationMode; // @offset $0C
    FPosition: TOSWCoordinates; // @offset $10
    FTarget: TOSWCoordinates; // @offset $14
    FPositionTimeUnit: Integer; // @offset $18
    FPositionSpeed: Single; // @offset $1C
    FTargetTimeUnit: Integer; // @offset $20
    FTargetSpeed: Single; // @offset $24
    constructor Create(ATrack: TXCameraTrack); // @addr $597A3C
    procedure LoadFromBinStream(Stream: TStream); // @addr $597AC0
    procedure SaveToBinStream(Stream: TStream); // @addr $597C0C
    destructor Destroy; reintroduce; // @unbound
    procedure Assign(Source: TXCameraTrackPoint); // @unbound
  published
    property Owner: TXCameraTrack read FTrack;
    property RotationMode: TXRotationMode read FAction write FAction;
    property LerpModeMove: TXLerpMode read FPositionInterpolation write FPositionInterpolation;
    property LerpModeLocalMove: TXLerpMode read FTargetInterpolation write FTargetInterpolation;
    property AccelerationModeMove: TXAccelerationMode read FPositionEase write FPositionEase;
    property AccelerationModeLocalMove: TXAccelerationMode read FTargetEase write FTargetEase;
    property TargetCoord: TOSWCoordinates read FPosition write FPosition;
    property LocalEyeCoord: TOSWCoordinates read FTarget write FTarget;
    property MoveStepInterval: Integer read FPositionTimeUnit write FPositionTimeUnit;
    property MoveStep: Single read FPositionSpeed write FPositionSpeed;
    property LocalMoveStepInterval: Integer read FTargetTimeUnit write FTargetTimeUnit;
    property LocalMoveStep: Single read FTargetSpeed write FTargetSpeed;
  end;

  TXCameraTrack = class(TObject) // @size $C0
  public
    FName: AnsiString; // @offset $04
    FOwner: TXCameraTrackList; // @offset $08
    FPoints: TList; // @offset $0C
    FMode: TXMovementMode; // @offset $10
    FPositionSpline: TCubicSpline; // @offset $14
    FTargetSpline: TCubicSpline; // @offset $18
    FCurrentIndex: Integer; // @offset $1C
    FContinuous: Boolean; // @offset $20
    FPositionTimeUnit: Integer; // @offset $24
    FPositionSpeed: Single; // @offset $28
    FTargetTimeUnit: Integer; // @offset $2C
    FTargetSpeed: Single; // @offset $30
    FRangeStart: Integer; // @offset $34
    FRangeEnd: Integer; // @offset $38
    FEaseFraction: Single; // @offset $3C
    FPositionLengths: array of Single; // @offset $40
    FTargetLengths: array of Single; // @offset $44
    FPositionFractions: array of Single; // @offset $48
    FTargetFractions: array of Single; // @offset $4C
    FPositionLength: Single; // @offset $50
    FTargetLength: Single; // @offset $54
    FPositionDistance: Single; // @offset $58
    FTargetDistance: Single; // @offset $5C
    FPositionDuration: Single; // @offset $60
    FTargetDuration: Single; // @offset $64
    FPositionElapsed: Single; // @offset $68
    FTargetElapsed: Single; // @offset $6C
    FPositionFrom: TAffineVector; // @offset $70
    FTargetFrom: TAffineVector; // @offset $7C
    FPositionTo: TAffineVector; // @offset $88
    FTargetTo: TAffineVector; // @offset $94
    FPositionStepDuration: Double; // @offset $A0
    FTargetStepDuration: Double; // @offset $A8
    FPositionStepElapsed: Double; // @offset $B0
    FTargetStepElapsed: Double; // @offset $B8
    constructor Create(AOwner: TXCameraTrackList); // @addr $597D34
    destructor Destroy; reintroduce; // @addr $597DC4
    procedure Assign(Source: TXCameraTrack); // @unbound
    function GetCurrentTrackPointIndex: Integer; // @addr $597E0C
    function GetNextTrackPointIndex: Integer; // @addr $597E10
    function GetCurrentTrackPoint: TXCameraTrackPoint; // @addr $597F14
    function GetNextTrackPoint: TXCameraTrackPoint; // @unbound
    function GetStartPointIndex: Integer; // @addr $597F2C
    function GetFinishPointIndex: Integer; // @addr $597F44
    procedure SetCurrentTrackPointIndex(Value: Integer); // @addr $597F54
    function GetMovementMode: TXMovementMode; // @addr $597F88
    procedure SetMovementMode(Value: TXMovementMode); // @addr $597F8C
    procedure SetSmooth(Value: Boolean); // @addr $597FA4
    function GetCount: Integer; // @addr $597FBC
    procedure RefreshSplines; // @addr $597FCC
    procedure RefreshMoveParameters; // @addr $598138
    function GetSmoothStartPoint: Integer; // @addr $598698
    function GetSmoothEndPoint: Integer; // @addr $5986A8
    procedure SetSmoothMoveTime(Value: Single); // @addr $5986D8
    function GetSmoothMoveTime: Single; // @addr $598740
    procedure SetSmoothLocalMoveTime(Value: Single); // @addr $59879C
    function GetSmoothLocalMoveTime: Single; // @addr $598804
    function GetPosition(Fraction: Single): TAffineVector; // @addr $598860 @ida "void __userpurge $name(void *Self@<eax>, float *Result@<edx>, float T@<^0>);"
    function GetLocalPosition(Fraction: Single): TAffineVector; // @addr $598904 @ida "void __userpurge $name(void *Self@<eax>, float *Result@<edx>, float T@<^0>);"
    procedure DoMove(DeltaTime: Double); // @addr $5989A8
    procedure DoLocalMove(DeltaTime: Double); // @addr $598D7C
    procedure Move(DeltaTime: Double); // @addr $59911C
    procedure JumpCameraToTrackPoint(Index: Integer); // @unbound
    function Add: TXCameraTrackPoint; // @addr $599494
    function GetTrackPoint(Index: Integer): TXCameraTrackPoint; // @addr $5994B8
    procedure Delete(Index: Integer); overload; // @addr $5994E0
    procedure Delete(Point: TXCameraTrackPoint); overload; // @unbound
    procedure Clear; // @addr $599514
    function Insert(Index: Integer): TXCameraTrackPoint; // @addr $59954C
    function IndexOf(Point: TXCameraTrackPoint): Integer; // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @addr $599588
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinStream(Stream: TStream); // @addr $5996E8
    property Points[Index: Integer]: TXCameraTrackPoint read GetTrackPoint;
  published
    property Name: AnsiString read FName write FName;
    property Owner: TXCameraTrackList read FOwner;
    property MovementMode: TXMovementMode read GetMovementMode write SetMovementMode;
    property CurrentTrackPointIndex: Integer read GetCurrentTrackPointIndex write SetCurrentTrackPointIndex;
    property CurrentTrackPoint: TXCameraTrackPoint read GetCurrentTrackPoint;
    property NextTrackPointIndex: Integer read GetNextTrackPointIndex;
    property NextTrackPoint: TXCameraTrackPoint read GetNextTrackPoint;
    property StartPointIndex: Integer read GetStartPointIndex;
    property FinishPointIndex: Integer read GetFinishPointIndex;
    property Smooth: Boolean read FContinuous write SetSmooth;
    property AccelerationFactor: Single read FEaseFraction write FEaseFraction;
    property SmoothMoveStepInterval: Integer read FPositionTimeUnit write FPositionTimeUnit;
    property SmoothMoveStep: Single read FPositionSpeed write FPositionSpeed;
    property SmoothLocalMoveStepInterval: Integer read FTargetTimeUnit write FTargetTimeUnit;
    property SmoothLocalMoveStep: Single read FTargetSpeed write FTargetSpeed;
    property SmoothStartPoint: Integer read GetSmoothStartPoint write FRangeStart;
    property SmoothEndPoint: Integer read GetSmoothEndPoint write FRangeEnd;
    property SmoothMoveTime: Single read GetSmoothMoveTime write SetSmoothMoveTime;
    property SmoothLocalMoveTime: Single read GetSmoothLocalMoveTime write SetSmoothLocalMoveTime;
    property Count: Integer read GetCount;
  end;

  TXCameraTrackList = class(TOSWUpdateAbleComponent) // @size $48
  public
    FTracks: TList; // @offset $30
    FCurrentIndex: Integer; // @offset $34
    FActive: Boolean; // @offset $38
    FCamera: TOSWCamera; // @offset $3C
    FTimeManager: TXDateTimeManager; // @offset $40
    FCadencer: TOSWCadencer; // @offset $44
    constructor Create; // @addr $59980C
    destructor Destroy; reintroduce; // @addr $599854
    procedure SetCamera(Value: TOSWCamera); // @addr $599888
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $59988C
    procedure SetCurrentTrackIndex(Value: Integer); // @addr $599890
    function GetCurrentTrackName: AnsiString; // @addr $5998AC
    procedure SetCurrentTrackName(const Value: AnsiString); // @addr $5998E4
    procedure SetCadencer(Value: TOSWCadencer); // @addr $599904
    procedure SetEnable(Value: Boolean); // @addr $599900
    function Add: TXCameraTrack; // @addr $599930
    procedure Delete(Index: Integer); // @addr $599954
    function Get(Index: Integer): TXCameraTrack; overload; // @addr $599988 @identity GetByIndex
    function Get(Name: AnsiString): TXCameraTrack; overload; // @addr $5999B0
    function IndexOf(Name: AnsiString): Integer; overload; // @addr $599A38 @identity IndexOfByName
    function IndexOf(Track: TXCameraTrack): Integer; overload; // @addr $599AC0
    procedure Clear; // @addr $599ACC
    function Count: Integer; // @addr $599B04
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $599B0C @slot $30
    procedure LoadFromBinStream(Stream: TStream); // @addr $599B3C
    procedure SaveToBinStream(Stream: TStream); // @addr $599B94
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
  published
    property Camera: TOSWCamera read FCamera write SetCamera;
    property DateTimeManager: TXDateTimeManager read FTimeManager write SetDateTimeManager;
    property CurrentTrackIndex: Integer read FCurrentIndex write SetCurrentTrackIndex;
    property CurrentTrackName: AnsiString read GetCurrentTrackName write SetCurrentTrackName;
    property Enable: Boolean read FActive write SetEnable;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;


implementation

uses XMisc, OSWApplicationFileIO;

{ @routine $597A3C TXCameraTrackPoint_Create }
constructor TXCameraTrackPoint.Create(ATrack: TXCameraTrack);
begin
  FTrack := ATrack;
  FAction := rmSameTimeMove;
  FPositionInterpolation := lmSpline;
  FTargetInterpolation := lmLerp;
  FPositionEase := amLinear;
  FTargetEase := amLinear;
  FPosition := TOSWCoordinates.Create(nil);
  FTarget := TOSWCoordinates.Create(nil);
  FPositionTimeUnit := 100;
  FPositionSpeed := 1;
  FTargetTimeUnit := 100;
  FTargetSpeed := 1;
end;
{ @end $597A3C }

destructor TXCameraTrackPoint.Destroy;
begin
  FPosition.Destroy;
  FTarget.Destroy;
  inherited Destroy;
end;

procedure TXCameraTrackPoint.Assign(Source: TXCameraTrackPoint);
begin
  if Assigned(Source) then
  begin
    FAction := Source.FAction;
    FPositionInterpolation := Source.FPositionInterpolation;
    FTargetInterpolation := Source.FTargetInterpolation;
    FPositionEase := Source.FPositionEase;
    FTargetEase := Source.FTargetEase;
    FPosition.Assign(Source.FPosition);
    FTarget.Assign(Source.FTarget);
    FPositionTimeUnit := Source.FPositionTimeUnit;
    FPositionSpeed := Source.FPositionSpeed;
    FTargetTimeUnit := Source.FTargetTimeUnit;
    FTargetSpeed := Source.FTargetSpeed;
  end;
end;

{ @routine $597AC0 TXCameraTrackPoint_LoadFromBinStream }
procedure TXCameraTrackPoint.LoadFromBinStream(Stream: TStream);
var Value: Single;
begin
  if Stream <> nil then
  begin
    Stream.Read(FAction, 1);
    Stream.Read(FPositionInterpolation, 1);
    Stream.Read(FTargetInterpolation, 1);
    Stream.Read(FPositionEase, 1);
    Stream.Read(FTargetEase, 1);
    Stream.Read(Value, 4); FPosition.SetCoordinate(0, Value);
    Stream.Read(Value, 4); FPosition.SetCoordinate(1, Value);
    Stream.Read(Value, 4); FPosition.SetCoordinate(2, Value);
    Stream.Read(Value, 4); FTarget.SetCoordinate(0, Value);
    Stream.Read(Value, 4); FTarget.SetCoordinate(1, Value);
    Stream.Read(Value, 4); FTarget.SetCoordinate(2, Value);
    Stream.Read(FPositionTimeUnit, 4);
    Stream.Read(FPositionSpeed, 4);
    Stream.Read(FTargetTimeUnit, 4);
    Stream.Read(FTargetSpeed, 4);
  end;
end;
{ @end $597AC0 }

{ @routine $597C0C TXCameraTrackPoint_SaveToBinStream }
procedure TXCameraTrackPoint.SaveToBinStream(Stream: TStream);
var Value: Single;
begin
  if Stream <> nil then
  begin
    Stream.Write(FAction, 1);
    Stream.Write(FPositionInterpolation, 1);
    Stream.Write(FTargetInterpolation, 1);
    Stream.Write(FPositionEase, 1);
    Stream.Write(FTargetEase, 1);
    Value := FPosition.FCoords[0]; Stream.Write(Value, 4);
    Value := FPosition.FCoords[1]; Stream.Write(Value, 4);
    Value := FPosition.FCoords[2]; Stream.Write(Value, 4);
    Value := FTarget.FCoords[0]; Stream.Write(Value, 4);
    Value := FTarget.FCoords[1]; Stream.Write(Value, 4);
    Value := FTarget.FCoords[2]; Stream.Write(Value, 4);
    Stream.Write(FPositionTimeUnit, 4);
    Stream.Write(FPositionSpeed, 4);
    Stream.Write(FTargetTimeUnit, 4);
    Stream.Write(FTargetSpeed, 4);
  end;
end;
{ @end $597C0C }

{ @routine $597D34 TXCameraTrack_Create }
constructor TXCameraTrack.Create(AOwner: TXCameraTrackList);
begin
  FOwner := AOwner;
  FPoints := TList.Create;
  FPositionSpeed := 1;
  FPositionTimeUnit := 100;
  FTargetSpeed := 1;
  FTargetTimeUnit := 100;
  FEaseFraction := 0.3;
  SetCurrentTrackPointIndex(0);
  SetSmooth(True);
  FName := 'defname';
end;
{ @end $597D34 }

{ @routine $597DC4 TXCameraTrack_Destroy }
destructor TXCameraTrack.Destroy;
begin
  Clear;
  FPoints.Destroy;
  FPositionSpline.Free;
  FTargetSpline.Free;
  inherited Destroy;
end;
{ @end $597DC4 }

procedure TXCameraTrack.Assign(Source: TXCameraTrack);
begin
  if Source = nil then Exit;
end;

{ @routine $597E0C TXCameraTrack_GetCurrentTrackPointIndex }
function TXCameraTrack.GetCurrentTrackPointIndex: Integer;
begin
  Result := FCurrentIndex;
end;
{ @end $597E0C }

{ @routine $597E10 TXCameraTrack_GetNextTrackPointIndex }
function TXCameraTrack.GetNextTrackPointIndex: Integer;
begin
  if (GetCurrentTrackPointIndex >= 0) and (GetCurrentTrackPointIndex < GetCount) then
  begin
  case GetMovementMode of
    mmNone, mmDoTrackOnce:
      begin
        Result := GetCurrentTrackPointIndex + 1;
        if Result >= GetCount then Result := GetFinishPointIndex;
      end;
    mmDoTrackListLoop:
      begin
        Result := GetCurrentTrackPointIndex + 1;
        if Result > GetFinishPointIndex then Result := GetStartPointIndex;
      end;
    mmDoTrackListBounceForward:
      begin
        Result := GetCurrentTrackPointIndex + 1;
        if Result > GetFinishPointIndex then Result := GetFinishPointIndex - 1;
        if Result < GetStartPointIndex then Result := GetStartPointIndex;
      end;
    mmDoTrackListBounceBackward:
      begin
        Result := GetCurrentTrackPointIndex - 1;
        if Result < GetStartPointIndex then Result := GetStartPointIndex + 1;
        if Result > GetFinishPointIndex then Result := GetFinishPointIndex;
      end;
  end;
  end
  else Result := 0;
end;
{ @end $597E10 }

{ @routine $597F14 TXCameraTrack_GetCurrentTrackPoint }
function TXCameraTrack.GetCurrentTrackPoint: TXCameraTrackPoint;
begin
  Result := GetTrackPoint(GetCurrentTrackPointIndex);
end;
{ @end $597F14 }

function TXCameraTrack.GetNextTrackPoint: TXCameraTrackPoint;
begin
  Result := GetTrackPoint(GetNextTrackPointIndex);
end;

{ @routine $597F2C TXCameraTrack_GetStartPointIndex }
function TXCameraTrack.GetStartPointIndex: Integer;
begin
  if GetCount > 0 then Result := 0
  else Result := -1;
end;
{ @end $597F2C }

{ @routine $597F44 TXCameraTrack_GetFinishPointIndex }
function TXCameraTrack.GetFinishPointIndex: Integer;
begin
  Result := GetCount - 1;
end;
{ @end $597F44 }

{ @routine $597F54 TXCameraTrack_SetCurrentTrackPointIndex }
procedure TXCameraTrack.SetCurrentTrackPointIndex(Value: Integer);
begin
  if Value >= 0 then
  begin
    if Value >= GetCount then FCurrentIndex := GetCount - 1
    else FCurrentIndex := Value;
  end
  else FCurrentIndex := -1;
end;
{ @end $597F54 }

{ @routine $597F88 TXCameraTrack_GetMovementMode }
function TXCameraTrack.GetMovementMode: TXMovementMode;
begin
  Result := FMode;
end;
{ @end $597F88 }

{ @routine $597F8C TXCameraTrack_SetMovementMode }
procedure TXCameraTrack.SetMovementMode(Value: TXMovementMode);
begin
  FMode := Value;
  RefreshSplines;
  RefreshMoveParameters;
end;
{ @end $597F8C }

{ @routine $597FA4 TXCameraTrack_SetSmooth }
procedure TXCameraTrack.SetSmooth(Value: Boolean);
begin
  FContinuous := Value;
  RefreshSplines;
  RefreshMoveParameters;
end;
{ @end $597FA4 }

{ @routine $597FBC TXCameraTrack_GetCount }
function TXCameraTrack.GetCount: Integer;
begin
  if FPoints <> nil then Result := FPoints.Count
  else Result := 0;
end;
{ @end $597FBC }

{ @routine $597FCC TXCameraTrack_RefreshSplines }
procedure TXCameraTrack.RefreshSplines;
var X, Y, Z: PFloatVector; I: Integer;
begin
  if GetCount > 1 then
  begin
    FPositionSpline.Free;
    FTargetSpline.Free;
    GetMem(X, GetCount * SizeOf(Single));
    GetMem(Y, GetCount * SizeOf(Single));
    GetMem(Z, GetCount * SizeOf(Single));
    for I := 0 to GetCount - 1 do
    begin
      X^[I] := GetTrackPoint(I).FPosition.FCoords[0];
      Y^[I] := GetTrackPoint(I).FPosition.FCoords[1];
      Z^[I] := GetTrackPoint(I).FPosition.FCoords[2];
    end;
    FPositionSpline := TCubicSpline.Create(X, Y, Z, nil, GetCount);
    for I := 0 to GetCount - 1 do
    begin
      X^[I] := GetTrackPoint(I).FTarget.FCoords[0];
      Y^[I] := GetTrackPoint(I).FTarget.FCoords[1];
      Z^[I] := GetTrackPoint(I).FTarget.FCoords[2];
    end;
    FTargetSpline := TCubicSpline.Create(X, Y, Z, nil, GetCount);
    FreeMem(X);
    FreeMem(Y);
    FreeMem(Z);
  end;
end;
{ @end $597FCC }

{ @routine $598138 TXCameraTrack_RefreshMoveParameters }
procedure TXCameraTrack.RefreshMoveParameters;
var I, J: Integer; Point: TXCameraTrackPoint;
begin
  if FContinuous then
  begin
    if GetCount > 0 then
    begin
      SetLength(FPositionLengths, GetCount - 1);
      SetLength(FTargetLengths, GetCount - 1);
    end;
    if GetSmoothEndPoint - GetSmoothStartPoint > 0 then
    begin
      SetLength(FPositionFractions, GetSmoothEndPoint - GetSmoothStartPoint);
      SetLength(FTargetFractions, GetSmoothEndPoint - GetSmoothStartPoint);
    end;
    for I := 0 to GetCount - 2 do
    begin
      FPositionLengths[I] := 0;
      for J := 0 to 15 do
        FPositionLengths[I] := FPositionLengths[I] + VectorDistance(
          FPositionSpline.SplineAffineVector(I + J / 16),
          FPositionSpline.SplineAffineVector(I + (J + 1) / 16));
    end;
    FPositionLength := 0;
    for I := GetSmoothStartPoint to GetSmoothEndPoint - 1 do
      FPositionLength := FPositionLength + FPositionLengths[I];
    if FPositionLength <> 0 then
    begin
      for I := GetSmoothStartPoint to GetSmoothEndPoint - 1 do
        FPositionFractions[I - GetSmoothStartPoint] := FPositionLengths[I] / FPositionLength;
    end
    else
      for I := 0 to GetSmoothEndPoint - GetSmoothStartPoint - 1 do
        FPositionFractions[I] := 0;

    for I := 0 to GetCount - 2 do
    begin
      FTargetLengths[I] := 0;
      for J := 0 to 15 do
        FTargetLengths[I] := FTargetLengths[I] + VectorDistance(
          FTargetSpline.SplineAffineVector(I + J / 16),
          FTargetSpline.SplineAffineVector(I + (J + 1) / 16));
    end;
    FTargetLength := 0;
    for I := GetSmoothStartPoint to GetSmoothEndPoint - 1 do
      FTargetLength := FTargetLength + FTargetLengths[I];
    if FTargetLength <> 0 then
    begin
      for I := GetSmoothStartPoint to GetSmoothEndPoint - 1 do
        FTargetFractions[I - GetSmoothStartPoint] := FTargetLengths[I] / FTargetLength;
    end
    else
      for I := 0 to GetSmoothEndPoint - GetSmoothStartPoint - 1 do
        FTargetFractions[I] := 0;
    FPositionDuration := (2 * FEaseFraction + 1) * FPositionLength /
      (FPositionSpeed / (FPositionTimeUnit / 1000));
    FTargetDuration := (2 * FEaseFraction + 1) * FTargetLength /
      (FTargetSpeed / (FTargetTimeUnit / 1000));
    FPositionDistance := 0;
    FTargetDistance := 0;
    FPositionElapsed := 0;
    FTargetElapsed := 0;
  end
  else
  begin
    FPositionStepDuration := 0;
    FTargetStepDuration := 0;
    FPositionStepElapsed := 0;
    FTargetStepElapsed := 0;
    MakeVector(FPositionFrom, 0, 0, 0);
    MakeVector(FTargetFrom, 0, 0, 0);
    MakeVector(FPositionTo, 0, 0, 0);
    MakeVector(FTargetTo, 0, 0, 0);
    if FOwner <> nil then
    if FOwner.FCamera <> nil then
    begin
      FPositionFrom := FOwner.FCamera.TargetObject.FPosition.GetAsAffineVector;
      FTargetFrom := FOwner.FCamera.FPosition.GetAsAffineVector;
    end;
    Point := GetCurrentTrackPoint;
    if Point <> nil then
    begin
      FPositionTo := Point.FPosition.GetAsAffineVector;
      FTargetTo := Point.FTarget.GetAsAffineVector;
      FPositionStepDuration := VectorDistance(FPositionFrom, FPositionTo) *
        (Point.FPositionTimeUnit / 1000) / Point.FPositionSpeed;
      if (Point.FAction = rmSameTimeMove) and (FPositionStepDuration > 0) then
        FTargetStepDuration := FPositionStepDuration
      else
        FTargetStepDuration := VectorDistance(FTargetFrom, FTargetTo) *
          (Point.FTargetTimeUnit / 1000) / Point.FTargetSpeed;
    end;
  end;
end;
{ @end $598138 }

{ @routine $598698 TXCameraTrack_GetSmoothStartPoint }
function TXCameraTrack.GetSmoothStartPoint: Integer;
begin
  if FRangeStart < 0 then Result := 0
  else Result := FRangeStart;
end;
{ @end $598698 }

{ @routine $5986A8 TXCameraTrack_GetSmoothEndPoint }
function TXCameraTrack.GetSmoothEndPoint: Integer;
begin
  if GetCount = 0 then
    Result := 0
  else if FRangeEnd >= GetCount then
    Result := GetCount - 1
  else
    Result := FRangeEnd;
end;
{ @end $5986A8 }

{ @routine $5986D8 TXCameraTrack_SetSmoothMoveTime }
procedure TXCameraTrack.SetSmoothMoveTime(Value: Single);
begin
  if GetCount > 0 then
  begin
    RefreshSplines;
    RefreshMoveParameters;
    if FPositionLength > 0 then
      FPositionSpeed := (2 * FEaseFraction + 1) * FPositionLength *
        (FPositionTimeUnit / 1000) / Value;
  end;
end;
{ @end $5986D8 }

{ @routine $598740 TXCameraTrack_GetSmoothMoveTime }
function TXCameraTrack.GetSmoothMoveTime: Single;
begin
  if GetCount > 0 then
  begin
    RefreshSplines;
    RefreshMoveParameters;
    FPositionDuration := (2 * FEaseFraction + 1) * FPositionLength /
      (FPositionSpeed / (FPositionTimeUnit / 1000));
    Result := FPositionDuration;
  end;
end;
{ @end $598740 }

{ @routine $59879C TXCameraTrack_SetSmoothLocalMoveTime }
procedure TXCameraTrack.SetSmoothLocalMoveTime(Value: Single);
begin
  if GetCount > 0 then
  begin
    RefreshSplines;
    RefreshMoveParameters;
    if FTargetLength > 0 then
      FTargetSpeed := (2 * FEaseFraction + 1) * FTargetLength *
        (FTargetTimeUnit / 1000) / Value;
  end;
end;
{ @end $59879C }

{ @routine $598804 TXCameraTrack_GetSmoothLocalMoveTime }
function TXCameraTrack.GetSmoothLocalMoveTime: Single;
begin
  if GetCount > 0 then
  begin
    RefreshSplines;
    RefreshMoveParameters;
    FTargetDuration := (2 * FEaseFraction + 1) * FTargetLength /
      (FTargetSpeed / (FTargetTimeUnit / 1000));
    Result := FTargetDuration;
  end;
end;
{ @end $598804 }

{ @routine $598860 TXCameraTrack_GetPosition }
function TXCameraTrack.GetPosition(Fraction: Single): TAffineVector;
var I: Integer; LowFraction, HighFraction: Single;
begin
  if FPositionLength <> 0 then
  begin
    I := 0;
    LowFraction := 0;
    HighFraction := FPositionFractions[0];
    while HighFraction <= Fraction do
    begin
      LowFraction := LowFraction + FPositionFractions[I];
      Inc(I);
      HighFraction := HighFraction + FPositionFractions[I];
    end;
    Result := FPositionSpline.SplineAffineVector(GetSmoothStartPoint + I +
      (Fraction - LowFraction) / (HighFraction - LowFraction));
  end
  else Result := GetTrackPoint(0).FPosition.GetAsAffineVector;
end;
{ @end $598860 }

{ @routine $598904 TXCameraTrack_GetLocalPosition }
function TXCameraTrack.GetLocalPosition(Fraction: Single): TAffineVector;
var I: Integer; LowFraction, HighFraction: Single;
begin
  if FTargetLength <> 0 then
  begin
    I := 0;
    LowFraction := 0;
    HighFraction := FTargetFractions[0];
    while HighFraction <= Fraction do
    begin
      LowFraction := LowFraction + FTargetFractions[I];
      Inc(I);
      HighFraction := HighFraction + FTargetFractions[I];
    end;
    Result := FTargetSpline.SplineAffineVector(GetSmoothStartPoint + I +
      (Fraction - LowFraction) / (HighFraction - LowFraction));
  end
  else Result := GetTrackPoint(0).FTarget.GetAsAffineVector;
end;
{ @end $598904 }

{ @routine $5989A8 TXCameraTrack_DoMove }
procedure TXCameraTrack.DoMove(DeltaTime: Double);
var Factor, Speed, EaseTime: Single; Ratio: Double;
  Point: TXCameraTrackPoint;
begin
  if FContinuous then
  begin
    if FPositionLength > 0 then
    begin
      Speed := FPositionSpeed / (FPositionTimeUnit / 1000);
      EaseTime := 2 * FEaseFraction * FPositionLength / Speed;
      Ratio := 1;
      if FOwner <> nil then
      if FOwner.FTimeManager <> nil then
        Ratio := FOwner.FTimeManager.GetCurrentIntervalFactor;
      FPositionElapsed := FPositionElapsed + DeltaTime;
      Factor := 1;
      if FPositionElapsed <= EaseTime then
        Factor := FPositionElapsed / EaseTime;
      if (FPositionDuration - EaseTime <= FPositionElapsed) and
        (FPositionElapsed <= FPositionDuration) then
        Factor := 1 - (FPositionElapsed - (FPositionDuration - EaseTime)) / EaseTime;
      if (FPositionElapsed > EaseTime) and
        (FPositionDuration - EaseTime > FPositionElapsed) then Factor := 1;
      FPositionDistance := FPositionDistance + DeltaTime * Speed * Factor *
        FOwner.FTimeManager.GetCurrentIntervalFactor * Ratio;
      if (FPositionLength <> 0) and (FPositionDistance / FPositionLength >= 0) and
        (FPositionDistance / FPositionLength <= 1) then
        case FMode of
          mmDoTrackOnce, mmDoTrackListBounceForward, mmDoTrackListLoop: FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
            GetPosition(FPositionDistance / FPositionLength));
          mmDoTrackListBounceBackward: FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
            GetPosition(1 - FPositionDistance / FPositionLength));
        end;
    end;
  end
  else
  begin
    Ratio := FPositionStepElapsed / FPositionStepDuration;
    if FOwner <> nil then
    begin
      Point := GetCurrentTrackPoint;
      if Point <> nil then
        case Point.FPositionEase of
          amSin: Ratio := -Cos(Ratio * Pi) / 2 + 0.5;
          amSqr: Ratio := Sqr(Ratio);
          amSqrt: Ratio := Sqrt(Ratio);
        end;
      if (Point <> nil) and (FOwner.FCamera <> nil) then
        if FOwner.FCamera.TargetObject <> nil then
      begin
        if (GetCurrentTrackPointIndex > 0) and (Point.FPositionInterpolation = lmSpline) then
        begin
          if GetMovementMode = mmDoTrackListBounceBackward then
            FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
              FPositionSpline.SplineAffineVector(GetCurrentTrackPointIndex + (1 - Ratio)))
          else
            FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
              FPositionSpline.SplineAffineVector(GetCurrentTrackPointIndex + Ratio - 1));
        end
        else if (GetMovementMode = mmDoTrackListBounceBackward) and (Point.FPositionInterpolation = lmSpline) then
          FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
            FPositionSpline.SplineAffineVector(1 - Ratio))
        else
          FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
            VectorLerp(FPositionFrom, FPositionTo, Ratio));
      end;
    end;
    Ratio := 1;
    if FOwner <> nil then
      if FOwner.FTimeManager <> nil then
      Ratio := FOwner.FTimeManager.GetCurrentIntervalFactor;
    FPositionStepElapsed := DeltaTime * Ratio + FPositionStepElapsed;
  end;
end;
{ @end $5989A8 }

{ @routine $598D7C TXCameraTrack_DoLocalMove }
procedure TXCameraTrack.DoLocalMove(DeltaTime: Double);
var Factor, Speed, EaseTime: Single; Ratio: Double;
  Point: TXCameraTrackPoint;
begin
  if FContinuous then
  begin
    if FTargetLength > 0 then
    begin
      Speed := FTargetSpeed / (FTargetTimeUnit / 1000);
      EaseTime := 2 * FEaseFraction * FTargetLength / Speed;
      Ratio := 1;
      if FOwner <> nil then
      if FOwner.FTimeManager <> nil then
        Ratio := FOwner.FTimeManager.GetCurrentIntervalFactor;
      FTargetElapsed := DeltaTime * Ratio + FTargetElapsed;
      Factor := 1;
      if FTargetElapsed <= EaseTime then
        Factor := FTargetElapsed / EaseTime;
      if (FTargetDuration - EaseTime <= FTargetElapsed) and
        (FTargetElapsed <= FTargetDuration) then
        Factor := 1 - (FTargetElapsed - (FTargetDuration - EaseTime)) / EaseTime;
      if (FTargetElapsed > EaseTime) and
        (FTargetDuration - EaseTime > FTargetElapsed) then Factor := 1;
      FTargetDistance := FTargetDistance + DeltaTime * Speed * Factor *
        FOwner.FTimeManager.GetCurrentIntervalFactor * Ratio;
      if (FTargetLength <> 0) and (FTargetDistance / FTargetLength >= 0) and
        (FTargetDistance / FTargetLength <= 1) then
        case FMode of
          mmDoTrackOnce, mmDoTrackListBounceForward, mmDoTrackListLoop: FOwner.FCamera.FPosition.SetAsAffineVector(
            GetLocalPosition(FTargetDistance / FTargetLength));
          mmDoTrackListBounceBackward: FOwner.FCamera.FPosition.SetAsAffineVector(
            GetLocalPosition(1 - FTargetDistance / FTargetLength));
        end;
    end;
  end
  else
  begin
    Ratio := FTargetStepElapsed / FTargetStepDuration;
    if FOwner <> nil then
    begin
      Point := GetCurrentTrackPoint;
      if Point <> nil then
        case Point.FTargetEase of
          amSin: Ratio := -Cos(Ratio * Pi) / 2 + 0.5;
          amSqr: Ratio := Sqr(Ratio);
          amSqrt: Ratio := Sqrt(Ratio);
        end;
      if (Point <> nil) and (FOwner.FCamera <> nil) then
      begin
        if (GetCurrentTrackPointIndex > 0) and (Point.FTargetInterpolation = lmSpline) then
        begin
          if GetMovementMode = mmDoTrackListBounceBackward then
            FOwner.FCamera.FPosition.SetAsAffineVector(
              FTargetSpline.SplineAffineVector(GetCurrentTrackPointIndex + (1 - Ratio)))
          else
            FOwner.FCamera.FPosition.SetAsAffineVector(
              FTargetSpline.SplineAffineVector(GetCurrentTrackPointIndex + Ratio - 1));
        end
        else if (GetMovementMode = mmDoTrackListBounceBackward) and (Point.FTargetInterpolation = lmSpline) then
          FOwner.FCamera.FPosition.SetAsAffineVector(
            FTargetSpline.SplineAffineVector(1 - Ratio))
        else
          FOwner.FCamera.FPosition.SetAsAffineVector(
            VectorLerp(FTargetFrom, FTargetTo, Ratio));
      end;
    end;
    Ratio := 1;
    if FOwner <> nil then
      if FOwner.FTimeManager <> nil then
      Ratio := FOwner.FTimeManager.GetCurrentIntervalFactor;
    FTargetStepElapsed := DeltaTime * Ratio + FTargetStepElapsed;
  end;
end;
{ @end $598D7C }

{ @routine $59911C TXCameraTrack_Move }
procedure TXCameraTrack.Move(DeltaTime: Double);
var PositionDone, TargetDone, ContinuousPositionDone, ContinuousTargetDone: Boolean;
  Point: TXCameraTrackPoint;
begin
  if FContinuous then
  begin
    if GetMovementMode <> mmNone then
    begin
      DoMove(DeltaTime);
      DoLocalMove(DeltaTime);
      ContinuousPositionDone := False;
      ContinuousTargetDone := False;
      if FPositionLength = 0 then ContinuousPositionDone := True
      else if (FPositionDistance / FPositionLength < 0) or
        (FPositionDistance / FPositionLength > 1) then ContinuousPositionDone := True;
      if FTargetLength = 0 then ContinuousTargetDone := True
      else if (FTargetDistance / FTargetLength < 0) or
        (FTargetDistance / FTargetLength > 1) then ContinuousTargetDone := True;
      if ContinuousPositionDone then
      if ContinuousTargetDone then
      begin
        case FMode of
          mmDoTrackOnce: SetMovementMode(mmNone);
          mmDoTrackListBounceForward: SetMovementMode(mmDoTrackListBounceBackward);
          mmDoTrackListBounceBackward: SetMovementMode(mmDoTrackListBounceForward);
        end;
        RefreshMoveParameters;
      end;
    end;
  end
  else
  begin
    if (GetCount <= 0) or (GetMovementMode = mmNone) then Exit;
    RefreshSplines;
    PositionDone := True;
    TargetDone := True;
    Point := GetCurrentTrackPoint;
    if Point <> nil then
      case Point.FAction of
        rmNone: if FPositionStepElapsed < FPositionStepDuration then
           begin
             DoMove(DeltaTime);
             PositionDone := False;
           end;
        rmBeforeMove:
          begin
            if FTargetStepElapsed < FTargetStepDuration then
            begin
              DoLocalMove(DeltaTime);
              TargetDone := False;
            end;
            if FPositionStepElapsed < FPositionStepDuration then
            if TargetDone then
            begin
              DoMove(DeltaTime);
              PositionDone := False;
            end;
          end;
        rmAfterMove:
          begin
            if FPositionStepElapsed < FPositionStepDuration then
            begin
              DoMove(DeltaTime);
              PositionDone := False;
            end
            else if FOwner <> nil then
              if FOwner.FCamera <> nil then
              if FOwner.FCamera.TargetObject <> nil then
              FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
                GetCurrentTrackPoint.FPosition.GetAsAffineVector);
            if FTargetStepElapsed < FTargetStepDuration then
            if PositionDone then
            begin
              DoLocalMove(DeltaTime);
              TargetDone := False;
            end;
          end;
        rmSameTimeMove:
          begin
            if FPositionStepElapsed < FPositionStepDuration then
            begin
              DoMove(DeltaTime);
              PositionDone := False;
            end
            else if FOwner <> nil then
              if FOwner.FCamera <> nil then
              if FOwner.FCamera.TargetObject <> nil then
              FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(
                GetCurrentTrackPoint.FPosition.GetAsAffineVector);
            if FTargetStepElapsed < FTargetStepDuration then
            begin
              DoLocalMove(DeltaTime);
              TargetDone := False;
            end;
          end;
      end;
    if PositionDone then
    if TargetDone then
    begin
      case FMode of
        mmDoTrackOnce: if GetCurrentTrackPointIndex = GetFinishPointIndex then SetMovementMode(mmNone);
        mmDoTrackListBounceForward: if GetCurrentTrackPointIndex = GetFinishPointIndex then SetMovementMode(mmDoTrackListBounceBackward);
        mmDoTrackListBounceBackward: if GetCurrentTrackPointIndex = GetStartPointIndex then SetMovementMode(mmDoTrackListBounceForward);
      end;
      SetCurrentTrackPointIndex(GetNextTrackPointIndex);
      RefreshMoveParameters;
    end;
  end;
end;
{ @end $59911C }

procedure TXCameraTrack.JumpCameraToTrackPoint(Index: Integer);
var
  Point: TXCameraTrackPoint;
begin
  if Assigned(FOwner) then
  if Assigned(FOwner.FCamera) then
  begin
    Point := GetTrackPoint(Index);
    if Assigned(Point) then
    begin
      if Assigned(FOwner.FCamera.TargetObject) then
        FOwner.FCamera.TargetObject.FPosition.SetAsAffineVector(Point.FPosition.GetAsAffineVector);
      FOwner.FCamera.FPosition.SetAsAffineVector(Point.FTarget.GetAsAffineVector);
    end;
  end;
end;

{ @routine $599494 TXCameraTrack_Add }
function TXCameraTrack.Add: TXCameraTrackPoint;
begin
  Result := TXCameraTrackPoint.Create(Self);
  FPoints.Add(Result);
end;
{ @end $599494 }

{ @routine $5994B8 TXCameraTrack_GetTrackPoint }
function TXCameraTrack.GetTrackPoint(Index: Integer): TXCameraTrackPoint;
begin
  if (Index >= 0) and (Index < GetCount) then
    Result := TXCameraTrackPoint(FPoints[Index])
  else Result := nil;
end;
{ @end $5994B8 }

{ @routine $5994E0 TXCameraTrack_Delete }
procedure TXCameraTrack.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    TObject(FPoints[Index]).Free;
    FPoints.Delete(Index);
  end;
end;
{ @end $5994E0 }

procedure TXCameraTrack.Delete(Point: TXCameraTrackPoint);
begin
  FPoints.Delete(IndexOf(Point));
  Point.Free;
end;

{ @routine $599514 TXCameraTrack_Clear }
procedure TXCameraTrack.Clear;
var I: Integer;
begin
  for I := 0 to GetCount - 1 do
    TObject(FPoints[I]).Free;
  FPoints.Clear;
end;
{ @end $599514 }

{ @routine $59954C TXCameraTrack_Insert }
function TXCameraTrack.Insert(Index: Integer): TXCameraTrackPoint;
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    Result := TXCameraTrackPoint.Create(Self);
    FPoints.Insert(Index, Result);
  end
  else Result := nil;
end;
{ @end $59954C }


function TXCameraTrack.IndexOf(Point: TXCameraTrackPoint): Integer;
begin
  Result := FPoints.IndexOf(Point);
end;

procedure TXCameraTrack.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $599588 TXCameraTrack_LoadFromBinStream }
procedure TXCameraTrack.LoadFromBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    FName := LoadStrStream(Stream);
    Stream.Read(N, 4);
    if N > 0 then
      for I := 0 to N - 1 do Add.LoadFromBinStream(Stream);
    Stream.Read(FContinuous, 1);
    Stream.Read(FPositionTimeUnit, 4);
    Stream.Read(FPositionSpeed, 4);
    Stream.Read(FTargetTimeUnit, 4);
    Stream.Read(FTargetSpeed, 4);
    Stream.Read(FEaseFraction, 4);
    Stream.Read(FRangeStart, 4);
    Stream.Read(FRangeEnd, 4);
    Stream.Read(FPositionDistance, 4);
    Stream.Read(FTargetDistance, 4);
    Stream.Read(FMode, 1);
    SetMovementMode(FMode);
    Stream.Read(FPositionElapsed, 4);
    Stream.Read(FTargetElapsed, 4);
  end;
end;
{ @end $599588 }

procedure TXCameraTrack.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $5996E8 TXCameraTrack_SaveToBinStream }
procedure TXCameraTrack.SaveToBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, FName);
    N := GetCount;
    Stream.Write(N, 4);
    if N > 0 then
      for I := 0 to N - 1 do GetTrackPoint(I).SaveToBinStream(Stream);
    Stream.Write(FContinuous, 1);
    Stream.Write(FPositionTimeUnit, 4);
    Stream.Write(FPositionSpeed, 4);
    Stream.Write(FTargetTimeUnit, 4);
    Stream.Write(FTargetSpeed, 4);
    Stream.Write(FEaseFraction, 4);
    Stream.Write(FRangeStart, 4);
    Stream.Write(FRangeEnd, 4);
    Stream.Write(FPositionDistance, 4);
    Stream.Write(FTargetDistance, 4);
    Stream.Write(FMode, 1);
    Stream.Write(FPositionElapsed, 4);
    Stream.Write(FTargetElapsed, 4);
  end;
end;
{ @end $5996E8 }

{ @routine $59980C TXCameraTrackList_Create }
constructor TXCameraTrackList.Create;
begin
  FTracks := TList.Create;
  FCurrentIndex := -1;
  FActive := True;
end;
{ @end $59980C }

{ @routine $599854 TXCameraTrackList_Destroy }
destructor TXCameraTrackList.Destroy;
begin
  Clear;
  FTracks.Free;
  inherited Destroy;
end;
{ @end $599854 }

{ @routine $599888 TXCameraTrackList_SetCamera }
procedure TXCameraTrackList.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
end;
{ @end $599888 }

{ @routine $59988C TXCameraTrackList_SetDateTimeManager }
procedure TXCameraTrackList.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FTimeManager := Value;
end;
{ @end $59988C }

{ @routine $599890 TXCameraTrackList_SetCurrentTrackIndex }
procedure TXCameraTrackList.SetCurrentTrackIndex(Value: Integer);
begin
  if (Value >= 0) and (Value < Count) then FCurrentIndex := Value;
end;
{ @end $599890 }

{ @routine $5998AC TXCameraTrackList_GetCurrentTrackName }
function TXCameraTrackList.GetCurrentTrackName: AnsiString;
begin
  if Get(FCurrentIndex) <> nil then Result := Get(FCurrentIndex).FName
  else Result := '';
end;
{ @end $5998AC }

{ @routine $5998E4 TXCameraTrackList_SetCurrentTrackName }
procedure TXCameraTrackList.SetCurrentTrackName(const Value: AnsiString);
var I: Integer;
begin
  I := IndexOf(Value);
  if I >= 0 then SetCurrentTrackIndex(I);
end;
{ @end $5998E4 }

{ @routine $599900 TXCameraTrackList_SetEnable }
procedure TXCameraTrackList.SetEnable(Value: Boolean);
begin
  FActive := Value;
end;
{ @end $599900 }

{ @routine $599904 TXCameraTrackList_SetCadencer }
procedure TXCameraTrackList.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if FCadencer <> nil then FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if FCadencer <> nil then FCadencer.Subscribe(Self);
  end;
end;
{ @end $599904 }

{ @routine $599930 TXCameraTrackList_Add }
function TXCameraTrackList.Add: TXCameraTrack;
begin
  Result := TXCameraTrack.Create(Self);
  FTracks.Add(Result);
end;
{ @end $599930 }

{ @routine $599954 TXCameraTrackList_Delete }
procedure TXCameraTrackList.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
  begin
    TXCameraTrack(FTracks[Index]).Destroy;
    FTracks.Delete(Index);
  end;
end;
{ @end $599954 }

{ @routine $599988 TXCameraTrackList_GetByIndex }
function TXCameraTrackList.Get(Index: Integer): TXCameraTrack; // @identity GetByIndex
begin
  if (Index >= 0) and (Index < Count) then Result := TXCameraTrack(FTracks[Index])
  else Result := nil;
end;
{ @end $599988 }

{ @routine $5999B0 TXCameraTrackList_Get }
function TXCameraTrackList.Get(Name: AnsiString): TXCameraTrack;
var I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(Get(I).FName, Name) then
    begin
      Result := Get(I);
      Exit;
    end;
end;
{ @end $5999B0 }

{ @routine $599A38 TXCameraTrackList_IndexOfByName }
function TXCameraTrackList.IndexOf(Name: AnsiString): Integer; // @identity IndexOfByName
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TXCameraTrack(FTracks[I]).FName, Name) then
    begin
      Result := I;
      Exit;
    end;
end;
{ @end $599A38 }

{ @routine $599AC0 TXCameraTrackList_IndexOf }
function TXCameraTrackList.IndexOf(Track: TXCameraTrack): Integer;
begin
  Result := FTracks.IndexOf(Track);
end;
{ @end $599AC0 }

{ @routine $599ACC TXCameraTrackList_Clear }
procedure TXCameraTrackList.Clear;
var I: Integer;
begin
  for I := 0 to Count - 1 do TXCameraTrack(FTracks[I]).Destroy;
  FTracks.Clear;
end;
{ @end $599ACC }

{ @routine $599B04 TXCameraTrackList_Count }
function TXCameraTrackList.Count: Integer;
begin
  Result := FTracks.Count;
end;
{ @end $599B04 }

{ @routine $599B0C TXCameraTrackList_DoProgress }
procedure TXCameraTrackList.DoProgress(const Times: TProgressTimes);
var Track: TXCameraTrack;
begin
  if FActive then
  begin
    Track := Get(FCurrentIndex);
    if Track <> nil then Track.Move(Times.DeltaTime);
    inherited DoProgress(Times);
  end;
end;
{ @end $599B0C }

procedure TXCameraTrackList.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $599B3C TXCameraTrackList_LoadFromBinStream }
procedure TXCameraTrackList.LoadFromBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    Clear;
    Stream.Read(FActive, 1);
    Stream.Read(N, 4);
    if N > 0 then
      for I := 0 to N - 1 do Add.LoadFromBinStream(Stream);
  end;
end;
{ @end $599B3C }

procedure TXCameraTrackList.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $599B94 TXCameraTrackList_SaveToBinStream }
procedure TXCameraTrackList.SaveToBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    Stream.Write(FActive, 1);
    N := Count;
    Stream.Write(N, 4);
    if N > 0 then
      for I := 0 to N - 1 do Get(I).SaveToBinStream(Stream);
  end;
end;
{ @end $599B94 }


// @unit-initialization $599C24
// @unit-finalization $599BF4
initialization
end.
