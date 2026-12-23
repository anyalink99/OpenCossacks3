unit XAnimation;

{$I oc3.inc}

{ Animation cycles of the native unit XAnimation (code $0086DF8C..$008702A3 of the game image), translated
  literally from the disassembly of the game.
  - TXAnimationCycleItem (VMT 0x86D94C, InstanceSize $38): one step of a cycle (play an animation, drive the track
    point, execute a state). TXAnimationCycles (VMT 0x86DC2C, $54) is a cycle (a list of items) and itself an item.
  - TXAnimationCyclesList (VMT 0x86DD24, $1C): square matrix of cycles; the diagonal holds the named cycles, the other
    cells the transitions From -> Name.
  - TXAnimationController (VMT 0x86DE50, $50): the per game object player of cycles (+$D4 of TXGameObject).
  - TXAnimationsLibrary (VMT 0x86DDA8, $14): the cycle lists of a resource.
  The unit has its own random generator (seed 0x9052B4), used for random cycles and random cycle items.
  Controller save data (Sub_0086FE70/Sub_0086FD34) keeps the original layout. Raw field access of the native code
  on the game object / actor uses the ported field names of XGameObject, XLODProxyActor and XBaseActor. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer;

type
  TXAnimationControllerSwitchAnimation = (acsaDefault, acsaFirst, acsaRandom);

  TXAnimationCycleItemAction = (actAnimation, actTrackPoint, actTrackPointPreset, actExecuteState);
  TXAnimationCyclesOption = (acoSkipActions, acoRandomCycle, acoRandomFrame, acoSmoothAnimation);
  TXAnimationCyclesOptions = set of TXAnimationCyclesOption;     { 1 byte }

  { the event at +$38 of the controller: called on every frame change before the controller handles it }
  TXAnimationFrameEvent = procedure(Sender: TObject; var Handled: Boolean) of object;

  TXAnimationCycles = class;
  TXAnimationCyclesList = class;
  TXAnimationsLibrary = class;

  TXAnimationCycleItem = class(TObject)
  public
    FOwner: TXAnimationCycles;                   { 04 }
    FAnimationName: AnsiString;                  { 08 }
    FNumberCycle: Integer;                       { 0C }
    FAnimationIndex: Integer;                    { 10 cached index in the actor animations, -1 }
    FAction: TXAnimationCycleItemAction;         { 14 }
    FTrackPointMoveStep: Single;                 { 18 }
    FTrackPointTurnStep: Single;                 { 1C }
    FTrackPointIdleName: AnsiString;             { 20 }
    FTrackPointPresetName: AnsiString;           { 24 }
    FTrackPointPreset: TObject;                  { 28 TXTrackPointPreset (cached) }
    FExecuteStateName: AnsiString;               { 2C }
    FExecuteStateIndex: Integer;                 { 30 cached state index, -1 }
    FTrackPointMode: Byte;                       { 34 GameUnit352 track mode }
    constructor Create(AOwner: TXAnimationCycles);                         { 0x86E05C }
    destructor Destroy; override;                                          { 0x86E138 }
    { slot 0 (+$00), 0x86E220 }
    procedure Assign(Source: TXAnimationCycleItem); virtual;
    procedure SetNumberCycle(Value: Integer);                              { 0x86E160 }
    procedure SetAnimationName(const Value: AnsiString);                   { 0x86E174 }
    procedure SetAction(Value: TXAnimationCycleItemAction);                { 0x86E190 }
    procedure SetTrackPointPresetName(const Value: AnsiString);            { 0x86E1B4 }
    function GetTrackPointPreset: TObject;                                 { 0x86E1CC }
    procedure Sub_0086E284(Node: TOSWParserStruct);                        { read from a parser node }
  end;

  TXAnimationCycles = class(TXAnimationCycleItem)
  public
    FName: AnsiString;                           { 38 destination (cycle) name }
    FFromName: AnsiString;                       { 3C source name of a transition }
    FCachedWeight: Integer;                      { 40 sum of NumberCycle of the animation items, -1 }
    FIndex: Integer;                             { 44 column in the list matrix }
    FCyclesList: TXAnimationCyclesList;          { 48 }
    FItems: TPersistentObjectList;               { 4C TXAnimationCycleItem (owned) }
    FOptions: TXAnimationCyclesOptions;          { 50 }
    FIsAlias: Boolean;                           { 51 'CyclesList': a random pick of other cycles }
    { slot 1 (+$04), 0x86E4B8 }
    constructor Create(AOwner: TXAnimationCyclesList); reintroduce; virtual;
    destructor Destroy; override;                                          { 0x86E51C }
    procedure Sub_0086E550(const Value: AnsiString);                       { set the name (renames in the list) }
    function Sub_0086E560(Index: Integer): TXAnimationCycleItem;           { item (nil if out of range) }
    procedure Sub_0086E588(const AFrom, AName: AnsiString);                { set transition names }
    function Sub_0086E5E4: Integer;                                        { item count }
    function Sub_0086E5EC: Integer;                                        { total weight }
    function Sub_0086E634(Index: Integer): TXAnimationCycleItem;           { insert/add an item }
    function Sub_0086E680(var ARepeat: Integer): Integer;                  { weighted random item }
    procedure Sub_0086E6E4(Node: TOSWParserStruct);                        { read from a parser node }
    procedure Sub_0086E7DC;                                                { clear }
  end;

  TXAnimationCyclesMatrix = array of array of TXAnimationCycles;

  TXAnimationCyclesList = class(TObject)
  public
    FCycles: TXAnimationCyclesMatrix;            { 04 }
    FNames: TStringList;                         { 08 name -> index }
    FModified: Boolean;                          { 0C names must be rebuilt }
    FFileName: AnsiString;                       { 10 }
    FName: AnsiString;                           { 14 }
    FLibrary: TXAnimationsLibrary;               { 18 }
    constructor Create;                                                    { 0x86E860 }
    destructor Destroy; override;                                          { 0x86E8CC }
    function Sub_0086E800(Index: Integer): TXAnimationCycles;              { named cycle }
    function Sub_0086E828(Source, Dest: Integer): TXAnimationCycles;       { transition cell }
    function Sub_0086E910: TXAnimationCycles;                              { add a named cycle }
    function Sub_0086E9E4(const AFrom, AName: AnsiString): TXAnimationCycles;  { find or create }
    function Sub_0086EAD0: Integer;                                        { count }
    procedure Sub_0086EADC;                                                { clear }
    function Sub_0086EB38(const AName: AnsiString): TXAnimationCycles;     { find by name }
    function Sub_0086EB58(const AName: AnsiString): Integer;               { index by name }
    procedure Sub_0086EB98(const AFileName: AnsiString);                   { load a file }
    procedure Sub_0086EC08;                                                { rebuild the names }
    procedure Sub_0086EC58(Index: Integer; const AName: AnsiString);       { rename row/column }
    procedure Sub_0086ECD4(Node: TOSWParserStruct);                        { read from a parser node }
  end;

  TXAnimationController = class(TObject)
  public
    Flags: Byte;                                 { 04 bit 0 enabled, bit 1 loop }
    Owner: TObject;                              { 08 TXGameObject }
    Member0064: TXAnimationCyclesList;           { 0C }
    Current: TXAnimationCycles;                  { 10 }
    CurrentIndex: Integer;                       { 14 }
    Member0062: Integer;                         { 18 current repeat }
    CycleMode: Byte;                             { 1C }
    FOnStateEndCyclesReached: String;            { 20 }
    FOnStateStartCyclesReached: String;          { 24 }
    Blend: TXAnimationCycles;                    { 28 transition }
    Member0027: Integer;                         { 2C transition item }
    Member0028: Integer;                         { 30 transition repeat }
    FOnStateFBEndCyclesReached: String;          { 34 }
    OnEvent1088: TXAnimationFrameEvent;          { 38 }
    Member1229: Integer;                         { 40 animation index to play once, -1 }
    Member0087: Integer;                         { 44 state index of OnStateEndCyclesReached }
    Member1197: Integer;                         { 48 state index of OnStateStartCyclesReached }
    Member0025: Integer;                         { 4C state index of OnStateFBEndCyclesReached }
    PortStartsAgain: Boolean;                    { PORT: HoldBlow: the cycle starts again by itself }
    PortHeldUntil: Double;                       { game time at which the held blow falls, 0: none }
    PortHeldState: Integer;
    procedure PortHeldBlow;
    constructor Create;                                                    { 0x86F530 }
    destructor Destroy; override;                                          { 0x86F5C4 }
    procedure Sub_0086EDB8(AOwner: TObject);                               { set the owner game object }
    procedure Sub_0086EDE0(Value: TXAnimationFrameEvent);                  { set the frame event }
    function Sub_0086EE24: Boolean;                                        { enabled }
    procedure Sub_0086EE2C(Value: Boolean);                                { set enabled }
    function Sub_0086EE40: AnsiString;                                     { current cycle name }
    function Sub_0086EE68: Integer;                                        { animation of the current item }
    function Sub_0086EEC4: Integer;                                        { animation of the transition item }
    procedure Sub_0086EF20(Sender: TObject);                               { frame handler with event }
    procedure Sub_0086EF48(Sender: TObject);                               { frame handler }
    procedure Sub_0086F168(Value: Byte);                                   { set the cycle mode }
    procedure Sub_0086F190;                                                { run OnStateEndCyclesReached }
    procedure Sub_0086F1C8;                                                { run OnStateStartCyclesReached }
    procedure Sub_0086F200;                                                { run OnStateFBEndCyclesReached }
    procedure Sub_0086F238(Item: TXAnimationCycleItem);                    { apply the action of an item }
    function Sub_0086F378(Cycles: TXAnimationCycles): TXAnimationCycles;   { resolve an alias cycle }
    procedure Sub_0086F3F8(const Value: AnsiString);
    procedure Sub_0086F420(const Value: AnsiString);
    procedure Sub_0086F448(const Value: AnsiString);
    procedure Sub_0086F470(Index: Integer);                                { seek transition item }
    procedure Sub_0086F4D0(Index: Integer);                                { seek current item }
    procedure Sub_0086F5F4(Source: TXAnimationController);                 { assign }
    function Sub_0086F66C: AnsiString;                                     { transition name }
    procedure Sub_0086F694;                                                { finish current }
    procedure Sub_0086F6E8;                                                { finish transition }
    function Sub_0086F740: TXAnimationCycles;                              { active cycle }
    function Sub_0086F750: Integer;                                        { active item }
    function Sub_0086F760: Integer;                                        { active repeat }
    procedure Sub_0086F770(const AName: AnsiString; ARepeat, ANotify: Byte);   { queue by name }
    procedure Sub_0086F79C(Cycles: TXAnimationCycles; ARepeat, ANotify: Byte);  { queue a transition }
    procedure Sub_0086F894(const AName: AnsiString; ARepeat, ALoop, ATransition, ANotify: Byte);  { set by name }
    procedure Sub_0086F8C8(Cycles: TXAnimationCycles; ARepeat, ALoop, ATransition, ANotify: Byte);
    procedure Sub_0086FB08(const AName: AnsiString; ARepeat, ALoop: Byte);    { set direct by name }
    procedure Sub_0086FB34(Cycles: TXAnimationCycles; ARepeat, ALoop: Byte);
    procedure Sub_0086FC3C(const AName: AnsiString; ARandom, ABlend: Boolean);  { play an animation by name }
    procedure Sub_0086FC7C(Index: Integer; ARandom, ABlend: Boolean);      { stop cycles, play an animation }
    procedure Sub_0086FCB0(const AName: AnsiString; ARandom, ABlend: Boolean);
    procedure Sub_0086FCF0(Index: Integer; ARandom, ABlend: Boolean);
    procedure Sub_0086FD08(const AName: AnsiString);                       { animation to play once }
    procedure Sub_0086FD30(Value: Integer);
    procedure Sub_0086FD34(Stream: TStream);                               { load }
    procedure Sub_0086FE70(Stream: TStream);                               { save }
    property CycleModeValue: Byte read CycleMode write CycleMode;
    property OnStateEndCyclesReached: String read FOnStateEndCyclesReached write FOnStateEndCyclesReached;
    property OnStateStartCyclesReached: String read FOnStateStartCyclesReached write FOnStateStartCyclesReached;
    property OnStateFBEndCyclesReached: String read FOnStateFBEndCyclesReached write FOnStateFBEndCyclesReached;
    property BlendValue: TXAnimationCycles read Blend write Blend;
  end;

  TXAnimationsLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 TXAnimationCyclesList }
    FFileName: AnsiString;                       { 08 }
    FCyclesList: TXAnimationCyclesList;          { 0C }
    FTrackPointLibrary: TObject;                 { 10 TXTrackPointLibrary (set by the resource) }
    { slot 0 (+$00), 0x86FF88 }
    constructor Create; virtual;
    destructor Destroy; override;                                          { 0x86FFE4 }
    function Sub_00870020(const AName: AnsiString): TXAnimationCyclesList; { add a list }
    procedure Sub_00870054;                                                { clear }
    function Sub_0087006C(Index: Integer): TXAnimationCyclesList;
    function Sub_00870094(const AName: AnsiString): TXAnimationCyclesList;
    function Sub_008700B0: Integer;
    procedure Sub_008700B8(const AFileName: AnsiString);                   { load the library file }
    function Sub_008701F0(const AName: AnsiString): Integer;
  end;

