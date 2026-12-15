unit XObjectCollection;
interface
uses Classes, XProperty, XLODActor, XLODActorLibrary;
type
  TXObjectItem = class(TCollectionItem) // @size $18
  public
    FCachedResource: TXLODActorLibItem; // @offset $0C
    FProperties: TXProperties; // @offset $10
    FPropertiesFileName: AnsiString; // @offset $14
    function GetDisplayName: AnsiString; override; // @addr $5738C8 @slot $0C
    function GetLODActorLibItem: TXLODActorLibItem; // @addr $573968
    function GetLODActorRequest: TXLODActor; // @addr $5739D4
    function GetLODActor: TXLODActor; // @addr $573A00
    function GetLODActorName: AnsiString; // @addr $573A30
    function GetLODActorFileName: AnsiString; // @addr $573A58
    procedure SetLODActorLoaded(Force: Boolean); // @addr $573A88
    function GetLODActorLoaded: Boolean; // @addr $573AAC
    procedure SetProperties(Value: TXProperties); // @addr $573ACC
    function GetProperties: TXProperties; // @addr $573AD8
    function GetPriority: Integer; // @addr $573ADC
    function GetBaseName: AnsiString; // @addr $573AF0
    function GetRaceName: AnsiString; // @addr $573B18
    function GetCategorieName: AnsiString; // @addr $573B40
    procedure SetPriority(Value: Integer); // @addr $573B68
    procedure SetBaseName(const Value: AnsiString); // @addr $573B78
    procedure SetRaceName(const Value: AnsiString); // @addr $573B98
    procedure SetCategorieName(const Value: AnsiString); // @addr $573BB8
    function GetLODActorLibrary: TXLODActorLibrary; // @addr $573BD8
    function GetRace: TCollection; // @addr $573BE4
    constructor Create(Collection: TCollection); override; // @addr $573BEC @slot $1C
    destructor Destroy; override; // @addr $573CAC
    procedure Assign(Source: TPersistent); override; // @addr $573CDC @slot $08
  published
    property LODActorLibItem: TXLODActorLibItem read GetLODActorLibItem;
    property LODActorRequest: TXLODActor read GetLODActorRequest;
    property LODActor: TXLODActor read GetLODActor;
    property LODActorName: AnsiString read GetLODActorName;
    property LODActorFileName: AnsiString read GetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property Properties: TXProperties read GetProperties write SetProperties;
    property PropertiesFileName: AnsiString read FPropertiesFileName write FPropertiesFileName;
    property Priority: Integer read GetPriority write SetPriority;
    property BaseName: AnsiString read GetBaseName write SetBaseName;
    property RaceName: AnsiString read GetRaceName write SetRaceName;
    property CategorieName: AnsiString read GetCategorieName write SetCategorieName;
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary;
    property Race: TCollection read GetRace;
  end;

  TXObjectCollection = class(TCollection) // @size $2C
  public
    FOwner: TCollection; // @offset $18
    FLibrary: TXLODActorLibrary; // @offset $1C
    FFileName: AnsiString; // @offset $20
    FNameIndex: TStringList; // @offset $24
    FIndexDirty: Boolean; // @offset $28
    function GetObjectItems(Index: Integer): TXObjectItem; // @addr $573D24
    procedure SetRace(Value: TCollection); // @addr $573D38
    function GetRaceName: AnsiString; // @addr $573DB0
    function GetLODActorLibrary: TXLODActorLibrary; // @addr $573DD8
    procedure SetLODActorLibrary(Value: TXLODActorLibrary); // @addr $573DDC
    constructor Create(LibraryObject: TXLODActorLibrary); // @addr $573E0C
    destructor Destroy; override; // @addr $573E80
    procedure Assign(Source: TPersistent); override; // @addr $573EB0
    function Add: TXObjectItem; // @addr $573EFC
    function FindIndexBaseName(const Name: AnsiString): Integer; // @addr $573F18
    function FindObjectItemBaseName(const Name: AnsiString): TXObjectItem; // @addr $573F58
    procedure Unload; // @addr $574114
    procedure DoRefreshBinTree; // @addr $5741A8
    procedure LoadFromFile(const FileName: AnsiString); // @addr $573F78
    procedure LoadFromStream(Stream: TStream); // @addr $573FE4
    procedure ResetAddr; // @addr $574144
    procedure SetObjectItems(Index: Integer; Item: TXObjectItem); // @unbound
    procedure RemoveObjectItem(Item: TXObjectItem); // @unbound
    procedure RemoveObjectItemByBaseName(Name: AnsiString); // @unbound
    procedure RemoveObjectItemByIndex(Index: Integer); // @unbound
    function FindObjectItemID(ID: Integer): TXObjectItem; // @unbound
    procedure GetCategorieStringList(List: TStringList; RaceName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure Load; // @unbound
    procedure RefreshBinTree; // @unbound
    procedure GetObjectItemsList(List: TList; CategorieName: AnsiString); overload; // @unbound
    procedure GetObjectItemsList(List: TList; CategorieName, RaceName: AnsiString); overload; // @unbound
  published
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary write SetLODActorLibrary;
    property Race: TCollection read FOwner write SetRace;
    property RaceName: AnsiString read GetRaceName;
    property FileName: AnsiString read FFileName write FFileName;
  end;
implementation

uses XRace, OSWSerializer, SysUtils, OSWApplicationFileIO, XMisc;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{ @routine $5738C8 TXObjectItem_GetDisplayName }
function TXObjectItem.GetDisplayName: AnsiString;
begin
  Result := Format('%d - %d - %s', [Index, GetPriority, GetBaseName]);
end;
{ @end $5738C8 }

{ @routine $573968 TXObjectItem_GetLODActorLibItem }
function TXObjectItem.GetLODActorLibItem: TXLODActorLibItem;
begin
  if (FCachedResource = nil) and (GetLODActorLibrary <> nil) then
    FCachedResource := GetLODActorLibrary.GetLibItemsByName(GetLODActorName);
  Result := FCachedResource;
end;
{ @end $573968 }

{ @routine $5739D4 TXObjectItem_GetLODActorRequest }
function TXObjectItem.GetLODActorRequest: TXLODActor;
begin
  Result := nil;
  if GetLODActorLibItem <> nil then
  begin
    Result := TXLODActor(GetLODActorLibItem.FActor);
    GetLODActorLibItem.Request;
  end;
end;
{ @end $5739D4 }

{ @routine $573A00 TXObjectItem_GetLODActor }
function TXObjectItem.GetLODActor: TXLODActor;
begin
  Result := nil;
  if GetLODActorLibItem <> nil then
  begin
    GetLODActorLibItem.SetLODActorLoaded(True);
    Result := TXLODActor(GetLODActorLibItem.FActor);
  end;
end;
{ @end $573A00 }

{ @routine $573A30 TXObjectItem_GetLODActorName }
function TXObjectItem.GetLODActorName: AnsiString;
begin
  if FProperties.FActor <> nil then Result := FProperties.FActor.FLODActorName
  else Result := '';
end;
{ @end $573A30 }

{ @routine $573A58 TXObjectItem_GetLODActorFileName }
function TXObjectItem.GetLODActorFileName: AnsiString;
begin
  if GetLODActorLibItem <> nil then Result := GetLODActorLibItem.FFileName
  else Result := '';
end;
{ @end $573A58 }

{ @routine $573A88 TXObjectItem_SetLODActorLoaded }
procedure TXObjectItem.SetLODActorLoaded(Force: Boolean);
begin
  if GetLODActorLibItem <> nil then GetLODActorLibItem.SetLODActorLoaded(Force);
end;
{ @end $573A88 }

{ @routine $573AAC TXObjectItem_GetLODActorLoaded }
function TXObjectItem.GetLODActorLoaded: Boolean;
begin
  if GetLODActorLibItem <> nil then Result := GetLODActorLibItem.GetLODActorLoaded
  else Result := False;
end;
{ @end $573AAC }

{ @routine $573ACC TXObjectItem_SetProperties }
procedure TXObjectItem.SetProperties(Value: TXProperties);
begin
  FProperties.Assign(Value);
end;
{ @end $573ACC }

{ @routine $573AD8 TXObjectItem_GetProperties }
function TXObjectItem.GetProperties: TXProperties;
begin
  Result := FProperties;
end;
{ @end $573AD8 }

{ @routine $573ADC TXObjectItem_GetPriority }
function TXObjectItem.GetPriority: Integer;
begin
  if FProperties.FMain <> nil then Result := FProperties.FMain.FPriority
  else Result := 0;
end;
{ @end $573ADC }

{ @routine $573AF0 TXObjectItem_GetBaseName }
function TXObjectItem.GetBaseName: AnsiString;
begin
  if FProperties.FMain <> nil then Result := FProperties.FMain.FBaseName
  else Result := '';
end;
{ @end $573AF0 }

{ @routine $573B18 TXObjectItem_GetRaceName }
function TXObjectItem.GetRaceName: AnsiString;
begin
  if FProperties.FMain <> nil then Result := FProperties.FMain.FRaceName
  else Result := '';
end;
{ @end $573B18 }

{ @routine $573B40 TXObjectItem_GetCategorieName }
function TXObjectItem.GetCategorieName: AnsiString;
begin
  if FProperties.FString <> nil then Result := FProperties.FString.FCategorieName
  else Result := '';
end;
{ @end $573B40 }

{ @routine $573B68 TXObjectItem_SetPriority }
procedure TXObjectItem.SetPriority(Value: Integer);
begin
  if FProperties.FMain <> nil then FProperties.FMain.FPriority := Value;
end;
{ @end $573B68 }

{ @routine $573B78 TXObjectItem_SetBaseName }
procedure TXObjectItem.SetBaseName(const Value: AnsiString);
begin
  if FProperties.FMain <> nil then FProperties.FMain.FBaseName := Value;
end;
{ @end $573B78 }

{ @routine $573B98 TXObjectItem_SetRaceName }
procedure TXObjectItem.SetRaceName(const Value: AnsiString);
begin
  if FProperties.FMain <> nil then FProperties.FMain.FRaceName := Value;
end;
{ @end $573B98 }

{ @routine $573BB8 TXObjectItem_SetCategorieName }
procedure TXObjectItem.SetCategorieName(const Value: AnsiString);
begin
  if FProperties.FString <> nil then FProperties.FString.FCategorieName := Value;
end;
{ @end $573BB8 }

{ @routine $573BD8 TXObjectItem_GetLODActorLibrary }
function TXObjectItem.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := TXObjectCollection(Collection).GetLODActorLibrary;
end;
{ @end $573BD8 }

{ @routine $573BE4 TXObjectItem_GetRace }
function TXObjectItem.GetRace: TCollection;
begin
  Result := TCollection(TXObjectCollection(Collection).FOwner);
end;
{ @end $573BE4 }

{ @routine $573BEC TXObjectItem_Create }
constructor TXObjectItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FProperties := TXProperties.Create(nil);
  FProperties.SetStateMachineLibrary(TXRace(GetRace).GetStateMachineLibrary);
  SetRaceName(TXObjectCollection(Collection).GetRaceName);
  FPropertiesFileName := '';
  FCachedResource := nil;
end;
{ @end $573BEC }

{ @routine $573CAC TXObjectItem_Destroy }
destructor TXObjectItem.Destroy;
begin
  FProperties.Destroy;
  inherited Destroy;
end;
{ @end $573CAC }

{ @routine $573CDC TXObjectItem_Assign }
procedure TXObjectItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXObjectItem) then
  begin
    FProperties.Assign(TXObjectItem(Source).FProperties);
    FPropertiesFileName := TXObjectItem(Source).FPropertiesFileName;
    FCachedResource := TXObjectItem(Source).FCachedResource;
  end;
