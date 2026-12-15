unit XMaterialLibraryInterface;

interface

uses Classes, Graphics, OSWTexture, OSWVectorLists, OSWPersistentClasses;

type
  TNotifyEventMaterialLibraryInterface = (nemDestroy, nemChange); // @size $01
  TXMaterialLibraryInterface = class(TComponent) // @size $48
  public
    function Add(const Name: AnsiString; Bitmap: TBitmap): TOSWLibMaterial; overload; // @unbound
    procedure Remove(const Name: AnsiString); overload; // @unbound
    procedure Remove(Index: Integer); overload; // @unbound
    function MaterialLibExists(const Name: AnsiString): Boolean; overload; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SetToStrings(Strings: TStrings); // @unbound
    procedure ReloadTex; // @unbound
    procedure UnloadUnrequestedTex; // @unbound
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @unbound
    function GetFile(Index: Integer): AnsiString; // @unbound
    function GetLoad(Index: Integer): Boolean; // @unbound
    function GetLinked: Boolean; // @addr $8712BC
    procedure SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @addr $8711D8
    procedure UnrequestTex; // @addr $871168
    procedure LoadFromStream(Stream: TStream); // @addr $870BDC
    function GetAdd(const Name, FileName: AnsiString): TOSWLibMaterial; // @addr $8709E8
    function Add(const Name: AnsiString): TOSWLibMaterial; overload; // @addr $870974 @identity AddEmptyMaterial
    function Add(const Name, FileName: AnsiString): TOSWLibMaterial; overload; // @addr $8708FC @identity AddFileMaterial
    destructor Destroy; override; // @addr $870870
    procedure NotifyMaterialLibraryInterface(Kind: TNotifyEventMaterialLibraryInterface); // @addr $870734
    constructor Create(AOwner: TComponent); override; // @addr $8707F0 @slot $2C
    function MaterialLibExists(Index: Integer): Boolean; overload; // @addr $870B58
    function GetMaterialLib(Index: Integer): TOSWLibMaterial; overload; // @addr $870B2C @identity MaterialByIndex
    function GetLibMaterialName(Index: Integer): AnsiString; // @addr $870AB8
    function GetCountMaterials: Integer; // @addr $8712A8
    procedure Clear; // @addr $870AF4
  public
    FImageNames: TStringList; // @offset $30
    FLoadFlags: TByteList; // @offset $34
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $38
    FFileName: AnsiString; // @offset $3C
    FLinkedLibrary: TXMaterialLibraryInterface; // @offset $40
    FLinkedClients: TPersistentObjectList; // @offset $44
    function GetFileNameMaterialLibrary: AnsiString; // @addr $8711C4
    function GetMaterialLib(const Name: AnsiString): TOSWLibMaterial; overload; // @addr $870B20 @identity FindLibMaterial
    function GetLibMaterialIndex(const Name: AnsiString): Integer; // @addr $870AE0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $870B7C
    procedure Assign(Value: TComponent); reintroduce; // @addr $8708D4
    procedure SetFileNameMaterialLibrary(const FileName: AnsiString); // @addr $87119C
    procedure UnloadTex; // @addr $8710C8
    procedure LoadRequestedTex; // @addr $871118
    procedure LoadTex; // @addr $87105C
  published
    property FileNameMaterialLibrary: AnsiString read GetFileNameMaterialLibrary write SetFileNameMaterialLibrary;
    property Linked: Boolean read GetLinked;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property LinkToMaterialLibraryInterface: TXMaterialLibraryInterface read FLinkedLibrary write SetLinkToMaterialLibraryInterface;
    property CountMaterials: Integer read GetCountMaterials;
  end;

