unit XTerrainData;
{$I oc3.inc}

{ Terrain data of the map: the tile grid (corner tile types, variant, colour), the vertex height grid, the height
  bounds blocks, the cell grid (corner levels, occupied flags, sub-cell material, thresholds), the cliff and water
  object grids, the height texture and the terrain sets / terrain set library of tile blocks and cliff block sets.

  Port of the native unit XTerrainData (code 0x82DAB4 .. 0x832BE4 of decomp\game-g\cossacks.exe). The class
  layouts are those of port\decl\XTerrainData.pas; the element records keep their 24 / 12 / 13 byte layouts
  (Save / Load write and read them byte for byte). Bodies follow the recovered routines and their disassembly;
  routines without a recovered body (Load, Cell, SetCell, the nested painters 0x831410 / 0x831828, the nested
  helpers 0x82FC74 / 0x830B48 / 0x830F34 / 0x8321A4) were written from the disassembly.
  Routines that the game does not name keep their address as name (Sub_<VA>). }

interface

uses
  Classes, SysUtils, Types, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWContext, OSWScene, XTile, XCliff,
  OSWTexture;

type
  TXTerrainSet = class(TObject)
  public
    FSetName: String;                            { 04 }
    FDefaultIndex: Integer;                      { 08 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 0C }
    FTileBlocks: TPersistentObjectList;          { 10 }
    FCliffBlockSets: TPersistentObjectList;      { 14 }
    FNULLTileBlock: TXTileBlock;                 { 18 }
    FNULLCliffBlockSet: TObject;                 { 1C TXCliffBlockSet }
  public
    constructor Create;                                                  { 0x82E1CC }
    destructor Destroy; override;                                        { 0x82E244 }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);            { 0x82E284 }
    procedure SetDefaultIndex(Value: Integer);                           { 0x82E2C8 }
    function Sub_0082E2F4(Index: Integer): TXTileBlock;                  { tile block (NULL block if none) }
    procedure Sub_0082E32C(Index: Integer; Value: TXTileBlock);         { put tile block }
    function Sub_0082E360(Index: Integer): TObject;                      { cliff block set (TXCliffBlockSet) }
    procedure Sub_0082E3AC(Index: Integer; Value: TObject);             { put cliff block set }
    function Sub_0082E3DC: Integer;                                      { count }
    function GetDefaultTileBlock: TXTileBlock;                           { 0x82E3E4 }
    function GetDefaultCliffBlockSet: TObject;                           { 0x82E3FC }
    procedure Sub_0082E414;                                              { validate the default index }
    function Sub_0082E438(const Name: AnsiString): Integer;              { index of a tile block by name }
    function Sub_0082E480(Tile: TXTileBlock; Cliff: TObject): Integer;   { add a tile block / cliff set pair }
    property SetName: String read FSetName write FSetName;
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property Count: Integer read Sub_0082E3DC;
    property NULLTileBlock: TXTileBlock read FNULLTileBlock write FNULLTileBlock;
    property NULLCliffBlockSet: TObject read FNULLCliffBlockSet write FNULLCliffBlockSet;
  end;

  { Grid elements. TTile: 24 bytes (corner tile types, variant, colour); TBlock: 12 bytes (height bounds of a block);
    TCell: 13 packed bytes (corner levels, occupied flags, sub-cell material, variant, threshold, dirty flag).
    The first variant of each record keeps the member names of the declaration layer, the second the roles
    shown by the code. }
  TTile = record
    case Integer of
      0: (Material: Integer;
          Flag: Byte;
          X, Y, Z, W: Single);
      1: (Types: array[0..1, 0..1] of Byte;      { 00 corner tile types, [I and 1, J and 1] }
          Variant: Byte;                          { 04 random variant }
          Pad05: array[0..2] of Byte;             { 05 }
          Color: TVector);                        { 08 }
  end;
  PTile = ^TTile;

  TBlock = record
    MinHeight, MaxHeight: Single;
    Valid: Boolean;
  end;

  TCell = packed record
    case Integer of
      0: (A, B, C: Integer;
          Dirty: Boolean);
      1: (Heights: array[0..1, 0..1] of ShortInt;  { 00 corner levels }
          Occupied: array[0..1, 0..1] of Boolean;  { 04 corner flags (0 / 1) }
          Value: ShortInt;                         { 08 sub-cell material (-1 none) }
          Variant: Byte;                           { 09 random variant }
          ThresholdLow: ShortInt;                  { 0A -1 none }
          ThresholdHigh: ShortInt;                 { 0B }
          Changed: Boolean);                       { 0C }
  end;
  PCell = ^TCell;

  { the brush record handed to the cell painters (32 bytes; game stack frames of 0x8310CC / 0x831C08 / 0x831E10) }
  TXTerrainPaint = packed record
    X: Integer;                                  { 00 node X (two nodes per cell) }
    Y: Integer;                                  { 04 node Y }
    Radius: Byte;                                { 08 }
    Round: Boolean;                              { 09 }
    Value: SmallInt;                             { 0A sub-cell material / tile }
    Mode: Byte;                                  { 0C step index (Steps[]) }
    Pad0D: array[0..2] of Byte;                  { 0D }
    SlopeX: Single;                              { 10 slope limits of the tile painter }
    SlopeZ: Single;                              { 14 }
    Kind: Byte;                                  { 18 0 tile, 1 level, 2 threshold }
    Pad19: Byte;                                 { 19 }
    Height: SmallInt;                            { 1A target level / tile }
    Height2: SmallInt;                           { 1C }
    Pad1E: Word;                                 { 1E }
  end;

  { the 11-byte descriptor initialized by Sub_0082DFA0 }
  TXTerrainTileDesc = packed record
    W0, W2, W4: Word;
    B6, B7, B8, B9, B10: Byte;
  end;

  { the (Sender, X, Y) notification of the tile / height / cell setters (sub_0083276C); type name descriptive }
  TXTerrainDataChangeEvent = procedure(Sender: TObject; X, Y: Integer) of object;

  TXTerrainData = class(TObject)
  public
    FWidth: Integer;                                 { 04 }
    FHeight: Integer;                                { 08 }
    FBlockSize: Integer;                             { 0C }
    FTag: Integer;                                   { 10 layout-only: no installed routine reads or writes it }
    FTiles: array of array of TTile;                 { 14 }
    FHeights: array of array of Single;              { 18 }
    FBlocks: array of array of TBlock;               { 1C }
    FCells: array of array of TCell;                 { 20 }
    FMinHeight: Single;                              { 24 }
    FMaxHeight: Single;                              { 28 }
    FHeightRangeValid: Boolean;                      { 2C }
    FCliffs: array of array of TOSWProxyObject;      { 30 TXCliffProxy }
    FWaters: array of array of TOSWBaseSceneObject;  { 34 TXWaterProxy }
    FOnReset: TNotifyEvent;                          { 38 }
    FOnChange: TXTerrainDataChangeEvent;             { 40 }
    FTextureData: Pointer;                           { 48 }
    FTextureChanged: Boolean;                        { 4C }
    FTextureTarget: Cardinal;                        { 50 }
    FTextureMode: Byte;                              { 54 }
    FTextureHandle: TOSWTextureHandle;               { 58 }
    FTextureWidth: Integer;                          { 5C }
    FTextureHeight: Integer;                         { 60 }
    FTextureDataSize: Integer;                       { 64 }
  public
    constructor Create;                                                    { 0x82E998 }
    destructor Destroy; override;                                          { 0x82EA30 }
    function Sub_0082EB00(X, Y: Integer): Boolean;                         { centred bounds }
    function Sub_0082EB4C(X, Y: Integer): Boolean;                         { node bounds (2 per cell) }
    function Sub_0082EB88(X, Y: Integer): Boolean;                         { cell bounds }
    function Sub_0082EBC0(X, Y: Integer): TVector;                         { tile colour }
    procedure Sub_0082EC0C(X, Y: Integer; const Color: TVector);         { set tile colour }
    function Sub_0082EC5C(X, Y: Integer): TTile; overload;                 { tile }
    procedure Sub_0082EC5C(X, Y: Integer; out Tile: TTile); overload;
    procedure Sub_0082ECAC(X, Y: Integer; const Tile: TTile);             { set tile }
    function Sub_0082ED00(X, Y: Integer): TCell;                           { cell }
    procedure Sub_0082ED4C(X, Y: Integer; const Cell: TCell);             { set cell }
    function Sub_0082EDCC(X, Y: Integer): Single;                          { vertex height }
    procedure Sub_0082EE04(X, Y: Integer; Value: Single);                 { set vertex height }
    function Sub_0082EE7C(X, Y: Integer): Single;                          { block minimum }
    function Sub_0082EEE4(X, Y: Integer): Single;                          { block maximum }
    procedure Sub_0082EF4C(X, Y: Integer);                                { refresh a block }
    function Sub_0082F060: Single;                                         { minimum height }
    function Sub_0082F114: Single;                                         { maximum height }
    function Sub_0082F1C8(X, Y: Integer): TOSWProxyObject;                 { cliff }
    procedure Sub_0082F1EC(X, Y: Integer; Value: TOSWProxyObject);
    function Sub_0082F214(X, Y: Integer): TOSWBaseSceneObject;             { water }
    procedure Sub_0082F238(X, Y: Integer; Value: TOSWBaseSceneObject);
    procedure Sub_0082F260(Value: Byte);                                   { reset the tiles }
    procedure Sub_0082F2F8(Value: Byte);                                   { reset the cells }
    procedure Sub_0082F3F8(Value: Single);                                 { fill the heights }
    procedure Sub_0082F490;                                                { clear the cliff / water grids }
    procedure Sub_0082F4D0(AWidth, AHeight: Integer);                      { set size }
    procedure Sub_0082F5CC;                                                { upload the height texture }
    function Sub_0082F86C: TOSWTextureHandle;                              { height texture }
    procedure Sub_0082F87C(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);  { raise }
    procedure Sub_0082F89C(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);  { lower }
    function Sub_0082F8C4(X, Y: Integer; H: Single): Boolean;              { height allowed (always) }
    procedure Sub_0082F8D0(X, Y: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); { pick / plateau }
    function Sub_0082FAB8(X, Y: Integer): Single;                          { sampled vertex height }
    procedure Sub_0082FD6C(X, Y: Integer; Round: Boolean; Radius: Byte);  { smooth }
    procedure Sub_0082FE94(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);  { add height }
    procedure Sub_008300D4(X, Y: Integer; Round: Boolean; Radius: Byte; Amount: Single); { random height }
    procedure Sub_008302B0(Stream: TStream; Legacy: Boolean);              { load }
    procedure Sub_008305A0(Stream: TStream);                               { save }
    function Sub_0083068C(X, Y: Integer): ShortInt;                        { lowest level around a node }
    procedure Sub_00830754(X, Y: Integer; var T: Byte);                    { material under a cliff }
    function Sub_00830818(X, Y: Integer): ShortInt;                        { sub-cell material }
    procedure Sub_008308E8(X, Y: Integer);                                 { clamp the vertices of a cell }
    function Sub_008309BC(X, Y: Integer; Radius: Byte): Boolean;           { slopes valid around a node }
    function Sub_00830A8C(X, Y: Integer; S1: Byte; S2: ShortInt): Boolean;
    function Sub_00830B74(X1, Y1, X2, Y2: Integer): Boolean;
    procedure Sub_00830BF8(X, Y: Integer);                                 { drop an invalid threshold }
    procedure Sub_00830C68(X, Y: Integer; Value: Byte; Delta: ShortInt);  { add level }
    procedure Sub_00830D8C(X, Y: Integer; Value: Byte; Level: ShortInt); { set level }
    procedure Sub_00830E78(X, Y: Integer; Low, High: ShortInt);           { set threshold }
    procedure Sub_00830FCC(const P: TXTerrainPaint; K: Byte; Radius: Integer);
    procedure Sub_008310CC(X, Y: Integer; P: ShortInt; var Res: Byte);
    procedure Sub_008312D0(const P: TXTerrainPaint; var Res: Byte);
    procedure Sub_0083171C(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte; const Color: TVector;
      Soft: Boolean; Exponent: Single);                                    { paint tile colours }
    procedure Sub_00831AC8(const P: TXTerrainPaint; var Res: Byte);       { paint tile types }
    procedure Sub_00831C08(const P: TXTerrainPaint; var Res: Byte);       { paint levels }
    procedure Sub_00831E10(const P: TXTerrainPaint; var Res: Byte);       { paint thresholds }
    function Sub_00831FD8(X, Y: Integer; var A, B: TPoint): Boolean;       { split cell }
    procedure Sub_00832264(const P: TXTerrainPaint; var Res: Byte);       { mark occupied corners }
    procedure Sub_008326B8(X, Y: Integer; Value: Byte);                    { set corner tile type }
    procedure Sub_00832758;                                                { notify reset }
    procedure Sub_0083276C(X, Y: Integer);                                 { notify change }
    function Sub_00832784(X, Y: Integer): Byte;                            { adjacent mark }
    function Sub_008328C0(X, Y, Step: Integer): Single;                    { slope along X (degrees) }
    function Sub_00832A2C(X, Y, Step: Integer): Single;                    { slope along Y (degrees) }
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property BlockSize: Integer read FBlockSize write FBlockSize;
    property TextureMode: Byte read FTextureMode write FTextureMode;
    property TextureChanged: Boolean read FTextureChanged write FTextureChanged;
    property OnReset: TNotifyEvent read FOnReset write FOnReset;
    property OnChange: TXTerrainDataChangeEvent read FOnChange write FOnChange;
  end;

