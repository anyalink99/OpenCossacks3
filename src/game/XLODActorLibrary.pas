unit XLODActorLibrary;

interface

uses Classes, XLODActor, OSWScene, OSWState, OSWMisc, XMeshObjectsLibrary, XMaterialLibraryInterface, OSWTexture;

type
  TXDummyCollection = class(TOSWBaseSceneObject) // @size $A0
  public
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $567A5C @slot $98
    procedure RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo); override; // @addr $567A64 @slot $9C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $567A6C @slot $30
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $567A70 @slot $90
  end;

  TXLODActorLibLoadState = (lalsLoaded, lalsRequested); // @size $01
  TXLODActorLibLoadStates = set of TXLODActorLibLoadState; // @size $01

  TXLODActorLibItem = class(TCollectionItem) // @size $20
  public
    FActor: TXLODActor; // @offset $0C
    FFileName: AnsiString; // @offset $10
    FLoadFlags: TXLODActorLibLoadStates; // @offset $14
    FPreload: Boolean; // @offset $15
    FMaterialLibraryInterfaceName: AnsiString; // @offset $18
    FMaterialLibraryItem: TXMaterialLibraryInterfaceItem; // @offset $1C
    function GetDummyCollection: TXDummyCollection; // @addr $567AF8
    function GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; // @addr $567B00
    procedure SetMaterialLibraryInterfaceName(const Value: AnsiString); // @addr $567B08
    function GetMaterialLibraryInterface: TXMaterialLibraryInterface; // @addr $567B7C
    function GetLibActorName: AnsiString; // @addr $567B8C
    procedure SetLibActorName(const Value: AnsiString); // @addr $567BA8
    constructor Create(Collection: TCollection); override; // @addr $567BC0 @slot $1C
    destructor Destroy; override; // @addr $567CE8
    procedure Assign(Source: TPersistent); override; // @addr $567D1C @slot $08
    procedure SetLODActor(Value: TXLODActor); // @addr $567A74
    function GetLODActorRequested: Boolean; // @addr $567ABC
    procedure UnRequest; // @unbound
    procedure Request; // @addr $567E24
    procedure SetLODActorFileName(const Value: AnsiString); // @addr $567AC4
    function Load: Boolean; // @addr $567DB0
    procedure Unload; // @addr $567E0C
    function GetLODActorLoaded: Boolean; // @addr $567AB4
    procedure SetLODActorLoaded(Value: Boolean); // @addr $567A88
  published
    property LODActor: TXLODActor read FActor write SetLODActor;
    property LibActorName: AnsiString read GetLibActorName write SetLibActorName;
    property LODActorFileName: AnsiString read FFileName write SetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property LODActorRequested: Boolean read GetLODActorRequested;
    property MaterialLibraryInterfaceName: AnsiString read FMaterialLibraryInterfaceName write SetMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read GetMaterialLibraryInterfaceCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read GetMaterialLibraryInterface;
    property DummyCollection: TXDummyCollection read GetDummyCollection;
    property HoldRequested: Boolean read FPreload;
  end;

  TXLODActorLibrary = class(TCollection) // @size $30
  public
    FDummyCollection: TXDummyCollection; // @offset $18
    FMaterialLibraries: TXMaterialLibraryInterfaceCollection; // @offset $1C
    FMeshObjectsLibrary: TXMeshObjectsLibrary; // @offset $20
    FActorNames: TStringList; // @offset $24
    FActorNamesDirty: Boolean; // @offset $28
    FAnimationGroupRules: TStrings; // @offset $2C
    procedure SetLibItems(Index: Integer; Value: TXLODActorLibItem); // @unbound
    procedure SetLibItemsByName(Name: AnsiString; Value: TXLODActorLibItem); // @unbound
    function FindItemID(ID: Integer): TXLODActorLibItem; // @unbound
    procedure RefreshBinTree; // @unbound
    procedure Load; // @unbound
    procedure UnRequest; // @unbound
    procedure UnloadUnrequested; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetLibItemsByName(Name: AnsiString): TXLODActorLibItem; // @addr $567E5C
    procedure SetDummyCollection(Value: TXDummyCollection); // @addr $567EBC
    destructor Destroy; override; // @addr $567FD4
    procedure Assign(Source: TPersistent); override; // @addr $568014 @slot $08
    function Add: TXLODActorLibItem; // @addr $568054
    function IndexOfName(const Name: AnsiString): Integer; // @addr $568070
    procedure LoadFromStream(Stream: TStream); // @addr $568110
    procedure DoRefreshBinTree; // @addr $56831C
    procedure LoadAAGroupsFromStream(Stream: TStream); // @addr $568408
    function GetLibItemByAAGroups(Item: TXLODActorLibItem; GroupIndex: Integer): TXLODActorLibItem; // @addr $5685D0
    procedure LoadAAGroupsFromFile(const FileName: AnsiString); // @addr $5683A8
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5680B0
    procedure ReindexingAAGroups; // @addr $5684E4
    procedure SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection); // @addr $567EFC
    constructor Create; // @addr $567F40
    function GetLibItems(Index: Integer): TXLODActorLibItem; // @addr $567E34
    procedure Unload; // @addr $5682C0
    procedure DestroyImposterHandles; // @addr $5682EC
    property LibItems[Index: Integer]: TXLODActorLibItem read GetLibItems write SetLibItems;
    property LibItemsByName[Name: AnsiString]: TXLODActorLibItem read GetLibItemsByName write SetLibItemsByName;
  published
    property DummyCollection: TXDummyCollection read FDummyCollection write SetDummyCollection;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read FMaterialLibraries write SetMaterialLibraryInterfaceCollection;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary;
  end;


