unit XAnimation;
interface

uses Classes, SysUtils, OSWPersistentClasses, OSWSerializer, XTrackPointPreset, XTypes;

type
  TXAnimationsLibrary = class;
  TXAnimationCycles = class;
  TXAnimationCyclesList = class;
  TXAnimationControllerSwitchAnimation = (acsaDefault, acsaFirst, acsaRandom); // @size $01

  TXAnimationCycleItemAction = (actAnimation, actTrackPoint, actTrackPointPreset, actExecuteState); // @size $01
  TXAnimationCycleOption = (acoSkipActions, acoRandomCycle, acoRandomFrame, acoSmoothAnimation); // @size $01
  TXAnimationCycleOptions = set of TXAnimationCycleOption; // @size $01
  TXAnimationControllerState = (acsEnabled, acsRandomFrame); // @size $01
  TXAnimationControllerStates = set of TXAnimationControllerState; // @size $01
  TXAnimationCycleItem = class(TObject) // @size $38
  public
    Owner: TXAnimationCycles; // @offset $04
    FAnimationName: AnsiString; // @offset $08
    FNumberCycle: Integer; // @offset $0C
    FAnimationIndex: Integer; // @offset $10
    FAction: TXAnimationCycleItemAction; // @offset $14
    FTrackPointMoveStep: Single; // @offset $18
    FTrackPointTurnStep: Single; // @offset $1C
    FTrackPointIdleName: AnsiString; // @offset $20
    FTrackPointPresetName: AnsiString; // @offset $24
    CachedPreset: TXTrackPointPreset; // @offset $28
    FExecuteStateName: AnsiString; // @offset $2C
    StateIndex: Integer; // @offset $30
    FTrackPointMode: TXMovementMode; // @offset $34
    constructor Create(AOwner: TXAnimationCycles); // @addr $86E05C
    destructor Destroy; override; // @addr $86E138
    procedure SetNumberCycle(Value: Integer); // @addr $86E160
    procedure SetAnimationName(const Value: AnsiString); // @addr $86E174
    procedure SetAction(Value: TXAnimationCycleItemAction); // @addr $86E190
    procedure SetTrackPointPresetName(const Value: AnsiString); // @addr $86E1B4
    function GetTrackPointPreset: TXTrackPointPreset; // @addr $86E1CC
    procedure Assign(Source: TXAnimationCycleItem); virtual; // @addr $86E220 @slot $00
    procedure LoadItemFromStruct(Node: TOSWParserStruct); // @addr $86E284
    procedure SaveItemToStruct(Node: TOSWParserStruct); // @unbound
  published
    property AnimationName: AnsiString read FAnimationName write SetAnimationName;
    property NumberCycle: Integer read FNumberCycle write SetNumberCycle;
    property AnimationIndex: Integer read FAnimationIndex write FAnimationIndex;
    property Action: TXAnimationCycleItemAction read FAction write SetAction;
    property TrackPointMoveStep: Single read FTrackPointMoveStep write FTrackPointMoveStep;
    property TrackPointTurnStep: Single read FTrackPointTurnStep write FTrackPointTurnStep;
    property TrackPointIdleName: AnsiString read FTrackPointIdleName write FTrackPointIdleName;
    property TrackPointPreset: TXTrackPointPreset read GetTrackPointPreset;
    property TrackPointPresetName: AnsiString read FTrackPointPresetName write SetTrackPointPresetName;
    property TrackPointMode: TXMovementMode read FTrackPointMode write FTrackPointMode;
    property ExecuteStateName: AnsiString read FExecuteStateName write FExecuteStateName;
    property ExecuteStateIndex: Integer read StateIndex write StateIndex;
    property OwnerCycles: TXAnimationCycles read Owner;
  end;

  TXAnimationCycles = class(TXAnimationCycleItem) // @size $54
  public
    Name: AnsiString; // @offset $38
    FromName: AnsiString; // @offset $3C
    TotalCycles: Integer; // @offset $40
    Index: Integer; // @offset $44
    CycleList: TXAnimationCyclesList; // @offset $48
    Items: TPersistentObjectList; // @offset $4C
    Options: TXAnimationCycleOptions; // @offset $50
    CyclesList: Boolean; // @offset $51
    constructor Create(AList: TXAnimationCyclesList); virtual; // @addr $86E4B8 @slot $04
    destructor Destroy; override; // @addr $86E51C
    procedure SetName(const Value: AnsiString); // @addr $86E550
    function GetItems(ItemIndex: Integer): TXAnimationCycleItem; // @addr $86E560
    procedure SetNames(const AFrom, AName: AnsiString); // @addr $86E588
    function GetCount: Integer; // @addr $86E5E4
    function GetTotalCycles: Integer; // @addr $86E5EC
    function Add(ItemIndex: Integer): TXAnimationCycleItem; // @addr $86E634
    function FindAnimationIndexByCycleIndex(var Cycle: Integer): Integer; // @addr $86E680
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $86E6E4
    procedure Clear; // @addr $86E7DC
    procedure SetIsCyclesList(Value: Boolean); // @unbound
    function FindAnimationName(const Name: AnsiString): TXAnimationCycleItem; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure Swap(First, Second: Integer); // @unbound
    function IndexOf(Item: TXAnimationCycleItem): Integer; overload; // @unbound @identity IndexOfItem
    function IndexOf(const Name: AnsiString): Integer; overload; // @unbound
    procedure Remove(Item: TXAnimationCycleItem); // @unbound
    procedure Delete(Index: Integer); // @unbound
  end;

  TXAnimationCyclesList = class(TObject) // @size $1C
  public
    Cycles: array of array of TXAnimationCycles; // @offset $04
    Names: TStringList; // @offset $08
    NamesDirty: Boolean; // @offset $0C
    FileName: AnsiString; // @offset $10
    Name: AnsiString; // @offset $14
    LibraryOwner: TXAnimationsLibrary; // @offset $18
    {$IFDEF FPC}
    FNameHashSlots: array of Integer;
    FNameHashMask: Integer;
    {$ENDIF}
    function GetAnimationCycles(Index: Integer): TXAnimationCycles; // @addr $86E800
    function GetAnimationSwitches(FromIndex, ToIndex: Integer): TXAnimationCycles; // @addr $86E828
    constructor Create; // @addr $86E860
    destructor Destroy; override; // @addr $86E8CC
    function Add: TXAnimationCycles; // @addr $86E910
    function GetOrCreateSwitcher(const FromName, ToName: AnsiString): TXAnimationCycles; // @addr $86E9E4
    function Count: Integer; // @addr $86EAD0
    procedure Clear; // @addr $86EADC
    function FindAnimationCycles(const Value: AnsiString): TXAnimationCycles; // @addr $86EB38
    function FindIndex(const Value: AnsiString): Integer; // @addr $86EB58
    procedure LoadFromFile(const Path: AnsiString); // @addr $86EB98
    procedure DoRefreshBinTree; // @addr $86EC08
    procedure ChangeName(Index: Integer; const Value: AnsiString); // @addr $86EC58
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $86ECD4
    procedure Assign(Source: TXAnimationCyclesList); // @unbound
    procedure Delete(Index: Integer); overload; // @unbound
    procedure Delete(Item: TXAnimationCycles); overload; // @unbound @identity DeleteItem
    procedure SwapIndices(First, Second: Integer); // @unbound
    procedure RefreshBinTree; // @unbound
    procedure SaveToBinStream(Stream: TStream); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
  end;

  TAnimationEndFrameReached = procedure(Sender: TObject; var Handled: Boolean) of object;
  TXAnimationsLibrary = class(TObject) // @size $14
  public
    Items: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    DefaultCycles: TXAnimationCyclesList; // @offset $0C
    FTrackPointPresets: TXTrackPointLibrary; // @offset $10
    procedure LoadFromFile(const FileName: AnsiString); // @addr $8700B8
    constructor Create; virtual; // @addr $86FF88 @slot $00
    destructor Destroy; override; // @addr $86FFE4
    function Add(const Name: AnsiString): TXAnimationCyclesList; // @addr $870020
    procedure Clear; // @addr $870054
    function GetAnimationCyclesListByIndex(Index: Integer): TXAnimationCyclesList; // @addr $87006C
    function GetAnimationCyclesListName(const Name: AnsiString): TXAnimationCyclesList; // @addr $870094
    function GetCount: Integer; // @addr $8700B0
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $8701F0
    procedure Delete(Index: Integer); // @unbound
    procedure Remove(Item: TXAnimationCyclesList); overload; // @unbound @identity RemoveItem
    procedure Remove(const Name: AnsiString); overload; // @unbound
    function IndexOf(Item: TXAnimationCyclesList): Integer; overload; // @unbound @identity IndexOfItem
    procedure SaveToFile(const Path: AnsiString); // @unbound
  end;

  TXAnimationController = class(TObject) // @size $50
  public
    procedure SwitchToFrameAnimation(Index: Integer; RandomFrame, ResetBlend: Boolean); overload; // @addr $86FC7C @identity SwitchToFrameAnimationByIndex
    procedure SwitchToFrameAnimation(const Name: AnsiString; RandomFrame, ResetBlend: Boolean); overload; // @addr $86FC3C
  public
    Flags: TXAnimationControllerStates; // @offset $04
    Owner: TObject; // @offset $08
    CycleList: TXAnimationCyclesList; // @offset $0C
    Current: TXAnimationCycles; // @offset $10
    CurrentIndex: Integer; // @offset $14
    CurrentNumber: Integer; // @offset $18
    CycleMode: TXAnimationCyclesMode; // @offset $1C
    FOnStateEndCyclesReached: AnsiString; // @offset $20
    FOnStateStartCyclesReached: AnsiString; // @offset $24
    Blend: TXAnimationCycles; // @offset $28
    BlendIndex: Integer; // @offset $2C
    BlendNumber: Integer; // @offset $30
    FOnStateFBEndCyclesReached: AnsiString; // @offset $34
    OnTransition: TAnimationEndFrameReached; // @offset $38
    TransitionIndex: Integer; // @offset $40
    EndStateIndex: Integer; // @offset $44
    StartStateIndex: Integer; // @offset $48
    BlendEndStateIndex: Integer; // @offset $4C
    procedure SetOnEndFrameReached(const Value: TAnimationEndFrameReached); // @addr $86EDE0
    function GetEnabled: Boolean; // @addr $86EE24
    procedure SetEnabled(Enabled: Boolean); // @addr $86EE2C
    function GetAnimationCycleName: AnsiString; // @addr $86EE40
    procedure SetOnStateEndCyclesReached(const State: AnsiString); // @addr $86F3F8
    procedure SetOnStateStartCyclesReached(const State: AnsiString); // @addr $86F420
    procedure SetOnStateFBEndCyclesReached(const State: AnsiString); // @addr $86F448
    function GetFeedbackAnimationCycleName: AnsiString; // @addr $86F66C
    procedure SetGameObject(Value: TObject); // @addr $86EDB8
    function GetFrameAnimationIndex: Integer; // @addr $86EE68
    function GetFBFrameAnimationIndex: Integer; // @addr $86EEC4
    procedure EndFrameReached(Sender: TObject); // @addr $86EF20
    procedure SetAnimationCyclesMode(Value: TXAnimationCyclesMode); // @addr $86F168
    procedure DoOnStateEndCyclesReached; // @addr $86F190
    procedure DoOnStateStartCyclesReached; // @addr $86F1C8
    procedure DoOnStateFBEndCyclesReached; // @addr $86F200
    procedure DoAnimationAction(Item: TXAnimationCycleItem); // @addr $86F238
    function SelectCycle(Value: TXAnimationCycles): TXAnimationCycles; // @addr $86F378
    procedure SetFeedbackIndexCycle(Value: Integer); // @addr $86F470
    procedure ReleaseFeedbackAnimationCycles; // @addr $86F6E8
    procedure SetIndexCycle(Value: Integer); // @addr $86F4D0
    procedure ReleaseAnimationCycles; // @addr $86F694
    constructor Create; // @addr $86F530
    destructor Destroy; override; // @addr $86F5C4
    procedure Assign(Source: TXAnimationController); // @addr $86F5F4
    function GetCurrentAnimationCycles: TXAnimationCycles; // @addr $86F740
    function GetCurrentIndexCycle: Integer; // @addr $86F750
    function GetCurrentNumberCycle: Integer; // @addr $86F760
    procedure SetFrameAnimation(const Name: AnsiString; RandomFrame, ResetBlend: Boolean); overload; // @addr $86FCB0
    procedure SetFrameAnimation(Index: Integer; RandomFrame, ResetBlend: Boolean); overload; // @addr $86FCF0 @identity SetFrameAnimationByIndex
    procedure SetFBFrameAnimation(const Name: AnsiString); overload; // @addr $86FD08
    procedure SetFBFrameAnimation(Value: Integer); overload; // @addr $86FD30 @identity SetFBFrameAnimationByIndex
    procedure SwitchToFeedbackAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86F770
    procedure SwitchToFeedbackAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86F79C @identity SwitchToFeedbackAnimationCyclesByItem
    procedure SwitchToAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86FB08
    procedure SwitchToAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86FB34 @identity SwitchToAnimationCyclesByItem
    procedure SwitchToTreeAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86F894
    procedure SwitchToTreeAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation); overload; // @addr $86F8C8 @identity SwitchToTreeAnimationCyclesByItem
    procedure DoEndFrameReached(Sender: TObject); // @addr $86EF48
    procedure LoadFromBinStream(Stream: TStream); // @addr $86FD34
    procedure SaveToBinStream(Stream: TStream); // @addr $86FE70
    function GetCurrentAnimationCycleName: AnsiString; // @unbound
    procedure SwitchToFeedbackAnimationCycles(Index: Integer; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @unbound @identity SwitchToFeedbackAnimationCyclesByIndex
    procedure SwitchToTreeAnimationCycles(Index: Integer; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation); overload; // @unbound @identity SwitchToTreeAnimationCyclesByIndex
    procedure SwitchToAnimationCycles(Index: Integer; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); overload; // @unbound @identity SwitchToAnimationCyclesByIndex
  published
    property Enabled: Boolean read GetEnabled write SetEnabled;
    property States: TXAnimationControllerStates read Flags write Flags;
    property GameObject: TObject read Owner write SetGameObject;
    property AnimationCyclesList: TXAnimationCyclesList read CycleList write CycleList;
    property AnimationCycles: TXAnimationCycles read Current;
    property IndexCycle: Integer read CurrentIndex;
    property NumberCycle: Integer read CurrentNumber;
    property AnimationCycleName: AnsiString read GetAnimationCycleName;
    property AnimationCyclesMode: TXAnimationCyclesMode read CycleMode write SetAnimationCyclesMode;
    property FeedBackAnimationCycles: TXAnimationCycles read Blend;
    property FeedBackIndexCycle: Integer read BlendIndex;
    property FeedBackNumberCycle: Integer read BlendNumber;
    property FeedBackAnimationCycleName: AnsiString read GetFeedbackAnimationCycleName;
    property OnStateEndCyclesReached: AnsiString read FOnStateEndCyclesReached write SetOnStateEndCyclesReached;
    property OnStateStartCyclesReached: AnsiString read FOnStateStartCyclesReached write SetOnStateStartCyclesReached;
    property OnStateFBEndCyclesReached: AnsiString read FOnStateFBEndCyclesReached write SetOnStateFBEndCyclesReached;
    property CurrentAnimationCycles: TXAnimationCycles read GetCurrentAnimationCycles;
    property CurrentIndexCycle: Integer read GetCurrentIndexCycle;
    property CurrentNumberCycle: Integer read GetCurrentNumberCycle;
    property CurrentAnimationCycleName: AnsiString read GetCurrentAnimationCycleName;
    property OnEndFrameReached: TAnimationEndFrameReached read OnTransition write SetOnEndFrameReached;
  end;

const
  cTXAnimationCycleItemAction: array[TXAnimationCycleItemAction] of AnsiString = ('actAnimation', 'actTrackPoint', 'actTrackPointPreset', 'actExecuteState'); // @addr $8FAD60
  cTXAnimationCycleOptions: array[TXAnimationCycleOption] of AnsiString = ('acoSkipActions', 'acoRandomCycle', 'acoRandomFrame', 'acoSmoothAnimation'); // @addr $8FAD70
  cTXAnimationControllerSwitchAnimation: array[TXAnimationControllerSwitchAnimation] of AnsiString = ('acsaDefault', 'acsaFirst', 'acsaRandom'); // @addr $8FAD80 @indirect $8FCD28

function AnimationRandom: Single; overload; // @addr $86DF8C

function AnimationRandomHalf: Single; // @addr $86DFD4

function AnimationRandom(Limit: Integer): Integer; overload; // @addr $86E024 @identity AnimationRandomIndex

procedure AnimationSetRandomKey(Value: Integer); // @addr $86E040

function AnimationRandomKey: Integer; // @addr $86E054

implementation

uses OSWVectorFileObjects, XGameObject, XBaseActor, XLODProxyActor, XLODActor, XTrackPoint, XStateMachine, OSWApplicationFileIO, XMisc;

var
  AnimationSeed: Integer; // @addr $9052B4

{ @routine $86DF8C AnimationRandom }
function AnimationRandom: Single;
begin
  AnimationSeed := (Int64(AnimationSeed) * 9301 + 49297) mod 233280;
  Result := AnimationSeed / 233280;
end;
{ @end $86DF8C }

{ @routine $86DFD4 AnimationRandomHalf }
function AnimationRandomHalf: Single;
begin
  AnimationSeed := (Int64(AnimationSeed) * 9301 + 49297) mod 233280;
  Result := AnimationSeed / 233280 * 0.5;
end;
{ @end $86DFD4 }

{ @routine $86E024 AnimationRandomIndex }
function AnimationRandom(Limit: Integer): Integer; // @identity AnimationRandomIndex
begin
  Result := Round(AnimationRandom() * Limit);
end;
{ @end $86E024 }

{ @routine $86E040 AnimationSetRandomKey }
procedure AnimationSetRandomKey(Value: Integer);
begin
  AnimationSeed := Value mod 233280;
end;
{ @end $86E040 }

{ @routine $86E054 AnimationRandomKey }
function AnimationRandomKey: Integer;
begin
  Result := AnimationSeed;
end;
{ @end $86E054 }

{ @routine $86E05C TXAnimationCycleItem_Create }
constructor TXAnimationCycleItem.Create(AOwner: TXAnimationCycles);
begin
  inherited Create;
  Owner := AOwner;
  if Assigned(Owner) then FAnimationName := Format('AnimationCycle%d', [Owner.GetCount]);
  FNumberCycle := 1;
  AnimationIndex := -1;
  StateIndex := -1;
end;
{ @end $86E05C }

{ @routine $86E138 TXAnimationCycleItem_Destroy }
destructor TXAnimationCycleItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $86E138 }

