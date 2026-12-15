unit XTerrainData;

interface

uses OSWVectorTypes, OSWContext, OSWTexture, XTile, Classes, Math, OSWGeometry, XCliff, XMath, OSWPersistentClasses, XBrush;

type
  TXHMapGenTex = (hmapTexRect, hmapTex2D, hmapTex2DNPOT, hmapAuto); // @size $01
  TXMapSize = (ms1024, ms768, ms512, ms384, ms320, ms256, ms224, ms192, ms160, ms128, ms96, ms64,
    ms32); // @size $01
  TXCliffApply = (caDecreaseTwo, caDecreaseOne, caNone, caIncreaseOne, caIncreaseTwo); // @size $01
  TXSelectionType = (stTile, stCliff, stWater, stRamp); // @size $01

const
  CliffApplyToInt: array[TXCliffApply] of ShortInt = (-2, -1, 0, 1, 2); // @addr $8FA718
  IntToCliffApply: array[-2..2] of TXCliffApply = (caDecreaseTwo, caDecreaseOne, caNone, caIncreaseOne, caIncreaseTwo); // @addr $8FA720
  InvCliffApply: array[TXCliffApply] of TXCliffApply = (caIncreaseTwo, caIncreaseOne, caNone, caDecreaseOne, caDecreaseTwo);
  cMapSizeS: array[0..12] of AnsiString = ('1024', '768', '512', '384', '320', '256', '224', '192', '160', '128', '96', '64', '32'); // @addr $8FA728
  cMapSizeN: array[TXMapSize] of Integer = (1024, 768, 512, 384, 320, 256, 224, 192, 160, 128, 96, 64, 32);
  cMapSizeT: array[0..12] of TXMapSize = (ms1024, ms768, ms512, ms384, ms320, ms256, ms224, ms192,
    ms160, ms128, ms96, ms64, ms32);

