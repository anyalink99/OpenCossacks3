unit GB0086E860;
interface
type
TL = class(TObject)
  Pad: array[0..$1D-4-1] of Byte;
  F1D: Boolean;
  procedure dep_00427C4C(B: Boolean);
  procedure dep_00427B9C(B: Boolean);
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TXAnimationCycles = class;
TXAnimationCycleItemAction = (caNone);
TXMovementMode = (mmNone);
TXTrackPointPreset = class end;
{$M+}
TXAnimationCycleItem = class(TObject)
private
  FOwnerCycles: TXAnimationCycles;
  FAnimationName: string;
  FNumberCycle: Integer;
  FAnimationIndex: Integer;
  FAction: TXAnimationCycleItemAction;
  FTrackPointMoveStep: Single;
  FTrackPointTurnStep: Single;
  FTrackPointIdleName: string;
  FTrackPointPresetName: string;
  FTrackPointPreset: Pointer;
  FExecuteStateName: string;
  FExecuteStateIndex: Integer;
  FTrackPointMode: TXMovementMode;
  procedure SetAnimationName(const Value: string);
  procedure SetNumberCycle(Value: Integer);
  procedure SetAction(Value: TXAnimationCycleItemAction);
  function GetTrackPointPreset: TXTrackPointPreset;
  procedure SetTrackPointPresetName(const Value: string);
published
  property AnimationName: string read FAnimationName write SetAnimationName;
  property NumberCycle: Integer read FNumberCycle write SetNumberCycle;
  property AnimationIndex: Integer read FAnimationIndex write FAnimationIndex;
  property Action: TXAnimationCycleItemAction read FAction write SetAction;
  property TrackPointMoveStep: Single read FTrackPointMoveStep write FTrackPointMoveStep;
  property TrackPointTurnStep: Single read FTrackPointTurnStep write FTrackPointTurnStep;
  property TrackPointIdleName: string read FTrackPointIdleName write FTrackPointIdleName;
  property TrackPointPreset: TXTrackPointPreset read GetTrackPointPreset;
  property TrackPointPresetName: string read FTrackPointPresetName write SetTrackPointPresetName;
  property TrackPointMode: TXMovementMode read FTrackPointMode write FTrackPointMode;
  property ExecuteStateName: string read FExecuteStateName write FExecuteStateName;
  property ExecuteStateIndex: Integer read FExecuteStateIndex write FExecuteStateIndex;
  property OwnerCycles: TXAnimationCycles read FOwnerCycles;
end;
{$M-}
TXAnimationCycles = class(TXAnimationCycleItem) end;
TXAnimationCyclesList = class(TObject)
  F4: array of array of TXAnimationCycles;
  F8: TL;
  FC: Boolean;
  constructor Create;
end;
var dep_004229D8: TD00404544C;
implementation
procedure TXAnimationCycleItem.SetAnimationName(const Value: string); begin end;
procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer); begin end;
procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction); begin end;
function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset; begin Result := nil; end;
procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: string); begin end;
procedure TL.dep_00427C4C(B: Boolean); begin end;
procedure TL.dep_00427B9C(B: Boolean); begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TXAnimationCyclesList.Create;
begin
  F4 := nil;
  F8 := dep_004229D8.dep_00404544;
  F8.dep_00427C4C(False);
  F8.dep_00427B9C(True);
  F8.F1D := True;
  FC := True;
end;
end.