{ @routine $86E160 TXAnimationCycleItem_SetNumberCycle }
procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer);
begin
  FNumberCycle := Value;
  if Assigned(Owner) then Owner.TotalCycles := -1;
end;
{ @end $86E160 }

{ @routine $86E174 TXAnimationCycleItem_SetAnimationName }
procedure TXAnimationCycleItem.SetAnimationName(const Value: AnsiString);
begin
  FAnimationName := Value;
  AnimationIndex := -1;
end;
{ @end $86E174 }

{ @routine $86E190 TXAnimationCycleItem_SetAction }
procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction);
begin
  FAction := Value;
  AnimationIndex := -1;
  if Assigned(Owner) then
  begin
    Owner.TotalCycles := -1;
    if Owner.CyclesList then FAction := actAnimation;
  end;
end;
{ @end $86E190 }

{ @routine $86E1B4 TXAnimationCycleItem_SetTrackPointPresetName }
procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: AnsiString);
begin
  FTrackPointPresetName := Value;
  CachedPreset := nil;
end;
{ @end $86E1B4 }

{ @routine $86E1CC TXAnimationCycleItem_GetTrackPointPreset }
function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset;
begin
  if not Assigned(CachedPreset) then
    if Assigned(Owner) then CachedPreset := Owner.CycleList.LibraryOwner.FTrackPointPresets.GetItemByName(FTrackPointPresetName)
    else if Self is TXAnimationCycles then
      CachedPreset := TXAnimationCycles(Self).CycleList.LibraryOwner.FTrackPointPresets.GetItemByName(FTrackPointPresetName);
  Result := CachedPreset;