type
  TXTerrainSet = class(TObject) // @size $20
  public
    procedure Clear; // @unbound
    function IndexOf(Tile: TXTileBlock): Integer; overload; // @unbound
    function IndexOf(Cliff: TXCliffBlockSet): Integer; overload; // @unbound @identity IndexOfCliffBlockSet
    function FindCliffBlockSet(const Name: AnsiString): Integer; // @unbound
    function Swap(First, Second: Integer): Boolean; // @unbound
    function RemoveItem(Index: Integer): Boolean; // @unbound
    procedure SaveAsBinary(Stream: TStream); // @unbound
    procedure LoadAsBinary(Stream: TStream); // @unbound
    function AddItem(Tile: TXTileBlock; Cliff: TXCliffBlockSet): Integer; // @addr $82E480
    procedure PutDefaultIntoCountRange; // @addr $82E414
    function GetDefaultCliffBlockSet: TXCliffBlockSet; // @addr $82E3FC
    function GetDefaultTileBlock: TXTileBlock; // @addr $82E3E4
    function GetCount: Integer; // @addr $82E3DC
    property Count: Integer read GetCount;
    procedure SetCliffBlockSet(Index: Integer; Value: TXCliffBlockSet); // @addr $82E3AC
    function GetCliffBlockSet(Index: Integer): TXCliffBlockSet; // @addr $82E360
    procedure SetTileBlock(Index: Integer; Value: TXTileBlock); // @addr $82E32C
    function GetTileBlock(Index: Integer): TXTileBlock; // @addr $82E2F4
    procedure SetDefaultIndex(Index: Integer); // @addr $82E2C8
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $82E284
    destructor Destroy; override; // @addr $82E244
    constructor Create; // @addr $82E1CC
    function FindTileBlock(const Name: AnsiString): Integer; // @addr $82E438
  public
    Name: AnsiString; // @offset $04
    FDefaultIndex: Integer; // @offset $08
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $0C
    Tiles: TPersistentObjectList; // @offset $10
    Cliffs: TPersistentObjectList; // @offset $14
    NullTile: TXTileBlock; // @offset $18
    NullCliff: TXCliffBlockSet; // @offset $1C
  published
    property SetName: AnsiString read Name write Name;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property NULLTileBlock: TXTileBlock read NullTile write NullTile;
    property NULLCliffBlockSet: TXCliffBlockSet read NullCliff write NullCliff;
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property DefaultTileBlock: TXTileBlock read GetDefaultTileBlock;
    property DefaultCliffBlockSet: TXCliffBlockSet read GetDefaultCliffBlockSet;
  end;
  TXTerrainBrush = record // @size $14
    SurfaceIndex: SmallInt; // @offset $00
    CliffIndex: SmallInt; // @offset $02
    EdgeIndex: SmallInt; // @offset $04
    Ramp: Boolean; // @offset $06
    Action: TXCliffApply; // @offset $07
    SampleLevel: ShortInt; // @offset $08
    Radius: Byte; // @offset $09
    Circular: Boolean; // @offset $0A
    MinimumSlopeX: Single; // @offset $0C
    MinimumSlopeY: Single; // @offset $10
  end;

  TXTerrainUnion = record // @size $20
    X: Integer; // @offset $00
    Y: Integer; // @offset $04
    Radius: Byte; // @offset $08
    Circular: Boolean; // @offset $09
    CliffLevel: SmallInt; // @offset $0A
    CliffAction: TXCliffApply; // @offset $0C
    MinimumSlopeX: Single; // @offset $10
    MinimumSlopeY: Single; // @offset $14
    case Mode: TXSelectionType of // @offset $18
      stTile: (
        SurfaceIndex: SmallInt; // @offset $1A
      );
      stCliff: (
        TargetLevel: SmallInt; // @offset $1A
      );
      stWater: (
        EdgeIndex: SmallInt; // @offset $1A
        EdgeLevel: SmallInt; // @offset $1C
      );
      stRamp: (
        Apply: Boolean; // @offset $19
      );
  end;
  TTerrainHeightPixels = array[0..$0FFFFFFF] of Byte;
  PTerrainHeightPixels = ^TTerrainHeightPixels;
  TXTerrainSetLibrary = class(TPersistentObjectList) // @size $2C
  public
    procedure LoadFromStream(Stream: TStream); // @addr $82E6E0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $82E948
    function RemoveSet(Index: Integer): Boolean; overload; // @unbound
    function RemoveSet(const Name: AnsiString): Boolean; overload; // @unbound @identity RemoveSetByName
    function RemoveSet(Item: TXTerrainSet): Boolean; overload; // @unbound @identity RemoveSetByItem
    function IndexOf(Item: TXTerrainSet): Integer; overload; // @addr $82E6D8 @identity IndexOfSet
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $82E698
    function GetSet(const Name: AnsiString): TXTerrainSet; overload; // @addr $82E650 @identity GetSetByName
    function GetSet(Index: Integer): TXTerrainSet; overload; // @addr $82E628
    function AddSet(Item: TXTerrainSet): Integer; // @addr $82E5F4
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary); // @addr $82E5E8
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary); // @addr $82E5DC
    procedure BuildNull; // @addr $82E5A0
    function GetDefaultSet: TXTerrainSet; // @addr $82E594
    procedure SetDefaultIndex(Index: Integer); // @addr $82E570
    procedure Clear; // @addr $82E540
    destructor Destroy; override; // @addr $82E50C
    constructor Create; // @addr $82E4B4
  public
    TileLibrary: TXTileBlockLibrary; // @offset $1C
    CliffLibrary: TXCliffBlockSetLibrary; // @offset $20
    CurrentIndex: Integer; // @offset $24
    NullSet: TXTerrainSet; // @offset $28
  published
    property TileBlockLibrary: TXTileBlockLibrary read TileLibrary write SetTileBlockLibrary;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read CliffLibrary write SetCliffBlockSetLibrary;
    property NULLTerrainSet: TXTerrainSet read NullSet;
    property DefaultIndex: Integer read CurrentIndex write SetDefaultIndex;
    property DefaultSet: TXTerrainSet read GetDefaultSet;
  end;

  TXTerrainData = class;
  TTerrainDataChangeQuadEvent = procedure(const TD: TXTerrainData; X, Y: Integer) of object;

  TTerrainDataChangeAreaEvent = procedure(const td: TXTerrainData; x1, y1, x2, y2: Integer) of object;
  TXMinMaxQuadInf = record // @size $0C
    MinHeight: Single; // @offset $00
    MaxHeight: Single; // @offset $04
    Valid: Boolean; // @offset $08
  end;

  TXTerrainData = class(TObject) // @size $68
  public
    constructor Create; // @addr $82E998
    procedure Clear; // @unbound
    function MakeTileCalculations: TVector4i; // @unbound
    procedure SetMinHeightData(X, Y: Integer; Value: Single); // @unbound
    procedure SetMaxHeightData(X, Y: Integer; Value: Single); // @unbound
    procedure Unchange; // @unbound
    procedure ResetSmoothHeight; // @unbound
    procedure ResetRandomHeight; // @unbound
    procedure SetMapWidth(Value: Integer); // @unbound
    procedure SetMapHeight(Value: Integer); // @unbound
    procedure SetHMapGenTex(Value: TXHMapGenTex); // @unbound
    function GetLevel(X, Y: Single): ShortInt; // @unbound
    procedure DecLevel(X, Y: Integer; NewLevel, Delta: ShortInt); // @unbound
    procedure UpdateHMap; // @addr $82F5CC
    function GetHMapTexture: TOSWTextureHandle; // @addr $82F86C
    function IsLayerCorrect(X, Y: Integer; Radius: Byte): Boolean; // @addr $8309BC
    function IsCliffChangable(X, Y: Integer; Action: TXCliffApply; Target: ShortInt): Boolean; // @addr $830A8C
    function IsCliffCorrect(X, Y, CenterX, CenterY: Integer): Boolean; // @addr $830B74
    procedure IncTorus(const Brush: TXTerrainUnion; Action: TXCliffApply; Radius: Integer); // @addr $830FCC
    procedure SetLayer(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $8312D0
    procedure DoCorrectWaterLayer(X, Y: Integer; Cliff: ShortInt; var AffectedRadius: Byte); // @addr $8310CC
    procedure SetCliffData(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $831C08
    procedure SetWaterData(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $831E10
    procedure CliffInNeighbourhood(X, Y: Integer; var Value: Byte); // @addr $830754
    destructor Destroy; override; // @addr $82EA30
  public
    Width: Integer; // @offset $04
    Height: Integer; // @offset $08
    BlockSize: Integer; // @offset $0C
    FReserved10: Cardinal; // @offset $10
    Surfaces: array of array of TXTileInf; // @offset $14
    Heights: array of array of Single; // @offset $18
    BlockBounds: array of array of TXMinMaxQuadInf; // @offset $1C
    Cliffs: array of array of TXCliffInf; // @offset $20
    MinHeight: Single; // @offset $24
    MaxHeight: Single; // @offset $28
    BoundsValid: Boolean; // @offset $2C
    Objects: array of array of TXCliffProxy; // @offset $30
    OtherObjects: array of array of TXWaterProxy; // @offset $34
    OnChange: TNotifyEvent; // @offset $38
    OnCellChange: TTerrainDataChangeQuadEvent; // @offset $40
    HeightPixels: PTerrainHeightPixels; // @offset $48
    TextureDirty: Boolean; // @offset $4C
    TextureTarget: Cardinal; // @offset $50
    TextureMode: TXHMapGenTex; // @offset $54
    HeightTexture: TOSWTextureHandle; // @offset $58
    TextureWidth: Integer; // @offset $5C
    TextureHeight: Integer; // @offset $60
    TextureSize: Integer; // @offset $64
    function LinearNeighbour(X, Y: Integer; var First, Second: TVector2L): Boolean; // @addr $831FD8
    procedure SetRampData(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $832264
    procedure SetTileData(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $831AC8
    function CheckDispersion(X, Y: Integer; Value: Single): Boolean; // @addr $82F8C4
    procedure QuadraticSeed(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $82FE94
    procedure SetTile(X, Y: Integer; Value: Byte); // @addr $8326B8
    function IsHeightDataRamped(X, Y: Integer): Boolean; // @addr $832784
    function GetAngleAxisX(X, Y, Step: Integer): Single; // @addr $8328C0
    function GetAngleAxisZ(X, Y, Step: Integer): Single; // @addr $832A2C
    function GetRightHeight(X, Y: Integer): Single; // @addr $82FAB8
    procedure Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte); // @addr $82FD6C
    procedure Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean); // @addr $82F8D0
    procedure RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single); // @addr $8300D4
    function GetCliffInfINum(X, Y: Integer): ShortInt; // @addr $83068C
    function CliffType(X, Y: Integer): ShortInt; // @addr $830818
    procedure DoCorrectHeightLayer(X, Y: Integer); // @addr $8308E8
    procedure UpdateWater(X, Y: Integer); // @addr $830BF8
    procedure IncLevel(X, Y: Integer; NewLevel, Delta: ShortInt); // @addr $830C68
    procedure SetLevel(X, Y: Integer; NewLevel, Value: ShortInt); // @addr $830D8C
    procedure SetWater(X, Y: Integer; Direction, WaterLevel: ShortInt); // @addr $830E78
    function CheckRange(X, Y: Integer): Boolean; // @addr $82EB00
    function IsInRange(X, Y: Integer): Boolean; // @addr $82EB4C
    function IsInRangeExt(X, Y: Integer): Boolean; // @addr $82EB88
    function GetCliffInf(X, Y: Integer): TXCliffInf; // @addr $82ED00 @ida "void __userpurge TXTerrainData_GetCliffInf(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TXCliffInf* Result);"
    function GetColorData(X, Y: Integer): TVector4f; // @addr $82EBC0 @ida "void __userpurge TXTerrainData_GetColorData(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TVector4f* Result);"
    procedure SetColorData(X, Y: Integer; Value: TVector4f); // @addr $82EC0C @ida "void __userpurge TXTerrainData_SetColorData(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TVector4f* Value);"
    function GetTileInf(X, Y: Integer): TXTileInf; // @addr $82EC5C @ida "void __userpurge TXTerrainData_GetTileInf(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TXTileInf* Result);"
    procedure SetTileInf(X, Y: Integer; Value: TXTileInf); // @addr $82ECAC @ida "void __userpurge TXTerrainData_SetTileInf(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TXTileInf* Value);"
    procedure SetCliffInf(X, Y: Integer; Value: TXCliffInf); // @addr $82ED4C @ida "void __userpurge TXTerrainData_SetCliffInf(TXTerrainData* Self@<eax>, int X@<edx>, int Y@<ecx>, TXCliffInf* Value);"
    procedure ResetTileData(Value: Byte); // @addr $82F260
    procedure SetSize(NewWidth, NewHeight: Integer); // @addr $82F4D0
    procedure SaveAsBinary(Stream: TStream); // @addr $8305A0
    procedure LoadAsBinary(Stream: TStream; Legacy: Boolean); // @addr $8302B0
    function GetHeightData(X, Y: Integer): Single; // @addr $82EDCC
    procedure SetHeightData(X, Y: Integer; Value: Single); // @addr $82EE04
    function GetMinHeightData(X, Y: Integer): Single; // @addr $82EE7C
    function GetMaxHeightData(X, Y: Integer): Single; // @addr $82EEE4
    procedure UpdateMinMaxHeightData(X, Y: Integer); // @addr $82EF4C
    function GetMinHeight: Single; // @addr $82F060
    function GetMaxHeight: Single; // @addr $82F114
    function GetCliffProxy(X, Y: Integer): TXCliffProxy; // @addr $82F1C8
    procedure SetCliffProxy(X, Y: Integer; Value: TXCliffProxy); // @addr $82F1EC
    function GetWaterProxy(X, Y: Integer): TXWaterProxy; // @addr $82F214
    procedure SetWaterProxy(X, Y: Integer; Value: TXWaterProxy); // @addr $82F238
    procedure ResetCliffData(Value: Byte); // @addr $82F2F8
    procedure ResetHeightData(Value: Single); // @addr $82F3F8
    procedure ResetProxyData; // @addr $82F490
    procedure DoOnDestroyTerrainData; // @addr $832758
    procedure DoOnChangeTerrainDataQuad(X, Y: Integer); // @addr $83276C
    procedure RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $82F87C
    procedure LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $82F89C
    procedure SetColorsData(X, Y: Integer; Radius: Byte; Circular: Boolean; Mode: TXBrushColorOp; Color: TVector4f; Blend: Boolean; Exponent: Single); // @addr $83171C @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, float Exponent, bool Blend, float *Color, unsigned char Mode, bool Circular, unsigned char Radius);"
  end;

function CheckCliffInfLevel(const Cell: TXCliffInf; Level: ShortInt): ShortInt; // @unbound
function EncirclingRadius(X1, Y1, X2, Y2: Integer; Size: TXBrushSize): Integer; // @unbound

function CalculateRadius(Radius: Byte): Integer; // @addr $82DFC8
procedure SetNullBrush(var Tool: TXTerrainBrush); // @addr $82DFA0
procedure CalculateSignedShifts(Coordinate: Integer; Radius: Byte; var First, Last: Integer); // @addr $82DFF4
function Centre(Coordinate: Integer): Single; // @addr $82E02C
function IsInRange(Value, Minimum, Maximum: Integer): Boolean; // @addr $82E064
procedure NormalizeCliffInf(var Cell: TXCliffInf); // @addr $82E078
function IsNullCliffInf(const Cell: TXCliffInf): Boolean; // @addr $82E0B0
function GetMetrix(const Cell: TXCliffInf): ShortInt; // @addr $82E0C4
function MaxCellValue(const Cell: TXCliffInf): ShortInt; // @addr $82E0CC
function MinCellValue(const Cell: TXCliffInf): ShortInt; // @addr $82E10C
function IsCliffInfCorrect(const Cell: TXCliffInf): Boolean; // @addr $82E14C
function CountOfCells(const Cell: TXCliffInf; Offset: ShortInt): Byte; overload; // @addr $82E170
function CountOfCells(const Cell: TXCliffInf; Value: Boolean): Byte; overload; // @addr $82E1AC @identity CountOfCellFlags

procedure ArrangeLibMatsByPriority(MaterialLibrary: TOSWMaterialLibrary; TerrainSet: TXTerrainSet; TileBlocks: TXTileBlockLibrary); // @addr $82DB18

implementation

uses OSWSerializer, OSWVectorLists, OSWUtils, OSWOpenGL, OSWXOpenGL, OSWApplicationFileIO;

{ @routine $82DB18 ArrangeLibMatsByPriority }
procedure ArrangeLibMatsByPriority(MaterialLibrary: TOSWMaterialLibrary; TerrainSet: TXTerrainSet; TileBlocks: TXTileBlockLibrary);
var
  I, Index, NewIndex: Integer;
  Names: TStringList;
  Order: TIntegerList;
  Saved: TOSWMaterialLibrary;
  AlphaIndices: array of Integer;

  // @nested $82DAB4 IsTileBlockIn
  function IsTileBlockIn(Tile: TXTileBlock; TerrainSet: TXTerrainSet): Boolean; // @addr $82DAB4
  var
    I: Integer;
  begin
    Result := False;
    if Tile <> nil then
      for I := 0 to TerrainSet.Count - 1 do
        if (TerrainSet.GetTileBlock(I) <> nil) and (TerrainSet.GetTileBlock(I).FTileBlockName = Tile.FTileBlockName) then
        begin
          Result := True;
          Break;
        end;
  end;

begin
  if (MaterialLibrary <> nil) and (TerrainSet <> nil) then
  begin
    SetLength(AlphaIndices, MaterialLibrary.Materials.Count + 1);
    for I := 0 to MaterialLibrary.Materials.Count - 1 do AlphaIndices[I] := -1;
    NewIndex := 0;
    Names := TStringList.Create;
    Order := TIntegerList.Create;
    for I := 0 to TerrainSet.Count - 1 do
    begin
      if TerrainSet.GetTileBlock(I) = nil then Continue;
      case TerrainSet.GetTileBlock(I).FTileScheme of
        tsSingle:
          begin
            Index := TerrainSet.GetTileBlock(I).FLibMatIndex;
            if Index < MaterialLibrary.Materials.Count then
            begin
              Order.Add(Index);
              Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
              TerrainSet.GetTileBlock(I).FLibMatIndex := NewIndex;
              Inc(NewIndex);
            end;
          end;
        tsDouble:
          begin
            Index := TerrainSet.GetTileBlock(I).FAlphaLibMatIndex;
            if Index < MaterialLibrary.Materials.Count then
            begin
              if AlphaIndices[Index] = -1 then
              begin
                Order.Add(Index);
                Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
                AlphaIndices[Index] := NewIndex;
                Inc(NewIndex);
              end;
              TerrainSet.GetTileBlock(I).FAlphaLibMatIndex := AlphaIndices[Index];
              Index := TerrainSet.GetTileBlock(I).FLibMatIndex;
              if Index < MaterialLibrary.Materials.Count then
              begin
                Order.Add(Index);
                Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
                TerrainSet.GetTileBlock(I).FLibMatIndex := NewIndex;
                Inc(NewIndex);
              end;
            end;
          end;
      end;
    end;
    for I := 0 to TileBlocks.Count - 1 do
    begin
      if (TileBlocks.List^[I] = nil) or IsTileBlockIn(TXTileBlock(TileBlocks.List^[I]), TerrainSet) then Continue;
      case TXTileBlock(TileBlocks.List^[I]).FTileScheme of
        tsSingle:
          begin
            Index := TXTileBlock(TileBlocks.List^[I]).FLibMatIndex;
            if Index < MaterialLibrary.Materials.Count then
            begin
              Order.Add(Index);
              TXTileBlock(TileBlocks.List^[I]).FLibMatIndex := NewIndex;
              Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
              Inc(NewIndex);
            end;
          end;
        tsDouble:
          begin
            Index := TXTileBlock(TileBlocks.List^[I]).FAlphaLibMatIndex;
            if Index < MaterialLibrary.Materials.Count then
            begin
              if AlphaIndices[Index] = -1 then
              begin
                Order.Add(Index);
                TXTileBlock(TileBlocks.List^[I]).FAlphaLibMatIndex := NewIndex;
                Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
                AlphaIndices[Index] := NewIndex;
                Inc(NewIndex);
              end;
              TXTileBlock(TileBlocks.List^[I]).FAlphaLibMatIndex := AlphaIndices[Index];
              Index := TXTileBlock(TileBlocks.List^[I]).FLibMatIndex;
              if Index < MaterialLibrary.Materials.Count then
              begin
                Order.Add(Index);
                TXTileBlock(TileBlocks.List^[I]).FLibMatIndex := NewIndex;
                Names.Add(MaterialLibrary.Materials.GetItems(Index).Name);
                Inc(NewIndex);
              end;
            end;
          end;
      end;
    end;
    Saved := TOSWMaterialLibrary.Create(MaterialLibrary);
    Saved.SetMaterials(MaterialLibrary.Materials);
    for I := 0 to Order.Count - 1 do
      if (I < MaterialLibrary.Materials.Count) and (Order.Get(I) < Saved.Materials.Count) then
        MaterialLibrary.Materials.SetItems(I, Saved.Materials.GetItems(Order.Get(I)));
    Saved.Materials.Clear;
    Saved.Free;
    for I := 0 to Order.Count - 1 do
      if I < MaterialLibrary.Materials.Count then MaterialLibrary.Materials.GetItems(I).SetName(Names[I]);
    Names.Free;
    Order.Free;
    AlphaIndices := nil;
  end;
end;
{ @end $82DB18 }

{ @routine $82DFA0 SetNullBrush }
procedure SetNullBrush(var Tool: TXTerrainBrush);
begin
  Tool.SurfaceIndex := -1;
  Tool.CliffIndex := -1;
  Tool.EdgeIndex := -1;
  Tool.Ramp := False;
  Tool.Action := caNone;
  Tool.SampleLevel := 0;
  Tool.Radius := 0;
  Tool.Circular := False;
end;
{ @end $82DFA0 }

{ @routine $82DFC8 CalculateRadius }
function CalculateRadius(Radius: Byte): Integer;
begin
  Result := Ceil(Radius / 2) * 2 + 1;
end;
{ @end $82DFC8 }

{ @routine $82DFF4 CalculateSignedShifts }
procedure CalculateSignedShifts(Coordinate: Integer; Radius: Byte; var First, Last: Integer);
var Diameter: Integer;
begin
  Diameter := CalculateRadius(Radius);
  if Odd(Coordinate) then
  begin
    First := -(Diameter - 1);
    Last := Diameter;
  end
  else
  begin
    First := -Diameter;
    Last := Diameter - 1;
  end;
end;
{ @end $82DFF4 }

{ @routine $82E02C Centre }
function Centre(Coordinate: Integer): Single;
var First, Last: Integer;
begin
  CalculateSignedShifts(Coordinate, 0, First, Last);
  Result := Coordinate + (First + Last);
end;
{ @end $82E02C }

{ @routine $82E064 IsInRange }
function IsInRange(Value, Minimum, Maximum: Integer): Boolean;
begin
  Result := (Minimum <= Maximum) and (Minimum <= Value) and (Value <= Maximum);
end;
{ @end $82E064 }

{ @routine $82E078 NormalizeCliffInf }
procedure NormalizeCliffInf(var Cell: TXCliffInf);
var X, Y: Byte; Level: ShortInt;
begin
  Level := MinCellValue(Cell);
  if Abs(Level) > 0 then
    for X := 0 to 1 do
      for Y := 0 to 1 do Cell.Corners[X, Y] := Cell.Corners[X, Y] - Level;
end;
{ @end $82E078 }

{ @routine $82E0B0 IsNullCliffInf }
function IsNullCliffInf(const Cell: TXCliffInf): Boolean;
begin
  Result := MaxCellValue(Cell) = 0;
end;
{ @end $82E0B0 }

{ @routine $82E0C4 GetMetrix }
function GetMetrix(const Cell: TXCliffInf): ShortInt;
begin
  Result := MinCellValue(Cell);
end;
{ @end $82E0C4 }

function CheckCliffInfLevel(const Cell: TXCliffInf; Level: ShortInt): ShortInt;
var
  X, Y: Byte;
  Delta: Integer;
begin
  Result := 0;
  for X := 0 to 1 do
    for Y := 0 to 1 do
    begin
      if Abs(Result) <> 0 then Exit;
      Delta := Abs(Level - Cell.Corners[X, Y]);
      if Abs(Delta) <= 2 then Result := 0
      else Result := OSWGeometry.Sign(Delta);
    end;
end;

{ @routine $82E0CC MaxCellValue }
function MaxCellValue(const Cell: TXCliffInf): ShortInt;
var X, Y: Byte;
begin
  Result := Cell.Corners[0, 0];
  for X := 0 to 1 do
    for Y := 0 to 1 do Result := Max(Result, Cell.Corners[X, Y]);
end;
{ @end $82E0CC }

{ @routine $82E10C MinCellValue }
function MinCellValue(const Cell: TXCliffInf): ShortInt;
var X, Y: Byte;
begin
  Result := Cell.Corners[0, 0];
  for X := 0 to 1 do
    for Y := 0 to 1 do Result := Min(Result, Cell.Corners[X, Y]);
end;
{ @end $82E10C }

{ @routine $82E14C IsCliffInfCorrect }
function IsCliffInfCorrect(const Cell: TXCliffInf): Boolean;
begin
  Result := MaxCellValue(Cell) - MinCellValue(Cell) <= 2;
end;
{ @end $82E14C }

{ @routine $82E170 CountOfCells }
function CountOfCells(const Cell: TXCliffInf; Offset: ShortInt): Byte;
begin
  Result := 0;
  Offset := Offset + MinCellValue(Cell);
  if Cell.Corners[0, 0] = Offset then Inc(Result);
  if Cell.Corners[0, 1] = Offset then Inc(Result);
  if Cell.Corners[1, 0] = Offset then Inc(Result);
  if Cell.Corners[1, 1] = Offset then Inc(Result);
end;
{ @end $82E170 }

{ @routine $82E1AC CountOfCellFlags }
function CountOfCells(const Cell: TXCliffInf; Value: Boolean): Byte; // @identity CountOfCellFlags
begin
  Result := 0;
  if Cell.Flags[0, 0] = Value then Inc(Result);
  if Cell.Flags[0, 1] = Value then Inc(Result);
  if Cell.Flags[1, 0] = Value then Inc(Result);
  if Cell.Flags[1, 1] = Value then Inc(Result);
end;
{ @end $82E1AC }

function EncirclingRadius(X1, Y1, X2, Y2: Integer; Size: TXBrushSize): Integer;
begin
  Result := Math.Ceil((Max(Abs(X1 - X2), Abs(Y1 - Y2)) + (2 * Ord(Size) + 1)) / 2);
end;

{ @routine $82E1CC TXTerrainSet_Create }
constructor TXTerrainSet.Create;
begin
  Name := '';
  FDefaultIndex := 0;
  NullTile := nil;
  NullCliff := nil;
  Tiles := TPersistentObjectList.Create;
  Tiles.ReleaseStorageOnClear := False;
  Cliffs := TPersistentObjectList.Create;
  Cliffs.ReleaseStorageOnClear := False;
  inherited Create;
end;
{ @end $82E1CC }

{ @routine $82E244 TXTerrainSet_Destroy }
destructor TXTerrainSet.Destroy;
begin
  Tiles.Free;
  Tiles := nil;
  Cliffs.Free;
  Cliffs := nil;
  inherited Destroy;
end;
{ @end $82E244 }

procedure TXTerrainSet.Clear;
begin
  Tiles.Clear;
  Cliffs.Clear;
  PutDefaultIntoCountRange;
end;

{ @routine $82E284 TXTerrainSet_SetMaterialLibrary }
procedure TXTerrainSet.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to Count - 1 do
    if Assigned(GetCliffBlockSet(I)) then GetCliffBlockSet(I).SetMaterialLibrary(Value);
end;
{ @end $82E284 }

{ @routine $82E2C8 TXTerrainSet_SetDefaultIndex }
procedure TXTerrainSet.SetDefaultIndex(Index: Integer);
begin
  PutDefaultIntoCountRange;
  if IsInRange(Index, 0, Count - 1) then FDefaultIndex := Index;
end;
{ @end $82E2C8 }

{ @routine $82E2F4 TXTerrainSet_GetTileBlock }
function TXTerrainSet.GetTileBlock(Index: Integer): TXTileBlock;
begin
  if IsInRange(Index, 0, Count - 1) then
  begin
    Result := TXTileBlock(Tiles[Index]);
    if not Assigned(Result) then Result := NullTile;
  end
  else Result := NullTile;
end;
{ @end $82E2F4 }

{ @routine $82E32C TXTerrainSet_SetTileBlock }
procedure TXTerrainSet.SetTileBlock(Index: Integer; Value: TXTileBlock);
begin
  if Assigned(Value) then
    if IsInRange(Index, 0, Count - 1) then Tiles[Index] := Value;
end;
{ @end $82E32C }

{ @routine $82E360 TXTerrainSet_GetCliffBlockSet }
function TXTerrainSet.GetCliffBlockSet(Index: Integer): TXCliffBlockSet;
begin
  if IsInRange(Index, 0, Count - 1) then
  begin
    Result := TXCliffBlockSet(Cliffs[Index]);
    if not Assigned(Result) then Result := NullCliff;
    if not Result.Loaded then Result.Load;
  end
  else Result := NullCliff;
end;
{ @end $82E360 }

{ @routine $82E3AC TXTerrainSet_SetCliffBlockSet }
procedure TXTerrainSet.SetCliffBlockSet(Index: Integer; Value: TXCliffBlockSet);
begin
  if IsInRange(Index, 0, Count - 1) then Cliffs[Index] := Value;
end;
{ @end $82E3AC }

{ @routine $82E3DC TXTerrainSet_GetCount }
function TXTerrainSet.GetCount: Integer;
begin
  Result := Tiles.Count;
end;
{ @end $82E3DC }

{ @routine $82E3E4 TXTerrainSet_GetDefaultTileBlock }
function TXTerrainSet.GetDefaultTileBlock: TXTileBlock;
begin
  PutDefaultIntoCountRange;
  Result := GetTileBlock(DefaultIndex);
end;
{ @end $82E3E4 }

{ @routine $82E3FC TXTerrainSet_GetDefaultCliffBlockSet }
function TXTerrainSet.GetDefaultCliffBlockSet: TXCliffBlockSet;
begin
  PutDefaultIntoCountRange;
  Result := GetCliffBlockSet(DefaultIndex);
end;
{ @end $82E3FC }

{ @routine $82E414 TXTerrainSet_PutDefaultIntoCountRange }
procedure TXTerrainSet.PutDefaultIntoCountRange;
begin
  if not IsInRange(FDefaultIndex, 0, Count - 1) then FDefaultIndex := -1;
end;
{ @end $82E414 }

function TXTerrainSet.IndexOf(Tile: TXTileBlock): Integer;
begin
  Result := Tiles.IndexOf(Tile);
end;

function TXTerrainSet.IndexOf(Cliff: TXCliffBlockSet): Integer; // @identity IndexOfCliffBlockSet
begin
  Result := Cliffs.IndexOf(Cliff);
end;

{ @routine $82E438 TXTerrainSet_FindTileBlock }
function TXTerrainSet.FindTileBlock(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Tiles.Count - 1 do
    if TXTileBlock(Tiles.List^[I]).FTileBlockName = Name then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $82E438 }

function TXTerrainSet.FindCliffBlockSet(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Cliffs.Count - 1 do
    if Assigned(Cliffs.List^[I]) then
      if TXCliffBlockSet(Cliffs.List^[I]).Name = Name then
      begin
        Result := I;
        Break;
      end;
end;

function TXTerrainSet.Swap(First, Second: Integer): Boolean;
var
  Tile: TXTileBlock;
  Cliff: TXCliffBlockSet;
begin
  Result := False;
  if (First <> Second) and IsInRange(First, 0, Count - 1) and IsInRange(Second, 0, Count - 1) then
  begin
    Tile := GetTileBlock(First);
    Cliff := GetCliffBlockSet(Second);
    SetTileBlock(First, GetTileBlock(Second));
    SetTileBlock(Second, Tile);
    SetCliffBlockSet(First, GetCliffBlockSet(Second));
    SetCliffBlockSet(Second, Cliff);
    Result := True;
  end;
end;

{ @routine $82E480 TXTerrainSet_AddItem }
function TXTerrainSet.AddItem(Tile: TXTileBlock; Cliff: TXCliffBlockSet): Integer;
begin
  Result := -1;
  if Assigned(Tile) then
  begin
    Tiles.Add(Tile);
    Cliffs.Add(Cliff);
    Result := Tiles.IndexOf(Tile);
  end;
end;
{ @end $82E480 }

function TXTerrainSet.RemoveItem(Index: Integer): Boolean;
begin
  Result := False;
  if IsInRange(Index, 0, Count - 1) then
  begin
    // The shipped routine deletes twice from the tile list.
    Tiles.Delete(Index);
    Tiles.Delete(Index);
  end;
end;

procedure TXTerrainSet.SaveAsBinary(Stream: TStream);
begin
end;

procedure TXTerrainSet.LoadAsBinary(Stream: TStream);
begin
end;

{ @routine $82E4B4 TXTerrainSetLibrary_Create }
constructor TXTerrainSetLibrary.Create;
begin
  inherited Create;
  CurrentIndex := -1;
  SetTileBlockLibrary(nil);
  SetCliffBlockSetLibrary(nil);
  NullSet := nil;
  ReleaseStorageOnClear := False;
end;
{ @end $82E4B4 }

{ @routine $82E50C TXTerrainSetLibrary_Destroy }
destructor TXTerrainSetLibrary.Destroy;
begin
  NullSet.Free;
  Clear;
  inherited Destroy;
end;
{ @end $82E50C }

{ @routine $82E540 TXTerrainSetLibrary_Clear }
procedure TXTerrainSetLibrary.Clear;
var
  I: Integer;
  Item: TXTerrainSet;
begin
  for I := Count - 1 downto 0 do
  begin
    Item := TXTerrainSet(List^[I]);
    Delete(I);
    Item.Destroy;
  end;
end;
{ @end $82E540 }

{ @routine $82E570 TXTerrainSetLibrary_SetDefaultIndex }
procedure TXTerrainSetLibrary.SetDefaultIndex(Index: Integer);
begin
  CurrentIndex := Index;
  if not IsInRange(Index, 0, Count - 1) then CurrentIndex := -1;
end;
{ @end $82E570 }

{ @routine $82E594 TXTerrainSetLibrary_GetDefaultSet }
function TXTerrainSetLibrary.GetDefaultSet: TXTerrainSet;
begin
  Result := GetSet(CurrentIndex);
end;
{ @end $82E594 }

{ @routine $82E5A0 TXTerrainSetLibrary_BuildNull }
procedure TXTerrainSetLibrary.BuildNull;
begin
  if not Assigned(NullSet) and Assigned(TileLibrary) and Assigned(CliffLibrary) then
  begin
    NullSet := TXTerrainSet.Create;
    NullSet.NullTile := TileLibrary.FNULLTileBlock;
    NullSet.NullCliff := CliffLibrary.NullSet;
  end;
end;
{ @end $82E5A0 }

{ @routine $82E5DC TXTerrainSetLibrary_SetTileBlockLibrary }
procedure TXTerrainSetLibrary.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
  TileLibrary := Value;
  BuildNull;
end;
{ @end $82E5DC }

{ @routine $82E5E8 TXTerrainSetLibrary_SetCliffBlockSetLibrary }
procedure TXTerrainSetLibrary.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);
begin
  CliffLibrary := Value;
  BuildNull;
end;
{ @end $82E5E8 }

{ @routine $82E5F4 TXTerrainSetLibrary_AddSet }
function TXTerrainSetLibrary.AddSet(Item: TXTerrainSet): Integer;
begin
  Result := -1;
  if Assigned(Item) and (IndexOf(Item.Name) < 0) then
  begin
    Add(Item);
    Result := IndexOf(Item);
  end;
end;
{ @end $82E5F4 }

function TXTerrainSetLibrary.RemoveSet(Index: Integer): Boolean;
begin
  Result := False;
  if IsInRange(Index, 0, Count - 1) then
  begin
    Delete(Index);
    Result := True;
  end;
end;

function TXTerrainSetLibrary.RemoveSet(const Name: AnsiString): Boolean; // @identity RemoveSetByName
begin
  Result := RemoveSet(GetSet(Name));
end;

function TXTerrainSetLibrary.RemoveSet(Item: TXTerrainSet): Boolean; // @identity RemoveSetByItem
begin
  Result := False;
  if Assigned(Item) then Result := Remove(Item) > -1;
end;

{ @routine $82E628 TXTerrainSetLibrary_GetSet }
function TXTerrainSetLibrary.GetSet(Index: Integer): TXTerrainSet;
begin
  if IsInRange(Index, 0, Count - 1) then Result := TXTerrainSet(List^[Index])
  else Result := NullSet;
end;
{ @end $82E628 }

{ @routine $82E650 TXTerrainSetLibrary_GetSetByName }
function TXTerrainSetLibrary.GetSet(const Name: AnsiString): TXTerrainSet; // @identity GetSetByName
var
  I: Integer;
begin
  Result := NullSet;
  for I := 0 to Count - 1 do
  begin
    if TXTerrainSet(List^[I]).Name = Name then
    begin
      Result := TXTerrainSet(List^[I]);
      Break;
    end;
  end;
end;
{ @end $82E650 }

{ @routine $82E698 TXTerrainSetLibrary_IndexOf }
function TXTerrainSetLibrary.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXTerrainSet(List^[I]).Name = Name then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $82E698 }

{ @routine $82E6D8 TXTerrainSetLibrary_IndexOfSet }
function TXTerrainSetLibrary.IndexOf(Item: TXTerrainSet): Integer; // @identity IndexOfSet
begin
  Result := inherited IndexOf(Item);
end;
{ @end $82E6D8 }

{ @routine $82E6E0 TXTerrainSetLibrary_LoadFromStream }
procedure TXTerrainSetLibrary.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Blocks, Block: TOSWParserStruct;
  I, J, Index: Integer;
  SetName, Value: AnsiString;
  Item: TXTerrainSet;
  UnreferencedLocals: array[0..7] of Byte; // Between the strings and the exception frame.
begin
  Clear;
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      if not Node.DoAsString(Value, 'SetName') then Continue;
      SetName := Value;
      if IndexOf(SetName) > -1 then Continue;
      Item := TXTerrainSet.Create;
      Item.Name := SetName;
      Item.NullTile := TileLibrary.FNULLTileBlock;
      Item.NullCliff := CliffLibrary.NullSet;
      Blocks := Node.GetChild('blocks');
      if Assigned(Blocks) then
        for J := 0 to Blocks.GetCount - 1 do
        begin
          Block := Blocks.GetChildByIndex(J);
          Index := Item.AddItem(TileLibrary.FNULLTileBlock, CliffLibrary.NullSet);
          if Index < 0 then Continue;
          if Block.DoAsString(Value, 'TileBlock') then Item.SetTileBlock(Index, TileLibrary.GetTileBlock(Value));
          if Block.DoAsString(Value, 'CliffBlockSet') then Item.SetCliffBlockSet(Index, CliffLibrary.GetSet(Value));
        end;
      Index := -1;
      Node.DoAsInteger(Index, 'DefaultIndex');
      Item.SetDefaultIndex(Index);
      AddSet(Item);
    end;
    Parser.Free;
    SetDefaultIndex(0);
  end;
end;
{ @end $82E6E0 }

{ @routine $82E948 TXTerrainSetLibrary_LoadFromFile }
procedure TXTerrainSetLibrary.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  try
    Stream := CreateFileStream(FileName, 0, False);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $82E948 }

{ @routine $82E998 TXTerrainData_Create }
constructor TXTerrainData.Create;
begin
  inherited Create;
  Width := 0;
  Height := 0;
  BlockSize := 8;
  OnChange := nil;
  OnCellChange := nil;
  MinHeight := 0;
  MaxHeight := 0;
  BoundsValid := False;
  TextureSize := 0;
  TextureWidth := 0;
  TextureHeight := 0;
  HeightPixels := nil;
  TextureDirty := True;
  HeightTexture := TOSWTextureHandle.Create;
  TextureTarget := $0DE1;
  TextureMode := hmapTex2D;
end;
{ @end $82E998 }

{ @routine $82EA30 TXTerrainData_Destroy }
destructor TXTerrainData.Destroy;
begin
  DoOnDestroyTerrainData;
  SetLength(Surfaces, 0);
  SetLength(Heights, 0);
  SetLength(BlockBounds, 0);
  SetLength(Cliffs, 0);
  SetLength(Objects, 0);
  SetLength(OtherObjects, 0);
  HeightTexture.Free;
  if HeightPixels <> nil then FreeMem(HeightPixels);
  inherited Destroy;
end;
{ @end $82EA30 }

procedure TXTerrainData.Clear;
begin
  DoOnDestroyTerrainData;
  SetLength(Surfaces, 0);
  SetLength(Heights, 0);
  SetLength(BlockBounds, 0);
  SetLength(Cliffs, 0);
  SetLength(Objects, 0);
  SetLength(OtherObjects, 0);
  MinHeight := 0;
  MaxHeight := 0;
  BoundsValid := False;
  TextureDirty := True;
end;

function TXTerrainData.MakeTileCalculations: TVector4i;
var
  X, Y, I: Integer;

  function Norm(const Tile: TXTileInf): Byte;
  var
    Materials: set of Byte;
    Index: Byte;
  begin
    Materials := [];
    Include(Materials, Tile.Corners[0, 0]);
    Include(Materials, Tile.Corners[0, 1]);
    Include(Materials, Tile.Corners[1, 0]);
    Include(Materials, Tile.Corners[1, 1]);
    Result := 0;
    for Index := 0 to 255 do
      if Index in Materials then Inc(Result);
  end;

begin
  for I := 0 to 3 do Result[I] := 0;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
      Inc(Result[Norm(Surfaces[X, Y]) - 1]);
end;

{ @routine $82EB00 TXTerrainData_CheckRange }
function TXTerrainData.CheckRange(X, Y: Integer): Boolean;
var W, H: Integer;
begin
  W := Width div 2;
  H := Height div 2;
  Result := IsInRangeI(X, -W, W) and IsInRangeI(Y, -H, H);
end;
{ @end $82EB00 }

{ @routine $82EB4C TXTerrainData_IsInRange }
function TXTerrainData.IsInRange(X, Y: Integer): Boolean;
begin
  Result := IsInRangeI(X, 0, Width * 2 - 1) and IsInRangeI(Y, 0, Height * 2 - 1);
end;
{ @end $82EB4C }

{ @routine $82EB88 TXTerrainData_IsInRangeExt }
function TXTerrainData.IsInRangeExt(X, Y: Integer): Boolean;
begin
  Result := IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1);