type
  TXMaterialLibraryInterfaceItem = class(TCollectionItem) // @size $1C
  public
    procedure ReloadTex; // @unbound
    procedure UnrequestTex; // @unbound
    procedure UnloadUnrequestedTex; // @unbound
    procedure Assign(Source: TPersistent); override; // @addr $871484
    destructor Destroy; override; // @addr $871450
    constructor Create(Collection: TCollection); override; // @addr $87136C
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @addr $871310
  public
    FName: AnsiString; // @offset $0C
    FFileName: AnsiString; // @offset $10
    FMaterialLibrary: TXMaterialLibraryInterface; // @offset $14
    FLoaded: Boolean; // @offset $18
    function LoadMatLib: Boolean; // @addr $8712C8
    procedure SetMaterialLibraryInterfaceLoaded(Value: Boolean); // @addr $87131C
    function GetMaterialLibraryInterfaceLoaded: Boolean; // @addr $871334
    procedure SetMaterialLibraryInterfaceFileName(const Value: AnsiString); // @addr $871338
    procedure UnloadMatLib; // @addr $8712F4
    procedure UnloadTex; // @addr $871304
  published
    property MaterialLibraryInterfaceName: AnsiString read FName write FName;
    property MaterialLibraryInterfaceFileName: AnsiString read FFileName write SetMaterialLibraryInterfaceFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibrary write SetMaterialLibraryInterface;
    property MaterialLibraryInterfaceLoaded: Boolean read GetMaterialLibraryInterfaceLoaded write SetMaterialLibraryInterfaceLoaded;
  end;

  TXMaterialLibraryInterfaceCollection = class(TCollection) // @size $18
  public
    procedure SetItems(Index: Integer; Value: TXMaterialLibraryInterfaceItem); // @unbound
    procedure SetItemsByName(Name: AnsiString; Value: TXMaterialLibraryInterfaceItem); // @unbound
    function FindItemID(ID: Integer): TXMaterialLibraryInterfaceItem; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadColMatLib; // @unbound
    procedure ReloadColTex; // @unbound
    procedure UnrequestColTex; // @unbound
    procedure UnloadUnrequestedColTex; // @unbound
    procedure LoadFromStream(Stream: TStream); // @addr $8716F0
    function Add: TXMaterialLibraryInterfaceItem; // @addr $871678
    procedure Assign(Source: TPersistent); override; // @addr $87165C
    destructor Destroy; override; // @addr $871634
    procedure LoadFromFile(const FileName: AnsiString); // @addr $871690
    constructor Create; // @addr $8715F8
    function GetItemsByName(Name: AnsiString): TXMaterialLibraryInterfaceItem; // @addr $8714F4
    function GetLibMaterial(LibraryName, MaterialName: AnsiString): TOSWLibMaterial; // @addr $871580
    function GetItems(Index: Integer): TXMaterialLibraryInterfaceItem; // @addr $8714CC
    procedure UnloadColMatLib; // @addr $87181C
    procedure UnloadColTex; // @addr $871848
  end;

function MaterialLibraryInterfaceEquals(A, B: TXMaterialLibraryInterface): Boolean; // @unbound

implementation

uses SysUtils, XMisc, OSWSerializer, OSWGeometry, OSWApplicationFileIO;

function MaterialLibraryInterfaceEquals(A, B: TXMaterialLibraryInterface): Boolean;
begin
  Result := False;
  if Assigned(A) and Assigned(B) then
    if A = B then Result := True
    else if A.MaterialLibrary = B.MaterialLibrary then Result := True;
end;

{ @routine $870734 TXMaterialLibraryInterface_NotifyMaterialLibraryInterface }
procedure TXMaterialLibraryInterface.NotifyMaterialLibraryInterface(Kind: TNotifyEventMaterialLibraryInterface);
var
  I: Integer;
begin
  if Kind = nemDestroy then
  begin
    if GetLinked then FLinkedLibrary.FLinkedClients.Remove(Self);
    for I := FLinkedClients.Count - 1 downto 0 do
      if TXMaterialLibraryInterface(FLinkedClients[I]).FLinkedLibrary = Self then
        TXMaterialLibraryInterface(FLinkedClients[I]).SetLinkToMaterialLibraryInterface(nil);
  end
  else if Kind = nemChange then
  begin
    if GetLinked and (FLinkedLibrary.FLinkedClients.IndexOf(Self) = -1) then
      FLinkedLibrary.FLinkedClients.Add(Self);
    for I := 0 to FLinkedClients.Count - 1 do
      if TXMaterialLibraryInterface(FLinkedClients[I]).FLinkedLibrary = Self then
        TXMaterialLibraryInterface(FLinkedClients[I]).SetLinkToMaterialLibraryInterface(Self);
  end;
end;
{ @end $870734 }

{ @routine $8707F0 TXMaterialLibraryInterface_Create }
constructor TXMaterialLibraryInterface.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLinkedClients := TPersistentObjectList.Create;
  FImageNames := TStringList.Create;
  FLoadFlags := TByteList.Create;
  FMaterialLibrary := TOSWMaterialLibrary.Create(Self);
  FFileName := '';
  FLinkedLibrary := nil;
