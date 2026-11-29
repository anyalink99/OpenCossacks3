unit GB0086E910_P12;
//VA 0086E910
//SYM TXAnimationCyclesList.AddCycles
//SIZE 194
//BIND SysUtils.Format=0040DDF8
//NOTE hand-written Pascal: XAnimation TXAnimationCyclesList grows the square cycle matrix by one and stores a new TXAnimationCycles named Name<n> on its diagonal (the re-read Result.FIndex is the value just stored, kept in edi by dcc32); class reference through its VMT-76 slot variable as in accepted round 189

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
  private
    FName: string;
    FFields3C: array[$3C..$43] of Byte;
    FIndex: Integer;
    FOwner: TObject;
    FObjects: TObject;
    FField50: Byte;
  public
    constructor dep_0086E4B8(AOwner: TObject);
    procedure dep_0086E550(const Value: string);
  end;

  TXAnimationCyclesClass = class of TXAnimationCycles;

  TXAnimationCyclesList = class(TObject)
  private
    FCycles: array of array of TXAnimationCycles;
    FNames: TStringList;
    FModified: Boolean;
    function dep_0086EAD0: Integer;
  public
    function AddCycles: TXAnimationCycles;
  end;

var
  dep_0086DBE0: TXAnimationCyclesClass;

implementation

uses SysUtils;

procedure TXAnimationCycleItem.SetAnimationName(const Value: string); begin end;
procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer); begin end;
procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction); begin end;
function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset; begin Result := nil; end;
procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: string); begin end;

constructor TXAnimationCycles.dep_0086E4B8(AOwner: TObject);
begin
end;

procedure TXAnimationCycles.dep_0086E550(const Value: string);
begin
end;

function TXAnimationCyclesList.dep_0086EAD0: Integer;
begin
  Result := 0;
end;

function TXAnimationCyclesList.AddCycles: TXAnimationCycles;
begin
  FModified := True;
  SetLength(FCycles, dep_0086EAD0 + 1, dep_0086EAD0 + 1);
  Result := dep_0086DBE0.dep_0086E4B8(Self);
  Result.FIndex := dep_0086EAD0 - 1;
  FCycles[Result.FIndex][Result.FIndex] := Result;
  Result.dep_0086E550(Format('Name%d', [dep_0086EAD0 - 1]));
end;

end.