implementation

uses SysUtils, XMisc, OSWSerializer, OSWVectorFileObjects, OSWApplicationFileIO;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{ @routine $567A5C TXDummyCollection_DoRender }
procedure TXDummyCollection.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
end;
{ @end $567A5C }

{ @routine $567A64 TXDummyCollection_RenderChildren }
procedure TXDummyCollection.RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo);
begin
end;
{ @end $567A64 }

{ @routine $567A6C TXDummyCollection_DoProgress }
procedure TXDummyCollection.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $567A6C }

{ @routine $567A70 TXDummyCollection_BuildList }
procedure TXDummyCollection.BuildList(var RCI: TRenderContextInfo);
begin
end;
{ @end $567A70 }

{ @routine $567A74 TXLODActorLibItem_SetLODActor }
procedure TXLODActorLibItem.SetLODActor(Value: TXLODActor);
begin
  FActor.Assign(Value);
end;
{ @end $567A74 }

{ @routine $567A88 TXLODActorLibItem_SetLODActorLoaded }
procedure TXLODActorLibItem.SetLODActorLoaded(Value: Boolean);
begin
  if lalsLoaded in FLoadFlags then
  begin
    if not Value then Unload
    else Include(FLoadFlags, lalsRequested);
  end
  else if Value then
    Load;
end;
{ @end $567A88 }

{ @routine $567AB4 TXLODActorLibItem_GetLODActorLoaded }
function TXLODActorLibItem.GetLODActorLoaded: Boolean;
begin
  Result := lalsLoaded in FLoadFlags;
end;
{ @end $567AB4 }

{ @routine $567ABC TXLODActorLibItem_GetLODActorRequested }
function TXLODActorLibItem.GetLODActorRequested: Boolean;
begin
  Result := lalsRequested in FLoadFlags;
end;
{ @end $567ABC }

{ @routine $567AC4 TXLODActorLibItem_SetLODActorFileName }
procedure TXLODActorLibItem.SetLODActorFileName(const Value: AnsiString);
begin
  if not SameText(FFileName, Value) then
  begin
    FFileName := Value;
    if GetLODActorLoaded then Load;
  end;
