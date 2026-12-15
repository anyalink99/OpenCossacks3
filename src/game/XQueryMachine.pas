unit XQueryMachine;

interface

uses XLocaleTable, XStateMachine, Classes, OSWPersistentClasses, OSWSerializer, SysUtils, OSWMisc, OSWCadencer;

type
  TQueryOnEvent = (qoeNone, qoeParser, qoeCreate, qoeSelect, qoeClose, qoeCollide, qoeUncollide,
    qoeProgress); // @size $01
  TXExecutedEvent = class;

  TXResults = class;
  TXQueryMachine = class;
  TXQuery = class;

  TXQueries = class;

  TXExecutedEvent = class(TObject) // @size $C
  public
    FOwner: TObject; // @offset $04
    FEventKind: TQueryOnEvent; // @offset $08
    constructor Create(Owner: TObject; EventKind: TQueryOnEvent); // @addr $5E0A48
  end;

  TXResult = class(TObject) // @size $70
  public
    FResults: TXResults; // @offset $04
    FID: AnsiString; // @offset $08
    FTable: AnsiString; // @offset $0C
    FKey: AnsiString; // @offset $10
    FEnable: Boolean; // @offset $14
    FVisible: Boolean; // @offset $15
    FNextQuery: AnsiString; // @offset $18
    FIcon: AnsiString; // @offset $1C
    FStyle: AnsiString; // @offset $20
    FOnParser: AnsiString; // @offset $24
    FOnCreate: AnsiString; // @offset $28
    FOnSelect: AnsiString; // @offset $2C
    FTagInteger: Integer; // @offset $30
    FTagString: AnsiString; // @offset $34
    FTagFloat: Single; // @offset $38
    FTargetObject: AnsiString; // @offset $3C
    FTargetUniqID: Integer; // @offset $40
    FTargetPlayerName: AnsiString; // @offset $44
    FTargetCustomName: AnsiString; // @offset $48
    FTargetQueryID: AnsiString; // @offset $4C
    FTargetMarkerID: Integer; // @offset $50
    FTargetDoCollide: Boolean; // @offset $54
    FTargetDoUncollide: Boolean; // @offset $55
    FTargetOnCollide: AnsiString; // @offset $58
    FTargetOnUncollide: AnsiString; // @offset $5C
    FDisableQueryID: AnsiString; // @offset $60
    FDisableResultID: AnsiString; // @offset $64
    FNextResultID: AnsiString; // @offset $68
    FCustomParser: TOSWParserStruct; // @offset $6C
    function GetKeyValue: AnsiString; // @addr $5E16B4
    procedure DoParserExecute; // @addr $5E1718
    procedure DoCreateExecute; // @addr $5E1730
    procedure DoSelectExecute; // @addr $5E1748
    procedure DoTargetCollideExecute; // @addr $5E1760
    procedure DoTargetUncollideExecute; // @addr $5E1778
    procedure Assign(Source: TXResult); // @addr $5E0BA4
    function GetQuery: TXQuery; // @addr $5E16A4
    procedure ExecuteState(const State: AnsiString; EventKind: TQueryOnEvent); // @addr $5E16F4
    constructor Create(Owner: TXResults); // @addr $5E0A78
    destructor Destroy; override; // @addr $5E0B74
    procedure GetFromParserStruct(Node: TOSWParserStruct); // @addr $5E0CCC
    procedure SetToParserStruct(Node: TOSWParserStruct); // @addr $5E1240
    function GetQueryMachine: TXQueryMachine; // @addr $5E1680
    function GetStateMachine: TXStateMachine; // @unbound
    function GetLocaleTable: TXLocaleTable; // @unbound
    function GetQueries: TXQueries; // @unbound
    function GetNextQuery: TXQuery; // @unbound
  end;

  TXResults = class(TObject) // @size $C
  public
    FItems: TPersistentObjectList; // @offset $04
    FQuery: TXQuery; // @offset $08
    procedure Delete(const Index: Integer); // @addr $5E18E8
    function Count: Integer; // @addr $5E19B0
    procedure Clear; // @addr $5E19B8
    function IndexOf(const Cid: AnsiString): Integer; overload; // @addr $5E19D0 @identity IndexOfByID
    procedure Assign(Source: TXResults); // @addr $5E1808
    function Add: TXResult; // @addr $5E184C
    function Insert(const index: Integer): TXResult; // @addr $5E1900
    function Remove(QueryResult: TXResult): Integer; // @addr $5E19A4
    function IndexOf(QueryResult: TXResult): Integer; overload; // @addr $5E19C4
    function Get(const index: Integer): TXResult; overload; // @addr $5E1A18
    function Get(const cid: AnsiString): TXResult; overload; // @addr $5E1A3C @identity GetByID
    function GetOrAdd(const cid: AnsiString): TXResult; // @addr $5E1A8C
    constructor Create(Owner: TXQuery); // @addr $5E1790
    destructor Destroy; override; // @addr $5E17D4
    procedure GetFromParserStruct(Node: TOSWParserStruct); // @addr $5E1B04
    procedure SetToParserStruct(Node: TOSWParserStruct); // @addr $5E1B70
  end;

  TXQuery = class(TObject) // @size $48
  public
    FQueries: TXQueries; // @offset $04
    FResults: TXResults; // @offset $08
    FID: AnsiString; // @offset $0C
    FTable: AnsiString; // @offset $10
    FKey: AnsiString; // @offset $14
    FClear: Boolean; // @offset $18
    FHistory: Boolean; // @offset $19
    FIcon: AnsiString; // @offset $1C
    FStyle: AnsiString; // @offset $20
    FCaption: AnsiString; // @offset $24
    FBackgroundImage: AnsiString; // @offset $28
    FPriority: Integer; // @offset $2C
    FOnCreate: AnsiString; // @offset $30
    FOnParser: AnsiString; // @offset $34
    FOnClose: AnsiString; // @offset $38
    FOnProgress: AnsiString; // @offset $3C
    FEnable: Boolean; // @offset $40
    FVisible: Boolean; // @offset $41
    FUnique: Boolean; // @offset $42
    FUniqueEnable: Boolean; // @offset $43
    FCustomParser: TOSWParserStruct; // @offset $44
    function GetKeyValue: AnsiString; // @addr $5E23F0
    function GetCaptionValue: AnsiString; // @addr $5E2430
    procedure DoCreateExecute; // @addr $5E2494
    procedure DoParserExecute; // @addr $5E24D4
    procedure DoCloseExecute; // @addr $5E2514
    procedure DoProgressExecute; // @addr $5E252C
    procedure Assign(Source: TXQuery); // @addr $5E1CE0
    procedure ExecuteState(const State: AnsiString; EventKind: TQueryOnEvent); // @addr $5E2470
    constructor Create(Owner: TXQueries); // @addr $5E1BE0
    destructor Destroy; override; // @addr $5E1CA8
    procedure GetFromParserStruct(Node: TOSWParserStruct); // @addr $5E1DB4
    procedure SetToParserStruct(Node: TOSWParserStruct); // @addr $5E2134
    function GetQueryMachine: TXQueryMachine; // @addr $5E23E0
    function GetStateMachine: TXStateMachine; // @unbound
    function GetLocaleTable: TXLocaleTable; // @unbound
  end;

  TXQueries = class(TObject) // @size $C
  public
    FItems: TPersistentObjectList; // @offset $04
    FMachine: TXQueryMachine; // @offset $08
    procedure Delete(const Index: Integer); // @addr $5E263C
    function Count: Integer; // @addr $5E26E8
    procedure Clear; // @addr $5E26F0
    function IndexOf(const Cid: AnsiString): Integer; overload; // @addr $5E2708 @identity IndexOfByID
    function Add: TXQuery; // @addr $5E25BC
    function Insert(const index: Integer): TXQuery; // @addr $5E2654
    function Remove(Query: TXQuery): Integer; // @addr $5E26DC
    function IndexOf(Query: TXQuery): Integer; overload; // @addr $5E26FC
    function Get(const index: Integer): TXQuery; overload; // @addr $5E2750
    function Get(const cid: AnsiString): TXQuery; overload; // @addr $5E2774 @identity GetByID
    function GetOrAdd(const cid: AnsiString): TXQuery; // @addr $5E27C4
    constructor Create(Owner: TXQueryMachine); // @addr $5E2544
    destructor Destroy; override; // @addr $5E2588
    procedure GetFromParserStruct(Node: TOSWParserStruct; ClearFirst: Boolean); // @addr $5E283C
    procedure SaveToParserFile(const FileName: AnsiString); // @unbound
    procedure LoadFromParserFile(const FileName: AnsiString); // @unbound
    procedure SetToParserStruct(Node: TOSWParserStruct); // @addr $5E28AC
    procedure Assign(Source: TXQueries); // @unbound
  end;

  TXQueryMachine = class(TOSWUpdateAbleComponent) // @size $A0
  public
    FStateMachine: TXStateMachine; // @offset $30
    FExecutedEvent: TXExecutedEvent; // @offset $34
    FEventStack: TPersistentObjectList; // @offset $38
    FQueryFiles: TStringList; // @offset $3C
    FOnInitial: AnsiString; // @offset $40
    FOnAfterLoad: AnsiString; // @offset $44
    FOnBeforeSave: AnsiString; // @offset $48
    FQueries: TXQueries; // @offset $4C
    FLocaleTableList: TXLocaleTableList; // @offset $50
    FCustomQueries: TXQueries; // @offset $54
    FCustomOnInitial: AnsiString; // @offset $58
    FCustomOnAfterLoad: AnsiString; // @offset $5C
    FCustomOnBeforeSave: AnsiString; // @offset $60
    FQuestQueries: TXQueries; // @offset $64
    FQuestOnInitial: AnsiString; // @offset $68
    FQuestOnAfterLoad: AnsiString; // @offset $6C
    FQuestOnBeforeSave: AnsiString; // @offset $70
    FQuestOnProgress: AnsiString; // @offset $74
    FQuestProgressInterval: Integer; // @offset $78
    FQuestProgressTime: Double; // @offset $80
    FQuestOnAfterBattle: AnsiString; // @offset $88
    FQuestOnBeforeBattle: AnsiString; // @offset $8C
    FQuestOnChangeArmy: AnsiString; // @offset $90
    FQuestOnChangeInventory: AnsiString; // @offset $94
    FQuestOnCollideObject: AnsiString; // @offset $98
    FQuestOnUncollideObject: AnsiString; // @offset $9C
    constructor Create(AOwner: TComponent); override; // @addr $5E2924 @slot $2C
    destructor Destroy; override; // @addr $5E2A88
    procedure SetCadencer(Cadencer: TOSWCadencer); // @addr $5E291C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5E4B60 @slot $30
    procedure SaveToParserFile(const Filename: AnsiString); // @addr $5E3518
    procedure LoadFromParserFile(const Filename: AnsiString); // @addr $5E3574
    function CustomQueryLast: TXQuery; // @addr $5E3620
    function CustomQueryGet(const Id: AnsiString): TXQuery; // @addr $5E3640
    procedure CustomQueryDelete(const Id: AnsiString); // @addr $5E364C
    procedure CustomQueryDeleteLast; // @addr $5E366C
    function CustomQueryCreate(const Id: AnsiString): TXQuery; // @addr $5E3694
    procedure CustomQueriesClear; // @addr $5E36CC
    function CustomQueriesCount: Integer; // @addr $5E36D8
    procedure CustomSaveToParserFile(const Filename: AnsiString); // @addr $5E36E4
    procedure CustomLoadFromParserFile(const Filename: AnsiString); // @addr $5E37F8
    function QuestQueryLast: TXQuery; // @addr $5E3978
    function QuestQueryGet(const Id: AnsiString): TXQuery; // @addr $5E3998
    procedure QuestQueryDelete(const Id: AnsiString); // @addr $5E39A4
    procedure QuestQueryDeleteLast; // @addr $5E39C4
    function QuestQueryCreate(const Id: AnsiString): TXQuery; // @addr $5E39EC
    function QuestQueryAddNew(const Id: AnsiString): TXQuery; // @addr $5E3A24
    procedure QuestQueriesClear; // @addr $5E3A54
    function QuestQueriesCount: Integer; // @addr $5E3A60
    procedure QuestSaveToParserFile(const Filename: AnsiString); // @addr $5E3A6C
    procedure QuestLoadFromParserFile(const Filename: AnsiString); // @addr $5E3D34
    procedure ExecuteState(const State: AnsiString; Owner: TObject; EventKind: TQueryOnEvent); // @addr $5E2AE0
    procedure SaveRuntimeToParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); // @addr $5E40E8
    procedure LoadRuntimeFromParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); // @addr $5E4594
    procedure GetFromParserStruct(Root: TOSWParserStruct); // @addr $5E2B68
    procedure SetToParserStruct(Root: TOSWParserStruct); // @addr $5E3108
  end;

