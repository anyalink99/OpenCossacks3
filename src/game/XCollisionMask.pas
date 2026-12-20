unit XCollisionMask;
{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE FAST_UNIT_RESPONSE_WIN64}
  {$ENDIF}
{$ENDIF}
interface
uses {$IFDEF FAST_UNIT_RESPONSE_WIN64}Windows, {$ENDIF}OSWPersistentClasses, XPathTypes, XPath, Classes, OSWGeometry;
type
  TXCollisionTestState = (ctsNone, ctsEndWorld, ctsCollided); // @size $01
  TXCollisionTransformMaskOption = (tmoScale, tmoRotate, tmoIntervalRotate); // @size $01
  TXCollisionTransformMaskOptions = set of TXCollisionTransformMaskOption; // @size $01
  TXCollisionLayerOption = (cloTerrain, cloWater, cloSky); // @size $01
  TXCollisionLayerOptions = set of TXCollisionLayerOption; // @size $01
  TXCollisionOption = (coTest, coWrite); // @size $01
  TXCollisionOptions = set of TXCollisionOption; // @size $01
  TXCollisionTestTypeOption = (cttoNone, cttoPriority, cttoClassificationUnit, cttoBaseNameUnit); // @size $01
  TXCollisionTestPriorityOption = (ctpoNever, ctpoAlways, ctpoLess, ctpoLequal,
    ctpoEqual, ctpoGequal, ctpoGreater, ctpoNotEqual); // @size $01
  TXCollisionTestUnitOption = (ctuoAlways, ctuoNever, ctuoAlwaysWithList, ctuoNeverWithList); // @size $01
  TXCollisionMask = class(TObject) // @size $20
  public
    FCells: array of array of Boolean; // @offset $04
    FWidth: Integer; // @offset $08
    FHeight: Integer; // @offset $0C
    Mirrored: Boolean; // @offset $10
    FOnChange: TNotifyEvent; // @offset $18
    procedure PrepareMask; // @addr $84A0E0
    procedure Clear; // @addr $84A188
    function GetItem(Y, X: Integer): Boolean; // @addr $84A130
    procedure SetItem(Y, X: Integer; Value: Boolean); // @addr $84A150
    procedure SetOnChange(Value: TNotifyEvent); // @addr $84A20C
    procedure SetWidth(Value: Integer); // @addr $84A220
    procedure SetHeight(Value: Integer); // @addr $84A25C
    procedure Get(Rows, Cols: Integer; const Values: array of Boolean); // @unbound
    procedure SetSize(Rows, Cols: Integer); // @addr $84A1C8
    constructor Create(Rows, Cols: Integer); // @addr $849FCC
    destructor Destroy; override; // @addr $84A028
    procedure Assign(Source: TXCollisionMask); // @addr $84A05C
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @addr $84A298
    procedure SaveToBinStream(Stream: TStream); // @addr $84A348
  published
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property Reflect: Boolean read Mirrored write Mirrored;
    property OnChange: TNotifyEvent read FOnChange write SetOnChange;
  end;
  TXCollisionInterface = class(TObject) // @size $50
  public
    FWorld: TObject; // @offset $04
    FMask: TXCollisionMask; // @offset $08
    FPath: TXPath; // @offset $0C
    FOwner: TObject; // @offset $10
    FPriority: Integer; // @offset $14
    BackgroundPriority: Integer; // @offset $18
    FAngle: Integer; // @offset $1C
    FScale: Single; // @offset $20
    FTransformFlags: TXCollisionTransformMaskOptions; // @offset $24
    FMaskFlags: TXCollisionLayerOptions; // @offset $25
    FFlags: TXCollisionOptions; // @offset $26
    FMode: TXCollisionTestTypeOption; // @offset $27
    PriorityComparison: TXCollisionTestPriorityOption; // @offset $28
    FBackgroundComparison: TXCollisionTestUnitOption; // @offset $29
    FRegistered: Boolean; // @offset $2A
    FFailed: Boolean; // @offset $2B
    FOnPlacementRejected: TNotifyEvent; // @offset $30
    FPreviousX: Integer; // @offset $38
    FPreviousY: Integer; // @offset $3C
    FPreviousScale: Single; // @offset $40
    FPreviousAngle: Integer; // @offset $44
    FPreviousFlags: TXCollisionTransformMaskOptions; // @offset $48
    FPreviousMaskFlags: TXCollisionLayerOptions; // @offset $49
    FPreviousOptions: TXCollisionOptions; // @offset $4A
    FPreviousMode: TXCollisionTestTypeOption; // @offset $4B
    FPreviousPriorityComparison: TXCollisionTestPriorityOption; // @offset $4C
    FPreviousBackgroundComparison: TXCollisionTestUnitOption; // @offset $4D
    procedure Redraw; // @unbound
    function IsEnabled: Boolean; // @addr $84DF38
    constructor Create; // @addr $84A3E8
    destructor Destroy; override; // @addr $84A448
    procedure Assign(Source: TXCollisionInterface); // @addr $84A480
    procedure Prepare; // @addr $84A4F8
    procedure StandMaskToWorld(X, Y: Integer); // @addr $84A548
    procedure OnMaskChanged(Sender: TObject); // @addr $84A5A0
    procedure SetMask(Value: TXCollisionMask); // @addr $84DC04
    function TestPriorityWithWorld(X, Y: Integer): Boolean; // @addr $84A7D8
    function TestMaskWithWorld(X, Y: Integer): Boolean; // @addr $84A958
    procedure WriteMaskToWorld(X, Y: Integer); // @addr $84D648
    procedure DeleteMaskFromWorld; // @addr $84D080
    function TestMaskRotation(X, Y: Integer; FromDirection, ToDirection: TXRotationDirection): Boolean; // @unbound
    function TestLine(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState; // @unbound
    function TraceLine(const Start, Finish: TAffineVector; IncludeBlockedEnds: Boolean; var Previous, Hit: TAffineVector): Boolean; overload; // @unbound
    function TraceLine(const Start, Finish: TAffineVector): Boolean; overload; // @unbound
    function TestLineExt(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState; // @addr $84B10C
    function TestLineSoft(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState; // @addr $84B714
    function CheckLine(const Start, Finish: TAffineVector; var Position: TAffineVector): TXCollisionTestState; // @addr $84BC8C
    function GetUncollidedPosition(const Position: TAffineVector; var FreePosition: TAffineVector; Radius: Integer): Boolean; // @addr $84A5A4
    function TraceLineQuadTree(Level: Integer; Start, Finish: TAffineVector;
      IncludeBlockedEnds: Boolean; var Previous, Hit: TAffineVector): Boolean; overload; // @addr $84C63C @ida "bool __userpurge $name@<al>(TXCollisionInterface *Self@<eax>, int Level@<edx>, const TAffineVector *Start@<ecx>, const TAffineVector *Finish@<^12>, bool IncludeBlockedEnds@<^8>, TAffineVector *Previous@<^4>, TAffineVector *Hit@<^0>);"
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @addr $84DC1C
    procedure SaveToBinStream(Stream: TStream); // @addr $84DE08
    procedure SetWorld(Value: TObject); // @addr $84DBF4
    function TestPositionWithWorld(const Position: TAffineVector): Boolean; // @addr $84A930
    function TraceLineQuadTree(Level: Integer; const Start, Finish: TAffineVector): Boolean; overload; // @addr $84D05C @identity SegmentAllowedAtLevel @ida "bool __userpurge $name@<al>(TXCollisionInterface *Self@<eax>, int Level@<edx>, const TAffineVector *Start@<ecx>, const TAffineVector *Finish@<^0>);"
  published
    property World: TObject read FWorld write SetWorld;
    property Mask: TXCollisionMask read FMask write SetMask;
    property Path: TXPath read FPath;
    property GameObject: TObject read FOwner write FOwner;
    property Priority: Integer read FPriority write FPriority;
    property NullPriority: Integer read BackgroundPriority write BackgroundPriority;
    property Rotate: Integer read FAngle write FAngle;
    property ScaleFactor: Single read FScale write FScale;
    property TransformMaskOptions: TXCollisionTransformMaskOptions read FTransformFlags write FTransformFlags;
    property LayerOptions: TXCollisionLayerOptions read FMaskFlags write FMaskFlags;
    property Options: TXCollisionOptions read FFlags write FFlags;
    property TestTypeOption: TXCollisionTestTypeOption read FMode write FMode;
    property TestPriorityOption: TXCollisionTestPriorityOption read PriorityComparison write PriorityComparison;
    property TestUnitOption: TXCollisionTestUnitOption read FBackgroundComparison write FBackgroundComparison;
    property IsStanding: Boolean read FRegistered;
    property Failed: Boolean read FFailed;
    property OnFailed: TNotifyEvent read FOnPlacementRejected write FOnPlacementRejected;
  end;
  TPathData = class(TObject) // @size $34
  public
    FCollision: TXCollisionInterface; // @offset $04
    FStart: TAffineVector; // @offset $08
    FFinish: TAffineVector; // @offset $14
    FOnThreadState: AnsiString; // @offset $20
    FUseClear: Boolean; // @offset $24
    FCurrentIndex: Integer; // @offset $28
    FSkipCount: Integer; // @offset $2C
    FMaxWaveDepth: Integer; // @offset $30
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    FCalcResult: Integer;
    {$ENDIF}
  end;

  TPathDataThread = class(TThread) // @size $6C
  public
    FQueue: TPersistentObjectList; // @offset $40
    FActive: TPathData; // @offset $44
    FRequestToAdd: TPathData; // @offset $48
    FAddedRequestIndex: Integer; // @offset $4C
    FCancelCollision: TXCollisionInterface; // @offset $50
    FRequestIndexToDelete: Integer; // @offset $54
    FDeltaPriority: Integer; // @offset $58
    FDynamicPriority: Boolean; // @offset $5C
    FStaticPriority: TThreadPriority; // @offset $5D
    FMinPriority: TThreadPriority; // @offset $5E
    FMaxPriority: TThreadPriority; // @offset $5F
    FSleepLength: Integer; // @offset $60
    FSleepStep: Integer; // @offset $64
    FClosing: Boolean; // @offset $68
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    FQueueLock: Windows.TCriticalSection;
    FCompletedQueue: TPersistentObjectList;
    FCompletedCount: LongInt;
    FWakeEvent: Windows.THandle;
    FIdleEvent: Windows.THandle;
    FPauseCount: Integer;
    FActiveCancelled: Boolean;
    function IndexOfLocked(Collision: TXCollisionInterface): Integer;
    procedure PauseThread;
    procedure ResumeThread;
    function IsPaused: Boolean;
    procedure FlushCompletedPaths;
    {$ENDIF}
    constructor Create; virtual; // @unbound
    destructor Destroy; override; // @unbound
    procedure Execute; override; // @unbound
    procedure SafeFirstDelete; // @unbound
    procedure SafeDelete; // @unbound
    procedure SafeAdd; // @unbound
    procedure SafeSwapFirstWithLast; // @unbound
    procedure SafeBeginPath; // @unbound
    procedure SafeEndPath; // @unbound
    procedure Delete(Index: Integer); // @unbound
    function GetDataListCount: Integer; // @unbound
    procedure Setup(SleepLength: Integer; DynamicPriority: Boolean; StaticPriority: TThreadPriority; Closing: Boolean); // @unbound
    procedure SafeClean; // @addr $84DF64
    procedure SafeRemove; // @addr $84DF84
    procedure DoPriority; // @addr $84DFE8
    function IndexOf(Collision: TXCollisionInterface): Integer; // @addr $84E044
    procedure Remove(Collision: TXCollisionInterface); // @addr $84E074
    function Count: Integer; // @addr $84E098
    procedure Calc(Collision: TXCollisionInterface; const Start, Finish: TAffineVector;
      UseClear: Boolean; CurrentIndex, SkipCount, MaxWaveDepth: Integer; OnThreadState: AnsiString; CalculateAsap: Boolean); // @addr $84E0A0
    procedure PathDataThreadTerminate; // @addr $84E1D0
    procedure Clean; // @addr $84E1F8
  end;
const
  cTXCollisionTransformMaskOption: array[TXCollisionTransformMaskOption] of AnsiString = ('tmoScale', 'tmoRotate', 'tmoIntervalRotate'); // @addr $8FA7F0 @indirect $8FC100
  cTXCollisionLayerOption: array[TXCollisionLayerOption] of AnsiString = ('cloTerrain', 'cloWater', 'cloSky'); // @addr $8FA7FC @indirect $8FC97C
  cTXCollisionOption: array[TXCollisionOption] of AnsiString = ('coTest', 'coWrite'); // @addr $8FA808 @indirect $8FBDE4
  cTXCollisionTestTypeOption: array[TXCollisionTestTypeOption] of AnsiString = ('cttoNone', 'cttoPriority', 'cttoClassificationUnit', 'cttoBaseNameUnit'); // @addr $8FA810 @indirect $8FCA54
  cTXCollisionTestPriorityOption: array[TXCollisionTestPriorityOption] of AnsiString = ('ctpoNever', 'ctpoAlways', 'ctpoLess', 'ctpoLequal', 'ctpoEqual', 'ctpoGequal', 'ctpoGreater', 'ctpoNotEqual'); // @addr $8FA820 @indirect $8FBDE0
  cTXCollisionTestUnitOption: array[TXCollisionTestUnitOption] of AnsiString = ('ctuoAlways', 'ctuoNever', 'ctuoAlwaysWithList', 'ctuoNeverWithList'); // @addr $8FA840 @indirect $8FBEA8

{$IFDEF FPC}
type
  { Exact observations for a clear segment, including ancestor blocks that
    extend outside its bounding box. Overflow always requires a fresh trace. }
  TMoveTrace = record
    Count: Integer;
    Probes: array[0..23] of Cardinal;
  end;
  PMoveTrace = ^TMoveTrace;

function MoveTraceStillClear(WorldObj: TObject; Level: Integer; const Trace: TMoveTrace): Boolean;
function TestPriorityWithWorldThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  X, Y, aPriority: Integer; aComparison: TXCollisionTestPriorityOption): Boolean;
function TestPositionWithWorldThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  const Position: TAffineVector; aPriority: Integer; aComparison: TXCollisionTestPriorityOption): Boolean;
function TraceLineQuadTreeThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  Level: Integer; const Start, Finish: TAffineVector; Trace: PMoveTrace = nil): Boolean;
{$ENDIF}

implementation

uses OSWVectorTypes, XGameObject, XMath, Types, XWorld, OSWApplicationFileIO, SysUtils{$IFDEF FAST_UNIT_RESPONSE_WIN64}, XPortSettings{$ENDIF};

const
  HalfCellSize = 1 / 4;

{ @routine $849FCC TXCollisionMask_Create }
constructor TXCollisionMask.Create(Rows, Cols: Integer);
begin
  FCells := nil;
  Mirrored := True;
  SetSize(Rows, Cols);
  PrepareMask;
end;
{ @end $849FCC }

{ @routine $84A028 TXCollisionMask_Destroy }
destructor TXCollisionMask.Destroy;
begin
  FCells := nil;
  inherited Destroy;
end;
{ @end $84A028 }

{ @routine $84A05C TXCollisionMask_Assign }
procedure TXCollisionMask.Assign(Source: TXCollisionMask);
var Y, X: Integer;
begin
  if Assigned(Source) then
  begin
    Mirrored := Source.Mirrored;
    SetSize(Source.Height, Source.Width);
    for Y := 0 to Height - 1 do
      for X := 0 to Width - 1 do SetItem(Y, X, Source.GetItem(Y, X));
    SetOnChange(Source.FOnChange);
  end;
end;
{ @end $84A05C }

{ @routine $84A0E0 TXCollisionMask_PrepareMask }
procedure TXCollisionMask.PrepareMask;
var Y, X: Integer;
begin
  SetSize(Height, Width);
  for Y := 0 to Height - 1 do
    for X := 0 to Width - 1 do FCells[Y, X] := False;
  if Assigned(FOnChange) then FOnChange(Self);
end;
{ @end $84A0E0 }

{ @routine $84A130 TXCollisionMask_GetItem }
function TXCollisionMask.GetItem(Y, X: Integer): Boolean;
begin
  if (Y >= 0) and (Y < Height) and (X >= 0) and (X < Width) then Result := FCells[Y, X]
  else Result := False;