end;
{ @end $82EB88 }

{ @routine $82EBC0 TXTerrainData_GetColorData }
function TXTerrainData.GetColorData(X, Y: Integer): TVector4f;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Surfaces[X, Y].Color
  else Result := cNullTileInf.Color;
end;
{ @end $82EBC0 }

{ @routine $82EC0C TXTerrainData_SetColorData }
procedure TXTerrainData.SetColorData(X, Y: Integer; Value: TVector4f);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
  begin
    Surfaces[X, Y].Color := Value;
    DoOnChangeTerrainDataQuad(X, Y);
  end;
end;
{ @end $82EC0C }

{ @routine $82EC5C TXTerrainData_GetTileInf }
function TXTerrainData.GetTileInf(X, Y: Integer): TXTileInf;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Surfaces[X, Y]
  else Result := cNullTileInf;
end;
{ @end $82EC5C }

{ @routine $82ECAC TXTerrainData_SetTileInf }
procedure TXTerrainData.SetTileInf(X, Y: Integer; Value: TXTileInf);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
  begin
    Surfaces[X, Y] := Value;
    DoOnChangeTerrainDataQuad(X, Y);
  end;
end;
{ @end $82ECAC }

{ @routine $82ED00 TXTerrainData_GetCliffInf }
function TXTerrainData.GetCliffInf(X, Y: Integer): TXCliffInf;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Cliffs[X, Y]
  else Result := cNullCliffInf;
