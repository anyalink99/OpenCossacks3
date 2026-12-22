unit XObjectCollection;
{$I oc3.inc}

{ Race object collection: items keep a TXProperties document (+10) and its file name (+14); the collection keeps
  a case-insensitive sorted name index (+24) rebuilt lazily when dirty (+28). Written from the game disassembly. }

interface

uses
  Classes, SysUtils, XProperty, XLODActor, XLODActorLibrary;

type
  TXObjectCollection = class;

  TXObjectItem = class(TCollectionItem)
  private
    FLODActorLibItem: TXLODActorLibItem;           { 0C }
    FProperties: TXProperties;                     { 10 }
    FPropertiesFileName: AnsiString;               { 14 }
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function GetLODActorLibItem: TXLODActorLibItem;
    function GetLODActorRequest: TXLODActor;
    function GetLODActor: TXLODActor;
    function GetLODActorName: AnsiString;
    function GetLODActorFileName: AnsiString;
    procedure SetLODActorLoaded(Value: Boolean);
    function GetLODActorLoaded: Boolean;
    procedure SetProperties(Value: TXProperties);
    function GetProperties: TXProperties;
    function GetPriority: Integer;
    function GetBaseName: AnsiString;
    function GetRaceName: AnsiString;
    function GetCategorieName: AnsiString;
    procedure SetPriority(Value: Integer);
    procedure SetBaseName(const Value: AnsiString);
    procedure SetRaceName(const Value: AnsiString);
    procedure SetCategorieName(const Value: AnsiString);
    function GetLODActorLibrary: TXLODActorLibrary;
    function GetRace: TCollection;
  published
    property Properties: TXProperties read FProperties write SetProperties;
    property PropertiesFileName: AnsiString read FPropertiesFileName write FPropertiesFileName;
  published
    property LODActorLibItem: TXLODActorLibItem read GetLODActorLibItem;
    property LODActorRequest: TXLODActor read GetLODActorRequest;
    property LODActor: TXLODActor read GetLODActor;
    property LODActorName: AnsiString read GetLODActorName;
    property LODActorFileName: AnsiString read GetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property Priority: Integer read GetPriority write SetPriority;
    property BaseName: AnsiString read GetBaseName write SetBaseName;
    property RaceName: AnsiString read GetRaceName write SetRaceName;
    property CategorieName: AnsiString read GetCategorieName write SetCategorieName;
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary;
    property Race: TCollection read GetRace;
  end;

  TXObjectCollection = class(TCollection)
  private
    FRace: TCollection;                            { 18 the TXRace (a collection item), declared TCollection }
    FLODActorLibrary: TXLODActorLibrary;           { 1C }
    FFileName: AnsiString;                         { 20 }
    FNameIndex: TStringList;                       { 24 }
    FIndexDirty: Boolean;                          { 28 }
  public
    constructor Create(ALibrary: TXLODActorLibrary);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00573D24(Index: Integer): TXObjectItem;          { item }
    procedure SetRace(Value: TCollection);
    function GetRaceName: AnsiString;
    function GetLODActorLibrary: TXLODActorLibrary;
    procedure SetLODActorLibrary(Value: TXLODActorLibrary);
    function Sub_00573EFC: TXObjectItem;                          { add }
    function Sub_00573F18(const BaseName: AnsiString): Integer;   { index by base name }
    function Sub_00573F58(const BaseName: AnsiString): TXObjectItem; { item by base name }
    procedure Sub_00573F78(const FileName: AnsiString);           { load from file }
    procedure Sub_00573FE4(Stream: TStream);                      { load from stream }
    procedure Sub_00574114;                                       { unload all LOD actors }
    procedure Sub_00574144;                                       { collision mesh pass }
    procedure Sub_005741A8;                                       { rebuild the name index }
  published
    property Race: TCollection read FRace write SetRace;
    property FileName: AnsiString read FFileName;
  published
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary write SetLODActorLibrary;
    property RaceName: AnsiString read GetRaceName;
  end;

implementation

uses
  XRace, OSWSerializer, OSWApplicationFileIO;

{ TXObjectItem }

function TXObjectItem.GetDisplayName: string;
begin
  Result := Format('%d - %d - %s', [Index, GetPriority, GetBaseName]);
end;

function TXObjectItem.GetLODActorLibItem: TXLODActorLibItem;
begin
  if (FLODActorLibItem = nil) and (GetLODActorLibrary <> nil) then
    FLODActorLibItem := GetLODActorLibrary.Sub_00567E5C(GetLODActorName);
  Result := FLODActorLibItem;
end;