end;
{ @end $84A130 }

{ @routine $84A150 TXCollisionMask_SetItem }
procedure TXCollisionMask.SetItem(Y, X: Integer; Value: Boolean);
begin
  if Value <> FCells[Y, X] then
  begin
    FCells[Y, X] := Value;
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
{ @end $84A150 }

{ @routine $84A188 TXCollisionMask_Clear }
procedure TXCollisionMask.Clear;
var Y, X: Integer;
begin
  for Y := 0 to Height - 1 do
    for X := 0 to Width - 1 do FCells[Y, X] := False;
  if Assigned(FOnChange) then FOnChange(Self);
end;
{ @end $84A188 }

{ @routine $84A1C8 TXCollisionMask_SetSize }
procedure TXCollisionMask.SetSize(Rows, Cols: Integer);
begin
  if (Cols <> Width) or (Rows <> Height) then
  begin
    FWidth := Cols;
    FHeight := Rows;
    SetLength(FCells, Rows, Cols);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
{ @end $84A1C8 }

{ @routine $84A20C TXCollisionMask_SetOnChange }
procedure TXCollisionMask.SetOnChange(Value: TNotifyEvent);
begin
  FOnChange := Value;
end;
{ @end $84A20C }

procedure TXCollisionMask.Get(Rows, Cols: Integer; const Values: array of Boolean);
var
  Row, Col, Index: Byte;
begin
  SetSize(Rows, Cols);
  Index := 0;
  for Row := 0 to Height - 1 do
    for Col := 0 to Width - 1 do
    begin
      SetItem(Row, Col, Values[Index]);
      Inc(Index);
    end;
end;

{ @routine $84A220 TXCollisionMask_SetWidth }
procedure TXCollisionMask.SetWidth(Value: Integer);
begin
  if Value <> Width then
  begin
    FWidth := Value;
    SetLength(FCells, Height, Width);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
{ @end $84A220 }

{ @routine $84A25C TXCollisionMask_SetHeight }
procedure TXCollisionMask.SetHeight(Value: Integer);
begin
  if Value <> Height then
  begin
    FHeight := Value;
    SetLength(FCells, Height, Width);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
{ @end $84A25C }

procedure TXCollisionMask.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $84A298 TXCollisionMask_LoadFromBinStream }
procedure TXCollisionMask.LoadFromBinStream(Stream: TStream);
var
  Rows, Cols, Y, X: Integer;
  Value: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Rows, SizeOf(Rows));
    Stream.Read(Cols, SizeOf(Cols));
    SetSize(Rows, Cols);
    for Y := 0 to Height - 1 do
      for X := 0 to Width - 1 do
      begin
        Stream.Read(Value, SizeOf(Value));
        SetItem(Y, X, Value);
      end;
    Stream.Read(Mirrored, SizeOf(Mirrored));
  end;
end;
{ @end $84A298 }

procedure TXCollisionMask.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $84A348 TXCollisionMask_SaveToBinStream }
procedure TXCollisionMask.SaveToBinStream(Stream: TStream);
var
  Y, X: Integer;
  Value: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(Height, SizeOf(Height));
    Stream.Write(Width, SizeOf(Width));
    for Y := 0 to Height - 1 do
      for X := 0 to Width - 1 do
      begin
        Value := GetItem(Y, X);
        Stream.Write(Value, SizeOf(Value));
      end;
    Stream.Write(Mirrored, SizeOf(Mirrored));
  end;
end;
{ @end $84A348 }

{ @routine $84A3E8 TXCollisionInterface_Create }
constructor TXCollisionInterface.Create;
begin
  FWorld := nil;
  FMask := nil;
  FPath := TXPath.Create;
  Path.Collision := Self;
  FScale := 1;
  FRegistered := False;
  Prepare;
end;
{ @end $84A3E8 }

{ @routine $84A448 TXCollisionInterface_Destroy }
destructor TXCollisionInterface.Destroy;
begin
  Path.Destroy;
  DeleteMaskFromWorld;
  inherited Destroy;
end;
{ @end $84A448 }

{ @routine $84A480 TXCollisionInterface_Assign }
procedure TXCollisionInterface.Assign(Source: TXCollisionInterface);
begin
  if Source <> nil then
  begin
    SetWorld(Source.World);
    SetMask(Source.Mask);
    Mask.SetOnChange(OnMaskChanged);
    FAngle := Source.FAngle;
    FScale := Source.FScale;
    Priority := Source.Priority;
    BackgroundPriority := Source.BackgroundPriority;
    FTransformFlags := Source.FTransformFlags;
    FMaskFlags := Source.FMaskFlags;
    FFlags := Source.FFlags;
    FMode := Source.FMode;
    PriorityComparison := Source.PriorityComparison;
    FBackgroundComparison := Source.FBackgroundComparison;
    TMethod(FOnPlacementRejected).Code := TMethod(Source.FOnPlacementRejected).Code;
    TMethod(FOnPlacementRejected).Data := TMethod(Source.FOnPlacementRejected).Data;
  end;
end;
{ @end $84A480 }

{ @routine $84A4F8 TXCollisionInterface_Prepare }
procedure TXCollisionInterface.Prepare;
begin
  if Mask <> nil then Mask.PrepareMask;
  FAngle := 0;
  FScale := 1;
  Priority := 0;
  BackgroundPriority := 0;
  FTransformFlags := [];
  FMaskFlags := [];
  FFlags := [];
  FMode := cttoNone;
  PriorityComparison := ctpoLequal;
  FBackgroundComparison := ctuoAlways;
end;
{ @end $84A4F8 }

{ @routine $84A548 TXCollisionInterface_StandMaskToWorld }
procedure TXCollisionInterface.StandMaskToWorld(X, Y: Integer);
begin
  {$IFDEF FPC}
  if FRegistered and (coWrite in FFlags) and
     (X = FPreviousX) and (Y = FPreviousY) and
     (FScale = FPreviousScale) and (FAngle = FPreviousAngle) and
     (FTransformFlags = FPreviousFlags) and (FMaskFlags = FPreviousMaskFlags) and
     (FFlags = FPreviousOptions) and (FMode = FPreviousMode) and
     (PriorityComparison = FPreviousPriorityComparison) and
     (FBackgroundComparison = FPreviousBackgroundComparison) then
    Exit;
  {$ENDIF}
  DeleteMaskFromWorld;
  FPreviousX := X;
  FPreviousY := Y;
  FPreviousScale := FScale;
  FPreviousAngle := FAngle;
  FPreviousFlags := FTransformFlags;
  FPreviousMaskFlags := FMaskFlags;
  FPreviousOptions := FFlags;
  FPreviousMode := FMode;
  FPreviousPriorityComparison := PriorityComparison;
  FPreviousBackgroundComparison := FBackgroundComparison;
  WriteMaskToWorld(X, Y);
end;
{ @end $84A548 }

{ @routine $84A5A0 TXCollisionInterface_OnMaskChanged }
procedure TXCollisionInterface.OnMaskChanged(Sender: TObject);
begin
  // The mask's edit notification has no immediate effect on the world grid.
end;
{ @end $84A5A0 }

{ @routine $84A5A4 TXCollisionInterface_GetUncollidedPosition }
function TXCollisionInterface.GetUncollidedPosition(const Position: TAffineVector; var FreePosition: TAffineVector; Radius: Integer): Boolean;
var
  WidthLimit: Integer;
  BestX, BestY, CenterX, CenterY, Nearest: Integer;
  Cell: TCellPoint;
  Ring, Step, Limit: Integer;
begin
  FreePosition := Position;
  Cell := TXWorld(World).PositionToWorld(Position);
  if TestPriorityWithWorld(Cell.X, Cell.Y) then
    Result := True
  else
  begin
    CenterX := Cell.X;
    CenterY := Cell.Y;
    BestX := -1;
    BestY := -1;
    Nearest := High(Integer);
    if Radius > 0 then Limit := Radius
    else
      with TXWorld(World) do
      begin
        WidthLimit := MaxInteger(Width - CenterX, CenterX);
        Limit := MaxInteger(WidthLimit, MaxInteger(Height - CenterY, CenterY));
      end;
    for Ring := 1 to Limit - 1 do
      if (BestX < 0) or (BestY < 0) then
        for Step := 0 to 2 * Ring do
        begin
          if TestPriorityWithWorld(CenterX - Ring, CenterY - Ring + Step) and (Abs(Ring - Step) < Nearest) then
          begin
            BestX := CenterX - Ring;
            BestY := CenterY - Ring + Step;
            Nearest := Abs(Ring - Step);
          end;
          if TestPriorityWithWorld(CenterX + Ring, CenterY - Ring + Step) and (Abs(Ring - Step) < Nearest) then
          begin
            BestX := CenterX + Ring;
            BestY := CenterY - Ring + Step;
            Nearest := Abs(Ring - Step);
          end;
          if TestPriorityWithWorld(CenterX - Ring + Step, CenterY - Ring) and (Abs(Ring - Step) < Nearest) then
          begin
            BestX := CenterX - Ring + Step;
            BestY := CenterY - Ring;
            Nearest := Abs(Ring - Step);
          end;
          if TestPriorityWithWorld(CenterX - Ring + Step, CenterY + Ring) and (Abs(Ring - Step) < Nearest) then
          begin
            BestX := CenterX - Ring + Step;
            BestY := CenterY + Ring;
            Nearest := Abs(Ring - Step);
          end;
        end;
    if (BestX >= 0) and (BestY >= 0) then
    begin
      FreePosition := TXWorld(World).WorldToPosition(BestY, BestX);
      Result := True;
    end
    else Result := False;
  end;
end;
{ @end $84A5A4 }

procedure TXCollisionInterface.Redraw;
begin
  if FRegistered then
    if not TestMaskWithWorld(FPreviousX, FPreviousY) then
    begin
      FFailed := True;
      if Assigned(FOnPlacementRejected) then FOnPlacementRejected(Self);
    end
    else
    begin
      FFailed := False;
      StandMaskToWorld(FPreviousX, FPreviousY);
    end;
end;

{ @routine $84A7D8 TXCollisionInterface_TestPriorityWithWorld }
function TXCollisionInterface.TestPriorityWithWorld(X, Y: Integer): Boolean;
var Cell: TXCell;
  Items: PPointerObjectList;
  I: Integer;
begin
  Result := False;
  if (X < 0) or (X >= TXWorld(World).Width) or (Y < 0) or (Y >= TXWorld(World).Height) then Exit;
  Cell := TXWorld(World).Cells[Y, X];
  if Cell.Priority <> 1 then
  begin
    case PriorityComparison of
      ctpoLess: if Cell.Priority <= Priority then Exit;
      ctpoLequal: if Cell.Priority < Priority then Exit;
      ctpoEqual: if Cell.Priority <> Priority then Exit;
      ctpoGequal: if Cell.Priority > Priority then Exit;
      ctpoGreater: if Cell.Priority >= Priority then Exit;
      ctpoNotEqual: if Cell.Priority = Priority then Exit;
    end;
    Items := Cell.List;
    for I := Cell.Count - 1 downto 0 do
      if Items^[I] <> Self then
        case PriorityComparison of
          ctpoLess: if TXCollisionInterface(Items^[I]).Priority <= Priority then Exit;
          ctpoLequal: if TXCollisionInterface(Items^[I]).Priority < Priority then Exit;
          ctpoEqual: if TXCollisionInterface(Items^[I]).Priority <> Priority then Exit;
          ctpoGequal: if TXCollisionInterface(Items^[I]).Priority > Priority then Exit;
          ctpoGreater: if TXCollisionInterface(Items^[I]).Priority >= Priority then Exit;
          ctpoNotEqual: if TXCollisionInterface(Items^[I]).Priority = Priority then Exit;
        end;
  end;
  Result := True;
end;
{ @end $84A7D8 }

{ @routine $84A930 TXCollisionInterface_TestPositionWithWorld }
function TXCollisionInterface.TestPositionWithWorld(const Position: TAffineVector): Boolean;
var
  Cell: TCellPoint;
begin
  Cell := TXWorld(World).PositionToWorld(Position);
  Result := TestPriorityWithWorld(Cell.X, Cell.Y);
end;
{ @end $84A930 }

{ @routine $84A958 TXCollisionInterface_TestMaskWithWorld }
function TXCollisionInterface.TestMaskWithWorld(X, Y: Integer): Boolean;
var
  Row, Col, I, MaskY, MaskX: Integer;
  Scale: Single;
  Degrees: Integer;
  V: TAffineVector;
  A, B, C, D: TPoint;
  MinY, MaxY, MinX, MaxX: Integer;
  Grid: TXWorldCells;
  HalfWidth, HalfHeight: Integer;
  ExtentX, ExtentY: Single;
  Angle: Single;
  Cell: TXCell;
  Items: PPointerObjectList;
begin
  if (coTest in FFlags) and (FMode <> cttoNone) then
  begin
    Result := False;
    if (X < 0) or (X >= TXWorld(World).Width) or (Y < 0) or (Y >= TXWorld(World).Height) then Exit;
    Grid := TXWorld(World).Cells;
    if FMode = cttoPriority then
    begin
      if PriorityComparison = ctpoNever then begin Result := False; Exit; end;
      if PriorityComparison = ctpoAlways then begin Result := True; Exit; end;
    end;
    if tmoScale in FTransformFlags then Scale := FScale else Scale := 1;
    if (Mask.Width < 2) and (Mask.Height < 2) then
    begin
      Cell := Grid[Y, X];
      Items := Cell.List;
      if Cell.Priority <> 1 then
      begin
        case PriorityComparison of
          ctpoLess: if Cell.Priority <= Priority then Exit;
          ctpoLequal: if Cell.Priority < Priority then Exit;
          ctpoEqual: if Cell.Priority <> Priority then Exit;
          ctpoGequal: if Cell.Priority > Priority then Exit;
          ctpoGreater: if Cell.Priority >= Priority then Exit;
          ctpoNotEqual: if Cell.Priority = Priority then Exit;
        end;
        for I := Cell.Count - 1 downto 0 do
          if Items^[I] <> Self then
            case PriorityComparison of
              ctpoLess: if TXCollisionInterface(Items^[I]).Priority <= Priority then Exit;
              ctpoLequal: if TXCollisionInterface(Items^[I]).Priority < Priority then Exit;
              ctpoEqual: if TXCollisionInterface(Items^[I]).Priority <> Priority then Exit;
              ctpoGequal: if TXCollisionInterface(Items^[I]).Priority > Priority then Exit;
              ctpoGreater: if TXCollisionInterface(Items^[I]).Priority >= Priority then Exit;
              ctpoNotEqual: if TXCollisionInterface(Items^[I]).Priority = Priority then Exit;
            end;
      end;
    end else
    begin
      if tmoRotate in FTransformFlags then Degrees := FAngle else Degrees := 90;
      HalfWidth := Mask.Width div 2;
      HalfHeight := Mask.Height div 2;
      ExtentX := Round(HalfWidth * Scale);
      ExtentY := Round(HalfHeight * Scale);
      Angle := DegToRad(Degrees);
      SetVector(V, -ExtentX, 0, -ExtentY);
      V := VectorRotateAroundY(V, Angle);
      A := Types.Point(X + Round(V[0]), Y + Round(V[2]));
      SetVector(V, ExtentX, 0, -ExtentY);
      V := VectorRotateAroundY(V, Angle);
      B := Types.Point(X + Round(V[0]), Y + Round(V[2]));
      SetVector(V, ExtentX, 0, ExtentY);
      V := VectorRotateAroundY(V, Angle);
      C := Types.Point(X + Round(V[0]), Y + Round(V[2]));
      SetVector(V, -ExtentX, 0, ExtentY);
      V := VectorRotateAroundY(V, Angle);
      D := Types.Point(X + Round(V[0]), Y + Round(V[2]));
      MinY := A.Y;
      MaxY := A.Y;
      if MinY > B.Y then MinY := B.Y;
      if MinY > C.Y then MinY := C.Y;
      if MinY > D.Y then MinY := D.Y;
      if MaxY < B.Y then MaxY := B.Y;
      if MaxY < C.Y then MaxY := C.Y;
      if MaxY < D.Y then MaxY := D.Y;
      MinX := A.X;
      MaxX := A.X;
      if MinX > B.X then MinX := B.X;
      if MinX > C.X then MinX := C.X;
      if MinX > D.X then MinX := D.X;
      if MaxX < B.X then MaxX := B.X;
      if MaxX < C.X then MaxX := C.X;
      if MaxX < D.X then MaxX := D.X;
      Dec(MinY, Round(Sqrt(Mask.Width)));
      Inc(MaxY, Round(Sqrt(Mask.Height)));
      Dec(MinX, Round(Sqrt(Mask.Width)));
      Inc(MaxX, Round(Sqrt(Mask.Height)));
      if MinY < 0 then MinY := 0;
      if MaxY > TXWorld(World).Height - 1 then MaxY := TXWorld(World).Height - 1;
      if MinX < 0 then MinX := 0;
      if MaxX > TXWorld(World).Width - 1 then MaxX := TXWorld(World).Width - 1;
      for Row := MinY to MaxY do
        for Col := MinX to MaxX do
        begin
          SetVector(V, Row - Y, 0, Col - X);
          V := VectorRotateAroundY(V, -Angle);
          MaskY := Round(V[2] + HalfHeight * Scale);
          if Mask.Mirrored then MaskX := Round(HalfWidth * Scale + V[0])
          else MaskX := Round(-V[0] + HalfWidth * Scale);
          if Mask.GetItem(MaskY, MaskX) then
          begin
            Cell := Grid[Row, Col];
            Items := Cell.List;
            if Cell.Priority <> 1 then
            begin
              case PriorityComparison of
                ctpoLess: if Cell.Priority <= Priority then Exit;
                ctpoLequal: if Cell.Priority < Priority then Exit;
                ctpoEqual: if Cell.Priority <> Priority then Exit;
                ctpoGequal: if Cell.Priority > Priority then Exit;
                ctpoGreater: if Cell.Priority >= Priority then Exit;
                ctpoNotEqual: if Cell.Priority = Priority then Exit;
              end;
              for I := Cell.Count - 1 downto 0 do
                if Items^[I] <> Self then
                  case PriorityComparison of
                    ctpoLess: if TXCollisionInterface(Items^[I]).Priority <= Priority then Exit;
                    ctpoLequal: if TXCollisionInterface(Items^[I]).Priority < Priority then Exit;
                    ctpoEqual: if TXCollisionInterface(Items^[I]).Priority <> Priority then Exit;
                    ctpoGequal: if TXCollisionInterface(Items^[I]).Priority > Priority then Exit;
                    ctpoGreater: if TXCollisionInterface(Items^[I]).Priority >= Priority then Exit;
                    ctpoNotEqual: if TXCollisionInterface(Items^[I]).Priority = Priority then Exit;
                  end;
            end;
          end;
        end;
      Result := True;
    end;
  end;
  Result := True;