end;
{ @end $573CDC }

procedure TXObjectCollection.SetObjectItems(Index: Integer; Item: TXObjectItem);
begin
  inherited SetItem(Index, Item);
end;

{ @routine $573D24 TXObjectCollection_GetObjectItems }
function TXObjectCollection.GetObjectItems(Index: Integer): TXObjectItem;
begin
  Result := TXObjectItem(inherited GetItem(Index));
end;
{ @end $573D24 }

{ @routine $573D38 TXObjectCollection_SetRace }
procedure TXObjectCollection.SetRace(Value: TCollection);
var I: Integer;
begin
  if Value <> FOwner then FOwner := Value;
  for I := 0 to Count - 1 do GetObjectItems(I).SetRaceName(GetRaceName);
end;
{ @end $573D38 }

{ @routine $573DB0 TXObjectCollection_GetRaceName }
function TXObjectCollection.GetRaceName: AnsiString;
begin
  if TXRace(FOwner) <> nil then Result := TXRace(FOwner).FName
  else Result := '';
end;
{ @end $573DB0 }

{ @routine $573DD8 TXObjectCollection_GetLODActorLibrary }
function TXObjectCollection.GetLODActorLibrary: TXLODActorLibrary;
begin
  Result := FLibrary;
end;
{ @end $573DD8 }

