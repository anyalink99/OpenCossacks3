unit XGroupRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
  TVector3 = array[0..2] of Single;
  TFormationLayout = class
    Gap004: array[0..55] of Byte;
    MinX, MaxX, MaxZ, MinZ: Integer;
    procedure GetRows(Value: Pointer);
  end;
  TPlayer = class
    Gap004: array[0..7] of Byte;
    Name: AnsiString;
  end;
  TStateMachine = class
    Gap004: array[0..11] of Byte;
    Owner: Pointer;
    constructor Create;
    procedure SetValue(Value: Pointer);
    procedure UpdateNative;
  end;
  TStateMachineClass = class of TStateMachine;
  TGroup = class
    Gap004: array[0..15] of Byte;
    Formation: TFormationLayout;
    StateMachine: TStateMachine;
    Gap01C: array[0..43] of Byte;
    Position, Direction: TVector3;
    Gap060: array[0..3] of Byte;
    TargetPosition, DirectDirection: TVector3;
    Gap07C: array[0..11] of Byte;
    WidthScale, HeightScale: Single;
    Gap090: array[0..7] of Byte;
    RandomOffset: Byte;
    Gap099: array[0..14] of Byte;
    CollectingIndex: Integer;
    Gap0AC: array[0..13] of Byte;
    CancelCollecting: Byte;
    Gap0BB: array[0..40] of Byte;
    Rows: Pointer;
    Gap0E8: array[0..15] of Byte;
    SourceVector: TVector3;
    Gap104: array[0..11] of Byte;
    LastCalcTime: Double;
    Gap118: array[0..67] of Byte;
    RandomOffsetDirty: Byte;
    Gap15D: array[0..82] of Byte;
    procedure StateMachineSet(Value: Pointer);
    function PlayerNative: TPlayer;
    procedure PlayerNameGet(var Output: AnsiString);
    procedure RandomOffsetSet(Value: Byte);
    procedure ResetLastTimeFastCalcCentralPosition;
    procedure StopCollectingNative(Value: Integer);
    procedure CancelCollectingSet;
    procedure UpdateStateMachine;
    procedure GetFormationRows;
    function HistoryCount: Integer;
    procedure HistoryPoint(Index: Integer; out Output: TVector3);
    procedure CentralPosition(out Output: TVector3);
    procedure GetTargetPosition(UseHistory: Boolean; out Output: TVector3);
    procedure GetCurrentCentralPosition(UseHistory: Boolean; out Output: TVector3);
  end;
  TGroupContext = class
    Gap004: array[0..35] of Byte;
    StateMachine: TStateMachine;
    Gap02C: array[0..11] of Byte;
    Interval: Integer;
    function DateTimeManagerNative: Pointer;
  end;
  TGroups = class
    Gap004: array[0..19] of Byte;
    Context: TGroupContext;
    function StateMachineGet: TStateMachine;
    function IntervalGet: Integer;
    function DateTimeManagerGet: Pointer;
  end;
var StateMachineClass: TStateMachineClass;
implementation
procedure TFormationLayout.GetRows(Value: Pointer);
begin
end;
constructor TStateMachine.Create;
begin
  inherited Create;
end;
procedure TStateMachine.SetValue(Value: Pointer);
begin
end;
procedure TStateMachine.UpdateNative;
begin
end;
procedure TGroup.StateMachineSet(Value: Pointer);
begin
  if StateMachine = nil then
    StateMachine := StateMachineClass.Create;
  StateMachine.SetValue(Value);
  StateMachine.Owner := Self;
end;
function TGroup.PlayerNative: TPlayer;
begin
  Result := nil;
end;
procedure TGroup.PlayerNameGet(var Output: AnsiString);
begin
  if PlayerNative <> nil then
    Output := PlayerNative.Name
  else
    Output := '';
end;
procedure TGroup.RandomOffsetSet(Value: Byte);
begin
  if RandomOffset <> Value then RandomOffsetDirty := 1;
  RandomOffset := Value;
end;
procedure TGroup.StopCollectingNative(Value: Integer);
begin
end;
procedure TGroup.CancelCollectingSet;
begin
  if (CancelCollecting <> 0) and (CollectingIndex > 0) then begin
    CancelCollecting := 0;
    StopCollectingNative(0);
  end else begin
    CancelCollecting := 0;
    CollectingIndex := 0;
  end;
end;
procedure TGroup.UpdateStateMachine;
begin
  StateMachine.Owner := Self;
  StateMachine.UpdateNative;
end;
procedure TGroup.GetFormationRows;
begin
  Formation.GetRows(Rows);
end;
function TGroup.HistoryCount: Integer;
begin
  Result := 0;
end;
procedure TGroup.HistoryPoint(Index: Integer; out Output: TVector3);
begin
end;
procedure TGroup.CentralPosition(out Output: TVector3);
begin
end;
procedure TGroup.GetTargetPosition(UseHistory: Boolean; out Output: TVector3);
var Count: Integer;
begin
  if UseHistory then begin
    Count := HistoryCount;
    if Count > 0 then HistoryPoint(Count - 1, Output)
    else Output := TargetPosition;
  end else Output := TargetPosition;
end;
procedure TGroup.GetCurrentCentralPosition(UseHistory: Boolean; out Output: TVector3);
var Count: Integer;
begin
  if UseHistory then begin
    Count := HistoryCount;
    if Count > 0 then HistoryPoint(Count - 1, Output)
    else Output := TargetPosition;
  end else CentralPosition(Output);
end;
procedure TGroup.ResetLastTimeFastCalcCentralPosition;
begin
  LastCalcTime := 0;
end;
function TGroupContext.DateTimeManagerNative: Pointer;
begin
  Result := nil;
end;
function TGroups.StateMachineGet: TStateMachine;
begin
  if Context <> nil then
    Result := Context.StateMachine
  else
    Result := nil;
end;
function TGroups.IntervalGet: Integer;
begin
  if Context <> nil then
    Result := Context.Interval
  else
    Result := 100;
end;
function TGroups.DateTimeManagerGet: Pointer;
begin
  if Context <> nil then
    Result := Context.DateTimeManagerNative
  else
    Result := nil;
end;
end.