end;
{ @end $82ED00 }

{ @routine $82ED4C TXTerrainData_SetCliffInf }
procedure TXTerrainData.SetCliffInf(X, Y: Integer; Value: TXCliffInf);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
  begin
    Cliffs[X, Y] := Value;
    BlockBounds[X div BlockSize, (Height - Y) div BlockSize].Valid := False;
    BoundsValid := False;
    TextureDirty := True;
    DoOnChangeTerrainDataQuad(X, Y);
  end;
end;
{ @end $82ED4C }

{ @routine $82EDCC TXTerrainData_GetHeightData }
function TXTerrainData.GetHeightData(X, Y: Integer): Single;
begin
  if (X > -1) and (X < Width + 1) and (Y > -1) and (Y < Height + 1) then
    Result := Heights[X, Y]
  else Result := 0;
end;
{ @end $82EDCC }

{ @routine $82EE04 TXTerrainData_SetHeightData }
procedure TXTerrainData.SetHeightData(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < Width + 1) and (Y > -1) and (Y < Height + 1) then
  begin
    Heights[X, Y] := Value;
    if High(BlockBounds) > 0 then
      BlockBounds[X div BlockSize, Y div BlockSize].Valid := False;
    BoundsValid := False;
    TextureDirty := True;
    DoOnChangeTerrainDataQuad(X, Y);
  end;
end;
{ @end $82EE04 }

{ @routine $82EE7C TXTerrainData_GetMinHeightData }
function TXTerrainData.GetMinHeightData(X, Y: Integer): Single;
begin
  if (X > -1) and (X < Width div BlockSize + 1) and
     (Y > -1) and (Y < Height div BlockSize + 1) then
  begin
    with BlockBounds[X, Y] do
      if not Valid then UpdateMinMaxHeightData(X, Y);
    Result := BlockBounds[X, Y].MinHeight;
  end
  else Result := 0;
end;
{ @end $82EE7C }

procedure TXTerrainData.SetMinHeightData(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < Width div BlockSize + 1) and
     (Y > -1) and (Y < Height div BlockSize + 1) then
    BlockBounds[X, Y].MinHeight := Value;
end;

{ @routine $82EEE4 TXTerrainData_GetMaxHeightData }
function TXTerrainData.GetMaxHeightData(X, Y: Integer): Single;
begin
  if (X > -1) and (X < Width div BlockSize + 1) and
     (Y > -1) and (Y < Height div BlockSize + 1) then
  begin
    with BlockBounds[X, Y] do
      if not Valid then UpdateMinMaxHeightData(X, Y);
    Result := BlockBounds[X, Y].MaxHeight;
  end
  else Result := 0;
end;
{ @end $82EEE4 }

procedure TXTerrainData.SetMaxHeightData(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < Width div BlockSize + 1) and
     (Y > -1) and (Y < Height div BlockSize + 1) then
    BlockBounds[X, Y].MaxHeight := Value;
end;

{ @routine $82EF4C TXTerrainData_UpdateMinMaxHeightData }
procedure TXTerrainData.UpdateMinMaxHeightData(X, Y: Integer);
var
  I, J: Integer;
  H: Single;
begin
  BlockBounds[X, Y].MinHeight := 3.4E38;
  BlockBounds[X, Y].MaxHeight := -3.4E38;
  for I := X * BlockSize to (X + 1) * BlockSize do
    for J := Y * BlockSize to (Y + 1) * BlockSize do
    begin
      H := GetHeightData(I, J);
      H := GetCliffInf(I, Height - J).Corners[0, 0] + H;
      if H < BlockBounds[X, Y].MinHeight then BlockBounds[X, Y].MinHeight := H;
      if H > BlockBounds[X, Y].MaxHeight then BlockBounds[X, Y].MaxHeight := H;
    end;
  BlockBounds[X, Y].Valid := True;
end;
{ @end $82EF4C }

{ @routine $82F060 TXTerrainData_GetMinHeight }
function TXTerrainData.GetMinHeight: Single;
var
  X, Y: Integer;
  Low, High: Single;
begin
  if not BoundsValid then
  begin
    MinHeight := 3.4E38;
    MaxHeight := -3.4E38;
    for X := 0 to Width div BlockSize do
      for Y := 0 to Height div BlockSize do
      begin
        Low := GetMinHeightData(X, Y);
        High := GetMaxHeightData(X, Y);
        if Low < MinHeight then MinHeight := Low;
        if High > MaxHeight then MaxHeight := High;
      end;
    BoundsValid := True;
    Result := MinHeight;
  end
  else Result := MinHeight;
end;
{ @end $82F060 }

{ @routine $82F114 TXTerrainData_GetMaxHeight }
function TXTerrainData.GetMaxHeight: Single;
var
  X, Y: Integer;
  Low, High: Single;
begin
  if not BoundsValid then
  begin
    MinHeight := 3.4E38;
    MaxHeight := -3.4E38;
    for X := 0 to Width div BlockSize do
      for Y := 0 to Height div BlockSize do
      begin
        Low := GetMinHeightData(X, Y);
        High := GetMaxHeightData(X, Y);
        if Low < MinHeight then MinHeight := Low;
        if High > MaxHeight then MaxHeight := High;
      end;
    BoundsValid := True;
    Result := MaxHeight;
  end
  else Result := MaxHeight;