end;
{ @end $86E1CC }

{ @routine $86E220 TXAnimationCycleItem_Assign }
procedure TXAnimationCycleItem.Assign(Source: TXAnimationCycleItem);
begin
  if Source is TXAnimationCycleItem then
    with TXAnimationCycleItem(Source) do
    begin
      Self.FAnimationName := AnimationName;
      Self.FNumberCycle := NumberCycle;
      Self.AnimationIndex := AnimationIndex;
      Self.FAction := Action;
      Self.TrackPointMoveStep := TrackPointMoveStep;
      Self.TrackPointTurnStep := TrackPointTurnStep;
      Self.TrackPointIdleName := TrackPointIdleName;
      Self.TrackPointMode := TrackPointMode;
      Self.ExecuteStateName := ExecuteStateName;
      if Assigned(Self.Owner) then Self.Owner.TotalCycles := -1;
    end;
end;
{ @end $86E220 }

{ @routine $86E284 TXAnimationCycleItem_LoadItemFromStruct }
procedure TXAnimationCycleItem.LoadItemFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    SetAction(TXAnimationCycleItemAction(GetEnumByName(cTXAnimationCycleItemAction, Node.ReadAsString('Action', ''), 0)));
    SetAnimationName(Node.ReadAsString('AnimationName', ''));
    SetNumberCycle(Node.ReadAsInteger('NumberCycle', 0));
    TrackPointMoveStep := Node.ReadAsSingle('TrackPointMoveStep', 0);
    TrackPointTurnStep := Node.ReadAsSingle('TrackPointTurnStep', 0);
    TrackPointIdleName := Node.ReadAsString('TrackPointIdleName', '');
    SetTrackPointPresetName(Node.ReadAsString('TrackPointPreset', ''));
    TrackPointMode := TXMovementMode(GetEnumByName(cMovementMode, Node.ReadAsString('TrackPointMode', ''), 0));
    ExecuteStateName := Node.ReadAsString('ExecuteStateName', '');
  end;
end;
{ @end $86E284 }

procedure TXAnimationCycleItem.SaveItemToStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsString('Action', cTXAnimationCycleItemAction[Action]);
  case Action of
    actAnimation:
      begin
        Node.WriteAsString('AnimationName', AnimationName);
        Node.WriteAsInteger('NumberCycle', NumberCycle);
      end;
    actTrackPoint, actTrackPointPreset:
      begin
        Node.WriteAsSingle('TrackPointMoveStep', TrackPointMoveStep);
        Node.WriteAsSingle('TrackPointTurnStep', TrackPointTurnStep);
        Node.WriteAsString('TrackPointIdleName', TrackPointIdleName);
        Node.WriteAsString('TrackPointMode', cMovementMode[TrackPointMode]);
        Node.WriteAsString('TrackPointPreset', TrackPointPresetName);
      end;
    actExecuteState: Node.WriteAsString('ExecuteStateName', ExecuteStateName);
  end;
end;

{ @routine $86E4B8 TXAnimationCycles_Create }
constructor TXAnimationCycles.Create(AList: TXAnimationCyclesList);
begin
  Items := TPersistentObjectList.Create;
  CycleList := AList;
  Options := [acoSkipActions, acoSmoothAnimation];
  Name := '';
  inherited Create(nil);
end;
{ @end $86E4B8 }

{ @routine $86E51C TXAnimationCycles_Destroy }
destructor TXAnimationCycles.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $86E51C }

{ @routine $86E550 TXAnimationCycles_SetName }
procedure TXAnimationCycles.SetName(const Value: AnsiString);
begin
  CycleList.ChangeName(Index, Value);
end;
{ @end $86E550 }

procedure TXAnimationCycles.SetIsCyclesList(Value: Boolean);
var
  I: Integer;
begin
  CyclesList := Value;
  if Value then
  begin
    SetAction(actAnimation);
    for I := 0 to GetCount - 1 do
      GetItems(I).SetAction(actAnimation);
  end;
end;

{ @routine $86E560 TXAnimationCycles_GetItems }
function TXAnimationCycles.GetItems(ItemIndex: Integer): TXAnimationCycleItem;
begin
  if (ItemIndex >= 0) and (ItemIndex < GetCount) then Result := TXAnimationCycleItem(Items[ItemIndex])
  else Result := nil;
end;
{ @end $86E560 }

{ @routine $86E588 TXAnimationCycles_SetNames }
procedure TXAnimationCycles.SetNames(const AFrom, AName: AnsiString);
begin
  Name := AName;
  FromName := AFrom;
  if SameText(AFrom, AName) then FAnimationName := AName
  else FAnimationName := AFrom + '<->' + AName;
end;
{ @end $86E588 }

{ @routine $86E5E4 TXAnimationCycles_GetCount }
function TXAnimationCycles.GetCount: Integer;
begin
  Result := Items.Count;
end;
{ @end $86E5E4 }

{ @routine $86E5EC TXAnimationCycles_GetTotalCycles }
function TXAnimationCycles.GetTotalCycles: Integer;
var I: Integer;
begin
  if TotalCycles < 0 then
  begin
    TotalCycles := 0;
    for I := GetCount - 1 downto 0 do
      if GetItems(I).Action = actAnimation then TotalCycles := TotalCycles + GetItems(I).NumberCycle;
  end;
  Result := TotalCycles;
end;
{ @end $86E5EC }

{ @routine $86E634 TXAnimationCycles_Add }
function TXAnimationCycles.Add(ItemIndex: Integer): TXAnimationCycleItem;
begin
  TotalCycles := -1;
  Result := TXAnimationCycleItem.Create(Self);
  if (ItemIndex >= 0) and (ItemIndex <= GetCount) then Items.Insert(ItemIndex, Result)
  else Items.Add(Result);
end;
{ @end $86E634 }

function TXAnimationCycles.FindAnimationName(const Name: AnsiString): TXAnimationCycleItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetCount - 1 do
    if CompareText(GetItems(I).AnimationName, Name) = 0 then
    begin
      Result := GetItems(I);
      Break;
    end;
end;

{ @routine $86E680 TXAnimationCycles_FindAnimationIndexByCycleIndex }
function TXAnimationCycles.FindAnimationIndexByCycleIndex(var Cycle: Integer): Integer;
var I, N: Integer; Item: TXAnimationCycleItem;
begin
  N := AnimationRandom(GetTotalCycles) + 1;
  for Result := 0 to GetCount - 1 do
  begin
    Item := GetItems(Result);
    if Item.Action <> actAnimation then Continue;
    N := N - Item.NumberCycle;
    if N <= 0 then
    begin
      Cycle := Item.NumberCycle + N;
      Exit;
    end;
  end;
  Cycle := 1;
  Result := 0;
end;
{ @end $86E680 }

{ @routine $86E6E4 TXAnimationCycles_LoadFromStruct }
procedure TXAnimationCycles.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  Clear;
  if Assigned(Node) then
  begin
    CyclesList := Node.ReadAsBoolean('CyclesList', False);
    if CyclesList then
    begin
      Options := [];
      FAction := actAnimation;
    end
    else
    begin
      Node.ReadAsEnumerate('Options', cTXAnimationCycleOptions, Options, SizeOf(Options));
      inherited LoadItemFromStruct(Node.GetChild('global'));
    end;
    Node := Node.GetChild('items');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do Add(-1).LoadItemFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $86E6E4 }

procedure TXAnimationCycles.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node <> nil then
  begin
    Node.WriteAsBoolean('CyclesList', CyclesList);
    if not CyclesList then
    begin
      Node.WriteAsEnumerate('Options', cTXAnimationCycleOptions, Options, SizeOf(Options));
      if Action <> actAnimation then SaveItemToStruct(Node.AddChild('global'));
    end;
    Node := Node.AddChild('items');
    for I := 0 to GetCount - 1 do
      GetItems(I).SaveItemToStruct(Node.AddChild('*'));
  end;
end;

procedure TXAnimationCycles.Swap(First, Second: Integer);
begin
  if (First >= 0) and (First < GetCount) and (Second >= 0) and (Second < GetCount) then
    Items.Exchange(First, Second);
end;

function TXAnimationCycles.IndexOf(Item: TXAnimationCycleItem): Integer; // @identity IndexOfItem
begin
  Result := Items.IndexOf(Item);
end;

function TXAnimationCycles.IndexOf(const Name: AnsiString): Integer;
begin
  for Result := GetCount - 1 downto 0 do
    if SameText(GetItems(Result).AnimationName, Name) then Exit;
  Result := -1;
end;

procedure TXAnimationCycles.Remove(Item: TXAnimationCycleItem);
begin
  Delete(IndexOf(Item));
end;

{ @routine $86E7DC TXAnimationCycles_Clear }
procedure TXAnimationCycles.Clear;
begin
  Options := [acoSkipActions];
  SetAction(actAnimation);
  Items.Clean;