const
  { 0x8FAD60 }
  cTXAnimationCycleItemAction: array[TXAnimationCycleItemAction] of AnsiString =
    ('actAnimation', 'actTrackPoint', 'actTrackPointPreset', 'actExecuteState');
  { 0x8FAD70 }
  cTXAnimationCyclesOption: array[TXAnimationCyclesOption] of AnsiString =
    ('acoSkipActions', 'acoRandomCycle', 'acoRandomFrame', 'acoSmoothAnimation');
  { 0x8FAD80 }
  cTXAnimationControllerSwitchAnimation: array[TXAnimationControllerSwitchAnimation] of AnsiString =
    ('acsaDefault', 'acsaFirst', 'acsaRandom');

var
  Var_009052B4: Integer;                         { seed of the animation random generator }

function Sub_0086DF8C: Single;                                             { next random in [0, 1) }
function Sub_0086DFD4: Single;                                             { next random in [0, 0.5) }
function Sub_0086E024(Limit: Integer): Integer;                            { Round(random * Limit) }
procedure Sub_0086E040(Value: Integer);                                    { set the seed }
function Sub_0086E054: Integer;                                            { the seed }

implementation

uses
  ValueReader, OSWApplicationFileIO, GameUnit352, XStateMachine, XGameObject, XLODProxyActor, XBaseActor,
  XTrackPoint, XTrackPointPreset, XDMScript, XProject, XRecordManager, OC3SyncGuard;