end;
{ @end $82F114 }

{ @routine $82F1C8 TXTerrainData_GetCliffProxy }
function TXTerrainData.GetCliffProxy(X, Y: Integer): TXCliffProxy;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Objects[X, Y]
  else Result := nil;
end;
{ @end $82F1C8 }

{ @routine $82F1EC TXTerrainData_SetCliffProxy }
procedure TXTerrainData.SetCliffProxy(X, Y: Integer; Value: TXCliffProxy);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Objects[X, Y] := Value;
end;
{ @end $82F1EC }

{ @routine $82F214 TXTerrainData_GetWaterProxy }
function TXTerrainData.GetWaterProxy(X, Y: Integer): TXWaterProxy;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := OtherObjects[X, Y]
  else Result := nil;
end;
{ @end $82F214 }

{ @routine $82F238 TXTerrainData_SetWaterProxy }
procedure TXTerrainData.SetWaterProxy(X, Y: Integer; Value: TXWaterProxy);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    OtherObjects[X, Y] := Value;
end;
{ @end $82F238 }

procedure TXTerrainData.Unchange;
var
  X, Y: Integer;
begin
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
      Cliffs[X, Y].NeedsUpdate := False;
end;

{ @routine $82F260 TXTerrainData_ResetTileData }
procedure TXTerrainData.ResetTileData(Value: Byte);
var X, Y: Integer;
begin
  Randomize;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      with Surfaces[X, Y] do
      begin
        Corners[0, 0] := Value;
        Corners[1, 0] := Value;
        Corners[0, 1] := Value;
        Corners[1, 1] := Value;
        Variant := Random(256);
        Color := cNullTileInf.Color;
      end;
      DoOnChangeTerrainDataQuad(X, Y);
    end;
end;
{ @end $82F260 }

{ @routine $82F2F8 TXTerrainData_ResetCliffData }
procedure TXTerrainData.ResetCliffData(Value: Byte);
var
  X, Y: Integer;
begin
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      with Cliffs[X, Y] do
      begin
        Level := Value;
        Mode := 0;
        Corners[0, 0] := Value;
        Corners[1, 0] := Value;
        Corners[0, 1] := Value;
        Corners[1, 1] := Value;
        EdgeY := -1;
        EdgeX := -1;
        NeedsUpdate := False;
      end;
      DoOnChangeTerrainDataQuad(X, Y);
    end;
  if High(BlockBounds) > 0 then
    for X := 0 to Width div BlockSize do
      for Y := 0 to Height div BlockSize do
        with BlockBounds[X, Y] do Valid := False;
  BoundsValid := False;
  TextureDirty := True;
end;
{ @end $82F2F8 }

{ @routine $82F3F8 TXTerrainData_ResetHeightData }
procedure TXTerrainData.ResetHeightData(Value: Single);
var
  X, Y: Integer;
begin
  for X := 0 to Width do
    for Y := 0 to Height do
      SetHeightData(X, Y, Value);
  for X := 0 to Width div BlockSize do
    for Y := 0 to Height div BlockSize do
      BlockBounds[X, Y].Valid := False;
  BoundsValid := False;
  TextureDirty := True;
end;
{ @end $82F3F8 }

{ @routine $82F490 TXTerrainData_ResetProxyData }
procedure TXTerrainData.ResetProxyData;
var
  X, Y: Integer;
begin
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      Objects[X, Y] := nil;
      OtherObjects[X, Y] := nil;
    end;
end;
{ @end $82F490 }

procedure TXTerrainData.ResetSmoothHeight;
var
  X, Y: Integer;
begin
  for X := -Width div 8 to Width div 8 do
    for Y := -Height div 8 to Height div 8 do
      Smooth(X * 4, Y * 4, False, 4);
end;

{ @routine $82F4D0 TXTerrainData_SetSize }
procedure TXTerrainData.SetSize(NewWidth, NewHeight: Integer);
begin
  DoOnDestroyTerrainData;
  Width := NewWidth;
  Height := NewHeight;
  SetLength(Surfaces, Width, Height);
  SetLength(Heights, Width + 1, Height + 1);
  SetLength(BlockBounds, Width div BlockSize + 1, Height div BlockSize + 1);
  SetLength(Cliffs, Width, Height);
  SetLength(Objects, Width, Height);
  SetLength(OtherObjects, Width, Height);
  ResetTileData(0);
  ResetCliffData(0);
  ResetHeightData(0);
  ResetProxyData;
end;
{ @end $82F4D0 }

procedure TXTerrainData.SetMapWidth(Value: Integer);
begin
  SetSize(Value, Height);
end;

procedure TXTerrainData.SetMapHeight(Value: Integer);
begin
  SetSize(Width, Value);
end;

procedure TXTerrainData.SetHMapGenTex(Value: TXHMapGenTex);
begin
  if TextureMode <> Value then
  begin
    TextureMode := Value;
    if HeightTexture.Handle <> 0 then HeightTexture.DestroyHandle;
    TextureDirty := True;
  end;
end;

{ @routine $82F5CC TXTerrainData_UpdateHMap }
procedure TXTerrainData.UpdateHMap;
var
  Update: Boolean;
  MaximumSize: Integer;
  Sample, Minimum, Maximum, ScaleX, ScaleY: Single;
  X, Y: Integer;
  Alpha: Byte;
begin
  if TextureDirty then
  begin
    if GL_EXT_texture_rectangle and (TextureMode <> hmapTex2D) and (TextureMode <> hmapTex2DNPOT) and
       ((TextureMode = hmapTexRect) or (Width <> RoundUpToPowerOf2(Width)) or (Height <> RoundUpToPowerOf2(Height))) then
    begin
      TextureTarget := $84F5;
      TextureWidth := Width;
      TextureHeight := Height;
      glGetIntegerv($84F8, @MaximumSize);
    end
    else
    begin
      TextureTarget := $0DE1;
      if TextureMode = hmapTex2DNPOT then
      begin
        TextureWidth := Width;
        TextureHeight := Height;
      end
      else
      begin
        TextureWidth := RoundUpToPowerOf2(Width);
        TextureHeight := RoundUpToPowerOf2(Height);
      end;
      glGetIntegerv($0D33, @MaximumSize);
    end;
    if (Width <= 0) or (Height <= 0) then Exit;
    if TextureWidth > MaximumSize then TextureWidth := MaximumSize;
    if TextureHeight > MaximumSize then TextureHeight := MaximumSize;
    if (TextureWidth <= 0) or (TextureHeight <= 0) then Exit;
    if HeightPixels = nil then GetMem(HeightPixels, TextureWidth * TextureHeight);
    if TextureWidth * TextureHeight <> TextureSize then
    begin
      TextureSize := TextureWidth * TextureHeight;
      ReallocMem(HeightPixels, TextureSize);
      if HeightTexture.Handle <> 0 then HeightTexture.DestroyHandle;
    end;
    ScaleX := TextureWidth / Width;
    ScaleY := TextureHeight / Height;
    Minimum := GetMinHeight;
    Maximum := GetMaxHeight;
    for X := 0 to TextureWidth - 1 do
      for Y := 0 to TextureHeight - 1 do
      begin
        Sample := Heights[OSWGeometry.Round(X / ScaleX), OSWGeometry.Round(Y / ScaleY)] - Minimum;
        if Maximum > Minimum then
        begin
          MaximumSize := OSWGeometry.Round(Sample / (Maximum - Minimum) * 255);
          if MaximumSize < 0 then Alpha := 0
          else if MaximumSize > 255 then Alpha := 255
          else Alpha := Byte(MaximumSize);
        end
        else
          Alpha := 0;
        HeightPixels^[(TextureHeight - 1 - Y) * TextureWidth + X] := Alpha;
      end;
    if HeightTexture.Handle = 0 then
    begin
      Update := False;
      HeightTexture.AllocateHandle;
    end
    else Update := True;
    glBindTexture(TextureTarget, HeightTexture.Handle);
    glTexParameteri(TextureTarget, $2801, $2601);
    glTexParameteri(TextureTarget, $2800, $2601);
    glTexParameteri(TextureTarget, $8191, 0);
    glPixelStorei($0CF5, 1);
    if not Update then glTexImage2D(TextureTarget, 0, $1906, TextureWidth, TextureHeight, 0, $1906, $1401, HeightPixels)
    else glTexSubImage2D(TextureTarget, 0, 0, 0, TextureWidth, TextureHeight, $1906, $1401, HeightPixels);
    glPixelStorei($0CF5, 4);
    TextureDirty := False;
  end;
end;
{ @end $82F5CC }

{ @routine $82F86C TXTerrainData_GetHMapTexture }
function TXTerrainData.GetHMapTexture: TOSWTextureHandle;
begin
  UpdateHMap;
  Result := HeightTexture;
end;
{ @end $82F86C }

{ @routine $82F87C TXTerrainData_RaiseTerrain }
procedure TXTerrainData.RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  QuadraticSeed(X, Y, Square, Radius, Delta);
end;
{ @end $82F87C }

{ @routine $82F89C TXTerrainData_LowerTerrain }
procedure TXTerrainData.LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  QuadraticSeed(X, Y, Square, Radius, -Delta);
end;
{ @end $82F89C }

{ @routine $82F8C4 TXTerrainData_CheckDispersion }
function TXTerrainData.CheckDispersion(X, Y: Integer; Value: Single): Boolean;
begin
  Result := True;
end;
{ @end $82F8C4 }

{ @routine $82F8D0 TXTerrainData_Plateau }
procedure TXTerrainData.Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean);
var I, J, CellX, CellY: Integer;
begin
  if not Apply then
  begin
    if (X + Width div 2 > -1) and (X + Width div 2 < Width + 1) and
       (Y + Height div 2 > -1) and (Y + Height div 2 < Height + 1) then
      cPlateauHeight := GetHeightData(X + Width div 2, Y + Height div 2);
  end
  else
  begin
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if CheckRange(I, J) then
        begin
          CellX := I + Width div 2;
          CellY := J + Height div 2;
          if not Circular then SetHeightData(CellX, CellY, cPlateauHeight)
          else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
            SetHeightData(CellX, CellY, cPlateauHeight);
        end;
    Inc(Radius);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        DoCorrectHeightLayer(I + Width div 2, -J + Height div 2);
  end;
end;
{ @end $82F8D0 }

{ @routine $82FAB8 TXTerrainData_GetRightHeight }
function TXTerrainData.GetRightHeight(X, Y: Integer): Single;
begin
  Result := GetHeightData(X, Y) + GetCliffInf(X, Height - Y).Corners[0, 0];
  if (X < Width) and (Y < Height) then
    if GetCliffInfINum(X * 2, (Height - Y) * 2) = GetCliffInf(X, Height - Y).Corners[0, 0] then
      if GetCliffInf(X, Height - Y).Flags[0, 0] = True then
        if (GetCliffInfINum(X * 2, (Height - Y) * 2) = MaxCellValue(GetCliffInf(X, Height - Y)) - 1) or
           (GetCliffInfINum(X * 2, (Height - Y) * 2) = MaxCellValue(GetCliffInf(X - 1, Height - Y)) - 1) or
           (GetCliffInfINum(X * 2, (Height - Y) * 2) = MaxCellValue(GetCliffInf(X, Height - Y - 1)) - 1) or
           (GetCliffInfINum(X * 2, (Height - Y) * 2) = MaxCellValue(GetCliffInf(X - 1, Height - Y - 1)) - 1) then
          Result := Result + 0.5;
end;
{ @end $82FAB8 }

{ @routine $82FD6C TXTerrainData_Smooth }
procedure TXTerrainData.Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte);
var I, J: Integer;
  // @nested $82FC74 Sturm
  procedure Sturm(X, Y: Integer); // @addr $82FC74
  var CellX, CellY: Integer;
    AverageX, AverageY, Left, Right, Top, Bottom, Center: Single;
  begin
    CellX := X + Width div 2;
    CellY := Y + Height div 2;
    Left := GetRightHeight(CellX - 1, CellY);
    Right := GetRightHeight(CellX + 1, CellY);
    Top := GetRightHeight(CellX, CellY - 1);
    Bottom := GetRightHeight(CellX, CellY + 1);
    Center := GetRightHeight(CellX, CellY);
    AverageX := (Left + Right) / 2;
    AverageY := (Top + Bottom) / 2;
    SetHeightData(CellX, CellY, GetHeightData(CellX, CellY) + ((AverageX + AverageY) / 2 - Center) / 2);
  end;
begin
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if CheckRange(I, J) then
        if not Circular then Sturm(I, J)
        else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then Sturm(I, J);
  Inc(Radius);
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      DoCorrectHeightLayer(I + Width div 2, -J + Height div 2);
end;
{ @end $82FD6C }