end;
{ @end $86E7DC }

procedure TXAnimationCycles.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then Items.DeleteAndFree(Index);
end;

{ @routine $86E800 TXAnimationCyclesList_GetAnimationCycles }
function TXAnimationCyclesList.GetAnimationCycles(Index: Integer): TXAnimationCycles;
begin
  if (Index >= 0) and (Index < Count) then Result := Cycles[Index,Index] else Result := nil;
end;
{ @end $86E800 }

{ @routine $86E828 TXAnimationCyclesList_GetAnimationSwitches }
function TXAnimationCyclesList.GetAnimationSwitches(FromIndex, ToIndex: Integer): TXAnimationCycles;
begin
  if (FromIndex >= 0) and (FromIndex < Count) and (ToIndex >= 0) and (ToIndex < Count) then
    Result := Cycles[FromIndex,ToIndex]
  else Result := nil;
end;
{ @end $86E828 }

{ @routine $86E860 TXAnimationCyclesList_Create }
constructor TXAnimationCyclesList.Create;
begin
  Cycles := nil;
  Names := TStringList.Create;
  Names.CaseSensitive := False;
  Names.Sorted := True;
  Names.Duplicates := dupAccept;
  NamesDirty := True;
end;
{ @end $86E860 }

{ @routine $86E8CC TXAnimationCyclesList_Destroy }
destructor TXAnimationCyclesList.Destroy;
begin
  Clear;
  Cycles := nil;
  Names.Free;
  inherited Destroy;
end;
{ @end $86E8CC }

procedure TXAnimationCyclesList.Assign(Source: TXAnimationCyclesList);
var
  I: Integer;
begin
  if Source <> nil then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do
      Add.Assign(Source.GetAnimationCycles(I));
  end;
end;

{ @routine $86E910 TXAnimationCyclesList_Add }
function TXAnimationCyclesList.Add: TXAnimationCycles;
begin
  NamesDirty := True;
  SetLength(Cycles, Count + 1, Count + 1);
  Result := TXAnimationCycles.Create(Self);
  Result.Index := Count - 1;
  Cycles[Result.Index,Result.Index] := Result;
  Result.SetName(Format('Name%d', [Count - 1]));
end;
{ @end $86E910 }

{ @routine $86E9E4 TXAnimationCyclesList_GetOrCreateSwitcher }
function TXAnimationCyclesList.GetOrCreateSwitcher(const FromName, ToName: AnsiString): TXAnimationCycles;
var FromIndex, ToIndex: Integer;
begin
  if (FromName = '') or SameText(ToName, FromName) then
  begin
    Result := FindAnimationCycles(ToName);
    if not Assigned(Result) then
    begin
      Result := Add;
      Result.SetName(ToName);
    end;
  end
  else
  begin
    FromIndex := FindIndex(FromName);
    ToIndex := FindIndex(ToName);
    if FromIndex < 0 then
    begin
      Result := Add;
      Result.SetName(FromName);
      FromIndex := Result.Index;
    end;
    if ToIndex < 0 then
    begin
      Result := Add;
      Result.SetName(ToName);
      ToIndex := Result.Index;
    end;
    if not Assigned(Cycles[FromIndex,ToIndex]) then
    begin
      Cycles[FromIndex,ToIndex] := TXAnimationCycles.Create(Self);
      Cycles[FromIndex,ToIndex].Index := ToIndex;
      Cycles[FromIndex,ToIndex].SetNames(FromName, ToName);
    end;
    Result := Cycles[FromIndex,ToIndex];
  end;
end;
{ @end $86E9E4 }

procedure TXAnimationCyclesList.Delete(Index: Integer);
var
  I, J: Integer;
begin
  if (Index >= 0) and (Index < Count) then
  begin
    NamesDirty := True;
    for J := 0 to Count - 1 do
    begin
      Cycles[Index,J].Free;
      for I := Index to Count - 2 do Cycles[I,J] := Cycles[I + 1,J];
    end;
    for I := 0 to Count - 2 do
    begin
      Cycles[I,Index].Free;
      for J := Index to Count - 2 do
      begin
        Cycles[I,J] := Cycles[I,J + 1];
        if Assigned(Cycles[I,J]) then Cycles[I,J].Index := J;
      end;
    end;
    SetLength(Cycles, Count - 1, Count - 1);
  end;
end;

procedure TXAnimationCyclesList.Delete(Item: TXAnimationCycles); // @identity DeleteItem
var
  I: Integer;
begin
  if Item = nil then Exit;
  for I := Count - 1 downto 0 do
    if Cycles[I,Item.Index] = Item then
    begin
      Cycles[I,Item.Index] := nil;
      if GetAnimationCycles(Item.Index) = nil then Delete(Item.Index);
      Item.Free;
      Exit;
    end;
end;

{ @routine $86EAD0 TXAnimationCyclesList_Count }
function TXAnimationCyclesList.Count: Integer;
begin
  Result := Length(Cycles);
end;
{ @end $86EAD0 }

{ @routine $86EADC TXAnimationCyclesList_Clear }
procedure TXAnimationCyclesList.Clear;
var I, J: Integer;
begin
  for I := Count - 1 downto 0 do
    for J := Count - 1 downto 0 do Cycles[I,J].Free;
  Cycles := nil;
  Names.Clear;
  NamesDirty := True;
end;
{ @end $86EADC }

{ @routine $86EB38 TXAnimationCyclesList_FindAnimationCycles }
function TXAnimationCyclesList.FindAnimationCycles(const Value: AnsiString): TXAnimationCycles;
var I: Integer;
begin
  I := FindIndex(Value);
  if I < 0 then Result := nil else Result := GetAnimationCycles(I);
end;
{ @end $86EB38 }

{ @routine $86EB58 TXAnimationCyclesList_FindIndex }
{$IFDEF FPC}
function AnimHashAsciiLower(const S: AnsiString): Cardinal; inline;
var
  I, Len: Integer;
  C: Byte;
begin
  Result := 2166136261;
  Len := Length(S);
  for I := 1 to Len do
  begin
    C := Byte(S[I]);
    if (C >= Ord('A')) and (C <= Ord('Z')) then
      C := C or 32;
    Result := (Result xor C) * 16777619;
  end;
end;

function AnimSameAsciiText(const A, B: AnsiString): Boolean; inline;
var
  I, Len: Integer;
  CA, CB: Byte;