const
  cTQueryOnEvent: array[TQueryOnEvent] of AnsiString = ('qoeNone', 'qoeParser', 'qoeCreate', 'qoeSelect',
    'qoeClose', 'qoeCollide', 'qoeUncollide', 'qoeProgress'); // @addr $8F792C @indirect $8FCB94

implementation

uses XTypes, XProject, XDateTimeManager, OSWApplicationFileIO;
{ @routine $5E0A48 TXExecutedEvent_Create }
constructor TXExecutedEvent.Create(Owner: TObject; EventKind: TQueryOnEvent);
begin
  FOwner := Owner;
  FEventKind := EventKind;
end;
{ @end $5E0A48 }

{ @routine $5E0A78 TXResult_Create }
constructor TXResult.Create(Owner: TXResults);
begin
  FResults := Owner;
  FID := '';
  FTable := '';
  FKey := '';
  FEnable := True;
  FVisible := True;
  FNextQuery := '';
  FIcon := '';
  FStyle := '';
  FOnParser := '';
  FOnCreate := '';
  FOnSelect := '';
  FTagInteger := 0;
  FTagString := '';
  FTagFloat := 0;
  FTargetObject := '';
  FTargetUniqID := 0;
  FTargetPlayerName := '';
  FTargetCustomName := '';
  FTargetQueryID := '';
  FTargetMarkerID := 0;
  FTargetDoCollide := False;
  FTargetDoUncollide := False;
  FTargetOnCollide := '';
  FTargetOnUncollide := '';
  FDisableQueryID := '';
  FDisableResultID := '';
  FNextResultID := '';
  FCustomParser := TOSWParserStruct.Create(nil);
end;
{ @end $5E0A78 }

{ @routine $5E0B74 TXResult_Destroy }
destructor TXResult.Destroy;
begin
  FCustomParser.Free;
  inherited Destroy;
end;
{ @end $5E0B74 }

{ @routine $5E0BA4 TXResult_Assign }
procedure TXResult.Assign(Source: TXResult);
begin
  if Source <> nil then
    begin
      FID := Source.FID;
      FTable := Source.FTable;
      FKey := Source.FKey;
      FEnable := Source.FEnable;
      FVisible := Source.FVisible;
      FNextQuery := Source.FNextQuery;
      FIcon := Source.FIcon;
      FStyle := Source.FStyle;
      FOnParser := Source.FOnParser;
      FOnCreate := Source.FOnCreate;
      FOnSelect := Source.FOnSelect;
      FTagInteger := Source.FTagInteger;
      FTagString := Source.FTagString;
      FTagFloat := Source.FTagFloat;
      FTargetObject := Source.FTargetObject;
      FTargetUniqID := Source.FTargetUniqID;
      FTargetPlayerName := Source.FTargetPlayerName;
      FTargetCustomName := Source.FTargetCustomName;
      FTargetQueryID := Source.FTargetQueryID;
      FTargetMarkerID := Source.FTargetMarkerID;
      FTargetDoCollide := Source.FTargetDoCollide;
      FTargetDoUncollide := Source.FTargetDoUncollide;
      FTargetOnCollide := Source.FTargetOnCollide;
      FTargetOnUncollide := Source.FTargetOnUncollide;
      FDisableQueryID := Source.FDisableQueryID;
      FDisableResultID := Source.FDisableResultID;
      FNextResultID := Source.FNextResultID;
      FCustomParser.Clear;
      FCustomParser.Assign(Source.FCustomParser, True);
    end;
end;
{ @end $5E0BA4 }

{ @routine $5E0CCC TXResult_GetFromParserStruct }
procedure TXResult.GetFromParserStruct(Node: TOSWParserStruct);
var
  Custom: TOSWParserStruct;
