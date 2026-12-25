unit XRace;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, XStateMachine, XStateMachineLibrary, XLODActorLibrary, XObjectCollection, OSWVectorTypes;

type
  TXRace = class;
  TXRaces = class;

  { InstanceSize 56 }
  TXRace = class(TCollectionItem)
  public
    FTag: Integer; // +C
    FName: string; // +10
    FDescription: string; // +14
    FPriority: Integer; // +18
    FEnabled: Boolean; // +1C
    FGlobalStateMachine: TXStateMachine; // +20
    FGroupsStateMachine: TXStateMachine; // +24
    FGlobalStateMachineEnabled: Boolean; // +28
    FGroupsStateMachineEnabled: Boolean; // +29
    FGlobalStateMachineInterval: Integer; // +2C
    FGroupsStateMachineInterval: Integer; // +30
    FObjectCollection: TXObjectCollection; // +34
    procedure Assign(Source: TPersistent); override; // @005870C0
    function GetDisplayName: string; override; // @00587148
    constructor Create(Collection: TCollection); override; // @00586FC4
    destructor Destroy; override; // @0058707C
    procedure SetGlobalStateMachine(Value: TXStateMachine); // @00586EB8
    procedure SetGroupsStateMachine(Value: TXStateMachine); // @00586ED4
    function GetObjectBaseName(Index: Integer): string; // @00586EF0
    function GetObjectItemByIndex(Index: Integer): TXObjectItem; // @00586F20
    function GetObjectItemByBaseName(Name: string): TXObjectItem; // @00586F48
    procedure SetObjectCollection(Value: TXObjectCollection); // @00586F98
    function GetCountObjectCollection: Integer; // @00586FA4
    function GetLODActorLibrary: TXLODActorLibrary; // @00586FB0
    function GetRaces: TXRaces; // @00586FB8
    function GetStateMachineLibrary: TXStateMachineLibrary; // @00586FBC
    property Tag: Integer read FTag write FTag;
    property Name: string read FName write FName;
    property Description: string read FDescription write FDescription;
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
    property ObjectBaseName[Index: Integer]: string read GetObjectBaseName; // ?
    property ObjectItemByIndex[Index: Integer]: TXObjectItem read GetObjectItemByIndex; // ?
    property ObjectItemByBaseName[Name: string]: TXObjectItem read GetObjectItemByBaseName; // ?
  end;

  { InstanceSize 32 }
  TXRaces = class(TCollection)
  public
    FLODActorLibrary: TXLODActorLibrary; // +18
    FStateMachineLibrary: TXStateMachineLibrary; // +1C
    destructor Destroy; override; // @005871F0
    constructor Create(ALODActorLibrary: TXLODActorLibrary; AStateMachineLibrary: TXStateMachineLibrary); // @005871A0
    function GetRaceByTag(Tag: Integer): TXRace; // @00587218
    function GetRaceByIndex(Index: Integer): TXRace; // @00587220
    function GetRaceByName(Name: string): TXRace; // @00587234
    procedure SetObjectItemByRaceNameAndBaseName(S, S2: string; AObjectItem: TXObjectItem); // @00587284 ?
    procedure SetLODActorLibrary(Value: TXLODActorLibrary); // @005872F8
    function AddRace: TXRace; // @00587304
    procedure DeleteRace(Index: Integer); // @0058731C
    procedure ClearRaces; // @00587340
    function CountOfRaces: Integer; // @00587348
    function FindRaceTag(Index: Integer): TXRace; // @00587350
    procedure SaveToFile(const S: string); // @00587398
    procedure LoadFromFile(const FileName: string); // @005873F8
    function FindRaceByName(const Name: string): TXRace; // @00587458
    procedure LoadFromStream(Stream: TStream); // @00587500
    procedure SaveToStream(Stream: TStream); // @005878B8
    procedure RacesLoadObjectCollection; // @00587C04
    procedure RacesUnloadObjectCollection; // @00587C34
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write SetLODActorLibrary;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write FStateMachineLibrary;
    property RaceByTag[Tag: Integer]: TXRace read GetRaceByTag; // ?
    property RaceByIndex[Index: Integer]: TXRace read GetRaceByIndex; // ?
    property RaceByName[Name: string]: TXRace read GetRaceByName; // ?
  end;


implementation

uses
  XMisc, OSWApplicationFileIO, OSWSerializer;


procedure TXRace.SetGlobalStateMachine(Value: TXStateMachine); {@00586EB8}
begin
end;

procedure TXRace.SetGroupsStateMachine(Value: TXStateMachine); {@00586ED4}
begin
end;

function TXRace.GetObjectBaseName(Index: Integer): string; {@00586EF0}
begin
end;

function TXRace.GetObjectItemByIndex(Index: Integer): TXObjectItem; {@00586F20}
begin
end;

