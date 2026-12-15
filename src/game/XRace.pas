unit XRace;

interface

uses Classes, XObjectCollection, XLODActorLibrary, XStateMachineLibrary, XStateMachine;

type
  TXRace = class;
  TXRaces = class;

  TXRace = class(TCollectionItem) // @size $38
  public
    FTag: Integer; // @offset $0C
    FName: AnsiString; // @offset $10
    FDescription: AnsiString; // @offset $14
    FPriority: Integer; // @offset $18
    FEnabled: Boolean; // @offset $1C
    FGlobalStateMachine: TXStateMachine; // @offset $20
    FGroupsStateMachine: TXStateMachine; // @offset $24
    FGlobalStateMachineEnabled: Boolean; // @offset $28
    FGroupsStateMachineEnabled: Boolean; // @offset $29
    FGlobalStateMachineInterval: Integer; // @offset $2C
    FGroupsStateMachineInterval: Integer; // @offset $30
    FObjectCollection: TXObjectCollection; // @offset $34
    procedure SetGlobalStateMachine(Value: TXStateMachine); // @addr $572A74
    procedure SetGroupsStateMachine(Value: TXStateMachine); // @addr $572A90
    function GetObjectBaseName(Index: Integer): AnsiString; // @addr $572AAC
    function GetObjectItemByIndex(Index: Integer): TXObjectItem; // @addr $572ADC
    function GetObjectItemByBaseName(Name: AnsiString): TXObjectItem; // @addr $572B04
    procedure SetObjectCollection(Value: TXObjectCollection); // @addr $572B54
    function GetCountObjectCollection: Integer; // @addr $572B60
    function GetLODActorLibrary: TXLODActorLibrary; // @addr $572B6C
    function GetRaces: TXRaces; // @addr $572B74
    function GetStateMachineLibrary: TXStateMachineLibrary; // @addr $572B78
    constructor Create(Collection: TCollection); override; // @addr $572B80 @slot $1C
    destructor Destroy; override; // @addr $572C38
    procedure Assign(Source: TPersistent); override; // @addr $572C7C @slot $08
    function GetDisplayName: AnsiString; override; // @addr $572D04 @slot $0C
    procedure SetObjectBaseName(Index: Integer; const Name: AnsiString); // @unbound
    procedure SetObjectItemByIndex(Index: Integer; Item: TXObjectItem); // @unbound
    procedure SetObjectItemByBaseName(Name: AnsiString; Item: TXObjectItem); // @unbound
    function AddObjectItem: TXObjectItem; // @unbound
    procedure ClearObjectCollection; // @unbound
    procedure RemoveObjectItem(Item: TXObjectItem); // @unbound
    procedure RemoveObjectItemByBaseName(const Name: AnsiString); // @unbound
    procedure RemoveObjectItemByIndex(Index: Integer); // @unbound
  published
    property Tag: Integer read FTag write FTag;
    property Name: AnsiString read FName write FName;
    property Description: AnsiString read FDescription write FDescription;
    property Priority: Integer read FPriority write FPriority;
    property Enabled: Boolean read FEnabled write FEnabled;
    property GlobalStateMachine: TXStateMachine read FGlobalStateMachine write SetGlobalStateMachine;
    property GroupsStateMachine: TXStateMachine read FGroupsStateMachine write SetGroupsStateMachine;
    property GlobalStateMachineEnabled: Boolean read FGlobalStateMachineEnabled write FGlobalStateMachineEnabled;
    property GroupsStateMachineEnabled: Boolean read FGroupsStateMachineEnabled write FGroupsStateMachineEnabled;
    property GlobalStateMachineInterval: Integer read FGlobalStateMachineInterval write FGlobalStateMachineInterval;
    property GroupsStateMachineInterval: Integer read FGroupsStateMachineInterval write FGroupsStateMachineInterval;
    property ObjectCollection: TXObjectCollection read FObjectCollection write SetObjectCollection;
    property CountObjectCollection: Integer read GetCountObjectCollection;
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary;
    property StateMachineLibrary: TXStateMachineLibrary read GetStateMachineLibrary;
    property Races: TXRaces read GetRaces;
  end;

  TXRaces = class(TCollection) // @size $20
  public
    FLODActorLibrary: TXLODActorLibrary; // @offset $18
    FStateMachineLibrary: TXStateMachineLibrary; // @offset $1C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $572F30
    constructor Create(ActorLibrary: TXLODActorLibrary; MachineLibrary: TXStateMachineLibrary); // @addr $572D5C
    procedure Assign(Source: TPersistent); override; // @addr $572D54 @slot $08
    destructor Destroy; override; // @addr $572DAC
    function GetRaceByTag(Tag: Integer): TXRace; // @addr $572DD4
    function GetRaceByIndex(Index: Integer): TXRace; // @addr $572DDC
    function GetRaceByName(Name: AnsiString): TXRace; // @addr $572DF0
    function GetObjectItemByRaceNameAndBaseName(RaceName, ObjectName: AnsiString): TXObjectItem; // @addr $572E40
    procedure SetLODActorLibrary(Value: TXLODActorLibrary); // @addr $572EB4
    function AddRace: TXRace; // @addr $572EC0
    procedure ClearRaces; // @addr $572ED8
    function CountOfRaces: Integer; // @addr $572EE0
    function FindRaceTag(Tag: Integer): TXRace; // @addr $572EE8
    function FindRaceByName(const Name: AnsiString): TXRace; // @addr $572F90
    procedure LoadFromStream(Stream: TStream); // @addr $573038
    procedure RacesUnloadObjectCollection; // @addr $5733F0
    procedure ResetFunctionAddress; // @addr $573420
    procedure SetRaceByIndex(Index: Integer; Race: TXRace); // @unbound
    procedure SetRaceByName(Name: AnsiString; Race: TXRace); // @unbound
    procedure SetObjectItemByRaceNameAndBaseName(RaceName, BaseName: AnsiString; Item: TXObjectItem); // @unbound
    procedure RemoveRace(Race: TXRace); overload; // @unbound
    procedure RemoveRace(const Name: AnsiString); overload; // @unbound
    procedure DeleteRace(Index: Integer); // @unbound
    function IndexOfRace(Race: TXRace): Integer; // @unbound
    function FindItemID(ID: Integer): TXRace; // @unbound
    function FindIndexByName(const Name: AnsiString): Integer; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure RacesLoadObjectCollection; // @unbound
  published
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write SetLODActorLibrary;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write FStateMachineLibrary;
  end;