begin
  if Node <> nil then
    begin
      FID := Node.ReadAsString('ID', '');
      FTable := Node.ReadAsString('Table', '');
      FKey := Node.ReadAsString('Key', '');
      FEnable := Node.ReadAsBoolean('Enable', True);
      FVisible := Node.ReadAsBoolean('Visible', True);
      FNextQuery := Node.ReadAsString('NextQuery', '');
      FIcon := Node.ReadAsString('Icon', '');
      FStyle := Node.ReadAsString('Style', '');
      FOnParser := Node.ReadAsString('OnParser', '');
      FOnCreate := Node.ReadAsString('OnCreate', '');
      FOnSelect := Node.ReadAsString('OnSelect', '');
      FTagInteger := Node.ReadAsInteger('TagInteger', 0);
      FTagString := Node.ReadAsString('TagString', '');
      FTagFloat := Node.ReadAsSingle('TagFloat', 0);
      FTargetObject := Node.ReadAsString('TargetObject', '');
      FTargetUniqID := Node.ReadAsInteger('TargetUniqID', 0);
      FTargetPlayerName := Node.ReadAsString('TargetPlayerName', '');
      FTargetCustomName := Node.ReadAsString('TargetCustomName', '');
      FTargetQueryID := Node.ReadAsString('TargetQueryID', '');
      FTargetMarkerID := Node.ReadAsInteger('TargetMarkerID', 0);
      FTargetDoCollide := Node.ReadAsBoolean('TargetDoCollide', False);
      FTargetDoUncollide := Node.ReadAsBoolean('TargetDoUncollide', False);
      FTargetOnCollide := Node.ReadAsString('TargetOnCollide', '');
      FTargetOnUncollide := Node.ReadAsString('TargetOnUncollide', '');
      FDisableQueryID := Node.ReadAsString('DisableQueryID', '');
      FDisableResultID := Node.ReadAsString('DisableResultID', '');
      FNextResultID := Node.ReadAsString('NextResultID', '');
      Custom := Node.GetChild('Custom');
      FCustomParser.Clear;
      FCustomParser.Assign(Custom, True);
    end;
end;
{ @end $5E0CCC }

{ @routine $5E1240 TXResult_SetToParserStruct }
procedure TXResult.SetToParserStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
    begin
      Node.WriteAsStringDef('ID', FID, '');
      Node.WriteAsStringDef('Table', FTable, '');
      Node.WriteAsStringDef('Key', FKey, '');
      Node.WriteAsBooleanDef('Enable', FEnable, True);
      Node.WriteAsBooleanDef('Visible', FVisible, True);
      Node.WriteAsStringDef('NextQuery', FNextQuery, '');
      Node.WriteAsStringDef('Icon', FIcon, '');
      Node.WriteAsStringDef('Style', FStyle, '');
      Node.WriteAsStringDef('OnParser', FOnParser, '');
      Node.WriteAsStringDef('OnCreate', FOnCreate, '');
      Node.WriteAsStringDef('OnSelect', FOnSelect, '');
      Node.WriteAsIntegerDef('TagInteger', FTagInteger, 0);
      Node.WriteAsStringDef('TagString', FTagString, '');
      Node.WriteAsSingleDef('TagFloat', FTagFloat, 0);
      Node.WriteAsStringDef('TargetObject', FTargetObject, '');
      Node.WriteAsIntegerDef('TargetUniqID', FTargetUniqID, 0);
      Node.WriteAsStringDef('TargetPlayerName', FTargetPlayerName, '');
      Node.WriteAsStringDef('TargetCustomName', FTargetCustomName, '');
      Node.WriteAsStringDef('TargetQueryID', FTargetQueryID, '');
      Node.WriteAsIntegerDef('TargetMarkerID', FTargetMarkerID, 0);
      Node.WriteAsBooleanDef('TargetDoCollide', FTargetDoCollide, False);
      Node.WriteAsBooleanDef('TargetDoUncollide', FTargetDoUncollide, False);
      Node.WriteAsStringDef('TargetOnCollide', FTargetOnCollide, '');
      Node.WriteAsStringDef('TargetOnUncollide', FTargetOnUncollide, '');
      Node.WriteAsStringDef('DisableQueryID', FDisableQueryID, '');
      Node.WriteAsStringDef('DisableResultID', FDisableResultID, '');
      Node.WriteAsStringDef('NextResultID', FNextResultID, '');
      Node.AddChild('Custom').Assign(FCustomParser, True);
    end;
end;
{ @end $5E1240 }

{ @routine $5E1680 TXResult_GetQueryMachine }
function TXResult.GetQueryMachine: TXQueryMachine;
begin
  if (FResults <> nil) and (FResults.FQuery <> nil) and (FResults.FQuery.FQueries <> nil) then
    Result := FResults.FQuery.FQueries.FMachine
  else
    Result := nil;
end;
{ @end $5E1680 }

function TXResult.GetQueries: TXQueries;
begin
  if Assigned(FResults) and Assigned(FResults.FQuery) then
    Result := FResults.FQuery.FQueries
  else Result := nil;
end;

function TXResult.GetStateMachine: TXStateMachine;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Assigned(Machine) then Result := Machine.FStateMachine
  else Result := nil;
end;

{ @routine $5E16A4 TXResult_GetQuery }
function TXResult.GetQuery: TXQuery;
begin
  if FResults <> nil then
    Result := FResults.FQuery
  else
    Result := nil;
end;
{ @end $5E16A4 }

function TXResult.GetLocaleTable: TXLocaleTable;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Assigned(Machine) and Assigned(Machine.FLocaleTableList) then
    Result := Machine.FLocaleTableList.Get(FTable)
  else Result := nil;
end;

{ @routine $5E16B4 TXResult_GetKeyValue }
function TXResult.GetKeyValue: AnsiString;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if (Machine <> nil) and (Machine.FLocaleTableList <> nil) then
    Result := Machine.FLocaleTableList.GetValues(FTable, FKey,
      Machine.FLocaleTableList.FExpandIncludes)
  else
    Result := '';
end;
{ @end $5E16B4 }

function TXResult.GetNextQuery: TXQuery;
var
  Queries: TXQueries;
begin
  Queries := GetQueries;
  if Assigned(Queries) then Result := Queries.Get(FNextQuery)
  else Result := nil;
end;

{ @routine $5E16F4 TXResult_ExecuteState }
procedure TXResult.ExecuteState(const State: AnsiString; EventKind: TQueryOnEvent);
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Machine <> nil then
    Machine.ExecuteState(State, Self, EventKind);
end;
{ @end $5E16F4 }

{ @routine $5E1718 TXResult_DoParserExecute }
procedure TXResult.DoParserExecute;
begin
  if FOnParser <> '' then
    ExecuteState(FOnParser, qoeParser);
end;
{ @end $5E1718 }

{ @routine $5E1730 TXResult_DoCreateExecute }
procedure TXResult.DoCreateExecute;
begin
  if FOnCreate <> '' then
    ExecuteState(FOnCreate, qoeCreate);
end;
{ @end $5E1730 }

{ @routine $5E1748 TXResult_DoSelectExecute }
procedure TXResult.DoSelectExecute;
begin
  if FOnSelect <> '' then
    ExecuteState(FOnSelect, qoeSelect);
end;
{ @end $5E1748 }

{ @routine $5E1760 TXResult_DoTargetCollideExecute }
procedure TXResult.DoTargetCollideExecute;
begin
  if FTargetOnCollide <> '' then
    ExecuteState(FTargetOnCollide, qoeCollide);
end;
{ @end $5E1760 }

{ @routine $5E1778 TXResult_DoTargetUncollideExecute }
procedure TXResult.DoTargetUncollideExecute;
begin
  if FTargetOnCollide <> '' then
    ExecuteState(FTargetOnCollide, qoeUncollide);
end;
{ @end $5E1778 }

{ @routine $5E1790 TXResults_Create }
constructor TXResults.Create(Owner: TXQuery);
begin
  FItems := TPersistentObjectList.Create;
  FQuery := Owner;
end;
{ @end $5E1790 }

{ @routine $5E17D4 TXResults_Destroy }
destructor TXResults.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;
{ @end $5E17D4 }

{ @routine $5E1808 TXResults_Assign }
procedure TXResults.Assign(Source: TXResults);
var
  I: Integer;
begin
  if Source <> nil then
    begin
      Clear;
      for I := 0 to Source.Count - 1 do
      Add.Assign(Source.Get(I));
    end;
end;
{ @end $5E1808 }

{ @routine $5E184C TXResults_Add }
function TXResults.Add: TXResult;
begin
  Result := TXResult.Create(Self);
  Result.FID := 'r.' + FQuery.FID + '.' + IntToStr(FItems.Count);
  FItems.Add(Result);
end;
{ @end $5E184C }

{ @routine $5E18E8 TXResults_Delete }
procedure TXResults.Delete(const Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
    FItems.DeleteAndFree(Index);
end;
{ @end $5E18E8 }

{ @routine $5E1900 TXResults_Insert }
function TXResults.Insert(const index: Integer): TXResult;
begin
  Result := TXResult.Create(Self);
  Result.FID := 'r.' + FQuery.FID + '.' + IntToStr(FItems.Count);
  FItems.Insert(index, Result);
end;
{ @end $5E1900 }

{ @routine $5E19A4 TXResults_Remove }
function TXResults.Remove(QueryResult: TXResult): Integer;
begin
  Result := FItems.RemoveAndFree(QueryResult);
end;
{ @end $5E19A4 }

{ @routine $5E19B0 TXResults_Count }
function TXResults.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $5E19B0 }