end;
{ @end $567AC4 }

{ @routine $567AF8 TXLODActorLibItem_GetDummyCollection }
function TXLODActorLibItem.GetDummyCollection: TXDummyCollection;
begin
  Result := TXLODActorLibrary(Collection).FDummyCollection;
end;
{ @end $567AF8 }

{ @routine $567B00 TXLODActorLibItem_GetMaterialLibraryInterfaceCollection }
function TXLODActorLibItem.GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection;
begin
  Result := TXLODActorLibrary(Collection).FMaterialLibraries;
end;
{ @end $567B00 }

{ @routine $567B08 TXLODActorLibItem_SetMaterialLibraryInterfaceName }
procedure TXLODActorLibItem.SetMaterialLibraryInterfaceName(const Value: AnsiString);
begin
  FMaterialLibraryItem := nil;
  FMaterialLibraryInterfaceName := Value;
  if GetMaterialLibraryInterfaceCollection <> nil then
  begin
    FMaterialLibraryItem := GetMaterialLibraryInterfaceCollection.GetItemsByName(FMaterialLibraryInterfaceName);
    if FMaterialLibraryItem <> nil then
      FActor.Material.SetMaterialLibrary(FMaterialLibraryItem.FMaterialLibrary.MaterialLibrary)
    else
      FActor.Material.SetMaterialLibrary(nil);
  end
  else FActor.Material.SetMaterialLibrary(nil);
end;
{ @end $567B08 }

{ @routine $567B7C TXLODActorLibItem_GetMaterialLibraryInterface }
function TXLODActorLibItem.GetMaterialLibraryInterface: TXMaterialLibraryInterface;
begin
  if FMaterialLibraryItem <> nil then Result := FMaterialLibraryItem.FMaterialLibrary
  else Result := nil;
end;
{ @end $567B7C }

{ @routine $567B8C TXLODActorLibItem_GetLibActorName }
function TXLODActorLibItem.GetLibActorName: AnsiString;
begin
  Result := FActor.LibActorName;
end;
{ @end $567B8C }

{ @routine $567BA8 TXLODActorLibItem_SetLibActorName }
procedure TXLODActorLibItem.SetLibActorName(const Value: AnsiString);
begin
  FActor.LibActorName := Value;
end;
{ @end $567BA8 }

{ @routine $567BC0 TXLODActorLibItem_Create }
constructor TXLODActorLibItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FPreload := False;
  FFileName := '';
  FLoadFlags := [];
  FActor := TXLODActor.Create(nil);
  FActor.LibItemOwner := Self;
  FActor.Material.SetMaterialLibrary(nil);
  FActor.MeshObjectsLibrary := TXLODActorLibrary(Collection).FMeshObjectsLibrary;
  SetLibActorName(Format('LibActor%d', [Collection.Count]));
  FMaterialLibraryInterfaceName := '';
  FMaterialLibraryItem := nil;
  if GetDummyCollection <> nil then GetDummyCollection.AddChild(FActor);
end;
{ @end $567BC0 }

{ @routine $567CE8 TXLODActorLibItem_Destroy }
destructor TXLODActorLibItem.Destroy;
begin
  FActor.Destroy;
  FActor := nil;
  inherited Destroy;
end;
{ @end $567CE8 }

{ @routine $567D1C TXLODActorLibItem_Assign }
procedure TXLODActorLibItem.Assign(Source: TPersistent);
begin
  if Source is TXLODActorLibItem then
  begin
    SetLibActorName(TXLODActorLibItem(Source).GetLibActorName);
    FFileName := TXLODActorLibItem(Source).FFileName;
    FMaterialLibraryInterfaceName := TXLODActorLibItem(Source).FMaterialLibraryInterfaceName;
    FMaterialLibraryItem := TXLODActorLibItem(Source).FMaterialLibraryItem;
    FActor.Assign(TXLODActorLibItem(Source).FActor);
    FLoadFlags := TXLODActorLibItem(Source).FLoadFlags;
  end;