implementation

uses OSWSerializer, SysUtils, OSWApplicationFileIO, XMisc;

{ @routine $572A74 TXRace_SetGlobalStateMachine }
procedure TXRace.SetGlobalStateMachine(Value: TXStateMachine);
begin
  FGlobalStateMachine.Assign(Value);
  FGlobalStateMachine.FTagObjectByStateMachine := 0;
  FGlobalStateMachine.Initialize;
end;
{ @end $572A74 }

{ @routine $572A90 TXRace_SetGroupsStateMachine }
procedure TXRace.SetGroupsStateMachine(Value: TXStateMachine);
begin
  FGroupsStateMachine.Assign(Value);
  FGroupsStateMachine.FTagObjectByStateMachine := 0;
  FGroupsStateMachine.Initialize;
end;
{ @end $572A90 }

{ @routine $572AAC TXRace_GetObjectBaseName }
function TXRace.GetObjectBaseName(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < GetCountObjectCollection) then Result := FObjectCollection.GetObjectItems(Index).GetBaseName;
end;
{ @end $572AAC }

{ @routine $572ADC TXRace_GetObjectItemByIndex }
function TXRace.GetObjectItemByIndex(Index: Integer): TXObjectItem;
begin
  if (Index >= 0) and (Index < GetCountObjectCollection) then Result := FObjectCollection.GetObjectItems(Index) else Result := nil;
end;
{ @end $572ADC }

{ @routine $572B04 TXRace_GetObjectItemByBaseName }
function TXRace.GetObjectItemByBaseName(Name: AnsiString): TXObjectItem;
begin
  Result := FObjectCollection.FindObjectItemBaseName(Name);
end;
{ @end $572B04 }

procedure TXRace.SetObjectBaseName(Index: Integer; const Name: AnsiString);
var
  Item: TXObjectItem;
begin
  Item := GetObjectItemByIndex(Index);
  if Assigned(Item) then Item.BaseName := Name;
end;

procedure TXRace.SetObjectItemByIndex(Index: Integer; Item: TXObjectItem);
begin
  FObjectCollection.SetObjectItems(Index, Item);
end;

procedure TXRace.SetObjectItemByBaseName(Name: AnsiString; Item: TXObjectItem);
var
  Index: Integer;
begin
  Index := FObjectCollection.FindIndexBaseName(Name);
  if Index <> -1 then SetObjectItemByIndex(Index, Item);
end;

{ @routine $572B54 TXRace_SetObjectCollection }
procedure TXRace.SetObjectCollection(Value: TXObjectCollection);
begin
  FObjectCollection.Assign(Value);