{ @routine $5E19B8 TXResults_Clear }
procedure TXResults.Clear;
begin
  FItems.Clean;
end;
{ @end $5E19B8 }

{ @routine $5E19C4 TXResults_IndexOf }
function TXResults.IndexOf(QueryResult: TXResult): Integer;
begin
  Result := FItems.IndexOf(QueryResult);
end;
{ @end $5E19C4 }

{ @routine $5E19D0 TXResults_IndexOfByID }
function TXResults.IndexOf(const Cid: AnsiString): Integer; // @identity IndexOfByID
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXResult(FItems.Get(I)).FID) then
      begin
        Result := I;
        Exit;
      end;
end;
{ @end $5E19D0 }

{ @routine $5E1A18 TXResults_Get }
function TXResults.Get(const index: Integer): TXResult;
begin
  if (index >= 0) and (index < FItems.Count) then
    Result := TXResult(FItems.Get(index))
  else
    Result := nil;
end;
{ @end $5E1A18 }

{ @routine $5E1A3C TXResults_GetByID }
function TXResults.Get(const Cid: AnsiString): TXResult; // @identity GetByID
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXResult(FItems.Get(I)).FID) then
      begin
        Result := TXResult(FItems.Get(I));
        Exit;
      end;
end;
{ @end $5E1A3C }

{ @routine $5E1A8C TXResults_GetOrAdd }
function TXResults.GetOrAdd(const Cid: AnsiString): TXResult;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXResult(FItems.Get(I)).FID) then
      begin
        Result := TXResult(FItems.Get(I));
        Break;
      end;
  if Result = nil then
    begin
      Result := TXResult.Create(Self);
      Result.FID := Cid;
      FItems.Add(Result);
    end;
end;
{ @end $5E1A8C }

{ @routine $5E1B04 TXResults_GetFromParserStruct }
procedure TXResults.GetFromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Root, Item: TOSWParserStruct;
  NewResult: TXResult;
begin
  if Node <> nil then
  begin
    Clear;
    Root := Node.GetChild('results');
    if Root <> nil then
      for I := 0 to Root.GetCount - 1 do
      begin
        Item := Root.GetChildByIndex(I);
        NewResult := Add;
        NewResult.GetFromParserStruct(Item);
      end;
  end;
end;
{ @end $5E1B04 }

{ @routine $5E1B70 TXResults_SetToParserStruct }
procedure TXResults.SetToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Root, Item: TOSWParserStruct;
begin
  if Node <> nil then
    begin
      Root := Node.AddChild('results');
      for I := 0 to Count - 1 do
      begin
        Item := Root.AddChild('*');
        Get(I).SetToParserStruct(Item);
      end;
    end;
end;
{ @end $5E1B70 }

{ @routine $5E1BE0 TXQuery_Create }
constructor TXQuery.Create(Owner: TXQueries);
begin
  FQueries := Owner;
  FResults := TXResults.Create(Self);
  FID := '';
  FTable := '';
  FKey := '';
  FClear := True;
  FHistory := True;
  FIcon := '';
  FStyle := '';
  FCaption := '';
  FBackgroundImage := '';
  FPriority := 0;
  FOnCreate := '';
  FOnParser := '';
  FOnClose := '';
  FOnProgress := '';
  FEnable := True;
  FVisible := True;
  FUnique := False;
  FUniqueEnable := False;
  FCustomParser := TOSWParserStruct.Create(nil);
end;
{ @end $5E1BE0 }

{ @routine $5E1CA8 TXQuery_Destroy }
destructor TXQuery.Destroy;
begin
  FCustomParser.Free;
  FResults.Free;
  inherited Destroy;
end;
{ @end $5E1CA8 }

{ @routine $5E1CE0 TXQuery_Assign }
procedure TXQuery.Assign(Source: TXQuery);
begin
  if Source <> nil then
    begin
      FID := Source.FID;
      FTable := Source.FTable;
      FKey := Source.FKey;
      FClear := Source.FClear;
      FHistory := Source.FHistory;
      FIcon := Source.FIcon;
      FStyle := Source.FStyle;
      FCaption := Source.FCaption;
      FBackgroundImage := Source.FBackgroundImage;
      FPriority := Source.FPriority;
      FOnCreate := Source.FOnCreate;
      FOnParser := Source.FOnParser;
      FOnClose := Source.FOnClose;
      FResults.Assign(Source.FResults);
      FOnProgress := Source.FOnProgress;
      FEnable := Source.FEnable;
      FVisible := Source.FVisible;
      FUnique := Source.FUnique;
      FUniqueEnable := Source.FUniqueEnable;
      FCustomParser.Clear;
      FCustomParser.Assign(Source.FCustomParser, True);
    end;
end;
{ @end $5E1CE0 }

{ @routine $5E1DB4 TXQuery_GetFromParserStruct }
procedure TXQuery.GetFromParserStruct(Node: TOSWParserStruct);
var
  Custom: TOSWParserStruct;
begin
  if Node <> nil then
    begin
      FID := Node.ReadAsString('ID', '');
      FTable := Node.ReadAsString('Table', '');
      FKey := Node.ReadAsString('Key', '');
      FClear := Node.ReadAsBoolean('Clear', True);
      FHistory := Node.ReadAsBoolean('History', True);
      FIcon := Node.ReadAsString('Icon', '');
      FStyle := Node.ReadAsString('Style', '');
      FCaption := Node.ReadAsString('Caption', '');
      FBackgroundImage := Node.ReadAsString('BackgroundImage', '');
      FPriority := Node.ReadAsInteger('Priority', 0);
      FOnCreate := Node.ReadAsString('OnCreate', '');
      FOnParser := Node.ReadAsString('OnParser', '');
      FOnClose := Node.ReadAsString('OnClose', '');
      FResults.GetFromParserStruct(Node);
      FOnProgress := Node.ReadAsString('OnProgress', '');
      FEnable := Node.ReadAsBoolean('Enable', True);
      FVisible := Node.ReadAsBoolean('Visible', True);
      FUnique := Node.ReadAsBoolean('Unique', False);
      FUniqueEnable := Node.ReadAsBoolean('UniqueEnable', False);
      Custom := Node.GetChild('Custom');
      FCustomParser.Clear;
      FCustomParser.Assign(Custom, True);
    end;
end;
{ @end $5E1DB4 }

{ @routine $5E2134 TXQuery_SetToParserStruct }
procedure TXQuery.SetToParserStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
    begin
      Node.WriteAsStringDef('ID', FID, '');
      Node.WriteAsStringDef('Table', FTable, '');
      Node.WriteAsStringDef('Key', FKey, '');
      Node.WriteAsBooleanDef('Clear', FClear, True);
      Node.WriteAsBooleanDef('History', FHistory, True);
      Node.WriteAsStringDef('Icon', FIcon, '');
      Node.WriteAsStringDef('Style', FStyle, '');
      Node.WriteAsStringDef('Caption', FCaption, '');
      Node.WriteAsStringDef('BackgroundImage', FBackgroundImage, '');
      Node.WriteAsIntegerDef('Priority', FPriority, 0);
      Node.WriteAsStringDef('OnCreate', FOnCreate, '');
      Node.WriteAsStringDef('OnParser', FOnParser, '');
      Node.WriteAsStringDef('OnClose', FOnClose, '');
      FResults.SetToParserStruct(Node);
      Node.WriteAsStringDef('OnProgress', FOnProgress, '');
      Node.WriteAsBooleanDef('Enable', FEnable, True);
      Node.WriteAsBooleanDef('Visible', FVisible, True);
      Node.WriteAsBooleanDef('Unique', FUnique, False);
      Node.WriteAsBooleanDef('UniqueEnable', FUniqueEnable, False);
      Node.AddChild('Custom').Assign(FCustomParser, True);
    end;
end;
{ @end $5E2134 }

{ @routine $5E23E0 TXQuery_GetQueryMachine }
function TXQuery.GetQueryMachine: TXQueryMachine;
begin
  if FQueries <> nil then
    Result := FQueries.FMachine
  else
    Result := nil;
end;
{ @end $5E23E0 }

function TXQuery.GetStateMachine: TXStateMachine;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Assigned(Machine) then Result := Machine.FStateMachine
  else Result := nil;