function TXObjectItem.GetLODActorRequest: TXLODActor;
begin
  Result := nil;
  if GetLODActorLibItem <> nil then
  begin
    Result := GetLODActorLibItem.LODActor;
    GetLODActorLibItem.Sub_00567E24;
  end;
end;

function TXObjectItem.GetLODActor: TXLODActor;
begin
  Result := nil;
  if GetLODActorLibItem <> nil then
  begin
    GetLODActorLibItem.LODActorLoaded := True;
    Result := GetLODActorLibItem.LODActor;
  end;
end;

function TXObjectItem.GetLODActorName: AnsiString;
begin
  if FProperties.ActorProperty <> nil then
    Result := FProperties.ActorProperty.LODActorName
  else
    Result := '';
end;

function TXObjectItem.GetLODActorFileName: AnsiString;
begin
  if GetLODActorLibItem <> nil then
  begin
    Result := GetLODActorLibItem.LODActorFileName;
    Exit;
  end;
  Result := '';
end;

procedure TXObjectItem.SetLODActorLoaded(Value: Boolean);
begin
  if GetLODActorLibItem <> nil then
    GetLODActorLibItem.LODActorLoaded := Value;
end;

function TXObjectItem.GetLODActorLoaded: Boolean;
begin
  if GetLODActorLibItem <> nil then
  begin
    Result := GetLODActorLibItem.LODActorLoaded;
    Exit;
  end;
  Result := False;
end;

procedure TXObjectItem.SetProperties(Value: TXProperties);
begin
  // PORT: 0x573ACC (9 bytes) forwards to the properties' copy routine; verify against the disassembly
  FProperties.Sub_008462AC(Value);
end;

function TXObjectItem.GetProperties: TXProperties;
begin
  Result := FProperties;
end;

function TXObjectItem.GetPriority: Integer;
begin
  if FProperties.MainProperty <> nil then
    Result := FProperties.MainProperty.Priority
  else
    Result := 0;
end;

function TXObjectItem.GetBaseName: AnsiString;
begin
  if FProperties.MainProperty <> nil then
    Result := FProperties.MainProperty.BaseName
  else
    Result := '';
end;

function TXObjectItem.GetRaceName: AnsiString;
begin
  if FProperties.MainProperty <> nil then
    Result := FProperties.MainProperty.RaceName
  else
    Result := '';
end;

function TXObjectItem.GetCategorieName: AnsiString;
begin
  if FProperties.StringProperty <> nil then
    Result := FProperties.StringProperty.CategorieName
  else
    Result := '';
end;

procedure TXObjectItem.SetPriority(Value: Integer);
begin
  if FProperties.MainProperty = nil then Exit;
  FProperties.MainProperty.Priority := Value;
end;

procedure TXObjectItem.SetBaseName(const Value: AnsiString);
begin
  if FProperties.MainProperty = nil then Exit;
  FProperties.MainProperty.BaseName := Value;
end;

procedure TXObjectItem.SetRaceName(const Value: AnsiString);
begin
  if FProperties.MainProperty = nil then Exit;
  FProperties.MainProperty.RaceName := Value;
end;

procedure TXObjectItem.SetCategorieName(const Value: AnsiString);
begin
  if FProperties.StringProperty <> nil then
    FProperties.StringProperty.CategorieName := Value;
end;

function TXObjectItem.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := TXObjectCollection(Collection).GetLODActorLibrary;
end;

function TXObjectItem.GetRace: TCollection;
begin
  Result := TXObjectCollection(Collection).FRace;
end;

constructor TXObjectItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FProperties := TXProperties.Create(nil);
  FProperties.SetStateMachineLibrary(TXRace(TObject(GetRace)).GetStateMachineLibrary);
  SetRaceName(TXObjectCollection(ACollection).GetRaceName);
  FPropertiesFileName := '';
  FLODActorLibItem := nil;
end;

destructor TXObjectItem.Destroy;
begin
  FProperties.Destroy;
  inherited Destroy;
end;

procedure TXObjectItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);   { TPersistent.Assign as in the original (raises for foreign sources) }
  if Source = nil then Exit;
  if not (Source is TXObjectItem) then Exit;
  FProperties.Sub_008462AC(TXObjectItem(Source).FProperties);
  FPropertiesFileName := TXObjectItem(Source).FPropertiesFileName;
  FLODActorLibItem := TXObjectItem(Source).FLODActorLibItem;
end;

{ TXObjectCollection }

function TXObjectCollection.Sub_00573D24(Index: Integer): TXObjectItem;
begin
  Result := TXObjectItem(Items[Index]);
end;

procedure TXObjectCollection.SetRace(Value: TCollection);
var
  I, N: Integer;