end;
{ @end $572B54 }

{ @routine $572B60 TXRace_GetCountObjectCollection }
function TXRace.GetCountObjectCollection: Integer;
begin
  Result := FObjectCollection.Count;
end;
{ @end $572B60 }

{ @routine $572B6C TXRace_GetLODActorLibrary }
function TXRace.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := TXRaces(Collection).FLODActorLibrary;
end;
{ @end $572B6C }

{ @routine $572B74 TXRace_GetRaces }
function TXRace.GetRaces: TXRaces;
begin
  Result := TXRaces(Collection);
end;
{ @end $572B74 }

{ @routine $572B78 TXRace_GetStateMachineLibrary }
function TXRace.GetStateMachineLibrary: TXStateMachineLibrary;
begin
  Result := TXRaces(Collection).FStateMachineLibrary;
end;
{ @end $572B78 }

{ @routine $572B80 TXRace_Create }
constructor TXRace.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := '';
  FDescription := '';
  FPriority := 100;
  FEnabled := False;
  FGlobalStateMachine := TXStateMachine.Create;
  FGroupsStateMachine := TXStateMachine.Create;
  FGlobalStateMachineEnabled := False;
  FGroupsStateMachineEnabled := False;
  FGlobalStateMachineInterval := 500;
  FGroupsStateMachineInterval := 500;
  FObjectCollection := TXObjectCollection.Create(GetLODActorLibrary);
  FObjectCollection.SetRace(TCollection(Self));
  FTag := 0;
end;
{ @end $572B80 }

{ @routine $572C38 TXRace_Destroy }
destructor TXRace.Destroy;
begin
  FGlobalStateMachine.Destroy;
  FGroupsStateMachine.Destroy;
  FObjectCollection.Destroy;
  inherited Destroy;
end;
{ @end $572C38 }

{ @routine $572C7C TXRace_Assign }
procedure TXRace.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXRace then
  begin
    FName := TXRace(Source).FName;
    FDescription := TXRace(Source).FDescription;
    FPriority := TXRace(Source).FPriority;
    FEnabled := TXRace(Source).FEnabled;
    FGlobalStateMachine.Assign(TXRace(Source).FGlobalStateMachine);
    FGroupsStateMachine.Assign(TXRace(Source).FGroupsStateMachine);
    FGlobalStateMachineEnabled := False;
    FGroupsStateMachineEnabled := False;
    FGlobalStateMachineInterval := 500;
    FGroupsStateMachineInterval := 500;
    FObjectCollection.Assign(TXRace(Source).FObjectCollection);
    FTag := TXRace(Source).FTag;
  end;
end;
{ @end $572C7C }

function TXRace.AddObjectItem: TXObjectItem;
begin
  Result := FObjectCollection.Add;
end;

procedure TXRace.RemoveObjectItem(Item: TXObjectItem);
begin
  FObjectCollection.RemoveObjectItem(Item);
end;

procedure TXRace.RemoveObjectItemByBaseName(const Name: AnsiString);
begin
  FObjectCollection.RemoveObjectItemByBaseName(Name);
end;

procedure TXRace.RemoveObjectItemByIndex(Index: Integer);
begin
  FObjectCollection.RemoveObjectItemByIndex(Index);
end;

procedure TXRace.ClearObjectCollection;
begin
  FObjectCollection.Clear;
end;

{ @routine $572D04 TXRace_GetDisplayName }
function TXRace.GetDisplayName: AnsiString;
begin
  Result := Format('%d - %s', [Index, FName]);
end;
{ @end $572D04 }

{ @routine $572D54 TXRaces_Assign }
procedure TXRaces.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $572D54 }

{ @routine $572D5C TXRaces_Create }
constructor TXRaces.Create(ActorLibrary: TXLODActorLibrary; MachineLibrary: TXStateMachineLibrary);
begin
  inherited Create(TXRace);
  FLODActorLibrary := ActorLibrary;
  FStateMachineLibrary := MachineLibrary;
end;
{ @end $572D5C }

{ @routine $572DAC TXRaces_Destroy }
destructor TXRaces.Destroy;
begin
  inherited Destroy;
end;
{ @end $572DAC }

{ @routine $572DD4 TXRaces_GetRaceByTag }
function TXRaces.GetRaceByTag(Tag: Integer): TXRace;
begin
  Result := FindRaceTag(Tag);
end;
{ @end $572DD4 }