end;
{ @end $8707F0 }

{ @routine $870870 TXMaterialLibraryInterface_Destroy }
destructor TXMaterialLibraryInterface.Destroy;
begin
  NotifyMaterialLibraryInterface(nemDestroy);
  if not GetLinked then
  begin
    FImageNames.Destroy;
    FLoadFlags.Destroy;
    MaterialLibrary.Destroy;
  end;
  FLinkedClients.Destroy;
  inherited Destroy;
end;
{ @end $870870 }

{ @routine $8708D4 TXMaterialLibraryInterface_Assign }
procedure TXMaterialLibraryInterface.Assign(Value: TComponent);
begin
  if (Value <> nil) and (Value is TXMaterialLibraryInterface) then
    SetLinkToMaterialLibraryInterface(TXMaterialLibraryInterface(Value).FLinkedLibrary);
end;
{ @end $8708D4 }

{ @routine $8708FC TXMaterialLibraryInterface_AddFileMaterial }
function TXMaterialLibraryInterface.Add(const Name, FileName: AnsiString): TOSWLibMaterial; // @identity AddFileMaterial
begin
  if not FileStreamExists(FileName) then Result := Add(Name)
  else
  begin
    Result := MaterialLibrary.AddTextureMaterial(Name, FileName, False);
    Result.Material.GetTexture.SetTextureMode(tmModulate);
    Result.Material.GetTexture.SetDisabled(False);
    Result.Material.GetTexture.SetCompression(tcHighSpeed);
    FImageNames.Add(FileName);
    FLoadFlags.Add(1);
  end;
end;
{ @end $8708FC }

function TXMaterialLibraryInterface.Add(const Name: AnsiString; Bitmap: TBitmap): TOSWLibMaterial;
begin
  Result := MaterialLibrary.AddTextureMaterial(Name, Bitmap);
  Result.Material.GetTexture.SetTextureMode(tmModulate);
  Result.Material.GetTexture.SetDisabled(False);
  Result.Material.GetTexture.SetCompression(tcHighSpeed);
  FImageNames.Add('');
  FLoadFlags.Add(0);
end;

{ @routine $870974 TXMaterialLibraryInterface_AddEmptyMaterial }
function TXMaterialLibraryInterface.Add(const Name: AnsiString): TOSWLibMaterial; // @identity AddEmptyMaterial
begin
  Result := MaterialLibrary.Materials.Add;
  Result.Material.SetTextureLibrary(MaterialLibrary.FTextureLibrary);
  Result.Material.GetTexture.SetTextureMode(tmModulate);
  Result.Material.GetTexture.SetDisabled(False);
  Result.Material.GetTexture.SetCompression(tcHighSpeed);
  Result.SetName(Name);
  FImageNames.Add('');
  FLoadFlags.Add(0);
end;
{ @end $870974 }

{ @routine $8709E8 TXMaterialLibraryInterface_GetAdd }
function TXMaterialLibraryInterface.GetAdd(const Name, FileName: AnsiString): TOSWLibMaterial;
begin
  Result := GetMaterialLib(Name);
  if Result <> nil then
  begin
    if FileStreamExists(FileName) and (FImageNames[Result.Index] <> FileName) then
    begin
      Result.Material.GetTexture.Image.LoadFromFile(FileName);
      FImageNames[Result.Index] := FileName;
      FLoadFlags.Put(Result.Index, 1);
    end;
  end
  else Result := Add(Name, FileName);
end;
{ @end $8709E8 }

{ @routine $870AB8 TXMaterialLibraryInterface_GetLibMaterialName }
function TXMaterialLibraryInterface.GetLibMaterialName(Index: Integer): AnsiString;
var
  Item: TOSWLibMaterial;
begin
  Item := GetMaterialLib(Index);
  if Item <> nil then Result := Item.Name else Result := '';
end;
{ @end $870AB8 }

{ @routine $870AE0 TXMaterialLibraryInterface_GetLibMaterialIndex }
function TXMaterialLibraryInterface.GetLibMaterialIndex(const Name: AnsiString): Integer;
var
  Material: TOSWLibMaterial;