function TXRace.GetObjectItemByBaseName(Name: string): TXObjectItem; {@00586F48}
begin
end;

procedure TXRace.SetObjectCollection(Value: TXObjectCollection); {@00586F98}
begin
end;

function TXRace.GetCountObjectCollection: Integer; {@00586FA4}
begin
end;

function TXRace.GetLODActorLibrary: TXLODActorLibrary; {@00586FB0}
begin
end;

function TXRace.GetRaces: TXRaces; {@00586FB8}
begin
end;

function TXRace.GetStateMachineLibrary: TXStateMachineLibrary; {@00586FBC}
begin
end;

constructor TXRace.Create(Collection: TCollection); {@00586FC4}
begin
end;

destructor TXRace.Destroy; {@0058707C}
begin
end;

procedure TXRace.Assign(Source: TPersistent); {@005870C0}
begin
end;

function TXRace.GetDisplayName: string; {@00587148}
begin
end;

constructor TXRaces.Create(ALODActorLibrary: TXLODActorLibrary; AStateMachineLibrary: TXStateMachineLibrary); {@005871A0}
begin
end;

destructor TXRaces.Destroy; {@005871F0}
begin
end;

function TXRaces.GetRaceByTag(Tag: Integer): TXRace; {@00587218}
begin
end;

function TXRaces.GetRaceByIndex(Index: Integer): TXRace; {@00587220}
begin
end;

function TXRaces.GetRaceByName(Name: string): TXRace; {@00587234}
begin
end;

procedure TXRaces.SetObjectItemByRaceNameAndBaseName(S, S2: string; AObjectItem: TXObjectItem); {@00587284}
begin
end;

procedure TXRaces.SetLODActorLibrary(Value: TXLODActorLibrary); {@005872F8}
begin
end;

function TXRaces.AddRace: TXRace; {@00587304}
begin
end;

procedure TXRaces.DeleteRace(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
    Delete(Index);
end;

procedure TXRaces.ClearRaces;
begin
  Clear;
end;

function TXRaces.CountOfRaces: Integer;
begin
  Result := Count;
end;

function TXRaces.FindRaceTag(Index: Integer): TXRace; {@00587350}
begin
end;

procedure TXRaces.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXRaces.LoadFromFile(const FileName: string); {@005873F8}
begin
end;

function TXRaces.FindRaceByName(const Name: string): TXRace; {@00587458}
begin
end;

procedure TXRaces.LoadFromStream(Stream: TStream); {@00587500}
begin
end;

procedure TXRaces.SaveToStream(Stream: TStream);
var
  Text: string;
  I: Integer;
  BoolValue: Boolean;
  IntValue: Integer;
  Parser: TOSWParserEx;
  Lines: TStringList;
  Race: TXRace;
  Section: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Lines := TStringList.Create;
    for I := 0 to Count - 1 do
    begin
      Race := TXRace(Items[I]);
      Section := Parser.AddSection(nil, '', '', '');
      Text := Race.FName;
      Section.DoAsString(Text, 'Name');
      Lines.Text := Race.FDescription;
      Section.DoAsStrings(Lines, 'Description', False);
      IntValue := Race.FPriority;
      Section.DoAsInteger(IntValue, 'Priority');
      BoolValue := Race.FEnabled;
      Section.DoAsBoolean(BoolValue, 'Enabled');
      Text := Race.FGlobalStateMachine.FFileScript;
      Section.DoAsString(Text, 'GlobalStateMachine.LoadFromFile');
      Text := Race.FGroupsStateMachine.FFileScript;
      Section.DoAsString(Text, 'GroupsStateMachine.LoadFromFile');
      Text := Race.FObjectCollection.FileName;
      Section.DoAsString(Text, 'ObjectCollection.LoadFromFile');
      BoolValue := Race.FGlobalStateMachineEnabled;
      Section.DoAsBoolean(BoolValue, 'GlobalStateMachineEnabled');
      BoolValue := Race.FGroupsStateMachineEnabled;
      Section.DoAsBoolean(BoolValue, 'GroupsStateMachineEnabled');
      IntValue := Race.FGlobalStateMachineInterval;
      Section.DoAsInteger(IntValue, 'GlobalStateMachineInterval');
      IntValue := Race.FGroupsStateMachineInterval;
      Section.DoAsInteger(IntValue, 'GroupsStateMachineInterval');
      IntValue := Race.FTag;
      Section.DoAsInteger(IntValue, 'Tag');
    end;
    Parser.SaveToStream(Stream);
    Parser.Destroy;
    Lines.Destroy;
  end;
end;

procedure TXRaces.RacesLoadObjectCollection; {@00587C04}
begin
end;

procedure TXRaces.RacesUnloadObjectCollection; {@00587C34}
begin
end;

end.