procedure TXRaces.SetRaceByIndex(Index: Integer; Race: TXRace);
begin
  inherited SetItem(Index, Race);
end;

{ @routine $572DDC TXRaces_GetRaceByIndex }
function TXRaces.GetRaceByIndex(Index: Integer): TXRace;
begin
  Result := TXRace(inherited GetItem(Index));
end;
{ @end $572DDC }

{ @routine $572DF0 TXRaces_GetRaceByName }
function TXRaces.GetRaceByName(Name: AnsiString): TXRace;
begin
  Result := FindRaceByName(Name);
end;
{ @end $572DF0 }

procedure TXRaces.SetRaceByName(Name: AnsiString; Race: TXRace);
var
  Index: Integer;
begin
  Index := FindIndexByName(Name);
  if Index >= 0 then SetRaceByIndex(Index, Race);
end;

{ @routine $572E40 TXRaces_GetObjectItemByRaceNameAndBaseName }
function TXRaces.GetObjectItemByRaceNameAndBaseName(RaceName, ObjectName: AnsiString): TXObjectItem;
var
  Race: TXRace;
begin
  Race := FindRaceByName(RaceName);
  if Assigned(Race) then Result := Race.GetObjectItemByBaseName(ObjectName) else Result := nil;
end;
{ @end $572E40 }

procedure TXRaces.SetObjectItemByRaceNameAndBaseName(RaceName, BaseName: AnsiString; Item: TXObjectItem);
var
  Race: TXRace;
begin
  Race := FindRaceByName(RaceName);
  if Assigned(Race) then Race.SetObjectItemByBaseName(BaseName, Item);
end;

{ @routine $572EB4 TXRaces_SetLODActorLibrary }
procedure TXRaces.SetLODActorLibrary(Value: TXLODActorLibrary);
begin
  if Value <> FLODActorLibrary then FLODActorLibrary := Value;
end;
{ @end $572EB4 }

{ @routine $572EC0 TXRaces_AddRace }
function TXRaces.AddRace: TXRace;
begin
  Result := Add as TXRace;
end;
{ @end $572EC0 }

procedure TXRaces.RemoveRace(Race: TXRace);
begin
  if Assigned(Race) then DeleteRace(Race.Index);
end;

procedure TXRaces.RemoveRace(const Name: AnsiString);
begin
  RemoveRace(GetRaceByName(Name));
end;

procedure TXRaces.DeleteRace(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then Delete(Index);
end;

function TXRaces.IndexOfRace(Race: TXRace): Integer;
begin
  Result := -1;
  if Assigned(Race) then Result := Race.Index;
end;

{ @routine $572ED8 TXRaces_ClearRaces }
procedure TXRaces.ClearRaces;
begin
  inherited Clear;
end;
{ @end $572ED8 }

{ @routine $572EE0 TXRaces_CountOfRaces }
function TXRaces.CountOfRaces: Integer;
begin
  Result := Count;
end;
{ @end $572EE0 }

function TXRaces.FindItemID(ID: Integer): TXRace;
begin
  Result := inherited FindItemID(ID) as TXRace;
end;

{ @routine $572EE8 TXRaces_FindRaceTag }
function TXRaces.FindRaceTag(Tag: Integer): TXRace;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetRaceByIndex(I).FTag = Tag then
    begin
      Result := GetRaceByIndex(I);
      Break;
    end;
end;
{ @end $572EE8 }

procedure TXRaces.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $572F30 TXRaces_LoadFromFile }
procedure TXRaces.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $572F30 }

function TXRaces.FindIndexByName(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if CompareText(LowerCase(GetRaceByIndex(I).FName), LowerCase(Name)) = 0 then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $572F90 TXRaces_FindRaceByName }
function TXRaces.FindRaceByName(const Name: AnsiString): TXRace;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if CompareText(LowerCase(GetRaceByIndex(I).FName), LowerCase(Name)) = 0 then
    begin
      Result := GetRaceByIndex(I);
      Break;
    end;
end;
{ @end $572F90 }

{ @routine $573038 TXRaces_LoadFromStream }
procedure TXRaces.LoadFromStream(Stream: TStream);
var
  Value: AnsiString;
  I, Number: Integer;
  Flag: Boolean;
  Description: TStringList;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Race: TXRace;