{ @routine $82FE94 TXTerrainData_QuadraticSeed }
procedure TXTerrainData.QuadraticSeed(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var SlopeX, SlopeY, Falloff: Single;
  I, J, CellX, CellY: Integer;
  Scale, NewHeight: Single;
begin
  if Radius = 0 then
  begin
    NewHeight := GetHeightData(X + Width div 2, Y + Height div 2) + Delta;
    if CheckDispersion(X, Y, NewHeight) then
      SetHeightData(X + Width div 2, Y + Height div 2, NewHeight);
  end
  else
  begin
    SlopeX := OSWGeometry.Tan(OSWGeometry.DegToRad(25.0));
    SlopeY := SlopeX;
    Scale := Delta / Quadratic(Radius, Radius, SlopeX, SlopeY);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if CheckRange(I, J) then
        begin
          CellX := I + Width div 2;
          CellY := J + Height div 2;
          Falloff := Quadratic(I - X, J - Y, SlopeX, SlopeY) * Scale;
          NewHeight := GetHeightData(CellX, CellY) + Delta - Falloff;
          if Square or (Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J)) then
            if CheckDispersion(I, J, NewHeight) then SetHeightData(CellX, CellY, NewHeight);
        end;
  end;
  Radius := Radius + 1;
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      DoCorrectHeightLayer(I + Width div 2, -J + Height div 2);
end;
{ @end $82FE94 }

{ @routine $8300D4 TXTerrainData_RandomHeight }
procedure TXTerrainData.RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single);
var I, J, CellX, CellY, N: Integer;
begin
  Randomize;
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if CheckRange(I, J) then
      begin
        CellX := I + Width div 2;
        CellY := J + Height div 2;
        if not Circular then SetHeightData(CellX, CellY, (Random - 0.5) * Amplitude)
        else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
          SetHeightData(CellX, CellY, (Random - 0.5) * Amplitude);
      end;
  for N := 0 to OSWGeometry.Trunc(Amplitude * 0.25) do
  begin
    Smooth(X, Y, Circular, Radius);
    Smooth(X, Y, Circular, Radius);
  end;
  Inc(Radius);
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      DoCorrectHeightLayer(I + Width div 2, -J + Height div 2);
end;
{ @end $8300D4 }

procedure TXTerrainData.ResetRandomHeight;
var
  I, X, Y: Integer;
begin
  ResetHeightData(0);
  for I := 0 to Height * Width div 100 do
  begin
    X := Random(Width + 1) - Width div 2;
    Y := Random(Height + 1) - Height div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  for I := 0 to Height * Width div 1000 do
  begin
    X := Random(Width + 1) - Width div 2;
    Y := Random(Height + 1) - Height div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  ResetSmoothHeight;
end;

function TXTerrainData.GetLevel(X, Y: Single): ShortInt;
var
  CellX, CellY: Integer;

  function Int(Value: Single): Integer;
  begin
    if Value < 0 then
    begin
      if Frac(Value) <> 0 then Result := OSWGeometry.Trunc(Value)
      else Result := System.Trunc(Value + 0.1);
    end
    else
    begin
      if Frac(Value) <> 0 then Result := OSWGeometry.Trunc(Value) + 1
      else Result := System.Trunc(Value - 0.1) + 1;
    end;
  end;

begin
  X := X * 2;
  Y := Y * -2;
  CellX := Int(X) + Width - 1;
  CellY := Int(Y) + Height - 1;
  Result := GetCliffInf(CellX div 2, CellY div 2).Corners[CellX mod 2, CellY mod 2];
end;

{ @routine $8302B0 TXTerrainData_LoadAsBinary }
procedure TXTerrainData.LoadAsBinary(Stream: TStream; Legacy: Boolean);
var
  X, Y: Integer;
  HeightData: ^Single;
  SurfaceData: ^TXTileInf;
  CliffData: PXCliffInf;
  Cell: packed record
    Corners: array[0..3] of Byte;
    Variant: Byte;
  end;
begin
  DoOnDestroyTerrainData;
  Stream.Read(Width, 4);
  Stream.Read(Height, 4);
  SetLength(Surfaces, Width, Height);
  SetLength(Cliffs, Width, Height);
  SetLength(Heights, Width + 1, Height + 1);
  SetLength(BlockBounds, Width div BlockSize + 1, Height div BlockSize + 1);
  SetLength(Objects, Width, Height);
  SetLength(OtherObjects, Width, Height);
  ResetProxyData;
  for X := 0 to Width do
    Stream.Read(Heights[X, 0], (Height + 1) * SizeOf(Single));
  if Legacy then
  begin
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
      begin
        SurfaceData := @Surfaces[X, Y];
        Stream.Read(Cell, 5);
        Move(Cell.Corners, SurfaceData^.Corners, 4);
        SurfaceData^.Variant := Cell.Variant;
        SurfaceData^.Color := cNullTileInf.Color;
        CliffData := @Cliffs[X, Y];
        Stream.Read(CliffData^, 13);
        CliffData^.NeedsUpdate := True;
      end;
  end
  else
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
      begin
        SurfaceData := @Surfaces[X, Y];
        Stream.Read(SurfaceData^, 24);
        CliffData := @Cliffs[X, Y];
        Stream.Read(CliffData^, 13);
        CliffData^.NeedsUpdate := True;
      end;
  for X := 0 to Width div BlockSize do
    for Y := 0 to Height div BlockSize do BlockBounds[X, Y].Valid := False;
  BoundsValid := False;
  TextureDirty := True;
end;
{ @end $8302B0 }

{ @routine $8305A0 TXTerrainData_SaveAsBinary }
procedure TXTerrainData.SaveAsBinary(Stream: TStream);
var X, Y: Integer;
  P: PXCliffInf;
  HeightData: ^Single;
  SurfaceData: ^TXTileInf;
begin
  Stream.Write(Width, 4);
  Stream.Write(Height, 4);
  for X := 0 to Width do
    for Y := 0 to Height do
    begin
      HeightData := @Heights[X, Y];
      Stream.Write(HeightData^, 4);
    end;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      SurfaceData := @Surfaces[X, Y];
      Stream.Write(SurfaceData^, 24);
      P := @Cliffs[X, Y];
      P^.NeedsUpdate := False;
      Stream.Write(P^, 13);
    end;
end;
{ @end $8305A0 }

{ @routine $83068C TXTerrainData_GetCliffInfINum }
function TXTerrainData.GetCliffInfINum(X, Y: Integer): ShortInt;
var I, J, FirstX, LastX, FirstY, LastY: Integer;
begin
  CalculateSignedShifts(X, 0, FirstX, LastX);
  CalculateSignedShifts(Y, 0, FirstY, LastY);
  Result := 127;
  for I := X + FirstX to X + LastX do
    for J := Y + FirstY to Y + LastY do
      if IsInRangeI(I, 0, Width * 2 - 1) and IsInRangeI(J, 0, Height * 2 - 1) then
        Result := Min(Result, MinCellValue(Cliffs[I shr 1, J shr 1]));
end;
{ @end $83068C }

{ @routine $830754 TXTerrainData_CliffInNeighbourhood }
procedure TXTerrainData.CliffInNeighbourhood(X, Y: Integer; var Value: Byte);
var
  I, J, FirstX, LastX, FirstY, LastY: Integer;
  Proxy: TXCliffProxy;
begin
  if IsInRange(X, Y) then
  begin
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
        begin
          Proxy := Objects[I shr 1, J shr 1];
          if Assigned(Proxy) and Assigned(Proxy.MasterObject) then
          begin
            Value := CliffType(I shr 1, J shr 1);
            Exit;
          end;
        end;
  end;
end;
{ @end $830754 }

{ @routine $830818 TXTerrainData_CliffType }
function TXTerrainData.CliffType(X, Y: Integer): ShortInt;
var I, J: Integer;
begin
  if IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1) then
  begin
    if Cliffs[X, Y].Level > -1 then
    begin
      Result := Cliffs[X, Y].Level;
      Exit;
    end;
    for I := X - 1 to X + 1 do
      for J := Y - 1 to Y + 1 do
        if IsInRangeI(I, 0, Width - 1) and IsInRangeI(J, 0, Height - 1) then
          if Cliffs[I, J].Level > -1 then
          begin
            Result := Cliffs[X, Y].Level;
            Exit;
          end;
  end;
  Result := -1;
end;
{ @end $830818 }

{ @routine $8308E8 TXTerrainData_DoCorrectHeightLayer }
procedure TXTerrainData.DoCorrectHeightLayer(X, Y: Integer);
var I, J: Integer;
begin
  if IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1) then
    if Cliffs[X, Y].EdgeX > -1 then
      for I := 0 to 1 do
        for J := 0 to 1 do
          if Cliffs[X, Y].Corners[I, J] > Cliffs[X, Y].EdgeY then
          begin
            SetHeightData(X + I, Height - (Y + J), Max(GetHeightData(X + I, Height - (Y + J)), 0));
            Cliffs[X, Y].NeedsUpdate := True;
          end;
end;
{ @end $8308E8 }

{ @routine $8309BC TXTerrainData_IsLayerCorrect }
function TXTerrainData.IsLayerCorrect(X, Y: Integer; Radius: Byte): Boolean;
var
  Extent, I, CenterX, CenterY, J: Integer;
begin
  Result := True;
  Extent := Radius + 1;
  CenterX := Trunc(X / 2);
  CenterY := Trunc(Y / 2);
  for I := CenterX - Extent to CenterX + Extent do
    for J := CenterY - Extent to CenterY + Extent do
      if IsInRangeI(I, 0, Width - 1) and IsInRangeI(J, 0, Height - 1) and not IsCliffInfCorrect(Cliffs[I, J]) then
      begin
        Result := False;
        Exit;
      end;
end;
{ @end $8309BC }

{ @routine $830A8C TXTerrainData_IsCliffChangable }
function TXTerrainData.IsCliffChangable(X, Y: Integer; Action: TXCliffApply; Target: ShortInt): Boolean;
var
  I, J, FirstX, LastX, FirstY, LastY: Integer;
begin
  Result := True;
  CalculateSignedShifts(X, 0, FirstX, LastX);
  CalculateSignedShifts(Y, 0, FirstY, LastY);
  for I := X + FirstX to X + LastX do
    for J := Y + FirstY to Y + LastY do
      if IsInRange(I, J) then
      begin
        if not Result then Exit;
        with Cliffs[I shr 1, J shr 1] do
          if (EdgeX > -1) and (Target <= EdgeY) and (CliffApplyToInt[Action] < 0) then
          begin
            Result := False;
            Exit;
          end;
      end;
end;
{ @end $830A8C }

{ @routine $830B74 TXTerrainData_IsCliffCorrect }
function TXTerrainData.IsCliffCorrect(X, Y, CenterX, CenterY: Integer): Boolean;
var
  First, Last: ShortInt;
  DX, DY: Integer;
  // @nested $830B48 GetLevel
  function GetLevel(I, J: Integer): ShortInt; // @addr $830B48
  begin
    Result := Cliffs[I shr 1, J shr 1].Corners[I and 1, J and 1];
  end;
begin
  Result := True;
  DX := Sign(CenterX - X);
  DY := Sign(CenterY - Y);
  First := GetLevel(X, Y);
  Last := GetLevel(X + 2 * DX, Y + 2 * DY);
  Result := Abs(First - Last) <= 2;
end;
{ @end $830B74 }

{ @routine $830BF8 TXTerrainData_UpdateWater }
procedure TXTerrainData.UpdateWater(X, Y: Integer);
begin
  if IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1) then
    if Cliffs[X, Y].EdgeX > -1 then
      if MinCellValue(Cliffs[X, Y]) > Cliffs[X, Y].EdgeY then
      begin
        Cliffs[X, Y].EdgeX := -1;
        Cliffs[X, Y].NeedsUpdate := True;
      end;
end;
{ @end $830BF8 }

{ @routine $830C68 TXTerrainData_IncLevel }
procedure TXTerrainData.IncLevel(X, Y: Integer; NewLevel, Delta: ShortInt);
var I, J, FirstX, LastX, FirstY, LastY: Integer;
  Corner: ^ShortInt;
begin
  if IsInRange(X, Y) then
  begin
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
        begin
          Corner := @Cliffs[I shr 1, J shr 1].Corners[I and 1, J and 1];
          Corner^ := Corner^ + Delta;
          Cliffs[I shr 1, J shr 1].Level := NewLevel;
          Cliffs[I shr 1, J shr 1].Mode := Random(256);
          Cliffs[I shr 1, J shr 1].NeedsUpdate := True;
          UpdateWater(I shr 1, J shr 1);
        end;
  end;
end;
{ @end $830C68 }

procedure TXTerrainData.DecLevel(X, Y: Integer; NewLevel, Delta: ShortInt);
begin
  IncLevel(X, Y, NewLevel, -Delta);
end;

{ @routine $830D8C TXTerrainData_SetLevel }
procedure TXTerrainData.SetLevel(X, Y: Integer; NewLevel, Value: ShortInt);
var I, J, FirstX, LastX, FirstY, LastY: Integer;
begin
  if IsInRange(X, Y) then
  begin
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
          with Cliffs[I shr 1, J shr 1] do
          begin
            Corners[I and 1, J and 1] := Value;
            Level := NewLevel;
            Mode := Random(256);
            NeedsUpdate := True;
            UpdateWater(I shr 1, J shr 1);
          end;
  end;