begin
  Material := GetMaterialLib(Name);
  if Material <> nil then
  begin
    Result := Material.Index;
    Exit;
  end;
  Result := -1;
end;
{ @end $870AE0 }

procedure TXMaterialLibraryInterface.Remove(const Name: AnsiString);
var
  Item: TOSWLibMaterial;
  Index: Integer;
begin
  Item := GetMaterialLib(Name);
  if Item <> nil then
  begin
    Index := Item.Index;
    MaterialLibrary.Materials.Delete(Index);
    FImageNames.Delete(Index);
    FLoadFlags.Delete(Index);
  end;
end;

procedure TXMaterialLibraryInterface.Remove(Index: Integer);
begin
  if GetMaterialLib(Index) <> nil then
  begin
    MaterialLibrary.Materials.Delete(Index);
    FImageNames.Delete(Index);
    FLoadFlags.Delete(Index);
  end;
end;

{ @routine $870AF4 TXMaterialLibraryInterface_Clear }
procedure TXMaterialLibraryInterface.Clear;
begin
  SetLinkToMaterialLibraryInterface(nil);
  MaterialLibrary.Materials.Clear;
  FImageNames.Clear;
  FLoadFlags.Clear;
end;
{ @end $870AF4 }

{ @routine $870B20 TXMaterialLibraryInterface_FindLibMaterial }
function TXMaterialLibraryInterface.GetMaterialLib(const Name: AnsiString): TOSWLibMaterial; // @identity FindLibMaterial
begin
  Result := Self.MaterialLibrary.Materials.GetLibMaterialByName(Name);
end;
{ @end $870B20 }

{ @routine $870B2C TXMaterialLibraryInterface_MaterialByIndex }
function TXMaterialLibraryInterface.GetMaterialLib(Index: Integer): TOSWLibMaterial; // @identity MaterialByIndex
begin
  if MaterialLibExists(Index) then Result := MaterialLibrary.Materials.GetItems(Index);
end;
{ @end $870B2C }

function TXMaterialLibraryInterface.MaterialLibExists(const Name: AnsiString): Boolean;
begin
  if GetMaterialLib(Name) <> nil then Result := True
  else Result := False;
end;

{ @routine $870B58 TXMaterialLibraryInterface_MaterialLibExists }
function TXMaterialLibraryInterface.MaterialLibExists(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < MaterialLibrary.Materials.Count) then Result := True
  else Result := False;
end;
{ @end $870B58 }

{ @routine $870B7C TXMaterialLibraryInterface_LoadFromFile }
procedure TXMaterialLibraryInterface.LoadFromFile(const FileName: AnsiString);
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
{ @end $870B7C }

procedure TXMaterialLibraryInterface.SaveToFile(const FileName: AnsiString);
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

{ @routine $870BDC TXMaterialLibraryInterface_LoadFromStream }
procedure TXMaterialLibraryInterface.LoadFromStream(Stream: TStream);
var
  Value: TVector;
  Index, TagValue, ImageWidth, ImageHeight: Integer;
  Parser: TOSWParserEx;
  Node, Coordinates: TOSWParserStruct;
  Entry: TOSWLibMaterial;
  Texture2Name, Name, ImageFile, LibTextureName: AnsiString;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for Index := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(Index);
    Node := Node.GetChild('Material');
    Name := '';
    ImageFile := '';
    Entry := nil;
    if not (Node.DoAsString(Name, 'name')) then Continue;
    LibTextureName := Node.ReadAsString('LibTextureName', '');
    if LibTextureName = '' then
    begin
      Node.DoAsString(ImageFile, 'Texture.Image');
      Entry := GetAdd(Name, ImageFile);
    end
    else Entry := GetAdd(Name, '');
    Entry.Material.LoadFromStruct(Node);
    Value := NullHmgVector;
    Node.DoAsVector(Value, 'TextureOffset', 3);
    Entry.TextureOffset.SetAsVector(Value);
    Value := TVector(XYZWHmgVector);
    Node.DoAsVector(Value, 'TextureScale', 3);
    Entry.TextureScale.SetAsVector(Value);
    if Node.IsExists('TextureCoord') then
    begin
      Coordinates := Node.GetChild('TextureCoord');
      ImageWidth := Coordinates.ReadAsInteger('ImageW', 0);
      ImageHeight := Coordinates.ReadAsInteger('ImageH', 0);
      Entry.TextureOffset.SetCoordinate(0, Coordinates.ReadAsInteger('CoordX', 0) / ImageWidth);
      Entry.TextureOffset.SetCoordinate(1, 1 - Coordinates.ReadAsInteger('CoordY', 0) / ImageHeight);
      Entry.TextureScale.SetCoordinate(0, Coordinates.ReadAsInteger('CoordW', 0) / ImageWidth);
      Entry.TextureScale.SetCoordinate(1, Coordinates.ReadAsInteger('CoordH', 0) / ImageHeight);
    end;
    TagValue := 0;
    Node.DoAsInteger(TagValue, 'Tag');
    Entry.Tag := TagValue;
    Texture2Name := '[nil]';
    Node.DoAsString(Texture2Name, 'Texture2Name');
    if (Texture2Name <> '') and not SameText(Texture2Name, '[nil]') and not SameText(Texture2Name, 'null') then
    begin
      GetAdd(Texture2Name, '');
      Entry.SetTexture2Name(Texture2Name);
    end;
    Entry.FShaderTextures.LoadFromStruct(Node.GetChild('ShaderTexEx'));
  end;
  Parser.Free;
  UnrequestTex;
  NotifyMaterialLibraryInterface(nemChange);