type
  TXTerrainSetLibrary = class(TPersistentObjectList)
  public
    FTileBlockLibrary: TXTileBlockLibrary;       { 1C }
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary; { 20 }
    FDefaultIndex: Integer;                      { 24 }
    FNULLTerrainSet: TXTerrainSet;               { 28 }
  public
    constructor Create; override;                                          { 0x82E4B4 }
    destructor Destroy; override;                                          { 0x82E50C }
    procedure Sub_0082E540;                                                { free all sets }
    procedure SetDefaultIndex(Value: Integer);                             { 0x82E570 }
    function GetDefaultSet: TXTerrainSet;                                  { 0x82E594 }
    procedure Sub_0082E5A0;                                                { create the NULL set }
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary);              { 0x82E5DC }
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);      { 0x82E5E8 }
    function Sub_0082E5F4(ASet: TXTerrainSet): Integer;                    { add a set (unique name) }
    function Sub_0082E628(Index: Integer): TXTerrainSet;                   { set (NULL set if none) }
    function Sub_0082E650(const Name: AnsiString): TXTerrainSet;           { set by name }
    function Sub_0082E698(const Name: AnsiString): Integer;                { index by name }
    function Sub_0082E6D8(Item: TObject): Integer;                         { index of }
    procedure Sub_0082E6E0(Stream: TStream);                               { load from stream }
    procedure Sub_0082E948(const FileName: AnsiString);                    { load from file }
  published
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write SetCliffBlockSetLibrary;
    property NULLTerrainSet: TXTerrainSet read FNULLTerrainSet;
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property DefaultSet: TXTerrainSet read GetDefaultSet;
  end;

const
  { 0x8FA728: the map size names (finalized by the unit, 13 strings) }
  G008FA728: array[0..12] of AnsiString = ('1024', '768', '512', '384', '320', '256', '224', '192', '160',
    '128', '96', '64', '32');

function Sub_0082DAB4(Block: TXTileBlock; ASet: TXTerrainSet): Boolean;
procedure Sub_0082DB18(Lib: TOSWMaterialLibrary; ASet: TXTerrainSet; Blocks: TPersistentObjectList);
procedure Sub_0082DFA0(var D: TXTerrainTileDesc);
function Sub_0082DFC8(Radius: Byte): Integer;
procedure Sub_0082DFF4(Index: Integer; Radius: Byte; var First, Last: Integer);
function Sub_0082E02C(Index: Integer): Single;
function Sub_0082E064(Value, Min, Max: Integer): Boolean;
procedure Sub_0082E078(var C: TCell);
function Sub_0082E0B0(const C: TCell): Boolean;
function Sub_0082E0C4(const C: TCell): ShortInt;
function Sub_0082E0CC(const C: TCell): ShortInt;
function Sub_0082E10C(const C: TCell): ShortInt;
function Sub_0082E14C(const C: TCell): Boolean;
function Sub_0082E170(const C: TCell; Offset: ShortInt): Byte;
function Sub_0082E1AC(const C: TCell; Value: Byte): Integer;
{ PORT: the byte of the height texture that 0x82F5CC writes for the texel (I, J), or -1 when it lies past the end of
  the TW * TH buffer (see there) }