end;
{ @end $567D1C }

{ @routine $567DB0 TXLODActorLibItem_Load }
function TXLODActorLibItem.Load: Boolean;
begin
  if FileStreamExists(FFileName) then
  begin
    if FMaterialLibraryItem <> nil then
      if not FMaterialLibraryItem.GetMaterialLibraryInterfaceLoaded then
        FMaterialLibraryItem.SetMaterialLibraryInterfaceLoaded(True);
    FActor.LoadFromFile(FFileName);
    FLoadFlags := [lalsLoaded, lalsRequested];
    Result := True;
  end
  else
  begin
    FLoadFlags := [lalsRequested];
    Result := False;
  end;
end;
{ @end $567DB0 }

{ @routine $567E0C TXLODActorLibItem_Unload }
procedure TXLODActorLibItem.Unload;
begin
  FLoadFlags := [];
  FActor.ClearActorList;
end;
{ @end $567E0C }

procedure TXLODActorLibItem.UnRequest;
begin
  if not FPreload then Exclude(FLoadFlags, lalsRequested);
end;

{ @routine $567E24 TXLODActorLibItem_Request }
procedure TXLODActorLibItem.Request;
begin
  if not FPreload then Include(FLoadFlags, lalsRequested);
end;
{ @end $567E24 }

procedure TXLODActorLibrary.SetLibItems(Index: Integer; Value: TXLODActorLibItem);
begin
  if (Index >= 0) and (Index < Count) then Items[Index] := Value;
end;

{ @routine $567E34 TXLODActorLibrary_GetLibItems }
function TXLODActorLibrary.GetLibItems(Index: Integer): TXLODActorLibItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXLODActorLibItem(Items[Index]);
end;
{ @end $567E34 }

procedure TXLODActorLibrary.SetLibItemsByName(Name: AnsiString; Value: TXLODActorLibItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(LibItems[I].LibActorName, Name) then
    begin
      LibItems[I] := Value;
      Break;
    end;
end;

{ @routine $567E5C TXLODActorLibrary_GetLibItemsByName }
function TXLODActorLibrary.GetLibItemsByName(Name: AnsiString): TXLODActorLibItem;
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then Result := GetLibItems(Index)
  else Result := nil;
end;
{ @end $567E5C }

{ @routine $567EBC TXLODActorLibrary_SetDummyCollection }
procedure TXLODActorLibrary.SetDummyCollection(Value: TXDummyCollection);
var
  I: Integer;
begin
  if Value <> FDummyCollection then
  begin
    FDummyCollection := Value;
    for I := 0 to Count - 1 do GetLibItems(I).FActor.MoveTo(FDummyCollection);
  end;
end;
{ @end $567EBC }

{ @routine $567EFC TXLODActorLibrary_SetMaterialLibraryInterfaceCollection }
procedure TXLODActorLibrary.SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection);
var
  I: Integer;
begin
  if Value <> FMaterialLibraries then
  begin
    FMaterialLibraries := Value;
    for I := 0 to Count - 1 do
      GetLibItems(I).SetMaterialLibraryInterfaceName(GetLibItems(I).FMaterialLibraryInterfaceName);
  end;
end;
{ @end $567EFC }

{ @routine $567F40 TXLODActorLibrary_Create }
constructor TXLODActorLibrary.Create;
begin
  inherited Create(TXLODActorLibItem);
  FDummyCollection := nil;
  FMaterialLibraries := nil;
  FMeshObjectsLibrary := TXMeshObjectsLibrary.Create;
  FActorNames := TStringList.Create;
  FActorNames.CaseSensitive := False;
  FActorNames.Sorted := True;
  FActorNames.Duplicates := dupAccept;
  FActorNamesDirty := True;
  FAnimationGroupRules := TStringList.Create;
end;
{ @end $567F40 }