{ @routine $573DDC TXObjectCollection_SetLODActorLibrary }
procedure TXObjectCollection.SetLODActorLibrary(Value: TXLODActorLibrary);
var I: Integer;
begin
  FLibrary := Value;
  for I := 0 to Count - 1 do GetObjectItems(I).FCachedResource := nil;
end;
{ @end $573DDC }

{ @routine $573E0C TXObjectCollection_Create }
constructor TXObjectCollection.Create(LibraryObject: TXLODActorLibrary);
begin
  inherited Create(TXObjectItem);
  FLibrary := LibraryObject;
  FNameIndex := TStringList.Create;
  FNameIndex.CaseSensitive := False;
  FNameIndex.Sorted := True;
  FNameIndex.Duplicates := dupAccept;
  FIndexDirty := True;
end;
{ @end $573E0C }

{ @routine $573E80 TXObjectCollection_Destroy }
destructor TXObjectCollection.Destroy;
begin
  inherited Destroy;
  FNameIndex.Free;
end;
{ @end $573E80 }

{ @routine $573EB0 TXObjectCollection_Assign }
procedure TXObjectCollection.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TXObjectCollection) then
  begin
    SetLODActorLibrary(TXObjectCollection(Source).GetLODActorLibrary);
    SetRace(TXObjectCollection(Source).FOwner);
    FIndexDirty := True;
    inherited Assign(Source);
  end;
