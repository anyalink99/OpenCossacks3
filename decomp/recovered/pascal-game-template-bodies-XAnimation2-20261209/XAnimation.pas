unit XAnimation;

{ Source revision v2 of the XAnimation revision (pascal-game-template-bodies-XAnimation-20261202; META20, wave 14,
  COORDINATOR Q-META20-1 / Q-META20-2): the real unit XAnimation (IDR segment _Unit353) with its first four classes in
  their native order: the animation cycle item TXAnimationCycleItem (VMT 0x86D94C, size 0x38), the cycles
  TXAnimationCycles (VMT 0x86DC2C, size 0x54), the cycles list TXAnimationCyclesList (VMT 0x86DD24, size 0x1C) and the
  animations library TXAnimationsLibrary (VMT 0x86DDA8, size 0x14). As in the game the classes are compiled without
  $M+ (vmtTypeInfo nil): the item's published section is recorded only in its class TypeInfo (0x86D994), which the
  compiler emits because the cycle matrix `array of array of TXAnimationCycles` (`.4` 0x86DC90, `.5` 0x86DCB4) refers
  to the cycles class.
  Bodies of this layer: the item's setters SetNumberCycle, SetAnimationName, SetAction, SetTrackPointPresetName and
  its getter GetTrackPointPreset; the list's Create, Destroy, AddCycles and Clear. The other routines of the unit stay
  native boundaries (dep_<VA>: the list's cycle count 0x86EAD0, the cycles constructor 0x86E4B8 and its name setter
  0x86E550; the preset lookup 0x872708 of XTrackPointPreset).
  Field roles: the item's fields are named after its published properties; FTrackPointPreset caches the preset that
  GetTrackPointPreset looks up by name in the track point library of the animations library that owns the cycles
  list (TXAnimationsLibrary.Create 0x86FF88 stores itself into the new list's +$18; TXResource.Create 0x74E67C stores
  its TXTrackPointLibrary into the library's +$10). The cycles' FCachedWeight is the sum of the items' NumberCycle
  (-1: not computed), FIndex the cycles' row and column in the list's matrix (AddCycles). The list item collections
  are the OSW fork's TPersistentObjectList, typed TPersistent (owner decision B2). Fields that no installed routine
  addresses carry FUnknown<offset> names (owner decision 2026-12-07); their types come from the native InitTable. }

{$A4}

interface

uses Classes, SysUtils, XTypes, XTrackPointPreset;

type
  TXAnimationCycleItemAction = (actAnimation, actTrackPoint, actTrackPointPreset, actExecuteState);

  TXAnimationCycles = class;
  TXAnimationCyclesList = class;
  TXAnimationsLibrary = class;

  TXAnimationCycleItem = class(TObject)
  private
    FOwnerCycles: TXAnimationCycles;                    { 04 }
    FAnimationName: string;                             { 08 }
    FNumberCycle: Integer;                              { 0C }
    FAnimationIndex: Integer;                           { 10 }
    FAction: TXAnimationCycleItemAction;                { 14 }
    FTrackPointMoveStep: Single;                        { 18 }
    FTrackPointTurnStep: Single;                        { 1C }
    FTrackPointIdleName: string;                        { 20 }
    FTrackPointPresetName: string;                      { 24 }
    FTrackPointPreset: TXTrackPointPreset;              { 28 }
    FExecuteStateName: string;                          { 2C }
    FExecuteStateIndex: Integer;                        { 30 }
    FTrackPointMode: TXMovementMode;                    { 34 }
    procedure SetNumberCycle(Value: Integer);
    procedure SetAnimationName(const Value: string);
    procedure SetAction(Value: TXAnimationCycleItemAction);
    procedure SetTrackPointPresetName(const Value: string);
    function GetTrackPointPreset: TXTrackPointPreset;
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

  TXAnimationCycles = class(TXAnimationCycleItem)
  private
    FSourceName: string;                                { 38 }
    FDestinationName: string;                           { 3C }
    FCachedWeight: Integer;                             { 40 }
    FIndex: Integer;                                    { 44 }
    FCatalog: TXAnimationCyclesList;                    { 48 }
    FItems: TPersistent;                                { 4C }
    FFlags: Byte;                                       { 50 }
    FIsAlias: Boolean;                                  { 51 }
  public
    constructor dep_0086E4B8(ACatalog: TXAnimationCyclesList);
    procedure dep_0086E550(const Value: string);
  end;

  TXAnimationCyclesList = class(TObject)
  private
    FCycles: array of array of TXAnimationCycles;       { 04 }
    FNames: TStringList;                                { 08 }
    FModified: Boolean;                                 { 0C }
    FFileName: string;                                  { 10 }
    FName: string;                                      { 14 }
    FLibrary: TXAnimationsLibrary;                      { 18 }
  public
    constructor Create;
    destructor Destroy; override;
    function dep_0086EAD0: Integer;
    procedure Clear;
    function AddCycles: TXAnimationCycles;
  end;

  TXAnimationsLibrary = class(TObject)
  private
    FLists: TPersistent;                                { 04 }
    FUnknown8: string;                                  { 08 }
    FDefaultList: TXAnimationCyclesList;                { 0C }
    FTrackPointLibrary: TXTrackPointLibrary;            { 10 }
  end;

implementation

procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer);
begin
  FNumberCycle := Value;
  if FOwnerCycles <> nil then
    FOwnerCycles.FCachedWeight := -1;
