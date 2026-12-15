unit XMaterialLibraryContainer;

interface

uses Classes, OSWTexture;

type
  TXMaterialLibraryContainer = class(TObject) // @size $0C
  public
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $04
    FImageNames: TStringList; // @offset $08
    constructor Create; // @addr $54333C
    destructor Destroy; reintroduce; // @addr $543394
    procedure Assign(Source: TXMaterialLibraryContainer); // @addr $5433D0
    procedure Clear; // @addr $5433F0
    procedure SaveToFile(FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(FileName: AnsiString); // @addr $543A24
    function GetLibMatIndexOfName(Name: AnsiString): Integer; // @addr $543408
    function AddLibMat(Name, FileName: AnsiString): TOSWLibMaterial; // @addr $543488
    function GetOrAddOrLoadLibMat(Name, FileName: AnsiString): TOSWLibMaterial; // @addr $54353C
    procedure LoadFromStream(Stream: TStream); // @addr $543620
    procedure Free; // @unbound
    function GetMatLibNameOfIndex(Index: Integer): AnsiString; // @unbound
    function GetCountOfAlphaForLibMat(Index: Integer): Integer; // @unbound
    function IsLibMatInLibrary(Name: AnsiString): Boolean; // @unbound
    procedure RemoveLibMat(Name: AnsiString; RemoveAlpha: Boolean); overload; // @unbound
    procedure RemoveLibMat(Index: Integer; RemoveAlpha: Boolean); overload; // @unbound
  published
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
  end;

implementation

uses SysUtils, OSWGeometry, OSWSerializer, OSWApplicationFileIO;

{ @routine $54333C TXMaterialLibraryContainer_Create }
constructor TXMaterialLibraryContainer.Create;
begin
  inherited Create;
  FMaterialLibrary := TOSWMaterialLibrary.Create(FMaterialLibrary);
  FImageNames := TStringList.Create;
end;
{ @end $54333C }

{ @routine $543394 TXMaterialLibraryContainer_Destroy }
destructor TXMaterialLibraryContainer.Destroy;
begin
  FImageNames.Destroy;
  FMaterialLibrary.Destroy;
  inherited Destroy;
end;
{ @end $543394 }

{ @routine $5433D0 TXMaterialLibraryContainer_Assign }
procedure TXMaterialLibraryContainer.Assign(Source: TXMaterialLibraryContainer);
begin
  if Source <> nil then
  begin
    FMaterialLibrary.Assign(Source.FMaterialLibrary);
    FImageNames.Assign(FImageNames);
  end;
end;
{ @end $5433D0 }

procedure TXMaterialLibraryContainer.Free;
begin
  if Self <> nil then Destroy;
end;

{ @routine $5433F0 TXMaterialLibraryContainer_Clear }
procedure TXMaterialLibraryContainer.Clear;
begin
  FImageNames.Clear;
  FMaterialLibrary.Materials.Clear;
end;
{ @end $5433F0 }

{ @routine $543408 TXMaterialLibraryContainer_GetLibMatIndexOfName }
function TXMaterialLibraryContainer.GetLibMatIndexOfName(Name: AnsiString): Integer;
var
  I: Integer;
begin
  with FMaterialLibrary.Materials do
    for I := 0 to Count - 1 do
      if SameText(GetItems(I).Name, Name) then
      begin
        Result := I;
        Exit;
      end;
  Result := -1;
end;
{ @end $543408 }

function TXMaterialLibraryContainer.GetMatLibNameOfIndex(Index: Integer): AnsiString;
begin
  with FMaterialLibrary.Materials do
    if (Index > Count - 1) or (Index < 0) then Result := ''
    else Result := GetItems(Index).Name;
end;

function TXMaterialLibraryContainer.GetCountOfAlphaForLibMat(Index: Integer): Integer;
var
  I, AlphaCount: Integer;
  Finished: Boolean;
begin
  with FMaterialLibrary.Materials do
    if (Index < Count) and (Index > -1) then
    begin
      if GetItems(Index).Tag < 0 then
      begin
        I := Index + 1;
        AlphaCount := 0;
        Finished := False;
        repeat
          if I < Count then
          begin
            if GetItems(I).Tag = Index then
            begin
              Inc(AlphaCount);
              Inc(I);
            end
            else Finished := True;
          end
          else Finished := True;
        until Finished;
        Result := AlphaCount;
      end
      else Result := 0;
    end
    else Result := 0;
end;

function TXMaterialLibraryContainer.IsLibMatInLibrary(Name: AnsiString): Boolean;
begin
  Result := FMaterialLibrary.Materials.GetLibMaterialByName(Name) <> nil;
end;

{ @routine $543488 TXMaterialLibraryContainer_AddLibMat }
function TXMaterialLibraryContainer.AddLibMat(Name, FileName: AnsiString): TOSWLibMaterial;
begin
  Result := FMaterialLibrary.Materials.GetLibMaterialByName(Name);
  if Result = nil then
  begin
    if FileStreamExists(FileName) then
    begin
      Result := FMaterialLibrary.AddTextureMaterial(Name, FileName, False);
      with Result.Material.GetTexture do
      begin
        SetTextureMode(tmModulate);
        SetDisabled(False);
      end;
    end;
    FImageNames.Add(FileName);
  end;
end;
{ @end $543488 }

{ @routine $54353C TXMaterialLibraryContainer_GetOrAddOrLoadLibMat }
function TXMaterialLibraryContainer.GetOrAddOrLoadLibMat(Name, FileName: AnsiString): TOSWLibMaterial;
var
  Index: Integer;
begin
  Result := nil;
  Index := GetLibMatIndexOfName(Name);
  if Index > -1 then
  begin
    Result := FMaterialLibrary.Materials.GetItems(Index);
    if FileStreamExists(FileName) and (FImageNames[Index] <> FileName) then
    begin
      Result.Material.GetTexture.Image.LoadFromFile(FileName);
      FImageNames[Index] := FileName;
    end;
  end
  else Result := AddLibMat(Name, FileName);
end;
{ @end $54353C }

procedure TXMaterialLibraryContainer.RemoveLibMat(Name: AnsiString; RemoveAlpha: Boolean);
begin
  RemoveLibMat(GetLibMatIndexOfName(Name), RemoveAlpha);
end;

procedure TXMaterialLibraryContainer.RemoveLibMat(Index: Integer; RemoveAlpha: Boolean);
var
  I, MaterialIndex: Integer;
  Materials: TOSWLibMaterials;
begin
  MaterialIndex := Index;
  Materials := FMaterialLibrary.Materials;
  if MaterialIndex > -1 then
  begin
    Materials.Delete(MaterialIndex);
    FImageNames.Delete(MaterialIndex);
    if RemoveAlpha then
      for I := Materials.Count - 1 downto 0 do
        if Materials.GetItems(I).Tag = MaterialIndex then
        begin
          Materials.Delete(I);
          FImageNames.Delete(I);
        end;
  end;
end;

procedure TXMaterialLibraryContainer.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Index, Tag: Integer;
  Name: AnsiString;
  Value: TVector;
begin
  Parser := TOSWParserEx.Create;
  for Index := 0 to FMaterialLibrary.Materials.Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Node := Node.AddChild('Material');
    Name := FMaterialLibrary.Materials.GetItems(Index).Name;
    Node.DoAsString(Name, 'name');
    Tag := FMaterialLibrary.Materials.GetItems(Index).Tag;
    Node.DoAsInteger(Tag, 'Tag');
    Name := '[nil]';
    Node.DoAsString(Name, 'Shader');
    Name := '[nil]';
    Node.DoAsString(Name, 'Texture2Name');
    Value := FMaterialLibrary.Materials.GetItems(Index).TextureOffset.FCoords;
    Node.DoAsVector(Value, 'TextureOffset', 3);
    Value := FMaterialLibrary.Materials.GetItems(Index).TextureScale.FCoords;
    Node.DoAsVector(Value, 'TextureScale', 3);
    FMaterialLibrary.Materials.GetItems(Index).Material.SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXMaterialLibraryContainer.SaveToFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $543620 TXMaterialLibraryContainer_LoadFromStream }
