unit XTile;

interface

uses OSWVectorTypes, OSWPersistentClasses, XMaterialLibraryContainer, OSWTexture, Classes;

type
  TXTileInfNoColor = record // @size $05
    Corners: array[0..1, 0..1] of Byte; // @offset $00
    Variant: Byte; // @offset $04
  end;
  TXTileInf = record // @size $18
    Corners: array[0..1, 0..1] of Byte; // @offset $00
    Variant: Byte; // @offset $04
    Color: TVector4f; // @offset $08
  end;

  TXTileBlock = class;
  TXTileScheme = (tsSingle, tsDouble, tsTriple, tsTetris, tsQuinque); // @size $01
  TXTileType = (ttUsual, ttExtended); // @size $01

  TXTileBlock = class(TObject) // @size $3C
  public
    FAlphaLibMatIndex: Integer; // @offset $04
    FLibMatIndex: Integer; // @offset $08
    FTileScheme: TXTileScheme; // @offset $0C
    FTileType: TXTileType; // @offset $0D
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $10
    FPath: AnsiString; // @offset $14
    FTileBlockName: AnsiString; // @offset $18
    FXOffset: Single; // @offset $1C
    FYOffset: Single; // @offset $20
    FRows: Byte; // @offset $24
    FCols: Byte; // @offset $25
    FTileSize: Integer; // @offset $28
    FAlphaRows: Byte; // @offset $2C
    FAlphaCols: Byte; // @offset $2D
    FAlphaTileSize: Integer; // @offset $30
    FAngleX: Single; // @offset $34
    FAngleZ: Single; // @offset $38
    constructor Create; // @addr $544210
    destructor Destroy; override; // @addr $54424C
    function GetWidth: Integer; // @addr $544274
    function GetHeight: Integer; // @addr $544280
    procedure InitDefault; // @addr $54428C
  published
    property TileBlockName: AnsiString read FTileBlockName write FTileBlockName;
    property Path: AnsiString read FPath write FPath;
    property LibMatIndex: Integer read FLibMatIndex write FLibMatIndex;
    property AlphaLibMatIndex: Integer read FAlphaLibMatIndex write FAlphaLibMatIndex;
    property TileScheme: TXTileScheme read FTileScheme write FTileScheme;
    property TileType: TXTileType read FTileType write FTileType;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write FMaterialLibrary;
    property TileWidth: Integer read GetWidth;
    property TileHeight: Integer read GetHeight;
    property XOffset: Single read FXOffset write FXOffset;
    property YOffset: Single read FYOffset write FYOffset;
    property Rows: Byte read FRows write FRows;
    property Cols: Byte read FCols write FCols;
    property TileSize: Integer read FTileSize write FTileSize;
    property AlphaRows: Byte read FAlphaRows write FAlphaRows;
    property AlphaCols: Byte read FAlphaCols write FAlphaCols;
    property AlphaTileSize: Integer read FAlphaTileSize write FAlphaTileSize;
    property AngleX: Single read FAngleX write FAngleX;
    property AngleZ: Single read FAngleZ write FAngleZ;
  end;

  TXTileBlockLibrary = class(TPersistentObjectList) // @size $28
  public
    FNULLTileBlock: TXTileBlock; // @offset $1C
    FMaterialLibContainer: TXMaterialLibraryContainer; // @offset $20
    FTileBlocksLibMatFileName: AnsiString; // @offset $24
    function LoadFromFile(const FileName: AnsiString; Update: Boolean): Boolean; // @addr $544950
    constructor Create; // @addr $5442E4
    destructor Destroy; override; // @addr $544364
    procedure Assign(Source: TXTileBlockLibrary); // @addr $5443A4
    procedure Clear; reintroduce; // @addr $5443FC
    procedure BuildNULL; // @addr $544430
    procedure Unload; // @addr $54446C
    function AddTileBlock(Tile: TXTileBlock): Integer; // @addr $544470
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $54449C
    function GetTileBlock(Index: Integer): TXTileBlock; overload; // @addr $5444E0
    function GetTileBlock(const Name: AnsiString): TXTileBlock; overload; // @addr $5444F8 @identity GetTileBlockByName
    procedure InitGLMaterials; // @addr $544924
    procedure BindLibMatsToTileBlock; // @addr $5449B8
    procedure UnloadLibMats; // @addr $544A54
    function LoadFromStream(Stream: TStream; Update: Boolean): Boolean; // @addr $544548
    function CountOf(Kind: TXTileType): Integer; overload; // @unbound
    function CountOf(Kind: TXTileScheme): Integer; overload; // @unbound
    function IsLibMatNameGood(const Name: AnsiString): Boolean; // @unbound
    function RemoveTileBlock(Tile: TXTileBlock): Boolean; overload; // @unbound
    function RemoveTileBlock(Index: Integer): Boolean; overload; // @unbound
    function IndexOf(Tile: TXTileBlock): Integer; overload; // @unbound
  published
    property NULLTileBlock: TXTileBlock read FNULLTileBlock;
    property MaterialLibContainer: TXMaterialLibraryContainer read FMaterialLibContainer;
    property TileBlocksLibMatFileName: AnsiString read FTileBlocksLibMatFileName write FTileBlocksLibMatFileName;
  end;