end;
{ @end $870BDC }

procedure TXMaterialLibraryInterface.SetToStrings(Strings: TStrings);
var
  I: Integer;
begin
  Strings.BeginUpdate;
  Strings.Clear;
  for I := 0 to MaterialLibrary.Materials.Count - 1 do
    Strings.Add(GetMaterialLib(I).Name);
  Strings.EndUpdate;
end;

procedure TXMaterialLibraryInterface.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I, TagValue: Integer;
  Value: AnsiString;
  Coords: TVector;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to MaterialLibrary.Materials.Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Node := Node.AddChild('Material');
    Value := MaterialLibrary.Materials.GetItems(I).Name;
    Node.DoAsString(Value, 'name');
    TagValue := MaterialLibrary.Materials.GetItems(I).Tag;
    Node.DoAsInteger(TagValue, 'Tag');
    Value := '[nil]';
    Node.DoAsString(Value, 'Shader');
    Value := MaterialLibrary.Materials.GetItems(I).Texture2Name;
    Node.DoAsString(Value, 'Texture2Name');
    Coords := MaterialLibrary.Materials.GetItems(I).TextureOffset.AsVector;
    Node.DoAsVector(Coords, 'TextureOffset', 3);
    Coords := MaterialLibrary.Materials.GetItems(I).TextureScale.AsVector;
    Node.DoAsVector(Coords, 'TextureScale', 3);
    MaterialLibrary.Materials.GetItems(I).FShaderTextures.SaveToStruct(Node.AddChild('ShaderTexEx'));
    MaterialLibrary.Materials.GetItems(I).Material.SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $87105C TXMaterialLibraryInterface_LoadTex }
procedure TXMaterialLibraryInterface.LoadTex;
var
  Index: Integer;
begin
  for Index := MaterialLibrary.Materials.Count - 1 downto 0 do
    if not MaterialLibrary.Materials.GetItems(Index).Material.GetTexture.IsHandleAllocated then
    begin
      MaterialLibrary.Materials.GetItems(Index).Material.GetTexture.GetHandle;
      MaterialLibrary.Materials.GetItems(Index).SetRequested(True);
    end;
end;
{ @end $87105C }

{ @routine $8710C8 TXMaterialLibraryInterface_UnloadTex }
procedure TXMaterialLibraryInterface.UnloadTex;
var
  Index: Integer;
begin
  for Index := MaterialLibrary.Materials.Count - 1 downto 0 do
  begin
    MaterialLibrary.Materials.GetItems(Index).Material.GetTexture.DestroyHandles;
    MaterialLibrary.Materials.GetItems(Index).SetRequested(False);
  end;
end;
{ @end $8710C8 }

procedure TXMaterialLibraryInterface.ReloadTex;
begin
  MaterialLibrary.ReloadTextures;
end;

{ @routine $871118 TXMaterialLibraryInterface_LoadRequestedTex }
procedure TXMaterialLibraryInterface.LoadRequestedTex;
var
  Index: Integer;