end;
{ @end $573EB0 }

{ @routine $573EFC TXObjectCollection_Add }
function TXObjectCollection.Add: TXObjectItem;
begin
  Result := inherited Add as TXObjectItem;
  FIndexDirty := True;
end;
{ @end $573EFC }

procedure TXObjectCollection.RemoveObjectItem(Item: TXObjectItem);
begin
  if Assigned(Item) then RemoveObjectItemByIndex(Item.Index);
end;

procedure TXObjectCollection.RemoveObjectItemByBaseName(Name: AnsiString);
begin
  RemoveObjectItemByIndex(FindIndexBaseName(Name));
end;

procedure TXObjectCollection.RemoveObjectItemByIndex(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
  begin
    FIndexDirty := True;
    Delete(Index);
  end;
end;

function TXObjectCollection.FindObjectItemID(ID: Integer): TXObjectItem;
begin
  Result := inherited FindItemID(ID) as TXObjectItem;
end;

{ @routine $573F18 TXObjectCollection_FindIndexBaseName }
function TXObjectCollection.FindIndexBaseName(const Name: AnsiString): Integer;
var I: Integer;
begin
  if Name = '' then
  begin
    Result := -1;
    Exit;
  end;
  if FIndexDirty then DoRefreshBinTree;
  I := FNameIndex.IndexOf(Name);
  if I < 0 then Result := -1
  else Result := PtrInt(FNameIndex.Objects[I]);
end;
{ @end $573F18 }

{ @routine $573F58 TXObjectCollection_FindObjectItemBaseName }
function TXObjectCollection.FindObjectItemBaseName(const Name: AnsiString): TXObjectItem;
var I: Integer;
begin
  I := FindIndexBaseName(Name);
  if I < 0 then
  begin
    Result := nil;
    Exit;
  end;
  Result := GetObjectItems(I);
end;
{ @end $573F58 }

procedure TXObjectCollection.GetCategorieStringList(List: TStringList; RaceName: AnsiString);
var
  I: Integer;
begin
  if Assigned(List) then
  begin
    List.Clear;
    for I := 0 to Count - 1 do
      if SameText(GetObjectItems(I).RaceName, RaceName) or (RaceName = '') then
        if List.IndexOf(GetObjectItems(I).CategorieName) = -1 then
          List.Add(GetObjectItems(I).CategorieName);
  end;
end;

procedure TXObjectCollection.GetObjectItemsList(List: TList; CategorieName: AnsiString);
var
  I: Integer;
begin
  if Assigned(List) then
  begin
    List.Clear;
    for I := 0 to Count - 1 do
      if SameText(GetObjectItems(I).CategorieName, CategorieName) then
        if List.IndexOf(GetObjectItems(I)) = -1 then List.Add(GetObjectItems(I));
  end;
end;

procedure TXObjectCollection.GetObjectItemsList(List: TList; CategorieName, RaceName: AnsiString);
var
  I: Integer;
begin
  if Assigned(List) then
  begin
    List.Clear;
    for I := 0 to Count - 1 do
      if SameText(GetObjectItems(I).CategorieName, CategorieName) and
         SameText(GetObjectItems(I).RaceName, RaceName) then
        if List.IndexOf(GetObjectItems(I)) = -1 then List.Add(GetObjectItems(I));
  end;
end;

procedure TXObjectCollection.SaveToFile(const FileName: AnsiString);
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

{ @routine $573F78 TXObjectCollection_LoadFromFile }
procedure TXObjectCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      FFileName := FileName;
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $573F78 }

