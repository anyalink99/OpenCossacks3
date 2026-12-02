unit XAnimation;

{ Source revision of GB0086E8CC_OUT3 (game-template-bodies-315-20261123): TXAnimationCyclesList.Destroy in the real
  unit XAnimation (IDR segment _Unit353) with its classes in their native order: the animation cycle item
  TXAnimationCycleItem (VMT 0x86D94C, size 0x38: `.1`), the cycles TXAnimationCycles (VMT 0x86DC2C, size 0x54: `.2`) and
  the cycles list TXAnimationCyclesList (VMT 0x86DD24, size 0x1C: `.3`), whose two-level cycle matrix is `.4`/`.5`
  (0x86DC90, 0x86DCB4).
  TXAnimationCycleItem: fields, published properties and accessors as its class TypeInfo (0x86D990) records them; the
  accessors are native boundaries (dep_<VA>), the preset at 0x28 is the object GetTrackPointPreset caches.
  TXAnimationCycles: the names of the accepted view TCyclesView (assets-88); Create (0x86E4B8) sets the source name,
  the owner list at 0x48, the item list at 0x4C (the OSW fork's TPersistentObjectList, typed TPersistent: owner
  decision B2) and the flags at 0x50.
  TXAnimationCyclesList: the matrix, names and modified flag of rounds 189/231/234/315, the file name at 0x10
  (0x86EB98 assigns it); the two dwords at 0x14/0x18 are layout-only (V5): no routine of the class addresses them. }

{$A4}

interface

uses Classes, XTypes, XTrackPointPreset;

type
  TXAnimationCycleItemAction = (actAnimation, actTrackPoint, actTrackPointPreset, actExecuteState);

  TXAnimationCycles = class;
  TXAnimationCyclesList = class;

{$M+}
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
    procedure dep_0086E160(Value: Integer);             { SetNumberCycle }
    procedure dep_0086E174(const Value: string);        { SetAnimationName }
    procedure dep_0086E190(Value: TXAnimationCycleItemAction);  { SetAction }
    procedure dep_0086E1B4(const Value: string);        { SetTrackPointPresetName }
    function dep_0086E1CC: TXTrackPointPreset;          { GetTrackPointPreset }
  published
    property AnimationName: string read FAnimationName write dep_0086E174;
    property NumberCycle: Integer read FNumberCycle write dep_0086E160;
    property AnimationIndex: Integer read FAnimationIndex write FAnimationIndex;
    property Action: TXAnimationCycleItemAction read FAction write dep_0086E190;
    property TrackPointMoveStep: Single read FTrackPointMoveStep write FTrackPointMoveStep;
    property TrackPointTurnStep: Single read FTrackPointTurnStep write FTrackPointTurnStep;
    property TrackPointIdleName: string read FTrackPointIdleName write FTrackPointIdleName;
    property TrackPointPreset: TXTrackPointPreset read dep_0086E1CC;
    property TrackPointPresetName: string read FTrackPointPresetName write dep_0086E1B4;
    property TrackPointMode: TXMovementMode read FTrackPointMode write FTrackPointMode;
    property ExecuteStateName: string read FExecuteStateName write FExecuteStateName;
    property ExecuteStateIndex: Integer read FExecuteStateIndex write FExecuteStateIndex;
    property OwnerCycles: TXAnimationCycles read FOwnerCycles;
  end;
{$M-}

  TXAnimationCycles = class(TXAnimationCycleItem)
  private
    FSourceName: string;                                { 38 }
    FDestinationName: string;                           { 3C }
    FCachedWeight: Integer;                             { 40 }
    FLibraryIndex: Integer;                             { 44 }
    FCatalog: TXAnimationCyclesList;                    { 48 }
    FItems: TPersistent;                                { 4C }
    FFlags: Byte;                                       { 50 }
    FIsAlias: Boolean;                                  { 51 }
  end;

  TXAnimationCyclesList = class(TObject)
  private
    FCycles: array of array of TXAnimationCycles;       { 04 }
    FNames: TStringList;                                { 08 }
    FModified: Boolean;                                 { 0C }
    FFileName: string;                                  { 10 }
    F14: Integer;                                       { 14 }
    F18: Integer;                                       { 18 }
  public
    destructor Destroy; override;
    procedure dep_0086EADC;                             { Clear }
  end;

implementation

procedure TXAnimationCycleItem.dep_0086E160(Value: Integer); begin end;
procedure TXAnimationCycleItem.dep_0086E174(const Value: string); begin end;
procedure TXAnimationCycleItem.dep_0086E190(Value: TXAnimationCycleItemAction); begin end;
procedure TXAnimationCycleItem.dep_0086E1B4(const Value: string); begin end;
function TXAnimationCycleItem.dep_0086E1CC: TXTrackPointPreset; begin Result := nil; end;

procedure TXAnimationCyclesList.dep_0086EADC;
begin
end;

{ clears the matrix and the names and frees the name list }
destructor TXAnimationCyclesList.Destroy;
begin
  dep_0086EADC;
  FCycles := nil;
  FNames.Free;
  inherited;
end;

end.