begin
  Len := Length(A);
  if Len <> Length(B) then
  begin
    Result := False;
    Exit;
  end;
  for I := 1 to Len do
  begin
    CA := Byte(A[I]);
    CB := Byte(B[I]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then CA := CA or 32;
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then CB := CB or 32;
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;
{$ENDIF}

function TXAnimationCyclesList.FindIndex(const Value: AnsiString): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  Mask, Slot, Idx, Probe: Integer;
  Cyc: TXAnimationCycles;
  {$ENDIF}
begin
  if Value = '' then Result := -1
  else
  begin
    if NamesDirty then DoRefreshBinTree;
    {$IFDEF FPC}
    Mask := FNameHashMask;
    if Mask > 0 then
    begin
      Slot := Integer(AnimHashAsciiLower(Value) and Cardinal(Mask));
      for Probe := 0 to Mask do
      begin
        Idx := FNameHashSlots[Slot];
        if Idx < 0 then
        begin
          Result := -1;
          Exit;
        end;
        Cyc := GetAnimationCycles(Idx);
        if (Cyc <> nil) and AnimSameAsciiText(Cyc.Name, Value) then
        begin
          Result := Idx;
          Exit;
        end;
        Slot := (Slot + 1) and Mask;
      end;
      Result := -1;
      Exit;
    end;
    {$ENDIF}
    I := Names.IndexOf(Value);
    if I < 0 then Result := -1 else Result := PtrInt(Names.Objects[I]);
  end;
end;
{ @end $86EB58 }

procedure TXAnimationCyclesList.SaveToBinStream(Stream: TStream);
var
  I, J, N, Number: Integer;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do
    begin
      SaveStrStream(Stream, GetAnimationCycles(I).Name);
      N := GetAnimationCycles(I).GetCount;
      Stream.Write(N, SizeOf(N));
      for J := 0 to GetAnimationCycles(I).GetCount - 1 do
      begin
        SaveStrStream(Stream, GetAnimationCycles(I).GetItems(J).AnimationName);
        Number := GetAnimationCycles(I).GetItems(J).NumberCycle;
        Stream.Write(Number, SizeOf(Number));
      end;
    end;
  end;
end;

procedure TXAnimationCyclesList.LoadFromBinStream(Stream: TStream);
var
  I, J, Groups, Number, Entries: Integer;
  Group: TXAnimationCycles;
  Item: TXAnimationCycleItem;
begin
  if Stream = nil then Exit;
  Clear;
  Stream.Read(Groups, SizeOf(Groups));
  for I := 0 to Groups - 1 do
  begin
    Group := Add;
    Group.SetName(LoadStrStream(Stream));
    Stream.Read(Entries, SizeOf(Entries));
    for J := 0 to Entries - 1 do
    begin
      Item := Group.Add(-1);
      Item.SetAnimationName(LoadStrStream(Stream));
      Stream.Read(Number, SizeOf(Number));
      Item.SetNumberCycle(Number);
      Item.AnimationIndex := -1;
    end;
  end;
end;

{ @routine $86EB98 TXAnimationCyclesList_LoadFromFile }
procedure TXAnimationCyclesList.LoadFromFile(const Path: AnsiString);
var Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    FileName := Path;
    Parser.LoadFromFile(Path);
    LoadFromStruct(Parser.GetSection(0));
  finally
    Parser.Free;
  end;
end;
{ @end $86EB98 }

procedure TXAnimationCyclesList.SaveToFile(const Path: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    FileName := ApplicationRelFilePath(Path);
    SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(Path);
  finally
    Parser.Free;
  end;
end;

{ @routine $86EC08 TXAnimationCyclesList_DoRefreshBinTree }
procedure TXAnimationCyclesList.DoRefreshBinTree;
var
  I: Integer;
  {$IFDEF FPC}
  Cnt, Cap, Slot, Probe: Integer;
  Cyc: TXAnimationCycles;
  {$ENDIF}
begin
  Names.BeginUpdate;
  Names.Clear;
  for I := Count - 1 downto 0 do Names.AddObject(GetAnimationCycles(I).Name, TObject(PtrInt(I)));
  Names.EndUpdate;
  {$IFDEF FPC}
  Cnt := Count;
  if Cnt <= 0 then
  begin
    SetLength(FNameHashSlots, 0);
    FNameHashMask := 0;
  end
  else
  begin
    Cap := 16;
    while Cap < Cnt * 2 do
      Cap := Cap shl 1;
    SetLength(FNameHashSlots, Cap);
    FillChar(FNameHashSlots[0], Cap * SizeOf(Integer), $FF);
    FNameHashMask := Cap - 1;
    for I := 0 to Cnt - 1 do
    begin
      Cyc := GetAnimationCycles(I);
      if (Cyc <> nil) and (Cyc.Name <> '') then
      begin
        Slot := Integer(AnimHashAsciiLower(Cyc.Name) and Cardinal(FNameHashMask));
        for Probe := 0 to FNameHashMask do
        begin
          if FNameHashSlots[Slot] < 0 then
          begin
            FNameHashSlots[Slot] := I;
            Break;
          end;
          Slot := (Slot + 1) and FNameHashMask;
        end;
      end;
    end;
  end;
  {$ENDIF}
  NamesDirty := False;
end;
{ @end $86EC08 }

procedure TXAnimationCyclesList.RefreshBinTree;
begin
  NamesDirty := True;
end;

procedure TXAnimationCyclesList.SwapIndices(First, Second: Integer);
var
  I, J: Integer;
  Temp: TXAnimationCycles;
begin
  if (First >= 0) and (First < Count) and (Second >= 0) and (Second < Count) then
  begin
    NamesDirty := True;
    for I := 0 to Count - 1 do
    begin
      Temp := Cycles[First,I];
      Cycles[First,I] := Cycles[Second,I];
      Cycles[Second,I] := Temp;
    end;
    for J := 0 to Count - 1 do
    begin
      Temp := Cycles[J,First];
      Cycles[J,First] := Cycles[J,Second];
      Cycles[J,Second] := Temp;
      if Assigned(Cycles[J,First]) then Cycles[J,First].Index := First;
      if Assigned(Cycles[J,Second]) then Cycles[J,Second].Index := Second;
    end;
  end;
end;

{ @routine $86EC58 TXAnimationCyclesList_ChangeName }
procedure TXAnimationCyclesList.ChangeName(Index: Integer; const Value: AnsiString);
var I: Integer;
begin
  if (Index >= 0) and (Index < Count) then
    for I := 0 to Count - 1 do
    begin
      if Assigned(Cycles[Index,I]) then Cycles[Index,I].SetNames(Value, Cycles[Index,I].Name);
      if Assigned(Cycles[I,Index]) then Cycles[I,Index].SetNames(Cycles[Index,I].FromName, Value);
    end;
  NamesDirty := True;
end;
{ @end $86EC58 }

{ @routine $86ECD4 TXAnimationCyclesList_LoadFromStruct }
procedure TXAnimationCyclesList.LoadFromStruct(Node: TOSWParserStruct);
var
  Name, FromName: AnsiString;
  I: Integer;
  Child: TOSWParserStruct;
  Item: TXAnimationCycles;
begin
  if Assigned(Node) then
  begin
    Clear;
    for I := 0 to Node.GetCount - 1 do
    begin
      Child := Node.GetChildByIndex(I);
      FromName := Child.ReadAsString('From', '');
      Name := Child.ReadAsString('Name', '');
      Item := GetOrCreateSwitcher(FromName, Name);
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  end;
end;
{ @end $86ECD4 }

procedure TXAnimationCyclesList.SaveToStruct(Node: TOSWParserStruct);
var
  I, J: Integer;
  Item: TXAnimationCycles;
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
    for J := 0 to Count - 1 do
    begin
      Item := Cycles[I,J];
      if Assigned(Item) and ((Item.GetCount > 0) or (Item.Action <> actAnimation)) then
      begin
        Child := Node.AddChild('*');
        Child.WriteAsString('Name', Item.Name);
        Child.WriteAsString('From', Item.FromName);
        Item.SaveToStruct(Child);
      end;
    end;
end;

{ @routine $86EDB8 TXAnimationController_SetGameObject }
procedure TXAnimationController.SetGameObject(Value: TObject);
begin
  if Assigned(Owner) then TXGameObject(Owner).OnAnimationEndFrame := nil;
  Owner := Value;
  SetOnEndFrameReached(OnTransition);
end;
{ @end $86EDB8 }

{ @routine $86EDE0 TXAnimationController_SetOnEndFrameReached }
procedure TXAnimationController.SetOnEndFrameReached(const Value: TAnimationEndFrameReached);
begin
  OnTransition := Value;
  if Assigned(Owner) then
    if Assigned(OnTransition) then TXGameObject(Owner).OnAnimationEndFrame := EndFrameReached
    else TXGameObject(Owner).OnAnimationEndFrame := DoEndFrameReached;
end;
{ @end $86EDE0 }

{ @routine $86EE24 TXAnimationController_GetEnabled }
function TXAnimationController.GetEnabled: Boolean;
begin
  Result := acsEnabled in Flags;
end;
{ @end $86EE24 }

{ @routine $86EE2C TXAnimationController_SetEnabled }
procedure TXAnimationController.SetEnabled(Enabled: Boolean);
begin
  if Enabled then Include(Flags, acsEnabled) else Exclude(Flags, acsEnabled);
end;
{ @end $86EE2C }

{ @routine $86EE40 TXAnimationController_GetAnimationCycleName }
function TXAnimationController.GetAnimationCycleName: AnsiString;
begin
  if Assigned(Current) then Result := Current.Name else Result := '';
end;
{ @end $86EE40 }

{ @routine $86EE68 TXAnimationController_GetFrameAnimationIndex }
function TXAnimationController.GetFrameAnimationIndex: Integer;
begin
  Result := Current.GetItems(CurrentIndex).AnimationIndex;
  if Result = -1 then
  begin
    Current.GetItems(CurrentIndex).AnimationIndex := TXGameObject(Owner).GetLODActor.Animations.FindIndex(Current.GetItems(CurrentIndex).AnimationName);
    Result := Current.GetItems(CurrentIndex).AnimationIndex;
  end;
end;
{ @end $86EE68 }

{ @routine $86EEC4 TXAnimationController_GetFBFrameAnimationIndex }
function TXAnimationController.GetFBFrameAnimationIndex: Integer;
begin
  Result := Blend.GetItems(BlendIndex).AnimationIndex;
  if Result = -1 then
  begin
    Blend.GetItems(BlendIndex).AnimationIndex := TXGameObject(Owner).GetLODActor.Animations.FindIndex(Blend.GetItems(BlendIndex).AnimationName);
    Result := Blend.GetItems(BlendIndex).AnimationIndex;
  end;
end;
{ @end $86EEC4 }

{ @routine $86EF20 TXAnimationController_EndFrameReached }
procedure TXAnimationController.EndFrameReached(Sender: TObject);
var Handled: Boolean;
begin
  Handled := False;
  OnTransition(Sender, Handled);
  if not Handled then DoEndFrameReached(Sender);
end;
{ @end $86EF20 }

{ @routine $86EF48 TXAnimationController_DoEndFrameReached }
procedure TXAnimationController.DoEndFrameReached(Sender: TObject);
var Previous, Index: Integer;
begin
  if (acsEnabled in Flags) and (CycleMode <> acmNone) then
    if Assigned(Blend) then
    begin
      if Assigned(Blend.GetItems(BlendIndex)) then
      begin
        Inc(BlendNumber);
        if BlendNumber > Blend.GetItems(BlendIndex).NumberCycle then
        begin
          BlendNumber := 1;
          SetFeedbackIndexCycle(BlendIndex + 1);
        end;
      end;
      if Blend.GetCount - 1 < BlendIndex then
      begin
        ReleaseFeedbackAnimationCycles;
        DoOnStateFBEndCyclesReached;
        if Assigned(Current) then
        begin
          DoAnimationAction(Current);
          if Assigned(Current) then
          begin
            SetIndexCycle(CurrentIndex);
            if Assigned(Current.GetItems(CurrentIndex)) then
              TXGameObject(Owner).SwitchToFrameAnimation(GetFrameAnimationIndex, acsRandomFrame in Flags, False)
            else ReleaseAnimationCycles;
          end;
        end;
        if TXGameObject(Owner).FActor.FMasterObject.FSpatialData = TXGameObject(Owner).FActor then
          with TXGameObject(Owner).FActor do
          begin
            FMasterObject.StartFrameBlend := FStartFrame;
            FMasterObject.EndFrameBlend := FEndFrame;
            FMasterObject.CurrentFrameBlend := FTransitionFrame;
            FMasterObject.DirectStartFrame := AnimationStartFrame;
            FMasterObject.DirectEndFrame := AnimationEndFrame;
            FMasterObject.DirectCurrentFrame := FCurrentFrame;
          end;
      end
      else TXGameObject(Owner).SwitchToFrameAnimation(GetFBFrameAnimationIndex, False, False);
    end
    else if Assigned(Current) then
    begin
      Previous := CurrentIndex;
      if Assigned(Current.GetItems(CurrentIndex)) then
      begin
        Inc(CurrentNumber);
        if CurrentNumber > Current.GetItems(CurrentIndex).NumberCycle then
        begin
          CurrentNumber := 1;
          SetIndexCycle(CurrentIndex + 1);
        end;
      end;
      if Current.GetCount - 1 < CurrentIndex then
      begin
        DoOnStateEndCyclesReached;
        if CycleMode = acmPlayOnce then
        begin
          SetAnimationCyclesMode(acmNone);
          CurrentIndex := Previous;
          TXGameObject(Owner).FActor.FCurrentFrame := TXGameObject(Owner).FActor.AnimationEndFrame;
          TXGameObject(Owner).FActor.SyncMode;
          Exit;
        end;
        SetIndexCycle(0);
      end;
      Index := GetFrameAnimationIndex;
      if Index <> TXGameObject(Owner).FActor.CurrentAnimationIndex then
        TXGameObject(Owner).SwitchToFrameAnimation(Index, False, False);
      if (CurrentNumber = 1) and (CurrentIndex = 0) then DoOnStateStartCyclesReached;
    end;
end;
{ @end $86EF48 }

{ @routine $86F168 TXAnimationController_SetAnimationCyclesMode }
procedure TXAnimationController.SetAnimationCyclesMode(Value: TXAnimationCyclesMode);
begin
  CycleMode := Value;
  if Assigned(Owner) then
    if CycleMode = acmNone then TXGameObject(Owner).SetAnimationMode(aamNone) else TXGameObject(Owner).SetAnimationMode(aamLoop);
end;
{ @end $86F168 }

{ @routine $86F190 TXAnimationController_DoOnStateEndCyclesReached }
procedure TXAnimationController.DoOnStateEndCyclesReached;
begin
  if FOnStateEndCyclesReached <> '' then
  begin
    if EndStateIndex < 0 then EndStateIndex := TXGameObject(Owner).FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateEndCyclesReached);
    TXGameObject(Owner).ExecuteStateByIndex(EndStateIndex);
  end;
end;
{ @end $86F190 }

{ @routine $86F1C8 TXAnimationController_DoOnStateStartCyclesReached }
procedure TXAnimationController.DoOnStateStartCyclesReached;
begin
  if FOnStateStartCyclesReached <> '' then
  begin
    if StartStateIndex < 0 then StartStateIndex := TXGameObject(Owner).FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateStartCyclesReached);
    TXGameObject(Owner).ExecuteStateByIndex(StartStateIndex);
  end;