{ @routine $573FE4 TXObjectCollection_LoadFromStream }
procedure TXObjectCollection.LoadFromStream(Stream: TStream);
var
  I: Integer;
  FileName: AnsiString;
  Parser: TOSWParserEx;
  ItemsNode, ItemNode: TOSWParserStruct;
  Item: TXObjectItem;
begin
  if Stream <> nil then
  begin
    FIndexDirty := True;
    Clear;
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    ItemsNode := Parser.GetSection(0);
    if ItemsNode <> nil then ItemsNode := ItemsNode.GetChild('ObjectItems');
    if ItemsNode <> nil then
      for I := 0 to ItemsNode.GetCount - 1 do
      begin
        ItemNode := ItemsNode.GetChildByIndex(I);
        if ItemNode.DoAsString(FileName, 'PropertiesFileName') then
        begin
          Item := Add;
          Item.GetProperties.LoadFromFile(FileName);
          Item.FPropertiesFileName := FileName;
        end;
      end;
    Parser.Free;
  end;
end;
{ @end $573FE4 }

procedure TXObjectCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  FileName: AnsiString;
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Root := Parser.AddSection(nil, '', '', '');
    for I := 0 to Count - 1 do
    begin
      Node := Root.AddChild(IntToStr(I));
      FileName := GetObjectItems(I).FPropertiesFileName;
      Node.DoAsString(FileName, 'PropertiesFileName');
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXObjectCollection.Load;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do GetObjectItems(I).SetLODActorLoaded(True);
end;

{ @routine $574114 TXObjectCollection_Unload }
procedure TXObjectCollection.Unload;
var I: Integer;
begin
  for I := 0 to Count - 1 do GetObjectItems(I).SetLODActorLoaded(False);
end;
{ @end $574114 }

{ @routine $574144 TXObjectCollection_ResetAddr }
procedure TXObjectCollection.ResetAddr;
var
  I: Integer;
  Item: TXObjectItem;
begin
  for I := 0 to Count - 1 do
  begin
    Item := GetObjectItems(I);
    if Item.GetProperties <> nil then
      if Item.GetProperties.GetPropertyEnabled(Item.GetProperties.FCollisionMesh) then
        Item.GetProperties.FCollisionMesh.ResetAddress;
  end;
end;
{ @end $574144 }

{ @routine $5741A8 TXObjectCollection_DoRefreshBinTree }
procedure TXObjectCollection.DoRefreshBinTree;
var I: Integer;
begin
  FNameIndex.BeginUpdate;
  FNameIndex.Clear;
  for I := Count - 1 downto 0 do FNameIndex.AddObject(GetObjectItems(I).GetBaseName, TObject(PtrInt(I)));
  FNameIndex.EndUpdate;
  FIndexDirty := False;
end;
{ @end $5741A8 }

procedure TXObjectCollection.RefreshBinTree;
begin
  FIndexDirty := True;
end;

// @unit-initialization $574264
// @unit-finalization $574234
initialization
end.
