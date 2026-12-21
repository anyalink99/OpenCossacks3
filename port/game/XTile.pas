unit XTile;
{$I oc3.inc}

{ Terrain tile blocks (native unit XTile, code 0x544030..0x544ACB; classes TXTileBlock 0x543B74, TXTileBlockLibrary).
  Layout from port\decl\XTile.pas; routines written from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWPersistentClasses, XMaterialLibraryContainer, OSWTexture;

type
  TXTileScheme = (tsSingle, tsDouble, tsTriple, tsTetris, tsQuinque);
  TXTileType = (ttUsual, ttExtended);

  TXTileBlock = class(TObject)
  public
    FAlphaLibMatIndex: Integer;                  { 04 }
    FLibMatIndex: Integer;                       { 08 }
    FTileScheme: TXTileScheme;                   { 0C }
    FTileType: TXTileType;                       { 0D }
    FMaterialLibrary: TOSWMaterialLibrary;       { 10 }
    FPath: String;                               { 14 }
    FTileBlockName: String;                      { 18 }
    FXOffset: Single;                            { 1C }
    FYOffset: Single;                            { 20 }
    FRows: Byte;                                 { 24 }
    FCols: Byte;                                 { 25 }
    FTileSize: Integer;                          { 28 }
    FAlphaRows: Byte;                            { 2C }
    FAlphaCols: Byte;                            { 2D }
    FAlphaTileSize: Integer;                     { 30 }
    FAngleX: Single;                             { 34 }
    FAngleZ: Single;                             { 38 }
    constructor Create;                                              { 0x544210 }
    destructor Destroy; override;                                    { 0x54424C }
    function GetTileWidth: Integer;                                  { 0x544274 Rows * TileSize }
    function GetTileHeight: Integer;                                 { 0x544280 Cols * TileSize }
    procedure Sub_0054428C;                                          { reset }
    property LibMatIndex: Integer read FLibMatIndex write FLibMatIndex;
    property AlphaLibMatIndex: Integer read FAlphaLibMatIndex write FAlphaLibMatIndex;
    property TileScheme: TXTileScheme read FTileScheme;
    property TileType: TXTileType read FTileType;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property TileBlockName: String read FTileBlockName;
    property XOffset: Single read FXOffset;
    property YOffset: Single read FYOffset;
    property Rows: Byte read FRows;
    property Cols: Byte read FCols;
    property TileSize: Integer read FTileSize;
    property AlphaRows: Byte read FAlphaRows;
    property AlphaCols: Byte read FAlphaCols;
    property AlphaTileSize: Integer read FAlphaTileSize;
  end;

  TXTileBlockLibrary = class(TPersistentObjectList)
  public
    FNULLTileBlock: TXTileBlock;                 { 1C }
    FMaterialLibContainer: TXMaterialLibraryContainer; { 20 }
    FTileBlocksLibMatFileName: String;           { 24 }
    constructor Create; override;                                    { 0x5442E4 }
    destructor Destroy; override;                                    { 0x544364 }
    procedure Sub_005443A4(Source: TXTileBlockLibrary);              { Assign }
    procedure Sub_005443FC;                                          { free all blocks }
    procedure Sub_00544430;                                          { create the NULL block }
    procedure Sub_0054446C;                                          { empty in the game }
    function Sub_00544548(Stream: TStream; Merge: Boolean): Boolean; { load the blocks (False) }
    procedure Sub_00544924;                                          { load the materials, bind the blocks }
    function Sub_00544950(const FileName: AnsiString; Merge: Boolean): Boolean; { load a file (False) }
    procedure Sub_005449B8;                                          { bind the blocks to their materials }
    procedure Sub_00544A54;                                          { unload the material textures }
    function Sub_00544470(Block: TXTileBlock): Integer;              { add unless the name exists (-1) }
    function Sub_0054449C(const Name: AnsiString): Integer;          { index by name (SameText) }
    function Sub_005444E0(Index: Integer): TXTileBlock;              { block (NULL block out of range) }
    function Sub_005444F8(const Name: AnsiString): TXTileBlock;      { block by name (NULL block) }
  published
    property NULLTileBlock: TXTileBlock read FNULLTileBlock;
    property MaterialLibContainer: TXMaterialLibraryContainer read FMaterialLibContainer;
    property TileBlocksLibMatFileName: String read FTileBlocksLibMatFileName write FTileBlocksLibMatFileName;
  end;

function Sub_00544030(const S: AnsiString; Default: TXTileScheme): TXTileScheme;   { scheme from its name }
function Sub_0054416C(const S: AnsiString; Default: TXTileType): TXTileType;       { type from its name }

implementation

uses OSWApplicationFileIO, OSWSerializer;

{ 0x544030 }
function Sub_00544030(const S: AnsiString; Default: TXTileScheme): TXTileScheme;
begin
  Result := Default;
  if LowerCase(S) = 'tssingle' then
    Result := tsSingle
  else if LowerCase(S) = 'tsdouble' then
    Result := tsDouble
  else if LowerCase(S) = 'tstriple' then
    Result := tsTriple
  else if LowerCase(S) = 'tstetris' then
    Result := tsTetris
  else if LowerCase(S) = 'tsquinque' then
    Result := tsQuinque;
end;

{ 0x54416C }
function Sub_0054416C(const S: AnsiString; Default: TXTileType): TXTileType;
begin
  Result := Default;
  if LowerCase(S) = 'ttusual' then
    Result := ttUsual
  else if LowerCase(S) = 'ttextended' then
    Result := ttExtended;
end;

{ TXTileBlock }

{ 0x544210 }
constructor TXTileBlock.Create;
begin
  inherited Create;
  Sub_0054428C;
end;

{ 0x54424C }
destructor TXTileBlock.Destroy;
begin
  inherited Destroy;
end;

{ 0x544274 }
function TXTileBlock.GetTileWidth: Integer;
begin
  Result := FRows * FTileSize;
end;

{ 0x544280 }
function TXTileBlock.GetTileHeight: Integer;
begin
  Result := FCols * FTileSize;
end;

{ 0x54428C }
procedure TXTileBlock.Sub_0054428C;
begin
  FMaterialLibrary := nil;
  FTileScheme := TXTileScheme(1);
  FTileType := TXTileType(1);
  FAlphaLibMatIndex := -1;
  FLibMatIndex := -1;
  FPath := '';
  FTileBlockName := '';
  FRows := 8;
  FCols := 8;
  FTileSize := $40;
  FAlphaRows := 8;
  FAlphaCols := 4;
  FAlphaTileSize := $40;
  FAngleX := 0;
  FAngleZ := 0;
end;

{ TXTileBlockLibrary }

{ 0x5442E4 }
constructor TXTileBlockLibrary.Create;
begin
  inherited Create;
  FMaterialLibContainer := TXMaterialLibraryContainer.Create;
  FTileBlocksLibMatFileName := '';
  FMaterialLibContainer.FMaterialLibrary.FMaterials.Sub_004F0C24.Name := 'NULL';
  OwnsItems := False;   { byte +18 }
  Sub_00544430;
end;

{ 0x544364 }
destructor TXTileBlockLibrary.Destroy;
begin
  Sub_005443FC;
  FMaterialLibContainer.Free;
  FNULLTileBlock.Free;
  inherited Destroy;
end;

{ 0x5443A4 }
procedure TXTileBlockLibrary.Sub_005443A4(Source: TXTileBlockLibrary);
var
  I: Integer;
  B: TXTileBlock;
begin
  if Source = nil then
    Exit;
  Sub_005443FC;
  FMaterialLibContainer.Sub_005433D0(Source.FMaterialLibContainer);
  { as in the game: Count new default blocks, not copies of the source blocks }
  for I := 1 to Source.Count do
  begin
    B := TXTileBlock.Create;
    B.FMaterialLibrary := FMaterialLibContainer.FMaterialLibrary;
    Sub_00544470(B);
  end;
  FTileBlocksLibMatFileName := Source.FTileBlocksLibMatFileName;
end;

{ 0x5443FC }
procedure TXTileBlockLibrary.Sub_005443FC;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    if List^[I] <> nil then
      List^[I].Free;
    Sub_0089DE54(I);
  end;
end;

{ 0x544430 }
procedure TXTileBlockLibrary.Sub_00544430;
var
  B: TXTileBlock;
begin
  B := TXTileBlock.Create;
  B.FTileBlockName := 'NULL';
  B.Sub_0054428C;
  FNULLTileBlock := B;
end;

{ 0x54446C }
procedure TXTileBlockLibrary.Sub_0054446C;
begin
end;

{ 0x544548: every root is a block; without Merge the library is emptied first and only new named blocks are
  added, with Merge the existing block of the name is updated. The native result byte is never written. }
function TXTileBlockLibrary.Sub_00544548(Stream: TStream; Merge: Boolean): Boolean;
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
  T: TXTileBlock;
  I, Idx, A, B: Integer;
  Ok: Boolean;
  Name, S: AnsiString;
begin
  Result := False;
  A := 0;
  B := 0;
  if not Merge then
    Sub_005443FC;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  for I := 0 to Doc.Sub_0089909C - 1 do
  begin
    N := Doc.Sub_008990A4(I);
    Ok := N.Sub_00895F6C(Name, 'TileBlockName');
    Idx := Sub_0054449C(Name);
    if not Merge then
      if not Ok or (Idx + 1 > 0) then Continue;
    if not Merge then
      T := TXTileBlock.Create
    else
      T := Sub_005444F8(Name);
    if (T = nil) or (T = FNULLTileBlock) then Continue;
    T.FMaterialLibrary := FMaterialLibContainer.FMaterialLibrary;
    T.FTileBlockName := Name;
    if N.Sub_00895F6C(S, 'TileBlockPath') then
      T.FPath := S;
    if N.Sub_00895F6C(S, 'TileScheme') then
      T.FTileScheme := Sub_00544030(S, tsSingle);
    if N.Sub_00895F6C(S, 'TileType') then
      T.FTileType := Sub_0054416C(S, ttUsual);
    if T.FTileType = ttUsual then
    begin
      T.FXOffset := 0.001953125;
      T.FYOffset := 0.00390625;
    end
    else
    begin
      T.FXOffset := 0.00390625;
      T.FYOffset := 0.00390625;
    end;
    T.FXOffset := N.Sub_00896B1C('TileXOffset', T.FXOffset);
    T.FYOffset := N.Sub_00896B1C('TileYOffset', T.FYOffset);
    T.FTileSize := N.Sub_00896A8C('TileSize', 64);
    case T.FTileScheme of
      tsSingle:
        case T.FTileType of
          ttUsual: begin A := 4; B := 4; end;
          ttExtended: begin A := 8; B := 4; end;
        end;
      tsDouble: begin A := 8; B := 8; end;
    end;
    T.FRows := N.Sub_00896844('Rows', A);
    T.FCols := N.Sub_00896844('Cols', B);
    T.FAlphaRows := N.Sub_00896844('AlphaRows', 8);
    T.FAlphaCols := N.Sub_00896844('AlphaCols', 4);
    T.FAlphaTileSize := N.Sub_00896A8C('AlphaTileSize', 64);
    T.FAngleX := N.Sub_00896B1C('AngleX', T.FAngleX);
    T.FAngleZ := N.Sub_00896B1C('AngleZ', T.FAngleZ);
    if not Merge then
      if Sub_00544470(T) = -1 then
        T.Free;
  end;
  Doc.Free;
end;

{ 0x544924 }
procedure TXTileBlockLibrary.Sub_00544924;
begin
  FMaterialLibContainer.Sub_005433F0;
  if Sub_004C3618(FTileBlocksLibMatFileName) then
    FMaterialLibContainer.Sub_00543A24(FTileBlocksLibMatFileName);
  Sub_005449B8;
end;

{ 0x544950: the native result byte is never written }
function TXTileBlockLibrary.Sub_00544950(const FileName: AnsiString; Merge: Boolean): Boolean;
var
  Stream: TStream;
begin
  Result := False;
  Stream := Sub_004C32FC(FileName, 0, False);
  try
    Sub_00544548(Stream, Merge);
  finally
    Stream.Free;
  end;
  if not Merge then
    Sub_00544924;
end;

{ 0x5449B8: the material of the block's name gives LibMatIndex, its second texture AlphaLibMatIndex; the byte at
  +0C (TileScheme) is overwritten with "has an alpha material" as in the game }
procedure TXTileBlockLibrary.Sub_005449B8;
var
  I: Integer;
  B: TXTileBlock;
  M: TOSWLibMaterial;
begin
  for I := 0 to Count - 1 do
  begin
    B := TXTileBlock(List^[I]);
    if B = nil then Continue;
    M := FMaterialLibContainer.FMaterialLibrary.FMaterials.Sub_004F0D48(B.FTileBlockName);
    if M = nil then Continue;
    B.FLibMatIndex := M.Index;
    if M.Texture2Name <> '' then
    begin
      B.FAlphaLibMatIndex := FMaterialLibContainer.Sub_00543408(M.Texture2Name);
      if B.FAlphaLibMatIndex > -1 then
        B.FTileScheme := TXTileScheme(1)
      else
        B.FTileScheme := TXTileScheme(0);
    end
    else
      B.FTileScheme := TXTileScheme(0);
  end;
end;

{ 0x544A54: the texture images of every material of the container's library, last first }
procedure TXTileBlockLibrary.Sub_00544A54;
var
  I: Integer;
begin
  for I := FMaterialLibContainer.FMaterialLibrary.Materials.Count - 1 downto 0 do
    FMaterialLibContainer.FMaterialLibrary.Materials.Sub_004F0BE4(I).Material.Texture.Sub_004ED22C;
end;

{ 0x544470 }
function TXTileBlockLibrary.Sub_00544470(Block: TXTileBlock): Integer;
begin
  if (Block <> nil) and (Sub_0054449C(Block.FTileBlockName) < 0) then
    Result := Sub_0089DD90(Block)
  else
    Result := -1;
end;

{ 0x54449C }
function TXTileBlockLibrary.Sub_0054449C(const Name: AnsiString): Integer;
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

{ 0x5444E0 }
function TXTileBlockLibrary.Sub_005444E0(Index: Integer): TXTileBlock;
begin
  Result := FNULLTileBlock;
  if (Index < Count) and (Index > -1) then
    Result := TXTileBlock(List^[Index]);
end;

{ 0x5444F8 }
function TXTileBlockLibrary.Sub_005444F8(const Name: AnsiString): TXTileBlock;
var
  I: Integer;
begin
  Result := FNULLTileBlock;
  for I := 0 to Count - 1 do
    if (List^[I] <> nil) and SameText(TXTileBlock(List^[I]).FTileBlockName, Name) then
    begin
      Result := TXTileBlock(List^[I]);
      Break;
    end;
end;

end.