end;
{ @end $86F1C8 }

{ @routine $86F200 TXAnimationController_DoOnStateFBEndCyclesReached }
procedure TXAnimationController.DoOnStateFBEndCyclesReached;
begin
  if FOnStateFBEndCyclesReached <> '' then
  begin
    if BlendEndStateIndex < 0 then BlendEndStateIndex := TXGameObject(Owner).FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateFBEndCyclesReached);
    TXGameObject(Owner).ExecuteStateByIndex(BlendEndStateIndex);
  end;
end;
{ @end $86F200 }

{ @routine $86F238 TXAnimationController_DoAnimationAction }
procedure TXAnimationController.DoAnimationAction(Item: TXAnimationCycleItem);
var Machine: TXStateMachine;
begin
  if Item.Action = actTrackPointPreset then
    with TXGameObject(Owner).FMoveData do
    begin
      FMoveAnimation := '';
      FStopAnimation := '';
      SetMoveStep(Item.TrackPointMoveStep);
      FTurnSpeed := Item.TrackPointTurnStep;
      FStopAnimation := Item.TrackPointIdleName;
      SetNewPreset(Item.GetTrackPointPreset);
      SetMovementMode(mmDoTrackOnce);
    end
  else if Item.Action = actTrackPoint then
    with TXGameObject(Owner).FMoveData do
    begin
      FMoveAnimation := '';
      FStopAnimation := '';
      SetMoveStep(Item.TrackPointMoveStep);
      FTurnSpeed := Item.TrackPointTurnStep;
      SetMovementMode(Item.TrackPointMode);
      FStopAnimation := Item.TrackPointIdleName;
      SetCurrentPreset(nil);
    end
  else if Item.Action = actExecuteState then
  begin
    Machine := TXGameObject(Owner).FObjectData.FStateMachine.FStateMachine;
    if Item.StateIndex < 0 then Item.StateIndex := Machine.IndexOfState(Item.ExecuteStateName)
    else if not SameText(Item.ExecuteStateName, Machine.StateNameByIndex(Item.StateIndex)) then
      Item.StateIndex := Machine.IndexOfState(Item.ExecuteStateName);
    TXGameObject(Owner).ExecuteStateByIndex(Item.StateIndex);
  end;
end;
{ @end $86F238 }

{ @routine $86F378 TXAnimationController_SelectCycle }
function TXAnimationController.SelectCycle(Value: TXAnimationCycles): TXAnimationCycles;
var Item: TXAnimationCycleItem;
begin
  Result := Value;
  if Assigned(Value) and Value.CyclesList then
  begin
    Item := Value.GetItems(System.Trunc((Value.GetCount - 0.1) * AnimationRandom));
    if not Assigned(Item) then Result := nil else Result := CycleList.FindAnimationCycles(Item.AnimationName);
    if Assigned(Result) and Result.CyclesList then Result := SelectCycle(Result);
  end;
end;
{ @end $86F378 }

{ @routine $86F3F8 TXAnimationController_SetOnStateEndCyclesReached }
procedure TXAnimationController.SetOnStateEndCyclesReached(const State: AnsiString);
begin
  if not SameText(State, FOnStateEndCyclesReached) then
  begin
    FOnStateEndCyclesReached := State;
    EndStateIndex := -1;
  end;
end;
{ @end $86F3F8 }

{ @routine $86F420 TXAnimationController_SetOnStateStartCyclesReached }
procedure TXAnimationController.SetOnStateStartCyclesReached(const State: AnsiString);
begin
  if not SameText(State, FOnStateStartCyclesReached) then
  begin
    FOnStateStartCyclesReached := State;
    StartStateIndex := -1;
  end;
end;
{ @end $86F420 }

{ @routine $86F448 TXAnimationController_SetOnStateFBEndCyclesReached }
procedure TXAnimationController.SetOnStateFBEndCyclesReached(const State: AnsiString);
begin
  if not SameText(State, FOnStateFBEndCyclesReached) then
  begin
    FOnStateFBEndCyclesReached := State;
    BlendEndStateIndex := -1;
  end;
end;
{ @end $86F448 }

{ @routine $86F470 TXAnimationController_SetFeedbackIndexCycle }
procedure TXAnimationController.SetFeedbackIndexCycle(Value: Integer);
var I: Integer;
begin
  if Assigned(Blend) then
  begin
    for I := Value to Blend.GetCount - 1 do
      if Blend.GetItems(I).Action = actAnimation then
      begin
        BlendIndex := I;
        Exit;
      end
      else DoAnimationAction(Blend.GetItems(I));
    BlendIndex := Blend.GetCount;
  end
  else BlendIndex := Value;
end;
{ @end $86F470 }

{ @routine $86F4D0 TXAnimationController_SetIndexCycle }
procedure TXAnimationController.SetIndexCycle(Value: Integer);
var I: Integer;
begin
  if Assigned(Current) then
  begin
    for I := Value to Current.GetCount - 1 do
      if Current.GetItems(I).Action = actAnimation then
      begin
        CurrentIndex := I;
        Exit;
      end
      else DoAnimationAction(Current.GetItems(I));
    CurrentIndex := Current.GetCount;
  end
  else CurrentIndex := Value;
end;
{ @end $86F4D0 }

{ @routine $86F530 TXAnimationController_Create }
constructor TXAnimationController.Create;
begin
  Flags := [];
  Owner := nil;
  CycleList := nil;
  Current := nil;
  CurrentIndex := 0;
  CurrentNumber := 0;
  CycleMode := acmLoop;
  FOnStateEndCyclesReached := '';
  FOnStateStartCyclesReached := '';
  Blend := nil;
  BlendIndex := 0;
  BlendNumber := 0;
  FOnStateFBEndCyclesReached := '';
  EndStateIndex := -1;
  StartStateIndex := -1;
  BlendEndStateIndex := -1;
end;
{ @end $86F530 }

{ @routine $86F5C4 TXAnimationController_Destroy }
destructor TXAnimationController.Destroy;
begin
  SetGameObject(nil);
  inherited Destroy;
end;
{ @end $86F5C4 }

{ @routine $86F5F4 TXAnimationController_Assign }
procedure TXAnimationController.Assign(Source: TXAnimationController);
begin
  if Assigned(Source) then
  begin
    Flags := Source.Flags;
    CycleList := Source.CycleList;
    Current := Source.Current;
    CurrentIndex := Source.CurrentIndex;
    CurrentNumber := Source.CurrentNumber;
    CycleMode := Source.CycleMode;
    FOnStateEndCyclesReached := Source.FOnStateEndCyclesReached;
    FOnStateStartCyclesReached := Source.FOnStateStartCyclesReached;
    Blend := Source.Blend;
    BlendIndex := Source.BlendIndex;
    BlendNumber := Source.BlendNumber;
    FOnStateFBEndCyclesReached := Source.FOnStateFBEndCyclesReached;
    EndStateIndex := Source.EndStateIndex;
    StartStateIndex := Source.StartStateIndex;
    BlendEndStateIndex := Source.BlendEndStateIndex;
  end;
end;
{ @end $86F5F4 }

{ @routine $86F66C TXAnimationController_GetFeedbackAnimationCycleName }
function TXAnimationController.GetFeedbackAnimationCycleName: AnsiString;
begin
  if Assigned(Blend) then Result := Blend.Name else Result := '';
end;
{ @end $86F66C }