function PortHeightTexel(I, J, TW, TH: Integer): Integer;
{ PORT: the bytes the driver reads from the height texture's buffer at its upload (see there) }
function PortHeightUploadBytes(TW, TH: Integer): Integer;

implementation

uses
  D7Compare, Math, OC3Random, OSWOpenGL, OSWGeometry, OSWVectorLists, OSWSerializer, OSWApplicationFileIO, XMath,
  XTerrainDataLite;

type
  PByteArray8 = ^TByteArray8;
  TByteArray8 = array[0..MaxInt div 2] of Byte;

const
  { 0x8FA718: level steps indexed by a step index; 0x8FA720: step index of a sign (-2 .. 2) }
  Steps: array[0..4] of ShortInt = (-2, -1, 0, 1, 2);
  StepIndex: array[-2..2] of Byte = (0, 1, 2, 3, 4);

  { data of other units read by the image, used by value }
  XVector: TAffineVector = (1, 0, 0);                          { 0x8F4A68 OSWGeometry }
  NullHmgVector: TVector = (0, 0, 0, 0);                       { 0x8F4B04 OSWGeometry }
  XYZWHmgVector: TVector = (1, 1, 1, 1);                       { 0x8F4AF4 OSWGeometry }
  { 0x8F6164: the default tile (types 0, variant 0, colour white) }
  DefaultTile: TTile = (Material: 0; Flag: 0; X: 1; Y: 1; Z: 1; W: 1);
  { 0x8FAB6C: the default cell (levels 0, flags 0, material 0, threshold low -1, high 0) }
  DefaultCell: TCell = (A: 0; B: 0; C: $00FF0000; Dirty: False);

{ OSWGeometry rounding helpers of the image (Single argument): 0x4A6A5C Round, 0x4A698C Trunc, 0x4A6AA0 Floor,
  0x4A6A6C Ceil (not a ceiling above zero: 2.5 gives 2), 0x4A6AF8 Sign }

function RoundS(V: Single): Integer;
begin
  Result := OSWGeometry.Sub_004A6A5C(V);
end;

function TruncS(V: Single): Integer;
begin
  Result := OSWGeometry.Sub_004A698C(V);
end;

function FloorS(V: Single): Integer;
begin
  Result := OSWGeometry.Sub_004A6AA0(V);
end;

function CeilS(V: Single): Integer;
begin
  Result := OSWGeometry.Sub_004A6A6C(V);
end;

function SignS(V: Single): Integer;
begin
  if V < 0 then
    Result := -1
  else if V > 0 then
    Result := 1
  else
    Result := 0;
end;

{ 0x89A218: the smallest power of two >= Value (1 for Value <= 1) }
function NextPow2(Value: Integer): Integer;
begin
  Result := 1;
  while Value > Result do
    Result := Result + Result;
end;

{ --- unit routines --- }

{ 0x82DAB4: True if a tile block of the set has the name of Block }
function Sub_0082DAB4(Block: TXTileBlock; ASet: TXTerrainSet): Boolean;
var
  I, N: Integer;
begin
  Result := False;
  if Block <> nil then
  begin
    N := ASet.Sub_0082E3DC;
    for I := 0 to N - 1 do
      if ASet.Sub_0082E2F4(I) <> nil then
        if ASet.Sub_0082E2F4(I).TileBlockName = Block.TileBlockName then
        begin
          Result := True;
          Break;
        end;
  end;
end;

{ 0x82DB18: compacts the material library Lib to the materials the tile blocks of ASet and of the list Blocks use,
  renumbering the blocks' material indices. The index taken in the alpha branch of the second loop is the list
  index applied to ASet (as in the game). }
procedure Sub_0082DB18(Lib: TOSWMaterialLibrary; ASet: TXTerrainSet; Blocks: TPersistentObjectList);
var
  Map: array of Integer;
  N, I, J, Cnt: Integer;
  Names: TStringList;
  Used: TIntegerList;
  Tmp: TOSWMaterialLibrary;
  T: TXTileBlock;
  S: String;
begin
  if (Lib = nil) or (ASet = nil) then
    Exit;
  SetLength(Map, Lib.Materials.Count + 1);
  Cnt := Lib.Materials.Count;
  for I := 0 to Cnt - 1 do
    Map[I] := -1;
  N := 0;
  Names := TStringList.Create;
  Used := TIntegerList.Create;
  Cnt := ASet.Sub_0082E3DC;
  for I := 0 to Cnt - 1 do
    if ASet.Sub_0082E2F4(I) <> nil then
      case Ord(ASet.Sub_0082E2F4(I).TileScheme) of
        0:
          begin
            J := ASet.Sub_0082E2F4(I).LibMatIndex;
            if J < Lib.Materials.Count then
            begin
              Used.Sub_004AA56C(J);
              Names.Add(Lib.Materials.Items[J].Name);
              ASet.Sub_0082E2F4(I).LibMatIndex := N;
              Inc(N);
            end;
          end;
        1:
          begin
            J := ASet.Sub_0082E2F4(I).AlphaLibMatIndex;
            if J < Lib.Materials.Count then
            begin
              if Map[J] = -1 then
              begin
                Used.Sub_004AA56C(J);
                Names.Add(Lib.Materials.Items[J].Name);
                Map[J] := N;
                Inc(N);
              end;
              ASet.Sub_0082E2F4(I).AlphaLibMatIndex := Map[J];
              J := ASet.Sub_0082E2F4(I).LibMatIndex;
              if J < Lib.Materials.Count then
              begin
                Used.Sub_004AA56C(J);
                Names.Add(Lib.Materials.Items[J].Name);
                ASet.Sub_0082E2F4(I).LibMatIndex := N;
                Inc(N);
              end;
            end;
          end;
      end;
  Cnt := Blocks.Count;
  for I := 0 to Cnt - 1 do
    if Blocks.List^[I] <> nil then
      if not Sub_0082DAB4(TXTileBlock(Blocks.List^[I]), ASet) then
      begin
        T := TXTileBlock(Blocks.List^[I]);
        case Ord(T.TileScheme) of
          0:
            begin
              J := T.LibMatIndex;
              if J < Lib.Materials.Count then
              begin
                Used.Sub_004AA56C(J);
                TXTileBlock(Blocks.List^[I]).LibMatIndex := N;
                Names.Add(Lib.Materials.Items[J].Name);
                Inc(N);
              end;
            end;
          1:
            begin
              J := T.AlphaLibMatIndex;
              if J < Lib.Materials.Count then
              begin
                if Map[J] = -1 then
                begin
                  Used.Sub_004AA56C(J);
                  TXTileBlock(Blocks.List^[I]).AlphaLibMatIndex := N;
                  Names.Add(Lib.Materials.Items[J].Name);
                  Map[J] := N;
                  Inc(N);
                end;
                ASet.Sub_0082E2F4(I).AlphaLibMatIndex := Map[J];
                J := TXTileBlock(Blocks.List^[I]).LibMatIndex;
                if J < Lib.Materials.Count then
                begin
                  Used.Sub_004AA56C(J);
                  TXTileBlock(Blocks.List^[I]).LibMatIndex := N;
                  Names.Add(Lib.Materials.Items[J].Name);
                  Inc(N);
                end;
              end;
            end;
        end;
      end;
  Tmp := TOSWMaterialLibrary.Create(Lib);
  Tmp.Materials := Lib.Materials;
  Cnt := Used.Count;
  for I := 0 to Cnt - 1 do
    if I < Lib.Materials.Count then
      if Used.Sub_004AA618(I) < Tmp.Materials.Count then
        Lib.Materials.Items[I] := Tmp.Materials.Items[Used.Sub_004AA618(I)];
  Tmp.Materials.Clear;
  Tmp.Free;
  Cnt := Used.Count;
  for I := 0 to Cnt - 1 do
    if I < Lib.Materials.Count then
    begin
      S := Names[I];
      Lib.Materials.Items[I].Name := S;
    end;
  Names.Free;
  Used.Free;
  Map := nil;
end;

{ 0x82DFA0 }
procedure Sub_0082DFA0(var D: TXTerrainTileDesc);
begin
  D.W0 := $FFFF;
  D.W2 := $FFFF;
  D.W4 := $FFFF;
  D.B6 := 0;
  D.B7 := 2;
  D.B8 := 0;
  D.B9 := 0;
  D.B10 := 0;
end;

{ 0x82DFC8: brush span of a radius }
function Sub_0082DFC8(Radius: Byte): Integer;
begin
  Result := CeilS(Radius / 2) * 2 + 1;
end;

{ 0x82DFF4: node span around Index }
procedure Sub_0082DFF4(Index: Integer; Radius: Byte; var First, Last: Integer);
var
  R: Integer;
begin
  R := Sub_0082DFC8(Radius);
  if Index and 1 <> 0 then
  begin
    First := -(R - 1);
    Last := R;
  end
  else
  begin
    First := -R;
    Last := R - 1;
  end;
end;

{ 0x82E02C: centre of a node }
function Sub_0082E02C(Index: Integer): Single;
var
  First, Last: Integer;
begin
  Sub_0082DFF4(Index, 0, First, Last);
  Result := Index + (First + Last);
end;

{ 0x82E064 }
function Sub_0082E064(Value, Min, Max: Integer): Boolean;
begin
  if (Max < Min) or (Value < Min) or (Max < Value) then
    Result := False
  else
    Result := True;
end;

{ 0x82E078: lowers the corner levels to their minimum }
procedure Sub_0082E078(var C: TCell);
var
  N: ShortInt;
  I, J: Integer;
begin
  N := Sub_0082E10C(C);
  if Abs(N) > 0 then
    for I := 0 to 1 do
      for J := 0 to 1 do
        C.Heights[I, J] := ShortInt(C.Heights[I, J] - N);
end;

{ 0x82E0B0: flat (highest level 0) }
function Sub_0082E0B0(const C: TCell): Boolean;
begin
  Result := Sub_0082E0CC(C) = 0;
end;

{ 0x82E0C4 }
function Sub_0082E0C4(const C: TCell): ShortInt;
begin
  Result := Sub_0082E10C(C);
end;

{ 0x82E0CC: highest corner level }
function Sub_0082E0CC(const C: TCell): ShortInt;
var
  I, J: Integer;
begin
  Result := C.Heights[0, 0];
  for I := 0 to 1 do
    for J := 0 to 1 do
      Result := ShortInt(Math.Max(Integer(Result), Integer(C.Heights[I, J])));
end;

{ 0x82E10C: lowest corner level }
function Sub_0082E10C(const C: TCell): ShortInt;
var
  I, J: Integer;
begin
  Result := C.Heights[0, 0];
  for I := 0 to 1 do
    for J := 0 to 1 do
      Result := ShortInt(Math.Min(Integer(Result), Integer(C.Heights[I, J])));
end;

{ 0x82E14C }
function Sub_0082E14C(const C: TCell): Boolean;
begin
  Result := Sub_0082E0CC(C) - Sub_0082E10C(C) <= 2;
end;

{ 0x82E170: number of corners at the lowest level + Offset }
function Sub_0082E170(const C: TCell; Offset: ShortInt): Byte;
var
  L: ShortInt;
begin
  Result := 0;
  L := ShortInt(Offset + Sub_0082E10C(C));
  if L = C.Heights[0, 0] then Inc(Result);
  if L = C.Heights[0, 1] then Inc(Result);
  if L = C.Heights[1, 0] then Inc(Result);
  if L = C.Heights[1, 1] then Inc(Result);
end;

{ 0x82E1AC: number of corner flags equal to Value }
function Sub_0082E1AC(const C: TCell; Value: Byte): Integer;
begin
  Result := 0;
  if Byte(C.Occupied[0, 0]) = Value then Inc(Result);
  if Byte(C.Occupied[0, 1]) = Value then Inc(Result);
  if Byte(C.Occupied[1, 0]) = Value then Inc(Result);
  if Byte(C.Occupied[1, 1]) = Value then Inc(Result);
end;

{ --- TXTerrainSet --- }

constructor TXTerrainSet.Create;
begin
  FSetName := '';
  FDefaultIndex := 0;
  FNULLTileBlock := nil;
  FNULLCliffBlockSet := nil;
  FTileBlocks := TPersistentObjectList.Create;
  FTileBlocks.OwnsItems := False;
  FCliffBlockSets := TPersistentObjectList.Create;
  FCliffBlockSets.OwnsItems := False;
  inherited Create;
end;

destructor TXTerrainSet.Destroy;
begin
  FTileBlocks.Free;
  FTileBlocks := nil;
  FCliffBlockSets.Free;
  FCliffBlockSets := nil;
  inherited Destroy;
end;

procedure TXTerrainSet.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I, N: Integer;
begin
  FMaterialLibrary := Value;
  N := Sub_0082E3DC;
  for I := 0 to N - 1 do
    if Sub_0082E360(I) <> nil then
      TXCliffBlockSet(Sub_0082E360(I)).SetMaterialLibrary(Value);
end;

procedure TXTerrainSet.SetDefaultIndex(Value: Integer);
begin
  Sub_0082E414;
  if Sub_0082E064(Value, 0, Sub_0082E3DC - 1) then
    FDefaultIndex := Value;
end;

function TXTerrainSet.Sub_0082E2F4(Index: Integer): TXTileBlock;
begin
  if Sub_0082E064(Index, 0, Sub_0082E3DC - 1) then
  begin
    Result := TXTileBlock(FTileBlocks.Sub_0089DF30(Index));
    if Result = nil then
      Result := FNULLTileBlock;
  end
  else
    Result := FNULLTileBlock;
end;

procedure TXTerrainSet.Sub_0082E32C(Index: Integer; Value: TXTileBlock);
begin
  if Value <> nil then
    if Sub_0082E064(Index, 0, Sub_0082E3DC - 1) then
      FTileBlocks.Sub_0089E030(Index, Value);
end;

function TXTerrainSet.Sub_0082E360(Index: Integer): TObject;
begin
  if Sub_0082E064(Index, 0, Sub_0082E3DC - 1) then
  begin
    Result := FCliffBlockSets.Sub_0089DF30(Index);
    if Result = nil then
      Result := FNULLCliffBlockSet;
    if not TXCliffBlockSet(Result).Loaded then          { +$3B4 }
      TXCliffBlockSet(Result).Sub_0085014C;
  end
  else
    Result := FNULLCliffBlockSet;
end;

procedure TXTerrainSet.Sub_0082E3AC(Index: Integer; Value: TObject);
begin
  if Sub_0082E064(Index, 0, Sub_0082E3DC - 1) then
    FCliffBlockSets.Sub_0089E030(Index, Value);
end;

function TXTerrainSet.Sub_0082E3DC: Integer;
begin
  Result := FTileBlocks.Count;
end;

function TXTerrainSet.GetDefaultTileBlock: TXTileBlock;
begin
  Sub_0082E414;
  Result := Sub_0082E2F4(FDefaultIndex);
end;

function TXTerrainSet.GetDefaultCliffBlockSet: TObject;
begin
  Sub_0082E414;
  Result := Sub_0082E360(FDefaultIndex);
end;

procedure TXTerrainSet.Sub_0082E414;
begin
  if not Sub_0082E064(FDefaultIndex, 0, Sub_0082E3DC - 1) then
    FDefaultIndex := -1;
end;

function TXTerrainSet.Sub_0082E438(const Name: AnsiString): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := FTileBlocks.Count;
  for I := 0 to N - 1 do
    if TXTileBlock(FTileBlocks.List^[I]).TileBlockName = Name then
    begin
      Result := I;
      Break;
    end;
end;

function TXTerrainSet.Sub_0082E480(Tile: TXTileBlock; Cliff: TObject): Integer;
begin
  Result := -1;
  if Tile <> nil then
  begin
    FTileBlocks.Sub_0089DD90(Tile);
    FCliffBlockSets.Sub_0089DD90(Cliff);
    Result := FTileBlocks.Sub_0089DF38(Tile);
  end;
end;

{ --- TXTerrainSetLibrary --- }

constructor TXTerrainSetLibrary.Create;
begin
  inherited Create;
  FDefaultIndex := -1;
  SetTileBlockLibrary(nil);
  SetCliffBlockSetLibrary(nil);
  FNULLTerrainSet := nil;
  OwnsItems := False;
end;

destructor TXTerrainSetLibrary.Destroy;
begin
  FNULLTerrainSet.Free;
  Sub_0082E540;
  inherited Destroy;
end;

procedure TXTerrainSetLibrary.Sub_0082E540;
var
  I: Integer;
  O: TObject;
begin
  I := Count - 1;
  while I >= 0 do
  begin
    O := List^[I];
    Sub_0089DE54(I);
    O.Destroy;
    Dec(I);
  end;
end;

procedure TXTerrainSetLibrary.SetDefaultIndex(Value: Integer);
begin
  FDefaultIndex := Value;
  if not Sub_0082E064(Value, 0, Count - 1) then
    FDefaultIndex := -1;
end;

function TXTerrainSetLibrary.GetDefaultSet: TXTerrainSet;
begin
  Result := Sub_0082E628(FDefaultIndex);
end;

procedure TXTerrainSetLibrary.Sub_0082E5A0;
var
  S: TXTerrainSet;
begin
  if (FNULLTerrainSet = nil) and (FTileBlockLibrary <> nil) and (FCliffBlockSetLibrary <> nil) then
  begin
    S := TXTerrainSet.Create;
    FNULLTerrainSet := S;
    S.FNULLTileBlock := FTileBlockLibrary.NULLTileBlock;
    S.FNULLCliffBlockSet := FCliffBlockSetLibrary.NULLCliffBlockSet;
  end;
end;

procedure TXTerrainSetLibrary.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
  FTileBlockLibrary := Value;
  Sub_0082E5A0;
end;

procedure TXTerrainSetLibrary.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);
begin
  FCliffBlockSetLibrary := Value;
  Sub_0082E5A0;
