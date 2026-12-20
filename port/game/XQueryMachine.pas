unit XQueryMachine;
{$I oc3.inc}

{ Query machine of the scripted quest/dialog system (native unit XQueryMachine, code 0x5E0A48..0x5E4C37).
  Ported from this repository's decomp/ recovery and checked against the disassembly of the game binary.
  Classes (VMTs): TXExecutedEvent 0x5E05E8 (size $0C), TXResult 0x5E0644 ($70), TXResults 0x5E073C ($0C),
  TXQuery 0x5E0794 ($48), TXQueries 0x5E084C ($0C), TXQueryMachine 0x5E08A4 ($A0, parent TOSWUpdateAbleComponent).
  Fields of TXResult/TXQuery/TXQueryMachine keep their native offsets as names (F<hex>), the names used by the
  script API unit XDScriptQueryMachine. Queries and results are kept in parser files (OSWSerializer); nothing of
  this unit is streamed as a binary block. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWPersistentClasses, OSWSerializer, XStateMachine, XLocaleTable;

const
  { the event kinds passed to TXQueryMachine.Sub_005E2AE0 }
  qoeNone = 0; qoeParser = 1; qoeCreate = 2; qoeSelect = 3; qoeClose = 4; qoeCollide = 5; qoeUncollide = 6;
  qoeProgress = 7;

var
  { 0x8F792C: names of the event kinds (looked up by the script API with OSWSerializer.Sub_00895358) }
  G008F792C: array[0..7] of AnsiString = ('qoeNone', 'qoeParser', 'qoeCreate', 'qoeSelect', 'qoeClose',
    'qoeCollide', 'qoeUncollide', 'qoeProgress');

type
  TXQueryMachine = class;
  TXQueries = class;
  TXQuery = class;
  TXResults = class;

  { the event being executed by the state machine (sender query/result and kind) }
  TXExecutedEvent = class(TObject)
  public
    F4: TObject;                                 { 04 sender (TXQuery or TXResult) }
    F8: Byte;                                    { 08 kind (qoe*) }
    constructor Create(Sender: TObject; Kind: Byte);                           { 0x5E0A48 }
  end;

  TXResult = class(TObject)
  public
    F4: TXResults;                               { 04 owner }
    F8: AnsiString;                              { 08 ID }
    FC: AnsiString;                              { 0C Table }
    F10: AnsiString;                             { 10 Key }
    F14: Boolean;                                { 14 Enable }
    F15: Boolean;                                { 15 Visible }
    F18: AnsiString;                             { 18 NextQuery }
    F1C: AnsiString;                             { 1C Icon }
    F20: AnsiString;                             { 20 Style }
    F24: AnsiString;                             { 24 OnParser }
    F28: AnsiString;                             { 28 OnCreate }
    F2C: AnsiString;                             { 2C OnSelect }
    F30: Integer;                                { 30 TagInteger }
    F34: AnsiString;                             { 34 TagString }
    F38: Single;                                 { 38 TagFloat }
    F3C: AnsiString;                             { 3C TargetObject }
    F40: Integer;                                { 40 TargetUniqID }
    F44: AnsiString;                             { 44 TargetPlayerName }
    F48: AnsiString;                             { 48 TargetCustomName }
    F4C: AnsiString;                             { 4C TargetQueryID }
    F50: Integer;                                { 50 TargetMarkerID }
    F54: Boolean;                                { 54 TargetDoCollide }
    F55: Boolean;                                { 55 TargetDoUncollide }
    F58: AnsiString;                             { 58 TargetOnCollide }
    F5C: AnsiString;                             { 5C TargetOnUncollide }
    F60: AnsiString;                             { 60 DisableQueryID }
    F64: AnsiString;                             { 64 DisableResultID }
    F68: AnsiString;                             { 68 NextResultID }
    F6C: TOSWParserStruct;                       { 6C Custom }
    constructor Create(AOwner: TXResults);                                     { 0x5E0A78 }
    destructor Destroy; override;                                              { 0x5E0B74 }
    procedure Sub_005E0BA4(Source: TXResult);                                  { assign }
    procedure Sub_005E0CCC(Node: TOSWParserStruct);                            { load from a parser node }
    procedure Sub_005E1240(Node: TOSWParserStruct);                            { save to a parser node }
    function Sub_005E1680: TXQueryMachine;                                     { the machine (nil if detached) }
    function Sub_005E16A4: TXQuery;                                            { the owner query }
    function Sub_005E16B4: AnsiString;                                         { localized text (Table, Key) }
    procedure Sub_005E16F4(const Proc: AnsiString; Kind: Byte);               { execute a state }
    procedure Sub_005E1718;                                                    { OnParser }
    procedure Sub_005E1730;                                                    { OnCreate }
    procedure Sub_005E1748;                                                    { OnSelect }
    procedure Sub_005E1760;                                                    { OnCollide }
    procedure Sub_005E1778;                                                    { OnUncollide }
  end;

  TXResults = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 TXResult }
    FOwner: TXQuery;                             { 08 }
    constructor Create(AOwner: TXQuery);                                       { 0x5E1790 }
    destructor Destroy; override;                                              { 0x5E17D4 }
    procedure Sub_005E1808(Source: TXResults);                                 { assign }
    function Sub_005E184C: TXResult;                                           { add a new result }
    procedure Sub_005E18E8(Index: Integer);                                    { delete (and free) }
    function Sub_005E1900(Index: Integer): TXResult;                           { insert a new result }
    function Sub_005E19A4(Item: TXResult): Integer;                            { remove (and free) }
    function Sub_005E19B0: Integer;                                            { count }
    procedure Sub_005E19B8;                                                    { clear (free all) }
    function Sub_005E19C4(Item: TXResult): Integer;                            { index of }
    function Sub_005E19D0(const ID: AnsiString): Integer;                      { index by ID, -1 }
    function Sub_005E1A18(Index: Integer): TXResult;                           { item (nil out of range) }
    function Sub_005E1A3C(const ID: AnsiString): TXResult;                     { item by ID }
    function Sub_005E1A8C(const ID: AnsiString): TXResult;                     { item by ID, created if absent }
    procedure Sub_005E1B04(Node: TOSWParserStruct);                            { load 'results' }
    procedure Sub_005E1B70(Node: TOSWParserStruct);                            { save 'results' }
  end;

  TXQuery = class(TObject)
  public
    F4: TXQueries;                               { 04 owner }
    F8: TXResults;                               { 08 results }
    FC: AnsiString;                              { 0C ID }
    F10: AnsiString;                             { 10 Table }
    F14: AnsiString;                             { 14 Key }
    F18: Boolean;                                { 18 Clear }
    F19: Boolean;                                { 19 History }
    F1C: AnsiString;                             { 1C Icon }
    F20: AnsiString;                             { 20 Style }
    F24: AnsiString;                             { 24 Caption }
    F28: AnsiString;                             { 28 BackgroundImage }
    F2C: Integer;                                { 2C Priority }
    F30: AnsiString;                             { 30 OnCreate }
    F34: AnsiString;                             { 34 OnParser }
    F38: AnsiString;                             { 38 OnClose }
    F3C: AnsiString;                             { 3C OnProgress }
    F40: Boolean;                                { 40 Enable }
    F41: Boolean;                                { 41 Visible }
    F42: Boolean;                                { 42 Unique }
    F43: Boolean;                                { 43 UniqueEnable }
    F44: TOSWParserStruct;                       { 44 Custom }
    constructor Create(AOwner: TXQueries);                                     { 0x5E1BE0 }
    destructor Destroy; override;                                              { 0x5E1CA8 }
    procedure Sub_005E1CE0(Source: TXQuery);                                   { assign }
    procedure Sub_005E1DB4(Node: TOSWParserStruct);                            { load from a parser node }
    procedure Sub_005E2134(Node: TOSWParserStruct);                            { save to a parser node }
    function Sub_005E23E0: TXQueryMachine;                                     { the machine }
    function Sub_005E23F0: AnsiString;                                         { localized text (Table, Key) }
    function Sub_005E2430: AnsiString;                                         { localized caption (Table, Caption) }
    procedure Sub_005E2470(const Proc: AnsiString; Kind: Byte);               { execute a state }
    procedure Sub_005E2494;                                                    { OnCreate (+ results) }
    procedure Sub_005E24D4;                                                    { OnParser (+ results) }
    procedure Sub_005E2514;                                                    { OnClose }
    procedure Sub_005E252C;                                                    { OnProgress }
  end;

  TXQueries = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 TXQuery }
    FOwner: TXQueryMachine;                      { 08 }
    constructor Create(AOwner: TXQueryMachine);                                { 0x5E2544 }
    destructor Destroy; override;                                              { 0x5E2588 }
    function Sub_005E25BC: TXQuery;                                            { add a new query }
    procedure Sub_005E263C(Index: Integer);                                    { delete (and free) }
    function Sub_005E2654(Index: Integer): TXQuery;                            { insert a new query }
    function Sub_005E26DC(Item: TXQuery): Integer;                             { remove (and free) }
    function Sub_005E26E8: Integer;                                            { count }
    procedure Sub_005E26F0;                                                    { clear (free all) }
    function Sub_005E26FC(Item: TXQuery): Integer;                             { index of }
    function Sub_005E2708(const ID: AnsiString): Integer;                      { index by ID, -1 }
    function Sub_005E2750(Index: Integer): TXQuery;                            { item (nil out of range) }
    function Sub_005E2774(const ID: AnsiString): TXQuery;                      { item by ID }
    function Sub_005E27C4(const ID: AnsiString): TXQuery;                      { item by ID, created if absent }
    procedure Sub_005E283C(Node: TOSWParserStruct; Clear: Boolean);            { load 'queries' }
    procedure Sub_005E28AC(Node: TOSWParserStruct);                            { save 'queries' }
  end;

  TXQueryMachine = class(TOSWUpdateAbleComponent)
  public
    F30: TXStateMachine;                         { 30 the state machine (owner object = Self) }
    F34: TXExecutedEvent;                        { 34 current event }
    F38: TPersistentObjectList;                  { 38 stack of outer events }
    F3C: TStringList;                            { 3C query files }
    F40: AnsiString;                             { 40 OnInitial }
    F44: AnsiString;                             { 44 OnAfterLoad }
    F48: AnsiString;                             { 48 OnBeforeSave }
    F4C: TXQueries;                              { 4C queries (templates) }
    F50: TXLocaleTableList;                      { 50 locale tables (set by the owner, TXResource +$13C) }
    F54: TXQueries;                              { 54 custom queries }
    F58: AnsiString;                             { 58 CustomOnInitial }
    F5C: AnsiString;                             { 5C CustomOnAfterLoad }
    F60: AnsiString;                             { 60 CustomOnBeforeSave }
    F64: TXQueries;                              { 64 quest queries }
    F68: AnsiString;                             { 68 QuestOnInitial }
    F6C: AnsiString;                             { 6C QuestOnAfterLoad }
    F70: AnsiString;                             { 70 QuestOnBeforeSave }
    F74: AnsiString;                             { 74 QuestOnProgress }
    F78: Integer;                                { 78 QuestProgressInterval (ms) }
    F7C: Integer;                                { 7C (alignment) }
    F80: Double;                                 { 80 progress accumulator }
    F88: AnsiString;                             { 88 QuestOnAfterBattle }
    F8C: AnsiString;                             { 8C QuestOnBeforeBattle }
    F90: AnsiString;                             { 90 QuestOnChangeArmy }
    F94: AnsiString;                             { 94 QuestOnChangeInventory }
    F98: AnsiString;                             { 98 QuestOnCollideObject }
    F9C: AnsiString;                             { 9C QuestOnUncollideObject }
    { slot 11 (+$2C) 0x5E2924; AOwner is the TXProject (its cadencer drives the machine) }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;                                              { 0x5E2A88 }
    { slot 12 (+$30) 0x5E4B60: quest progress timer }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_005E291C(Cadencer: TObject);                                 { subscribe to a cadencer }
    procedure Sub_005E2AE0(const Proc: AnsiString; Sender: TObject; Kind: Byte); { execute a state }
    procedure Sub_005E2B68(Node: TOSWParserStruct);                            { load from a parser node }
    procedure Sub_005E3108(Node: TOSWParserStruct);                            { save to a parser node }
    procedure Sub_005E3518(const FileName: AnsiString);                        { save to a parser file }
    procedure Sub_005E3574(const FileName: AnsiString);                        { load a parser file }
    function Sub_005E3620: TXQuery;                                            { last custom query }
    function Sub_005E3640(const ID: AnsiString): TXQuery;                      { custom query by ID }
    procedure Sub_005E364C(const ID: AnsiString);                              { delete a custom query }
    procedure Sub_005E366C;                                                    { delete the last custom query }
    function Sub_005E3694(const ID: AnsiString): TXQuery;                      { custom query from a template }
    procedure Sub_005E36CC;                                                    { clear the custom queries }
    function Sub_005E36D8: Integer;                                            { custom query count }
    procedure Sub_005E36E4(const FileName: AnsiString);                        { save the custom queries }
    procedure Sub_005E37F8(const FileName: AnsiString);                        { load the custom queries }
    function Sub_005E3978: TXQuery;                                            { last quest query }
    function Sub_005E3998(const ID: AnsiString): TXQuery;                      { quest query by ID }
    procedure Sub_005E39A4(const ID: AnsiString);                              { delete a quest query }
    procedure Sub_005E39C4;                                                    { delete the last quest query }
    function Sub_005E39EC(const ID: AnsiString): TXQuery;                      { quest query from a template }
    function Sub_005E3A24(const ID: AnsiString): TXQuery;                      { new quest query from a template }
    procedure Sub_005E3A54;                                                    { clear the quest queries }
    function Sub_005E3A60: Integer;                                            { quest query count }
    procedure Sub_005E3A6C(const FileName: AnsiString);                        { save the quest }
    procedure Sub_005E3D34(const FileName: AnsiString);                        { load the quest }
    procedure Sub_005E40E8(const FileName: AnsiString; States, Variables, Queries, Custom, Quest: Boolean); { save runtime }
    procedure Sub_005E4594(const FileName: AnsiString; States, Variables, Queries, Custom, Quest: Boolean); { load runtime }
  end;