end;

function TXQuery.GetLocaleTable: TXLocaleTable;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Assigned(Machine) and Assigned(Machine.FLocaleTableList) then
    Result := Machine.FLocaleTableList.Get(FTable)
  else Result := nil;
end;

{ @routine $5E23F0 TXQuery_GetKeyValue }
function TXQuery.GetKeyValue: AnsiString;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if (Machine <> nil) and (Machine.FLocaleTableList <> nil) then
    Result := Machine.FLocaleTableList.GetValues(FTable, FKey,
      Machine.FLocaleTableList.FExpandIncludes)
  else
    Result := '';
end;
{ @end $5E23F0 }

{ @routine $5E2430 TXQuery_GetCaptionValue }
function TXQuery.GetCaptionValue: AnsiString;
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if (Machine <> nil) and (Machine.FLocaleTableList <> nil) then
    Result := Machine.FLocaleTableList.GetValues(FTable, FCaption,
      Machine.FLocaleTableList.FExpandIncludes)
  else
    Result := '';
end;
{ @end $5E2430 }

{ @routine $5E2470 TXQuery_ExecuteState }
procedure TXQuery.ExecuteState(const State: AnsiString; EventKind: TQueryOnEvent);
var
  Machine: TXQueryMachine;
begin
  Machine := GetQueryMachine;
  if Machine <> nil then
    Machine.ExecuteState(State, Self, EventKind);
end;
{ @end $5E2470 }

{ @routine $5E2494 TXQuery_DoCreateExecute }
procedure TXQuery.DoCreateExecute;
var
  I: Integer;
begin
  if FOnCreate <> '' then
    ExecuteState(FOnCreate, qoeCreate);
  for I := FResults.Count - 1 downto 0 do
    FResults.Get(I).DoCreateExecute;
end;
{ @end $5E2494 }

{ @routine $5E24D4 TXQuery_DoParserExecute }
procedure TXQuery.DoParserExecute;
var
  I: Integer;
begin
  if FOnParser <> '' then
    ExecuteState(FOnParser, qoeParser);
  for I := FResults.Count - 1 downto 0 do
    FResults.Get(I).DoParserExecute;
end;
{ @end $5E24D4 }

{ @routine $5E2514 TXQuery_DoCloseExecute }
procedure TXQuery.DoCloseExecute;
begin
  if FOnClose <> '' then
    ExecuteState(FOnClose, qoeClose);
end;
{ @end $5E2514 }

{ @routine $5E252C TXQuery_DoProgressExecute }
procedure TXQuery.DoProgressExecute;
begin
  if FOnProgress <> '' then
    ExecuteState(FOnProgress, qoeProgress);
end;
{ @end $5E252C }

{ @routine $5E2544 TXQueries_Create }
constructor TXQueries.Create(Owner: TXQueryMachine);
begin
  FItems := TPersistentObjectList.Create;
  FMachine := Owner;
end;
{ @end $5E2544 }

{ @routine $5E2588 TXQueries_Destroy }
destructor TXQueries.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;
{ @end $5E2588 }

procedure TXQueries.Assign(Source: TXQueries);
var
  I: Integer;
begin
  if Assigned(Source) then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do Add.Assign(Source.Get(I));
  end;
end;

{ @routine $5E25BC TXQueries_Add }
function TXQueries.Add: TXQuery;
begin
  Result := TXQuery.Create(Self);
  Result.FID := 'q.' + IntToStr(FItems.Count);
  FItems.Add(Result);
end;
{ @end $5E25BC }

{ @routine $5E263C TXQueries_Delete }
procedure TXQueries.Delete(const Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
    FItems.DeleteAndFree(Index);
end;
{ @end $5E263C }

{ @routine $5E2654 TXQueries_Insert }
function TXQueries.Insert(const index: Integer): TXQuery;
begin
  Result := TXQuery.Create(Self);
  Result.FID := 'q.' + IntToStr(FItems.Count);
  FItems.Insert(index, Result);
end;
{ @end $5E2654 }

{ @routine $5E26DC TXQueries_Remove }
function TXQueries.Remove(Query: TXQuery): Integer;
begin
  Result := FItems.RemoveAndFree(Query);
end;
{ @end $5E26DC }

{ @routine $5E26E8 TXQueries_Count }
function TXQueries.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $5E26E8 }

{ @routine $5E26F0 TXQueries_Clear }
procedure TXQueries.Clear;
begin
  FItems.Clean;
end;
{ @end $5E26F0 }

{ @routine $5E26FC TXQueries_IndexOf }
function TXQueries.IndexOf(Query: TXQuery): Integer;
begin
  Result := FItems.IndexOf(Query);
end;
{ @end $5E26FC }

{ @routine $5E2708 TXQueries_IndexOfByID }
function TXQueries.IndexOf(const Cid: AnsiString): Integer; // @identity IndexOfByID
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXQuery(FItems.Get(I)).FID) then
      begin
        Result := I;
        Exit;
      end;
end;
{ @end $5E2708 }

{ @routine $5E2750 TXQueries_Get }
function TXQueries.Get(const index: Integer): TXQuery;
begin
  if (index >= 0) and (index < FItems.Count) then
    Result := TXQuery(FItems.Get(index))
  else
    Result := nil;
end;
{ @end $5E2750 }

{ @routine $5E2774 TXQueries_GetByID }
function TXQueries.Get(const Cid: AnsiString): TXQuery; // @identity GetByID
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXQuery(FItems.Get(I)).FID) then
      begin
        Result := TXQuery(FItems.Get(I));
        Exit;
      end;
end;
{ @end $5E2774 }

{ @routine $5E27C4 TXQueries_GetOrAdd }
function TXQueries.GetOrAdd(const Cid: AnsiString): TXQuery;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Cid, TXQuery(FItems.Get(I)).FID) then
      begin
        Result := TXQuery(FItems.Get(I));
        Break;
      end;
  if Result = nil then
    begin
      Result := TXQuery.Create(Self);
      Result.FID := Cid;
      FItems.Add(Result);
    end;
end;
{ @end $5E27C4 }

{ @routine $5E283C TXQueries_GetFromParserStruct }
procedure TXQueries.GetFromParserStruct(Node: TOSWParserStruct; ClearFirst: Boolean);
var
  I: Integer;
  Root, Item: TOSWParserStruct;
  Query: TXQuery;
begin
  if Node <> nil then
  begin
    if ClearFirst then
      Clear;
    Root := Node.GetChild('queries');
    if Root <> nil then
      for I := 0 to Root.GetCount - 1 do
      begin
        Item := Root.GetChildByIndex(I);
        Query := Add;
        Query.GetFromParserStruct(Item);
      end;
  end;
end;
{ @end $5E283C }

{ @routine $5E28AC TXQueries_SetToParserStruct }
procedure TXQueries.SetToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Root, Item: TOSWParserStruct;
begin
  if Node <> nil then
    begin
      Root := Node.AddChild('queries');
      for I := 0 to Count - 1 do
      begin
        Item := Root.AddChild('*');
        Get(I).SetToParserStruct(Item);
      end;
    end;
end;
{ @end $5E28AC }

procedure TXQueries.SaveToParserFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    SetToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;

procedure TXQueries.LoadFromParserFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then GetFromParserStruct(Parser.GetSection(0), True);
    Parser.Destroy;
  end;
end;

{ @routine $5E291C TXQueryMachine_SetCadencer }
procedure TXQueryMachine.SetCadencer(Cadencer: TOSWCadencer);
begin
  Cadencer.Subscribe(Self);
end;
{ @end $5E291C }

{ @routine $5E2924 TXQueryMachine_Create }
constructor TXQueryMachine.Create(AOwner: TComponent);
begin
  inherited Create(nil);
  FExecutedEvent := nil;
  FEventStack := TPersistentObjectList.Create;
  FOnInitial := '';
  FOnAfterLoad := '';
  FOnBeforeSave := '';
  FLocaleTableList := nil;
  FStateMachine := TXStateMachine.Create;
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
  FQueries := TXQueries.Create(Self);
  FCustomQueries := TXQueries.Create(Self);
  FCustomOnInitial := '';
  FCustomOnAfterLoad := '';
  FCustomOnBeforeSave := '';
  FQueryFiles := TStringList.Create;
  FQuestQueries := TXQueries.Create(Self);
  FQuestOnInitial := '';
  FQuestOnAfterLoad := '';
  FQuestOnBeforeSave := '';
  FQuestOnProgress := '';
  FQuestProgressInterval := 1000;
  FQuestProgressTime := 0;
  FQuestOnAfterBattle := '';
  FQuestOnBeforeBattle := '';
  FQuestOnChangeArmy := '';
  FQuestOnChangeInventory := '';
  FQuestOnCollideObject := '';
  FQuestOnUncollideObject := '';
  SetCadencer(TXProject(AOwner).FCadencer);