end;
{ @end $830D8C }

{ @routine $830E78 TXTerrainData_SetWater }
procedure TXTerrainData.SetWater(X, Y: Integer; Direction, WaterLevel: ShortInt);
var FirstX, LastX, FirstY, LastY, I, J: Integer;
begin
  if IsInRange(X, Y) then
  begin
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
          with Cliffs[I shr 1, J shr 1] do
          begin
            if EdgeX < 0 then
            begin
              EdgeX := Direction;
              EdgeY := WaterLevel;
              NeedsUpdate := True;
            end;
          end;
  end;
end;
{ @end $830E78 }

{ @routine $830FCC TXTerrainData_IncTorus }
procedure TXTerrainData.IncTorus(const Brush: TXTerrainUnion; Action: TXCliffApply; Radius: Integer);
var
  I, X, Y, J: Integer;
  // @nested $830F34 CheckAndPutIntoCorrectRange
  function CheckAndPutIntoCorrectRange(var X, Y: Integer): Boolean; // @addr $830F34
  begin
    if IsInRange(X, Y) then
    begin
      Result := True;
      Exit;
    end;
    if IsInRangeI(X, -1, 2 * Width) and IsInRangeI(Y, -1, 2 * Height) then
    begin
      Result := True;
      if X = -1 then X := 0;
      if Y = -1 then Y := 0;
      if X = 2 * Width then X := 2 * Width - 1;
      if Y = 2 * Height then Y := 2 * Height - 1;
    end
    else Result := False;
  end;
begin
  if (Brush.Mode = stCliff) and (Brush.CliffLevel > -1) and IsInRange(Brush.X, Brush.Y) then
  begin
    Radius := Abs(Radius);
    for I := -Radius to Radius do
      for J := -Radius to Radius do
        if (Radius = Abs(I)) or (Radius = Abs(J)) then
        begin
          X := Brush.X + 2 * I;
          Y := Brush.Y + 2 * J;
          if CheckAndPutIntoCorrectRange(X, Y) and not IsCliffCorrect(X, Y, Brush.X, Brush.Y) then
            IncLevel(X, Y, Brush.CliffLevel, CliffApplyToInt[Action]);
        end;
  end;
end;
{ @end $830FCC }

{ @routine $8310CC TXTerrainData_DoCorrectWaterLayer }
procedure TXTerrainData.DoCorrectWaterLayer(X, Y: Integer; Cliff: ShortInt; var AffectedRadius: Byte);
var
  I, J, FirstX, LastX, FirstY, LastY: Integer;
  FoundEdge, NeedsLevel: Boolean;
  EdgeHeight: Integer;
  Brush: TXTerrainUnion;
begin
  AffectedRadius := 0;
  CalculateSignedShifts(X, 0, FirstX, LastX);
  CalculateSignedShifts(Y, 0, FirstY, LastY);
  if IsInRange(X, Y) then
  begin
    FoundEdge := False;
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
          with Cliffs[I shr 1, J shr 1] do
            if EdgeX > -1 then
            begin
              if not FoundEdge then EdgeHeight := EdgeY
              else EdgeHeight := Max(EdgeHeight, EdgeY);
              FoundEdge := True;
            end;
    AffectedRadius := 0;
    if FoundEdge then
    begin
      NeedsLevel := False;
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsInRange(I, J) then
            with Cliffs[I shr 1, J shr 1] do
              if EdgeX > -1 then
              begin
                if EdgeY <> EdgeHeight then
                begin
                  NeedsLevel := True;
                  Break;
                end;
              end
              else if Corners[I and 1, J and 1] <= EdgeHeight then
              begin
                NeedsLevel := True;
                Break;
              end;
      if FoundEdge and NeedsLevel then
      begin
        Brush.Mode := stCliff;
        Brush.Radius := 0;
        Brush.CliffLevel := Cliff;
        Brush.CliffAction := caIncreaseOne;
        Brush.TargetLevel := EdgeHeight + 1;
        Brush.X := X;
        Brush.Y := Y;
        SetLayer(Brush, AffectedRadius);
      end;
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsInRange(I, J) then DoCorrectHeightLayer(I shr 1, J shr 1);
    end;
  end;
end;
{ @end $8310CC }