end;

function TXTerrainSetLibrary.Sub_0082E5F4(ASet: TXTerrainSet): Integer;
begin
  Result := -1; // PORT: undefined in the game (EDI) when nothing is added; callers ignore it
  if ASet <> nil then
    if Sub_0082E698(ASet.FSetName) < 0 then
    begin
      Sub_0089DD90(ASet);
      Result := Sub_0082E6D8(ASet);
    end;
end;

function TXTerrainSetLibrary.Sub_0082E628(Index: Integer): TXTerrainSet;
begin
  if Sub_0082E064(Index, 0, Count - 1) then
    Result := TXTerrainSet(List^[Index])
  else
    Result := FNULLTerrainSet;
end;

function TXTerrainSetLibrary.Sub_0082E650(const Name: AnsiString): TXTerrainSet;
var
  I, N: Integer;
  S: TXTerrainSet;
begin
  Result := FNULLTerrainSet;
  N := Count;
  for I := 0 to N - 1 do
  begin
    S := TXTerrainSet(List^[I]);
    if S.FSetName = Name then
    begin
      Result := S;
      Break;
    end;
  end;
end;

function TXTerrainSetLibrary.Sub_0082E698(const Name: AnsiString): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := Count;
  for I := 0 to N - 1 do
    if TXTerrainSet(List^[I]).FSetName = Name then
    begin
      Result := I;
      Break;
    end;
end;

function TXTerrainSetLibrary.Sub_0082E6D8(Item: TObject): Integer;
begin
  Result := Sub_0089DF38(Item);
end;

procedure TXTerrainSetLibrary.Sub_0082E6E0(Stream: TStream);
var
  Parser: TOSWParserEx;
  Item, Blocks, E: TOSWParserStruct;
  I, J, NI, NJ, Idx: Integer;
  S, S2: AnsiString;
  TS: TXTerrainSet;
begin
  S := '';
  S2 := '';
  Sub_0082E540;
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  NI := Parser.Sub_0089909C;
  for I := 0 to NI - 1 do
  begin
    Item := Parser.Sub_008990A4(I);
    if Item.Sub_00895F6C(S2, 'SetName') then
    begin
      S := S2;
      if Sub_0082E698(S) + 1 <= 0 then
      begin
        TS := TXTerrainSet.Create;
        TS.FSetName := S;
        TS.FNULLTileBlock := FTileBlockLibrary.NULLTileBlock;
        TS.FNULLCliffBlockSet := FCliffBlockSetLibrary.NULLCliffBlockSet;
        Blocks := Item.Sub_008959F8('blocks');
        if Blocks <> nil then
        begin
          NJ := Blocks.Sub_008959B0;
          for J := 0 to NJ - 1 do
          begin
            E := Blocks.Sub_00895D5C(J);
            Idx := TS.Sub_0082E480(FTileBlockLibrary.NULLTileBlock, FCliffBlockSetLibrary.NULLCliffBlockSet);
            if Idx >= 0 then
            begin
              if E.Sub_00895F6C(S2, 'TileBlock') then
                TS.Sub_0082E32C(Idx, FTileBlockLibrary.Sub_005444F8(S2));
              if E.Sub_00895F6C(S2, 'CliffBlockSet') then
                TS.Sub_0082E3AC(Idx, FCliffBlockSetLibrary.Sub_0085127C(S2));
            end;
          end;
        end;
        Idx := -1;
        Item.Sub_00895E58(Idx, 'DefaultIndex');
        TS.SetDefaultIndex(Idx);
        Sub_0082E5F4(TS);
      end;
    end;
  end;
  Parser.Free;
  SetDefaultIndex(0);
end;

procedure TXTerrainSetLibrary.Sub_0082E948(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, 0, False);
  try
    Sub_0082E6E0(Stream);
  finally
    Stream.Free;
  end;
end;

{ --- TXTerrainData --- }

constructor TXTerrainData.Create;
begin
  inherited Create;
  FWidth := 0;
  FHeight := 0;
  FBlockSize := 8;
  FOnReset := nil;
  FOnChange := nil;
  FMinHeight := 0;
  FMaxHeight := 0;
  FHeightRangeValid := False;
  FTextureDataSize := 0;
  FTextureWidth := 0;
  FTextureHeight := 0;
  FTextureData := nil;
  FTextureChanged := True;
  FTextureHandle := TOSWTextureHandle.Create;
  FTextureTarget := $DE1;
  FTextureMode := 1;
end;

destructor TXTerrainData.Destroy;
begin
  Sub_00832758;
  SetLength(FTiles, 0);
  SetLength(FHeights, 0);
  SetLength(FBlocks, 0);
  SetLength(FCells, 0);
  SetLength(FCliffs, 0);
  SetLength(FWaters, 0);
  FTextureHandle.Free;
  if FTextureData <> nil then
    FreeMem(FTextureData);
  inherited Destroy;
end;

function TXTerrainData.Sub_0082EB00(X, Y: Integer): Boolean;
var
  HW, HH: Integer;
begin
  HW := FWidth div 2;
  HH := FHeight div 2;
  Result := Sub_0050FBA0(X, -HW, HW) and Sub_0050FBA0(Y, -HH, HH);
end;

function TXTerrainData.Sub_0082EB4C(X, Y: Integer): Boolean;
begin
  Result := Sub_0050FBA0(X, 0, FWidth + FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight + FHeight - 1);
end;

function TXTerrainData.Sub_0082EB88(X, Y: Integer): Boolean;
begin
  Result := Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1);
end;

function TXTerrainData.Sub_0082EBC0(X, Y: Integer): TVector;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FTiles[X][Y].Color
  else
    Result := DefaultTile.Color;
end;

procedure TXTerrainData.Sub_0082EC0C(X, Y: Integer; const Color: TVector);
var
  C: TVector;
begin
  C := Color;
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
  begin
    FTiles[X][Y].Color := C;
    Sub_0083276C(X, Y);
  end;
end;

function TXTerrainData.Sub_0082EC5C(X, Y: Integer): TTile;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FTiles[X][Y]
  else
    Result := DefaultTile;
end;

procedure TXTerrainData.Sub_0082EC5C(X, Y: Integer; out Tile: TTile);
begin
  Tile := Sub_0082EC5C(X, Y);
end;

procedure TXTerrainData.Sub_0082ECAC(X, Y: Integer; const Tile: TTile);
var
  T: TTile;
begin
  T := Tile;
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
  begin
    FTiles[X][Y] := T;
    Sub_0083276C(X, Y);
  end;
end;

function TXTerrainData.Sub_0082ED00(X, Y: Integer): TCell;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FCells[X][Y]
  else
    Result := DefaultCell;
end;

procedure TXTerrainData.Sub_0082ED4C(X, Y: Integer; const Cell: TCell);
var
  C: TCell;
begin
  C := Cell;
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
  begin
    FCells[X][Y] := C;
    FBlocks[X div FBlockSize][(FHeight - Y) div FBlockSize].Valid := False;
    FHeightRangeValid := False;
    FTextureChanged := True;
    Sub_0083276C(X, Y);
  end;
end;

function TXTerrainData.Sub_0082EDCC(X, Y: Integer): Single;
begin
  if (X > -1) and (X < FWidth + 1) and (Y > -1) and (Y < FHeight + 1) then
    Result := FHeights[X][Y]
  else
    Result := 0;
end;

procedure TXTerrainData.Sub_0082EE04(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < FWidth + 1) and (Y > -1) and (Y < FHeight + 1) then
  begin
    FHeights[X][Y] := Value;
    if High(FBlocks) > 0 then
      FBlocks[X div FBlockSize][Y div FBlockSize].Valid := False;
    FHeightRangeValid := False;
    FTextureChanged := True;
    Sub_0083276C(X, Y);
  end;
end;

function TXTerrainData.Sub_0082EE7C(X, Y: Integer): Single;
begin
  if (X > -1) and (X < FWidth div FBlockSize + 1) and (Y > -1) and (Y < FHeight div FBlockSize + 1) then
  begin
    if not FBlocks[X][Y].Valid then
      Sub_0082EF4C(X, Y);
    Result := FBlocks[X][Y].MinHeight;
  end
  else
    Result := 0;
end;

function TXTerrainData.Sub_0082EEE4(X, Y: Integer): Single;
begin
  if (X > -1) and (X < FWidth div FBlockSize + 1) and (Y > -1) and (Y < FHeight div FBlockSize + 1) then
  begin
    if not FBlocks[X][Y].Valid then
      Sub_0082EF4C(X, Y);
    Result := FBlocks[X][Y].MaxHeight;
  end
  else
    Result := 0;
end;

procedure TXTerrainData.Sub_0082EF4C(X, Y: Integer);
var
  I, J: Integer;
  H: Single;
begin
  FBlocks[X][Y].MinHeight := 3.4E38;
  FBlocks[X][Y].MaxHeight := -3.4E38;
  for I := X * FBlockSize to (X + 1) * FBlockSize do
    for J := Y * FBlockSize to (Y + 1) * FBlockSize do
    begin
      H := Sub_0082EDCC(I, J);
      H := Sub_0082ED00(I, FHeight - J).Heights[0, 0] + H;
      if H < FBlocks[X][Y].MinHeight then
        FBlocks[X][Y].MinHeight := H;
      if H > FBlocks[X][Y].MaxHeight then
        FBlocks[X][Y].MaxHeight := H;
    end;
  FBlocks[X][Y].Valid := True;
end;

function TXTerrainData.Sub_0082F060: Single;
var
  I, J: Integer;
  Lo, Hi: Single;
begin
  if not FHeightRangeValid then
  begin
    FMinHeight := 3.4E38;
    FMaxHeight := -3.4E38;
    for I := 0 to FWidth div FBlockSize do
      for J := 0 to FHeight div FBlockSize do
      begin
        Lo := Sub_0082EE7C(I, J);
        Hi := Sub_0082EEE4(I, J);
        if Lo < FMinHeight then
          FMinHeight := Lo;
        if Hi > FMaxHeight then
          FMaxHeight := Hi;
      end;
    FHeightRangeValid := True;
  end;
  Result := FMinHeight;
end;

function TXTerrainData.Sub_0082F114: Single;
var
  I, J: Integer;
  Lo, Hi: Single;
begin
  if not FHeightRangeValid then
  begin
    FMinHeight := 3.4E38;
    FMaxHeight := -3.4E38;
    for I := 0 to FWidth div FBlockSize do
      for J := 0 to FHeight div FBlockSize do
      begin
        Lo := Sub_0082EE7C(I, J);
        Hi := Sub_0082EEE4(I, J);
        if Lo < FMinHeight then
          FMinHeight := Lo;
        if Hi > FMaxHeight then
          FMaxHeight := Hi;
      end;
    FHeightRangeValid := True;
  end;
  Result := FMaxHeight;
end;

function TXTerrainData.Sub_0082F1C8(X, Y: Integer): TOSWProxyObject;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FCliffs[X][Y]
  else
    Result := nil;
end;

procedure TXTerrainData.Sub_0082F1EC(X, Y: Integer; Value: TOSWProxyObject);
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    FCliffs[X][Y] := Value;
end;

function TXTerrainData.Sub_0082F214(X, Y: Integer): TOSWBaseSceneObject;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FWaters[X][Y]
  else
    Result := nil;
end;

procedure TXTerrainData.Sub_0082F238(X, Y: Integer; Value: TOSWBaseSceneObject);
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    FWaters[X][Y] := Value;
end;