end;

procedure TXAnimationCycleItem.SetAnimationName(const Value: string);
begin
  FAnimationName := Value;
  FAnimationIndex := -1;
end;

procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction);
begin
  FAction := Value;
  FAnimationIndex := -1;
  if FOwnerCycles <> nil then
  begin
    FOwnerCycles.FCachedWeight := -1;
    if FOwnerCycles.FIsAlias then
      FAction := actAnimation;
  end;
end;

procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: string);
begin
  FTrackPointPresetName := Value;
  FTrackPointPreset := nil;
end;

{ the preset of FTrackPointPresetName in the track point library of the animations library that owns the cycles }
function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset;
var
  Cycles: TXAnimationCycles;
begin
  if FTrackPointPreset = nil then
  begin
    Cycles := FOwnerCycles;
    if Cycles <> nil then
      FTrackPointPreset := Cycles.FCatalog.FLibrary.FTrackPointLibrary.dep_00872708(FTrackPointPresetName)
    else if Self is TXAnimationCycles then
      FTrackPointPreset := TXAnimationCycles(Self).FCatalog.FLibrary.FTrackPointLibrary.dep_00872708(
        FTrackPointPresetName);
  end;
  Result := FTrackPointPreset;
end;

constructor TXAnimationCycles.dep_0086E4B8(ACatalog: TXAnimationCyclesList);
begin
end;

procedure TXAnimationCycles.dep_0086E550(const Value: string);
begin
end;

constructor TXAnimationCyclesList.Create;
begin
  FCycles := nil;
  FNames := TStringList.Create;
  FNames.CaseSensitive := False;
  FNames.Sorted := True;
  FNames.Duplicates := dupAccept;
  FModified := True;
end;

{ clears the matrix and the names and frees the name list }
destructor TXAnimationCyclesList.Destroy;
begin
  Clear;
  FCycles := nil;
  FNames.Free;
  inherited;
end;

function TXAnimationCyclesList.dep_0086EAD0: Integer;
begin
  Result := 0;
end;

{ frees every cycles of the matrix, then empties the matrix and the names }
procedure TXAnimationCyclesList.Clear;
var
  I, J: Integer;
begin
  for I := dep_0086EAD0 - 1 downto 0 do
    for J := dep_0086EAD0 - 1 downto 0 do
      FCycles[I][J].Free;
  FCycles := nil;
  FNames.Clear;
  FModified := True;
end;

{ grows the matrix by one row and column and puts new cycles, named Name<index>, on its diagonal }
function TXAnimationCyclesList.AddCycles: TXAnimationCycles;
begin
  FModified := True;
  SetLength(FCycles, dep_0086EAD0 + 1, dep_0086EAD0 + 1);
  Result := TXAnimationCycles.dep_0086E4B8(Self);
  Result.FIndex := dep_0086EAD0 - 1;
  FCycles[Result.FIndex][Result.FIndex] := Result;
  Result.dep_0086E550(Format('Name%d', [dep_0086EAD0 - 1]));
end;

end.