{ @routine $8312D0 TXTerrainData_SetLayer }
procedure TXTerrainData.SetLayer(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  Action: TXCliffApply;
  Radius: Integer;
begin
  AffectedRadius := 0;
  if (Brush.Mode = stCliff) and (Brush.CliffLevel > -1) then
    if IsInRange(Brush.X, Brush.Y) then
    begin
      Radius := 0;
      Action := IntToCliffApply[Sign(Brush.TargetLevel -
        Cliffs[Brush.X shr 1, Brush.Y shr 1].Corners[Brush.X and 1, Brush.Y and 1])];
      if Action <> caNone then
        while Cliffs[Brush.X shr 1, Brush.Y shr 1].Corners[Brush.X and 1, Brush.Y and 1] <> Brush.TargetLevel do
        begin
          SetLevel(Brush.X, Brush.Y, Brush.CliffLevel,
            Cliffs[Brush.X shr 1, Brush.Y shr 1].Corners[Brush.X and 1, Brush.Y and 1] + CliffApplyToInt[Action]);
          Radius := 0;
          while not IsLayerCorrect(Brush.X, Brush.Y, Radius + 1) do
          begin
            Radius := Radius + 1;
            IncTorus(Brush, Action, Radius);
          end;
        end;
      AffectedRadius := Radius;
    end;
end;
{ @end $8312D0 }

{ @routine $83171C TXTerrainData_SetColorsData }
procedure TXTerrainData.SetColorsData(X, Y: Integer; Radius: Byte; Circular: Boolean; Mode: TXBrushColorOp; Color: TVector4f; Blend: Boolean; Exponent: Single);
var
  I, J, SampleX, SampleY: Integer;
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  // @nested $831410 SetColorTile
  procedure SetColorTile(X, Y: Integer); // @addr $831410
  var I, J, FirstX, LastX, FirstY, LastY: Integer;
    Original, Tint: TVector4f;
    Weight: Single;
  begin
    if IsInRange(X, Y) then
    begin
      CalculateSignedShifts(X, 0, FirstX, LastX);
      CalculateSignedShifts(Y, 0, FirstY, LastY);
      for I := X + FirstX + 1 to X + LastX do
        for J := Y + FirstY + 1 to Y + LastY do
          if IsInRange(I, J) then
          begin
            if RadiusSquared > 0 then Weight := OSWGeometry.Power(DistanceSquared / RadiusSquared, Exponent)
            else Weight := 1;
            Original := Surfaces[I shr 1, J shr 1].Color;
            if Mode = mbcoClear then
            begin
              if Blend and (RadiusSquared > 0) then
                Tint := VectorLerp(XYZWHmgVector, Original, Weight)
              else Tint := XYZWHmgVector;
            end
            else if Blend and (RadiusSquared > 0) then Tint := VectorLerp(Color, Original, Weight)
            else Tint := Color;
            case Mode of
              mbcoReplace, mbcoClear: Surfaces[I shr 1, J shr 1].Color := Tint;
              mbcoAdd: Surfaces[I shr 1, J shr 1].Color := ClampVector(VectorSubtract(Original, Tint), NullHmgVector, XYZWHmgVector);
              mbcoMul: Surfaces[I shr 1, J shr 1].Color := ClampVector(VectorScale(Original, Tint), NullHmgVector, XYZWHmgVector);
              mbcoMix:
                begin
                  CombineVector(Original, Tint, Weight);
                  Surfaces[I shr 1, J shr 1].Color := ClampVector(Original, NullHmgVector, XYZWHmgVector);
                end;
            end;
            Surfaces[I shr 1, J shr 1].Color[3] := 1;
            DoOnChangeTerrainDataQuad(I shr 1, J shr 1);
          end;
    end;
  end;
begin
  CenterX := Centre(X);
  CenterY := Centre(Y);
  if Circular then RadiusSquared := Sqr(2 * Radius)
  else RadiusSquared := Sqr(2 * Radius) * 2;
  if IsInRange(X, Y) then
    for I := -Radius to Radius do
      for J := -Radius to Radius do
      begin
        SampleX := X + I * 2;
        SampleY := Y + J * 2;
        DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
        if not Circular or (DistanceSquared <= RadiusSquared) then SetColorTile(SampleX, SampleY);
      end;
end;
{ @end $83171C }

{ @routine $831AC8 TXTerrainData_SetTileData }
procedure TXTerrainData.SetTileData(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  I, J, SampleX, SampleY: Integer;
  // @nested $831828 SetTile
  procedure SetTile(X, Y: Integer; Value: Byte); // @addr $831828
  var
    I, J, FirstX, LastX, FirstY, LastY: Integer;
    SlopeX, SlopeY, MaxSlopeX, MaxSlopeY, WorldX, WorldY: Single;
    CellX, CellY: Integer;
  begin
    if IsInRange(X, Y) then
    begin
      CalculateSignedShifts(X, 0, FirstX, LastX);
      CalculateSignedShifts(Y, 0, FirstY, LastY);
      MaxSlopeX := 0;
      MaxSlopeY := 0;
      if (Brush.MinimumSlopeX > 0) or (Brush.MinimumSlopeY > 0) then
        for I := X + FirstX to X + LastX do
          for J := Y + FirstY to Y + LastY do
          begin
            WorldX := (I - Width) * 0.5;
            WorldY := (J - Height) * 0.5;
            CellX := OSWGeometry.Floor(WorldX) + Width div 2;
            CellY := OSWGeometry.Floor(-WorldY) + Height div 2;
            if Brush.MinimumSlopeX > 0 then SlopeX := GetAngleAxisX(CellX, CellY, 1)
            else SlopeX := 0;
            if Brush.MinimumSlopeY > 0 then SlopeY := GetAngleAxisZ(CellX, CellY, FirstY + LastY)
            else SlopeY := 0;
            if SlopeX > MaxSlopeX then MaxSlopeX := SlopeX;
            if SlopeY > MaxSlopeY then MaxSlopeY := SlopeY;
          end;
      if (MaxSlopeX >= Brush.MinimumSlopeX) and (MaxSlopeY >= Brush.MinimumSlopeY) then
        for I := X + FirstX to X + LastX do
          for J := Y + FirstY to Y + LastY do
            if IsInRange(I, J) then
            begin
              with Surfaces[I shr 1, J shr 1] do
              begin
                Corners[I and 1, J and 1] := Value;
                Variant := Random(256);
              end;
              DoOnChangeTerrainDataQuad(I shr 1, J shr 1);
            end;
    end;
  end;
begin
  AffectedRadius := Brush.Radius;
  if (Brush.Mode = stTile) and (Brush.SurfaceIndex > -1) then
  begin
    CenterX := Centre(Brush.X);
    CenterY := Centre(Brush.Y);
    RadiusSquared := Sqr(2 * Brush.Radius);
    if IsInRange(Brush.X, Brush.Y) then
      for I := -Brush.Radius to Brush.Radius do
        for J := -Brush.Radius to Brush.Radius do
        begin
          SampleX := Brush.X + I * 2;
          SampleY := Brush.Y + J * 2;
          DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
          if not Brush.Circular or (DistanceSquared <= RadiusSquared) then
            SetTile(SampleX, SampleY, Brush.SurfaceIndex);
        end;
  end;
end;
{ @end $831AC8 }

{ @routine $831C08 TXTerrainData_SetCliffData }
procedure TXTerrainData.SetCliffData(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  I, J, SampleX, SampleY: Integer;
  Radius: Byte;
  Sample: TXTerrainUnion;
begin
  AffectedRadius := Brush.Radius;
  if (Brush.Mode = stCliff) and (Brush.CliffLevel > -1) then
  begin
    CenterX := Centre(Brush.X);
    CenterY := Centre(Brush.Y);
    RadiusSquared := Sqr(2 * Brush.Radius);
    Sample := Brush;
    Radius := 0;
    if IsInRange(Brush.X, Brush.Y) then
      for I := -Brush.Radius to Brush.Radius do
        for J := -Brush.Radius to Brush.Radius do
        begin
          SampleX := Brush.X + I * 2;
          SampleY := Brush.Y + J * 2;
          DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
          if IsCliffChangable(SampleX, SampleY, Brush.CliffAction, Brush.TargetLevel) and
             (not Brush.Circular or (DistanceSquared <= RadiusSquared)) then
          begin
            Sample.X := SampleX;
            Sample.Y := SampleY;
            SetLayer(Sample, Radius);
            AffectedRadius := Max(AffectedRadius, Radius + Max(Abs(Trunc(Brush.X / 2) - Trunc(Brush.Y / 2)),
              Abs(Trunc(SampleX / 2) - Trunc(SampleY / 2))));
          end;
        end;
  end;
end;
{ @end $831C08 }

{ @routine $831E10 TXTerrainData_SetWaterData }
procedure TXTerrainData.SetWaterData(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  I, J, SampleX, SampleY: Integer;
  Radius: Byte;
  EdgeHeight: ShortInt;
  Sample, LevelBrush: TXTerrainUnion;
begin
  AffectedRadius := Brush.Radius;
  if (Brush.Mode = stWater) and (CliffApplyToInt[Brush.CliffAction] < 0) and
     (Brush.CliffLevel > -1) and (Brush.EdgeIndex > -1) then
  begin
    CenterX := Centre(Brush.X);
    CenterY := Centre(Brush.Y);
    RadiusSquared := Sqr(2 * Brush.Radius);
    Sample := Brush;
    Radius := 0;
    EdgeHeight := Sample.EdgeLevel;
    if IsInRange(Brush.X, Brush.Y) then
      for I := -Brush.Radius to Brush.Radius do
        for J := -Brush.Radius to Brush.Radius do
        begin
          SampleX := Brush.X + I * 2;
          SampleY := Brush.Y + J * 2;
          DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
          if not Brush.Circular or (DistanceSquared <= RadiusSquared) then
          begin
            Sample.X := SampleX;
            Sample.Y := SampleY;
            LevelBrush := Sample;
            LevelBrush.Mode := stCliff;
            LevelBrush.TargetLevel := EdgeHeight;
            SetLayer(LevelBrush, AffectedRadius);
            case Sample.CliffAction of
              caDecreaseOne: Sample.EdgeLevel := EdgeHeight;
              caDecreaseTwo: Sample.EdgeLevel := EdgeHeight + 1;
            end;
            SetWater(SampleX, SampleY, Sample.EdgeIndex, Sample.EdgeLevel);
          end;
        end;
  end;
end;
{ @end $831E10 }

{ @routine $831FD8 TXTerrainData_LinearNeighbour }
function TXTerrainData.LinearNeighbour(X, Y: Integer; var First, Second: TVector2L): Boolean;
var
  CornerX, CornerY: Integer;
  CommonFlags, AllFlags: TMatrix2b;
  I, J, OtherX, OtherY, DX, DY: Integer;
  Cell: PXCliffInf;
begin
  Result := False;
  if IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1) then
  begin
    Cell := @Cliffs[X, Y];
    if CountOfCells(Cell^, True) >= 2 then
    begin
      for I := 0 to 1 do
        for J := 0 to 1 do
          if Cell^.Flags[I, J] then
          begin
            CornerX := I;
            CornerY := J;
            Break;
          end;
      if not Cell^.Flags[ByteNot(CornerX), ByteNot(CornerY)] then
      begin
        if Cell^.Flags[CornerX, ByteNot(CornerY)] then
        begin
          OtherX := CornerX;
          OtherY := ByteNot(CornerY);
        end
        else
        begin
          OtherX := ByteNot(CornerX);
          OtherY := CornerY;
        end;
        DX := Abs(CornerX - OtherX);
        DY := Abs(CornerY - OtherY);
        if IsInRangeI(X + DX, 0, Width - 1) and IsInRangeI(Y + DY, 0, Height - 1) then
        begin
          CommonFlags := MinMatrix2b(Cell^.Flags, Cliffs[X + DX, Y + DY].Flags);
          AllFlags := MaxMatrix2b(Cell^.Flags, Cliffs[X + DX, Y + DY].Flags);
          if IsMatrix2bSubMatrix(CommonFlags, AllFlags) then
          begin
            Result := True;
            First[0] := X;
            First[1] := Y;
            Second[0] := X + DX;
            Second[1] := Y + DY;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $831FD8 }

{ @routine $832264 TXTerrainData_SetRampData }
procedure TXTerrainData.SetRampData(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  CornerX, CornerY, OtherX, OtherY, FirstX, LastX, FirstY, LastY, X, Y, I: Integer;
  Cell: PXCliffInf;
  // @nested $8321A4 RampVertex
  procedure RampVertex(X, Y: Integer; CliffLevel: ShortInt); // @addr $8321A4
  var
    FirstX, LastX, FirstY, LastY, I, J: Integer;
  begin
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    for I := X + FirstX to X + LastX do
      for J := Y + FirstY to Y + LastY do
        if IsInRange(I, J) then
          with Cliffs[I shr 1, J shr 1] do
          begin
            if not Flags[I and 1, J and 1] then NeedsUpdate := True;
            Flags[I and 1, J and 1] := True;
            Level := CliffLevel;
          end;
  end;
begin
  AffectedRadius := 0;
  if IsInRange(Brush.X, Brush.Y) then
  begin
    AffectedRadius := 2;
    Cell := @Cliffs[Brush.X shr 1, Brush.Y shr 1];
    if Cell^.Corners[Brush.X and 1, Brush.Y and 1] - MinCellValue(Cell^) = 1 then
      case CountOfCells(Cell^, 1) of
        0: Exit;
        1:
          begin
            CalculateSignedShifts(Brush.X, 0, FirstX, LastX);
            CalculateSignedShifts(Brush.Y, 0, FirstY, LastY);
            if FirstX = 0 then FirstX := -4;
            if LastX = 0 then LastX := 4;
            if FirstY = 0 then FirstY := -4;
            if LastY = 0 then LastY := 4;
            for X := Brush.X + FirstX to Brush.X + LastX do
              for Y := Brush.Y + FirstY to Brush.Y + LastY do
                if IsInRange(X, Y) then
                begin
                  Cell := @Cliffs[X shr 1, Y shr 1];
                  if not Cell^.Flags[X and 1, Y and 1] then Cell^.NeedsUpdate := True;
                  Cell^.Flags[X and 1, Y and 1] := True;
                  Cell^.Level := Brush.CliffLevel;
                end;
          end;
        2:
          begin
            CornerX := Brush.X and 1;
            CornerY := Brush.Y and 1;
            with Cliffs[Brush.X shr 1, Brush.Y shr 1] do
              if Corners[CornerX, CornerY] <> Corners[ByteNot(CornerX), ByteNot(CornerY)] then
              begin
                RampVertex(Brush.X, Brush.Y, Brush.CliffLevel);
                OtherX := CornerX;
                OtherY := CornerY;
                with Cell^ do
                  if Corners[CornerX, CornerY] = Corners[ByteNot(CornerX), CornerY] then
                    OtherY := ByteNot(CornerY)
                  else OtherX := ByteNot(CornerX);
                for I := 0 to 2 do
                begin
                  X := Brush.X + (2 * I) * Sign(OtherX - CornerX);
                  Y := Brush.Y + (2 * I) * Sign(OtherY - CornerY);
                  RampVertex(X, Y, Brush.CliffLevel);
                end;
              end;
          end;
        3:
          begin
            Cell := @Cliffs[Brush.X shr 1, Brush.Y shr 1];
            for X := 0 to 1 do
              for Y := 0 to 1 do
                if (Cell^.Corners[X, Y] - MinCellValue(Cell^) = 1) and
                  (Cell^.Corners[ByteNot(X), ByteNot(Y)] - MinCellValue(Cell^) = 0) then
                begin
                  CornerX := X + (Brush.X shr 1) * 2;
                  CornerY := Y + (Brush.Y shr 1) * 2;
                  Break;
                end;
            CalculateSignedShifts(CornerX, 1, FirstX, LastX);
            CalculateSignedShifts(CornerY, 1, FirstY, LastY);
            if FirstX = 0 then FirstX := -4;
            if LastX = 0 then LastX := 4;
            if FirstY = 0 then FirstY := -4;
            if LastY = 0 then LastY := 4;
            for X := CornerX + FirstX to CornerX + LastX do
              for Y := CornerY + FirstY to CornerY + LastY do
                if IsInRange(X, Y) then
                begin
                  Cell := @Cliffs[X shr 1, Y shr 1];
                  if not Cell^.Flags[X and 1, Y and 1] then Cell^.NeedsUpdate := True;
                  Cell^.Flags[X and 1, Y and 1] := True;
                  Cell^.Level := Brush.CliffLevel;
                end;
          end;
      end;
  end;
end;
{ @end $832264 }

{ @routine $8326B8 TXTerrainData_SetTile }
procedure TXTerrainData.SetTile(X, Y: Integer; Value: Byte);
var CellX, CellY, I, J: Integer;
begin
  for I := 0 to 1 do
    for J := 0 to 1 do
    begin
      CellX := X - I;
      CellY := Y - J;
      if IsInRangeI(CellX, 0, Width - 1) and IsInRangeI(CellY, 0, Height - 1) then
        with Surfaces[CellX, CellY] do
        begin
          Corners[I, J] := Value;
          Variant := Random(256);
          DoOnChangeTerrainDataQuad(CellX, CellY);
        end;
    end;
end;
{ @end $8326B8 }

{ @routine $832758 TXTerrainData_DoOnDestroyTerrainData }
procedure TXTerrainData.DoOnDestroyTerrainData;
begin
  if Assigned(OnChange) then OnChange(Self);
end;
{ @end $832758 }

{ @routine $83276C TXTerrainData_DoOnChangeTerrainDataQuad }
procedure TXTerrainData.DoOnChangeTerrainDataQuad(X, Y: Integer);
begin
  if Assigned(OnCellChange) then OnCellChange(Self, X, Y);
end;
{ @end $83276C }

{ @routine $832784 TXTerrainData_IsHeightDataRamped }
function TXTerrainData.IsHeightDataRamped(X, Y: Integer): Boolean;
var I, J, OtherX, OtherY: Integer;
  Level: ShortInt;
begin
  if IsInRangeExt(X shr 1, Y shr 1) then
  begin
    Level := Cliffs[X shr 1, Y shr 1].Corners[X and 1, Y and 1];
    for I := -1 to 1 do
      for J := -1 to 1 do
        if (I <> 0) or (J <> 0) then
        begin
          OtherX := X + 2 * I;
          OtherY := Y + 2 * J;
          if IsInRangeExt(OtherX shr 1, OtherY shr 1) and
             (Cliffs[OtherX shr 1, OtherY shr 1].Corners[OtherX and 1, OtherY and 1] = Level + 1) and
             (Cliffs[OtherX shr 1, OtherY shr 1].Flags[OtherX and 1, OtherY and 1]) then
          begin
            Result := Cliffs[X shr 1, Y shr 1].Flags[X and 1, Y and 1];
            Exit;
          end;
        end;
    Result := False;
  end
  else Result := False;
end;
{ @end $832784 }

{ @routine $8328C0 TXTerrainData_GetAngleAxisX }
function TXTerrainData.GetAngleAxisX(X, Y, Step: Integer): Single;
var H1, H2: Single; Direction, Normal: TVector3f;
begin
  if IsInRangeExt(X, Y) and IsInRangeExt(X + Step, Y) then
  begin
    if IsHeightDataRamped(X, Y) then
      H1 := Heights[X, Y] + MinCellValue(Cliffs[X, Y]) + 0.5
    else H1 := Heights[X, Y] + Cliffs[X, Y].Corners[0, 0];
    if IsHeightDataRamped(X + Step, Y) then
      H2 := Heights[X + Step, Y] + MinCellValue(Cliffs[X + Step, Y]) + 0.5
    else H2 := Heights[X + Step, Y] + Cliffs[X + Step, Y].Corners[0, 0];
    Direction[0] := 0;
    Direction[1] := H1 - H2;
    Direction[2] := 1;
    NormalizeVector(Direction);
    Normal := VectorCrossProduct(Direction, XVector);
    NormalizeVector(Normal);
    Result := RadToDeg(ArcCos(Normal[1]));
  end
  else Result := 0;
end;
{ @end $8328C0 }

{ @routine $832A2C TXTerrainData_GetAngleAxisZ }
function TXTerrainData.GetAngleAxisZ(X, Y, Step: Integer): Single;
var H1, H2: Single; Direction, Normal: TVector3f;
begin
  if IsInRangeExt(X, Y) and IsInRangeExt(X, Y + Step) then
  begin
    if IsHeightDataRamped(X, Y) then
      H1 := Heights[X, Y] + MinCellValue(Cliffs[X, Y]) + 0.5
    else H1 := Heights[X, Y] + Cliffs[X, Y].Corners[0, 0];
    if IsHeightDataRamped(X, Y + Step) then
      H2 := Heights[X, Y + Step] + MinCellValue(Cliffs[X, Y + Step]) + 0.5
    else H2 := Heights[X, Y + Step] + Cliffs[X, Y + Step].Corners[0, 0];
    Direction[0] := 0;
    Direction[1] := H1 - H2;
    Direction[2] := 1;
    NormalizeVector(Direction);
    Normal := VectorCrossProduct(Direction, XVector);
    NormalizeVector(Normal);
    Result := RadToDeg(ArcCos(Normal[1]));
  end
  else Result := 0;
end;
{ @end $832A2C }

// @unit-initialization $832BE4
// @unit-finalization $832B9C
initialization
end.