end;
{ @end $5E2924 }

{ @routine $5E2A88 TXQueryMachine_Destroy }
destructor TXQueryMachine.Destroy;
begin
  FQuestQueries.Free;
  FCustomQueries.Free;
  FQueries.Free;
  FStateMachine.Free;
  FEventStack.CleanFree;
  FQueryFiles.Free;
  inherited Destroy;
end;
{ @end $5E2A88 }

{ @routine $5E2AE0 TXQueryMachine_ExecuteState }
procedure TXQueryMachine.ExecuteState(const State: AnsiString; Owner: TObject; EventKind: TQueryOnEvent);
begin
  if State <> '' then
    begin
      if FExecutedEvent <> nil then
      FEventStack.Add(FExecutedEvent);
      if Owner <> nil then
      FExecutedEvent := TXExecutedEvent.Create(Owner, EventKind)
    else
      FExecutedEvent := nil;
      FStateMachine.ExecuteState(State);
      if FExecutedEvent <> nil then
      begin
        FExecutedEvent.Destroy;
        FExecutedEvent := nil;
      end;
      if FEventStack.Count > 0 then
      begin
        FExecutedEvent := TXExecutedEvent(FEventStack.Last);
        FEventStack.Delete(FEventStack.Count - 1);
      end;
    end;
end;
{ @end $5E2AE0 }

{ @routine $5E2B68 TXQueryMachine_GetFromParserStruct }
procedure TXQueryMachine.GetFromParserStruct(Root: TOSWParserStruct);
var
  FileScript: AnsiString;
  Node, Item: TOSWParserStruct;
  I: Integer;
  J: Integer;
  Parser: TOSWParserEx;
begin
  if Root <> nil then
  begin
    FEventStack.Clean;
    FCustomQueries.Clear;
    FQuestQueries.Clear;
    FQuestProgressTime := 0;
    FQueryFiles.Clear;
    FQueries.Clear;
    Item := Root.GetChild('statemachine');
    if Item <> nil then
    begin
      FileScript := Item.ReadAsString('file', '');
      FStateMachine.LoadFromTextFile(FileScript);
      FOnInitial := Item.ReadAsString('OnInitial', '');
      FOnAfterLoad := Item.ReadAsString('OnAfterLoad', '');
      FOnBeforeSave := Item.ReadAsString('OnBeforeSave', '');
      FCustomOnInitial := Item.ReadAsString('CustomOnInitial', '');
      FCustomOnAfterLoad := Item.ReadAsString('CustomOnAfterLoad', '');
      FCustomOnBeforeSave := Item.ReadAsString('CustomOnBeforeSave', '');
      FQuestOnInitial := Item.ReadAsString('QuestOnInitial', '');
      FQuestOnAfterLoad := Item.ReadAsString('QuestOnAfterLoad', '');
      FQuestOnBeforeSave := Item.ReadAsString('QuestOnBeforeSave', '');
      FQuestOnProgress := Item.ReadAsString('QuestOnProgress', '');
      FQuestProgressInterval := Item.ReadAsInteger('QuestProgressInterval', 1000);
      FQuestOnAfterBattle := Item.ReadAsString('QuestOnAfterBattle', '');
      FQuestOnBeforeBattle := Item.ReadAsString('QuestOnBeforeBattle', '');
      FQuestOnChangeArmy := Item.ReadAsString('QuestOnChangeArmy', '');
      FQuestOnChangeInventory := Item.ReadAsString('QuestOnChangeInventory', '');
      FQuestOnCollideObject := Item.ReadAsString('QuestOnCollideObject', '');
      FQuestOnUncollideObject := Item.ReadAsString('QuestOnUncollideObject', '');
    end;
    Node := Root.GetChild('queries');
    if Node <> nil then
      for I := 0 to Node.GetCount - 1 do
      begin
        Item := Node.GetChildByIndex(I);
        FQueryFiles.Add(Item.Value);
      end;
    Parser := TOSWParserEx.Create;
    for I := 0 to FQueryFiles.Count - 1 do
      if FileStreamExists(FQueryFiles[I]) then
      begin
        Parser.LoadFromFile(FQueryFiles[I]);
        for J := 0 to Parser.GetCount - 1 do
          FQueries.GetFromParserStruct(Parser.GetSection(J), False);
      end;
    Parser.Destroy;
  end;
end;
{ @end $5E2B68 }

{ @routine $5E3108 TXQueryMachine_SetToParserStruct }
procedure TXQueryMachine.SetToParserStruct(Root: TOSWParserStruct);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if Root <> nil then
    begin
      Node := Root.AddChild('statemachine');
      if Node <> nil then
      begin
        Node.WriteAsStringDef('file', FStateMachine.FFileScript, '');
        Node.WriteAsStringDef('OnInitial', FOnInitial, '');
        Node.WriteAsStringDef('OnAfterLoad', FOnAfterLoad, '');
        Node.WriteAsStringDef('OnBeforeSave', FOnBeforeSave, '');
        Node.WriteAsStringDef('CustomOnInitial', FCustomOnInitial, '');
        Node.WriteAsStringDef('CustomOnAfterLoad', FCustomOnAfterLoad, '');
        Node.WriteAsStringDef('CustomOnBeforeSave', FCustomOnBeforeSave, '');
        Node.WriteAsStringDef('QuestOnInitial', FQuestOnInitial, '');
        Node.WriteAsStringDef('QuestOnAfterLoad', FQuestOnAfterLoad, '');
        Node.WriteAsStringDef('QuestOnBeforeSave', FQuestOnBeforeSave, '');
        Node.WriteAsStringDef('QuestOnProgress', FQuestOnProgress, '');
        Node.WriteAsIntegerDef('QuestProgressInterval', FQuestProgressInterval, 0);
        Node.WriteAsStringDef('QuestOnAfterBattle', FQuestOnAfterBattle, '');
        Node.WriteAsStringDef('QuestOnBeforeBattle', FQuestOnBeforeBattle, '');
        Node.WriteAsStringDef('QuestOnChangeArmy', FQuestOnChangeArmy, '');
        Node.WriteAsStringDef('QuestOnChangeInventory', FQuestOnChangeInventory, '');
        Node.WriteAsStringDef('QuestOnCollideObject', FQuestOnCollideObject, '');
        Node.WriteAsStringDef('QuestOnUncollideObject', FQuestOnUncollideObject, '');
      end;
      Node := Root.AddChild('queries');
      for I := 0 to FQueryFiles.Count - 1 do
      Node.AddChild('*').Value := FQueryFiles[I];
    end;
end;
{ @end $5E3108 }

{ @routine $5E3518 TXQueryMachine_SaveToParserFile }
procedure TXQueryMachine.SaveToParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if Filename <> '' then
    begin
      if FOnBeforeSave <> '' then
      ExecuteState(FOnBeforeSave, nil, qoeNone);
      Parser := TOSWParserEx.Create;
      SetToParserStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToFile(Filename);
      Parser.Destroy;
    end;
end;
{ @end $5E3518 }

{ @routine $5E3574 TXQueryMachine_LoadFromParserFile }
procedure TXQueryMachine.LoadFromParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(Filename) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(Filename);
      if Parser.GetSection(0) <> nil then
      GetFromParserStruct(Parser.GetSection(0));
      Parser.Destroy;
      if FOnInitial <> '' then
      ExecuteState(FOnInitial, nil, qoeNone);
      if FCustomOnInitial <> '' then
      ExecuteState(FCustomOnInitial, nil, qoeNone);
      if FQuestOnInitial <> '' then
      ExecuteState(FQuestOnInitial, nil, qoeNone);
      if FOnAfterLoad <> '' then
      ExecuteState(FOnAfterLoad, nil, qoeNone);
    end;
end;
{ @end $5E3574 }

{ @routine $5E3620 TXQueryMachine_CustomQueryLast }
function TXQueryMachine.CustomQueryLast: TXQuery;
begin
  if FCustomQueries.Count > 0 then
    Result := TXQuery(FCustomQueries.FItems.Last)
  else
    Result := nil;
end;
{ @end $5E3620 }

{ @routine $5E3640 TXQueryMachine_CustomQueryGet }
function TXQueryMachine.CustomQueryGet(const Id: AnsiString): TXQuery;
begin
  Result := FCustomQueries.Get(Id);
end;
{ @end $5E3640 }