{ unit-level forms (the native routines take the object in EAX; the script API calls them this way) }
procedure Sub_005E18E8(Results: TXResults; Index: Integer);
function Sub_005E19A4(Results: TXResults; Item: TXResult): Integer;
function Sub_005E19B0(Results: TXResults): Integer;
function Sub_005E19C4(Results: TXResults; Item: TXResult): Integer;
procedure Sub_005E263C(Queries: TXQueries; Index: Integer);
function Sub_005E26DC(Queries: TXQueries; Item: TXQuery): Integer;
function Sub_005E26E8(Queries: TXQueries): Integer;
function Sub_005E26FC(Queries: TXQueries; Item: TXQuery): Integer;
procedure Sub_005E37F8(Machine: TXQueryMachine; const FileName: AnsiString);
function Sub_005E3640(Machine: TXQueryMachine; const ID: AnsiString): TXQuery;
procedure Sub_005E36CC(Machine: TXQueryMachine);
function Sub_005E36D8(Machine: TXQueryMachine): Integer;
function Sub_005E3998(Machine: TXQueryMachine; const ID: AnsiString): TXQuery;
procedure Sub_005E3A54(Machine: TXQueryMachine);
function Sub_005E3A60(Machine: TXQueryMachine): Integer;

implementation

uses
  OSWApplicationFileIO, OSWCadencer, XDateTimeManager, XProject;

