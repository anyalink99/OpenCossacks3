unit XRace;
{$I oc3.inc}

{ Races (native unit XRace): the race items of a project (name, description, priority, the global and the groups
  state machines with their intervals, and the race's object collection) and the race collection that holds the
  LOD actor and state machine libraries. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe.

  TXRace (VMT 0x572674, InstanceSize $38, parent TCollectionItem) and TXRaces (VMT 0x5729CC, InstanceSize $20,
  parent TCollection): field and property names from the native RTTI (published properties with field
  accessors). The race file (Sub_00572F30) is a parser document: one root node per race with the keys Name,
  Priority, Enabled, Description, GlobalStateMachine.LoadFromFile, GroupsStateMachine.LoadFromFile,
  ObjectCollection.LoadFromFile, GlobalStateMachineEnabled, GroupsStateMachineEnabled, GlobalStateMachineInterval,
  GroupsStateMachineInterval and Tag.

  Routine names without a native name are Sub_<VA8>; comments give the meaning. }

interface

uses
  Classes, XStateMachine, XObjectCollection, XLODActorLibrary, XStateMachineLibrary;

type
  TXRaces = class;

  TXRace = class(TCollectionItem)
  public
    FTag: Integer;                                 { 0C }
    FName: AnsiString;                             { 10 }
    FDescription: AnsiString;                      { 14 }
    FPriority: Integer;                            { 18 }
    FEnabled: Boolean;                             { 1C }
    FGlobalStateMachine: TXStateMachine;           { 20 }
    FGroupsStateMachine: TXStateMachine;           { 24 }
    FGlobalStateMachineEnabled: Boolean;           { 28 }
    FGroupsStateMachineEnabled: Boolean;           { 29 }
    FGlobalStateMachineInterval: Integer;          { 2C }
    FGroupsStateMachineInterval: Integer;          { 30 }
    FObjectCollection: TXObjectCollection;         { 34 }
    procedure SetGlobalStateMachine(Value: TXStateMachine);
    procedure SetGroupsStateMachine(Value: TXStateMachine);
    procedure SetObjectCollection(Value: TXObjectCollection);
    function GetCountObjectCollection: Integer;
    function GetLODActorLibrary: TXLODActorLibrary;
    function GetRaces: TXRaces;
    function GetStateMachineLibrary: TXStateMachineLibrary;
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00572AAC(Index: Integer): AnsiString;           { base name of object Index }
    function Sub_00572ADC(Index: Integer): TXObjectItem;          { object item or nil }
    function Sub_00572B04(Name: AnsiString): TXObjectItem;        { object item by base name }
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

  TXRaces = class(TCollection)
  public
    FLODActorLibrary: TXLODActorLibrary;           { 18 }
    FStateMachineLibrary: TXStateMachineLibrary;   { 1C }
    procedure SetLODActorLibrary(Value: TXLODActorLibrary);
  public
    constructor Create(ALODActorLibrary: TXLODActorLibrary; AStateMachineLibrary: TXStateMachineLibrary);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00572DD4(Tag: Integer): TXRace;                  { race by tag }
    function Sub_00572DDC(Index: Integer): TXRace;                { race by index }
    function Sub_00572DF0(Name: AnsiString): TXRace;              { race by name }
    function Sub_00572E40(RaceName, ObjectName: AnsiString): TXObjectItem; { object of a race }
    function Sub_00572EC0: TXRace;                                { add }
    procedure Sub_00572ED8;                                       { clear }
    function Sub_00572EE0: Integer;                               { count }
    function Sub_00572EE8(Tag: Integer): TXRace;                  { race by tag }
    procedure Sub_00572F30(const FileName: AnsiString);           { load the race file }
    function Sub_00572F90(const Name: AnsiString): TXRace;        { race by name (case-insensitive) }
    procedure Sub_00573038(Stream: TStream);                      { load the race document }
    procedure Sub_005733F0;                                       { 0x574114 on every object collection }
    procedure Sub_00573420;                                       { 0x574144 on every object collection }
  published
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write SetLODActorLibrary;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write FStateMachineLibrary;
  end;

implementation

uses
  SysUtils, OSWSerializer, OSWApplicationFileIO;

{ TXRace }

procedure TXRace.SetGlobalStateMachine(Value: TXStateMachine);
begin
  FGlobalStateMachine.Sub_00863EB8(Value);
  FGlobalStateMachine.FField0842 := nil;
  FGlobalStateMachine.Sub_00863A5C;
end;

procedure TXRace.SetGroupsStateMachine(Value: TXStateMachine);
begin
  FGroupsStateMachine.Sub_00863EB8(Value);
  FGroupsStateMachine.FField0842 := nil;
  FGroupsStateMachine.Sub_00863A5C;
end;

function TXRace.Sub_00572AAC(Index: Integer): AnsiString;
begin
  { native quirk: the result is left untouched for an index out of range }
  if Index < 0 then
    Exit;
  if Index >= GetCountObjectCollection then
    Exit;
  Result := FObjectCollection.Sub_00573D24(Index).GetBaseName;
end;

function TXRace.Sub_00572ADC(Index: Integer): TXObjectItem;
begin
  if Index >= 0 then
    if Index < GetCountObjectCollection then
    begin
      Result := FObjectCollection.Sub_00573D24(Index);
      Exit;
    end;
  Result := nil;
end;

function TXRace.Sub_00572B04(Name: AnsiString): TXObjectItem;
begin
  Result := FObjectCollection.Sub_00573F58(Name);
end;

procedure TXRace.SetObjectCollection(Value: TXObjectCollection);
begin
  FObjectCollection.Assign(Value);
end;

function TXRace.GetCountObjectCollection: Integer;
begin
  Result := FObjectCollection.Count;
end;

function TXRace.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := TXRaces(Collection).FLODActorLibrary;
end;

function TXRace.GetRaces: TXRaces;
begin
  Result := TXRaces(Collection);
end;

function TXRace.GetStateMachineLibrary: TXStateMachineLibrary;
begin
  Result := TXRaces(Collection).FStateMachineLibrary;
end;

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
  {$PUSH}{$OBJECTCHECKS OFF} { the original declares the race of the collection as TCollection }
  FObjectCollection.SetRace(TCollection(TObject(Self)));
  {$POP}
  FTag := 0;
end;

destructor TXRace.Destroy;
begin
  FGlobalStateMachine.Destroy;
  FGroupsStateMachine.Destroy;
  FObjectCollection.Destroy;
  inherited Destroy;
end;

procedure TXRace.Assign(Source: TPersistent);
var
  Src: TXRace;
begin
  { native quirk: TPersistent.Assign is called first (it raises for a TXRace source) }
  inherited Assign(Source);
  if Source is TXRace then
  begin
    Src := TXRace(Source);
    FName := Src.FName;
    FDescription := Src.FDescription;
    FPriority := Src.FPriority;
    FEnabled := Src.FEnabled;
    FGlobalStateMachine.Sub_00863EB8(Src.FGlobalStateMachine);
    FGroupsStateMachine.Sub_00863EB8(Src.FGroupsStateMachine);
    FGlobalStateMachineEnabled := False;
    FGroupsStateMachineEnabled := False;
    FGlobalStateMachineInterval := 500;
    FGroupsStateMachineInterval := 500;
    FObjectCollection.Assign(Src.FObjectCollection);
    FTag := Src.FTag;
  end;
end;

function TXRace.GetDisplayName: string;
begin
  Result := Format('%d - %s', [Index, FName]);
end;

{ TXRaces }

procedure TXRaces.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

constructor TXRaces.Create(ALODActorLibrary: TXLODActorLibrary; AStateMachineLibrary: TXStateMachineLibrary);
begin
  inherited Create(TXRace);
  FLODActorLibrary := ALODActorLibrary;
  FStateMachineLibrary := AStateMachineLibrary;
end;

destructor TXRaces.Destroy;
begin
  inherited Destroy;
end;

function TXRaces.Sub_00572DD4(Tag: Integer): TXRace;
begin
  Result := Sub_00572EE8(Tag);
end;

function TXRaces.Sub_00572DDC(Index: Integer): TXRace;
begin
  Result := TXRace(Items[Index]);
end;

function TXRaces.Sub_00572DF0(Name: AnsiString): TXRace;
begin
  Result := Sub_00572F90(Name);
end;

function TXRaces.Sub_00572E40(RaceName, ObjectName: AnsiString): TXObjectItem;
var
  R: TXRace;
begin
  R := Sub_00572F90(RaceName);
  if R <> nil then
    Result := R.Sub_00572B04(ObjectName)
  else
    Result := nil;
end;

procedure TXRaces.SetLODActorLibrary(Value: TXLODActorLibrary);
begin
  if Value <> FLODActorLibrary then
    FLODActorLibrary := Value;
end;

function TXRaces.Sub_00572EC0: TXRace;
begin
  Result := Add as TXRace;
end;

procedure TXRaces.Sub_00572ED8;
begin
  Clear;
end;

function TXRaces.Sub_00572EE0: Integer;
begin
  Result := Count;
end;

function TXRaces.Sub_00572EE8(Tag: Integer): TXRace;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Tag = Sub_00572DDC(I).FTag then
    begin
      Result := Sub_00572DDC(I);
      Break;
    end;
end;

procedure TXRaces.Sub_00572F30(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00573038(S);
  finally
    S.Free;
  end;
end;

function TXRaces.Sub_00572F90(const Name: AnsiString): TXRace;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if CompareText(LowerCase(Sub_00572DDC(I).FName), LowerCase(Name)) = 0 then
    begin
      Result := Sub_00572DDC(I);
      Break;
    end;
end;

procedure TXRaces.Sub_00573038(Stream: TStream);
var
  Doc: TOSWParserEx;
  L: TStringList;
  N: TOSWParserStruct;
  R: TXRace;
  I, V: Integer;
  B: Boolean;
  S: AnsiString;
begin
  if Stream <> nil then
  begin
    Clear;
    Doc := TOSWParserEx.Create;
    Doc.Sub_0089917C(Stream);
    L := TStringList.Create;
    for I := 0 to Doc.Sub_0089909C - 1 do
    begin
      N := Doc.Sub_008990A4(I);
      R := Sub_00572EC0;
      if N.Sub_00895F6C(S, 'Name') then
        R.FName := S;
      if N.Sub_00895E58(V, 'Priority') then
        R.FPriority := V;
      if N.Sub_00895DFC(B, 'Enabled') then
        R.FEnabled := B;
      N.Sub_008960F4(L, 'Description', False);
      R.FDescription := L.Text;
      if N.Sub_00895F6C(S, 'GlobalStateMachine.LoadFromFile') and (FStateMachineLibrary <> nil) then
        R.FGlobalStateMachine.Sub_00863EB8(FStateMachineLibrary.Sub_0056A838(S));
      if N.Sub_00895F6C(S, 'GroupsStateMachine.LoadFromFile') and (FStateMachineLibrary <> nil) then
        R.FGroupsStateMachine.Sub_00863EB8(FStateMachineLibrary.Sub_0056A838(S));
      if N.Sub_00895F6C(S, 'ObjectCollection.LoadFromFile') and Sub_004C3618(S) then
        R.FObjectCollection.Sub_00573F78(S);
      if N.Sub_00895DFC(B, 'GlobalStateMachineEnabled') then
        R.FGlobalStateMachineEnabled := B;
      if N.Sub_00895DFC(B, 'GroupsStateMachineEnabled') then
        R.FGroupsStateMachineEnabled := B;
      if N.Sub_00895E58(V, 'GlobalStateMachineInterval') then
        R.FGlobalStateMachineInterval := V;
      if N.Sub_00895E58(V, 'GroupsStateMachineInterval') then
        R.FGroupsStateMachineInterval := V;
      if N.Sub_00895E58(V, 'Tag') then
        R.FTag := V
      else
        R.FTag := 0;
    end;
    L.Destroy;
    Doc.Destroy;
  end;
end;

procedure TXRaces.Sub_005733F0;
var
  I: Integer;
begin
  for I := 0 to Sub_00572EE0 - 1 do
    Sub_00572DDC(I).FObjectCollection.Sub_00574114;
end;

procedure TXRaces.Sub_00573420;
var
  I: Integer;
begin
  for I := 0 to Sub_00572EE0 - 1 do
    Sub_00572DDC(I).FObjectCollection.Sub_00574144;
end;

end.