procedure TXTerrainData.Sub_0082F260(Value: Byte);
var
  I, J: Integer;
  T: PTile;
begin
  OC3Random.Randomize;
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      T := @FTiles[I][J];
      T^.Types[0, 0] := Value;
      T^.Types[1, 0] := Value;
      T^.Types[0, 1] := Value;
      T^.Types[1, 1] := Value;
      T^.Variant := Byte(OC3Random.Random(256));
      T^.Color := DefaultTile.Color;
      Sub_0083276C(I, J);
    end;
end;

procedure TXTerrainData.Sub_0082F2F8(Value: Byte);
var
  I, J: Integer;
  C: PCell;
begin
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      C := @FCells[I][J];
      C^.Value := ShortInt(Value);
      C^.Variant := 0;
      C^.Heights[0, 0] := ShortInt(Value);
      C^.Heights[1, 0] := ShortInt(Value);
      C^.Heights[0, 1] := ShortInt(Value);
      C^.Heights[1, 1] := ShortInt(Value);
      C^.ThresholdHigh := -1;
      C^.ThresholdLow := -1;
      C^.Changed := False;
      Sub_0083276C(I, J);
    end;
  if High(FBlocks) > 0 then
    for I := 0 to FWidth div FBlockSize do
      for J := 0 to FHeight div FBlockSize do
        FBlocks[I][J].Valid := False;
  FHeightRangeValid := False;
  FTextureChanged := True;
end;

procedure TXTerrainData.Sub_0082F3F8(Value: Single);
var
  I, J: Integer;
begin
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      Sub_0082EE04(I, J, Value);
  for I := 0 to FWidth div FBlockSize do
    for J := 0 to FHeight div FBlockSize do
      FBlocks[I][J].Valid := False;
  FHeightRangeValid := False;
  FTextureChanged := True;
end;

procedure TXTerrainData.Sub_0082F490;
var
  I, J: Integer;
begin
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      FCliffs[I][J] := nil;
      FWaters[I][J] := nil;
    end;
end;

procedure TXTerrainData.Sub_0082F4D0(AWidth, AHeight: Integer);
begin
  Sub_00832758;
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FTiles, FWidth, FHeight);
  SetLength(FHeights, FWidth + 1, FHeight + 1);
  SetLength(FBlocks, FWidth div FBlockSize + 1, FHeight div FBlockSize + 1);
  SetLength(FCells, FWidth, FHeight);
  SetLength(FCliffs, FWidth, FHeight);
  SetLength(FWaters, FWidth, FHeight);
  Sub_0082F260(0);
  Sub_0082F2F8(0);
  Sub_0082F3F8(0);
  Sub_0082F490;
end;