procedure TXMaterialLibraryContainer.LoadFromStream(Stream: TStream);
var
  Value: TVector;
  Index, Tag, ImageWidth, ImageHeight: Integer;
  Parser: TOSWParserEx;
  Node, CoordNode: TOSWParserStruct;
  Entry: TOSWLibMaterial;
  Texture2Name, Name, ImageFile: AnsiString;
begin
  FMaterialLibrary.Materials.Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for Index := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(Index);
    Node := Node.GetChild('Material');
    Name := '';
    if not Node.DoAsString(Name, 'name') then Continue;
    Node.DoAsString(ImageFile, 'Texture.Image');
    Entry := AddLibMat(Name, ImageFile);
    if Entry = nil then Continue;
    if Node.DoAsInteger(Tag, 'Tag') then Entry.Tag := Tag;
    Entry.Material.LoadFromStruct(Node);
    Value := NullHmgVector;
    Node.DoAsVector(Value, 'TextureOffset', 3);
    Entry.TextureOffset.SetAsVector(Value);
    Value := TVector(XYZWHmgVector);
    Node.DoAsVector(Value, 'TextureScale', 3);
    Entry.TextureScale.SetAsVector(Value);
    if Node.IsExists('TextureCoord') then
    begin
      CoordNode := Node.GetChild('TextureCoord');
      ImageWidth := CoordNode.ReadAsInteger('ImageW', 0);
      ImageHeight := CoordNode.ReadAsInteger('ImageH', 0);
      Entry.TextureOffset.SetCoordinate(0, CoordNode.ReadAsInteger('CoordX', 0) / ImageWidth);
      Entry.TextureOffset.SetCoordinate(1, 1 - CoordNode.ReadAsInteger('CoordY', 0) / ImageHeight);
      Entry.TextureScale.SetCoordinate(0, CoordNode.ReadAsInteger('CoordW', 0) / ImageWidth);
      Entry.TextureScale.SetCoordinate(1, CoordNode.ReadAsInteger('CoordH', 0) / ImageHeight);
    end;
    Texture2Name := '[nil]';
    Node.DoAsString(Texture2Name, 'Texture2Name');
    if (Texture2Name <> '') and not SameText(Texture2Name, '[nil]') and not SameText(Texture2Name, 'null') then
    begin
      GetOrAddOrLoadLibMat(Texture2Name, '');
      Entry.SetTexture2Name(Texture2Name);
    end;
  end;
  Parser.Free;
end;
{ @end $543620 }

{ @routine $543A24 TXMaterialLibraryContainer_LoadFromFile }
procedure TXMaterialLibraryContainer.LoadFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  try
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $543A24 }

// @unit-initialization $543AE0
// @unit-finalization $543AB0
initialization
finalization
end.