{ @routine $86F694 TXAnimationController_ReleaseAnimationCycles }
procedure TXAnimationController.ReleaseAnimationCycles;
var Cycles: TXAnimationCycles; First, Last, I: Integer;
begin
  Cycles := Current;
  Current := nil;
  if Assigned(Cycles) then
  begin
    First := CurrentIndex;
    CurrentIndex := 0;
    if (acoSkipActions in Cycles.Options) = False then
    begin
      Last := Cycles.GetCount - 1;
      for I := First to Last do DoAnimationAction(Cycles.GetItems(I));
    end;
  end;
end;
{ @end $86F694 }

{ @routine $86F6E8 TXAnimationController_ReleaseFeedbackAnimationCycles }
procedure TXAnimationController.ReleaseFeedbackAnimationCycles;
var Cycles: TXAnimationCycles; First, Last, I: Integer;
begin
  TransitionIndex := -1;
  Cycles := Blend;
  Blend := nil;
  if Assigned(Cycles) then
  begin
    First := BlendIndex;
    BlendIndex := 0;
    if (acoSkipActions in Cycles.Options) = False then
    begin
      Last := Cycles.GetCount - 1;
      for I := First to Last do DoAnimationAction(Cycles.GetItems(I));
    end;
  end;
end;
{ @end $86F6E8 }

{ @routine $86F740 TXAnimationController_GetCurrentAnimationCycles }
function TXAnimationController.GetCurrentAnimationCycles: TXAnimationCycles;
begin
  if Assigned(Blend) then Result := Blend else Result := Current;
end;
{ @end $86F740 }

{ @routine $86F750 TXAnimationController_GetCurrentIndexCycle }
function TXAnimationController.GetCurrentIndexCycle: Integer;
begin
  if Assigned(Blend) then Result := BlendIndex else Result := CurrentIndex;
end;
{ @end $86F750 }

{ @routine $86F760 TXAnimationController_GetCurrentNumberCycle }
function TXAnimationController.GetCurrentNumberCycle: Integer;
begin
  if Assigned(Blend) then Result := BlendNumber else Result := CurrentNumber;
end;
{ @end $86F760 }

function TXAnimationController.GetCurrentAnimationCycleName: AnsiString;
begin
  if Assigned(Blend) then Result := Blend.Name
  else if Assigned(Current) then Result := Current.Name
  else Result := '';
end;

{ @routine $86F770 TXAnimationController_SwitchToFeedbackAnimationCycles }
procedure TXAnimationController.SwitchToFeedbackAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation);
begin
  SwitchToFeedbackAnimationCycles(CycleList.FindAnimationCycles(Name), RandomCycle, RandomFrame);
end;
{ @end $86F770 }

procedure TXAnimationController.SwitchToFeedbackAnimationCycles(Index: Integer; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToFeedbackAnimationCyclesByIndex
begin
  SwitchToFeedbackAnimationCycles(CycleList.GetAnimationCycles(Index), RandomCycle, RandomFrame);
end;

{ @routine $86F79C TXAnimationController_SwitchToFeedbackAnimationCyclesByItem }
procedure TXAnimationController.SwitchToFeedbackAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToFeedbackAnimationCyclesByItem
begin
  Value := SelectCycle(Value);
  if Value <> Blend then
  begin
    ReleaseFeedbackAnimationCycles;
    Blend := Value;
    if Assigned(Blend) then
    begin
      DoAnimationAction(Blend);
      if Assigned(Blend) then
      begin
        if ((RandomCycle = acsaDefault) and (acoRandomCycle in Blend.Options)) or (RandomCycle = acsaRandom) then
          SetFeedbackIndexCycle(Blend.FindAnimationIndexByCycleIndex(BlendNumber))
        else
        begin
          BlendNumber := 1;
          SetFeedbackIndexCycle(0);
        end;
        if Assigned(Blend.GetItems(BlendIndex)) then
        begin
          if TransitionIndex >= 0 then
          begin
            TXGameObject(Owner).SwitchToFrameAnimation(TransitionIndex, False, True);
            TransitionIndex := -1;
          end
          else TXGameObject(Owner).SwitchToFrameAnimation(GetFBFrameAnimationIndex, ((RandomFrame = acsaDefault) and (acoRandomFrame in Blend.Options)) or (RandomFrame = acsaRandom), True);
          DoOnStateStartCyclesReached;
        end
        else ReleaseFeedbackAnimationCycles;
      end;
    end;
  end;
end;
{ @end $86F79C }

{ @routine $86F894 TXAnimationController_SwitchToTreeAnimationCycles }
procedure TXAnimationController.SwitchToTreeAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation);
begin
  SwitchToTreeAnimationCycles(CycleList.FindAnimationCycles(Name), RandomCycle, RandomFrame, BlendCycle, BlendFrame);
end;
{ @end $86F894 }