end;
{ @end $84A958 }

function TXCollisionInterface.TestMaskRotation(X, Y: Integer;
  FromDirection, ToDirection: TXRotationDirection): Boolean;
var
  First, Last, I, SavedAngle: Integer;
  StepDirection: Byte;
  Clear: Boolean;
begin
  if (FromDirection = rdNoDirection) or (ToDirection = rdNoDirection) then
    Result := True
  else
  begin
    SavedAngle := FAngle;
    Clear := True;
    case FromDirection of
      rdNorth: First := 0;
      rdEast: First := 2;
      rdSouth: First := 4;
      rdWest: First := 6;
      rdNorthEast: First := 1;
      rdSouthEast: First := 3;
      rdSouthWest: First := 5;
      rdNorthWest: First := 7;
    end;
    case ToDirection of
      rdNorth: Last := 0;
      rdEast: Last := 2;
      rdSouth: Last := 4;
      rdWest: Last := 6;
      rdNorthEast: Last := 1;
      rdSouthEast: Last := 3;
      rdSouthWest: Last := 5;
      rdNorthWest: Last := 7;
    end;
    if tmoIntervalRotate in FTransformFlags then
    begin
      Clear := True;
      // Equal directions set the end index and leave the step selector untouched in the original.
      if Last = First then Last := 255
      else
      begin
        if Last > First then Last := Last - 8;
        if First - Last > 4 then StepDirection := 0 else StepDirection := 1;
      end;
      case StepDirection of
        0:
          begin
            if First > Last then First := First - 8;
            for I := First to Last do
            begin
              if I < 0 then FAngle := I + 8 else FAngle := I;
              FAngle := FAngle * 45;
              if not TestMaskWithWorld(X, Y) then Clear := False;
            end;
          end;
        1:
          for I := First downto Last do
          begin
            if I < 0 then FAngle := I + 8 else FAngle := I;
            FAngle := FAngle * 45;
            if not TestMaskWithWorld(X, Y) then Clear := False;
          end;
      end;
    end
    else
    begin
      FAngle := Last * 45;
      Clear := TestMaskWithWorld(X, Y);
    end;
    FAngle := SavedAngle;
    Result := Clear;
  end;
end;