{ PORT: 0x82F5CC steps the rows of the texture by its height, not by its width: on a texture higher than wide the
  last rows lie past the end of the TW * TH bytes (the original writes there; that went unnoticed in its heap, in the
  port it overwrites other memory). The port writes only the bytes inside the buffer, at the original's places. }
function PortHeightTexel(I, J, TW, TH: Integer): Integer;
begin
  Result := (TH - 1 - J) * TH + I;
  if (Result < 0) or (Result >= TW * TH) then
    Result := -1;
end;

{ PORT: 0x82F5CC uploads the TW x TH bytes as GL_ALPHA with the default unpack alignment of 4: when TW is not a
  multiple of 4 the driver takes each row from a multiple of 4 and reads up to 3 * (TH - 1) bytes past the TW * TH
  bytes of the buffer (the original does the same; the driver reads them, at the upload or later on its own thread,
  and faults when they lie past the end of the heap's memory). The port allocates the bytes the driver reads; the
  texture keeps the original's contents. }
function PortHeightUploadBytes(TW, TH: Integer): Integer;
begin
  Result := TW * TH;
  if (TH > 1) and (((TW + 3) and not 3) * (TH - 1) + TW > Result) then
    Result := ((TW + 3) and not 3) * (TH - 1) + TW;
end;

procedure TXTerrainData.Sub_0082F5CC;
var
  Limit: GLint;
  SX, SY, Lo, Hi, V: Single;
  I, J, K: Integer;
  Existed: Boolean;
begin
  if not FTextureChanged then
    Exit;
  if GL_EXT_texture_rectangle and (FTextureMode <> 1) and (FTextureMode <> 2) and
    ((FTextureMode = 0) or (NextPow2(FWidth) <> FWidth) or (NextPow2(FHeight) <> FHeight)) then
  begin
    FTextureTarget := $84F5;                     { GL_TEXTURE_RECTANGLE }
    FTextureWidth := FWidth;
    FTextureHeight := FHeight;
    glGetIntegerv($84F8, @Limit);                { GL_MAX_RECTANGLE_TEXTURE_SIZE }
  end
  else
  begin
    FTextureTarget := $DE1;                      { GL_TEXTURE_2D }
    if FTextureMode = 2 then
    begin
      FTextureWidth := FWidth;
      FTextureHeight := FHeight;
    end
    else
    begin
      FTextureWidth := NextPow2(FWidth);
      FTextureHeight := NextPow2(FHeight);
    end;
    glGetIntegerv($D33, @Limit);                 { GL_MAX_TEXTURE_SIZE }
  end;
  if FTextureWidth > Limit then
    FTextureWidth := Limit;
  if FTextureHeight > Limit then
    FTextureHeight := Limit;
  if FTextureData = nil then
    GetMem(FTextureData, PortHeightUploadBytes(FTextureWidth, FTextureHeight));
  if FTextureWidth * FTextureHeight <> FTextureDataSize then
  begin
    FTextureDataSize := FTextureWidth * FTextureHeight;
    ReallocMem(FTextureData, PortHeightUploadBytes(FTextureWidth, FTextureHeight));
    if FTextureHandle.Handle <> 0 then
      FTextureHandle.DestroyHandle;
  end;
  SX := FTextureWidth / FWidth;
  SY := FTextureHeight / FHeight;
  Lo := Sub_0082F060;
  Hi := Sub_0082F114;
  for I := 0 to FTextureWidth - 1 do
    for J := 0 to FTextureHeight - 1 do
    begin
      V := FHeights[RoundS(I / SX)][RoundS(J / SY)] - Lo;
      K := PortHeightTexel(I, J, FTextureWidth, FTextureHeight);
      if K >= 0 then
        PByteArray8(FTextureData)^[K] := Byte(RoundS(V / (Hi - Lo) * 255));
    end;
  if FTextureHandle.Handle = 0 then
  begin
    Existed := False;
    FTextureHandle.AllocateHandle;
  end
  else
    Existed := True;
  glBindTexture(FTextureTarget, FTextureHandle.Handle);
  glTexParameteri(FTextureTarget, $2801, $2601); { MIN_FILTER LINEAR }
  glTexParameteri(FTextureTarget, $2800, $2601); { MAG_FILTER LINEAR }
  glTexParameteri(FTextureTarget, $8191, 0);     { GENERATE_MIPMAP off }
  if not Existed then
    glTexImage2D(FTextureTarget, 0, $1906, FTextureWidth, FTextureHeight, 0, $1906, $1401, FTextureData)
  else
    glTexSubImage2D(FTextureTarget, 0, 0, 0, FTextureWidth, FTextureHeight, $1906, $1401, FTextureData);
  FTextureChanged := False;
end;

function TXTerrainData.Sub_0082F86C: TOSWTextureHandle;
begin
  Sub_0082F5CC;
  Result := FTextureHandle;
end;

procedure TXTerrainData.Sub_0082F87C(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  Sub_0082FE94(X, Y, Square, Radius, Delta);
end;

procedure TXTerrainData.Sub_0082F89C(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  Sub_0082FE94(X, Y, Square, Radius, -Delta);
end;

function TXTerrainData.Sub_0082F8C4(X, Y: Integer; H: Single): Boolean;
begin
  Result := True;
end;

{ Apply = False: picks the height under (X, Y) into the shared brush height (global 0x8F617C, also used by
  XTerrainDataLite); Apply = True: sets the heights of the brush to it. }
procedure TXTerrainData.Sub_0082F8D0(X, Y: Integer; Round: Boolean; Radius: Byte; Apply: Boolean);
var
  I, J, PX, PY: Integer;
begin
  if not Apply then
  begin
    if (FWidth div 2 + X > -1) and (FWidth div 2 + X < FWidth + 1) and
      (FHeight div 2 + Y + 1 > 0) and (FHeight div 2 + Y < FHeight + 1) then
      XTerrainDataLite.G008F617C := Sub_0082EDCC(FWidth div 2 + X, FHeight div 2 + Y);
  end
  else
  begin
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if Sub_0082EB00(I, J) then
        begin
          PX := FWidth div 2 + I;
          PY := FHeight div 2 + J;
          if not Round then
            Sub_0082EE04(PX, PY, XTerrainDataLite.G008F617C)
          else if NotTrue(Sqr(X - I) + Sqr(Y - J) > SmallInt(Radius * Radius) + 0.001) then
            Sub_0082EE04(PX, PY, XTerrainDataLite.G008F617C);
        end;
    Inc(Radius);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        Sub_008308E8(FWidth div 2 + I, -J + FHeight div 2);
  end;
end;

function TXTerrainData.Sub_0082FAB8(X, Y: Integer): Single;
var
  T: Extended;
  L: Integer;
begin
  T := Sub_0082ED00(X, FHeight - Y).Heights[0, 0];
  Result := Sub_0082EDCC(X, Y) + T;
  if (X < FWidth) and (Y < FHeight) then
    if Sub_0083068C(X * 2, (FHeight - Y) * 2) = Sub_0082ED00(X, FHeight - Y).Heights[0, 0] then
      if Byte(Sub_0082ED00(X, FHeight - Y).Occupied[0, 0]) = 1 then
      begin
        L := Sub_0083068C(X * 2, (FHeight - Y) * 2);
        if (L = Sub_0082E0CC(Sub_0082ED00(X, FHeight - Y)) - 1) or
          (Sub_0083068C(X * 2, (FHeight - Y) * 2) = Sub_0082E0CC(Sub_0082ED00(X - 1, FHeight - Y)) - 1) or
          (Sub_0083068C(X * 2, (FHeight - Y) * 2) = Sub_0082E0CC(Sub_0082ED00(X, FHeight - Y - 1)) - 1) or
          (Sub_0083068C(X * 2, (FHeight - Y) * 2) = Sub_0082E0CC(Sub_0082ED00(X - 1, FHeight - Y - 1)) - 1) then
          Result := Result + 0.5;
      end;
end;

procedure TXTerrainData.Sub_0082FD6C(X, Y: Integer; Round: Boolean; Radius: Byte);

  { 0x82FC74 }
  procedure SmoothAt(AX, AY: Integer);
  var
    NX, NY: Integer;
    L, R, U, D, C, A, B: Single;
  begin
    NX := FWidth div 2 + AX;
    NY := FHeight div 2 + AY;
    L := Sub_0082FAB8(NX - 1, NY);
    R := Sub_0082FAB8(NX + 1, NY);
    U := Sub_0082FAB8(NX, NY - 1);
    D := Sub_0082FAB8(NX, NY + 1);
    C := Sub_0082FAB8(NX, NY);
    A := (L + R) / 2;
    B := (U + D) / 2;
    Sub_0082EE04(NX, NY, Sub_0082EDCC(NX, NY) + ((A + B) / 2 - C) / 2);
  end;

var
  I, J: Integer;
begin
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if Sub_0082EB00(I, J) then
        if not Round then
          SmoothAt(I, J)
        else if NotTrue(Sqr(X - I) + Sqr(Y - J) > SmallInt(Radius * Radius) + 0.001) then
          SmoothAt(I, J);
  Inc(Radius);
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      Sub_008308E8(FWidth div 2 + I, -J + FHeight div 2);
end;

procedure TXTerrainData.Sub_0082FE94(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var
  A, B, Ratio, Att, H: Single;
  Deg: Extended;
  I, J, NX, NY: Integer;
begin
  if Radius = 0 then
  begin
    H := Sub_0082EDCC(FWidth div 2 + X, FHeight div 2 + Y) + Delta;
    if Sub_0082F8C4(X, Y, H) then
      Sub_0082EE04(FWidth div 2 + X, FHeight div 2 + Y, H);
  end
  else
  begin
    Deg := 25;
    A := Tan(DegToRad(Deg));
    B := A;
    Ratio := Delta / Sub_0050FBE4(Radius, Radius, A, B);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if Sub_0082EB00(I, J) then
        begin
          NX := FWidth div 2 + I;
          NY := FHeight div 2 + J;
          Att := Sub_0050FBE4(I - X, J - Y, A, B) * Ratio;
          H := Sub_0082EDCC(NX, NY) + Delta - Att;
          if Square or NotTrue(Sqr(X - I) + Sqr(Y - J) > SmallInt(Radius * Radius) + 0.001) then
            if Sub_0082F8C4(I, J, H) then
              Sub_0082EE04(NX, NY, H);
        end;
  end;
  Inc(Radius);
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      Sub_008308E8(FWidth div 2 + I, -J + FHeight div 2);
end;

procedure TXTerrainData.Sub_008300D4(X, Y: Integer; Round: Boolean; Radius: Byte; Amount: Single);
var
  I, J, K, N, PX, PY: Integer;
begin
  OC3Random.Randomize;
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if Sub_0082EB00(I, J) then
      begin
        PX := FWidth div 2 + I;
        PY := FHeight div 2 + J;
        if not Round then
          Sub_0082EE04(PX, PY, (OC3Random.Random - 0.5) * Amount)
        else if NotTrue(Sqr(X - I) + Sqr(Y - J) > SmallInt(Radius * Radius) + 0.001) then
          Sub_0082EE04(PX, PY, (OC3Random.Random - 0.5) * Amount);
      end;
  N := TruncS(Amount * 0.25);
  for K := 0 to N do
  begin
    Sub_0082FD6C(X, Y, Round, Radius);
    Sub_0082FD6C(X, Y, Round, Radius);
  end;
  Inc(Radius);
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      Sub_008308E8(FWidth div 2 + I, -J + FHeight div 2);
end;

{ 0x8302B0: Width, Height (4 bytes each), (W+1)*(H+1) heights (Single), then per cell the tile (24 bytes; legacy:
  4 corner types + variant, colour white) and the cell (13 bytes; dirty set) }
procedure TXTerrainData.Sub_008302B0(Stream: TStream; Legacy: Boolean);
var
  I, J: Integer;
  Buf: packed array[0..4] of Byte;
  T: PTile;
  C: PCell;
begin
  Sub_00832758;
  Stream.Read(FWidth, 4);
  Stream.Read(FHeight, 4);
  SetLength(FTiles, FWidth, FHeight);
  SetLength(FCells, FWidth, FHeight);
  SetLength(FHeights, FWidth + 1, FHeight + 1);
  SetLength(FBlocks, FWidth div FBlockSize + 1, FHeight div FBlockSize + 1);
  SetLength(FCliffs, FWidth, FHeight);
  SetLength(FWaters, FWidth, FHeight);
  Sub_0082F490;
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      Stream.Read(FHeights[I][J], 4);
  if Legacy then
  begin
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        T := @FTiles[I][J];
        Stream.Read(Buf, 5);
        Move(Buf, T^, 4);
        T^.Variant := Buf[4];
        T^.Color := DefaultTile.Color;
        C := @FCells[I][J];
        Stream.Read(C^, 13);
        C^.Changed := True;
      end;
  end
  else
  begin
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        T := @FTiles[I][J];
        Stream.Read(T^, 24);
        C := @FCells[I][J];
        Stream.Read(C^, 13);
        C^.Changed := True;
      end;
  end;
  for I := 0 to FWidth div FBlockSize do
    for J := 0 to FHeight div FBlockSize do
      FBlocks[I][J].Valid := False;
  FHeightRangeValid := False;
  FTextureChanged := True;
end;

procedure TXTerrainData.Sub_008305A0(Stream: TStream);
var
  I, J: Integer;
  C: PCell;
begin
  Stream.Write(FWidth, 4);
  Stream.Write(FHeight, 4);
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      Stream.Write(FHeights[I][J], 4);
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      Stream.Write(FTiles[I][J], 24);
      C := @FCells[I][J];
      C^.Changed := False;
      Stream.Write(C^, 13);
    end;
end;

function TXTerrainData.Sub_0083068C(X, Y: Integer): ShortInt;
var
  X1, X2, Y1, Y2, I, J: Integer;
begin
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  Result := $7F;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0050FBA0(I, 0, FWidth + FWidth - 1) and Sub_0050FBA0(J, 0, FHeight + FHeight - 1) then
        Result := ShortInt(Math.Min(Integer(Result),
          Integer(Sub_0082E10C(FCells[Cardinal(I) shr 1][Cardinal(J) shr 1]))));
end;

procedure TXTerrainData.Sub_00830754(X, Y: Integer; var T: Byte);
var
  X1, X2, Y1, Y2, I, J: Integer;
  P: TOSWProxyObject;
begin
  if not Sub_0082EB4C(X, Y) then
    Exit;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        P := FCliffs[Cardinal(I) shr 1][Cardinal(J) shr 1];
        if (P <> nil) and (P.MasterObject <> nil) then
        begin
          T := Byte(Sub_00830818(Cardinal(I) shr 1, Cardinal(J) shr 1));
          Exit;
        end;
      end;
end;

function TXTerrainData.Sub_00830818(X, Y: Integer): ShortInt;
var
  I, J: Integer;
begin
  if Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1) then
  begin
    Result := FCells[X][Y].Value;
    if Result > -1 then
      Exit;
    for I := X - 1 to X + 1 do
      for J := Y - 1 to Y + 1 do
        if Sub_0050FBA0(I, 0, FWidth - 1) and Sub_0050FBA0(J, 0, FHeight - 1) then
          if FCells[I][J].Value > -1 then
          begin
            Result := FCells[X][Y].Value;
            Exit;
          end;
  end;
  Result := -1;
end;

procedure TXTerrainData.Sub_008308E8(X, Y: Integer);
var
  I, J: Integer;
begin
  if Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1) and
    (FCells[X][Y].ThresholdLow > -1) then
    for I := 0 to 1 do
      for J := 0 to 1 do
        if FCells[X][Y].Heights[I, J] > FCells[X][Y].ThresholdHigh then
        begin
          Sub_0082EE04(I + X, FHeight - (J + Y),
            Math.Max(Single(Sub_0082EDCC(I + X, FHeight - (J + Y))), Single(0)));
          FCells[X][Y].Changed := True;
        end;
end;

function TXTerrainData.Sub_008309BC(X, Y: Integer; Radius: Byte): Boolean;
var
  R, CX, CY, I, J: Integer;
begin
  Result := True;
  R := Radius + 1;
  CX := TruncS(X / 2);
  CY := TruncS(Y / 2);
  for I := CX - R to CX + R do
    for J := CY - R to CY + R do
      if Sub_0050FBA0(I, 0, FWidth - 1) and Sub_0050FBA0(J, 0, FHeight - 1) then
        if not Sub_0082E14C(FCells[I][J]) then
        begin
          Result := False;
          Exit;
        end;
end;

function TXTerrainData.Sub_00830A8C(X, Y: Integer; S1: Byte; S2: ShortInt): Boolean;
var
  X1, X2, Y1, Y2, I, J: Integer;
  C: PCell;
begin
  Result := True;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        if not Result then
          Exit;
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        if (C^.ThresholdLow > -1) and (C^.ThresholdHigh >= S2) and (Steps[S1] < 0) then
        begin
          Result := False;
          Exit;
        end;
      end;
end;

function TXTerrainData.Sub_00830B74(X1, Y1, X2, Y2: Integer): Boolean;

  { 0x830B48: level of a node }
  function Level(NX, NY: Integer): ShortInt;
  begin
    Result := FCells[Cardinal(NX) shr 1][Cardinal(NY) shr 1].Heights[NX and 1, NY and 1];
  end;

var
  DX, DY: Integer;
  H1, H2: ShortInt;
begin
  DX := SignS(X2 - X1);
  DY := SignS(Y2 - Y1);
  H1 := Level(X1, Y1);
  H2 := Level(DX * 2 + X1, DY * 2 + Y1);
  Result := Abs(H1 - H2) <= 2;
end;

procedure TXTerrainData.Sub_00830BF8(X, Y: Integer);
begin
  if Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1) then
    if FCells[X][Y].ThresholdLow > -1 then
      if Sub_0082E10C(FCells[X][Y]) > FCells[X][Y].ThresholdHigh then
      begin
        FCells[X][Y].ThresholdLow := -1;
        FCells[X][Y].Changed := True;
      end;
end;

procedure TXTerrainData.Sub_00830C68(X, Y: Integer; Value: Byte; Delta: ShortInt);
var
  X1, X2, Y1, Y2, I, J: Integer;
  C: PCell;
begin
  if not Sub_0082EB4C(X, Y) then
    Exit;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        C^.Heights[I and 1, J and 1] := ShortInt(Byte(C^.Heights[I and 1, J and 1]) + Byte(Delta));
        C^.Value := ShortInt(Value);
        C^.Variant := Byte(OC3Random.Random(256));
        C^.Changed := True;
        Sub_00830BF8(Cardinal(I) shr 1, Cardinal(J) shr 1);
      end;
end;

procedure TXTerrainData.Sub_00830D8C(X, Y: Integer; Value: Byte; Level: ShortInt);
var
  X1, X2, Y1, Y2, I, J: Integer;
  C: PCell;
begin
  if not Sub_0082EB4C(X, Y) then
    Exit;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        C^.Heights[I and 1, J and 1] := Level;
        C^.Value := ShortInt(Value);
        C^.Variant := Byte(OC3Random.Random(256));
        C^.Changed := True;
        Sub_00830BF8(Cardinal(I) shr 1, Cardinal(J) shr 1);
      end;
end;

procedure TXTerrainData.Sub_00830E78(X, Y: Integer; Low, High: ShortInt);
var
  X1, X2, Y1, Y2, I, J: Integer;
  C: PCell;
begin
  if not Sub_0082EB4C(X, Y) then
    Exit;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        if C^.ThresholdLow < 0 then
        begin
          C^.ThresholdLow := Low;
          C^.ThresholdHigh := High;
          C^.Changed := True;
        end;
      end;
end;

procedure TXTerrainData.Sub_00830FCC(const P: TXTerrainPaint; K: Byte; Radius: Integer);

  { 0x830F34: clamps a node just outside the grid onto its border }
  function Clip(var AX, AY: Integer): Boolean;
  begin
    if Sub_0082EB4C(AX, AY) then
      Result := True
    else if Sub_0050FBA0(AX, -1, FWidth + FWidth) and Sub_0050FBA0(AY, -1, FHeight + FHeight) then
    begin
      Result := True;
      if AX = -1 then
        AX := 0;
      if AY = -1 then
        AY := 0;
      if FWidth + FWidth = AX then
        AX := FWidth + FWidth - 1;
      if FHeight + FHeight = AY then
        AY := FHeight + FHeight - 1;
    end
    else
      Result := False;
  end;

var
  R, I, J, PX, PY: Integer;
begin
  if (P.Kind = 1) and (P.Value > -1) and Sub_0082EB4C(P.X, P.Y) then
  begin
    R := Abs(Radius);
    for I := -R to R do
      for J := -R to R do
        if (Abs(I) = R) or (Abs(J) = R) then
        begin
          PX := P.X + I * 2;
          PY := P.Y + J * 2;
          if Clip(PX, PY) then
            if not Sub_00830B74(PX, PY, P.X, P.Y) then
              Sub_00830C68(PX, PY, Byte(P.Value), Steps[K]);
        end;
  end;
end;

procedure TXTerrainData.Sub_008310CC(X, Y: Integer; P: ShortInt; var Res: Byte);
var
  X1, X2, Y1, Y2, I, J, H: Integer;
  Found, Found2: Boolean;
  C: PCell;
  R: TXTerrainPaint;
begin
  Res := 0;
  Sub_0082DFF4(X, 0, X1, X2);
  Sub_0082DFF4(Y, 0, Y1, Y2);
  if not Sub_0082EB4C(X, Y) then
    Exit;
  Found := False;
  H := 0;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        if C^.ThresholdLow > -1 then
        begin
          if not Found then
            H := C^.ThresholdHigh
          else
            H := Math.Max(H, Integer(C^.ThresholdHigh));
          Found := True;
        end;
      end;
  Res := 0;
  if not Found then
    Exit;
  Found2 := False;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
      begin
        C := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
        if C^.ThresholdLow > -1 then
        begin
          if C^.ThresholdHigh <> H then
          begin
            Found2 := True;
            Break;
          end;
        end
        else if C^.Heights[I and 1, J and 1] <= H then
        begin
          Found2 := True;
          Break;
        end;
      end;
  if Found and Found2 then
  begin
    FillChar(R, SizeOf(R), 0); // PORT: the game leaves the unused members of the stack record unset
    R.Kind := 1;
    R.Radius := 0;
    R.Value := P;
    R.Mode := 3;
    R.Height := SmallInt(H + 1);
    R.X := X;
    R.Y := Y;
    Sub_008312D0(R, Res);
  end;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if Sub_0082EB4C(I, J) then
        Sub_008308E8(Cardinal(I) shr 1, Cardinal(J) shr 1);
end;

procedure TXTerrainData.Sub_008312D0(const P: TXTerrainPaint; var Res: Byte);

  function Cur: PCell;
  begin
    Result := @FCells[Cardinal(P.X) shr 1][Cardinal(P.Y) shr 1];
  end;

var
  B: Byte;
  K: Integer;
begin
  Res := 0;
  if (P.Kind = 1) and (P.Value > -1) and Sub_0082EB4C(P.X, P.Y) then
  begin
    K := 0; // PORT: the game returns an unset register (EDI) when no step is taken
    B := StepIndex[SignS(P.Height - Cur^.Heights[P.X and 1, P.Y and 1])];
    if B <> 2 then
      while Cur^.Heights[P.X and 1, P.Y and 1] <> P.Height do
      begin
        Sub_00830D8C(P.X, P.Y, Byte(P.Value),
          ShortInt(Byte(Cur^.Heights[P.X and 1, P.Y and 1]) + Byte(Steps[B])));
        K := 0;
        while not Sub_008309BC(P.X, P.Y, Byte(K + 1)) do
        begin
          Inc(K);
          Sub_00830FCC(P, B, K);
        end;
      end;
    Res := Byte(K);
  end;
end;

procedure TXTerrainData.Sub_0083171C(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte;
  const Color: TVector; Soft: Boolean; Exponent: Single);
var
  Rad2, D: Single;
  Col: TVector;

  { 0x831410: paints the tile colours under the node (AX, AY) }
  procedure PaintAt(AX, AY: Integer);
  var
    X1, X2, Y1, Y2, I, J: Integer;
    F: Single;
    Cur, Src, T, R: TVector;
    Tile: PTile;
  begin
    if not Sub_0082EB4C(AX, AY) then
      Exit;
    Sub_0082DFF4(AX, 0, X1, X2);
    Sub_0082DFF4(AY, 0, Y1, Y2);
    for I := AX + X1 + 1 to AX + X2 do
      for J := AY + Y1 + 1 to AY + Y2 do
        if Sub_0082EB4C(I, J) then
        begin
          if Rad2 > 0 then
            F := Sub_004A6410(D / Rad2, Exponent)
          else
            F := 1;
          Cur := FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1].Color;
          if Mode = 5 then
          begin
            if Soft and (Rad2 > 0) then
              Src := Sub_004A2DB0(XYZWHmgVector, Cur, F)
            else
              Src := XYZWHmgVector;
          end
          else
          begin
            if Soft and (Rad2 > 0) then
              Src := Sub_004A2DB0(Col, Cur, F)
            else
              Src := Col;
          end;
          Tile := @FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1];
          case Mode of
            1, 5:
              Tile^.Color := Src;
            2:
              begin
                T := Sub_004A257C(Cur, Src);
                R := Sub_004A6DF0(T, NullHmgVector, XYZWHmgVector);
                Tile^.Color := R;
              end;
            3:
              begin
                T := Sub_004A3740(Cur, Src);
                R := Sub_004A6DF0(T, NullHmgVector, XYZWHmgVector);
                Tile^.Color := R;
              end;
            4:
              begin
                Sub_004A280C(Cur, Src, F);
                R := Sub_004A6DF0(Cur, NullHmgVector, XYZWHmgVector);
                Tile^.Color := R;
              end;
          end;
          FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1].Color[3] := 1;
          Sub_0083276C(Cardinal(I) shr 1, Cardinal(J) shr 1);
        end;
  end;