procedure TXAnimationController.SwitchToTreeAnimationCycles(Index: Integer; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToTreeAnimationCyclesByIndex
begin
  SwitchToTreeAnimationCycles(CycleList.GetAnimationCycles(Index), RandomCycle, RandomFrame, BlendCycle, BlendFrame);
end;

{ @routine $86F8C8 TXAnimationController_SwitchToTreeAnimationCyclesByItem }
procedure TXAnimationController.SwitchToTreeAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame, BlendCycle, BlendFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToTreeAnimationCyclesByItem
var Previous: TXAnimationCycles;
begin
  Value := SelectCycle(Value);
  if Value <> Current then
  begin
    Previous := Current;
    ReleaseFeedbackAnimationCycles;
    ReleaseAnimationCycles;
    Current := Value;
    if Assigned(Current) then
    begin
      if Assigned(Previous) and (Current.Index <> Previous.Index) then
        Blend := SelectCycle(CycleList.GetAnimationSwitches(Previous.Index, Current.Index))
      else Blend := nil;
      if ((RandomFrame = acsaDefault) and (acoRandomFrame in Current.Options)) or (RandomFrame = acsaRandom) then Include(Flags, acsRandomFrame) else Exclude(Flags, acsRandomFrame);
      if Assigned(Blend) then
      begin
        DoAnimationAction(Blend);
        if Assigned(Blend) then
        begin
          if ((BlendCycle = acsaDefault) and (acoRandomCycle in Blend.Options)) or (BlendCycle = acsaRandom) then
            SetFeedbackIndexCycle(Blend.FindAnimationIndexByCycleIndex(BlendNumber))
          else
          begin
            BlendNumber := 1;
            SetFeedbackIndexCycle(0);
          end;
          if Assigned(Blend.GetItems(BlendIndex)) then
          begin
            if ((RandomCycle = acsaDefault) and (acoRandomCycle in Current.Options)) or (RandomCycle = acsaRandom) then
              CurrentIndex := Current.FindAnimationIndexByCycleIndex(CurrentNumber)
            else
            begin
              CurrentNumber := 1;
              CurrentIndex := 0;
            end;
            if TransitionIndex >= 0 then
            begin
              TXGameObject(Owner).SwitchToFrameAnimation(TransitionIndex, False, True);
              TransitionIndex := -1;
            end
            else TXGameObject(Owner).SwitchToFrameAnimation(GetFBFrameAnimationIndex, ((BlendFrame = acsaDefault) and (acoRandomFrame in Blend.Options)) or (BlendFrame = acsaRandom), True);
            DoOnStateStartCyclesReached;
            Exit;
          end;
        end;
      end;
      if Assigned(Current) then
      begin
        DoAnimationAction(Current);
        if Assigned(Current) then
        begin
          if ((RandomCycle = acsaDefault) and (acoRandomCycle in Current.Options)) or (RandomCycle = acsaRandom) then
            SetIndexCycle(Current.FindAnimationIndexByCycleIndex(CurrentNumber))
          else
          begin
            CurrentNumber := 1;
            SetIndexCycle(0);
          end;
          if Assigned(Current.GetItems(CurrentIndex)) then
          begin
            if TransitionIndex >= 0 then
            begin
              TXGameObject(Owner).SwitchToFrameAnimation(TransitionIndex, False, True);
              TransitionIndex := -1;
            end
            else TXGameObject(Owner).SwitchToFrameAnimation(GetFrameAnimationIndex, (acsRandomFrame in Flags), True);
            DoOnStateStartCyclesReached;
          end
          else ReleaseAnimationCycles;
        end;
      end;
    end;
  end;
end;
{ @end $86F8C8 }

{ @routine $86FB08 TXAnimationController_SwitchToAnimationCycles }
procedure TXAnimationController.SwitchToAnimationCycles(const Name: AnsiString; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation);
begin
  SwitchToAnimationCycles(CycleList.FindAnimationCycles(Name), RandomCycle, RandomFrame);
end;
{ @end $86FB08 }

procedure TXAnimationController.SwitchToAnimationCycles(Index: Integer; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToAnimationCyclesByIndex
begin
  SwitchToAnimationCycles(CycleList.GetAnimationCycles(Index), RandomCycle, RandomFrame);
end;

{ @routine $86FB34 TXAnimationController_SwitchToAnimationCyclesByItem }
procedure TXAnimationController.SwitchToAnimationCycles(Value: TXAnimationCycles; RandomCycle, RandomFrame: TXAnimationControllerSwitchAnimation); // @identity SwitchToAnimationCyclesByItem
begin
  Value := SelectCycle(Value);
  if Value <> Current then
  begin
    ReleaseFeedbackAnimationCycles;
    ReleaseAnimationCycles;
    Current := Value;
    if Assigned(Current) then
    begin
      if ((RandomFrame = acsaDefault) and (acoRandomFrame in Current.Options)) or (RandomFrame = acsaRandom) then Include(Flags, acsRandomFrame) else Exclude(Flags, acsRandomFrame);
      DoAnimationAction(Current);
      if Assigned(Current) then
      begin
        if ((RandomCycle = acsaDefault) and (acoRandomCycle in Current.Options)) or (RandomCycle = acsaRandom) then
          SetIndexCycle(Current.FindAnimationIndexByCycleIndex(CurrentNumber))
        else
        begin
          CurrentNumber := 1;
          SetIndexCycle(0);
        end;
        if Assigned(Current.GetItems(CurrentIndex)) then
        begin
          if TransitionIndex >= 0 then
          begin
            TXGameObject(Owner).SwitchToFrameAnimation(TransitionIndex, False, True);
            TransitionIndex := -1;
          end
          else TXGameObject(Owner).SwitchToFrameAnimation(GetFrameAnimationIndex, (acsRandomFrame in Flags), True);
          DoOnStateStartCyclesReached;
        end
        else ReleaseAnimationCycles;
      end;
    end;
  end;
end;
{ @end $86FB34 }

{ @routine $86FC3C TXAnimationController_SwitchToFrameAnimation }
procedure TXAnimationController.SwitchToFrameAnimation(const Name: AnsiString; RandomFrame, ResetBlend: Boolean);
begin
  SwitchToFrameAnimation(TXGameObject(Owner).FActor.FMasterObject.Animations.FindIndex(Name), RandomFrame, ResetBlend);
end;
{ @end $86FC3C }

{ @routine $86FC7C TXAnimationController_SwitchToFrameAnimationByIndex }
procedure TXAnimationController.SwitchToFrameAnimation(Index: Integer; RandomFrame, ResetBlend: Boolean); // @identity SwitchToFrameAnimationByIndex
begin
  ReleaseFeedbackAnimationCycles;
  ReleaseAnimationCycles;
  TXGameObject(Owner).SwitchToFrameAnimation(Index, RandomFrame, ResetBlend);
end;
{ @end $86FC7C }

{ @routine $86FCB0 TXAnimationController_SetFrameAnimation }
procedure TXAnimationController.SetFrameAnimation(const Name: AnsiString; RandomFrame, ResetBlend: Boolean);
begin
  SetFrameAnimation(TXGameObject(Owner).FActor.FMasterObject.Animations.FindIndex(Name), RandomFrame, ResetBlend);
end;
{ @end $86FCB0 }

{ @routine $86FCF0 TXAnimationController_SetFrameAnimationByIndex }
procedure TXAnimationController.SetFrameAnimation(Index: Integer; RandomFrame, ResetBlend: Boolean); // @identity SetFrameAnimationByIndex
begin
  TXGameObject(Owner).SwitchToFrameAnimation(Index, RandomFrame, ResetBlend);
end;
{ @end $86FCF0 }

{ @routine $86FD08 TXAnimationController_SetFBFrameAnimation }
procedure TXAnimationController.SetFBFrameAnimation(const Name: AnsiString);
begin
  TransitionIndex := TXGameObject(Owner).FActor.FMasterObject.Animations.FindIndex(Name);
end;
{ @end $86FD08 }

{ @routine $86FD30 TXAnimationController_SetFBFrameAnimationByIndex }
procedure TXAnimationController.SetFBFrameAnimation(Value: Integer); // @identity SetFBFrameAnimationByIndex
begin
  TransitionIndex := Value;
end;
{ @end $86FD30 }

{ @routine $86FD34 TXAnimationController_LoadFromBinStream }
procedure TXAnimationController.LoadFromBinStream(Stream: TStream);
var Name, SavedName, BlendName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    Name := LoadStrStream(Stream);
    if Assigned(CycleList) then SwitchToAnimationCycles(Name, acsaDefault, acsaDefault);
    Stream.Read(CurrentIndex, SizeOf(CurrentIndex));
    Stream.Read(CurrentNumber, SizeOf(CurrentNumber));
    SavedName := LoadStrStream(Stream);
    Stream.Read(Flags, SizeOf(Flags));
    Stream.Read(CycleMode, SizeOf(CycleMode));
    SetOnStateEndCyclesReached(LoadStrStream(Stream));
    SetOnStateStartCyclesReached(LoadStrStream(Stream));
    BlendName := LoadStrStream(Stream);
    if Assigned(CycleList) then SwitchToFeedbackAnimationCycles(BlendName, acsaDefault, acsaDefault);
    Stream.Read(BlendIndex, SizeOf(BlendIndex));
    Stream.Read(BlendNumber, SizeOf(BlendNumber));
    SetOnStateFBEndCyclesReached(LoadStrStream(Stream));
    Stream.Seek(Int64(8), soCurrent);
  end;
end;
{ @end $86FD34 }

{ @routine $86FE70 TXAnimationController_SaveToBinStream }
procedure TXAnimationController.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    if Assigned(Current) then SaveStrStream(Stream, Current.Name) else SaveStrStream(Stream, '');
    Stream.Write(CurrentIndex, SizeOf(CurrentIndex));
    Stream.Write(CurrentNumber, SizeOf(CurrentNumber));
    SaveStrStream(Stream, GetAnimationCycleName);
    Stream.Write(Flags, SizeOf(Flags));
    Stream.Write(CycleMode, SizeOf(CycleMode));
    SaveStrStream(Stream, FOnStateEndCyclesReached);
    SaveStrStream(Stream, FOnStateStartCyclesReached);
    if Assigned(Blend) then SaveStrStream(Stream, Blend.Name) else SaveStrStream(Stream, '');
    Stream.Write(BlendIndex, SizeOf(BlendIndex));
    Stream.Write(BlendNumber, SizeOf(BlendNumber));
    SaveStrStream(Stream, FOnStateFBEndCyclesReached);
    FillStreamZeroBytes(Stream, 8);
  end;
end;
{ @end $86FE70 }

{ @routine $86FF88 TXAnimationsLibrary_Create }
constructor TXAnimationsLibrary.Create;
begin
  DefaultCycles := TXAnimationCyclesList.Create;
  DefaultCycles.LibraryOwner := Self;
  Items := TPersistentObjectList.Create;
  inherited Create;
end;
{ @end $86FF88 }

{ @routine $86FFE4 TXAnimationsLibrary_Destroy }
destructor TXAnimationsLibrary.Destroy;
begin
  Clear;
  Items.Free;
  DefaultCycles.Free;
  inherited Destroy;
end;
{ @end $86FFE4 }

{ @routine $870020 TXAnimationsLibrary_Add }
function TXAnimationsLibrary.Add(const Name: AnsiString): TXAnimationCyclesList;
begin
  Result := TXAnimationCyclesList.Create;
  Result.LibraryOwner := Self;
  Result.Name := Name;
  Items.Add(Result);
end;
{ @end $870020 }

{ @routine $870054 TXAnimationsLibrary_Clear }
procedure TXAnimationsLibrary.Clear;
begin
  Items.Clean;
  DefaultCycles.Clear;
end;
{ @end $870054 }

procedure TXAnimationsLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then Items.DeleteAndFree(Index);
end;

procedure TXAnimationsLibrary.Remove(Item: TXAnimationCyclesList); // @identity RemoveItem
begin
  Delete(IndexOf(Item));
end;

procedure TXAnimationsLibrary.Remove(const Name: AnsiString);
begin
  Delete(IndexOf(Name));
end;

{ @routine $87006C TXAnimationsLibrary_GetAnimationCyclesListByIndex }
function TXAnimationsLibrary.GetAnimationCyclesListByIndex(Index: Integer): TXAnimationCyclesList;
begin
  if (Index >= 0) and (Index < GetCount) then Result := TXAnimationCyclesList(Items[Index]) else Result := nil;
end;
{ @end $87006C }

{ @routine $870094 TXAnimationsLibrary_GetAnimationCyclesListName }
function TXAnimationsLibrary.GetAnimationCyclesListName(const Name: AnsiString): TXAnimationCyclesList;
begin
  Result := GetAnimationCyclesListByIndex(IndexOf(Name));
end;
{ @end $870094 }

{ @routine $8700B0 TXAnimationsLibrary_GetCount }
function TXAnimationsLibrary.GetCount: Integer;
begin
  Result := Items.Count;
end;
{ @end $8700B0 }

{ @routine $8700B8 TXAnimationsLibrary_LoadFromFile }
procedure TXAnimationsLibrary.LoadFromFile(const FileName: AnsiString);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Item: TXAnimationCyclesList;
begin
  Parser := TOSWParserEx.Create;
  try
    Clear;
    Self.FileName := ApplicationRelFilePath(FileName);
    Parser.LoadFromFile(FileName);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      Item := Add(Node.ReadAsString('Name', ''));
      Item.LoadFromFile(Node.ReadAsString('FileName', ''));
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $8700B8 }

procedure TXAnimationsLibrary.SaveToFile(const Path: AnsiString);
var
  I: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  try
    FileName := Path;
    for I := 0 to GetCount - 1 do
    begin
      Section := Parser.AddSection(nil, '', '', '');
      Section.WriteAsString('Name', GetAnimationCyclesListByIndex(I).Name);
      Section.WriteAsString('FileName', GetAnimationCyclesListByIndex(I).FileName);
      GetAnimationCyclesListByIndex(I).SaveToFile(GetAnimationCyclesListByIndex(I).FileName);
    end;
    Parser.SaveToFile(Path);
  finally
    Parser.Free;
  end;
end;

function TXAnimationsLibrary.IndexOf(Item: TXAnimationCyclesList): Integer; // @identity IndexOfItem
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $8701F0 TXAnimationsLibrary_IndexOf }
function TXAnimationsLibrary.IndexOf(const Name: AnsiString): Integer;
var I: Integer;
begin
  for Result := GetCount - 1 downto 0 do
    if SameText(GetAnimationCyclesListByIndex(Result).Name, Name) then Exit;
  Result := -1;
end;
{ @end $8701F0 }

// @unit-initialization $87029C
// @unit-finalization $87022C
initialization
finalization
end.