function TXCollisionInterface.TestLine(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState;
const
  HalfCell = 1 / 4;
var
  Cell, Block: TCellPoint;
  Finish, Position: TAffineVector;
  EdgeA, EdgeB, EdgeC, OffsetA, OffsetB, OffsetC, BlockA, BlockB, BlockC: TVector2f;
  Current, Center, Step: TAffineVector;
  Coordinate, LengthSquared, SignX, SignZ: Single;
  GridWidth, GridHeight, BlockWidth: Integer;
  FoundEdge: Boolean;
  function MySign(Value: Single): Single;
  begin
    if Value < 0 then Result := -1 else Result := 1;
  end;
begin
  Result := ctsNone;
  GridWidth := TXWorld(World).Width;
  GridHeight := TXWorld(World).Height;
  Finish := VectorAdd(Start, VectorScale(Direction, Distance));
  Current := Start;
  Previous := Start;
  Hit := Start;
  Step := VectorScale(Direction, 0.05);
  SignX := MySign(Direction[0]);
  SignZ := MySign(Direction[2]);
  OffsetA[0] := -SignX * HalfCell;
  OffsetA[1] := SignZ * HalfCell;
  OffsetB[0] := SignX * HalfCell;
  OffsetB[1] := SignZ * HalfCell;
  OffsetC[0] := SignX * HalfCell;
  OffsetC[1] := -SignZ * HalfCell;
  BlockWidth := TXWorld(World).BlockSize;
  BlockA := OffsetA;
  BlockB := OffsetB;
  BlockC := OffsetC;
  ScaleVector2f(BlockA, BlockWidth);
  ScaleVector2f(BlockB, BlockWidth);
  ScaleVector2f(BlockC, BlockWidth);
  LengthSquared := Distance * Distance;
  BlockWidth := TXWorld(World).BlockSize;
  repeat
    Position := Current;
    Coordinate := 2 * Current[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[0] < 0 then Position[0] := Position[0] - 0.05
      else Position[0] := Position[0] + 0.05;
    Coordinate := 2 * Current[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[2] < 0 then Position[2] := Position[2] - 0.05
      else Position[2] := Position[2] + 0.05;
    Cell := TXWorld(World).PositionToWorld(Position);
    if (Cell.Y >= GridHeight) or (Cell.Y < 0) or (Cell.X >= GridWidth) or (Cell.X < 0) then
    begin
      Result := ctsEndWorld;
      Exit;
    end;
    if not TestMaskWithWorld(Cell.X, Cell.Y) then Result := ctsCollided;
    with TXWorld(World) do
      if not GetCollisionInPathCellChanged(Cell.Y, Cell.X) then
      begin
        Block.X := (Cell.X div BlockWidth) * BlockWidth + BlockWidth div 2;
        Block.Y := (Cell.Y div BlockWidth) * BlockWidth + BlockWidth div 2;
        Center := WorldToPosition(Block);
        Center[0] := Center[0] - HalfCell;
        Center[2] := Center[2] - HalfCell;
        EdgeA[0] := Center[0] + BlockA[0];
        EdgeA[1] := Center[2] + BlockA[1];
        EdgeB[0] := Center[0] + BlockB[0];
        EdgeB[1] := Center[2] + BlockB[1];
        EdgeC[0] := Center[0] + BlockC[0];
        EdgeC[1] := Center[2] + BlockC[1];
      end else
      begin
        Center := WorldToPosition(Cell);
        EdgeA[0] := Center[0] + OffsetA[0];
        EdgeA[1] := Center[2] + OffsetA[1];
        EdgeB[0] := Center[0] + OffsetB[0];
        EdgeB[1] := Center[2] + OffsetB[1];
        EdgeC[0] := Center[0] + OffsetC[0];
        EdgeC[1] := Center[2] + OffsetC[1];
      end;
    Previous := Hit;
    FoundEdge := not LightInfiniteLineIntersection(EdgeA[0], EdgeA[1], EdgeB[0], EdgeB[1], Start[0], Start[2], Finish[0], Finish[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(EdgeB[0], EdgeB[1], EdgeC[0], EdgeC[1], Start[0], Start[2], Finish[0], Finish[2], Position[0], Position[2]) then
    begin
      if FoundEdge or (VectorDistance2XZ(Position, Start) < VectorDistance2XZ(Hit, Start)) then Hit := Position;
    end;
    if Result <> ctsNone then Exit;
    if VectorDistance2XZ(Hit, Start) >= LengthSquared then Exit;
    Current := VectorAdd(Hit, Step);
  until False;
end;

{ @routine $84B10C TXCollisionInterface_TestLineExt }
function TXCollisionInterface.TestLineExt(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState;
var
  Cell, Block: TCellPoint;
  Finish, Position: TAffineVector;
  EdgeA, EdgeB, EdgeC: TVector2f;
  OffsetA, OffsetB, OffsetC: TVector2f;
  BlockA, BlockB, BlockC: TVector2f;
  Current, Center, Step: TAffineVector;
  Coordinate, LengthSquared: Single;
  FoundEdge, Blocked: Boolean;
  SignX, SignZ: Single;
  GridWidth, GridHeight, BlockWidth: Integer;
  // @nested $84B0DC MySign
  function MySign(Value: Single): Single; // @addr $84B0DC
  begin
    if Value < 0 then Result := -1 else Result := 1;
  end;
begin
  Result := ctsNone;
  GridWidth := TXWorld(World).Width;
  GridHeight := TXWorld(World).Height;
  Finish := VectorAdd(Start, VectorScale(Direction, Distance));
  Current := Start;
  Previous := Start;
  Hit := Start;
  Step := VectorScale(Direction, 0.05);
  SignX := MySign(Direction[0]);
  SignZ := MySign(Direction[2]);
  OffsetA[0] := -SignX * HalfCellSize;
  OffsetA[1] := HalfCellSize * SignZ;
  OffsetB[0] := HalfCellSize * SignX;
  OffsetB[1] := HalfCellSize * SignZ;
  OffsetC[0] := HalfCellSize * SignX;
  OffsetC[1] := -SignZ * HalfCellSize;
  BlockWidth := TXWorld(World).BlockSize;
  Blocked := False;
  BlockA := OffsetA;
  BlockB := OffsetB;
  BlockC := OffsetC;
  ScaleVector2f(BlockA, BlockWidth);
  ScaleVector2f(BlockB, BlockWidth);
  ScaleVector2f(BlockC, BlockWidth);
  LengthSquared := Distance * Distance;
  BlockWidth := TXWorld(World).BlockSize;
  repeat
    Position := Current;
    Coordinate := 2 * Current[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[0] < 0 then Position[0] := Position[0] - 0.05
      else Position[0] := Position[0] + 0.05;
    Coordinate := 2 * Current[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[2] < 0 then Position[2] := Position[2] - 0.05
      else Position[2] := Position[2] + 0.05;
    Cell := TXWorld(World).PositionToWorld(Position);
    if (Cell.Y >= GridHeight) or (Cell.Y < 0) or (Cell.X >= GridWidth) or (Cell.X < 0) then
    begin
      Result := ctsEndWorld;
      Exit;
    end;
    if not TestMaskWithWorld(Cell.X, Cell.Y) then
    begin
      Result := ctsCollided;
      Blocked := True;
    end else if Blocked then Exit;
    with TXWorld(World) do
      if not GetCollisionInPathCellChanged(Cell.Y, Cell.X) then
      begin
        Block.X := (Cell.X div BlockWidth) * BlockWidth + BlockWidth div 2;
        Block.Y := (Cell.Y div BlockWidth) * BlockWidth + BlockWidth div 2;
        Center := WorldToPosition(Block);
        Center[0] := Center[0] - HalfCellSize;
        Center[2] := Center[2] - HalfCellSize;
        EdgeA[0] := Center[0] + BlockA[0];
        EdgeA[1] := Center[2] + BlockA[1];
        EdgeB[0] := Center[0] + BlockB[0];
        EdgeB[1] := Center[2] + BlockB[1];
        EdgeC[0] := Center[0] + BlockC[0];
        EdgeC[1] := Center[2] + BlockC[1];
      end else
      begin
        Center := WorldToPosition(Cell);
        EdgeA[0] := Center[0] + OffsetA[0];
        EdgeA[1] := Center[2] + OffsetA[1];
        EdgeB[0] := Center[0] + OffsetB[0];
        EdgeB[1] := Center[2] + OffsetB[1];
        EdgeC[0] := Center[0] + OffsetC[0];
        EdgeC[1] := Center[2] + OffsetC[1];
      end;
    if not Blocked then Previous := Hit;
    FoundEdge := not LightInfiniteLineIntersection(EdgeA[0], EdgeA[1], EdgeB[0], EdgeB[1], Start[0], Start[2], Finish[0], Finish[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(EdgeB[0], EdgeB[1], EdgeC[0], EdgeC[1], Start[0], Start[2], Finish[0], Finish[2], Position[0], Position[2]) then
    begin
      if FoundEdge or (VectorDistance2XZ(Position, Start) < VectorDistance2XZ(Hit, Start)) then Hit := Position;
    end;
    if Result = ctsEndWorld then Exit;
    if VectorDistance2XZ(Hit, Start) >= LengthSquared then Exit;
    Current := VectorAdd(Hit, Step);
  until False;
end;
{ @end $84B10C }

{ @routine $84B714 TXCollisionInterface_TestLineSoft }
function TXCollisionInterface.TestLineSoft(const Start, Direction: TAffineVector; Distance: Single; var Previous, Hit: TAffineVector): TXCollisionTestState;
var
  Cell, Block: TCellPoint;
  Finish, Position: TAffineVector;
  EdgeA, EdgeB, EdgeC: TVector2f;
  OffsetA, OffsetB, OffsetC: TVector2f;
  BlockA, BlockB, BlockC: TVector2f;
  Current, Center, Step: TAffineVector;
  Coordinate, LengthSquared: Single;
  FoundEdge: Boolean;
  SignX, SignZ: Single;
  GridWidth, GridHeight, BlockWidth: Integer;
  // @nested $84B66C MySign
  function MySign(Value: Single): Single; // @addr $84B66C
  begin
    if Value < 0 then Result := -1 else Result := 1;
  end;
  // @nested $84B69C TestWithWorld
  function TestWithWorld(X, Y: Integer): Boolean; // @addr $84B69C
  begin
    Result := TestPriorityWithWorld(X, Y);
    if not Result then
      Result := (TestPriorityWithWorld(X + 1, Y) or TestPriorityWithWorld(X - 1, Y)) and
        (TestPriorityWithWorld(X, Y + 1) or TestPriorityWithWorld(X, Y - 1));
  end;
begin
  Result := ctsNone;
  GridWidth := TXWorld(World).Width;
  GridHeight := TXWorld(World).Height;
  Finish := VectorAdd(Start, VectorScale(Direction, Distance));
  Current := Start;
  Previous := Start;
  Hit := Start;
  Step := VectorScale(Direction, 0.05);
  SignX := MySign(Direction[0]);
  SignZ := MySign(Direction[2]);
  OffsetA[0] := -SignX * HalfCellSize;
  OffsetA[1] := HalfCellSize * SignZ;
  OffsetB[0] := HalfCellSize * SignX;
  OffsetB[1] := HalfCellSize * SignZ;
  OffsetC[0] := HalfCellSize * SignX;
  OffsetC[1] := -SignZ * HalfCellSize;
  BlockWidth := TXWorld(World).BlockSize;
  BlockA := OffsetA;
  BlockB := OffsetB;
  BlockC := OffsetC;
  ScaleVector2f(BlockA, BlockWidth);
  ScaleVector2f(BlockB, BlockWidth);
  ScaleVector2f(BlockC, BlockWidth);
  LengthSquared := Distance * Distance;
  BlockWidth := TXWorld(World).BlockSize;
  repeat
    Position := Current;
    Coordinate := 2 * Current[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[0] < 0 then Position[0] := Position[0] - 0.05
      else Position[0] := Position[0] + 0.05;
    Coordinate := 2 * Current[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[2] < 0 then Position[2] := Position[2] - 0.05
      else Position[2] := Position[2] + 0.05;
    Cell := TXWorld(World).PositionToWorld(Position);
    if (Cell.Y >= GridHeight) or (Cell.Y < 0) or (Cell.X >= GridWidth) or (Cell.X < 0) then
    begin
      Result := ctsEndWorld;
      Exit;
    end;
    if not TestWithWorld(Cell.X, Cell.Y) then Result := ctsCollided;
    with TXWorld(World) do
      if not GetCollisionInPathCellChanged(Cell.Y, Cell.X) then
      begin
        Block.X := (Cell.X div BlockWidth) * BlockWidth + BlockWidth div 2;
        Block.Y := (Cell.Y div BlockWidth) * BlockWidth + BlockWidth div 2;
        Center := WorldToPosition(Block);
        Center[0] := Center[0] - HalfCellSize;
        Center[2] := Center[2] - HalfCellSize;
        EdgeA[0] := Center[0] + BlockA[0];
        EdgeA[1] := Center[2] + BlockA[1];
        EdgeB[0] := Center[0] + BlockB[0];
        EdgeB[1] := Center[2] + BlockB[1];
        EdgeC[0] := Center[0] + BlockC[0];
        EdgeC[1] := Center[2] + BlockC[1];
      end else
      begin
        Center := WorldToPosition(Cell);
        EdgeA[0] := Center[0] + OffsetA[0];
        EdgeA[1] := Center[2] + OffsetA[1];
        EdgeB[0] := Center[0] + OffsetB[0];
        EdgeB[1] := Center[2] + OffsetB[1];
        EdgeC[0] := Center[0] + OffsetC[0];
        EdgeC[1] := Center[2] + OffsetC[1];
      end;
    Previous := Hit;
    FoundEdge := not LightInfiniteLineIntersection(EdgeA[0], EdgeA[1], EdgeB[0], EdgeB[1], Start[0], Start[2], Finish[0], Finish[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(EdgeB[0], EdgeB[1], EdgeC[0], EdgeC[1], Start[0], Start[2], Finish[0], Finish[2], Position[0], Position[2]) then
    begin
      if FoundEdge or (VectorDistance2XZ(Position, Start) < VectorDistance2XZ(Hit, Start)) then Hit := Position;
    end;
    if Result <> ctsNone then Exit;
    if VectorDistance2XZ(Hit, Start) >= LengthSquared then Exit;
    Current := VectorAdd(Hit, Step);
  until False;
end;
{ @end $84B714 }

{ @routine $84BC8C TXCollisionInterface_CheckLine }
function TXCollisionInterface.CheckLine(const Start, Finish: TAffineVector; var Position: TAffineVector): TXCollisionTestState;
var
  Cell, UnusedCell, Block: TCellPoint;
  Distance: Single;
  Direction, Hit, UnusedPoint: TAffineVector;
  EdgeA, EdgeB, EdgeC: TVector2f;
  OffsetA, OffsetB, OffsetC: TVector2f;
  BlockA, BlockB, BlockC: TVector2f;
  Current, Center, Step: TAffineVector;
  Coordinate, LengthSquared: Single;
  FoundEdge: Boolean;
  BlockWidth: Integer;
  SignX, SignZ: Single;
  GridWidth, GridHeight: Integer;
  // @nested $84BC5C MySign
  function MySign(Value: Single): Single; // @addr $84BC5C
  begin
    if Value < 0 then Result := -1 else Result := 1;
  end;
begin

  GridWidth := TXWorld(World).Width;
  GridHeight := TXWorld(World).Height;
  Direction := VectorSubtract(Finish, Start);
  Distance := VectorLength(Direction);
  if Distance < 0.000001 then
  begin
    Position := Start;
    Cell := TXWorld(World).PositionToWorld(Position);
    if (Cell.Y >= GridHeight) or (Cell.Y < 0) or (Cell.X >= GridWidth) or (Cell.X < 0) then Result := ctsEndWorld
    else if not TestMaskWithWorld(Cell.X, Cell.Y) then Result := ctsCollided else Result := ctsNone;
    Exit;
  end;
  ScaleVector(Direction, 1 / Distance);
  Current := Start;
  Hit := Start;
  Step := VectorScale(Direction, 0.05);
  SignX := MySign(Direction[0]);
  SignZ := MySign(Direction[2]);
  OffsetA[0] := -SignX * HalfCellSize;
  OffsetA[1] := HalfCellSize * SignZ;
  OffsetB[0] := HalfCellSize * SignX;
  OffsetB[1] := HalfCellSize * SignZ;
  OffsetC[0] := HalfCellSize * SignX;
  OffsetC[1] := -SignZ * HalfCellSize;
  BlockWidth := TXWorld(World).BlockSize;
  BlockA := OffsetA;
  BlockB := OffsetB;
  BlockC := OffsetC;
  ScaleVector2f(BlockA, BlockWidth);
  ScaleVector2f(BlockB, BlockWidth);
  ScaleVector2f(BlockC, BlockWidth);
  LengthSquared := Distance * Distance;
  repeat
    Position := Current;
    Coordinate := 2 * Current[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[0] < 0 then Position[0] := Position[0] - 0.05
      else Position[0] := Position[0] + 0.05;
    Coordinate := 2 * Current[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[2] < 0 then Position[2] := Position[2] - 0.05
      else Position[2] := Position[2] + 0.05;
    Cell := TXWorld(World).PositionToWorld(Position);
    if (Cell.Y >= GridHeight) or (Cell.Y < 0) or (Cell.X >= GridWidth) or (Cell.X < 0) then
    begin
      Result := ctsEndWorld;
      Position := Hit;
      Exit;
    end;
    if not TestMaskWithWorld(Cell.X, Cell.Y) then
    begin
      Result := ctsCollided;
      Position := Hit;
      Exit;
    end;
    with TXWorld(World) do
      if not GetCollisionInPathCellChanged(Cell.Y, Cell.X) then
      begin
        Block.X := (Cell.X div BlockWidth) * BlockWidth + BlockWidth div 2;
        Block.Y := (Cell.Y div BlockWidth) * BlockWidth + BlockWidth div 2;
        Center := WorldToPosition(Block);
        Center[0] := Center[0] - HalfCellSize;
        Center[2] := Center[2] - HalfCellSize;
        EdgeA[0] := Center[0] + BlockA[0];
        EdgeA[1] := Center[2] + BlockA[1];
        EdgeB[0] := Center[0] + BlockB[0];
        EdgeB[1] := Center[2] + BlockB[1];
        EdgeC[0] := Center[0] + BlockC[0];
        EdgeC[1] := Center[2] + BlockC[1];
      end else
      begin
        Center := WorldToPosition(Cell);
        EdgeA[0] := Center[0] + OffsetA[0];
        EdgeA[1] := Center[2] + OffsetA[1];
        EdgeB[0] := Center[0] + OffsetB[0];
        EdgeB[1] := Center[2] + OffsetB[1];
        EdgeC[0] := Center[0] + OffsetC[0];
        EdgeC[1] := Center[2] + OffsetC[1];
      end;
    FoundEdge := LightInfiniteLineIntersection(EdgeA[0], EdgeA[1], EdgeB[0], EdgeB[1], Start[0], Start[2], Finish[0], Finish[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(EdgeB[0], EdgeB[1], EdgeC[0], EdgeC[1], Start[0], Start[2], Finish[0], Finish[2], Position[0], Position[2]) then
    begin
      if not FoundEdge or (VectorDistance2XZ(Position, Start) < VectorDistance2XZ(Hit, Start)) then Hit := Position;
    end
    else if not FoundEdge then
    begin
      Position := Current;
      Result := ctsNone;
      Exit;
    end;
    if VectorDistance2XZ(Hit, Start) >= LengthSquared then
    begin
      Position := Finish;
      Break;
    end;
    Current := VectorAdd(Hit, Step);
  until False;
  Result := ctsNone;
  Position[1] := 0;
end;
{ @end $84BC8C }

function TXCollisionInterface.TraceLine(const Start, Finish: TAffineVector; IncludeBlockedEnds: Boolean;
  var Previous, Hit: TAffineVector): Boolean;
var
  StartX, EndX, StartZ, EndZ, XPerZ, ZPerX, CrossX, CrossZ: Single;
  Entered, LeftBlocked: Boolean;
  CrossXCell, CrossZCell, PriorX, PriorZ, I, CrossStep, Step, LastZ, FirstZ, LastX, FirstX: Integer;

  function GetShiftedPosition(X, Z, Offset: Single): TAffineVector;
  var
    Direction, Point: TAffineVector;
    Distance: Single;
  begin
    Point := AffineVectorMake(X, 0, Z);
    Direction := VectorSubtract(Point, Start);
    if VectorLength(Direction) > 1e-6 then
    begin
      NormalizeVector(Direction);
      Distance := VectorDistance2D(Start, Point);
      Distance := Distance + Offset;
      Result := VectorAdd(Start, VectorScale(Direction, Distance));
    end;
  end;

  procedure CheckPosition(X, Z: Integer);
  var
    Center: TAffineVector;
    EdgeX, EdgeZ, HitX, HitZ: Single;
  begin
    if not Entered then
    begin
      if not TestPriorityWithWorld(X, Z) then
      begin
        Entered := True;
        Center := TXWorld(World).WorldToPosition(Z, X);
        EdgeX := Sign(StartX - EndX) * 0.25;
        EdgeZ := Sign(StartZ - EndZ) * 0.25;
        if (EdgeZ = 0) or LineIntersectionOutside(Start[0], Start[2], Finish[0], Finish[2],
          Center[0] - 0.25, Center[2] + EdgeZ, Center[0] + 0.25, Center[2] + EdgeZ, HitX, HitZ) then
          LineIntersectionOutside(Start[0], Start[2], Finish[0], Finish[2],
            Center[0] + EdgeX, Center[2] - 0.25, Center[0] + EdgeX, Center[2] + 0.25, HitX, HitZ);
        Previous := GetShiftedPosition(HitX, HitZ, -1e-5);
      end;
    end
    else if IncludeBlockedEnds and not LeftBlocked then
    begin
      if TestPriorityWithWorld(X, Z) then
      begin
        LeftBlocked := True;
        Center := TXWorld(World).WorldToPosition(Z, X);
        EdgeX := Sign(StartX - EndX) * 0.25;
        EdgeZ := Sign(StartZ - EndZ) * 0.25;
        if (EdgeZ = 0) or LineIntersectionOutside(Start[0], Start[2], Finish[0], Finish[2],
          Center[0] - 0.25, Center[2] + EdgeZ, Center[0] + 0.25, Center[2] + EdgeZ, HitX, HitZ) then
          LineIntersectionOutside(Start[0], Start[2], Finish[0], Finish[2],
            Center[0] + EdgeX, Center[2] - 0.25, Center[0] + EdgeX, Center[2] + 0.25, HitX, HitZ);
        Hit := GetShiftedPosition(HitX, HitZ, 1e-5);
      end;
    end;
  end;

begin
  Result := True;
  Previous := Finish;
  Hit := Finish;
  StartX := TXWorld(World).Width / 2 + 2 * Start[0];
  StartZ := TXWorld(World).Height / 2 + 2 * Start[2];
  EndX := TXWorld(World).Width / 2 + 2 * Finish[0];
  EndZ := TXWorld(World).Height / 2 + 2 * Finish[2];
  FirstX := FastFloor(StartX);
  FirstZ := FastFloor(StartZ);
  LastX := FastFloor(EndX);
  LastZ := FastFloor(EndZ);
  if (FirstX = LastX) and (FirstZ = LastZ) then
  begin
    Result := TestPriorityWithWorld(FirstX, FirstZ);
    Exit;
  end;
  if not IncludeBlockedEnds and
     (not TestPriorityWithWorld(FirstX, FirstZ) or not TestPriorityWithWorld(LastX, LastZ)) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
  Entered := False;
  LeftBlocked := False;
  if IncludeBlockedEnds and not TestPriorityWithWorld(FirstX, FirstZ) then
  begin
    Entered := True;
    Previous := Start;
  end;
  if Abs(StartX - EndX) > Abs(StartZ - EndZ) then
  begin
    if EndX > StartX then Step := 1 else Step := -1;
    XPerZ := 1;
    ZPerX := (EndZ - StartZ) / Abs(EndX - StartX);
    PriorZ := FirstZ;
    CrossStep := Sign(ZPerX);
    for I := 0 to Abs(LastX - FirstX) - 1 do
    begin
      if LastX > FirstX then
        CrossZ := (FirstX + 1 - StartX) * ZPerX + StartZ + I * ZPerX
      else
        CrossZ := (StartX - FirstX) * ZPerX + StartZ + I * ZPerX;
      CrossZCell := OSWGeometry.Round(CrossZ);
      if CrossZ < CrossZCell then CrossZCell := CrossZCell - 1;
      if CrossZ - CrossZCell > 1e-6 then
      begin
        if CrossZCell <> PriorZ then
          CheckPosition(FirstX + I * Step, CrossZCell - CrossStep);
        CheckPosition(FirstX + I * Step, CrossZCell);
        if (I = LastX - FirstX - 1) and (CrossZCell <> LastZ) then
          CheckPosition(FirstX + I * Step + 1, CrossZCell);
        PriorZ := CrossZCell;
      end
      else
      begin
        if ZPerX >= 0 then CheckPosition(FirstX + I * Step, CrossZCell - 1);
        if ZPerX <= 0 then CheckPosition(FirstX + I * Step, CrossZCell);
        if ZPerX <= 0 then PriorZ := CrossZCell - 1 else PriorZ := CrossZCell;
      end;
      if (not IncludeBlockedEnds and Entered) or (IncludeBlockedEnds and LeftBlocked) then Break;
    end;
    if IncludeBlockedEnds and not (Entered and LeftBlocked) then CheckPosition(LastX, LastZ);
    Result := not Entered;
  end
  else
  begin
    if EndZ > StartZ then Step := 1 else Step := -1;
    ZPerX := 1;
    XPerZ := (EndX - StartX) / Abs(EndZ - StartZ);
    PriorX := FirstX;
    CrossStep := Sign(XPerZ);
    for I := 0 to Abs(LastZ - FirstZ) - 1 do
    begin
      if LastZ > FirstZ then
        CrossX := (FirstZ + 1 - StartZ) * XPerZ + StartX + I * XPerZ
      else
        CrossX := (StartZ - FirstZ) * XPerZ + StartX + I * XPerZ;
      CrossXCell := OSWGeometry.Round(CrossX);
      if CrossX < CrossXCell then CrossXCell := CrossXCell - 1;
      if CrossX - CrossXCell > 1e-6 then
      begin
        if CrossXCell <> PriorX then
          CheckPosition(CrossXCell - CrossStep, FirstZ + I * Step);
        CheckPosition(CrossXCell, FirstZ + I * Step);
        if (I = LastZ - FirstZ - 1) and (CrossXCell <> LastX) then
          CheckPosition(CrossXCell, FirstZ + I * Step + 1);
        PriorX := CrossXCell;
      end
      else
      begin
        if XPerZ >= 0 then CheckPosition(CrossXCell - 1, FirstZ + I * Step);
        if XPerZ <= 0 then CheckPosition(CrossXCell, FirstZ + I * Step);
        if XPerZ <= 0 then PriorX := CrossXCell - 1 else PriorX := CrossXCell;
      end;
      if (not IncludeBlockedEnds and Entered) or (IncludeBlockedEnds and LeftBlocked) then Break;
    end;
    if IncludeBlockedEnds and not (Entered and LeftBlocked) then CheckPosition(LastX, LastZ);
    Result := not Entered;
  end;
end;

function TXCollisionInterface.TraceLine(const Start, Finish: TAffineVector): Boolean;
var
  Previous, Hit: TAffineVector;
begin
  Result := TraceLine(Start, Finish, False, Previous, Hit);
end;

{ @routine $84C63C TXCollisionInterface_TraceLineQuadTree }
function TXCollisionInterface.TraceLineQuadTree(Level: Integer; Start, Finish: TAffineVector;
  IncludeBlockedEnds: Boolean; var Previous, Hit: TAffineVector): Boolean;
var
  StartX, EndX, StartZ, EndZ: Single;
  FirstX, FirstZ, LastX, LastZ: Integer;
  // Delphi reserves all three locals. FPC omits the unused integer.
  UnusedX, UnusedZ: Single;
  UnusedIndex: Integer;
  XPerZ, ZPerX, CurrentX, CurrentZ, CrossZX, CrossXZ, BoundaryX, BoundaryZ: Single;
  Grid: TXWorld;
  CellX, CellZ, SavedPriority: Integer;
  SavedComparison: TXCollisionTestPriorityOption;
  MovesZ, MovesX, Entered, LeftBlocked, Stepped, OnEdge: Boolean;
  Depth, DepthCount, Size, I, BlockX, BlockZ: Integer;

  // @nested $84C254 GetShiftedPosition
  function GetShiftedPosition(X, Z, Offset: Single): TAffineVector; // @addr $84C254 @ida "void __userpurge $name(TAffineVector *Result@<eax>, float X@<^8>, float Z@<^4>, float Offset@<^0>, void *Frame@<^12>);"
  var
    WorldX, WorldZ, Distance, CellMargin, FractionX, FractionZ, QuarterStep,
      BaseDistance, MaxDistance: Single;
    Direction, Point, Adjusted: TAffineVector;
  begin
    WorldX := (X - Grid.Width / 2) / 2;
    WorldZ := (Z - Grid.Height / 2) / 2;
    Point := AffineVectorMake(WorldX, 0, WorldZ);
    Direction := VectorSubtract(Point, Start);
    Direction[1] := 0;
    if VectorLength(Direction) > 1e-6 then
    begin
      FractionX := X - OSWGeometry.FastFloor(X);
      FractionZ := Z - OSWGeometry.FastFloor(Z);
      CellMargin := 1;
      if FractionX > 0 then
        if Offset * Direction[0] < 0 then CellMargin := FractionX
        else CellMargin := 1 - FractionX;
      if FractionZ > 0 then
        if Offset * Direction[2] < 0 then CellMargin := FractionZ
        else CellMargin := 1 - FractionZ;
      QuarterStep := Sign(Offset) * CellMargin / 4;
      if CellMargin / 2 < Abs(Offset) then Offset := QuarterStep;
      MaxDistance := VectorDistance2D(Start, Finish);
      BaseDistance := VectorDistance2D(Start, Point);
      NormalizeVector(Direction);
      Distance := Offset + BaseDistance;
      Distance := ClampValue(Distance, 0, MaxDistance);
      Adjusted := VectorAdd(Start, VectorScale(Direction, Distance));
      if Offset <> QuarterStep then
      begin
        WorldX := 2 * Adjusted[0];
        WorldZ := 2 * Adjusted[2];
        if ((FractionX = 0) and (Abs(WorldX - OSWGeometry.FastFloor(WorldX)) = 0)) or
           ((FractionZ = 0) and (Abs(WorldZ - OSWGeometry.FastFloor(WorldZ)) = 0)) then
        begin
          Distance := QuarterStep + BaseDistance;
          Distance := ClampValue(Distance, 0, MaxDistance);
          Adjusted := VectorAdd(Start, VectorScale(Direction, Distance));
        end;
      end;
      Result := Adjusted;
    end
    else Result := Start;
  end;

  // @nested $84C514 IsCollision
  function IsCollision(Depth, X, Z: Integer): Boolean; // @addr $84C514
  begin
    if Depth = 0 then Result := not TestPriorityWithWorld(X, Z)
    else
      with TXWorld(World).FPriorityLevels[Level] do
        if (Z >= 0) and (Z <= High(Blocks[Depth - 1])) and
          (X >= 0) and (X <= High(Blocks[Depth - 1, Z])) then
          Result := Blocks[Depth - 1, Z, X] > 0
        else Result := True;
  end;

  // @nested $84C5A4 IsFullCollision
  function IsFullCollision(Depth, X, Z: Integer): Boolean; // @addr $84C5A4
  begin
    if Depth = 0 then Result := not TestPriorityWithWorld(X, Z)
    else
      with TXWorld(World).FPriorityLevels[Level] do
        if (Z >= 0) and (Z <= High(Blocks[Depth - 1])) and
          (X >= 0) and (X <= High(Blocks[Depth - 1, Z])) then
          Result := 1 shl (2 * Depth) = Blocks[Depth - 1, Z, X]
        else Result := True;
  end;

begin
  if (World <> nil) and (Level >= 0) and (High(TXWorld(World).FPriorityLevels) >= Level) then
  begin
    Grid := TXWorld(World);
    SavedPriority := Priority;
    SavedComparison := PriorityComparison;
    Priority := Grid.FPriorityLevels[Level].Priority;
    PriorityComparison := Grid.FPriorityLevels[Level].Comparison;
    Previous := Start;
    Hit := Finish;
    StartX := 2 * Start[0] + Grid.Width / 2;
    StartZ := 2 * Start[2] + Grid.Height / 2;
    EndX := 2 * Finish[0] + Grid.Width / 2;
    EndZ := 2 * Finish[2] + Grid.Height / 2;
    FirstX := OSWGeometry.FastFloor(StartX);
    FirstZ := OSWGeometry.FastFloor(StartZ);
    LastX := OSWGeometry.FastFloor(EndX);
    LastZ := OSWGeometry.FastFloor(EndZ);
    if (Abs(StartX - OSWGeometry.Round(StartX)) < 1e-5) and (EndX < StartX) then FirstX := FirstX - 1;
    if (Abs(EndX - OSWGeometry.Round(EndX)) < 1e-5) and (StartX < EndX) then LastX := LastX - 1;
    if (Abs(StartZ - OSWGeometry.Round(StartZ)) < 1e-5) and (EndZ < StartZ) then FirstZ := FirstZ - 1;
    if (Abs(EndZ - OSWGeometry.Round(EndZ)) < 1e-5) and (StartZ < EndZ) then LastZ := LastZ - 1;
    if (FirstX = LastX) and (FirstZ = LastZ) then
      Result := TestPriorityWithWorld(FirstX, FirstZ)
    else if not IncludeBlockedEnds and
      (not TestPriorityWithWorld(FirstX, FirstZ) or not TestPriorityWithWorld(LastX, LastZ)) then
      Result := False
    else
    begin
      Result := True;
      Entered := False;
      LeftBlocked := False;
      LastX := OSWGeometry.FastFloor(EndX);
      LastZ := OSWGeometry.FastFloor(EndZ);
      DepthCount := High(Grid.FPriorityLevels[Level].Blocks) + 2;
      MovesZ := Abs(EndZ - StartZ) > 1e-6;
      MovesX := Abs(EndX - StartX) > 1e-6;
      if MovesZ then XPerZ := (EndX - StartX) / Abs(EndZ - StartZ);
      if MovesX then ZPerX := (EndZ - StartZ) / Abs(EndX - StartX);
      CurrentX := StartX;
      CurrentZ := StartZ;
      CellX := OSWGeometry.FastFloor(CurrentX);
      CellZ := OSWGeometry.FastFloor(CurrentZ);
      if (CurrentX - CellX = 0) and (EndX < StartX) then CellX := CellX - 1;
      if (CurrentZ - CellZ = 0) and (EndZ < StartZ) then CellZ := CellZ - 1;
      while (not IncludeBlockedEnds and Result) or (IncludeBlockedEnds and (not Entered or not LeftBlocked)) do
      begin
        Depth := -2;
        Size := 0;
        if IncludeBlockedEnds and Entered and not LeftBlocked then
        begin
          for I := 0 to DepthCount - 1 do
            if not IsFullCollision(I, CellX shr I, CellZ shr I) then
            begin
              Depth := I - 1;
              Break;
            end;
          if Depth < 0 then Depth := 0;
          Size := 1 shl Depth;
        end
        else
          for I := 0 to DepthCount - 1 do
            if IsCollision(I, CellX shr I, CellZ shr I) then
            begin
              Depth := I - 1;
              if I > 0 then Size := 1 shl Depth;
              Break;
            end;
        if Depth < 0 then
        begin
          Result := Depth = -2;
          if Result then Break;
          if IncludeBlockedEnds and not Entered then
          begin
            Previous := GetShiftedPosition(CurrentX, CurrentZ, -0.001);
            Entered := True;
          end;
        end
        else
        begin
          BlockX := CellX shr Depth;
          BlockZ := CellZ shr Depth;
          if ((BlockX = LastX shr Depth) or (((BlockX + 1) shl Depth) = EndX)) and
             ((BlockZ = LastZ shr Depth) or (((BlockZ + 1) shl Depth) = EndZ)) then
          begin
            if IncludeBlockedEnds and Entered and not LeftBlocked and
               not IsCollision(Depth, CellX shr Depth, CellZ shr Depth) then
            begin
              Hit := GetShiftedPosition(CurrentX, CurrentZ, 0.001);
              LeftBlocked := True;
            end;
            Break;
          end;
          CellX := BlockX shl Depth;
          CellZ := BlockZ shl Depth;
          Stepped := False;
          if MovesX and not Stepped then
          begin
            if EndX > StartX then
            begin
              BoundaryX := CellX + Size;
              CrossXZ := (BoundaryX - StartX) * ZPerX + StartZ;
            end
            else
            begin
              BoundaryX := CellX;
              CrossXZ := (StartX - BoundaryX) * ZPerX + StartZ;
            end;
            OnEdge := (CellZ <= CrossXZ) and (CellZ + Size >= CrossXZ);
            if not MovesZ and not OnEdge then
            begin
              CrossXZ := OSWGeometry.Round(CrossXZ);
              OnEdge := (CellZ <= CrossXZ) and (CellZ + Size >= CrossXZ);
            end;
            if OnEdge then
            begin
              Stepped := True;
              if IncludeBlockedEnds and Entered and not LeftBlocked and TestPriorityWithWorld(CellX, CellZ) then
              begin
                Hit := GetShiftedPosition(CurrentX, CurrentZ, 0.001);
                LeftBlocked := True;
                Break;
              end;
              CurrentX := BoundaryX;
              CurrentZ := CrossXZ;
              CellZ := OSWGeometry.Round(CurrentZ);
              if CellZ > CurrentZ then CellZ := CellZ - 1;
              if CellZ + 1e-5 > CurrentZ then
              begin
                CurrentZ := CellZ;
                if (EndZ < StartZ) and (CellZ > EndZ) then CellZ := CellZ - 1;
              end
              else if CellZ + 1 - 1e-5 < CurrentZ then
              begin
                CurrentZ := CellZ + 1;
                if (EndZ > StartZ) and (CellZ + 1 < EndZ) then CellZ := CellZ + 1;
              end;
              if EndX > StartX then CellX := CellX + Size else CellX := CellX - 1;
              if (CurrentX = EndX) and (CurrentZ = EndZ) then Break;
            end;
          end;
          if MovesZ and not Stepped then
          begin
            if EndZ > StartZ then
            begin
              BoundaryZ := CellZ + Size;
              CrossZX := (BoundaryZ - StartZ) * XPerZ + StartX;
            end
            else
            begin
              BoundaryZ := CellZ;
              CrossZX := (StartZ - BoundaryZ) * XPerZ + StartX;
            end;
            OnEdge := (CellX <= CrossZX) and (CellX + Size >= CrossZX);
            if not OnEdge then
            begin
              CrossZX := OSWGeometry.Round(CrossZX);
              OnEdge := (CellX <= CrossZX) and (CellX + Size >= CrossZX);
            end;
            if OnEdge then
            begin
              Stepped := True;
              if IncludeBlockedEnds and Entered and not LeftBlocked and TestPriorityWithWorld(CellX, CellZ) then
              begin
                Hit := GetShiftedPosition(CurrentX, CurrentZ, 0.001);
                LeftBlocked := True;
                Break;
              end;
              CurrentX := CrossZX;
              CurrentZ := BoundaryZ;
              CellX := OSWGeometry.Round(CurrentX);
              if CellX > CurrentX then CellX := CellX - 1;
              if CellX + 1e-5 > CurrentX then
              begin
                CurrentX := CellX;
                if (EndX < StartX) and (CellX > EndX) then CellX := CellX - 1;
              end
              else if CellX + 1 - 1e-5 < CurrentX then
              begin
                CurrentX := CellX + 1;
                if (EndX > StartX) and (CellX + 1 < EndX) then CellX := CellX + 1;
              end;
              if EndZ > StartZ then CellZ := CellZ + Size else CellZ := CellZ - 1;
              if (CurrentX = EndX) and (CurrentZ = EndZ) then Break;
            end;
          end;
        end;
      end;
    end;
    Priority := SavedPriority;
    PriorityComparison := SavedComparison;
  end
  else Result := False;
end;
{ @end $84C63C }

{ @routine $84D05C TXCollisionInterface_SegmentAllowedAtLevel }
function TXCollisionInterface.TraceLineQuadTree(Level: Integer; const Start, Finish: TAffineVector): Boolean; // @identity SegmentAllowedAtLevel
var
  Previous, Hit: TAffineVector;
begin
  Result := TraceLineQuadTree(Level, Start, Finish, False, Previous, Hit);
end;
{ @end $84D05C }

{$IFDEF FPC}
function TestPriorityWithWorldThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  X, Y, aPriority: Integer; aComparison: TXCollisionTestPriorityOption): Boolean;
var
  Grid: TXWorld;
  Cell: TXCell;
  Items: PPointerObjectList;
  I: Integer;
begin
  Result := False;
  Grid := TXWorld(WorldObj);
  if (Grid = nil) or (X < 0) or (X >= Grid.Width) or (Y < 0) or (Y >= Grid.Height) then Exit;
  Cell := Grid.Cells[Y, X];
  if Cell.Priority <> 1 then
  begin
    case aComparison of
      ctpoLess: if Cell.Priority <= aPriority then Exit;
      ctpoLequal: if Cell.Priority < aPriority then Exit;
      ctpoEqual: if Cell.Priority <> aPriority then Exit;
      ctpoGequal: if Cell.Priority > aPriority then Exit;
      ctpoGreater: if Cell.Priority >= aPriority then Exit;
      ctpoNotEqual: if Cell.Priority = aPriority then Exit;
    end;
    Items := Cell.List;
    for I := Cell.Count - 1 downto 0 do
      if Items^[I] <> ExcludeSelf then
        case aComparison of
          ctpoLess: if TXCollisionInterface(Items^[I]).Priority <= aPriority then Exit;
          ctpoLequal: if TXCollisionInterface(Items^[I]).Priority < aPriority then Exit;
          ctpoEqual: if TXCollisionInterface(Items^[I]).Priority <> aPriority then Exit;
          ctpoGequal: if TXCollisionInterface(Items^[I]).Priority > aPriority then Exit;
          ctpoGreater: if TXCollisionInterface(Items^[I]).Priority >= aPriority then Exit;
          ctpoNotEqual: if TXCollisionInterface(Items^[I]).Priority = aPriority then Exit;
        end;
  end;
  Result := True;
end;

function TestPositionWithWorldThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  const Position: TAffineVector; aPriority: Integer; aComparison: TXCollisionTestPriorityOption): Boolean;
var
  Cell: TCellPoint;
begin
  if WorldObj = nil then Exit(False);
  Cell := TXWorld(WorldObj).PositionToWorld(Position);
  Result := TestPriorityWithWorldThreadSafe(WorldObj, ExcludeSelf, Cell.X, Cell.Y, aPriority, aComparison);
end;

procedure RememberProbe(Trace: PMoveTrace; X, Y, Depth: Integer; Blocked: Boolean); inline;
var
  Code: Cardinal;
begin
  if (Trace = nil) or (Trace^.Count < 0) then Exit;
  if (Cardinal(X) >= 8192) or (Cardinal(Y) >= 8192) or (Cardinal(Depth) >= 32) or
     (Trace^.Count >= Length(Trace^.Probes)) then
  begin
    Trace^.Count := -1;
    Exit;
  end;
  Code := Cardinal(X) or (Cardinal(Y) shl 13) or (Cardinal(Depth) shl 26) or
    (Cardinal(Ord(Blocked)) shl 31);
  if (Trace^.Count > 0) and (Trace^.Probes[Trace^.Count - 1] = Code) then Exit;
  Trace^.Probes[Trace^.Count] := Code;
  Inc(Trace^.Count);
end;

function MoveTraceStillClear(WorldObj: TObject; Level: Integer; const Trace: TMoveTrace): Boolean;
var
  Grid: TXWorld;
  I, X, Y, D: Integer;
  Code: Cardinal;
  Blocked: Boolean;
begin
  Result := False;
  Grid := TXWorld(WorldObj);
  if (Grid = nil) or (Cardinal(Level) >= Cardinal(Length(Grid.FPriorityLevels))) or
     (Trace.Count <= 0) or (Trace.Count > Length(Trace.Probes)) then Exit;
  with Grid.FPriorityLevels[Level] do
    for I := 0 to Trace.Count - 1 do
    begin
      Code := Trace.Probes[I];
      X := Code and 8191;
      Y := (Code shr 13) and 8191;
      D := (Code shr 26) and 31;
      if D = 0 then
        Blocked := not TestPriorityWithWorldThreadSafe(Grid, Grid.FPriorityProbe, X, Y, Priority, Comparison)
      else
      begin
        if (D > Length(Blocks)) or (Y >= Length(Blocks[D - 1])) or
           (X >= Length(Blocks[D - 1, Y])) then Exit;
        Blocked := Blocks[D - 1, Y, X] > 0;
      end;
      if Blocked <> ((Code shr 31) <> 0) then Exit;
    end;
  Result := True;
end;

function TraceLineQuadTreeThreadSafe(WorldObj: TObject; ExcludeSelf: Pointer;
  Level: Integer; const Start, Finish: TAffineVector; Trace: PMoveTrace = nil): Boolean;
var
  StartX, EndX, StartZ, EndZ: Single;
  FirstX, FirstZ, LastX, LastZ: Integer;
  XPerZ, ZPerX, CurrentX, CurrentZ, CrossZX, CrossXZ, BoundaryX, BoundaryZ: Single;
  Grid: TXWorld;
  CellX, CellZ, aPriority: Integer;
  aComparison: TXCollisionTestPriorityOption;
  MovesZ, MovesX, Stepped, OnEdge: Boolean;
  Depth, DepthCount, Size, I, BlockX, BlockZ: Integer;

  function IsCollisionRO(D, X, Z: Integer): Boolean; inline;
  begin
    if D = 0 then Result := not TestPriorityWithWorldThreadSafe(Grid, ExcludeSelf, X, Z, aPriority, aComparison)
    else
      with Grid.FPriorityLevels[Level] do
        if (Z >= 0) and (Z <= High(Blocks[D - 1])) and
           (X >= 0) and (X <= High(Blocks[D - 1, Z])) then
          Result := Blocks[D - 1, Z, X] > 0
        else Result := True;
    RememberProbe(Trace, X, Z, D, Result);
  end;

begin
  Grid := TXWorld(WorldObj);
  if (Grid = nil) or (Level < 0) or (High(Grid.FPriorityLevels) < Level) then
  begin
    Result := False;
    Exit;
  end;
  aPriority := Grid.FPriorityLevels[Level].Priority;
  aComparison := Grid.FPriorityLevels[Level].Comparison;
  StartX := 2 * Start[0] + Grid.Width / 2;
  StartZ := 2 * Start[2] + Grid.Height / 2;
  EndX := 2 * Finish[0] + Grid.Width / 2;
  EndZ := 2 * Finish[2] + Grid.Height / 2;
  FirstX := OSWGeometry.FastFloor(StartX);
  FirstZ := OSWGeometry.FastFloor(StartZ);
  LastX := OSWGeometry.FastFloor(EndX);
  LastZ := OSWGeometry.FastFloor(EndZ);
  if (Abs(StartX - OSWGeometry.Round(StartX)) < 1e-5) and (EndX < StartX) then FirstX := FirstX - 1;
  if (Abs(EndX - OSWGeometry.Round(EndX)) < 1e-5) and (StartX < EndX) then LastX := LastX - 1;
  if (Abs(StartZ - OSWGeometry.Round(StartZ)) < 1e-5) and (EndZ < StartZ) then FirstZ := FirstZ - 1;
  if (Abs(EndZ - OSWGeometry.Round(EndZ)) < 1e-5) and (StartZ < EndZ) then LastZ := LastZ - 1;
  RememberProbe(Trace, FirstX, FirstZ, 0, False);
  RememberProbe(Trace, LastX, LastZ, 0, False);
  if (FirstX = LastX) and (FirstZ = LastZ) then
  begin
    Result := TestPriorityWithWorldThreadSafe(Grid, ExcludeSelf, FirstX, FirstZ, aPriority, aComparison);
    Exit;
  end;
  if (not TestPriorityWithWorldThreadSafe(Grid, ExcludeSelf, FirstX, FirstZ, aPriority, aComparison)) or
     (not TestPriorityWithWorldThreadSafe(Grid, ExcludeSelf, LastX, LastZ, aPriority, aComparison)) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
  LastX := OSWGeometry.FastFloor(EndX);
  LastZ := OSWGeometry.FastFloor(EndZ);
  DepthCount := High(Grid.FPriorityLevels[Level].Blocks) + 2;
  MovesZ := Abs(EndZ - StartZ) > 1e-6;
  MovesX := Abs(EndX - StartX) > 1e-6;
  XPerZ := 0;
  ZPerX := 0;
  if MovesZ then XPerZ := (EndX - StartX) / Abs(EndZ - StartZ);
  if MovesX then ZPerX := (EndZ - StartZ) / Abs(EndX - StartX);
  CurrentX := StartX;
  CurrentZ := StartZ;
  CellX := OSWGeometry.FastFloor(CurrentX);
  CellZ := OSWGeometry.FastFloor(CurrentZ);
  if (CurrentX - CellX = 0) and (EndX < StartX) then CellX := CellX - 1;
  if (CurrentZ - CellZ = 0) and (EndZ < StartZ) then CellZ := CellZ - 1;
  while Result do
  begin
    Depth := -2;
    Size := 0;
    for I := 0 to DepthCount - 1 do
      if IsCollisionRO(I, CellX shr I, CellZ shr I) then
      begin
        Depth := I - 1;
        if I > 0 then Size := 1 shl Depth;
        Break;
      end;
    if Depth < 0 then
    begin
      Result := Depth = -2;
      if Result then Break;
    end
    else
    begin
      BlockX := CellX shr Depth;
      BlockZ := CellZ shr Depth;
      if ((BlockX = LastX shr Depth) or (((BlockX + 1) shl Depth) = EndX)) and
         ((BlockZ = LastZ shr Depth) or (((BlockZ + 1) shl Depth) = EndZ)) then
        Break;
      CellX := BlockX shl Depth;
      CellZ := BlockZ shl Depth;
      Stepped := False;
      if MovesX and not Stepped then
      begin
        if EndX > StartX then
        begin
          BoundaryX := CellX + Size;
          CrossXZ := (BoundaryX - StartX) * ZPerX + StartZ;
        end
        else
        begin
          BoundaryX := CellX;
          CrossXZ := (StartX - BoundaryX) * ZPerX + StartZ;
        end;
        OnEdge := (CellZ <= CrossXZ) and (CellZ + Size >= CrossXZ);
        if not MovesZ and not OnEdge then
        begin
          CrossXZ := OSWGeometry.Round(CrossXZ);
          OnEdge := (CellZ <= CrossXZ) and (CellZ + Size >= CrossXZ);
        end;
        if OnEdge then
        begin
          Stepped := True;
          CurrentX := BoundaryX;
          CurrentZ := CrossXZ;
          CellZ := OSWGeometry.Round(CurrentZ);
          if CellZ > CurrentZ then CellZ := CellZ - 1;
          if CellZ + 1e-5 > CurrentZ then
          begin
            CurrentZ := CellZ;
            if (EndZ < StartZ) and (CellZ > EndZ) then CellZ := CellZ - 1;
          end
          else if CellZ + 1 - 1e-5 < CurrentZ then
          begin
            CurrentZ := CellZ + 1;
            if (EndZ > StartZ) and (CellZ + 1 < EndZ) then CellZ := CellZ + 1;
          end;
          if EndX > StartX then CellX := CellX + Size else CellX := CellX - 1;
          if (CurrentX = EndX) and (CurrentZ = EndZ) then Break;
        end;
      end;
      if MovesZ and not Stepped then
      begin
        if EndZ > StartZ then
        begin
          BoundaryZ := CellZ + Size;
          CrossZX := (BoundaryZ - StartZ) * XPerZ + StartX;
        end
        else
        begin
          BoundaryZ := CellZ;
          CrossZX := (StartZ - BoundaryZ) * XPerZ + StartX;
        end;
        OnEdge := (CellX <= CrossZX) and (CellX + Size >= CrossZX);
        if not OnEdge then
        begin
          CrossZX := OSWGeometry.Round(CrossZX);
          OnEdge := (CellX <= CrossZX) and (CellX + Size >= CrossZX);
        end;
        if OnEdge then
        begin
          Stepped := True;
          CurrentX := CrossZX;
          CurrentZ := BoundaryZ;
          CellX := OSWGeometry.Round(CurrentX);
          if CellX > CurrentX then CellX := CellX - 1;
          if CellX + 1e-5 > CurrentX then
          begin
            CurrentX := CellX;
            if (EndX < StartX) and (CellX > EndX) then CellX := CellX - 1;
          end
          else if CellX + 1 - 1e-5 < CurrentX then
          begin
            CurrentX := CellX + 1;
            if (EndX > StartX) and (CellX + 1 < EndX) then CellX := CellX + 1;
          end;
          if EndZ > StartZ then CellZ := CellZ + Size else CellZ := CellZ - 1;
          if (CurrentX = EndX) and (CurrentZ = EndZ) then Break;
        end;
      end;
    end;
  end;
end;
{$ENDIF}

{ @routine $84D080 TXCollisionInterface_DeleteMaskFromWorld }
procedure TXCollisionInterface.DeleteMaskFromWorld;
var
  X, Y: Integer;
  Row, Col, MaskY, MaskX: Integer;
  Scale: Single;
  Degrees: Integer;
  V: TAffineVector;
  A, B, C, D: TPoint;
  MinY, MaxY, MinX, MaxX: Integer;
  HalfWidth, HalfHeight: Integer;
  ExtentX, ExtentY: Single;
  Angle: Single;
  Index: Integer;
  Cell: TXCell;
  Grid: TXWorldCells;
begin
  if FRegistered then
  begin
    {$IFDEF FPC}
    if World <> nil then Inc(TXWorld(World).FWorldMutationGen);
    if (Mask.Width = 1) and (Mask.Height = 1) and (BackgroundPriority <= 0) then
    begin
      X := FPreviousX;
      Y := FPreviousY;
      if (Cardinal(X) < Cardinal(TXWorld(World).Width)) and
         (Cardinal(Y) < Cardinal(TXWorld(World).Height)) and
         Mask.GetItem(0, 0) then
      begin
        Cell := TXWorld(World).Cells[Y, X];
        Index := Cell.IndexOf(Self);
        if Index >= 0 then
        begin
          Cell.Delete(Index);
          if TXWorld(World).FTrackPriorityChanges then
            TXWorld(World).RecalcCellQuadTreesByColInterface(Y, X, Self, False);
        end;
        MinY := Y - 1; if MinY < 0 then MinY := 0;
        MaxY := Y + 1; if MaxY > TXWorld(World).Height - 1 then MaxY := TXWorld(World).Height - 1;
        MinX := X - 1; if MinX < 0 then MinX := 0;
        MaxX := X + 1; if MaxX > TXWorld(World).Width - 1 then MaxX := TXWorld(World).Width - 1;
        TXWorld(World).UpdateRectPathCellChanged(MinY, MaxY, MinX, MaxX);
      end;
      FRegistered := False;
      Exit;
    end;
    {$ENDIF}
    Grid := TXWorld(World).Cells;
    if tmoScale in FPreviousFlags then Scale := FPreviousScale else Scale := 1;
    if tmoRotate in FPreviousFlags then Degrees := FPreviousAngle else Degrees := 90;
    X := FPreviousX;
    Y := FPreviousY;
    HalfWidth := Mask.Width div 2;
    HalfHeight := Mask.Height div 2;
    ExtentX := Round(HalfWidth * Scale);
    ExtentY := Round(HalfHeight * Scale);
    Angle := DegToRad(Degrees - 90);
    SetVector(V, -ExtentX, 0, -ExtentY);
    V := VectorRotateAroundY(V, Angle);
    A := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, ExtentX, 0, -ExtentY);
    V := VectorRotateAroundY(V, Angle);
    B := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, ExtentX, 0, ExtentY);
    V := VectorRotateAroundY(V, Angle);
    C := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, -ExtentX, 0, ExtentY);
    V := VectorRotateAroundY(V, Angle);
    D := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    MinY := A.Y;
    MaxY := A.Y;
    if MinY > B.Y then MinY := B.Y;
    if MinY > C.Y then MinY := C.Y;
    if MinY > D.Y then MinY := D.Y;
    if MaxY < B.Y then MaxY := B.Y;
    if MaxY < C.Y then MaxY := C.Y;
    if MaxY < D.Y then MaxY := D.Y;
    MinX := A.X;
    MaxX := A.X;
    if MinX > B.X then MinX := B.X;
    if MinX > C.X then MinX := C.X;
    if MinX > D.X then MinX := D.X;
    if MaxX < B.X then MaxX := B.X;
    if MaxX < C.X then MaxX := C.X;
    if MaxX < D.X then MaxX := D.X;
    Dec(MinY, Round(Sqrt(Mask.Width)));
    Inc(MaxY, Round(Sqrt(Mask.Height)));
    Dec(MinX, Round(Sqrt(Mask.Width)));
    Inc(MaxX, Round(Sqrt(Mask.Height)));
    if MinY < 0 then MinY := 0;
    if MaxY > TXWorld(World).Height - 1 then MaxY := TXWorld(World).Height - 1;
    if MinX < 0 then MinX := 0;
    if MaxX > TXWorld(World).Width - 1 then MaxX := TXWorld(World).Width - 1;
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        SetVector(V, Row - Y, 0, Col - X);
        V := VectorRotateAroundY(V, -Angle);
        MaskY := Round(V[0] + HalfHeight * Scale);
        if Mask.Mirrored then MaskX := Round(-V[2] + HalfWidth * Scale)
        else MaskX := Round(HalfWidth * Scale + V[2]);
        if Mask.GetItem(MaskY, MaskX) or (BackgroundPriority > 0) then
        begin
          Cell := Grid[Row, Col];
          Index := Cell.IndexOf(Self);
          if Index >= 0 then
          begin
            Cell.Delete(Index);
            if TXWorld(World).FTrackPriorityChanges then TXWorld(World).RecalcCellQuadTreesByColInterface(Row, Col, Self, False);
          end;
        end;
        if IsInRange(MaskY, 0, Mask.Height) and IsInRange(MaskX, 0, Mask.Width) then
          if (BackgroundPriority > 0) and (Grid[Row, Col].Priority = BackgroundPriority) then
          begin
            if TXWorld(World).FTrackPriorityChanges then TXWorld(World).RecalcCellQuadTreesByTag(Row, Col, 0);
            Grid[Row, Col].Priority := 0;
          end;
      end;
    TXWorld(World).UpdateRectPathCellChanged(MinY, MaxY, MinX, MaxX);
    FRegistered := False;
  end;
end;
{ @end $84D080 }

{ @routine $84D648 TXCollisionInterface_WriteMaskToWorld }
procedure TXCollisionInterface.WriteMaskToWorld(X, Y: Integer);
var
  Row, Col, MaskY, MaskX: Integer;
  Scale: Single;
  Degrees: Integer;
  V: TAffineVector;
  A, B, C, D: TPoint;
  MinY, MaxY, MinX, MaxX: Integer;
  HalfWidth, HalfHeight: Integer;
  ExtentX, ExtentY: Single;
  Angle: Single;
  Grid: TXWorldCells;
  Dirty: PXPathCellChangedArray;
begin
  if coWrite in FFlags then
  begin
    {$IFDEF FPC}
    if World <> nil then Inc(TXWorld(World).FWorldMutationGen);
    if (Mask.Width = 1) and (Mask.Height = 1) and (BackgroundPriority <= 0) then
    begin
      if (Cardinal(X) < Cardinal(TXWorld(World).Width)) and
         (Cardinal(Y) < Cardinal(TXWorld(World).Height)) and
         Mask.GetItem(0, 0) then
      begin
        if TXWorld(World).FTrackPriorityChanges then
          TXWorld(World).RecalcCellQuadTreesByColInterface(Y, X, Self, True);
        TXWorld(World).Cells[Y, X].Add(Self);
        if TXWorld(World).Cells[Y, X].Priority <> 1 then
        begin
          Dirty := TXWorld(World).GetPathCellChangedAsAddress;
          Dirty^[Y div TXWorld(World).BlockSize, X div TXWorld(World).BlockSize].HasDetail := True;
        end;
      end;
      FRegistered := True;
      Exit;
    end;
    {$ENDIF}
    Grid := TXWorld(World).Cells;
    if tmoScale in FTransformFlags then Scale := FScale else Scale := 1;
    if tmoRotate in FTransformFlags then Degrees := FAngle else Degrees := 90;
    HalfWidth := Mask.Width div 2;
    HalfHeight := Mask.Height div 2;
    ExtentX := Round(HalfWidth * Scale);
    ExtentY := Round(HalfHeight * Scale);
    Angle := DegToRad(Degrees - 90);
    SetVector(V, -ExtentX, 0, -ExtentY);
    V := VectorRotateAroundY(V, Angle);
    A := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, ExtentX, 0, -ExtentY);
    V := VectorRotateAroundY(V, Angle);
    B := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, ExtentX, 0, ExtentY);
    V := VectorRotateAroundY(V, Angle);
    C := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    SetVector(V, -ExtentX, 0, ExtentY);
    V := VectorRotateAroundY(V, Angle);
    D := Types.Point(X + Round(V[0]), Y + Round(V[2]));
    MinY := A.Y;
    MaxY := A.Y;
    if MinY > B.Y then MinY := B.Y;
    if MinY > C.Y then MinY := C.Y;
    if MinY > D.Y then MinY := D.Y;
    if MaxY < B.Y then MaxY := B.Y;
    if MaxY < C.Y then MaxY := C.Y;
    if MaxY < D.Y then MaxY := D.Y;
    MinX := A.X;
    MaxX := A.X;
    if MinX > B.X then MinX := B.X;
    if MinX > C.X then MinX := C.X;
    if MinX > D.X then MinX := D.X;
    if MaxX < B.X then MaxX := B.X;
    if MaxX < C.X then MaxX := C.X;
    if MaxX < D.X then MaxX := D.X;
    Dec(MinY, Round(Sqrt(Mask.Width)));
    Inc(MaxY, Round(Sqrt(Mask.Height)));
    Dec(MinX, Round(Sqrt(Mask.Width)));
    Inc(MaxX, Round(Sqrt(Mask.Height)));
    if MinY < 0 then MinY := 0;
    if MaxY > TXWorld(World).Height - 1 then MaxY := TXWorld(World).Height - 1;
    if MinX < 0 then MinX := 0;
    if MaxX > TXWorld(World).Width - 1 then MaxX := TXWorld(World).Width - 1;
    Dirty := TXWorld(World).GetPathCellChangedAsAddress;
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        SetVector(V, Row - Y, 0, Col - X);
        V := VectorRotateAroundY(V, -Angle);
        MaskY := Round(V[0] + HalfHeight * Scale);
        if Mask.Mirrored then MaskX := Round(-V[2] + HalfWidth * Scale)
        else MaskX := Round(HalfWidth * Scale + V[2]);
        if Mask.GetItem(MaskY, MaskX) then
        begin
          if TXWorld(World).FTrackPriorityChanges then TXWorld(World).RecalcCellQuadTreesByColInterface(Row, Col, Self, True);
          Grid[Row, Col].Add(Self);
          if Grid[Row, Col].Priority <> 1 then
            Dirty^[Row div TXWorld(World).BlockSize, Col div TXWorld(World).BlockSize].HasDetail := True;
        end
        else if IsInRange(MaskY, 0, Mask.Height) and IsInRange(MaskX, 0, Mask.Width) then
          if (BackgroundPriority > 0) and (Grid[Row, Col].Priority = 0) then
          begin
            if TXWorld(World).FTrackPriorityChanges then TXWorld(World).RecalcCellQuadTreesByTag(Row, Col, BackgroundPriority);
            Grid[Row, Col].Priority := BackgroundPriority;
            Dirty^[Row div TXWorld(World).BlockSize, Col div TXWorld(World).BlockSize].HasDetail := True;
          end;
      end;
    FRegistered := True;
  end;
end;
{ @end $84D648 }

{ @routine $84DBF4 TXCollisionInterface_SetWorld }
procedure TXCollisionInterface.SetWorld(Value: TObject);
begin
  FWorld := Value;
  if Path <> nil then Path.World := World;
end;
{ @end $84DBF4 }

{ @routine $84DC04 TXCollisionInterface_SetMask }
procedure TXCollisionInterface.SetMask(Value: TXCollisionMask);
begin
  FMask := Value;
  if Mask <> nil then Mask.SetOnChange(OnMaskChanged);
end;
{ @end $84DC04 }

procedure TXCollisionInterface.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $84DC1C TXCollisionInterface_LoadFromBinStream }
procedure TXCollisionInterface.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FAngle, SizeOf(FAngle));
    Stream.Read(FScale, SizeOf(FScale));
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FTransformFlags := FTransformFlags + [tmoScale]
    else
      FTransformFlags := FTransformFlags - [tmoScale];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FTransformFlags := FTransformFlags + [tmoRotate]
    else
      FTransformFlags := FTransformFlags - [tmoRotate];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FTransformFlags := FTransformFlags + [tmoIntervalRotate]
    else
      FTransformFlags := FTransformFlags - [tmoIntervalRotate];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FMaskFlags := FMaskFlags + [cloTerrain]
    else
      FMaskFlags := FMaskFlags - [cloTerrain];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FMaskFlags := FMaskFlags + [cloWater]
    else
      FMaskFlags := FMaskFlags - [cloWater];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FMaskFlags := FMaskFlags + [cloSky]
    else
      FMaskFlags := FMaskFlags - [cloSky];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FFlags := FFlags + [coTest]
    else
      FFlags := FFlags - [coTest];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
      FFlags := FFlags + [coWrite]
    else
      FFlags := FFlags - [coWrite];
    Stream.Read(FMode, SizeOf(FMode));
    Stream.Read(PriorityComparison, SizeOf(PriorityComparison));
    Stream.Read(FBackgroundComparison, SizeOf(FBackgroundComparison));
  end;
end;
{ @end $84DC1C }

procedure TXCollisionInterface.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $84DE08 TXCollisionInterface_SaveToBinStream }
procedure TXCollisionInterface.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(FAngle, SizeOf(FAngle));
    Stream.Write(FScale, SizeOf(FScale));
    Stream.Write(Priority, SizeOf(Priority));
    Flag := tmoScale in FTransformFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := tmoRotate in FTransformFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := tmoIntervalRotate in FTransformFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := cloTerrain in FMaskFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := cloWater in FMaskFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := cloSky in FMaskFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := coTest in FFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := coWrite in FFlags;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FMode, SizeOf(FMode));
    Stream.Write(PriorityComparison, SizeOf(PriorityComparison));
    Stream.Write(FBackgroundComparison, SizeOf(FBackgroundComparison));
  end;
end;
{ @end $84DE08 }

{ @routine $84DF38 TXCollisionInterface_IsEnabled }
function TXCollisionInterface.IsEnabled: Boolean;
begin
  Result := (Mask <> nil) and (Mask.FCells <> nil) and (FFlags <> []);
end;
{ @end $84DF38 }

{ @routine $84DF64 TPathDataThread_SafeClean }
procedure TPathDataThread.SafeClean;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Clean;
  {$ELSE}
  FQueue.Clean;
  if FActive <> nil then TXWorld(FActive.FCollision.World).FPathPending := False;
  {$ENDIF}
end;
{ @end $84DF64 }

procedure TPathDataThread.SafeFirstDelete;
var
  Item: TPathData;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Windows.EnterCriticalSection(FQueueLock);
  try
    if FQueue.Count > 0 then
    begin
      Item := TPathData(FQueue.List^[0]);
      FQueue.Delete(0);
      Item.Free;
    end;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  {$ELSE}
  if FQueue.Count > 0 then
  begin
    Item := TPathData(FQueue.List^[0]);
    FQueue.Delete(0);
    Item.Free;
  end;
  {$ENDIF}
end;

{ @routine $84DF84 TPathDataThread_SafeRemove }
procedure TPathDataThread.SafeRemove;
var
  Collision: TXCollisionInterface;
  I: Integer;
  Item: TPathData;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Remove(FCancelCollision);
  {$ELSE}
  Collision := FCancelCollision;
  if not Terminated and not Suspended then Suspend;
  for I := FQueue.Count - 1 downto 0 do
  begin
    Item := TPathData(FQueue.List^[I]);
    if Collision = Item.FCollision then
    begin
      FQueue.Delete(I);
      Item.Free;
    end;
  end;
  if not Terminated and Suspended then Resume;
  {$ENDIF}
end;
{ @end $84DF84 }

procedure TPathDataThread.SafeDelete;
var
  Index: Integer;
  Item: TPathData;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Delete(FRequestIndexToDelete);
  {$ELSE}
  Index := FRequestIndexToDelete;
  if Index < FQueue.Count then
  begin
    if not Terminated and not Suspended then Suspend;
    Item := TPathData(FQueue.List^[Index]);
    FQueue.Delete(Index);
    Item.Free;
    if not Terminated and Suspended then Resume;
  end;
  {$ENDIF}
end;

procedure TPathDataThread.SafeAdd;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Windows.EnterCriticalSection(FQueueLock);
  try
    FAddedRequestIndex := FQueue.Add(FRequestToAdd);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if FWakeEvent <> 0 then
    Windows.SetEvent(FWakeEvent);
  {$ELSE}
  FAddedRequestIndex := FQueue.Add(FRequestToAdd);
  {$ENDIF}
end;

procedure TPathDataThread.SafeSwapFirstWithLast;
var
  Item: TObject;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Windows.EnterCriticalSection(FQueueLock);
  try
    if (FAddedRequestIndex > 0) and (FAddedRequestIndex < FQueue.Count) then
    begin
      Item := FQueue.List^[FAddedRequestIndex];
      FQueue.List^[FAddedRequestIndex] := FQueue.List^[0];
      FQueue.List^[0] := Item;
    end;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  {$ELSE}
  Item := FQueue.List^[FAddedRequestIndex];
  FQueue.List^[FAddedRequestIndex] := FQueue.List^[0];
  FQueue.List^[0] := Item;
  {$ENDIF}
end;

procedure TPathDataThread.SafeBeginPath;
begin
  FActive := TPathData(FQueue.List^[0]);
  FQueue.Delete(0);
  TXWorld(FActive.FCollision.World).FPathPending := True;
end;

procedure TPathDataThread.SafeEndPath;
begin
  TXWorld(FActive.FCollision.World).FPathPending := False;
  if not FClosing and (FActive.FOnThreadState <> '') then
    TXGameObject(FActive.FCollision.FOwner).DirectExecuteState(FActive.FOnThreadState);
  FActive.Free;
  FActive := nil;
end;

{$IFDEF FAST_UNIT_RESPONSE_WIN64}
function TPathDataThread.IndexOfLocked(Collision: TXCollisionInterface): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := FQueue.Count - 1 downto 0 do
    if Collision = TPathData(FQueue.List^[I]).FCollision then
    begin
      Result := I;
      Break;
    end;
end;

procedure TPathDataThread.PauseThread;
begin
  Windows.EnterCriticalSection(FQueueLock);
  try
    Inc(FPauseCount);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if (not Terminated) and (FIdleEvent <> 0) then
    Windows.WaitForSingleObject(FIdleEvent, Windows.INFINITE);
end;

procedure TPathDataThread.ResumeThread;
var
  ShouldWake: Boolean;
begin
  Windows.EnterCriticalSection(FQueueLock);
  try
    if FPauseCount > 0 then
      Dec(FPauseCount);
    ShouldWake := (FPauseCount = 0);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if ShouldWake and (FWakeEvent <> 0) then
    Windows.SetEvent(FWakeEvent);
end;

function TPathDataThread.IsPaused: Boolean;
begin
  Windows.EnterCriticalSection(FQueueLock);
  try
    Result := (FPauseCount > 0) or Suspended;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
end;

procedure TPathDataThread.FlushCompletedPaths;
var
  Req: TPathData;
  Obj: TXGameObject;
  WorldObj: TXWorld;
  StateName: AnsiString;
  RemainingBudget: Integer;
begin
  if System.InterlockedCompareExchange(FCompletedCount, 0, 0) = 0 then
    Exit;
  RemainingBudget := 0;
  while True do
  begin
    Req := nil;
    Windows.EnterCriticalSection(FQueueLock);
    try
      if (FCompletedQueue <> nil) and (FCompletedQueue.Count > 0) then
      begin
        if RemainingBudget = 0 then
          RemainingBudget := FCompletedQueue.Count + 64;
        Req := TPathData(FCompletedQueue.List^[0]);
        FCompletedQueue.Delete(0);
        FCompletedCount := FCompletedQueue.Count;
      end
      else
        FCompletedCount := 0;
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;
    if Req = nil then
      Break;
    try
      if (not FClosing) and (Req.FCollision <> nil) then
      begin
        WorldObj := TXWorld(Req.FCollision.World);
        if WorldObj <> nil then
          WorldObj.FPathPending := False;
        Obj := TXGameObject(Req.FCollision.FOwner);
        if Obj <> nil then
        begin
          Obj.FTagPathDataThread := Req.FCalcResult;
          StateName := Req.FOnThreadState;
          if StateName <> '' then
            Obj.DirectExecuteState(StateName);
        end;
      end;
    finally
      Req.Free;
    end;
    Dec(RemainingBudget);
    if RemainingBudget <= 0 then
      Break;
  end;
end;
{$ENDIF}

procedure TPathDataThread.Execute;
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  Req: TPathData;
  Obj: TXGameObject;
  WorldObj: TXWorld;
  CalcRes: Integer;
  FastMode: Boolean;
  IsPausedLocal: Boolean;
  QueueRemaining: Integer;
  WasCancelled: Boolean;
  S: PPortSettings;
begin
  while not Terminated do
  begin
    S := GetPortSettings;
    FastMode := (S = nil) or S^.FastUnitResponse;

    Req := nil;
    IsPausedLocal := False;
    QueueRemaining := 0;

    Windows.EnterCriticalSection(FQueueLock);
    try
      if FClosing then
      begin
        if FQueue.Count > 0 then FQueue.Clean;
        if FCompletedQueue.Count > 0 then FCompletedQueue.Clean;
        FCompletedCount := 0;
      end
      else if FPauseCount > 0 then
      begin
        IsPausedLocal := True;
      end
      else if FQueue.Count > 0 then
      begin
        Req := TPathData(FQueue.List^[0]);
        FQueue.Delete(0);
        FActive := Req;
        FActiveCancelled := False;
        if FIdleEvent <> 0 then
          Windows.ResetEvent(FIdleEvent);
        QueueRemaining := FQueue.Count;
      end;
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;

    if Req <> nil then
    begin
      CalcRes := 0;
      try
        if (not FClosing) and (Req.FCollision <> nil) then
        begin
          WorldObj := TXWorld(Req.FCollision.World);
          if WorldObj <> nil then
            WorldObj.FPathPending := True;
          Obj := TXGameObject(Req.FCollision.FOwner);
          if Obj <> nil then
            CalcRes := Obj.CalcPath(Req.FStart, Req.FFinish,
              Req.FUseClear, Req.FCurrentIndex, Req.FSkipCount, Req.FMaxWaveDepth);
        end;
      except
        CalcRes := 0;
      end;

      Windows.EnterCriticalSection(FQueueLock);
      try
        WasCancelled := FActiveCancelled or FClosing or Terminated;
        FActive := nil;
        FActiveCancelled := False;
        QueueRemaining := FQueue.Count;
        if WasCancelled then
        begin
          if (Req.FCollision <> nil) and (Req.FCollision.World <> nil) then
            TXWorld(Req.FCollision.World).FPathPending := False;
          Req.Free;
          Req := nil;
        end
        else
        begin
          Req.FCalcResult := CalcRes;
          FCompletedQueue.Add(Req);
          FCompletedCount := FCompletedQueue.Count;
          Req := nil;
        end;
        if FIdleEvent <> 0 then
          Windows.SetEvent(FIdleEvent);
      finally
        Windows.LeaveCriticalSection(FQueueLock);
      end;

      if (not FastMode) and (FSleepLength > 0) and (FSleepStep > 0) and
         (QueueRemaining mod FSleepStep = 0) then
      begin
        if FWakeEvent <> 0 then
          Windows.WaitForSingleObject(FWakeEvent, Windows.DWORD(FSleepLength))
        else
          Sleep(FSleepLength);
      end;
    end
    else
    begin
      if IsPausedLocal or FastMode then
      begin
        if FWakeEvent <> 0 then
          Windows.WaitForSingleObject(FWakeEvent, 20)
        else
          Sleep(20);
      end
      else if FSleepLength >= 0 then
      begin
        if FWakeEvent <> 0 then
          Windows.WaitForSingleObject(FWakeEvent, Windows.DWORD(FSleepLength))
        else
          Sleep(FSleepLength);
      end
      else if FWakeEvent <> 0 then
        Windows.WaitForSingleObject(FWakeEvent, 20);
    end;

    if FastMode then
    begin
      if Priority <> FMaxPriority then
        Priority := FMaxPriority;
    end
    else
      DoPriority;
  end;

  Windows.EnterCriticalSection(FQueueLock);
  try
    if FActive <> nil then
    begin
      if (FActive.FCollision <> nil) and (FActive.FCollision.World <> nil) then
        TXWorld(FActive.FCollision.World).FPathPending := False;
      FActive.Free;
      FActive := nil;
    end;
    FActiveCancelled := False;
    FQueue.Clean;
    FCompletedQueue.Clean;
    FCompletedCount := 0;
    if FIdleEvent <> 0 then
      Windows.SetEvent(FIdleEvent);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
end;
{$ELSE}
begin
  while not Terminated do
  begin
    if FQueue.Count > 0 then
    begin
      Synchronize(SafeBeginPath);
      if FActive <> nil then
      begin
        if not FClosing then
          TXGameObject(FActive.FCollision.FOwner).FTagPathDataThread :=
            TXGameObject(FActive.FCollision.FOwner).CalcPath(FActive.FStart, FActive.FFinish,
              FActive.FUseClear, FActive.FCurrentIndex, FActive.FSkipCount, FActive.FMaxWaveDepth);
        Synchronize(SafeEndPath);
      end;
      if (FSleepLength >= 0) and (FSleepStep > 0) and (FQueue.Count mod FSleepStep = 0) then
        Sleep(FSleepLength);
    end
    else if FSleepLength >= 0 then Sleep(FSleepLength);
    DoPriority;
  end;
  Synchronize(SafeClean);
end;
{$ENDIF}

{ @routine $84DFE8 TPathDataThread_DoPriority }
procedure TPathDataThread.DoPriority;
var
  Value: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  QCount: Integer;
  {$ENDIF}
begin
  if FDynamicPriority then
  begin
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    Windows.EnterCriticalSection(FQueueLock);
    try
      QCount := FQueue.Count;
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;
    if FDeltaPriority > 0 then
      Value := ClampValue(QCount div FDeltaPriority, Ord(FMinPriority), Ord(FMaxPriority))
    else
      Value := Ord(FMaxPriority);
    {$ELSE}
    Value := ClampValue(FQueue.Count div FDeltaPriority, Ord(FMinPriority), Ord(FMaxPriority));
    {$ENDIF}
    if Priority <> TThreadPriority(Value) then Priority := TThreadPriority(Value);
  end
  else if Priority <> FStaticPriority then Priority := FStaticPriority;
end;
{ @end $84DFE8 }

constructor TPathDataThread.Create;
begin
  inherited Create(True);
  FActive := nil;
  FRequestToAdd := nil;
  FAddedRequestIndex := -1;
  FQueue := TPersistentObjectList.Create;
  FQueue.ReleaseStorageOnClear := False;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  FCompletedQueue := TPersistentObjectList.Create;
  FCompletedQueue.ReleaseStorageOnClear := False;
  FCompletedCount := 0;
  FPauseCount := 0;
  FActiveCancelled := False;
  Windows.InitializeCriticalSection(FQueueLock);
  FWakeEvent := Windows.CreateEvent(nil, False, False, nil);
  FIdleEvent := Windows.CreateEvent(nil, True, True, nil);
  {$ENDIF}
  Priority := tpNormal;
  FreeOnTerminate := False;
  FDeltaPriority := 1;
  FDynamicPriority := True;
  FStaticPriority := tpNormal;
  FMinPriority := tpLower;
  FMaxPriority := tpNormal;
  FSleepLength := 300;
  FSleepStep := 5;
  FClosing := False;
  Resume;
end;

destructor TPathDataThread.Destroy;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  PathDataThreadTerminate;
  FCompletedQueue.Free;
  FCompletedQueue := nil;
  FQueue.Free;
  FQueue := nil;
  if FWakeEvent <> 0 then
  begin
    Windows.CloseHandle(FWakeEvent);
    FWakeEvent := 0;
  end;
  if FIdleEvent <> 0 then
  begin
    Windows.CloseHandle(FIdleEvent);
    FIdleEvent := 0;
  end;
  Windows.DeleteCriticalSection(FQueueLock);
  inherited Destroy;
  {$ELSE}
  SafeClean;
  FQueue.Free;
  inherited Destroy;
  {$ENDIF}
end;

{ @routine $84E044 TPathDataThread_IndexOf }
function TPathDataThread.IndexOf(Collision: TXCollisionInterface): Integer;
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
begin
  Windows.EnterCriticalSection(FQueueLock);
  try
    Result := IndexOfLocked(Collision);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
end;
{$ELSE}
var I: Integer;
begin
  Result := -1;
  for I := FQueue.Count - 1 downto 0 do
    if Collision = TPathData(FQueue.List^[I]).FCollision then
    begin
      Result := I;
      Break;
    end;
end;
{$ENDIF}
{ @end $84E044 }

{ @routine $84E074 TPathDataThread_Remove }
procedure TPathDataThread.Remove(Collision: TXCollisionInterface);
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  I: Integer;
  Item: TPathData;
  NeedWait, ShouldWake: Boolean;
begin
  if Collision = nil then Exit;
  NeedWait := False;
  Windows.EnterCriticalSection(FQueueLock);
  try
    for I := FQueue.Count - 1 downto 0 do
    begin
      Item := TPathData(FQueue.List^[I]);
      if Collision = Item.FCollision then
      begin
        FQueue.Delete(I);
        Item.Free;
      end;
    end;
    for I := FCompletedQueue.Count - 1 downto 0 do
    begin
      Item := TPathData(FCompletedQueue.List^[I]);
      if Collision = Item.FCollision then
      begin
        FCompletedQueue.Delete(I);
        Item.Free;
      end;
    end;
    FCompletedCount := FCompletedQueue.Count;
    if (FActive <> nil) and (FActive.FCollision = Collision) then
    begin
      FActiveCancelled := True;
      Inc(FPauseCount);
      NeedWait := True;
    end;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if NeedWait then
  begin
    if FIdleEvent <> 0 then
      Windows.WaitForSingleObject(FIdleEvent, Windows.INFINITE);
    Windows.EnterCriticalSection(FQueueLock);
    try
      if FPauseCount > 0 then
        Dec(FPauseCount);
      ShouldWake := (FPauseCount = 0) and (FQueue.Count > 0);
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;
    if ShouldWake and (FWakeEvent <> 0) then
      Windows.SetEvent(FWakeEvent);
  end;
end;
{$ELSE}
begin
  if (FQueue.Count > 0) and (TXGameObject(Collision.FOwner).FTagPathDataThread = 100) then
  begin
    FCancelCollision := Collision;
    Synchronize(SafeRemove);
  end;
end;
{$ENDIF}
{ @end $84E074 }

procedure TPathDataThread.Delete(Index: Integer);
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  Item: TPathData;
begin
  Windows.EnterCriticalSection(FQueueLock);
  try
    if (Index >= 0) and (Index < FQueue.Count) then
    begin
      Item := TPathData(FQueue.List^[Index]);
      FQueue.Delete(Index);
      Item.Free;
    end;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
end;
{$ELSE}
begin
  FRequestIndexToDelete := Index;
  Synchronize(SafeDelete);
end;
{$ENDIF}

{ @routine $84E098 TPathDataThread_Count }
function TPathDataThread.Count: Integer;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Windows.EnterCriticalSection(FQueueLock);
  try
    Result := FQueue.Count + FCompletedQueue.Count + Ord(FActive <> nil);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  {$ELSE}
  Result := FQueue.Count;
  {$ENDIF}
end;
{ @end $84E098 }

{ @routine $84E0A0 TPathDataThread_Calc }
procedure TPathDataThread.Calc(Collision: TXCollisionInterface; const Start, Finish: TAffineVector;
      UseClear: Boolean; CurrentIndex, SkipCount, MaxWaveDepth: Integer; OnThreadState: AnsiString; CalculateAsap: Boolean);
var
  Index: Integer;
  Item: TPathData;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  I: Integer;
  ShouldWake: Boolean;
  {$ENDIF}
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if (Collision = nil) or (Collision.FOwner = nil) then Exit;
  if Terminated then Exit;
  ShouldWake := False;
  Windows.EnterCriticalSection(FQueueLock);
  try
    if Terminated or FClosing then Exit;
    for I := FCompletedQueue.Count - 1 downto 0 do
    begin
      Item := TPathData(FCompletedQueue.List^[I]);
      if Item.FCollision = Collision then
      begin
        FCompletedQueue.Delete(I);
        Item.Free;
      end;
    end;
    FCompletedCount := FCompletedQueue.Count;
    if (FActive <> nil) and (FActive.FCollision = Collision) then
      FActiveCancelled := True;
    Index := IndexOfLocked(Collision);
    if Index = -1 then Item := TPathData.Create
    else Item := TPathData(FQueue.List^[Index]);
    Item.FCollision := Collision;
    Item.FStart := Start;
    Item.FFinish := Finish;
    Item.FOnThreadState := OnThreadState;
    Item.FUseClear := UseClear;
    Item.FCurrentIndex := CurrentIndex;
    Item.FSkipCount := SkipCount;
    Item.FMaxWaveDepth := MaxWaveDepth;
    Item.FCalcResult := 0;
    if Index = -1 then Index := FQueue.Add(Item);
    if CalculateAsap and (Index > 0) then
    begin
      FQueue.List^[Index] := FQueue.List^[0];
      FQueue.List^[0] := Item;
    end;
    TXGameObject(Collision.FOwner).FTagPathDataThread := 100;
    ShouldWake := (FPauseCount = 0);
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if ShouldWake and (FWakeEvent <> 0) then
    Windows.SetEvent(FWakeEvent);
  {$ELSE}
  if not Terminated and not FClosing then
  begin
    if TXGameObject(Collision.FOwner).FTagPathDataThread = 100 then Index := IndexOf(Collision)
    else Index := -1;
    if Index = -1 then Item := TPathData.Create
    else Item := TPathData(FQueue.List^[Index]);
    Item.FCollision := Collision;
    Item.FStart := Start;
    Item.FFinish := Finish;
    Item.FOnThreadState := OnThreadState;
    Item.FUseClear := UseClear;
    Item.FCurrentIndex := CurrentIndex;
    Item.FSkipCount := SkipCount;
    Item.FMaxWaveDepth := MaxWaveDepth;
    if Index = -1 then Index := FQueue.Add(Item);
    if CalculateAsap and (Index > 0) then
    begin
      FQueue.List^[Index] := FQueue.List^[0];
      FQueue.List^[0] := Item;
    end;
    TXGameObject(Collision.FOwner).FTagPathDataThread := 100;
    DoPriority;
  end;
  {$ENDIF}
end;
{ @end $84E0A0 }

function TPathDataThread.GetDataListCount: Integer;
begin
  Result := Count;
end;

{ @routine $84E1D0 TPathDataThread_PathDataThreadTerminate }
procedure TPathDataThread.PathDataThreadTerminate;
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if not Terminated then
  begin
    Windows.EnterCriticalSection(FQueueLock);
    try
      FClosing := True;
      FActiveCancelled := True;
      FPauseCount := 0;
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;
    Terminate;
    if FWakeEvent <> 0 then
      Windows.SetEvent(FWakeEvent);
    if Suspended then Resume;
    WaitFor;
  end;
  Windows.EnterCriticalSection(FQueueLock);
  try
    if FActive <> nil then
    begin
      if (FActive.FCollision <> nil) and (FActive.FCollision.World <> nil) then
        TXWorld(FActive.FCollision.World).FPathPending := False;
      FActive.Free;
      FActive := nil;
    end;
    FActiveCancelled := False;
    if FQueue <> nil then FQueue.Clean;
    if FCompletedQueue <> nil then FCompletedQueue.Clean;
    FCompletedCount := 0;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  {$ELSE}
  if not Terminated then
  begin
    Terminate;
    if Suspended then Resume;
    WaitFor;
  end;
  {$ENDIF}
end;
{ @end $84E1D0 }

{ @routine $84E1F8 TPathDataThread_Clean }
procedure TPathDataThread.Clean;
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  NeedWait, ShouldWake: Boolean;
begin
  NeedWait := False;
  Windows.EnterCriticalSection(FQueueLock);
  try
    FQueue.Clean;
    FCompletedQueue.Clean;
    FCompletedCount := 0;
    if FActive <> nil then
    begin
      if (FActive.FCollision <> nil) and (FActive.FCollision.World <> nil) then
        TXWorld(FActive.FCollision.World).FPathPending := False;
      FActiveCancelled := True;
      Inc(FPauseCount);
      NeedWait := True;
    end;
  finally
    Windows.LeaveCriticalSection(FQueueLock);
  end;
  if NeedWait then
  begin
    if FIdleEvent <> 0 then
      Windows.WaitForSingleObject(FIdleEvent, Windows.INFINITE);
    Windows.EnterCriticalSection(FQueueLock);
    try
      if FPauseCount > 0 then
        Dec(FPauseCount);
      ShouldWake := (FPauseCount = 0) and (FQueue.Count > 0);
    finally
      Windows.LeaveCriticalSection(FQueueLock);
    end;
    if ShouldWake and (FWakeEvent <> 0) then
      Windows.SetEvent(FWakeEvent);
  end;
end;
{$ELSE}
begin
  Synchronize(SafeClean);
end;
{$ENDIF}
{ @end $84E1F8 }

procedure TPathDataThread.Setup(SleepLength: Integer; DynamicPriority: Boolean;
  StaticPriority: TThreadPriority; Closing: Boolean);
begin
  FSleepLength := SleepLength;
  FDynamicPriority := DynamicPriority;
  FStaticPriority := StaticPriority;
  FClosing := Closing;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if FClosing and (FWakeEvent <> 0) then
    Windows.SetEvent(FWakeEvent);
  {$ENDIF}
end;

initialization
finalization

// @unit-initialization $84E2B4
// @unit-finalization $84E204
end.