function StrToTileSchemeDef(const Name: AnsiString; Default: TXTileScheme): TXTileScheme; // @addr $544030

function StrToTileTypeDef(const Name: AnsiString; Default: TXTileType): TXTileType; // @addr $54416C

const
  cNullTileInf: TXTileInf = (Corners: ((0, 0), (0, 0)); Variant: 0; Color: (1.0, 1.0, 1.0, 1.0)); // @addr $8F6164 @indirect $8FC33C

var
  cPlateauHeight: Single = 0.0; // @addr $8F617C @indirect $8FCCD0

implementation

uses SysUtils, OSWSerializer, OSWApplicationFileIO;
{ @routine $544030 StrToTileSchemeDef }
function StrToTileSchemeDef(const Name: AnsiString; Default: TXTileScheme): TXTileScheme;
begin
  if LowerCase(Name) = 'tssingle' then Result := tsSingle
  else if LowerCase(Name) = 'tsdouble' then Result := tsDouble
  else if LowerCase(Name) = 'tstriple' then Result := tsTriple
  else if LowerCase(Name) = 'tstetris' then Result := tsTetris
  else if LowerCase(Name) = 'tsquinque' then Result := tsQuinque
  else Result := Default;
end;
{ @end $544030 }

{ @routine $54416C StrToTileTypeDef }
function StrToTileTypeDef(const Name: AnsiString; Default: TXTileType): TXTileType;
begin
  if LowerCase(Name) = 'ttusual' then Result := ttUsual
  else if LowerCase(Name) = 'ttextended' then Result := ttExtended
  else Result := Default;
end;
{ @end $54416C }

{ @routine $544210 TXTileBlock_Create }
constructor TXTileBlock.Create;
begin
  inherited Create;
  InitDefault;
end;
{ @end $544210 }

{ @routine $54424C TXTileBlock_Destroy }
destructor TXTileBlock.Destroy;
begin
  inherited Destroy;
end;
{ @end $54424C }

{ @routine $544274 TXTileBlock_GetWidth }
function TXTileBlock.GetWidth: Integer;
begin
  Result := FRows * FTileSize;
end;
{ @end $544274 }

{ @routine $544280 TXTileBlock_GetHeight }
function TXTileBlock.GetHeight: Integer;
begin
  Result := FCols * FTileSize;
end;
{ @end $544280 }

{ @routine $54428C TXTileBlock_InitDefault }
procedure TXTileBlock.InitDefault;
begin
  FMaterialLibrary := nil;
  FTileScheme := tsDouble;
  FTileType := ttExtended;
  FAlphaLibMatIndex := -1;
  FLibMatIndex := -1;
  FPath := '';
  FTileBlockName := '';
  FRows := 8;
  FCols := 8;
  FTileSize := 64;
  FAlphaRows := 8;
  FAlphaCols := 4;
  FAlphaTileSize := 64;
  FAngleX := 0;
  FAngleZ := 0;
end;
{ @end $54428C }

{ @routine $5442E4 TXTileBlockLibrary_Create }
constructor TXTileBlockLibrary.Create;
var
  Material: TOSWLibMaterial;
begin
  inherited Create;
  FMaterialLibContainer := TXMaterialLibraryContainer.Create;
  TileBlocksLibMatFileName := '';
  Material := FMaterialLibContainer.FMaterialLibrary.Materials.Add;
  Material.SetName('NULL');
  ReleaseStorageOnClear := False;
  BuildNULL;
end;
{ @end $5442E4 }

{ @routine $544364 TXTileBlockLibrary_Destroy }
destructor TXTileBlockLibrary.Destroy;
begin
  Clear;
  FMaterialLibContainer.Destroy;
  FNULLTileBlock.Free;
  inherited Destroy;
end;
{ @end $544364 }

{ @routine $5443A4 TXTileBlockLibrary_Assign }
procedure TXTileBlockLibrary.Assign(Source: TXTileBlockLibrary);
var
  I: Integer;
  Tile: TXTileBlock;