begin
  for Index := MaterialLibrary.Materials.Count - 1 downto 0 do
    if MaterialLibrary.Materials.GetItems(Index).FRequested then
      MaterialLibrary.Materials.GetItems(Index).Material.GetTexture.GetHandle;
end;
{ @end $871118 }

procedure TXMaterialLibraryInterface.UnloadUnrequestedTex;
var
  I: Integer;
begin
  for I := MaterialLibrary.Materials.Count - 1 downto 0 do
    if not MaterialLibrary.Materials.GetItems(I).FRequested then
      MaterialLibrary.Materials.GetItems(I).Material.GetTexture.DestroyHandles;
end;

{ @routine $871168 TXMaterialLibraryInterface_UnrequestTex }
procedure TXMaterialLibraryInterface.UnrequestTex;
var
  I: Integer;
begin
  for I := MaterialLibrary.Materials.Count - 1 downto 0 do
    MaterialLibrary.Materials.GetItems(I).SetRequested(False);
end;
{ @end $871168 }

{ @routine $87119C TXMaterialLibraryInterface_SetFileNameMaterialLibrary }
procedure TXMaterialLibraryInterface.SetFileNameMaterialLibrary(const FileName: AnsiString);
begin
  if FileStreamExists(FileName) then
  begin
    LoadFromFile(FileName);
    FFileName := FileName;
  end;
end;
{ @end $87119C }

{ @routine $8711C4 TXMaterialLibraryInterface_GetFileNameMaterialLibrary }
function TXMaterialLibraryInterface.GetFileNameMaterialLibrary: AnsiString;
begin
  Result := FFileName;
end;
{ @end $8711C4 }

procedure TXMaterialLibraryInterface.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  if Value = nil then Exit;
  SetLinkToMaterialLibraryInterface(nil);
  MaterialLibrary.Assign(Value);
  FImageNames.Clear;
  FLoadFlags.Clear;
  for I := 0 to MaterialLibrary.Materials.Count - 1 do
  begin
    FImageNames.Add('');
    FLoadFlags.Add(0);
  end;
  NotifyMaterialLibraryInterface(nemChange);
end;

function TXMaterialLibraryInterface.GetFile(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FImageNames.Count) then Result := FImageNames[Index]
  else Result := '';
end;

function TXMaterialLibraryInterface.GetLoad(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < FImageNames.Count) then Result := Boolean(FLoadFlags.Get(Index))
  else Result := False;
end;

{ @routine $8711D8 TXMaterialLibraryInterface_SetLinkToMaterialLibraryInterface }
procedure TXMaterialLibraryInterface.SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  if Value <> nil then
  begin
    if not GetLinked then
    begin
      FImageNames.Destroy;
      FLoadFlags.Destroy;
      MaterialLibrary.Destroy;
    end
    else FLinkedLibrary.FLinkedClients.Remove(Self);
    FLinkedLibrary := Value;
    FImageNames := Value.FImageNames;
    FLoadFlags := Value.FLoadFlags;
    FMaterialLibrary := Value.MaterialLibrary;
    FFileName := Value.FFileName;
    NotifyMaterialLibraryInterface(nemChange);
  end
  else
  begin
    if GetLinked then
    begin
      FImageNames := TStringList.Create;
      FLoadFlags := TByteList.Create;
      FMaterialLibrary := TOSWMaterialLibrary.Create(Self);
      FLinkedLibrary.FLinkedClients.Remove(Self);
    end;
    FLinkedLibrary := nil;
    FFileName := '';
    NotifyMaterialLibraryInterface(nemChange);
  end;
end;
{ @end $8711D8 }

{ @routine $8712A8 TXMaterialLibraryInterface_GetCountMaterials }
function TXMaterialLibraryInterface.GetCountMaterials: Integer;
begin
  if MaterialLibrary <> nil then Result := MaterialLibrary.Materials.Count
  else Result := 0;
end;
{ @end $8712A8 }

{ @routine $8712BC TXMaterialLibraryInterface_GetLinked }
function TXMaterialLibraryInterface.GetLinked: Boolean;
begin
  if FLinkedLibrary <> nil then Result := True else Result := False;
end;
{ @end $8712BC }

{ @routine $8712C8 TXMaterialLibraryInterfaceItem_LoadMatLib }
function TXMaterialLibraryInterfaceItem.LoadMatLib: Boolean;
begin
  if FileStreamExists(FFileName) then
  begin
    FMaterialLibrary.SetFileNameMaterialLibrary(FFileName);
    FLoaded := True;
    Result := True;
  end
  else
  begin
    FLoaded := False;
    Result := False;
  end;