const
  cCyclesOptionsDefault: TXAnimationCyclesOptions = [acoSkipActions, acoSmoothAnimation];   { 0x86E518 = 9 }
  cCyclesOptionsAlias: TXAnimationCyclesOptions = [];                                       { 0x86E7A8 = 0 }
  cCyclesOptionsClear: TXAnimationCyclesOptions = [acoSkipActions];                         { 0x86E7FC = 1 }

{ 0x86DF8C }
function Sub_0086DF8C: Single;
begin
  Var_009052B4 := (Int64(Var_009052B4) * 9301 + 49297) mod 233280;
  Result := Var_009052B4 / 233280.0;
end;

{ 0x86DFD4 }
function Sub_0086DFD4: Single;
begin
  Var_009052B4 := (Int64(Var_009052B4) * 9301 + 49297) mod 233280;
  Result := Var_009052B4 / 233280.0 * 0.5;
end;

{ 0x86E024 }
function Sub_0086E024(Limit: Integer): Integer;
begin
  Result := Round(Sub_0086DF8C * Limit);
end;

{ 0x86E040 }
procedure Sub_0086E040(Value: Integer);
begin
  Var_009052B4 := Value mod 233280;
end;

{ 0x86E054 }
function Sub_0086E054: Integer;
begin
  Result := Var_009052B4;
end;

function GameObj(O: TObject): TXGameObject; inline;
begin
  Result := TXGameObject(O);
end;

function OwnerStateMachine(O: TObject): TXStateMachine; inline;
begin
  Result := TXGameObject(O).FObjectData.StateMachineProperty.StateMachine;
end;

{ ---------------------------------------------------------------- TXAnimationCycleItem }

{ 0x86E05C }
constructor TXAnimationCycleItem.Create(AOwner: TXAnimationCycles);
begin
  inherited Create;
  FOwner := AOwner;
  if FOwner <> nil then
    FAnimationName := Format('AnimationCycle%d', [FOwner.Sub_0086E5E4]);
  FNumberCycle := 1;
  FAnimationIndex := -1;
  FExecuteStateIndex := -1;
end;

{ 0x86E138 }
destructor TXAnimationCycleItem.Destroy;
begin
  inherited Destroy;
end;

{ 0x86E160 }
procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer);
begin
  FNumberCycle := Value;
  if FOwner <> nil then FOwner.FCachedWeight := -1;
end;

{ 0x86E174 }
procedure TXAnimationCycleItem.SetAnimationName(const Value: AnsiString);
begin
  FAnimationName := Value;
  FAnimationIndex := -1;
end;

{ 0x86E190 }
procedure TXAnimationCycleItem.SetAction(Value: TXAnimationCycleItemAction);
begin
  FAction := Value;
  FAnimationIndex := -1;
  if FOwner <> nil then
  begin
    FOwner.FCachedWeight := -1;
    if FOwner.FIsAlias then FAction := actAnimation;
  end;
end;

{ 0x86E1B4 }
procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: AnsiString);
begin
  FTrackPointPresetName := Value;
  FTrackPointPreset := nil;
end;

{ 0x86E1CC }
function TXAnimationCycleItem.GetTrackPointPreset: TObject;
begin
  if FTrackPointPreset = nil then
  begin
    if FOwner <> nil then
      FTrackPointPreset := TXTrackPointLibrary(FOwner.FCyclesList.FLibrary.FTrackPointLibrary).Sub_00872708(
        FTrackPointPresetName)
    else if Self is TXAnimationCycles then
      FTrackPointPreset := TXTrackPointLibrary(TXAnimationCycles(Self).FCyclesList.FLibrary.FTrackPointLibrary).
        Sub_00872708(FTrackPointPresetName);
  end;
  Result := FTrackPointPreset;
end;

{ 0x86E220 }
procedure TXAnimationCycleItem.Assign(Source: TXAnimationCycleItem);
begin
  if Source = nil then Exit;
  FAnimationName := Source.FAnimationName;
  FNumberCycle := Source.FNumberCycle;
  FAnimationIndex := Source.FAnimationIndex;
  FAction := Source.FAction;
  FTrackPointMoveStep := Source.FTrackPointMoveStep;
  FTrackPointTurnStep := Source.FTrackPointTurnStep;
  FTrackPointIdleName := Source.FTrackPointIdleName;
  FTrackPointMode := Source.FTrackPointMode;
  FExecuteStateName := Source.FExecuteStateName;
  if FOwner <> nil then FOwner.FCachedWeight := -1;
end;