{ ---------------------------------------------------------------- TXExecutedEvent }

constructor TXExecutedEvent.Create(Sender: TObject; Kind: Byte);
begin
  inherited Create;
  F4 := Sender;
  F8 := Kind;
end;

{ ---------------------------------------------------------------- TXResult }

constructor TXResult.Create(AOwner: TXResults);
begin
  inherited Create;
  F4 := AOwner;
  F8 := '';
  FC := '';
  F10 := '';
  F14 := True;
  F15 := True;
  F18 := '';
  F1C := '';
  F20 := '';
  F24 := '';
  F28 := '';
  F2C := '';
  F30 := 0;
  F34 := '';
  F38 := 0;
  F3C := '';
  F40 := 0;
  F44 := '';
  F48 := '';
  F4C := '';
  F50 := 0;
  F54 := False;
  F55 := False;
  F58 := '';
  F5C := '';
  F60 := '';
  F64 := '';
  F68 := '';
  F6C := TOSWParserStruct.Create(nil);
end;

destructor TXResult.Destroy;
begin
  F6C.Free;
  inherited Destroy;
end;

procedure TXResult.Sub_005E0BA4(Source: TXResult);
begin
  if Source = nil then Exit;
  F8 := Source.F8;
  FC := Source.FC;
  F10 := Source.F10;
  F14 := Source.F14;
  F15 := Source.F15;
  F18 := Source.F18;
  F1C := Source.F1C;
  F20 := Source.F20;
  F24 := Source.F24;
  F28 := Source.F28;
  F2C := Source.F2C;
  F30 := Source.F30;
  F34 := Source.F34;
  F38 := Source.F38;
  F3C := Source.F3C;
  F40 := Source.F40;
  F44 := Source.F44;
  F48 := Source.F48;
  F4C := Source.F4C;
  F50 := Source.F50;
  F54 := Source.F54;
  F55 := Source.F55;
  F58 := Source.F58;
  F5C := Source.F5C;
  F60 := Source.F60;
  F64 := Source.F64;
  F68 := Source.F68;
  F6C.Sub_00895878;
  F6C.Sub_00898270(Source.F6C, True);
end;