end;
{ @end $8712C8 }

{ @routine $8712F4 TXMaterialLibraryInterfaceItem_UnloadMatLib }
procedure TXMaterialLibraryInterfaceItem.UnloadMatLib;
begin
  FLoaded := False;
  FMaterialLibrary.Clear;
end;
{ @end $8712F4 }

{ @routine $871304 TXMaterialLibraryInterfaceItem_UnloadTex }
procedure TXMaterialLibraryInterfaceItem.UnloadTex;
begin
  FMaterialLibrary.UnloadTex;
end;
{ @end $871304 }

procedure TXMaterialLibraryInterfaceItem.ReloadTex;
begin
  FMaterialLibrary.ReloadTex;
end;

procedure TXMaterialLibraryInterfaceItem.UnrequestTex;
begin
  FMaterialLibrary.UnrequestTex;
end;

procedure TXMaterialLibraryInterfaceItem.UnloadUnrequestedTex;
begin
  FMaterialLibrary.UnloadUnrequestedTex;
end;

{ @routine $871310 TXMaterialLibraryInterfaceItem_SetMaterialLibraryInterface }
procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibrary.Assign(Value);
end;
{ @end $871310 }

{ @routine $87131C TXMaterialLibraryInterfaceItem_SetMaterialLibraryInterfaceLoaded }
procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceLoaded(Value: Boolean);
begin
  if Value <> FLoaded then
    if Value then LoadMatLib
    else UnloadMatLib;
end;
{ @end $87131C }

{ @routine $871334 TXMaterialLibraryInterfaceItem_GetMaterialLibraryInterfaceLoaded }
function TXMaterialLibraryInterfaceItem.GetMaterialLibraryInterfaceLoaded: Boolean;
begin
  Result := FLoaded;
end;
{ @end $871334 }

{ @routine $871338 TXMaterialLibraryInterfaceItem_SetMaterialLibraryInterfaceFileName }
procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceFileName(const Value: AnsiString);
begin
  if not SameText(FFileName, Value) then
  begin
    FFileName := Value;
    if GetMaterialLibraryInterfaceLoaded then LoadMatLib;
  end;
end;
{ @end $871338 }

{ @routine $87136C TXMaterialLibraryInterfaceItem_Create }
constructor TXMaterialLibraryInterfaceItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := Format('MaterialLibraryInterface%d', [Collection.Count]);
  FFileName := '';
  FMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  FLoaded := False;
end;
{ @end $87136C }

{ @routine $871450 TXMaterialLibraryInterfaceItem_Destroy }
destructor TXMaterialLibraryInterfaceItem.Destroy;
begin
  FMaterialLibrary.Destroy;
  FMaterialLibrary := nil;
  inherited Destroy;
end;
{ @end $871450 }

{ @routine $871484 TXMaterialLibraryInterfaceItem_Assign }
procedure TXMaterialLibraryInterfaceItem.Assign(Source: TPersistent);
begin
  if Source is TXMaterialLibraryInterfaceItem then
  begin
    FName := TXMaterialLibraryInterfaceItem(Source).FName;
    FFileName := TXMaterialLibraryInterfaceItem(Source).FFileName;
    FMaterialLibrary.Assign(TXMaterialLibraryInterfaceItem(Source).FMaterialLibrary);
    FLoaded := TXMaterialLibraryInterfaceItem(Source).FLoaded;
  end;
end;
{ @end $871484 }

procedure TXMaterialLibraryInterfaceCollection.SetItems(Index: Integer; Value: TXMaterialLibraryInterfaceItem);
begin
  if (Index >= 0) and (Index < Count) then Items[Index] := Value;
end;

{ @routine $8714CC TXMaterialLibraryInterfaceCollection_GetItems }
function TXMaterialLibraryInterfaceCollection.GetItems(Index: Integer): TXMaterialLibraryInterfaceItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXMaterialLibraryInterfaceItem(Items[Index]);
end;
{ @end $8714CC }