var
  CX, CY: Single;
  I, J, PX, PY: Integer;
  E: Extended;
begin
  Col := Color;
  CX := Sub_0082E02C(X);
  CY := Sub_0082E02C(Y);
  if Round then
    Rad2 := Sqr(Radius * 2)
  else
    Rad2 := Sqr(Radius * 2) * 2;
  if Sub_0082EB4C(X, Y) then
    for I := -Radius to Radius do
      for J := -Radius to Radius do
      begin
        PX := I * 2 + X;
        PY := J * 2 + Y;
        E := Sqr(Sub_0082E02C(PX) - CX);
        D := Sqr(Sub_0082E02C(PY) - CY) + E;
        if not Round or NotTrue(D > Rad2) then
          PaintAt(PX, PY);
      end;
end;

procedure TXTerrainData.Sub_00831AC8(const P: TXTerrainPaint; var Res: Byte);

  { 0x831828: sets the corner tile type V under the node (AX, AY) when the slopes reach the limits }
  procedure PaintAt(AX, AY: Integer; V: Byte);
  var
    X1, X2, Y1, Y2, I, J, CX, CY: Integer;
    MaxX, MaxZ, SX, SZ, FX, FY: Single;
    T: PTile;
  begin
    if not Sub_0082EB4C(AX, AY) then
      Exit;
    Sub_0082DFF4(AX, 0, X1, X2);
    Sub_0082DFF4(AY, 0, Y1, Y2);
    MaxX := 0;
    MaxZ := 0;
    if (P.SlopeX > 0) or (P.SlopeZ > 0) then
      for I := AX + X1 to AX + X2 do
        for J := AY + Y1 to AY + Y2 do
        begin
          FX := (I - FWidth) * 0.5;
          FY := (J - FHeight) * 0.5;
          CX := FloorS(FX) + FWidth div 2;
          CY := FloorS(-FY) + FHeight div 2;
          if P.SlopeX > 0 then
            SX := Sub_008328C0(CX, CY, 1)
          else
            SX := 0;
          if P.SlopeZ > 0 then
            SZ := Sub_00832A2C(CX, CY, Y1 + Y2)
          else
            SZ := 0;
          if SX > MaxX then
            MaxX := SX;
          if SZ > MaxZ then
            MaxZ := SZ;
        end;
    if MaxX < P.SlopeX then
      Exit;
    if MaxZ < P.SlopeZ then
      Exit;
    for I := AX + X1 to AX + X2 do
      for J := AY + Y1 to AY + Y2 do
        if Sub_0082EB4C(I, J) then
        begin
          T := @FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1];
          T^.Types[I and 1, J and 1] := V;
          T^.Variant := Byte(OC3Random.Random(256));
          Sub_0083276C(Cardinal(I) shr 1, Cardinal(J) shr 1);
        end;
  end;

var
  CX, CY, Rad2, D: Single;
  E: Extended;
  I, J, PX, PY: Integer;
begin
  Res := P.Radius;
  if (P.Kind = 0) and (P.Height > -1) then
  begin
    CX := Sub_0082E02C(P.X);
    CY := Sub_0082E02C(P.Y);
    Rad2 := Sqr(P.Radius * 2);
    if Sub_0082EB4C(P.X, P.Y) then
      for I := -P.Radius to P.Radius do
        for J := -P.Radius to P.Radius do
        begin
          PX := P.X + I * 2;
          PY := P.Y + J * 2;
          E := Sqr(Sub_0082E02C(PX) - CX);
          D := Sqr(Sub_0082E02C(PY) - CY) + E;
          if not P.Round or NotTrue(D > Rad2) then
            PaintAt(PX, PY, Byte(P.Height));
        end;
  end;
end;

procedure TXTerrainData.Sub_00831C08(const P: TXTerrainPaint; var Res: Byte);
var
  CX, CY, Rad2, D: Single;
  E: Extended;
  I, J, PX, PY, A, C: Integer;
  B: Byte;
  Q: TXTerrainPaint;
begin
  Res := P.Radius;
  if (P.Kind = 1) and (P.Value > -1) then
  begin
    CX := Sub_0082E02C(P.X);
    CY := Sub_0082E02C(P.Y);
    Rad2 := Sqr(P.Radius * 2);
    Q := P;
    B := 0;
    if Sub_0082EB4C(P.X, P.Y) then
      for I := -P.Radius to P.Radius do
        for J := -P.Radius to P.Radius do
        begin
          PX := P.X + I * 2;
          PY := P.Y + J * 2;
          E := Sqr(Sub_0082E02C(PX) - CX);
          D := Sqr(Sub_0082E02C(PY) - CY) + E;
          if Sub_00830A8C(PX, PY, P.Mode, ShortInt(Byte(P.Height))) then
            if not P.Round or NotTrue(D > Rad2) then
            begin
              Q.X := PX;
              Q.Y := PY;
              Sub_008312D0(Q, B);
              A := Abs(TruncS(PX / 2) - TruncS(PY / 2));
              C := Abs(TruncS(P.X / 2) - TruncS(P.Y / 2));
              Res := Byte(Math.Max(Integer(Res), Math.Max(C, A) + B));
            end;
        end;
  end;
end;

procedure TXTerrainData.Sub_00831E10(const P: TXTerrainPaint; var Res: Byte);
var
  CX, CY, Rad2, D: Single;
  E: Extended;
  I, J, PX, PY: Integer;
  S: ShortInt;
  L, M: TXTerrainPaint;