{ @routine $567FD4 TXLODActorLibrary_Destroy }
destructor TXLODActorLibrary.Destroy;
begin
  inherited Destroy;
  FMeshObjectsLibrary.Destroy;
  FActorNames.Free;
  FAnimationGroupRules.Free;
end;
{ @end $567FD4 }

{ @routine $568014 TXLODActorLibrary_Assign }
procedure TXLODActorLibrary.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXLODActorLibrary then
  begin
    SetDummyCollection(TXLODActorLibrary(Source).FDummyCollection);
    SetMaterialLibraryInterfaceCollection(TXLODActorLibrary(Source).FMaterialLibraries);
    FActorNamesDirty := True;
  end;
end;
{ @end $568014 }

{ @routine $568054 TXLODActorLibrary_Add }
function TXLODActorLibrary.Add: TXLODActorLibItem;
begin
  Result := inherited Add as TXLODActorLibItem;
  FActorNamesDirty := True;
end;
{ @end $568054 }

function TXLODActorLibrary.FindItemID(ID: Integer): TXLODActorLibItem;
begin
  Result := inherited FindItemID(ID) as TXLODActorLibItem;
end;

{ @routine $568070 TXLODActorLibrary_IndexOfName }
function TXLODActorLibrary.IndexOfName(const Name: AnsiString): Integer;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Result := -1;
    Exit;
  end;
  if FActorNamesDirty then DoRefreshBinTree;
  Index := FActorNames.IndexOf(Name);
  if Index < 0 then Result := -1
  else Result := PtrInt(FActorNames.Objects[Index]);
end;
{ @end $568070 }

procedure TXLODActorLibrary.SaveToFile(const FileName: AnsiString);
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

procedure TXLODActorLibrary.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
  Value: AnsiString;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Value := LibItems[I].LibActorName;
    Node.DoAsString(Value, 'LODActorName');
    Value := LibItems[I].LODActorFileName;
    Node.DoAsString(Value, 'LODActorFileName');
    Value := LibItems[I].MaterialLibraryInterfaceName;
    Node.DoAsString(Value, 'MaterialLibraryInterfaceName');
    Node.WriteAsBoolean('HoldRequested', LibItems[I].HoldRequested);
    if LibItems[I].LODActor.AAGroup >= 0 then
      Node.WriteAsInteger('AAGroup', LibItems[I].LODActor.AAGroup);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $5680B0 TXLODActorLibrary_LoadFromFile }
procedure TXLODActorLibrary.LoadFromFile(const FileName: AnsiString);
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
{ @end $5680B0 }

{ @routine $568110 TXLODActorLibrary_LoadFromStream }
procedure TXLODActorLibrary.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Value: AnsiString;
  Node: TOSWParserStruct;
  Item: TXLODActorLibItem;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      Item := Add;
      if Node.DoAsString(Value, 'LODActorName') then Item.SetLibActorName(Value);
      if Node.DoAsString(Value, 'LODActorFileName') then Item.SetLODActorFileName(Value);
      if Node.DoAsString(Value, 'MaterialLibraryInterfaceName') then Item.SetMaterialLibraryInterfaceName(Value);
      Item.FPreload := Node.ReadAsBoolean('HoldRequested', False);
      Item.FActor.AAGroup := Node.ReadAsInteger('AAGroup', -1);
    end;
    Parser.Free;
  end;
end;
{ @end $568110 }

procedure TXLODActorLibrary.Load;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do LibItems[I].Load;
end;

{ @routine $5682C0 TXLODActorLibrary_Unload }
procedure TXLODActorLibrary.Unload;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do GetLibItems(Index).Unload;
end;
{ @end $5682C0 }

{ @routine $5682EC TXLODActorLibrary_DestroyImposterHandles }
procedure TXLODActorLibrary.DestroyImposterHandles;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
    GetLibItems(Index).FActor.DestroyImposterHandles;
end;
{ @end $5682EC }