{ @routine $5E364C TXQueryMachine_CustomQueryDelete }
procedure TXQueryMachine.CustomQueryDelete(const Id: AnsiString);
begin
  FCustomQueries.Delete(FCustomQueries.IndexOf(Id));
end;
{ @end $5E364C }

{ @routine $5E366C TXQueryMachine_CustomQueryDeleteLast }
procedure TXQueryMachine.CustomQueryDeleteLast;
begin
  if FCustomQueries.Count > 0 then
    FCustomQueries.Remove(TXQuery(FCustomQueries.FItems.Last));
end;
{ @end $5E366C }

{ @routine $5E3694 TXQueryMachine_CustomQueryCreate }
function TXQueryMachine.CustomQueryCreate(const Id: AnsiString): TXQuery;
var
  Source, Query: TXQuery;
begin
  Source := FQueries.Get(Id);
  if Source <> nil then
  begin
    Query := FCustomQueries.GetOrAdd(Id);
    Query.Assign(Source);
    Result := Query;
  end
  else
    Result := nil;
end;
{ @end $5E3694 }

{ @routine $5E36CC TXQueryMachine_CustomQueriesClear }
procedure TXQueryMachine.CustomQueriesClear;
begin
  FCustomQueries.Clear;
end;
{ @end $5E36CC }

{ @routine $5E36D8 TXQueryMachine_CustomQueriesCount }
function TXQueryMachine.CustomQueriesCount: Integer;
begin
  Result := FCustomQueries.Count;
end;
{ @end $5E36D8 }

{ @routine $5E36E4 TXQueryMachine_CustomSaveToParserFile }
procedure TXQueryMachine.CustomSaveToParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if Filename <> '' then
    begin
      if FCustomOnBeforeSave <> '' then
      ExecuteState(FCustomOnBeforeSave, nil, qoeNone);
      Parser := TOSWParserEx.Create;
      Root := Parser.AddSection(nil, '', '', '');
      Node := Root.AddChild('statemachine');
      Node.WriteAsStringDef('CustomOnInitial', FCustomOnInitial, '');
      Node.WriteAsStringDef('CustomOnAfterLoad', FCustomOnAfterLoad, '');
      Node.WriteAsStringDef('CustomOnBeforeSave', FCustomOnBeforeSave, '');
      FCustomQueries.SetToParserStruct(Root);
      Parser.SaveToFile(Filename);
      Parser.Destroy;
    end;
end;
{ @end $5E36E4 }

{ @routine $5E37F8 TXQueryMachine_CustomLoadFromParserFile }
procedure TXQueryMachine.CustomLoadFromParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if FileStreamExists(Filename) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(Filename);
      Root := Parser.GetSection(0);
      if Root <> nil then
      begin
        Node := Root.GetChild('statemachine');
        if Node <> nil then
        begin
          FCustomOnInitial := Node.ReadAsString('CustomOnInitial', FCustomOnInitial);
          FCustomOnAfterLoad := Node.ReadAsString('CustomOnAfterLoad', FCustomOnAfterLoad);
          FCustomOnBeforeSave := Node.ReadAsString('CustomOnBeforeSave', FCustomOnBeforeSave);
        end;
        FCustomQueries.GetFromParserStruct(Root, True);
      end;
      Parser.Destroy;
      if FCustomOnAfterLoad <> '' then
      ExecuteState(FCustomOnAfterLoad, nil, qoeNone);
    end;
end;
{ @end $5E37F8 }

{ @routine $5E3978 TXQueryMachine_QuestQueryLast }
function TXQueryMachine.QuestQueryLast: TXQuery;
begin
  if FQuestQueries.Count > 0 then
    Result := TXQuery(FQuestQueries.FItems.Last)
  else
    Result := nil;
end;
{ @end $5E3978 }

{ @routine $5E3998 TXQueryMachine_QuestQueryGet }
function TXQueryMachine.QuestQueryGet(const Id: AnsiString): TXQuery;
begin
  Result := FQuestQueries.Get(Id);
end;
{ @end $5E3998 }

{ @routine $5E39A4 TXQueryMachine_QuestQueryDelete }
procedure TXQueryMachine.QuestQueryDelete(const Id: AnsiString);
begin
  FQuestQueries.Delete(FQuestQueries.IndexOf(Id));
end;
{ @end $5E39A4 }

{ @routine $5E39C4 TXQueryMachine_QuestQueryDeleteLast }
procedure TXQueryMachine.QuestQueryDeleteLast;
begin
  if FQuestQueries.Count > 0 then
    FQuestQueries.Remove(TXQuery(FQuestQueries.FItems.Last));
end;
{ @end $5E39C4 }

{ @routine $5E39EC TXQueryMachine_QuestQueryCreate }
function TXQueryMachine.QuestQueryCreate(const Id: AnsiString): TXQuery;
var
  Source, Query: TXQuery;
begin
  Source := FQueries.Get(Id);
  if Source <> nil then
  begin
    Query := FQuestQueries.GetOrAdd(Id);
    Query.Assign(Source);
    Result := Query;
  end
  else
    Result := nil;
end;
{ @end $5E39EC }

{ @routine $5E3A24 TXQueryMachine_QuestQueryAddNew }
function TXQueryMachine.QuestQueryAddNew(const Id: AnsiString): TXQuery;
var
  Source, Query: TXQuery;
begin
  Source := FQueries.Get(Id);
  if Source <> nil then
  begin
    Query := FQuestQueries.Add;
    Query.Assign(Source);
    Result := Query;
  end
  else
    Result := nil;
end;
{ @end $5E3A24 }

{ @routine $5E3A54 TXQueryMachine_QuestQueriesClear }
procedure TXQueryMachine.QuestQueriesClear;
begin
  FQuestQueries.Clear;
end;
{ @end $5E3A54 }

{ @routine $5E3A60 TXQueryMachine_QuestQueriesCount }
function TXQueryMachine.QuestQueriesCount: Integer;
begin
  Result := FQuestQueries.Count;
end;
{ @end $5E3A60 }

{ @routine $5E3A6C TXQueryMachine_QuestSaveToParserFile }
procedure TXQueryMachine.QuestSaveToParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if Filename <> '' then
    begin
      if FQuestOnBeforeSave <> '' then
      ExecuteState(FQuestOnBeforeSave, nil, qoeNone);
      Parser := TOSWParserEx.Create;
      Root := Parser.AddSection(nil, '', '', '');
      Node := Root.AddChild('statemachine');
      Node.WriteAsStringDef('QuestOnInitial', FQuestOnInitial, '');
      Node.WriteAsStringDef('QuestOnAfterLoad', FQuestOnAfterLoad, '');
      Node.WriteAsStringDef('QuestOnBeforeSave', FQuestOnBeforeSave, '');
      Node.WriteAsStringDef('QuestOnProgress', FQuestOnProgress, '');
      Node.WriteAsIntegerDef('QuestProgressInterval', FQuestProgressInterval, 0);
      Node.WriteAsStringDef('QuestOnAfterBattle', FQuestOnAfterBattle, '');
      Node.WriteAsStringDef('QuestOnBeforeBattle', FQuestOnBeforeBattle, '');
      Node.WriteAsStringDef('QuestOnChangeArmy', FQuestOnChangeArmy, '');
      Node.WriteAsStringDef('QuestOnChangeInventory', FQuestOnChangeInventory, '');
      Node.WriteAsStringDef('QuestOnCollideObject', FQuestOnCollideObject, '');
      Node.WriteAsStringDef('QuestOnUncollideObject', FQuestOnUncollideObject, '');
      Node := Node.AddChild('variables');
      FStateMachine.FStack.SaveToStruct(Node);
      FQuestQueries.SetToParserStruct(Root);
      Parser.SaveToFile(Filename);
      Parser.Destroy;
    end;
end;
{ @end $5E3A6C }