begin
  Res := P.Radius;
  if (P.Kind = 2) and (Steps[P.Mode] < 0) and (P.Value > -1) and (P.Height > -1) then
  begin
    CX := Sub_0082E02C(P.X);
    CY := Sub_0082E02C(P.Y);
    Rad2 := Sqr(P.Radius * 2);
    L := P;
    S := ShortInt(Byte(L.Height2));
    if Sub_0082EB4C(P.X, P.Y) then
      for I := -P.Radius to P.Radius do
        for J := -P.Radius to P.Radius do
        begin
          PX := P.X + I * 2;
          PY := P.Y + J * 2;
          E := Sqr(Sub_0082E02C(PX) - CX);
          D := Sqr(Sub_0082E02C(PY) - CY) + E;
          if not P.Round or NotTrue(D > Rad2) then
          begin
            L.X := PX;
            L.Y := PY;
            M := L;
            M.Kind := 1;
            M.Height := S;
            Sub_008312D0(M, Res);
            case L.Mode of
              0: L.Height2 := S + 1;
              1: L.Height2 := S;
            end;
            Sub_00830E78(PX, PY, ShortInt(Byte(L.Height)), ShortInt(Byte(L.Height2)));
          end;
        end;
  end;
end;

function TXTerrainData.Sub_00831FD8(X, Y: Integer; var A, B: TPoint): Boolean;
var
  C: PCell;
  I, J, P, Q, OI, OJ, DX, DY: Integer;
  MA, MB: TMatrix2B;
  Done: Boolean;
begin
  Result := False;
  if Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1) then
  begin
    C := @FCells[X][Y];
    if Sub_0082E1AC(C^, 1) >= 2 then
    begin
      P := 0;
      Q := 0;
      Done := False;
      for I := 0 to 1 do
      begin
        for J := 0 to 1 do
          if Byte(C^.Occupied[I, J]) <> 0 then
          begin
            P := I;
            Q := J;
            Done := True;
            Break;
          end;
        if Done then
          Break;
      end;
      if Byte(C^.Occupied[Ord(Sub_0050FC28(P)), Ord(Sub_0050FC28(Q))]) = 0 then
      begin
        if Byte(C^.Occupied[P, Ord(Sub_0050FC28(Q))]) <> 0 then
        begin
          OI := P;
          OJ := Ord(Sub_0050FC28(Q));
        end
        else
        begin
          OI := Ord(Sub_0050FC28(P));
          OJ := Q;
        end;
        DX := Abs(P - OI);
        DY := Abs(Q - OJ);
        if Sub_0050FBA0(X + DX, 0, FWidth - 1) and Sub_0050FBA0(Y + DY, 0, FHeight - 1) then
        begin
          MA := Sub_0050FE94(PMatrix2B(@C^.Occupied)^, PMatrix2B(@FCells[X + DX][Y + DY].Occupied)^);
          MB := Sub_0050FE58(PMatrix2B(@C^.Occupied)^, PMatrix2B(@FCells[X + DX][Y + DY].Occupied)^);
          if Sub_0050FDE0(MA, MB) then
          begin
            Result := True;
            A.X := X;
            A.Y := Y;
            B.X := DX + X;
            B.Y := DY + Y;
          end;
        end;
      end;
    end;
  end;
end;

procedure TXTerrainData.Sub_00832264(const P: TXTerrainPaint; var Res: Byte);

  { 0x8321A4: marks the corners under the node (AX, AY) }
  procedure MarkAt(AX, AY: Integer; V: Byte);
  var
    X1, X2, Y1, Y2, I, J: Integer;
    D: PCell;
  begin
    Sub_0082DFF4(AX, 0, X1, X2);
    Sub_0082DFF4(AY, 0, Y1, Y2);
    for I := AX + X1 to AX + X2 do
      for J := AY + Y1 to AY + Y2 do
        if Sub_0082EB4C(I, J) then
        begin
          D := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
          if Byte(D^.Occupied[I and 1, J and 1]) = 0 then
            D^.Changed := True;
          PByte(@D^.Occupied[I and 1, J and 1])^ := 1;
          D^.Value := ShortInt(V);
        end;
  end;

  { the corner range of the cases 1 and 3 (a span of 0 widened to 4) }
  procedure MarkRange(CX, CY: Integer; Radius: Byte);
  var
    X1, X2, Y1, Y2, I, J: Integer;
    D: PCell;
  begin
    Sub_0082DFF4(CX, Radius, X1, X2);
    Sub_0082DFF4(CY, Radius, Y1, Y2);
    if X1 = 0 then X1 := -4;
    if X2 = 0 then X2 := 4;
    if Y1 = 0 then Y1 := -4;
    if Y2 = 0 then Y2 := 4;
    for I := CX + X1 to CX + X2 do
      for J := CY + Y1 to CY + Y2 do
        if Sub_0082EB4C(I, J) then
        begin
          D := @FCells[Cardinal(I) shr 1][Cardinal(J) shr 1];
          if Byte(D^.Occupied[I and 1, J and 1]) = 0 then
            D^.Changed := True;
          PByte(@D^.Occupied[I and 1, J and 1])^ := 1;
          D^.Value := ShortInt(Byte(P.Value));
        end;
  end;

var
  C: PCell;
  L0C, L10, L14, L18, I, J, K, NX, NY: Integer;
  Done: Boolean;
begin
  Res := 0;
  if not Sub_0082EB4C(P.X, P.Y) then
    Exit;
  Res := 2;
  C := @FCells[Cardinal(P.X) shr 1][Cardinal(P.Y) shr 1];
  if C^.Heights[P.X and 1, P.Y and 1] - Sub_0082E10C(C^) - 1 <> 0 then
    Exit;
  case Sub_0082E170(C^, 1) of
    1:
      MarkRange(P.X, P.Y, 0);
    2:
      begin
        L0C := P.X and 1;
        L10 := P.Y and 1;
        if C^.Heights[Ord(Sub_0050FC28(L0C)), Ord(Sub_0050FC28(L10))] <> C^.Heights[L0C, L10] then
        begin
          MarkAt(P.X, P.Y, Byte(P.Value));
          L14 := L0C;
          L18 := L10;
          if C^.Heights[Ord(Sub_0050FC28(L0C)), L10] = C^.Heights[L0C, L10] then
            L18 := Ord(Sub_0050FC28(L10))
          else
            L14 := Ord(Sub_0050FC28(L0C));
          for K := 0 to 2 do
          begin
            NX := SignS(L14 - L0C) * (K * 2) + P.X;
            NY := SignS(L18 - L10) * (K * 2) + P.Y;
            MarkAt(NX, NY, Byte(P.Value));
          end;
        end;
      end;
    3:
      begin
        C := @FCells[Cardinal(P.X) shr 1][Cardinal(P.Y) shr 1];
        L0C := 0; // PORT: unset in the game when no corner matches
        L10 := 0;
        Done := False;
        for I := 0 to 1 do
        begin
          for J := 0 to 1 do
            if C^.Heights[I, J] - Sub_0082E10C(C^) - 1 = 0 then
              if C^.Heights[Ord(Sub_0050FC28(I)), Ord(Sub_0050FC28(J))] - Sub_0082E10C(C^) = 0 then
              begin
                L0C := Integer(Cardinal(P.X) shr 1) * 2 + I;
                L10 := Integer(Cardinal(P.Y) shr 1) * 2 + J;
                Done := True;
                Break;
              end;
          if Done then
            Break;
        end;
        MarkRange(L0C, L10, 1);
      end;
  end;
end;

procedure TXTerrainData.Sub_008326B8(X, Y: Integer; Value: Byte);
var
  I, J, CX, CY: Integer;
  T: PTile;
begin
  for I := 0 to 1 do
    for J := 0 to 1 do
    begin
      CX := X - I;
      CY := Y - J;
      if Sub_0050FBA0(CX, 0, FWidth - 1) and Sub_0050FBA0(CY, 0, FHeight - 1) then
      begin
        T := @FTiles[CX][CY];
        T^.Types[I, J] := Value;
        T^.Variant := Byte(OC3Random.Random(256));
        Sub_0083276C(CX, CY);
      end;
    end;
end;

procedure TXTerrainData.Sub_00832758;
begin
  if Assigned(FOnReset) then
    FOnReset(Self);
end;

procedure TXTerrainData.Sub_0083276C(X, Y: Integer);
begin
  if Assigned(FOnChange) then
    FOnChange(Self, X, Y);
end;

function TXTerrainData.Sub_00832784(X, Y: Integer): Byte;
var
  H: ShortInt;
  I, J, NX, NY: Integer;
  C: PCell;
begin
  if Sub_0082EB88(Integer(Cardinal(X) shr 1), Integer(Cardinal(Y) shr 1)) then
  begin
    H := FCells[Cardinal(X) shr 1][Cardinal(Y) shr 1].Heights[X and 1, Y and 1];
    for I := -1 to 1 do
      for J := -1 to 1 do
        if (I <> 0) or (J <> 0) then
        begin
          NX := I * 2 + X;
          NY := J * 2 + Y;
          if Sub_0082EB88(Integer(Cardinal(NX) shr 1), Integer(Cardinal(NY) shr 1)) then
          begin
            C := @FCells[Cardinal(NX) shr 1][Cardinal(NY) shr 1];
            if (C^.Heights[NX and 1, NY and 1] = H + 1) and (Byte(C^.Occupied[NX and 1, NY and 1]) <> 0) then
            begin
              Result := Byte(FCells[Cardinal(X) shr 1][Cardinal(Y) shr 1].Occupied[X and 1, Y and 1]);
              Exit;
            end;
          end;
        end;
    Result := 0;
  end
  else
    Result := 0;
end;

function TXTerrainData.Sub_008328C0(X, Y, Step: Integer): Single;
var
  A, B: Single;
  Dir, N: TAffineVector;
begin
  if Sub_0082EB88(X, Y) and Sub_0082EB88(X + Step, Y) then
  begin
    if Sub_00832784(X, Y) <> 0 then
      A := Sub_0082E10C(FCells[X][Y]) + FHeights[X][Y] + 0.5
    else
      A := FCells[X][Y].Heights[0, 0] + FHeights[X][Y];
    if Sub_00832784(X + Step, Y) <> 0 then
      B := Sub_0082E10C(FCells[X + Step][Y]) + FHeights[X + Step][Y] + 0.5
    else
      B := FCells[X + Step][Y].Heights[0, 0] + FHeights[X + Step][Y];
    Dir[0] := 0;
    Dir[1] := A - B;
    Dir[2] := 1;
    Sub_004A328C(Dir);
    N := Sub_004A2A60(Dir, XVector);
    Sub_004A328C(N);
    Result := Sub_004A6520(Sub_004A67B8(N[1]));
  end
  else
    Result := 0;
end;

function TXTerrainData.Sub_00832A2C(X, Y, Step: Integer): Single;
var
  A, B: Single;
  Dir, N: TAffineVector;
begin
  if Sub_0082EB88(X, Y) and Sub_0082EB88(X, Y + Step) then
  begin
    if Sub_00832784(X, Y) <> 0 then
      A := Sub_0082E10C(FCells[X][Y]) + FHeights[X][Y] + 0.5
    else
      A := FCells[X][Y].Heights[0, 0] + FHeights[X][Y];
    if Sub_00832784(X, Y + Step) <> 0 then
      B := Sub_0082E10C(FCells[X][Y + Step]) + FHeights[X][Y + Step] + 0.5
    else
      B := FCells[X][Y + Step].Heights[0, 0] + FHeights[X][Y + Step];
    Dir[0] := 0;
    Dir[1] := A - B;
    Dir[2] := 1;
    Sub_004A328C(Dir);
    N := Sub_004A2A60(Dir, XVector);
    Sub_004A328C(N);
    Result := Sub_004A6520(Sub_004A67B8(N[1]));
  end
  else
    Result := 0;
end;

end.