begin
  if Value <> FRace then
    FRace := Value;
  N := Count;
  for I := 0 to N - 1 do
    Sub_00573D24(I).SetRaceName(GetRaceName);
end;

function TXObjectCollection.GetRaceName: AnsiString;
begin
  if FRace <> nil then
    Result := TXRace(TObject(FRace)).Name
  else
    Result := '';
end;

function TXObjectCollection.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := FLODActorLibrary;
end;

procedure TXObjectCollection.SetLODActorLibrary(Value: TXLODActorLibrary);
var
  I: Integer;
begin
  FLODActorLibrary := Value;
  for I := 0 to Count - 1 do
    Sub_00573D24(I).FLODActorLibItem := nil;
end;

constructor TXObjectCollection.Create(ALibrary: TXLODActorLibrary);
begin
  inherited Create(TXObjectItem);
  FLODActorLibrary := ALibrary;
  FNameIndex := TStringList.Create;
  FNameIndex.CaseSensitive := False;
  FNameIndex.Sorted := True;
  FNameIndex.Duplicates := dupAccept;
  FIndexDirty := True;
end;

destructor TXObjectCollection.Destroy;
begin
  inherited Destroy;
  FNameIndex.Free;
end;

procedure TXObjectCollection.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TXObjectCollection) then
  begin
    SetLODActorLibrary(TXObjectCollection(Source).GetLODActorLibrary);
    SetRace(TXObjectCollection(Source).FRace);
    FIndexDirty := True;
    inherited Assign(Source);
  end;
end;

function TXObjectCollection.Sub_00573EFC: TXObjectItem;
begin
  Result := Add as TXObjectItem;
  FIndexDirty := True;
end;

function TXObjectCollection.Sub_00573F18(const BaseName: AnsiString): Integer;
var
  I: Integer;
begin
  if BaseName = '' then
  begin
    Result := -1;
    Exit;
  end;
  if FIndexDirty then Sub_005741A8;
  I := FNameIndex.IndexOf(BaseName);
  if I < 0 then
    Result := -1
  else
    Result := PtrInt(FNameIndex.Objects[I]);
end;

function TXObjectCollection.Sub_00573F58(const BaseName: AnsiString): TXObjectItem;
var
  I: Integer;
begin
  I := Sub_00573F18(BaseName);
  if I < 0 then
  begin
    Result := nil;
    Exit;
  end;
  Result := Sub_00573D24(I);
end;

procedure TXObjectCollection.Sub_00573F78(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, 32, False);
  try
    FFileName := FileName;
    Sub_00573FE4(S);
  finally
    S.Free;
  end;
end;

procedure TXObjectCollection.Sub_00573FE4(Stream: TStream);
var
  I: Integer;
  S: AnsiString;
  Doc: TOSWParserEx;
  N, E: TOSWParserStruct;
  T: TXObjectItem;
begin
  if Stream <> nil then
  begin
    FIndexDirty := True;
    Clear;
    Doc := TOSWParserEx.Create;
    Doc.Sub_0089917C(Stream);
    N := Doc.Sub_008990A4(0);
    if N <> nil then N := N.Sub_008959F8('ObjectItems');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
      begin
        E := N.Sub_00895D5C(I);
        if E.Sub_00895F6C(S, 'PropertiesFileName') then
        begin
          T := Sub_00573EFC;
          T.GetProperties.Sub_008462BC(S);
          T.FPropertiesFileName := S;
        end;
      end;
    Doc.Free;
  end;
end;

procedure TXObjectCollection.Sub_00574114;
var
  I, N: Integer;
begin
  N := Count;
  for I := 0 to N - 1 do
    Sub_00573D24(I).SetLODActorLoaded(False);
end;

procedure TXObjectCollection.Sub_00574144;
var
  I, N: Integer;
  Item: TXObjectItem;
begin
  N := Count;
  for I := 0 to N - 1 do
  begin
    Item := Sub_00573D24(I);
    if Item.GetProperties <> nil then
      if Item.GetProperties.Sub_00846754(Item.GetProperties.CollisionMeshProperty) then
        Item.GetProperties.CollisionMeshProperty.Sub_0083DED8;
  end;
end;

procedure TXObjectCollection.Sub_005741A8;
var
  I: Integer;
begin
  FNameIndex.BeginUpdate;
  FNameIndex.Clear;
  for I := Count - 1 downto 0 do
    FNameIndex.AddObject(Sub_00573D24(I).GetBaseName, TObject(PtrInt(I)));
  FNameIndex.EndUpdate;
  FIndexDirty := False;
end;

end.