{ 0x86E284 }
procedure TXAnimationCycleItem.Sub_0086E284(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    SetAction(TXAnimationCycleItemAction(Sub_00895358(cTXAnimationCycleItemAction,
      Node.Sub_00896BAC('Action', ''), 0)));
    SetAnimationName(Node.Sub_00896BAC('AnimationName', ''));
    SetNumberCycle(Node.Sub_00896A8C('NumberCycle', 0));
    FTrackPointMoveStep := Node.Sub_00896B1C('TrackPointMoveStep', 0);
    FTrackPointTurnStep := Node.Sub_00896B1C('TrackPointTurnStep', 0);
    FTrackPointIdleName := Node.Sub_00896BAC('TrackPointIdleName', '');
    SetTrackPointPresetName(Node.Sub_00896BAC('TrackPointPreset', ''));
    FTrackPointMode := Byte(Sub_00895358(GameUnit352.G008F5D6C, Node.Sub_00896BAC('TrackPointMode', ''), 0));
    FExecuteStateName := Node.Sub_00896BAC('ExecuteStateName', '');
  end;
end;

{ ---------------------------------------------------------------- TXAnimationCycles }

{ 0x86E4B8 }
constructor TXAnimationCycles.Create(AOwner: TXAnimationCyclesList);
begin
  FItems := TPersistentObjectList.Create;
  FCyclesList := AOwner;
  FOptions := cCyclesOptionsDefault;
  FName := '';
  inherited Create(nil);
end;

{ 0x86E51C }
destructor TXAnimationCycles.Destroy;
begin
  Sub_0086E7DC;
  FItems.Free;
  inherited Destroy;
end;

{ 0x86E550 }
procedure TXAnimationCycles.Sub_0086E550(const Value: AnsiString);
begin
  FCyclesList.Sub_0086EC58(FIndex, Value);
end;

{ 0x86E560 }
function TXAnimationCycles.Sub_0086E560(Index: Integer): TXAnimationCycleItem;
begin
  if (Index >= 0) and (Index < Sub_0086E5E4) then
    Result := TXAnimationCycleItem(FItems.Get(Index))
  else
    Result := nil;
end;

{ 0x86E588 }
procedure TXAnimationCycles.Sub_0086E588(const AFrom, AName: AnsiString);
begin
  FName := AName;
  FFromName := AFrom;
  if SameText(AFrom, AName) then
    FAnimationName := AName
  else
    FAnimationName := AFrom + '<->' + AName;
end;

{ 0x86E5E4 }
function TXAnimationCycles.Sub_0086E5E4: Integer;
begin
  Result := FItems.Count;
end;

{ 0x86E5EC }
function TXAnimationCycles.Sub_0086E5EC: Integer;
var
  I: Integer;
begin
  if FCachedWeight < 0 then
  begin
    FCachedWeight := 0;
    for I := Sub_0086E5E4 - 1 downto 0 do
      if Sub_0086E560(I).FAction = actAnimation then
        FCachedWeight := FCachedWeight + Sub_0086E560(I).FNumberCycle;
  end;
  Result := FCachedWeight;
end;

{ 0x86E634 }
function TXAnimationCycles.Sub_0086E634(Index: Integer): TXAnimationCycleItem;
begin
  FCachedWeight := -1;
  Result := TXAnimationCycleItem.Create(Self);
  if (Index >= 0) and (Index <= Sub_0086E5E4) then
    FItems.Insert(Index, Result)
  else
    FItems.Add(Result);
end;

{ 0x86E680 }
function TXAnimationCycles.Sub_0086E680(var ARepeat: Integer): Integer;
var
  N, I: Integer;
  E: TXAnimationCycleItem;
begin
  N := Sub_0086E024(Sub_0086E5EC) + 1;
  for I := 0 to Sub_0086E5E4 - 1 do
  begin
    E := Sub_0086E560(I);
    if E.FAction = actAnimation then
    begin
      N := N - E.FNumberCycle;
      if N <= 0 then
      begin
        ARepeat := N + E.FNumberCycle;
        Result := I;
        Exit;
      end;
    end;
  end;
  ARepeat := 1;
  Result := 0;
end;

{ 0x86E6E4 }
procedure TXAnimationCycles.Sub_0086E6E4(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Sub_0086E7DC;
  if Node <> nil then
  begin
    FIsAlias := Node.Sub_008967B4('CyclesList', False);
    if FIsAlias then
    begin
      FOptions := cCyclesOptionsAlias;
      FAction := actAnimation;
    end
    else
    begin
      Node.Sub_00898004('Options', cTXAnimationCyclesOption, @FOptions, 1);
      Sub_0086E284(Node.Sub_008959F8('global'));
    end;
    L := Node.Sub_008959F8('items');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        Sub_0086E634(-1).Sub_0086E284(L.Sub_00895D5C(I));
  end;
end;

{ 0x86E7DC }
procedure TXAnimationCycles.Sub_0086E7DC;
begin
  FOptions := cCyclesOptionsClear;
  SetAction(actAnimation);
  FItems.Clean;
end;

{ ---------------------------------------------------------------- TXAnimationCyclesList }

{ 0x86E800 }
function TXAnimationCyclesList.Sub_0086E800(Index: Integer): TXAnimationCycles;
begin
  if (Index >= 0) and (Index < Sub_0086EAD0) then
    Result := FCycles[Index][Index]
  else
    Result := nil;
end;

{ 0x86E828 }
function TXAnimationCyclesList.Sub_0086E828(Source, Dest: Integer): TXAnimationCycles;
begin
  if (Source >= 0) and (Source < Sub_0086EAD0) and (Dest >= 0) and (Dest < Sub_0086EAD0) then
    Result := FCycles[Source][Dest]
  else
    Result := nil;
end;

{ 0x86E860 }
constructor TXAnimationCyclesList.Create;
begin
  FCycles := nil;
  FNames := TStringList.Create;
  FNames.CaseSensitive := False;
  FNames.Sorted := True;
  FNames.Duplicates := dupAccept;
  FModified := True;
end;

{ 0x86E8CC }
destructor TXAnimationCyclesList.Destroy;
begin
  Sub_0086EADC;
  FCycles := nil;
  FNames.Free;
  inherited Destroy;
end;

{ 0x86E910 }
function TXAnimationCyclesList.Sub_0086E910: TXAnimationCycles;
var
  I: Integer;
begin
  FModified := True;
  SetLength(FCycles, Sub_0086EAD0 + 1, Sub_0086EAD0 + 1);
  Result := TXAnimationCycles.Create(Self);
  I := Sub_0086EAD0 - 1;
  Result.FIndex := I;
  FCycles[I][I] := Result;
  Result.Sub_0086E550(Format('Name%d', [Sub_0086EAD0 - 1]));
end;

{ 0x86E9E4 }
function TXAnimationCyclesList.Sub_0086E9E4(const AFrom, AName: AnsiString): TXAnimationCycles;
var
  R: TXAnimationCycles;
  I, J: Integer;
begin
  if (AFrom = '') or SameText(AName, AFrom) then
  begin
    R := Sub_0086EB38(AName);
    if R = nil then
    begin
      R := Sub_0086E910;
      R.Sub_0086E550(AName);
    end;
  end
  else
  begin
    I := Sub_0086EB58(AFrom);
    J := Sub_0086EB58(AName);
    if I < 0 then
    begin
      R := Sub_0086E910;
      R.Sub_0086E550(AFrom);
      I := R.FIndex;
    end;
    if J < 0 then
    begin
      R := Sub_0086E910;
      R.Sub_0086E550(AName);
      J := R.FIndex;
    end;
    if FCycles[I][J] = nil then
    begin
      R := TXAnimationCycles.Create(Self);
      FCycles[I][J] := R;
      R.FIndex := J;
      R.Sub_0086E588(AFrom, AName);
    end;
    R := FCycles[I][J];
  end;
  Result := R;
end;

{ 0x86EAD0 }
function TXAnimationCyclesList.Sub_0086EAD0: Integer;
begin
  Result := Length(FCycles);
end;

{ 0x86EADC }
procedure TXAnimationCyclesList.Sub_0086EADC;
var
  I, J: Integer;
begin
  for I := Sub_0086EAD0 - 1 downto 0 do
    for J := Sub_0086EAD0 - 1 downto 0 do
      FCycles[I][J].Free;
  FCycles := nil;
  FNames.Clear;
  FModified := True;
end;

{ 0x86EB38 }
function TXAnimationCyclesList.Sub_0086EB38(const AName: AnsiString): TXAnimationCycles;
var
  I: Integer;
begin
  I := Sub_0086EB58(AName);
  if I < 0 then
    Result := nil
  else
    Result := Sub_0086E800(I);
end;

{ 0x86EB58 }
function TXAnimationCyclesList.Sub_0086EB58(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  if AName = '' then
  begin
    Result := -1;
    Exit;
  end;
  if FModified then Sub_0086EC08;
  I := FNames.IndexOf(AName);
  if I < 0 then
    Result := -1
  else
    Result := Integer(PtrInt(FNames.Objects[I]));
end;

{ 0x86EB98 }
procedure TXAnimationCyclesList.Sub_0086EB98(const AFileName: AnsiString);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  try
    FFileName := AFileName;
    P.Sub_008990CC(AFileName);
    Sub_0086ECD4(P.Sub_008990A4(0));
  finally
    P.Free;
  end;
end;

{ 0x86EC08 }
procedure TXAnimationCyclesList.Sub_0086EC08;
var
  I: Integer;
begin
  FNames.BeginUpdate;
  FNames.Clear;
  for I := Sub_0086EAD0 - 1 downto 0 do
    FNames.AddObject(Sub_0086E800(I).FName, TObject(PtrInt(I)));
  FNames.EndUpdate;
  FModified := False;
end;

{ 0x86EC58: the second call reads the source name of the cell [Index][J] as the native code does }
procedure TXAnimationCyclesList.Sub_0086EC58(Index: Integer; const AName: AnsiString);
var
  J: Integer;
begin
  if (Index >= 0) and (Index < Sub_0086EAD0) then
    for J := 0 to Sub_0086EAD0 - 1 do
    begin
      if FCycles[Index][J] <> nil then
        FCycles[Index][J].Sub_0086E588(AName, FCycles[Index][J].FName);
      if FCycles[J][Index] <> nil then
        FCycles[J][Index].Sub_0086E588(FCycles[Index][J].FFromName, AName);
    end;
  FModified := True;
end;

{ 0x86ECD4 }
procedure TXAnimationCyclesList.Sub_0086ECD4(Node: TOSWParserStruct);
var
  I: Integer;
  C: TOSWParserStruct;
  AFrom, AName: AnsiString;
  R: TXAnimationCycles;
begin
  if Node <> nil then
  begin
    Sub_0086EADC;
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      C := Node.Sub_00895D5C(I);
      AFrom := C.Sub_00896BAC('From', '');
      AName := C.Sub_00896BAC('Name', '');
      R := Sub_0086E9E4(AFrom, AName);
      R.Sub_0086E6E4(Node.Sub_00895D5C(I));
    end;
  end;
end;

{ ---------------------------------------------------------------- TXAnimationController }

{ 0x86F530 }
constructor TXAnimationController.Create;
begin
  Flags := 0;
  Owner := nil;
  Member0064 := nil;
  Current := nil;
  CurrentIndex := 0;
  Member0062 := 0;
  CycleMode := 2;
  FOnStateEndCyclesReached := '';
  FOnStateStartCyclesReached := '';
  Blend := nil;
  Member0027 := 0;
  Member0028 := 0;
  FOnStateFBEndCyclesReached := '';
  Member0087 := -1;
  Member1197 := -1;
  Member0025 := -1;
end;

{ 0x86F5C4 }
destructor TXAnimationController.Destroy;
begin
  Sub_0086EDB8(nil);
  inherited Destroy;
end;

{ 0x86EDB8 }
procedure TXAnimationController.Sub_0086EDB8(AOwner: TObject);
begin
  if Owner <> nil then GameObj(Owner).OnEvent1081 := nil;
  Owner := AOwner;
  Sub_0086EDE0(OnEvent1088);
end;

{ 0x86EDE0 }
procedure TXAnimationController.Sub_0086EDE0(Value: TXAnimationFrameEvent);
begin
  OnEvent1088 := Value;
  if Owner <> nil then
    if Assigned(OnEvent1088) then
      GameObj(Owner).OnEvent1081 := Sub_0086EF20
    else
      GameObj(Owner).OnEvent1081 := Sub_0086EF48;
end;

{ 0x86EE24 }
function TXAnimationController.Sub_0086EE24: Boolean;
begin
  Result := (Flags and 1) <> 0;
end;

{ 0x86EE2C }
procedure TXAnimationController.Sub_0086EE2C(Value: Boolean);
begin
  if Value then
    Flags := Flags or 1
  else
    Flags := Flags and $FE;
end;

{ 0x86EE40 }
function TXAnimationController.Sub_0086EE40: AnsiString;
begin
  if Current <> nil then
    Result := Current.FName
  else
    Result := '';
end;

{ 0x86EE68 }
function TXAnimationController.Sub_0086EE68: Integer;
var
  V: Integer;
begin
  if Current.Sub_0086E560(CurrentIndex).FAnimationIndex = -1 then
  begin
    V := TXBaseActor(GameObj(Owner).Sub_007C76A8).Animations.Sub_005515FC(
      Current.Sub_0086E560(CurrentIndex).FAnimationName);
    Current.Sub_0086E560(CurrentIndex).FAnimationIndex := V;
    Result := Current.Sub_0086E560(CurrentIndex).FAnimationIndex;
  end
  else
    Result := Current.Sub_0086E560(CurrentIndex).FAnimationIndex;
end;

{ 0x86EEC4 }
function TXAnimationController.Sub_0086EEC4: Integer;
var
  V: Integer;
begin
  if Blend.Sub_0086E560(Member0027).FAnimationIndex = -1 then
  begin
    V := TXBaseActor(GameObj(Owner).Sub_007C76A8).Animations.Sub_005515FC(
      Blend.Sub_0086E560(Member0027).FAnimationName);
    Blend.Sub_0086E560(Member0027).FAnimationIndex := V;
    Result := Blend.Sub_0086E560(Member0027).FAnimationIndex;
  end
  else
    Result := Blend.Sub_0086E560(Member0027).FAnimationIndex;
end;

{ 0x86EF20 }
procedure TXAnimationController.Sub_0086EF20(Sender: TObject);
var
  Handled: Boolean;
begin
  Handled := False;
  OnEvent1088(Sender, Handled);
  if not Handled then Sub_0086EF48(Sender);
end;

{ 0x86EF48: one frame of the owner's actor passed }
procedure TXAnimationController.Sub_0086EF48(Sender: TObject);
var
  Old, X: Integer;
  W: TXLODProxyActor;
  D: TXBaseActor;
begin
  if ((Flags and 1) = 0) or (CycleMode = 0) then Exit;
  if Blend <> nil then
  begin
    if Blend.Sub_0086E560(Member0027) <> nil then
    begin
      Inc(Member0028);
      if Blend.Sub_0086E560(Member0027).FNumberCycle < Member0028 then
      begin
        Member0028 := 1;
        Sub_0086F470(Member0027 + 1);
      end;
    end;
    if Blend.Sub_0086E5E4 - 1 < Member0027 then
    begin
      Sub_0086F6E8;
      Sub_0086F200;
      if Current <> nil then
      begin
        Sub_0086F238(Current);
        if Current <> nil then
        begin
          Sub_0086F4D0(CurrentIndex);
          if Current.Sub_0086E560(CurrentIndex) <> nil then
            GameObj(Owner).Sub_007C8090(Sub_0086EE68, (Flags and 2) <> 0, False)
          else
            Sub_0086F694;
        end;
      end;
      W := GameObj(Owner).FActor;
      if W.FMasterObject.TagObject = W then
      begin
        D := W.FMasterObject;
        D.FStartFrameBlend := W.FStartFrame;
        D.FEndFrameBlend := W.FEndFrame;
        D.FCurrentFrameBlend := W.FField0959;
        D.FStartFrame := W.Member0012;
        D.FEndFrame := W.Member0011;
        D.FCurrentFrame := W.FCurrentFrame;
      end;
    end
    else
      GameObj(Owner).Sub_007C8090(Sub_0086EEC4, False, False);
  end
  else if Current <> nil then
  begin
    Old := CurrentIndex;
    if Current.Sub_0086E560(CurrentIndex) <> nil then
    begin
      Inc(Member0062);
      if Current.Sub_0086E560(CurrentIndex).FNumberCycle < Member0062 then
      begin
        Member0062 := 1;
        Sub_0086F4D0(CurrentIndex + 1);
      end;
    end;
    if Current.Sub_0086E5E4 - 1 < CurrentIndex then
    begin
      Sub_0086F190;
      if CycleMode = 1 then
      begin
        Sub_0086F168(0);
        CurrentIndex := Old;
        GameObj(Owner).FActor.FCurrentFrame := GameObj(Owner).FActor.Member0011;
        GameObj(Owner).FActor.Sub_005688DC;
        Exit;
      end;
      PortStartsAgain := True;                   { PORT }
      try
        Sub_0086F4D0(0);
      finally
        PortStartsAgain := False;
      end;
    end;
    X := Sub_0086EE68;
    if X <> GameObj(Owner).FActor.Member0060 then
      GameObj(Owner).Sub_007C8090(X, False, False);
    if (Member0062 = 1) and (CurrentIndex = 0) then Sub_0086F1C8;
  end;
end;

{ 0x86F168 }
procedure TXAnimationController.Sub_0086F168(Value: Byte);
begin
  CycleMode := Value;
  if Owner <> nil then
    if CycleMode = 0 then
      GameObj(Owner).Sub_007C7794(0)
    else
      GameObj(Owner).Sub_007C7794(2);
end;

{ 0x86F190 }
procedure TXAnimationController.Sub_0086F190;
begin
  if FOnStateEndCyclesReached = '' then Exit;
  if Member0087 < 0 then
    Member0087 := OwnerStateMachine(Owner).Sub_00863C3C(FOnStateEndCyclesReached);
  GameObj(Owner).Sub_007CA4F8(Member0087);
end;

{ 0x86F1C8 }
procedure TXAnimationController.Sub_0086F1C8;
begin
  if FOnStateStartCyclesReached = '' then Exit;
  if Member1197 < 0 then
    Member1197 := OwnerStateMachine(Owner).Sub_00863C3C(FOnStateStartCyclesReached);
  GameObj(Owner).Sub_007CA4F8(Member1197);
end;

{ 0x86F200 }
procedure TXAnimationController.Sub_0086F200;
begin
  if FOnStateFBEndCyclesReached = '' then Exit;
  if Member0025 < 0 then
    Member0025 := OwnerStateMachine(Owner).Sub_00863C3C(FOnStateFBEndCyclesReached);
  GameObj(Owner).Sub_007CA4F8(Member0025);
end;

{ 0x86F238 }
procedure TXAnimationController.Sub_0086F238(Item: TXAnimationCycleItem);
var
  TP: TXTrackPoint;
  SM: TXStateMachine;
begin
  if Item.FAction = actTrackPointPreset then
  begin
    TP := TXTrackPoint(GameObj(Owner).FField0495);
    TP.F4C := '';
    TP.F50 := '';
    TP.Sub_007D5CF4(Item.FTrackPointMoveStep);
    TP.F38 := Item.FTrackPointTurnStep;
    TP.F50 := Item.FTrackPointIdleName;
    TP.Sub_007D20F8(TXTrackPointPreset(Item.GetTrackPointPreset));
    TP.Sub_007D1AA0(1);
  end
  else if Item.FAction = actTrackPoint then
  begin
    TP := TXTrackPoint(GameObj(Owner).FField0495);
    TP.F4C := '';
    TP.F50 := '';
    TP.Sub_007D5CF4(Item.FTrackPointMoveStep);
    TP.F38 := Item.FTrackPointTurnStep;
    TP.Sub_007D1AA0(Item.FTrackPointMode);
    TP.F50 := Item.FTrackPointIdleName;
    TP.Sub_007D2144(nil);
  end
  else if Item.FAction = actExecuteState then
  begin
    SM := OwnerStateMachine(Owner);
    if Item.FExecuteStateIndex < 0 then
      Item.FExecuteStateIndex := SM.Sub_00863C3C(Item.FExecuteStateName)
    else if not SameText(Item.FExecuteStateName, SM.Sub_00863E74(Item.FExecuteStateIndex)) then
      Item.FExecuteStateIndex := SM.Sub_00863C3C(Item.FExecuteStateName);
    if SyncGuardOn[sgKeepHostTarget] then       { PORT }
      with XDMScript.Sub_00705944.F4C.FRecordManager do
        if SyncLeavesBlowEnd(Item.FExecuteStateName, FField0328, FMode, FField0695 = 1) then Exit;
    if SyncGuardOn[sgHoldBlow] then             { PORT }
    begin
      PortHeldUntil := 0;
      if PortStartsAgain then
        with XDMScript.Sub_00705944.F4C.FRecordManager do
          if SyncHoldsBlow(Item.FExecuteStateName, FField0328, FMode, FField0695 = 1) then
          begin
            PortHeldUntil := SyncGameTime + cSyncBlowHeld;
            PortHeldState := Item.FExecuteStateIndex;
            Exit;
          end;
    end;
    GameObj(Owner).Sub_007CA4F8(Item.FExecuteStateIndex);
  end;
end;

{ PORT: HoldBlow: called with every step of the unit while a blow is held }
procedure TXAnimationController.PortHeldBlow;
begin
  if XDMScript.Sub_00705944.F4C.FRecordManager.SyncGameTime < PortHeldUntil then Exit;
  PortHeldUntil := 0;
  if GameObj(Owner).FField0808 and cSyncTagAttack <> 0 then
    GameObj(Owner).Sub_007CA4F8(PortHeldState)
  else
    Inc(SyncGuardCount[sgHoldBlow].Second);
end;

{ 0x86F378 }
function TXAnimationController.Sub_0086F378(Cycles: TXAnimationCycles): TXAnimationCycles;
var
  X: Extended;
  R: TXAnimationCycleItem;
begin
  Result := Cycles;
  if (Cycles <> nil) and Cycles.FIsAlias then
  begin
    X := Cycles.Sub_0086E5E4 - 0.1;
    R := Cycles.Sub_0086E560(Trunc(Sub_0086DF8C * X));
    if R = nil then
      Result := nil
    else
      Result := Member0064.Sub_0086EB38(R.FAnimationName);
    if (Result <> nil) and Result.FIsAlias then
      Result := Sub_0086F378(Result);
  end;
end;

{ 0x86F3F8 }
procedure TXAnimationController.Sub_0086F3F8(const Value: AnsiString);
begin
  if not SameText(Value, FOnStateEndCyclesReached) then
  begin
    FOnStateEndCyclesReached := Value;
    Member0087 := -1;
  end;
end;

{ 0x86F420 }
procedure TXAnimationController.Sub_0086F420(const Value: AnsiString);
begin
  if not SameText(Value, FOnStateStartCyclesReached) then
  begin
    FOnStateStartCyclesReached := Value;
    Member1197 := -1;
  end;
end;

{ 0x86F448 }
procedure TXAnimationController.Sub_0086F448(const Value: AnsiString);
begin
  if not SameText(Value, FOnStateFBEndCyclesReached) then
  begin
    FOnStateFBEndCyclesReached := Value;
    Member0025 := -1;
  end;
end;

{ 0x86F470 }
procedure TXAnimationController.Sub_0086F470(Index: Integer);
var
  I: Integer;
begin
  if Blend <> nil then
  begin
    for I := Index to Blend.Sub_0086E5E4 - 1 do
    begin
      if Blend.Sub_0086E560(I).FAction = actAnimation then
      begin
        Member0027 := I;
        Exit;
      end;
      Sub_0086F238(Blend.Sub_0086E560(I));
    end;
    Member0027 := Blend.Sub_0086E5E4;
  end
  else
    Member0027 := Index;
end;

{ 0x86F4D0 }
procedure TXAnimationController.Sub_0086F4D0(Index: Integer);
var
  I: Integer;
begin
  if Current <> nil then
  begin
    for I := Index to Current.Sub_0086E5E4 - 1 do
    begin
      if Current.Sub_0086E560(I).FAction = actAnimation then
      begin
        CurrentIndex := I;
        Exit;
      end;
      Sub_0086F238(Current.Sub_0086E560(I));
    end;
    CurrentIndex := Current.Sub_0086E5E4;
  end
  else
    CurrentIndex := Index;
end;

{ 0x86F5F4 }
procedure TXAnimationController.Sub_0086F5F4(Source: TXAnimationController);
begin
  if Source = nil then Exit;
  Flags := Source.Flags;
  Member0064 := Source.Member0064;
  Current := Source.Current;
  CurrentIndex := Source.CurrentIndex;
  Member0062 := Source.Member0062;
  CycleMode := Source.CycleMode;
  FOnStateEndCyclesReached := Source.FOnStateEndCyclesReached;
  FOnStateStartCyclesReached := Source.FOnStateStartCyclesReached;
  Blend := Source.Blend;
  Member0027 := Source.Member0027;
  Member0028 := Source.Member0028;
  FOnStateFBEndCyclesReached := Source.FOnStateFBEndCyclesReached;
  Member0087 := Source.Member0087;
  Member1197 := Source.Member1197;
  Member0025 := Source.Member0025;
end;

{ 0x86F66C }
function TXAnimationController.Sub_0086F66C: AnsiString;
begin
  if Blend <> nil then
    Result := Blend.FName
  else
    Result := '';
end;

{ 0x86F694 }
procedure TXAnimationController.Sub_0086F694;
var
  C: TXAnimationCycles;
  I, K: Integer;
begin
  C := Current;
  Current := nil;
  if C <> nil then
  begin
    I := CurrentIndex;
    CurrentIndex := 0;
    if not (acoSkipActions in C.FOptions) then
      for K := I to C.Sub_0086E5E4 - 1 do
        Sub_0086F238(C.Sub_0086E560(K));
  end;
end;

{ 0x86F6E8 }
procedure TXAnimationController.Sub_0086F6E8;
var
  C: TXAnimationCycles;
  I, K: Integer;
begin
  Member1229 := -1;
  C := Blend;
  Blend := nil;
  if C <> nil then
  begin
    I := Member0027;
    Member0027 := 0;
    if not (acoSkipActions in C.FOptions) then
      for K := I to C.Sub_0086E5E4 - 1 do
        Sub_0086F238(C.Sub_0086E560(K));
  end;
end;

{ 0x86F740 }
function TXAnimationController.Sub_0086F740: TXAnimationCycles;
begin
  if Blend <> nil then Result := Blend else Result := Current;
end;

{ 0x86F750 }
function TXAnimationController.Sub_0086F750: Integer;
begin
  if Blend <> nil then Result := Member0027 else Result := CurrentIndex;
end;

{ 0x86F760 }
function TXAnimationController.Sub_0086F760: Integer;
begin
  if Blend <> nil then Result := Member0028 else Result := Member0062;
end;

{ 0x86F770 }
procedure TXAnimationController.Sub_0086F770(const AName: AnsiString; ARepeat, ANotify: Byte);
begin
  Sub_0086F79C(Member0064.Sub_0086EB38(AName), ARepeat, ANotify);
end;

{ 0x86F79C }
procedure TXAnimationController.Sub_0086F79C(Cycles: TXAnimationCycles; ARepeat, ANotify: Byte);
var
  C: TXAnimationCycles;
begin
  C := Sub_0086F378(Cycles);
  if C = Blend then Exit;
  Sub_0086F6E8;
  Blend := C;
  if Blend = nil then Exit;
  Sub_0086F238(Blend);
  if Blend = nil then Exit;
  if ((ARepeat = 0) and (acoRandomCycle in Blend.FOptions)) or (ARepeat = 2) then
    Sub_0086F470(Blend.Sub_0086E680(Member0028))
  else
  begin
    Member0028 := 1;
    Sub_0086F470(0);
  end;
  if Blend.Sub_0086E560(Member0027) <> nil then
  begin
    if Member1229 >= 0 then
    begin
      GameObj(Owner).Sub_007C8090(Member1229, False, True);
      Member1229 := -1;
    end
    else
      GameObj(Owner).Sub_007C8090(Sub_0086EEC4,
        ((ANotify = 0) and (acoRandomFrame in Blend.FOptions)) or (ANotify = 2), True);
    Sub_0086F1C8;
  end
  else
    Sub_0086F6E8;
end;

{ 0x86F894 }
procedure TXAnimationController.Sub_0086F894(const AName: AnsiString; ARepeat, ALoop, ATransition, ANotify: Byte);
begin
  Sub_0086F8C8(Member0064.Sub_0086EB38(AName), ARepeat, ALoop, ATransition, ANotify);
end;

{ 0x86F8C8 }
procedure TXAnimationController.Sub_0086F8C8(Cycles: TXAnimationCycles; ARepeat, ALoop, ATransition,
  ANotify: Byte);
var
  C, Old: TXAnimationCycles;
begin
  C := Sub_0086F378(Cycles);
  if C = Current then Exit;
  Old := Current;
  Sub_0086F6E8;
  Sub_0086F694;
  Current := C;
  if Current = nil then Exit;
  if (Old <> nil) and (Current.FIndex <> Old.FIndex) then
    Blend := Sub_0086F378(Member0064.Sub_0086E828(Old.FIndex, Current.FIndex))
  else
    Blend := nil;
  if ((ALoop = 0) and (acoRandomFrame in Current.FOptions)) or (ALoop = 2) then
    Flags := Flags or 2
  else
    Flags := Flags and $FD;
  if Blend <> nil then
  begin
    Sub_0086F238(Blend);
    if Blend <> nil then
    begin
      if ((ATransition = 0) and (acoRandomCycle in Blend.FOptions)) or (ATransition = 2) then
        Sub_0086F470(Blend.Sub_0086E680(Member0028))
      else
      begin
        Member0028 := 1;
        Sub_0086F470(0);
      end;
      if Blend.Sub_0086E560(Member0027) <> nil then
      begin
        if ((ARepeat = 0) and (acoRandomCycle in Current.FOptions)) or (ARepeat = 2) then
          CurrentIndex := Current.Sub_0086E680(Member0062)
        else
        begin
          Member0062 := 1;
          CurrentIndex := 0;
        end;
        if Member1229 >= 0 then
        begin
          GameObj(Owner).Sub_007C8090(Member1229, False, True);
          Member1229 := -1;
        end
        else
          GameObj(Owner).Sub_007C8090(Sub_0086EEC4,
            ((ANotify = 0) and (acoRandomFrame in Blend.FOptions)) or (ANotify = 2), True);
        Sub_0086F1C8;
        Exit;
      end;
    end;
  end;
  if Current = nil then Exit;
  Sub_0086F238(Current);
  if Current = nil then Exit;
  if ((ARepeat = 0) and (acoRandomCycle in Current.FOptions)) or (ARepeat = 2) then
    Sub_0086F4D0(Current.Sub_0086E680(Member0062))
  else
  begin
    Member0062 := 1;
    Sub_0086F4D0(0);
  end;
  if Current.Sub_0086E560(CurrentIndex) <> nil then
  begin
    if Member1229 >= 0 then
    begin
      GameObj(Owner).Sub_007C8090(Member1229, False, True);
      Member1229 := -1;
    end
    else
      GameObj(Owner).Sub_007C8090(Sub_0086EE68, (Flags and 2) <> 0, True);
    Sub_0086F1C8;
  end
  else
    Sub_0086F694;
end;

{ 0x86FB08 }
procedure TXAnimationController.Sub_0086FB08(const AName: AnsiString; ARepeat, ALoop: Byte);
begin
  Sub_0086FB34(Member0064.Sub_0086EB38(AName), ARepeat, ALoop);
end;

{ 0x86FB34 }
procedure TXAnimationController.Sub_0086FB34(Cycles: TXAnimationCycles; ARepeat, ALoop: Byte);
var
  C: TXAnimationCycles;
begin
  C := Sub_0086F378(Cycles);
  if C = Current then Exit;
  Sub_0086F6E8;
  Sub_0086F694;
  Current := C;
  if Current = nil then Exit;
  if ((ALoop = 0) and (acoRandomFrame in Current.FOptions)) or (ALoop = 2) then
    Flags := Flags or 2
  else
    Flags := Flags and $FD;
  Sub_0086F238(Current);
  if Current = nil then Exit;
  if ((ARepeat = 0) and (acoRandomCycle in Current.FOptions)) or (ARepeat = 2) then
    Sub_0086F4D0(Current.Sub_0086E680(Member0062))
  else
  begin
    Member0062 := 1;
    Sub_0086F4D0(0);
  end;
  if Current.Sub_0086E560(CurrentIndex) <> nil then
  begin
    if Member1229 >= 0 then
    begin
      GameObj(Owner).Sub_007C8090(Member1229, False, True);
      Member1229 := -1;
    end
    else
      GameObj(Owner).Sub_007C8090(Sub_0086EE68, (Flags and 2) <> 0, True);
    Sub_0086F1C8;
  end
  else
    Sub_0086F694;
end;

{ 0x86FC3C }
procedure TXAnimationController.Sub_0086FC3C(const AName: AnsiString; ARandom, ABlend: Boolean);
begin
  Sub_0086FC7C(GameObj(Owner).FActor.FMasterObject.Animations.Sub_005515FC(AName), ARandom, ABlend);
end;

{ 0x86FC7C }
procedure TXAnimationController.Sub_0086FC7C(Index: Integer; ARandom, ABlend: Boolean);
begin
  Sub_0086F6E8;
  Sub_0086F694;
  GameObj(Owner).Sub_007C8090(Index, ARandom, ABlend);
end;

{ 0x86FCB0 }
procedure TXAnimationController.Sub_0086FCB0(const AName: AnsiString; ARandom, ABlend: Boolean);
begin
  Sub_0086FCF0(GameObj(Owner).FActor.FMasterObject.Animations.Sub_005515FC(AName), ARandom, ABlend);
end;

{ 0x86FCF0 }
procedure TXAnimationController.Sub_0086FCF0(Index: Integer; ARandom, ABlend: Boolean);
begin
  GameObj(Owner).Sub_007C8090(Index, ARandom, ABlend);
end;

{ 0x86FD08 }
procedure TXAnimationController.Sub_0086FD08(const AName: AnsiString);
begin
  Member1229 := GameObj(Owner).FActor.FMasterObject.Animations.Sub_005515FC(AName);
end;

{ 0x86FD30 }
procedure TXAnimationController.Sub_0086FD30(Value: Integer);
begin
  Member1229 := Value;
end;

{ 0x86FD34 }
procedure TXAnimationController.Sub_0086FD34(Stream: TStream);
var
  SCurrent, SDiscard, SBlend: AnsiString;
begin
  if Stream = nil then Exit;
  SCurrent := ValueReader.Sub_00846A44(Stream);
  if Member0064 <> nil then Sub_0086FB08(SCurrent, 0, 0);
  Stream.Read(CurrentIndex, 4);
  Stream.Read(Member0062, 4);
  SDiscard := ValueReader.Sub_00846A44(Stream);
  Stream.Read(Flags, 1);
  Stream.Read(CycleMode, 1);
  Sub_0086F3F8(ValueReader.Sub_00846A44(Stream));
  Sub_0086F420(ValueReader.Sub_00846A44(Stream));
  SBlend := ValueReader.Sub_00846A44(Stream);
  if Member0064 <> nil then Sub_0086F770(SBlend, 0, 0);
  Stream.Read(Member0027, 4);
  Stream.Read(Member0028, 4);
  Sub_0086F448(ValueReader.Sub_00846A44(Stream));
  Stream.Seek(Int64(8), soCurrent);
end;

{ 0x86FE70 }
procedure TXAnimationController.Sub_0086FE70(Stream: TStream);
begin
  if Stream = nil then Exit;
  if Current <> nil then
    ValueReader.Sub_00846A88(Stream, Current.FName)
  else
    ValueReader.Sub_00846A88(Stream, '');
  Stream.Write(CurrentIndex, 4);
  Stream.Write(Member0062, 4);
  ValueReader.Sub_00846A88(Stream, Sub_0086EE40);
  Stream.Write(Flags, 1);
  Stream.Write(CycleMode, 1);
  ValueReader.Sub_00846A88(Stream, FOnStateEndCyclesReached);
  ValueReader.Sub_00846A88(Stream, FOnStateStartCyclesReached);
  if Blend <> nil then
    ValueReader.Sub_00846A88(Stream, Blend.FName)
  else
    ValueReader.Sub_00846A88(Stream, '');
  Stream.Write(Member0027, 4);
  Stream.Write(Member0028, 4);
  ValueReader.Sub_00846A88(Stream, FOnStateFBEndCyclesReached);
  Sub_004C31D4(Stream, 8);
end;

{ ---------------------------------------------------------------- TXAnimationsLibrary }

{ 0x86FF88 }
constructor TXAnimationsLibrary.Create;
begin
  FCyclesList := TXAnimationCyclesList.Create;
  FCyclesList.FLibrary := Self;
  FItems := TPersistentObjectList.Create;
  inherited Create;
end;

{ 0x86FFE4 }
destructor TXAnimationsLibrary.Destroy;
begin
  Sub_00870054;
  FItems.Free;
  FCyclesList.Free;
  inherited Destroy;
end;

{ 0x870020 }
function TXAnimationsLibrary.Sub_00870020(const AName: AnsiString): TXAnimationCyclesList;
begin
  Result := TXAnimationCyclesList.Create;
  Result.FLibrary := Self;
  Result.FName := AName;
  FItems.Add(Result);
end;

{ 0x870054 }
procedure TXAnimationsLibrary.Sub_00870054;
begin
  FItems.Clean;
  FCyclesList.Sub_0086EADC;
end;

{ 0x87006C }
function TXAnimationsLibrary.Sub_0087006C(Index: Integer): TXAnimationCyclesList;
begin
  if (Index >= 0) and (Index < Sub_008700B0) then
    Result := TXAnimationCyclesList(FItems.Get(Index))
  else
    Result := nil;
end;

{ 0x870094 }
function TXAnimationsLibrary.Sub_00870094(const AName: AnsiString): TXAnimationCyclesList;
begin
  Result := Sub_0087006C(Sub_008701F0(AName));
end;

{ 0x8700B0 }
function TXAnimationsLibrary.Sub_008700B0: Integer;
begin
  Result := FItems.Count;
end;

{ 0x8700B8 }
procedure TXAnimationsLibrary.Sub_008700B8(const AFileName: AnsiString);
var
  P: TOSWParserEx;
  I: Integer;
  N: TOSWParserStruct;
  L: TXAnimationCyclesList;
  S: AnsiString;
begin
  P := TOSWParserEx.Create;
  try
    Sub_00870054;
    ValueReader.Sub_00846924(AFileName, S);
    FFileName := S;
    P.Sub_008990CC(AFileName);
    for I := 0 to P.Sub_0089909C - 1 do
    begin
      N := P.Sub_008990A4(I);
      L := Sub_00870020(N.Sub_00896BAC('Name', ''));
      L.Sub_0086EB98(N.Sub_00896BAC('FileName', ''));
    end;
  finally
    P.Free;
  end;
end;

{ 0x8701F0 }
function TXAnimationsLibrary.Sub_008701F0(const AName: AnsiString): Integer;
begin
  for Result := Sub_008700B0 - 1 downto 0 do
    if SameText(Sub_0087006C(Result).FName, AName) then Exit;
  Result := -1;
end;

end.