begin
  if Assigned(Source) then
  begin
    Clear;
    FMaterialLibContainer.Assign(Source.FMaterialLibContainer);
    for I := 0 to Source.Count - 1 do
    begin
      Tile := TXTileBlock.Create;
      Tile.FMaterialLibrary := FMaterialLibContainer.FMaterialLibrary;
      AddTileBlock(Tile);
    end;
    TileBlocksLibMatFileName := Source.TileBlocksLibMatFileName;
  end;
end;
{ @end $5443A4 }

{ @routine $5443FC TXTileBlockLibrary_Clear }
procedure TXTileBlockLibrary.Clear;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    if Assigned(List^[I]) then TObject(List^[I]).Free;
    Delete(I);
  end;
end;
{ @end $5443FC }

function TXTileBlockLibrary.CountOf(Kind: TXTileType): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if TXTileBlock(List^[I]).TileType = Kind then Inc(Result);
end;

function TXTileBlockLibrary.CountOf(Kind: TXTileScheme): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if TXTileBlock(List^[I]).TileScheme = Kind then Inc(Result);
end;

function TXTileBlockLibrary.IsLibMatNameGood(const Name: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  with FMaterialLibContainer.MaterialLibrary.Materials do
    for I := 0 to Count - 1 do
      if GetItems(I).Name = Name then
      begin
        Result := True;
        Exit;
      end;
  Result := False;
end;

{ @routine $544430 TXTileBlockLibrary_BuildNULL }
procedure TXTileBlockLibrary.BuildNULL;
var
  Tile: TXTileBlock;
begin
  Tile := TXTileBlock.Create;
  Tile.FTileBlockName := 'NULL';
  Tile.InitDefault;
  FNULLTileBlock := Tile;
end;
{ @end $544430 }

{ @routine $54446C TXTileBlockLibrary_Unload }
procedure TXTileBlockLibrary.Unload;
begin
end;
{ @end $54446C }

{ @routine $544470 TXTileBlockLibrary_AddTileBlock }
function TXTileBlockLibrary.AddTileBlock(Tile: TXTileBlock): Integer;
begin
  if Assigned(Tile) and (IndexOf(Tile.FTileBlockName) < 0) then Result := Add(Tile) else Result := -1;
end;
{ @end $544470 }

function TXTileBlockLibrary.RemoveTileBlock(Tile: TXTileBlock): Boolean;
begin
  Result := Remove(Tile) > -1;
end;

function TXTileBlockLibrary.RemoveTileBlock(Index: Integer): Boolean;
begin
  Result := (Index < Count) and (Index > -1);
  if Result then Delete(Index);
end;

function TXTileBlockLibrary.IndexOf(Tile: TXTileBlock): Integer;
begin
  Result := inherited IndexOf(Tile);
end;

{ @routine $54449C TXTileBlockLibrary_IndexOf }
function TXTileBlockLibrary.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TXTileBlock(List^[I]).FTileBlockName, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $54449C }

{ @routine $5444E0 TXTileBlockLibrary_GetTileBlock }
function TXTileBlockLibrary.GetTileBlock(Index: Integer): TXTileBlock;
begin
  Result := FNULLTileBlock;
  if (Index < Count) and (Index > -1) then Result := TXTileBlock(List^[Index]);
end;
{ @end $5444E0 }

{ @routine $5444F8 TXTileBlockLibrary_GetTileBlockByName }
function TXTileBlockLibrary.GetTileBlock(const Name: AnsiString): TXTileBlock; // @identity GetTileBlockByName
var
  I: Integer;
begin
  Result := FNULLTileBlock;
  for I := 0 to Count - 1 do
    if Assigned(List^[I]) and SameText(TXTileBlock(List^[I]).FTileBlockName, Name) then
    begin
      Result := TXTileBlock(List^[I]);
      Break;
    end;
end;
{ @end $5444F8 }

{ @routine $544548 TXTileBlockLibrary_LoadFromStream }
function TXTileBlockLibrary.LoadFromStream(Stream: TStream; Update: Boolean): Boolean;
var
  Parser: TOSWParserEx;
  I, Index, Rows, Cols: Integer;
  Name, Value: AnsiString;
  Found: Boolean;
  Node: TOSWParserStruct;
  Tile: TXTileBlock;