begin
  if Assigned(Stream) then
  begin
    Clear;
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Description := TStringList.Create;
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      Race := AddRace;
      if Node.DoAsString(Value, 'Name') then Race.FName := Value;
      if Node.DoAsInteger(Number, 'Priority') then Race.FPriority := Number;
      if Node.DoAsBoolean(Flag, 'Enabled') then Race.FEnabled := Flag;
      Node.DoAsStrings(Description, 'Description', False);
      Race.FDescription := Description.Text;
      if Node.DoAsString(Value, 'GlobalStateMachine.LoadFromFile') and Assigned(FStateMachineLibrary) then
        Race.FGlobalStateMachine.Assign(FStateMachineLibrary.GetOrAdd(Value));
      if Node.DoAsString(Value, 'GroupsStateMachine.LoadFromFile') and Assigned(FStateMachineLibrary) then
        Race.FGroupsStateMachine.Assign(FStateMachineLibrary.GetOrAdd(Value));
      if Node.DoAsString(Value, 'ObjectCollection.LoadFromFile') and FileStreamExists(Value) then
        Race.FObjectCollection.LoadFromFile(Value);
      if Node.DoAsBoolean(Flag, 'GlobalStateMachineEnabled') then Race.FGlobalStateMachineEnabled := Flag;
      if Node.DoAsBoolean(Flag, 'GroupsStateMachineEnabled') then Race.FGroupsStateMachineEnabled := Flag;
      if Node.DoAsInteger(Number, 'GlobalStateMachineInterval') then Race.FGlobalStateMachineInterval := Number;
      if Node.DoAsInteger(Number, 'GroupsStateMachineInterval') then Race.FGroupsStateMachineInterval := Number;
      if Node.DoAsInteger(Number, 'Tag') then Race.FTag := Number else Race.FTag := 0;
    end;
    Description.Destroy;
    Parser.Destroy;
  end;
end;
{ @end $573038 }

procedure TXRaces.SaveToStream(Stream: TStream);
var
  Race: TXRace;
  Value: AnsiString;
  I: Integer;
  Flag: Boolean;
  Number: Integer;
  Node: TOSWParserStruct;
  Description: TStringList;
  Parser: TOSWParserEx;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Description := TStringList.Create;
    for I := 0 to Count - 1 do
    begin
      Race := TXRace(inherited GetItem(I));
      Node := Parser.AddSection(nil, '', '', '');
      Value := Race.Name;
      Node.DoAsString(Value, 'Name');
      Description.Text := Race.Description;
      Node.DoAsStrings(Description, 'Description', False);
      Number := Race.Priority;
      Node.DoAsInteger(Number, 'Priority');
      Flag := Race.Enabled;
      Node.DoAsBoolean(Flag, 'Enabled');
      Value := Race.FGlobalStateMachine.FFileScript;
      Node.DoAsString(Value, 'GlobalStateMachine.LoadFromFile');
      Value := Race.FGroupsStateMachine.FFileScript;
      Node.DoAsString(Value, 'GroupsStateMachine.LoadFromFile');
      Value := Race.FObjectCollection.FileName;
      Node.DoAsString(Value, 'ObjectCollection.LoadFromFile');
      Flag := Race.GlobalStateMachineEnabled;
      Node.DoAsBoolean(Flag, 'GlobalStateMachineEnabled');
      Flag := Race.GroupsStateMachineEnabled;
      Node.DoAsBoolean(Flag, 'GroupsStateMachineEnabled');
      Number := Race.GlobalStateMachineInterval;
      Node.DoAsInteger(Number, 'GlobalStateMachineInterval');
      Number := Race.GroupsStateMachineInterval;
      Node.DoAsInteger(Number, 'GroupsStateMachineInterval');
      Number := Race.Tag;
      Node.DoAsInteger(Number, 'Tag');
    end;
    Parser.SaveToStream(Stream);
    Parser.Destroy;
    Description.Destroy;
  end;
end;

procedure TXRaces.RacesLoadObjectCollection;
var
  I: Integer;
begin
  for I := 0 to CountOfRaces - 1 do GetRaceByIndex(I).FObjectCollection.Load;
end;

{ @routine $5733F0 TXRaces_RacesUnloadObjectCollection }
procedure TXRaces.RacesUnloadObjectCollection;
var
  I: Integer;
begin
  for I := 0 to CountOfRaces - 1 do GetRaceByIndex(I).FObjectCollection.Unload;
end;
{ @end $5733F0 }

{ @routine $573420 TXRaces_ResetFunctionAddress }
procedure TXRaces.ResetFunctionAddress;
var
  I: Integer;
begin
  for I := 0 to CountOfRaces - 1 do GetRaceByIndex(I).FObjectCollection.ResetAddr;
end;
{ @end $573420 }

// @unit-initialization $573480
// @unit-finalization $573450
initialization
end.