procedure TXLODActorLibrary.UnRequest;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do LibItems[I].UnRequest;
end;

procedure TXLODActorLibrary.UnloadUnrequested;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if not (lalsRequested in LibItems[I].FLoadFlags) then LibItems[I].Unload;
end;

{ @routine $56831C TXLODActorLibrary_DoRefreshBinTree }
procedure TXLODActorLibrary.DoRefreshBinTree;
var
  I: Integer;
begin
  FActorNames.BeginUpdate;
  FActorNames.Clear;
  for I := Count - 1 downto 0 do
    FActorNames.AddObject(GetLibItems(I).GetLibActorName, TObject(PtrInt(I)));
  FActorNames.EndUpdate;
  FActorNamesDirty := False;
end;
{ @end $56831C }

procedure TXLODActorLibrary.RefreshBinTree;
begin
  FActorNamesDirty := True;
end;

{ @routine $5683A8 TXLODActorLibrary_LoadAAGroupsFromFile }
procedure TXLODActorLibrary.LoadAAGroupsFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadAAGroupsFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5683A8 }

{ @routine $568408 TXLODActorLibrary_LoadAAGroupsFromStream }
procedure TXLODActorLibrary.LoadAAGroupsFromStream(Stream: TStream);
var
  I, J, GroupIndex: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  FAnimationGroupRules.Clear;
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
  begin
    Node := Parser.GetSection(0);
    for I := 0 to Node.GetCount - 1 do
    begin
      GroupIndex := StrToIntDef(Node.GetChildByIndex(I).Name, -1);
      if GroupIndex >= 0 then
      begin
        for J := FAnimationGroupRules.Count to GroupIndex do FAnimationGroupRules.Add('');
        FAnimationGroupRules[GroupIndex] := Node.GetChildByIndex(I).Value;
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $568408 }

{ @routine $5684E4 TXLODActorLibrary_ReindexingAAGroups }
procedure TXLODActorLibrary.ReindexingAAGroups;
var
  I, J: Integer;
  Item, GroupActor: TXLODActorLibItem;
begin
  for I := 0 to Count - 1 do
  begin
    Item := GetLibItems(I);
    Item.FActor.AAGroups.SetCount(FAnimationGroupRules.Count);
    if (Item.FActor.AAGroup < 0) or
      (Item.FActor.AAGroup >= FAnimationGroupRules.Count) then
    begin
      for J := 0 to FAnimationGroupRules.Count - 1 do Item.FActor.AAGroups.Put(J, nil);
    end
    else
      for J := 0 to FAnimationGroupRules.Count - 1 do
      begin
        GroupActor := GetLibItemByAAGroups(Item, J);
        if GroupActor <> nil then Item.FActor.AAGroups.Put(J, GroupActor.FActor)
        else Item.FActor.AAGroups.Put(J, nil);
      end;
  end;
end;
{ @end $5684E4 }

{ @routine $5685D0 TXLODActorLibrary_GetLibItemByAAGroups }
function TXLODActorLibrary.GetLibItemByAAGroups(Item: TXLODActorLibItem; GroupIndex: Integer): TXLODActorLibItem;
var
  Name: AnsiString;
begin
  if (Item.FActor.AAGroup < 0) or
    (Item.FActor.AAGroup >= FAnimationGroupRules.Count) then
  begin
    Result := nil;
    Exit;
  end;
  if (GroupIndex < 0) or (FAnimationGroupRules.Count <= GroupIndex) then
  begin
    Result := nil;
    Exit;
  end;
  Name := StringReplace(Item.GetLibActorName, FAnimationGroupRules[Item.FActor.AAGroup],
    FAnimationGroupRules[GroupIndex], [rfReplaceAll, rfIgnoreCase]);
  Result := GetLibItemsByName(Name);
end;
{ @end $5685D0 }

// @unit-initialization $5686DC
// @unit-finalization $5686AC
initialization
end.