begin
  if not Update then Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(I);
    Found := Node.DoAsString(Name, 'TileBlockName');
    Index := IndexOf(Name);
    if Update or (Found and (Index <= -1)) then
    begin
      if not Update then Tile := TXTileBlock.Create else Tile := GetTileBlock(Name);
      if Assigned(Tile) and (Tile <> FNULLTileBlock) then
      begin
        Tile.FMaterialLibrary := FMaterialLibContainer.FMaterialLibrary;
        Tile.FTileBlockName := Name;
        if Node.DoAsString(Value, 'TileBlockPath') then Tile.FPath := Value;
        if Node.DoAsString(Value, 'TileScheme') then Tile.FTileScheme := StrToTileSchemeDef(Value, tsSingle);
        if Node.DoAsString(Value, 'TileType') then Tile.FTileType := StrToTileTypeDef(Value, ttUsual);
        if Tile.FTileType = ttUsual then
        begin
          Tile.FXOffset := 1 / 512;
          Tile.FYOffset := 1 / 256;
        end
        else
        begin
          Tile.FXOffset := 1 / 256;
          Tile.FYOffset := 1 / 256;
        end;
        Tile.FXOffset := Node.ReadAsSingle('TileXOffset', Tile.FXOffset);
        Tile.FYOffset := Node.ReadAsSingle('TileYOffset', Tile.FYOffset);
        Tile.FTileSize := Node.ReadAsInteger('TileSize', 64);
        case Tile.FTileScheme of
          tsSingle:
            case Tile.FTileType of
              ttUsual: begin Rows := 4; Cols := 4; end;
              ttExtended: begin Rows := 8; Cols := 4; end;
            end;
          tsDouble: begin Rows := 8; Cols := 8; end;
        end;
        Tile.FRows := Node.ReadAsByte('Rows', Rows);
        Tile.FCols := Node.ReadAsByte('Cols', Cols);
        Tile.FAlphaRows := Node.ReadAsByte('AlphaRows', 8);
        Tile.FAlphaCols := Node.ReadAsByte('AlphaCols', 4);
        Tile.FAlphaTileSize := Node.ReadAsInteger('AlphaTileSize', 64);
        Tile.FAngleX := Node.ReadAsSingle('AngleX', Tile.FAngleX);
        Tile.FAngleZ := Node.ReadAsSingle('AngleZ', Tile.FAngleZ);
        if not Update and (AddTileBlock(Tile) = -1) then Tile.Free;
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $544548 }

{ @routine $544924 TXTileBlockLibrary_InitGLMaterials }
procedure TXTileBlockLibrary.InitGLMaterials;
begin
  FMaterialLibContainer.Clear;
  if FileStreamExists(TileBlocksLibMatFileName) then FMaterialLibContainer.LoadFromFile(TileBlocksLibMatFileName);
  BindLibMatsToTileBlock;
end;
{ @end $544924 }

{ @routine $544950 TXTileBlockLibrary_LoadFromFile }
function TXTileBlockLibrary.LoadFromFile(const FileName: AnsiString; Update: Boolean): Boolean;
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead, False);
  try
    LoadFromStream(Stream, Update);
  finally
    Stream.Free;
  end;
  if not Update then InitGLMaterials;
end;
{ @end $544950 }

{ @routine $5449B8 TXTileBlockLibrary_BindLibMatsToTileBlock }
procedure TXTileBlockLibrary.BindLibMatsToTileBlock;
var
  Material: TOSWLibMaterial;
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    if not Assigned(List^[I]) then Continue;
    Material := FMaterialLibContainer.FMaterialLibrary.Materials.GetLibMaterialByName(TXTileBlock(List^[I]).FTileBlockName);
    if not Assigned(Material) then Continue;
    TXTileBlock(List^[I]).FLibMatIndex := Material.Index;
    if Material.Texture2Name <> '' then
      with TXTileBlock(List^[I]) do
      begin
        FAlphaLibMatIndex := FMaterialLibContainer.GetLibMatIndexOfName(Material.Texture2Name);
        if FAlphaLibMatIndex > -1 then FTileScheme := tsDouble else FTileScheme := tsSingle;
      end
    else TXTileBlock(List^[I]).FTileScheme := tsSingle;
  end;
end;
{ @end $5449B8 }

{ @routine $544A54 TXTileBlockLibrary_UnloadLibMats }
procedure TXTileBlockLibrary.UnloadLibMats;
var
  I: Integer;
begin
  for I := FMaterialLibContainer.FMaterialLibrary.Materials.Count - 1 downto 0 do
    FMaterialLibContainer.FMaterialLibrary.Materials.GetItems(I).Material.GetTexture.DestroyHandles;
end;
{ @end $544A54 }

// @unit-initialization $544AC4
// @unit-finalization $544A94
initialization
end.