{ @routine $5E3D34 TXQueryMachine_QuestLoadFromParserFile }
procedure TXQueryMachine.QuestLoadFromParserFile(const Filename: AnsiString);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if FileStreamExists(Filename) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(Filename);
      Root := Parser.GetSection(0);
      if Root <> nil then
      begin
        Node := Root.GetChild('statemachine');
        if Node <> nil then
        begin
          FQuestOnInitial := Node.ReadAsString('QuestOnInitial', FQuestOnInitial);
          FQuestOnAfterLoad := Node.ReadAsString('QuestOnAfterLoad', FQuestOnAfterLoad);
          FQuestOnBeforeSave := Node.ReadAsString('QuestOnBeforeSave', FQuestOnBeforeSave);
          FQuestOnProgress := Node.ReadAsString('QuestOnProgress', FQuestOnProgress);
          FQuestProgressInterval := Node.ReadAsInteger('QuestProgressInterval', FQuestProgressInterval);
          FQuestOnAfterBattle := Node.ReadAsString('QuestOnAfterBattle', FQuestOnAfterBattle);
          FQuestOnBeforeBattle := Node.ReadAsString('QuestOnBeforeBattle', FQuestOnBeforeBattle);
          FQuestOnChangeArmy := Node.ReadAsString('QuestOnChangeArmy', FQuestOnChangeArmy);
          FQuestOnChangeInventory := Node.ReadAsString('QuestOnChangeInventory', FQuestOnChangeInventory);
          FQuestOnCollideObject := Node.ReadAsString('QuestOnCollideObject', FQuestOnCollideObject);
          FQuestOnUncollideObject := Node.ReadAsString('QuestOnUncollideObject', FQuestOnUncollideObject);
          Node := Node.GetChild('variables');
          if Node <> nil then
          FStateMachine.FStack.LoadFromStruct(Node);
        end;
        FQuestQueries.GetFromParserStruct(Root, True);
      end;
      Parser.Destroy;
      if FQuestOnAfterLoad <> '' then
      ExecuteState(FQuestOnAfterLoad, nil, qoeNone);
    end;
end;
{ @end $5E3D34 }

{ @routine $5E40E8 TXQueryMachine_SaveRuntimeToParserFile }
procedure TXQueryMachine.SaveRuntimeToParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if Filename <> '' then
    begin
      if FOnBeforeSave <> '' then
      ExecuteState(FOnBeforeSave, nil, qoeNone);
      if FCustomOnBeforeSave <> '' then
      ExecuteState(FCustomOnBeforeSave, nil, qoeNone);
      if FQuestOnBeforeSave <> '' then
      ExecuteState(FQuestOnBeforeSave, nil, qoeNone);
      Parser := TOSWParserEx.Create;
      Root := Parser.AddSection(nil, '', '', '');
      Node := Root.AddChild('statemachine');
      if states then
      begin
        Node.WriteAsStringDef('file', FStateMachine.FFileScript, '');
        Node.WriteAsStringDef('OnInitial', FOnInitial, '');
        Node.WriteAsStringDef('OnAfterLoad', FOnAfterLoad, '');
        Node.WriteAsStringDef('OnBeforeSave', FOnBeforeSave, '');
        Node.WriteAsStringDef('CustomOnInitial', FCustomOnInitial, '');
        Node.WriteAsStringDef('CustomOnAfterLoad', FCustomOnAfterLoad, '');
        Node.WriteAsStringDef('CustomOnBeforeSave', FCustomOnBeforeSave, '');
        Node.WriteAsStringDef('QuestOnInitial', FQuestOnInitial, '');
        Node.WriteAsStringDef('QuestOnAfterLoad', FQuestOnAfterLoad, '');
        Node.WriteAsStringDef('QuestOnBeforeSave', FQuestOnBeforeSave, '');
        Node.WriteAsStringDef('QuestOnProgress', FQuestOnProgress, '');
        Node.WriteAsIntegerDef('QuestProgressInterval', FQuestProgressInterval, 0);
        Node.WriteAsStringDef('QuestOnAfterBattle', FQuestOnAfterBattle, '');
        Node.WriteAsStringDef('QuestOnBeforeBattle', FQuestOnBeforeBattle, '');
        Node.WriteAsStringDef('QuestOnChangeArmy', FQuestOnChangeArmy, '');
        Node.WriteAsStringDef('QuestOnChangeInventory', FQuestOnChangeInventory, '');
        Node.WriteAsStringDef('QuestOnCollideObject', FQuestOnCollideObject, '');
        Node.WriteAsStringDef('QuestOnUncollideObject', FQuestOnUncollideObject, '');
      end;
      if variables then
      begin
        Node := Node.AddChild('variables');
        FStateMachine.FStack.SaveToStruct(Node);
      end;
      if queries then
      begin
        Node := Root.AddChild('queries');
        FQueries.SetToParserStruct(Node);
      end;
      if custom then
      begin
        Node := Root.AddChild('custom');
        FCustomQueries.SetToParserStruct(Node);
      end;
      if quest then
      begin
        Node := Root.AddChild('quest');
        FQuestQueries.SetToParserStruct(Node);
      end;
      Parser.SaveToFile(Filename);
      Parser.Destroy;
    end;
end;
{ @end $5E40E8 }

{ @routine $5E4594 TXQueryMachine_LoadRuntimeFromParserFile }
procedure TXQueryMachine.LoadRuntimeFromParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if FileStreamExists(Filename) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(Filename);
      Root := Parser.GetSection(0);
      if Root <> nil then
      begin
        Node := Root.GetChild('statemachine');
        if Node <> nil then
        begin
          if states then
          begin
            FOnInitial := Node.ReadAsString('OnInitial', FOnInitial);
            FOnAfterLoad := Node.ReadAsString('OnAfterLoad', FOnAfterLoad);
            FOnBeforeSave := Node.ReadAsString('OnBeforeSave', FOnBeforeSave);
            FCustomOnInitial := Node.ReadAsString('CustomOnInitial', FCustomOnInitial);
            FCustomOnAfterLoad := Node.ReadAsString('CustomOnAfterLoad', FCustomOnAfterLoad);
            FCustomOnBeforeSave := Node.ReadAsString('CustomOnBeforeSave', FCustomOnBeforeSave);
            FQuestOnInitial := Node.ReadAsString('QuestOnInitial', FQuestOnInitial);
            FQuestOnAfterLoad := Node.ReadAsString('QuestOnAfterLoad', FQuestOnAfterLoad);
            FQuestOnBeforeSave := Node.ReadAsString('QuestOnBeforeSave', FQuestOnBeforeSave);
            FQuestOnProgress := Node.ReadAsString('QuestOnProgress', FQuestOnProgress);
            FQuestProgressInterval := Node.ReadAsInteger('QuestProgressInterval', FQuestProgressInterval);
            FQuestOnAfterBattle := Node.ReadAsString('QuestOnAfterBattle', FQuestOnAfterBattle);
            FQuestOnBeforeBattle := Node.ReadAsString('QuestOnBeforeBattle', FQuestOnBeforeBattle);
            FQuestOnChangeArmy := Node.ReadAsString('QuestOnChangeArmy', FQuestOnChangeArmy);
            FQuestOnChangeInventory := Node.ReadAsString('QuestOnChangeInventory', FQuestOnChangeInventory);
            FQuestOnCollideObject := Node.ReadAsString('QuestOnCollideObject', FQuestOnCollideObject);
            FQuestOnUncollideObject := Node.ReadAsString('QuestOnUncollideObject', FQuestOnUncollideObject);
          end;
          if variables then
          begin
            Node := Node.GetChild('variables');
            if Node <> nil then
            FStateMachine.FStack.LoadFromStruct(Node);
          end;
        end;
        if queries then
        begin
          Node := Root.GetChild('queries');
          if Node <> nil then
          FQueries.GetFromParserStruct(Node, True);
        end;
        if custom then
        begin
          Node := Root.GetChild('custom');
          if Node <> nil then
          FCustomQueries.GetFromParserStruct(Node, True);
        end;
        if quest then
        begin
          Node := Root.GetChild('quest');
          if Node <> nil then
          FQuestQueries.GetFromParserStruct(Node, True);
        end;
      end;
      Parser.Destroy;
      if FOnAfterLoad <> '' then
      ExecuteState(FOnAfterLoad, nil, qoeNone);
      if FCustomOnAfterLoad <> '' then
      ExecuteState(FCustomOnAfterLoad, nil, qoeNone);
      if FQuestOnAfterLoad <> '' then
      ExecuteState(FQuestOnAfterLoad, nil, qoeNone);
    end;
end;
{ @end $5E4594 }

{ @routine $5E4B60 TXQueryMachine_DoProgress }
procedure TXQueryMachine.DoProgress(const Times: TProgressTimes);
begin
  if (FQuestProgressInterval > 0) and (FQuestOnProgress <> '') and
    (ActiveManager <> nil) and (TXProject(Owner).FProjectMode = pmRun) then
  begin
    FQuestProgressTime := ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000.0) /
      FQuestProgressInterval + FQuestProgressTime;
    if FQuestProgressTime > 1.0 then
    begin
      ExecuteState(FQuestOnProgress, nil, qoeProgress);
      FQuestProgressTime := System.Frac(FQuestProgressTime);
    end;
  end;
end;
{ @end $5E4B60 }

// @unit-initialization $5E4C30
// @unit-finalization $5E4BE8
initialization
finalization
end.