procedure TXResult.Sub_005E0CCC(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  F8 := Node.Sub_00896BAC('ID', '');
  FC := Node.Sub_00896BAC('Table', '');
  F10 := Node.Sub_00896BAC('Key', '');
  F14 := Node.Sub_008967B4('Enable', True);
  F15 := Node.Sub_008967B4('Visible', True);
  F18 := Node.Sub_00896BAC('NextQuery', '');
  F1C := Node.Sub_00896BAC('Icon', '');
  F20 := Node.Sub_00896BAC('Style', '');
  F24 := Node.Sub_00896BAC('OnParser', '');
  F28 := Node.Sub_00896BAC('OnCreate', '');
  F2C := Node.Sub_00896BAC('OnSelect', '');
  F30 := Node.Sub_00896A8C('TagInteger', 0);
  F34 := Node.Sub_00896BAC('TagString', '');
  F38 := Node.Sub_00896B1C('TagFloat', 0);
  F3C := Node.Sub_00896BAC('TargetObject', '');
  F40 := Node.Sub_00896A8C('TargetUniqID', 0);
  F44 := Node.Sub_00896BAC('TargetPlayerName', '');
  F48 := Node.Sub_00896BAC('TargetCustomName', '');
  F4C := Node.Sub_00896BAC('TargetQueryID', '');
  F50 := Node.Sub_00896A8C('TargetMarkerID', 0);
  F54 := Node.Sub_008967B4('TargetDoCollide', False);
  F55 := Node.Sub_008967B4('TargetDoUncollide', False);
  F58 := Node.Sub_00896BAC('TargetOnCollide', '');
  F5C := Node.Sub_00896BAC('TargetOnUncollide', '');
  F60 := Node.Sub_00896BAC('DisableQueryID', '');
  F64 := Node.Sub_00896BAC('DisableResultID', '');
  F68 := Node.Sub_00896BAC('NextResultID', '');
  Child := Node.Sub_008959F8('Custom');
  F6C.Sub_00895878;
  F6C.Sub_00898270(Child, True);
end;

procedure TXResult.Sub_005E1240(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.Sub_00897E44('ID', F8, '');
  Node.Sub_00897E44('Table', FC, '');
  Node.Sub_00897E44('Key', F10, '');
  Node.Sub_00897F78('Enable', F14, True);
  Node.Sub_00897F78('Visible', F15, True);
  Node.Sub_00897E44('NextQuery', F18, '');
  Node.Sub_00897E44('Icon', F1C, '');
  Node.Sub_00897E44('Style', F20, '');
  Node.Sub_00897E44('OnParser', F24, '');
  Node.Sub_00897E44('OnCreate', F28, '');
  Node.Sub_00897E44('OnSelect', F2C, '');
  Node.Sub_00897DB8('TagInteger', F30, 0);
  Node.Sub_00897E44('TagString', F34, '');
  Node.Sub_00897EE8('TagFloat', F38, 0);
  Node.Sub_00897E44('TargetObject', F3C, '');
  Node.Sub_00897DB8('TargetUniqID', F40, 0);
  Node.Sub_00897E44('TargetPlayerName', F44, '');
  Node.Sub_00897E44('TargetCustomName', F48, '');
  Node.Sub_00897E44('TargetQueryID', F4C, '');
  Node.Sub_00897DB8('TargetMarkerID', F50, 0);
  Node.Sub_00897F78('TargetDoCollide', F54, False);
  Node.Sub_00897F78('TargetDoUncollide', F55, False);
  Node.Sub_00897E44('TargetOnCollide', F58, '');
  Node.Sub_00897E44('TargetOnUncollide', F5C, '');
  Node.Sub_00897E44('DisableQueryID', F60, '');
  Node.Sub_00897E44('DisableResultID', F64, '');
  Node.Sub_00897E44('NextResultID', F68, '');
  Node.Sub_00895430('Custom').Sub_00898270(F6C, True);
end;

function TXResult.Sub_005E1680: TXQueryMachine;
begin
  if (F4 <> nil) and (F4.FOwner <> nil) and (F4.FOwner.F4 <> nil) then
    Result := F4.FOwner.F4.FOwner
  else
    Result := nil;
end;

function TXResult.Sub_005E16A4: TXQuery;
begin
  if F4 <> nil then
    Result := F4.FOwner
  else
    Result := nil;
end;

function TXResult.Sub_005E16B4: AnsiString;
var
  M: TXQueryMachine;
  T: TXLocaleTableList;
begin
  M := Sub_005E1680;
  if (M <> nil) and (M.F50 <> nil) then
  begin
    T := M.F50;
    Result := T.Sub_005DE22C(FC, F10, T.FField10);
  end
  else
    Result := '';
end;

procedure TXResult.Sub_005E16F4(const Proc: AnsiString; Kind: Byte);
var
  M: TXQueryMachine;
begin
  M := Sub_005E1680;
  if M <> nil then
    M.Sub_005E2AE0(Proc, Self, Kind);
end;

procedure TXResult.Sub_005E1718;
begin
  if F24 <> '' then Sub_005E16F4(F24, qoeParser);
end;

procedure TXResult.Sub_005E1730;
begin
  if F28 <> '' then Sub_005E16F4(F28, qoeCreate);
end;

procedure TXResult.Sub_005E1748;
begin
  if F2C <> '' then Sub_005E16F4(F2C, qoeSelect);
end;

procedure TXResult.Sub_005E1760;
begin
  if F58 <> '' then Sub_005E16F4(F58, qoeCollide);
end;

procedure TXResult.Sub_005E1778;
begin
  { the game runs TargetOnCollide (+$58) here too, not TargetOnUncollide (0x5E177B) }
  if F58 <> '' then Sub_005E16F4(F58, qoeUncollide);
end;

{ ---------------------------------------------------------------- TXResults }

constructor TXResults.Create(AOwner: TXQuery);
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FOwner := AOwner;
end;

destructor TXResults.Destroy;
begin
  Sub_005E19B8;
  FItems.Free;
  inherited Destroy;
end;

procedure TXResults.Sub_005E1808(Source: TXResults);
var
  I, N: Integer;
  Item: TXResult;
begin
  if Source = nil then Exit;
  Sub_005E19B8;
  N := Source.Sub_005E19B0;
  for I := 0 to N - 1 do
  begin
    Item := Source.Sub_005E1A18(I);
    Sub_005E184C.Sub_005E0BA4(Item);
  end;
end;

function TXResults.Sub_005E184C: TXResult;
begin
  Result := TXResult.Create(Self);
  Result.F8 := 'r.' + FOwner.FC + '.' + AnsiString(IntToStr(FItems.Count));
  FItems.Sub_0089DD90(Result);
end;

procedure TXResults.Sub_005E18E8(Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
    FItems.Sub_0089E128(Index);
end;

function TXResults.Sub_005E1900(Index: Integer): TXResult;
begin
  Result := TXResult.Create(Self);
  Result.F8 := 'r.' + FOwner.FC + '.' + AnsiString(IntToStr(FItems.Count));
  FItems.Sub_0089DF80(Index, Result);
end;

function TXResults.Sub_005E19A4(Item: TXResult): Integer;
begin
  Result := FItems.Sub_0089E150(Item);
end;

function TXResults.Sub_005E19B0: Integer;
begin
  Result := FItems.Count;
end;

procedure TXResults.Sub_005E19B8;
begin
  FItems.Clean;
end;

function TXResults.Sub_005E19C4(Item: TXResult): Integer;
begin
  Result := FItems.Sub_0089DF38(Item);
end;

function TXResults.Sub_005E19D0(const ID: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXResult(FItems.Sub_0089DF30(I)).F8) then
    begin
      Result := I;
      Break;
    end;
end;

function TXResults.Sub_005E1A18(Index: Integer): TXResult;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXResult(FItems.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXResults.Sub_005E1A3C(const ID: AnsiString): TXResult;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXResult(FItems.Sub_0089DF30(I)).F8) then
    begin
      Result := TXResult(FItems.Sub_0089DF30(I));
      Break;
    end;
end;

function TXResults.Sub_005E1A8C(const ID: AnsiString): TXResult;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXResult(FItems.Sub_0089DF30(I)).F8) then
    begin
      Result := TXResult(FItems.Sub_0089DF30(I));
      Break;
    end;
  if Result = nil then
  begin
    Result := TXResult.Create(Self);
    Result.F8 := ID;
    FItems.Sub_0089DD90(Result);
  end;
end;

procedure TXResults.Sub_005E1B04(Node: TOSWParserStruct);
var
  L, C: TOSWParserStruct;
  I, N: Integer;
begin
  if Node = nil then Exit;
  Sub_005E19B8;
  L := Node.Sub_008959F8('results');
  if L = nil then Exit;
  N := L.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    C := L.Sub_00895D5C(I);
    Sub_005E184C.Sub_005E0CCC(C);
  end;
end;

procedure TXResults.Sub_005E1B70(Node: TOSWParserStruct);
var
  S, C: TOSWParserStruct;
  I, N: Integer;
begin
  if Node = nil then Exit;
  S := Node.Sub_00895430('results');
  N := Sub_005E19B0;
  for I := 0 to N - 1 do
  begin
    C := S.Sub_00895430('*');
    Sub_005E1A18(I).Sub_005E1240(C);
  end;
end;

{ ---------------------------------------------------------------- TXQuery }

constructor TXQuery.Create(AOwner: TXQueries);
begin
  inherited Create;
  F4 := AOwner;
  F8 := TXResults.Create(Self);
  FC := '';
  F10 := '';
  F14 := '';
  F18 := True;
  F19 := True;
  F1C := '';
  F20 := '';
  F24 := '';
  F28 := '';
  F2C := 0;
  F30 := '';
  F34 := '';
  F38 := '';
  F3C := '';
  F40 := True;
  F41 := True;
  F42 := False;
  F43 := False;
  F44 := TOSWParserStruct.Create(nil);
end;

destructor TXQuery.Destroy;
begin
  F44.Free;
  F8.Free;
  inherited Destroy;
end;

procedure TXQuery.Sub_005E1CE0(Source: TXQuery);
begin
  if Source = nil then Exit;
  FC := Source.FC;
  F10 := Source.F10;
  F14 := Source.F14;
  F18 := Source.F18;
  F19 := Source.F19;
  F1C := Source.F1C;
  F20 := Source.F20;
  F24 := Source.F24;
  F28 := Source.F28;
  F2C := Source.F2C;
  F30 := Source.F30;
  F34 := Source.F34;
  F38 := Source.F38;
  F8.Sub_005E1808(Source.F8);
  F3C := Source.F3C;
  F40 := Source.F40;
  F41 := Source.F41;
  F42 := Source.F42;
  F43 := Source.F43;
  F44.Sub_00895878;
  F44.Sub_00898270(Source.F44, True);
end;

procedure TXQuery.Sub_005E1DB4(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  FC := Node.Sub_00896BAC('ID', '');
  F10 := Node.Sub_00896BAC('Table', '');
  F14 := Node.Sub_00896BAC('Key', '');
  F18 := Node.Sub_008967B4('Clear', True);
  F19 := Node.Sub_008967B4('History', True);
  F1C := Node.Sub_00896BAC('Icon', '');
  F20 := Node.Sub_00896BAC('Style', '');
  F24 := Node.Sub_00896BAC('Caption', '');
  F28 := Node.Sub_00896BAC('BackgroundImage', '');
  F2C := Node.Sub_00896A8C('Priority', 0);
  F30 := Node.Sub_00896BAC('OnCreate', '');
  F34 := Node.Sub_00896BAC('OnParser', '');
  F38 := Node.Sub_00896BAC('OnClose', '');
  F8.Sub_005E1B04(Node);
  F3C := Node.Sub_00896BAC('OnProgress', '');
  F40 := Node.Sub_008967B4('Enable', True);
  F41 := Node.Sub_008967B4('Visible', True);
  F42 := Node.Sub_008967B4('Unique', False);
  F43 := Node.Sub_008967B4('UniqueEnable', False);
  Child := Node.Sub_008959F8('Custom');
  F44.Sub_00895878;
  F44.Sub_00898270(Child, True);
end;

procedure TXQuery.Sub_005E2134(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.Sub_00897E44('ID', FC, '');
  Node.Sub_00897E44('Table', F10, '');
  Node.Sub_00897E44('Key', F14, '');
  Node.Sub_00897F78('Clear', F18, True);
  Node.Sub_00897F78('History', F19, True);
  Node.Sub_00897E44('Icon', F1C, '');
  Node.Sub_00897E44('Style', F20, '');
  Node.Sub_00897E44('Caption', F24, '');
  Node.Sub_00897E44('BackgroundImage', F28, '');
  Node.Sub_00897DB8('Priority', F2C, 0);
  Node.Sub_00897E44('OnCreate', F30, '');
  Node.Sub_00897E44('OnParser', F34, '');
  Node.Sub_00897E44('OnClose', F38, '');
  F8.Sub_005E1B70(Node);
  Node.Sub_00897E44('OnProgress', F3C, '');
  Node.Sub_00897F78('Enable', F40, True);
  Node.Sub_00897F78('Visible', F41, True);
  Node.Sub_00897F78('Unique', F42, False);
  Node.Sub_00897F78('UniqueEnable', F43, False);
  Node.Sub_00895430('Custom').Sub_00898270(F44, True);
end;

function TXQuery.Sub_005E23E0: TXQueryMachine;
begin
  if F4 <> nil then
    Result := F4.FOwner
  else
    Result := nil;
end;

function TXQuery.Sub_005E23F0: AnsiString;
var
  M: TXQueryMachine;
  T: TXLocaleTableList;
begin
  M := Sub_005E23E0;
  if (M <> nil) and (M.F50 <> nil) then
  begin
    T := M.F50;
    Result := T.Sub_005DE22C(F10, F14, T.FField10);
  end
  else
    Result := '';
end;

function TXQuery.Sub_005E2430: AnsiString;
var
  M: TXQueryMachine;
  T: TXLocaleTableList;
begin
  M := Sub_005E23E0;
  if (M <> nil) and (M.F50 <> nil) then
  begin
    T := M.F50;
    Result := T.Sub_005DE22C(F10, F24, T.FField10);
  end
  else
    Result := '';
end;

procedure TXQuery.Sub_005E2470(const Proc: AnsiString; Kind: Byte);
var
  M: TXQueryMachine;
begin
  M := Sub_005E23E0;
  if M <> nil then
    M.Sub_005E2AE0(Proc, Self, Kind);
end;

procedure TXQuery.Sub_005E2494;
var
  I: Integer;
begin
  if F30 <> '' then Sub_005E2470(F30, qoeCreate);
  for I := F8.Sub_005E19B0 - 1 downto 0 do
    F8.Sub_005E1A18(I).Sub_005E1730;
end;

procedure TXQuery.Sub_005E24D4;
var
  I: Integer;
begin
  if F34 <> '' then Sub_005E2470(F34, qoeParser);
  for I := F8.Sub_005E19B0 - 1 downto 0 do
    F8.Sub_005E1A18(I).Sub_005E1718;
end;

procedure TXQuery.Sub_005E2514;
begin
  if F38 <> '' then Sub_005E2470(F38, qoeClose);
end;

procedure TXQuery.Sub_005E252C;
begin
  if F3C <> '' then Sub_005E2470(F3C, qoeProgress);
end;

{ ---------------------------------------------------------------- TXQueries }

constructor TXQueries.Create(AOwner: TXQueryMachine);
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FOwner := AOwner;
end;

destructor TXQueries.Destroy;
begin
  Sub_005E26F0;
  FItems.Free;
  inherited Destroy;
end;

function TXQueries.Sub_005E25BC: TXQuery;
begin
  Result := TXQuery.Create(Self);
  Result.FC := 'q.' + AnsiString(IntToStr(FItems.Count));
  FItems.Sub_0089DD90(Result);
end;

procedure TXQueries.Sub_005E263C(Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
    FItems.Sub_0089E128(Index);
end;

function TXQueries.Sub_005E2654(Index: Integer): TXQuery;
begin
  Result := TXQuery.Create(Self);
  Result.FC := 'q.' + AnsiString(IntToStr(FItems.Count));
  FItems.Sub_0089DF80(Index, Result);
end;

function TXQueries.Sub_005E26DC(Item: TXQuery): Integer;
begin
  Result := FItems.Sub_0089E150(Item);
end;

function TXQueries.Sub_005E26E8: Integer;
begin
  Result := FItems.Count;
end;

procedure TXQueries.Sub_005E26F0;
begin
  FItems.Clean;
end;

function TXQueries.Sub_005E26FC(Item: TXQuery): Integer;
begin
  Result := FItems.Sub_0089DF38(Item);
end;

function TXQueries.Sub_005E2708(const ID: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXQuery(FItems.Sub_0089DF30(I)).FC) then
    begin
      Result := I;
      Break;
    end;
end;

function TXQueries.Sub_005E2750(Index: Integer): TXQuery;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXQuery(FItems.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXQueries.Sub_005E2774(const ID: AnsiString): TXQuery;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXQuery(FItems.Sub_0089DF30(I)).FC) then
    begin
      Result := TXQuery(FItems.Sub_0089DF30(I));
      Break;
    end;
end;

function TXQueries.Sub_005E27C4(const ID: AnsiString): TXQuery;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(ID, TXQuery(FItems.Sub_0089DF30(I)).FC) then
    begin
      Result := TXQuery(FItems.Sub_0089DF30(I));
      Break;
    end;
  if Result = nil then
  begin
    Result := TXQuery.Create(Self);
    Result.FC := ID;
    FItems.Sub_0089DD90(Result);
  end;
end;

procedure TXQueries.Sub_005E283C(Node: TOSWParserStruct; Clear: Boolean);
var
  L, C: TOSWParserStruct;
  I, N: Integer;
begin
  if Node = nil then Exit;
  if Clear then Sub_005E26F0;
  L := Node.Sub_008959F8('queries');
  if L = nil then Exit;
  N := L.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    C := L.Sub_00895D5C(I);
    Sub_005E25BC.Sub_005E1DB4(C);
  end;
end;

procedure TXQueries.Sub_005E28AC(Node: TOSWParserStruct);
var
  S, C: TOSWParserStruct;
  I, N: Integer;
begin
  if Node = nil then Exit;
  S := Node.Sub_00895430('queries');
  N := Sub_005E26E8;
  for I := 0 to N - 1 do
  begin
    C := S.Sub_00895430('*');
    Sub_005E2750(I).Sub_005E2134(C);
  end;
end;

{ ---------------------------------------------------------------- TXQueryMachine }

constructor TXQueryMachine.Create(AOwner: TComponent);
begin
  { the game calls TComponent.Create with a nil owner (0x5E2944); AOwner only supplies the cadencer }
  inherited Create(nil);
  F34 := nil;
  F38 := TPersistentObjectList.Create;
  F40 := '';
  F44 := '';
  F48 := '';
  F50 := nil;
  F30 := TXStateMachine.Create;
  F30.FField0842 := Self;
  F4C := TXQueries.Create(Self);
  F54 := TXQueries.Create(Self);
  F58 := '';
  F5C := '';
  F60 := '';
  F3C := TStringList.Create;
  F64 := TXQueries.Create(Self);
  F68 := '';
  F6C := '';
  F70 := '';
  F74 := '';
  F78 := 1000;
  F80 := 0;
  F88 := '';
  F8C := '';
  F90 := '';
  F94 := '';
  F98 := '';
  F9C := '';
  Sub_005E291C(TXProject(AOwner).FCadencer);
end;

destructor TXQueryMachine.Destroy;
begin
  F64.Free;
  F54.Free;
  F4C.Free;
  F30.Free;
  F38.Sub_0089E1B4;
  F3C.Free;
  inherited Destroy;
end;

procedure TXQueryMachine.Sub_005E291C(Cadencer: TObject);
begin
  TOSWCadencer(Cadencer).Sub_0050ABAC(Self);
end;

procedure TXQueryMachine.Sub_005E2AE0(const Proc: AnsiString; Sender: TObject; Kind: Byte);
var
  E: TXExecutedEvent;
begin
  if Proc = '' then Exit;
  if F34 <> nil then
    F38.Sub_0089DD90(F34);
  if Sender <> nil then
    F34 := TXExecutedEvent.Create(Sender, Kind)
  else
    F34 := nil;
  F30.Sub_008638E0(Proc);
  E := F34;
  if E <> nil then
  begin
    E.Destroy;
    F34 := nil;
  end;
  if F38.Count > 0 then
  begin
    F34 := TXExecutedEvent(F38.Sub_0089DFCC);
    F38.Sub_0089DE54(F38.Count - 1);
  end;
end;

procedure TXQueryMachine.Sub_005E2B68(Node: TOSWParserStruct);
var
  S, Q: TOSWParserStruct;
  P: TOSWParserEx;
  I, J, N, M: Integer;
begin
  if Node = nil then Exit;
  F38.Clean;
  F54.Sub_005E26F0;
  F64.Sub_005E26F0;
  F80 := 0;
  F3C.Clear;
  F4C.Sub_005E26F0;
  S := Node.Sub_008959F8('statemachine');
  if S <> nil then
  begin
    F30.Sub_00862854(S.Sub_00896BAC('file', ''));
    F40 := S.Sub_00896BAC('OnInitial', '');
    F44 := S.Sub_00896BAC('OnAfterLoad', '');
    F48 := S.Sub_00896BAC('OnBeforeSave', '');
    F58 := S.Sub_00896BAC('CustomOnInitial', '');
    F5C := S.Sub_00896BAC('CustomOnAfterLoad', '');
    F60 := S.Sub_00896BAC('CustomOnBeforeSave', '');
    F68 := S.Sub_00896BAC('QuestOnInitial', '');
    F6C := S.Sub_00896BAC('QuestOnAfterLoad', '');
    F70 := S.Sub_00896BAC('QuestOnBeforeSave', '');
    F74 := S.Sub_00896BAC('QuestOnProgress', '');
    F78 := S.Sub_00896A8C('QuestProgressInterval', 1000);
    F88 := S.Sub_00896BAC('QuestOnAfterBattle', '');
    F8C := S.Sub_00896BAC('QuestOnBeforeBattle', '');
    F90 := S.Sub_00896BAC('QuestOnChangeArmy', '');
    F94 := S.Sub_00896BAC('QuestOnChangeInventory', '');
    F98 := S.Sub_00896BAC('QuestOnCollideObject', '');
    F9C := S.Sub_00896BAC('QuestOnUncollideObject', '');
  end;
  Q := Node.Sub_008959F8('queries');
  if Q <> nil then
  begin
    N := Q.Sub_008959B0;
    for I := 0 to N - 1 do
      F3C.Add(Q.Sub_00895D5C(I).FValue);
  end;
  P := TOSWParserEx.Create;
  N := F3C.Count;
  for I := 0 to N - 1 do
    if Sub_004C3618(F3C[I]) then
    begin
      P.Sub_008990CC(F3C[I]);
      M := P.Sub_0089909C;
      for J := 0 to M - 1 do
        F4C.Sub_005E283C(P.Sub_008990A4(J), False);
    end;
  P.Destroy;
end;

procedure TXQueryMachine.Sub_005E3108(Node: TOSWParserStruct);
var
  S, Q: TOSWParserStruct;
  I, N: Integer;
begin
  if Node = nil then Exit;
  S := Node.Sub_00895430('statemachine');
  if S <> nil then
  begin
    S.Sub_00897E44('file', F30.FFileScript, '');
    S.Sub_00897E44('OnInitial', F40, '');
    S.Sub_00897E44('OnAfterLoad', F44, '');
    S.Sub_00897E44('OnBeforeSave', F48, '');
    S.Sub_00897E44('CustomOnInitial', F58, '');
    S.Sub_00897E44('CustomOnAfterLoad', F5C, '');
    S.Sub_00897E44('CustomOnBeforeSave', F60, '');
    S.Sub_00897E44('QuestOnInitial', F68, '');
    S.Sub_00897E44('QuestOnAfterLoad', F6C, '');
    S.Sub_00897E44('QuestOnBeforeSave', F70, '');
    S.Sub_00897E44('QuestOnProgress', F74, '');
    S.Sub_00897DB8('QuestProgressInterval', F78, 0);
    S.Sub_00897E44('QuestOnAfterBattle', F88, '');
    S.Sub_00897E44('QuestOnBeforeBattle', F8C, '');
    S.Sub_00897E44('QuestOnChangeArmy', F90, '');
    S.Sub_00897E44('QuestOnChangeInventory', F94, '');
    S.Sub_00897E44('QuestOnCollideObject', F98, '');
    S.Sub_00897E44('QuestOnUncollideObject', F9C, '');
  end;
  Q := Node.Sub_00895430('queries');
  N := F3C.Count;
  for I := 0 to N - 1 do
    Q.Sub_00895430('*').FValue := F3C[I];
end;

procedure TXQueryMachine.Sub_005E3518(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if FileName = '' then Exit;
  if F48 <> '' then Sub_005E2AE0(F48, nil, qoeNone);
  P := TOSWParserEx.Create;
  Sub_005E3108(P.Sub_00899DBC(nil, '', '', ''));
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

procedure TXQueryMachine.Sub_005E3574(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  if P.Sub_008990A4(0) <> nil then
    Sub_005E2B68(P.Sub_008990A4(0));
  P.Destroy;
  if F40 <> '' then Sub_005E2AE0(F40, nil, qoeNone);
  if F58 <> '' then Sub_005E2AE0(F58, nil, qoeNone);
  if F68 <> '' then Sub_005E2AE0(F68, nil, qoeNone);
  if F44 <> '' then Sub_005E2AE0(F44, nil, qoeNone);
end;

function TXQueryMachine.Sub_005E3620: TXQuery;
begin
  if F54.Sub_005E26E8 > 0 then
    Result := TXQuery(F54.FItems.Sub_0089DFCC)
  else
    Result := nil;
end;

function TXQueryMachine.Sub_005E3640(const ID: AnsiString): TXQuery;
begin
  Result := F54.Sub_005E2774(ID);
end;

procedure TXQueryMachine.Sub_005E364C(const ID: AnsiString);
begin
  F54.Sub_005E263C(F54.Sub_005E2708(ID));
end;

procedure TXQueryMachine.Sub_005E366C;
begin
  if F54.Sub_005E26E8 > 0 then
    F54.Sub_005E26DC(TXQuery(F54.FItems.Sub_0089DFCC));
end;

function TXQueryMachine.Sub_005E3694(const ID: AnsiString): TXQuery;
var
  Source: TXQuery;
begin
  Source := F4C.Sub_005E2774(ID);
  if Source <> nil then
  begin
    Result := F54.Sub_005E27C4(ID);
    Result.Sub_005E1CE0(Source);
  end
  else
    Result := nil;
end;

procedure TXQueryMachine.Sub_005E36CC;
begin
  F54.Sub_005E26F0;
end;

function TXQueryMachine.Sub_005E36D8: Integer;
begin
  Result := F54.Sub_005E26E8;
end;

procedure TXQueryMachine.Sub_005E36E4(const FileName: AnsiString);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if FileName = '' then Exit;
  if F60 <> '' then Sub_005E2AE0(F60, nil, qoeNone);
  P := TOSWParserEx.Create;
  R := P.Sub_00899DBC(nil, '', '', '');
  S := R.Sub_00895430('statemachine');
  S.Sub_00897E44('CustomOnInitial', F58, '');
  S.Sub_00897E44('CustomOnAfterLoad', F5C, '');
  S.Sub_00897E44('CustomOnBeforeSave', F60, '');
  F54.Sub_005E28AC(R);
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

procedure TXQueryMachine.Sub_005E37F8(const FileName: AnsiString);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  R := P.Sub_008990A4(0);
  if R <> nil then
  begin
    S := R.Sub_008959F8('statemachine');
    if S <> nil then
    begin
      F58 := S.Sub_00896BAC('CustomOnInitial', F58);
      F5C := S.Sub_00896BAC('CustomOnAfterLoad', F5C);
      F60 := S.Sub_00896BAC('CustomOnBeforeSave', F60);
    end;
    F54.Sub_005E283C(R, True);
  end;
  P.Destroy;
  if F5C <> '' then Sub_005E2AE0(F5C, nil, qoeNone);
end;

function TXQueryMachine.Sub_005E3978: TXQuery;
begin
  if F64.Sub_005E26E8 > 0 then
    Result := TXQuery(F64.FItems.Sub_0089DFCC)
  else
    Result := nil;
end;

function TXQueryMachine.Sub_005E3998(const ID: AnsiString): TXQuery;
begin
  Result := F64.Sub_005E2774(ID);
end;

procedure TXQueryMachine.Sub_005E39A4(const ID: AnsiString);
begin
  F64.Sub_005E263C(F64.Sub_005E2708(ID));
end;

procedure TXQueryMachine.Sub_005E39C4;
begin
  if F64.Sub_005E26E8 > 0 then
    F64.Sub_005E26DC(TXQuery(F64.FItems.Sub_0089DFCC));
end;

function TXQueryMachine.Sub_005E39EC(const ID: AnsiString): TXQuery;
var
  Source: TXQuery;
begin
  Source := F4C.Sub_005E2774(ID);
  if Source <> nil then
  begin
    Result := F64.Sub_005E27C4(ID);
    Result.Sub_005E1CE0(Source);
  end
  else
    Result := nil;
end;

function TXQueryMachine.Sub_005E3A24(const ID: AnsiString): TXQuery;
var
  Source: TXQuery;
begin
  Source := F4C.Sub_005E2774(ID);
  if Source <> nil then
  begin
    Result := F64.Sub_005E25BC;
    Result.Sub_005E1CE0(Source);
  end
  else
    Result := nil;
end;

procedure TXQueryMachine.Sub_005E3A54;
begin
  F64.Sub_005E26F0;
end;

function TXQueryMachine.Sub_005E3A60: Integer;
begin
  Result := F64.Sub_005E26E8;
end;

procedure TXQueryMachine.Sub_005E3A6C(const FileName: AnsiString);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if FileName = '' then Exit;
  if F70 <> '' then Sub_005E2AE0(F70, nil, qoeNone);
  P := TOSWParserEx.Create;
  R := P.Sub_00899DBC(nil, '', '', '');
  S := R.Sub_00895430('statemachine');
  S.Sub_00897E44('QuestOnInitial', F68, '');
  S.Sub_00897E44('QuestOnAfterLoad', F6C, '');
  S.Sub_00897E44('QuestOnBeforeSave', F70, '');
  S.Sub_00897E44('QuestOnProgress', F74, '');
  S.Sub_00897DB8('QuestProgressInterval', F78, 0);
  S.Sub_00897E44('QuestOnAfterBattle', F88, '');
  S.Sub_00897E44('QuestOnBeforeBattle', F8C, '');
  S.Sub_00897E44('QuestOnChangeArmy', F90, '');
  S.Sub_00897E44('QuestOnChangeInventory', F94, '');
  S.Sub_00897E44('QuestOnCollideObject', F98, '');
  S.Sub_00897E44('QuestOnUncollideObject', F9C, '');
  S := S.Sub_00895430('variables');
  F30.FStack.Sub_00866078(S);
  F64.Sub_005E28AC(R);
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

procedure TXQueryMachine.Sub_005E3D34(const FileName: AnsiString);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  R := P.Sub_008990A4(0);
  if R <> nil then
  begin
    S := R.Sub_008959F8('statemachine');
    if S <> nil then
    begin
      F68 := S.Sub_00896BAC('QuestOnInitial', F68);
      F6C := S.Sub_00896BAC('QuestOnAfterLoad', F6C);
      F70 := S.Sub_00896BAC('QuestOnBeforeSave', F70);
      F74 := S.Sub_00896BAC('QuestOnProgress', F74);
      F78 := S.Sub_00896A8C('QuestProgressInterval', F78);
      F88 := S.Sub_00896BAC('QuestOnAfterBattle', F88);
      F8C := S.Sub_00896BAC('QuestOnBeforeBattle', F8C);
      F90 := S.Sub_00896BAC('QuestOnChangeArmy', F90);
      F94 := S.Sub_00896BAC('QuestOnChangeInventory', F94);
      F98 := S.Sub_00896BAC('QuestOnCollideObject', F98);
      F9C := S.Sub_00896BAC('QuestOnUncollideObject', F9C);
      S := S.Sub_008959F8('variables');
      if S <> nil then
        F30.FStack.Sub_00865F30(S);
    end;
    F64.Sub_005E283C(R, True);
  end;
  P.Destroy;
  if F6C <> '' then Sub_005E2AE0(F6C, nil, qoeNone);
end;

procedure TXQueryMachine.Sub_005E40E8(const FileName: AnsiString; States, Variables, Queries, Custom,
  Quest: Boolean);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if FileName = '' then Exit;
  if F48 <> '' then Sub_005E2AE0(F48, nil, qoeNone);
  if F60 <> '' then Sub_005E2AE0(F60, nil, qoeNone);
  if F70 <> '' then Sub_005E2AE0(F70, nil, qoeNone);
  P := TOSWParserEx.Create;
  R := P.Sub_00899DBC(nil, '', '', '');
  S := R.Sub_00895430('statemachine');
  if States then
  begin
    S.Sub_00897E44('file', F30.FFileScript, '');
    S.Sub_00897E44('OnInitial', F40, '');
    S.Sub_00897E44('OnAfterLoad', F44, '');
    S.Sub_00897E44('OnBeforeSave', F48, '');
    S.Sub_00897E44('CustomOnInitial', F58, '');
    S.Sub_00897E44('CustomOnAfterLoad', F5C, '');
    S.Sub_00897E44('CustomOnBeforeSave', F60, '');
    S.Sub_00897E44('QuestOnInitial', F68, '');
    S.Sub_00897E44('QuestOnAfterLoad', F6C, '');
    S.Sub_00897E44('QuestOnBeforeSave', F70, '');
    S.Sub_00897E44('QuestOnProgress', F74, '');
    S.Sub_00897DB8('QuestProgressInterval', F78, 0);
    S.Sub_00897E44('QuestOnAfterBattle', F88, '');
    S.Sub_00897E44('QuestOnBeforeBattle', F8C, '');
    S.Sub_00897E44('QuestOnChangeArmy', F90, '');
    S.Sub_00897E44('QuestOnChangeInventory', F94, '');
    S.Sub_00897E44('QuestOnCollideObject', F98, '');
    S.Sub_00897E44('QuestOnUncollideObject', F9C, '');
  end;
  if Variables then
  begin
    S := S.Sub_00895430('variables');
    F30.FStack.Sub_00866078(S);
  end;
  if Queries then
  begin
    S := R.Sub_00895430('queries');
    F4C.Sub_005E28AC(S);
  end;
  if Custom then
  begin
    S := R.Sub_00895430('custom');
    F54.Sub_005E28AC(S);
  end;
  if Quest then
  begin
    S := R.Sub_00895430('quest');
    F64.Sub_005E28AC(S);
  end;
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

procedure TXQueryMachine.Sub_005E4594(const FileName: AnsiString; States, Variables, Queries, Custom,
  Quest: Boolean);
var
  P: TOSWParserEx;
  R, S: TOSWParserStruct;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  R := P.Sub_008990A4(0);
  if R <> nil then
  begin
    S := R.Sub_008959F8('statemachine');
    if S <> nil then
    begin
      if States then
      begin
        F40 := S.Sub_00896BAC('OnInitial', F40);
        F44 := S.Sub_00896BAC('OnAfterLoad', F44);
        F48 := S.Sub_00896BAC('OnBeforeSave', F48);
        F58 := S.Sub_00896BAC('CustomOnInitial', F58);
        F5C := S.Sub_00896BAC('CustomOnAfterLoad', F5C);
        F60 := S.Sub_00896BAC('CustomOnBeforeSave', F60);
        F68 := S.Sub_00896BAC('QuestOnInitial', F68);
        F6C := S.Sub_00896BAC('QuestOnAfterLoad', F6C);
        F70 := S.Sub_00896BAC('QuestOnBeforeSave', F70);
        F74 := S.Sub_00896BAC('QuestOnProgress', F74);
        F78 := S.Sub_00896A8C('QuestProgressInterval', F78);
        F88 := S.Sub_00896BAC('QuestOnAfterBattle', F88);
        F8C := S.Sub_00896BAC('QuestOnBeforeBattle', F8C);
        F90 := S.Sub_00896BAC('QuestOnChangeArmy', F90);
        F94 := S.Sub_00896BAC('QuestOnChangeInventory', F94);
        F98 := S.Sub_00896BAC('QuestOnCollideObject', F98);
        F9C := S.Sub_00896BAC('QuestOnUncollideObject', F9C);
      end;
      if Variables then
      begin
        S := S.Sub_008959F8('variables');
        if S <> nil then
          F30.FStack.Sub_00865F30(S);
      end;
    end;
    if Queries then
    begin
      S := R.Sub_008959F8('queries');
      if S <> nil then F4C.Sub_005E283C(S, True);
    end;
    if Custom then
    begin
      S := R.Sub_008959F8('custom');
      if S <> nil then F54.Sub_005E283C(S, True);
    end;
    if Quest then
    begin
      S := R.Sub_008959F8('quest');
      if S <> nil then F64.Sub_005E283C(S, True);
    end;
  end;
  P.Destroy;
  if F44 <> '' then Sub_005E2AE0(F44, nil, qoeNone);
  if F5C <> '' then Sub_005E2AE0(F5C, nil, qoeNone);
  if F6C <> '' then Sub_005E2AE0(F6C, nil, qoeNone);
end;

procedure TXQueryMachine.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  { the owner is read without a nil check, as in the game (0x5E4B7B) }
  if (F78 > 0) and (F74 <> '') and (Sub_00872CE4 <> nil) and (TXProject(Owner).FMode = pmRun) then
  begin
    F80 := Sub_00872CE4.GetCurrentIntervalFactor * (ProgressTime.deltaTime * 1000) / F78 + F80;
    if F80 > 1.0 then
    begin
      Sub_005E2AE0(F74, nil, qoeProgress);
      F80 := Frac(F80);
    end;
  end;
end;

{ ---------------------------------------------------------------- unit-level forms }

procedure Sub_005E18E8(Results: TXResults; Index: Integer);
begin
  Results.Sub_005E18E8(Index);
end;

function Sub_005E19A4(Results: TXResults; Item: TXResult): Integer;
begin
  Result := Results.Sub_005E19A4(Item);
end;

function Sub_005E19B0(Results: TXResults): Integer;
begin
  Result := Results.Sub_005E19B0;
end;

function Sub_005E19C4(Results: TXResults; Item: TXResult): Integer;
begin
  Result := Results.Sub_005E19C4(Item);
end;

procedure Sub_005E263C(Queries: TXQueries; Index: Integer);
begin
  Queries.Sub_005E263C(Index);
end;

function Sub_005E26DC(Queries: TXQueries; Item: TXQuery): Integer;
begin
  Result := Queries.Sub_005E26DC(Item);
end;

function Sub_005E26E8(Queries: TXQueries): Integer;
begin
  Result := Queries.Sub_005E26E8;
end;

function Sub_005E26FC(Queries: TXQueries; Item: TXQuery): Integer;
begin
  Result := Queries.Sub_005E26FC(Item);
end;

procedure Sub_005E37F8(Machine: TXQueryMachine; const FileName: AnsiString);
begin
  Machine.Sub_005E37F8(FileName);
end;

function Sub_005E3640(Machine: TXQueryMachine; const ID: AnsiString): TXQuery;
begin
  Result := Machine.Sub_005E3640(ID);
end;

procedure Sub_005E36CC(Machine: TXQueryMachine);
begin
  Machine.Sub_005E36CC;
end;

function Sub_005E36D8(Machine: TXQueryMachine): Integer;
begin
  Result := Machine.Sub_005E36D8;
end;

function Sub_005E3998(Machine: TXQueryMachine; const ID: AnsiString): TXQuery;
begin
  Result := Machine.Sub_005E3998(ID);
end;

procedure Sub_005E3A54(Machine: TXQueryMachine);
begin
  Machine.Sub_005E3A54;
end;

function Sub_005E3A60(Machine: TXQueryMachine): Integer;
begin
  Result := Machine.Sub_005E3A60;
end;

end.
