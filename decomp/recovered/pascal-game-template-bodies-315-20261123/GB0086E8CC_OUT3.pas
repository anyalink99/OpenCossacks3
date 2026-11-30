unit GB0086E8CC_OUT3;

interface

uses Classes;

type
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

  TXAnimationCycles = class(TXAnimationCycleItem)
  end;

  TXAnimationCyclesList = class(TObject)
  private
    FCycles: array of array of TXAnimationCycles;
    FNames: TStringList;
    FModified: Boolean;
  public
    destructor Destroy; override;
    procedure dep_0086EADC;
  end;

implementation

procedure TXAnimationCycleItem.SetAnimationName(const Value: string); begin end;
procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer); begin end;
procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction); begin end;
function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset; begin Result := nil; end;
procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: string); begin end;

procedure TXAnimationCyclesList.dep_0086EADC;
begin
end;

destructor TXAnimationCyclesList.Destroy;
begin
  dep_0086EADC;
  FCycles := nil;
  FNames.Free;
  inherited;
end;

end.