procedure TXMaterialLibraryInterfaceCollection.SetItemsByName(Name: AnsiString; Value: TXMaterialLibraryInterfaceItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      SetItems(I, Value);
      Break;
    end;
end;

{ @routine $8714F4 TXMaterialLibraryInterfaceCollection_GetItemsByName }
function TXMaterialLibraryInterfaceCollection.GetItemsByName(Name: AnsiString): TXMaterialLibraryInterfaceItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $8714F4 }

{ @routine $871580 TXMaterialLibraryInterfaceCollection_GetLibMaterial }
function TXMaterialLibraryInterfaceCollection.GetLibMaterial(LibraryName, MaterialName: AnsiString): TOSWLibMaterial;
var
  Item: TXMaterialLibraryInterfaceItem;
begin
  Item := GetItemsByName(LibraryName);
  if Item <> nil then Result := Item.FMaterialLibrary.GetMaterialLib(MaterialName)
  else Result := nil;
end;
{ @end $871580 }

{ @routine $8715F8 TXMaterialLibraryInterfaceCollection_Create }
constructor TXMaterialLibraryInterfaceCollection.Create;
begin
  inherited Create(TXMaterialLibraryInterfaceItem);
end;
{ @end $8715F8 }

{ @routine $871634 TXMaterialLibraryInterfaceCollection_Destroy }
destructor TXMaterialLibraryInterfaceCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $871634 }

{ @routine $87165C TXMaterialLibraryInterfaceCollection_Assign }
procedure TXMaterialLibraryInterfaceCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXMaterialLibraryInterfaceCollection then ;
end;
{ @end $87165C }

{ @routine $871678 TXMaterialLibraryInterfaceCollection_Add }
function TXMaterialLibraryInterfaceCollection.Add: TXMaterialLibraryInterfaceItem;
begin
  Result := inherited Add as TXMaterialLibraryInterfaceItem;
end;
{ @end $871678 }

function TXMaterialLibraryInterfaceCollection.FindItemID(ID: Integer): TXMaterialLibraryInterfaceItem;
begin
  Result := inherited FindItemID(ID) as TXMaterialLibraryInterfaceItem;
end;

procedure TXMaterialLibraryInterfaceCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXMaterialLibraryInterfaceCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
  Value: AnsiString;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Value := GetItems(I).FName;
    Node.DoAsString(Value, 'MaterialLibraryInterfaceName=%s');
    Value := GetItems(I).FFileName;
    Node.DoAsString(Value, 'MaterialLibraryInterfaceFileName=%s');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $871690 TXMaterialLibraryInterfaceCollection_LoadFromFile }
procedure TXMaterialLibraryInterfaceCollection.LoadFromFile(const FileName: AnsiString);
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
{ @end $871690 }

{ @routine $8716F0 TXMaterialLibraryInterfaceCollection_LoadFromStream }
procedure TXMaterialLibraryInterfaceCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
  Node: TOSWParserStruct;
  Item: TXMaterialLibraryInterfaceItem;
  Value: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for Index := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(Index);
    Item := Add;
    if Node.DoAsString(Value, 'MaterialLibraryInterfaceName') then Item.FName := Value;
    if Node.DoAsString(Value, 'MaterialLibraryInterfaceFileName') then Item.SetMaterialLibraryInterfaceFileName(Value);
  end;
  Parser.Destroy;
end;
{ @end $8716F0 }

procedure TXMaterialLibraryInterfaceCollection.LoadColMatLib;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do GetItems(I).LoadMatLib;
end;

{ @routine $87181C TXMaterialLibraryInterfaceCollection_UnloadColMatLib }
procedure TXMaterialLibraryInterfaceCollection.UnloadColMatLib;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do GetItems(Index).UnloadMatLib;
end;
{ @end $87181C }

{ @routine $871848 TXMaterialLibraryInterfaceCollection_UnloadColTex }
procedure TXMaterialLibraryInterfaceCollection.UnloadColTex;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do GetItems(Index).UnloadTex;
end;
{ @end $871848 }

procedure TXMaterialLibraryInterfaceCollection.ReloadColTex;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do GetItems(I).ReloadTex;
end;

procedure TXMaterialLibraryInterfaceCollection.UnrequestColTex;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do GetItems(I).UnrequestTex;
end;

procedure TXMaterialLibraryInterfaceCollection.UnloadUnrequestedColTex;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do GetItems(I).UnloadUnrequestedTex;
end;

// @unit-initialization $8718A4
// @unit-finalization $871874
initialization
end.
