unit XPattern;
{$I oc3.inc}

{ Terrain patterns (stamps) of the native unit XPattern: the pattern data holders, TXPattern (grids loaded from the
  binary pattern file, object/decal/water lists loaded from the pattern collection's parser file, and the stand
  routine that stamps a pattern onto the terrain) and TXPatternCollection. Ported from this repository's decomp/
  recovery; field order and types from port/decl/XPattern.pas. Methods keep their Sub_<VA> names; the comment gives
  the routine's role (names from the game's Linux build). The pattern file grids are streamed: their element records
  keep the original sizes (24, 16 and 13 bytes). }

interface

uses
  Classes, SysUtils, OC3Random, OSWPersistentClasses, OSWVectorTypes, XSeasonType, OSWScene, XWorld,
  OSWSerializer, XPlayer;

type
  TXPatternTileCell = record                      { 24 bytes on disk (TXTileInf) }
    Tiles: array[0..1, 0..1] of Byte;
    Variant: Byte;
    Color: TVector;
  end;

  { 2x2 collision cell (TXCollisionInf, 16 bytes on disk): four 32-bit values that Stand stores unchanged into the
    world cells' tag (0x75505C); the decl's Single typing was not evidenced, the values are moved as integers }
  TXPatternHeightCell = array[0..1, 0..1] of LongInt;

  { 13 bytes on disk (TXCliffInf); byte 10 is the signed level Stand compares with -1 }
  TXPatternCliffCell = packed record
    Corners: array[0..1, 0..1] of Byte;
    Edges: array[0..1, 0..1] of Byte;
    Flags: array[0..1] of Byte;
    Level: ShortInt;
    Extra: array[0..1] of Byte;
  end;

  TXPatternCollection = class;

  TXPatternObject = class(TObject)
    FRaceName: AnsiString;                        { 04 }
    FBaseName: AnsiString;                        { 08 }
    FPosition: TVector;                           { 0C }
    FDirection: TVector;                          { 1C }
    FUp: TVector;                                 { 2C }
    FScaling: TVector;                            { 3C }
    function Sub_0075463C(S: TOSWParserStruct): Boolean;   { LoadFromStruct }
  end;

  TXPatternDecal = class(TObject)
    FWidth: Single;                               { 04 }
    FHeight: Single;                              { 08 }
    FPosition: TAffineVector;                     { 0C }
    FTexOffset: TAffineVector;                    { 18 }
    FScaleFactor: TAffineVector;                  { 24 }
    FTexScale: TAffineVector;                     { 30 }
    FTexRollAngle: Single;                        { 3C }
    FEpsilon: Single;                             { 40 }
    FTexRotateEnable: Boolean;                    { 44 }
    FTexScaleEnable: Boolean;                     { 45 }
    FTexOffsetEnable: Boolean;                    { 46 }
    FTexOffsetByRotate: Boolean;                  { 47 }
    FLibMaterialName: AnsiString;                 { 48 }
    FName: AnsiString;                            { 4C }
    FSummerLibMaterialName: AnsiString;           { 50 }
    FAutumnLibMaterialName: AnsiString;           { 54 }
    FWinterLibMaterialName: AnsiString;           { 58 }
    FSpringLibMaterialName: AnsiString;           { 5C }
    function Sub_007547CC(S: TOSWParserStruct): Boolean;   { LoadFromStruct }
  end;

  TXPatternWater = class(TObject)
    FName: AnsiString;                            { 04 }
    FWidth: Single;                               { 08 }
    FHeight: Single;                              { 0C }
    FPosition: TAffineVector;                     { 10 }
    function Sub_00754BB0(S: TOSWParserStruct): Boolean;   { LoadFromStruct }
  end;

  TXPattern = class(TObject)
    FOwner: TObject;                              { 04 TXPatternCollection }
    FObjects: TPersistentObjectList;              { 08 }
    FDecals: TPersistentObjectList;               { 0C }
    FWaters: TPersistentObjectList;               { 10 }
    FName: AnsiString;                            { 14 }
    FTilesStand: Boolean;                         { 18 }
    FGameObjectsStand: Boolean;                   { 19 }
    FDecalsStand: Boolean;                        { 1A }
    FWidth: Integer;                              { 1C }
    FHeight: Integer;                             { 20 }
    FMask: array of array of Boolean;             { 24 }
    FHeights: array of array of Single;           { 28 }
    FTiles: array of array of TXPatternTileCell;  { 2C }
    FCellHeights: array of array of TXPatternHeightCell; { 30 }
    FCliffs: array of array of TXPatternCliffCell; { 34 }
    FHasCliffs: Boolean;                          { 38 }
    FHeightFieldStand: Boolean;                   { 39 }
    FHeightFieldReplace: Boolean;                 { 3A }
    FHeightFieldReplaceForWater: Boolean;         { 3B }
    FHeightFieldUseRndScale: Boolean;             { 3C }
    FHeightFieldMinScale: Single;                 { 40 }
    FHeightFieldMaxScale: Single;                 { 44 }
    FHeightFieldScale: Single;                    { 48 }
    FHeightFieldSmooth: Boolean;                  { 4C }
    FHeightFieldSmoothRadius: Integer;            { 50 }
    FHeightFieldSmoothFactor: Integer;            { 54 }
    FHeightFieldSmoothOffset: Integer;            { 58 }
    FHeightFieldMin: Single;                      { 5C }
    FHeightFieldMax: Single;                      { 60 }
    FHeightFieldOffset: Single;                   { 64 }
    FTerrainScale: Single;                        { 68 }
    FObjectsScale: Single;                        { 6C }
    FRotationAngle: Single;                       { 70 }
    FOffsetX: Single;                             { 74 }
    FOffsetZ: Single;                             { 78 }
    FObjectsOffset: Boolean;                      { 7C }
    FObjectsHeightOffset: Boolean;                { 7D }
    FIgnoreMatrix: Boolean;                       { 7E }
    FObjAutoOffset: Boolean;                      { 7F }
    FPatternMaskStand: Boolean;                   { 80 }
    FPatternMaskReverceStand: Boolean;            { 81 }
    FCollisionStand: Boolean;                     { 82 }
    FSeasonStand: Boolean;                        { 83 }
    FNativeSeason: TXSeasonType;                  { 84 }
    FSummer: Boolean;                             { 85 }
    FAutumn: Boolean;                             { 86 }
    FWinter: Boolean;                             { 87 }
    FSpring: Boolean;                             { 88 }
    FLoaded: Boolean;                             { 89 }
    FObjectsLoaded: Boolean;                      { 8A }
    FDecalsLoaded: Boolean;                       { 8B }
    FWatersLoaded: Boolean;                       { 8C }
    constructor Create;                                               { 0x754CB0 }
    destructor Destroy; override;                                     { 0x754DD8 }
    function Sub_00754E1C: TXPatternObject;                           { Add }
    function Sub_00754E40: TXPatternDecal;                            { AddDecal }
    function Sub_00754E64: TXPatternWater;                            { AddWater }
    function Sub_00754E88(Index: Integer): TXPatternObject;           { GetObject }
    function Sub_00754E9C(Index: Integer): TXPatternDecal;            { GetDecal }
    function Sub_00754EB0(Index: Integer): TXPatternWater;            { GetWater }
    procedure Sub_00754EC4(Index: Integer);                           { Delete }
    procedure Sub_00754EF4(Index: Integer);                           { DeleteDecal }
    procedure Sub_00754F24(Index: Integer);                           { DeleteWater }
    procedure Sub_00754F54;                                           { Clear }
    procedure Sub_00755010(X, Y: Integer; const Cell: TXPatternCliffCell);  { SetCliffInfValue }
    procedure Sub_0075505C(X, Y, Value: Integer);                     { SetCollisionMaskValue }
    function Sub_007550F8(X, Y: Integer): Integer;                    { GetCollisionMaskValue }
    procedure Sub_00755168(X, Y: Integer; Value: Boolean);            { SetPatternMaskValue }
    procedure Sub_007551A8(X, Y: Integer; Value: Single);             { SetHeightValue }
    function Sub_007553A0(X, Y: Integer): Single;                     { GetHeightValue }
    procedure Sub_00755664(X, Y: Integer; Cell: TXPatternTileCell; ChangeSeason: Boolean);  { SetTileInfValue }
    function Sub_00755920(X, Y: Integer): TXPatternTileCell;          { GetTileInfValue }
    function Sub_00755B88(X, Y: Integer): Boolean;                    { GetMaskValue }
    function Sub_00755BC8(Value: TXPatternTileCell; Angle: Single): TXPatternTileCell;   { TurnTileInf }
    function Sub_00755C6C(Value: TXPatternCliffCell; Angle: Single): TXPatternCliffCell; { TurnCliffInf }
    function Sub_00755D1C(Value: TXPatternHeightCell; Angle: Single): TXPatternHeightCell; { TurnCollisionInf }
    procedure Sub_00755DB4(CenterY, CenterX, Radius, Unused: Single); { TerrainSmooth }
    { Stand(Player, X, Z, Angle, MinSlope, MaxSlope, UpdateTerrain) }
    procedure Sub_00755F30(P1: TXPlayer; P18, P14, A, P4, P5: Single; P2: Boolean);
    procedure Sub_0075C228(Player: TXPlayer; X, Z, Angle: Single; UpdateTerrain: Boolean);  { Stand }
    procedure Sub_0075C24C(Player: TXPlayer; X, Z, Angle, MinSlope, MaxSlope: Single;
      UpdateTerrain: Boolean);                                        { StandGroup }
    procedure Sub_0075C31C(Player: TXPlayer; X, Z, Angle: Single; UpdateTerrain: Boolean);  { StandGroup }
    function Sub_0075C340: AnsiString;                                { GetPatternRootDir }
    function Sub_0075C358: AnsiString;                                { GetPatternRootExt }
    function Sub_0075C370: Integer;                                   { GetCount }
    function Sub_0075C378: Integer;                                   { GetDecalCount }
    function Sub_0075C380: Integer;                                   { GetWaterCount }
    function Sub_0075C388(S: TOSWParserStruct): Boolean;              { LoadFromStruct }
    procedure Sub_0075CA34;                                           { LoadBin }
    procedure Sub_0075CF18;                                           { UnloadBin }
    procedure Sub_0075CF6C;                                           { LoadObj }
    procedure Sub_0075CF8C;                                           { UnloadObj }
    procedure Sub_0075CFB8;                                           { LoadDecals }
    procedure Sub_0075CFD8;                                           { UnloadDecals }
    procedure Sub_0075D004;                                           { LoadWaters }
    procedure Sub_0075D024;                                           { UnloadWaters }
  end;

  TXPatternCollection = class(TObject)
  public { t5c: links set by XProject }
    FPatterns: TPersistentObjectList; { 04 }
    FField0603: TOSWBaseSceneObject; { 08 TXPatternMask }
    FSpacePartition: TObject; { 0C }
    FTerrain: TOSWCameraInvariantObject; { 10 TXTerrain }
    FWorld: TXWorld; { 14 }
    FMap: TObject; { 18 TXMap }
    FTileSeasonLibrary: TObject; { 1C TXTileSeasonLibrary }
    FFileName: String; { 20 }
    FRootDir: String; { 24 }
    FRootExt: String; { 28 }
  public
    constructor Create;                                               { 0x75D050 }
    destructor Destroy; override;                                     { 0x75D0B0 }
    function Sub_0075D0E4: TXPattern;                                 { Add }
    function Sub_0075D108(Index: Integer): TXPattern;                 { GetPattern }
    function Sub_0075D11C(const Name: AnsiString): TXPattern;         { GetPatternByName }
    procedure Sub_0075D16C(Index: Integer);                           { Delete }
    procedure Sub_0075D1A0;                                           { Clear }
    function Sub_0075D1C8: Integer;                                   { GetCount }
    procedure Sub_0075D1D0(const Value: AnsiString);                  { LoadFromFile }
    procedure Sub_0075D23C(Stream: TStream);                          { LoadFromStream }
    function Sub_0075D298(Parser: TOSWParserEx; const Name: AnsiString): TOSWParserStruct;
                                                                      { GetPatternParserStructByPatternName }
    function Sub_0075D340(P: TXPattern): Boolean;                     { LoadObjectsToPattern }
    function Sub_0075D4C0(P: TXPattern): Boolean;                     { LoadDecalsToPattern }
    function Sub_0075D640(P: TXPattern): Boolean;                     { LoadWatersToPattern }
    procedure Sub_0075D81C(LoadBin, LoadLists: Boolean);              { LoadPatterns }
    procedure Sub_0075DBC4(UnloadBin, UnloadLists: Boolean);          { UnloadPatterns }
  end;

var
  { 0x8FA524 / 0x8FA528 (identifiers not evidenced): the pattern folder and the pattern file extension }
  PatternDirectory: AnsiString = '.\data\pattern\';
  PatternFileExt: AnsiString = '.pattern';

implementation

uses
  D7Math, OSWGeometry, OSWApplicationFileIO, OSWMisc, OSWTexture, XMath, XTerrain, XTerrainData, XTerrainDataLite,
  XTerrainBorders, XPatternMask, XMap, XSeason, XTile, XTileSeason, XProject, XDecal, XWaterField, XGameObject,
  XGroup, debug, GameUnit158, D7StrUtils;

const
  cPatternInMemory = 64 * 1024 * 1024;                      { PORT: a larger pattern file is read in pieces }
  { data of other units read by the image (vector-geometry constants), used by value }
  YVector: TAffineVector = (0, 1, 0);                       { 0x8F4A74 }
  NullHmgVector: TVector = (0, 0, 0, 0);                    { 0x8F4B04 }
  NullHmgPoint: TVector = (0, 0, 0, 1);                     { 0x8F4A98 (read as an affine vector) }
  XHmgVector: TVector = (1, 0, 0, 0);                       { 0x8F4AA4 }
  YHmgVector: TVector = (0, 1, 0, 0);                       { 0x8F4AB4 }
  XYZWHmgVector: TVector = (1, 1, 1, 1);                    { 0x8F4AF4 }
  DefaultTileColor: TVector = (1, 1, 1, 1);                 { 0x8F616C (record 0x8F6164, offset 8) }

type
  TXPatternTileCellOld = packed record                      { the 5-byte tile cell of older pattern files }
    Tiles: array[0..3] of Byte;
    Variant: Byte;
  end;

function AffineOf(const V: TVector): TAffineVector;
begin
  Result[0] := V[0]; Result[1] := V[1]; Result[2] := V[2];
end;

{ TXPatternObject }

function TXPatternObject.Sub_0075463C(S: TOSWParserStruct): Boolean;
begin
  if S <> nil then
  begin
    FRaceName := S.Sub_00896BAC('RaceName', '');
    FBaseName := S.Sub_00896BAC('BaseName', '');
    FPosition := S.Sub_00896CD4('Position', @NullHmgVector, 4);
    FDirection := S.Sub_00896CD4('Direction', @XHmgVector, 4);
    FUp := S.Sub_00896CD4('Up', @YHmgVector, 4);
    FScaling := S.Sub_00896CD4('Scaling', @XYZWHmgVector, 4);
    Result := True;
  end
  else
    Result := False;
end;

{ TXPatternDecal }

function TXPatternDecal.Sub_007547CC(S: TOSWParserStruct): Boolean;
begin
  if S <> nil then
  begin
    FWidth := S.Sub_00896B1C('Width', 0.0);
    FHeight := S.Sub_00896B1C('Height', 0.0);
    FPosition := S.Sub_008974F4('Position', AffineOf(NullHmgPoint), 3);
    FTexOffset := S.Sub_008974F4('TexOffset', AffineOf(NullHmgPoint), 3);
    FScaleFactor := S.Sub_008974F4('ScaleFactor', AffineOf(NullHmgPoint), 3);
    FTexScale := S.Sub_008974F4('TexScale', AffineOf(NullHmgPoint), 3);
    FTexRollAngle := S.Sub_00896B1C('TexRollAngle', 0.0);
    FEpsilon := S.Sub_00896B1C('Epsilon', 0.0);
    FTexRotateEnable := S.Sub_008967B4('TexRotateEnable', False);
    FTexScaleEnable := S.Sub_008967B4('TexScaleEnable', False);
    FTexOffsetEnable := S.Sub_008967B4('TexOffsetEnable', False);
    FTexOffsetByRotate := S.Sub_008967B4('TexOffsetByRotate', False);
    FLibMaterialName := S.Sub_00896BAC('LibMaterialName', '');
    FName := S.Sub_00896BAC('Name', '');
    FSummerLibMaterialName := S.Sub_00896BAC('SummerLibMaterialName', '');
    FAutumnLibMaterialName := S.Sub_00896BAC('AutumnLibMaterialName', '');
    FWinterLibMaterialName := S.Sub_00896BAC('WinterLibMaterialName', '');
    FSpringLibMaterialName := S.Sub_00896BAC('SpringLibMaterialName', '');
    Result := True;
  end
  else
    Result := False;
end;

{ TXPatternWater }

function TXPatternWater.Sub_00754BB0(S: TOSWParserStruct): Boolean;
begin
  if S <> nil then
  begin
    FName := S.Sub_00896BAC('Name', FName);
    FWidth := S.Sub_00896B1C('Width', FWidth);
    FHeight := S.Sub_00896B1C('Height', FHeight);
    FPosition := S.Sub_008974F4('Position', AffineOf(NullHmgPoint), 3);
    Result := True;
  end
  else
    Result := False;
end;

{ TXPattern }

constructor TXPattern.Create;
begin
  inherited Create;
  FObjects := TPersistentObjectList.Create;
  FDecals := TPersistentObjectList.Create;
  FWaters := TPersistentObjectList.Create;
  FTilesStand := True;
  FGameObjectsStand := True;
  FDecalsStand := True;
  FHeightFieldStand := True;
  FHeightFieldReplace := False;
  FHeightFieldReplaceForWater := False;
  FHeightFieldSmooth := True;
  FHeightFieldSmoothRadius := 3;
  FHeightFieldSmoothFactor := 4;
  FHeightFieldSmoothOffset := 2;
  FHeightFieldMinScale := 1.0;
  FHeightFieldMaxScale := 1.0;
  FHeightFieldScale := 1.0;
  FTerrainScale := 1.0;
  FObjectsScale := 1.0;
  FRotationAngle := 0;
  FPatternMaskStand := False;
  FCollisionStand := True;
  FObjectsOffset := False;
  FObjectsHeightOffset := False;
  FIgnoreMatrix := False;
  FObjAutoOffset := False;
  FHasCliffs := False;
  FSeasonStand := True;
  FNativeSeason := TXSeasonType(0);
  FSummer := True;
  FAutumn := True;
  FWinter := True;
  FSpring := True;
  FLoaded := False;
  FObjectsLoaded := False;
  FDecalsLoaded := False;
  FWatersLoaded := False;
  FOwner := nil;
end;

destructor TXPattern.Destroy;
begin
  Sub_00754F54;
  FWaters.Free;
  FDecals.Free;
  FObjects.Free;
  inherited Destroy;
end;

function TXPattern.Sub_00754E1C: TXPatternObject;
begin
  Result := TXPatternObject.Create;
  FObjects.Sub_0089DD90(Result);
end;

function TXPattern.Sub_00754E40: TXPatternDecal;
begin
  Result := TXPatternDecal.Create;
  FDecals.Sub_0089DD90(Result);
end;

function TXPattern.Sub_00754E64: TXPatternWater;
begin
  Result := TXPatternWater.Create;
  FWaters.Sub_0089DD90(Result);
end;

function TXPattern.Sub_00754E88(Index: Integer): TXPatternObject;
begin
  Result := TXPatternObject(FObjects.Sub_0089DF30(Index));
end;

function TXPattern.Sub_00754E9C(Index: Integer): TXPatternDecal;
begin
  Result := TXPatternDecal(FDecals.Sub_0089DF30(Index));
end;

function TXPattern.Sub_00754EB0(Index: Integer): TXPatternWater;
begin
  Result := TXPatternWater(FWaters.Sub_0089DF30(Index));
end;

procedure TXPattern.Sub_00754EC4(Index: Integer);
begin
  if (Index >= 0) and (Index < FObjects.FCount) then
  begin
    FObjects.Sub_0089DF30(Index).Free;
    FObjects.Sub_0089DE54(Index);
  end;
end;

procedure TXPattern.Sub_00754EF4(Index: Integer);
begin
  if (Index >= 0) and (Index < FDecals.FCount) then
  begin
    FDecals.Sub_0089DF30(Index).Free;
    FDecals.Sub_0089DE54(Index);
  end;
end;

procedure TXPattern.Sub_00754F24(Index: Integer);
begin
  if (Index >= 0) and (Index < FWaters.FCount) then
  begin
    FWaters.Sub_0089DF30(Index).Free;
    FWaters.Sub_0089DE54(Index);
  end;
end;

procedure TXPattern.Sub_00754F54;
var
  I: Integer;
begin
  FMask := nil;
  FHeights := nil;
  FTiles := nil;
  FCellHeights := nil;
  FCliffs := nil;
  for I := FObjects.FCount - 1 downto 0 do
    Sub_00754EC4(I);
  for I := FDecals.FCount - 1 downto 0 do
    Sub_00754EF4(I);
  for I := FWaters.FCount - 1 downto 0 do
    Sub_00754F24(I);
  FLoaded := False;
  FObjectsLoaded := False;
  FDecalsLoaded := False;
  FWatersLoaded := False;
end;

procedure TXPattern.Sub_00755010(X, Y: Integer; const Cell: TXPatternCliffCell);
var
  Data: TXTerrainData;
  HalfHeight, HalfWidth: Integer;
begin
  Data := TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldC8;
  HalfHeight := Data.FHeight div 2;
  HalfWidth := Data.FWidth div 2;
  Data.Sub_0082ED4C(HalfWidth + Y, X + HalfHeight, TCell(Pointer(@Cell)^));  { same 13-byte cell }
end;

procedure TXPattern.Sub_0075505C(X, Y, Value: Integer);
var
  World: TXWorld;
  W, A, B: Integer;
begin
  World := TXPatternCollection(FOwner).FWorld;
  W := World.FHeight;
  if (X > -W div 2) and (X < W div 2) and (Y > -World.FWidth div 2) and (Y < World.FWidth div 2) then
  begin
    A := X + W div 2;
    B := Y + World.FWidth div 2;
    if World.FField0954 then
      World.Sub_007D9694(A, B, Value);
    TXPatternCollection(FOwner).FWorld.FCells[A][B].FTag := Value;
  end;
end;

function TXPattern.Sub_007550F8(X, Y: Integer): Integer;
var
  World: TXWorld;
begin
  Result := 0; { PORT: the original returns an undefined register value when (X, Y) is outside the world }
  World := TXPatternCollection(FOwner).FWorld;
  if (X > -World.FHeight div 2) and (X < World.FHeight div 2) and
     (Y > -World.FWidth div 2) and (Y < World.FWidth div 2) then
    Result := World.FCells[X + World.FHeight div 2][Y + World.FWidth div 2].FTag;
end;

procedure TXPattern.Sub_00755168(X, Y: Integer; Value: Boolean);
var
  Mask: TXPatternMask;
begin
  Mask := TXPatternMask(TXPatternCollection(FOwner).FField0603);
  Mask.Sub_00764E04(X + Mask.FieldA4 div 2, Y + Mask.FieldA0 div 2, Byte(Value));
end;

procedure TXPattern.Sub_007551A8(X, Y: Integer; Value: Single);
var
  T: TXTerrain;
  HalfX, HalfY, B: Integer;
begin
  T := TXTerrain(TXPatternCollection(FOwner).FTerrain);
  HalfX := T.FFieldC8.FHeight div 2;
  HalfY := T.FFieldC8.FWidth div 2;
  B := Sub_004A6A5C(T.FFieldE8.BorderSize);
  if X < -HalfX then
  begin
    if Y < -HalfY then
      T.FFieldE8.FGrids[0].Sub_0059B934(X + B + HalfX, Y + B + HalfY, Value)
    else if Y <= HalfY then
      T.FFieldE8.FGrids[1].Sub_0059B934(X + B + HalfX, Y + HalfY, Value)
    else
      T.FFieldE8.FGrids[2].Sub_0059B934(X + B + HalfX, Y - HalfY, Value);
  end
  else if X <= HalfX then
  begin
    if Y < -HalfY then
      T.FFieldE8.FGrids[3].Sub_0059B934(X + HalfX, Y + B + HalfY, Value)
    else if Y <= HalfY then
      T.FFieldC8.Sub_0082EE04(Y + HalfY, HalfX - X, Value)
    else
      T.FFieldE8.FGrids[4].Sub_0059B934(X + HalfX, Y - HalfY, Value);
  end
  else
  begin
    if Y < -HalfY then
      T.FFieldE8.FGrids[5].Sub_0059B934(X - HalfX, Y + B + HalfY, Value)
    else if Y <= HalfY then
      T.FFieldE8.FGrids[6].Sub_0059B934(X - HalfX, Y + HalfY, Value)
    else
      T.FFieldE8.FGrids[7].Sub_0059B934(X - HalfX, Y - HalfY, Value);
  end;
end;

function TXPattern.Sub_007553A0(X, Y: Integer): Single;
var
  T: TXTerrain;
  O, HH, HW: Integer;
begin
  T := TXTerrain(TXPatternCollection(FOwner).FTerrain);
  HW := T.FFieldC8.FHeight div 2;
  HH := T.FFieldC8.FWidth div 2;
  O := T.FFieldE8.FGrids[3].FWidth;
  if X < -HW then
  begin
    if Y < -HH then
      Result := T.FFieldE8.FGrids[0].Sub_0059B8FC(HW + (X + O), HH + (Y + O))
    else if Y <= HH then
      Result := T.FFieldE8.FGrids[1].Sub_0059B8FC(HW + (X + O), Y + HH)
    else
      Result := T.FFieldE8.FGrids[2].Sub_0059B8FC(HW + (X + O), Y - HH);
  end
  else if X <= HW then
  begin
    if Y < -HH then
      Result := T.FFieldE8.FGrids[3].Sub_0059B8FC(X + HW, HH + (Y + O))
    else if Y <= HH then
      Result := T.FFieldC8.Sub_0082EDCC(Y + HH, HW - X)
    else
      Result := T.FFieldE8.FGrids[4].Sub_0059B8FC(X + HW, Y - HH);
  end
  else
  begin
    if Y < -HH then
      Result := T.FFieldE8.FGrids[5].Sub_0059B8FC(X - HW, HH + (Y + O))
    else if Y <= HH then
      Result := T.FFieldE8.FGrids[6].Sub_0059B8FC(X - HW, Y + HH)
    else
      Result := T.FFieldE8.FGrids[7].Sub_0059B8FC(X - HW, Y - HH);
  end;
end;

procedure TXPattern.Sub_00755664(X, Y: Integer; Cell: TXPatternTileCell; ChangeSeason: Boolean);

  { 0x755578 (SetTileInfValue.ChangeIndex): maps a tile index of the pattern's native season to the index of the
    same tile block in the map's current season }
  function Sub_00755578(Index: Integer): Integer;
  var
    SeasonSet: TXSeasonSet;
    Block: TXTileBlock;
    TileSeason: TXTileSeason;
    Name: AnsiString;
    I: Integer;
  begin
    Result := Index;
    Name := '';
    SeasonSet := TXMap(TXPatternCollection(FOwner).FMap).FSeasonSet;
    if Byte(FNativeSeason) <> SeasonSet.FSeasonIndex then
    begin
      Block := SeasonSet.Sub_00576DFC(FNativeSeason).Sub_0082E2F4(Index);
      if Block <> nil then
      begin
        TileSeason := TXTileSeasonLibrary(TXPatternCollection(FOwner).FTileSeasonLibrary).Sub_005DF5E4(
          Block.FTileBlockName);
        if TileSeason <> nil then
          Name := TileSeason.Sub_005DF3A8(TXSeasonType(
            TXMap(TXPatternCollection(FOwner).FMap).FSeasonSet.FSeasonIndex));
      end;
      if Name <> '' then
      begin
        SeasonSet := TXMap(TXPatternCollection(FOwner).FMap).FSeasonSet;
        I := SeasonSet.Sub_00576DFC(TXSeasonType(SeasonSet.FSeasonIndex)).Sub_0082E438(Name);
        if I >= 0 then
          Result := I;
      end;
    end;
  end;

var
  T: TXTerrain;
  W, H, LC: Integer;
  B: Byte;
begin
  T := TXTerrain(TXPatternCollection(FOwner).FTerrain);
  W := T.FFieldC8.FHeight div 2;
  H := T.FFieldC8.FWidth div 2;
  LC := Sub_004A6A5C(T.FFieldE8.BorderSize);
  if (-W > X) or (W <= X) or (Y < -H) or (Y >= H) then
  begin
    B := Cell.Tiles[0, 0];
    Cell.Tiles[0, 0] := Cell.Tiles[0, 1];
    Cell.Tiles[0, 1] := Cell.Tiles[1, 1];
    Cell.Tiles[1, 1] := Cell.Tiles[1, 0];
    Cell.Tiles[1, 0] := B;
  end;
  if FSeasonStand then
    if ChangeSeason then
    begin
      Cell.Tiles[0, 0] := Sub_00755578(Cell.Tiles[0, 0]);
      Cell.Tiles[0, 1] := Sub_00755578(Cell.Tiles[0, 1]);
      Cell.Tiles[1, 1] := Sub_00755578(Cell.Tiles[1, 1]);
      Cell.Tiles[1, 0] := Sub_00755578(Cell.Tiles[1, 0]);
    end;
  if -W > X then
  begin
    if Y < -H then T.FFieldE8.FGrids[0].Sub_0059B8A4(-X - W - 1, LC + Y + H, TXTerrainDataLiteCell(Cell))
    else if Y < H then T.FFieldE8.FGrids[1].Sub_0059B8A4(-X - W - 1, Y + H, TXTerrainDataLiteCell(Cell))
    else T.FFieldE8.FGrids[2].Sub_0059B8A4(-X - W - 1, Y - H, TXTerrainDataLiteCell(Cell));
  end
  else if W > X then
  begin
    if Y < -H then T.FFieldE8.FGrids[3].Sub_0059B8A4(-X + W - 1, LC + Y + H, TXTerrainDataLiteCell(Cell))
    else if Y < H then T.FFieldC8.Sub_0082ECAC(Y + H, X + W, TTile(Cell))
    else T.FFieldE8.FGrids[4].Sub_0059B8A4(-X + W - 1, Y - H, TXTerrainDataLiteCell(Cell));
  end
  else
  begin
    if Y < -H then T.FFieldE8.FGrids[5].Sub_0059B8A4(-X + LC + W - 1, LC + Y + H, TXTerrainDataLiteCell(Cell))
    else if Y < H then T.FFieldE8.FGrids[6].Sub_0059B8A4(-X + LC + W - 1, Y + H, TXTerrainDataLiteCell(Cell))
    else T.FFieldE8.FGrids[7].Sub_0059B8A4(-X + LC + W - 1, Y - H, TXTerrainDataLiteCell(Cell));
  end;
end;

function TXPattern.Sub_00755920(X, Y: Integer): TXPatternTileCell;
var
  T: TXTerrain;
  HalfX, HalfY, B: Integer;
  Temp: Byte;
begin
  T := TXTerrain(TXPatternCollection(FOwner).FTerrain);
  HalfX := T.FFieldC8.FHeight div 2;
  HalfY := T.FFieldC8.FWidth div 2;
  B := T.FFieldE8.FGrids[3].FWidth;
  if X < -HalfX then
  begin
    if Y < -HalfY then Result := TXPatternTileCell(T.FFieldE8.FGrids[0].Sub_0059B854(-X - HalfX - 1, Y + B + HalfY))
    else if Y < HalfY then Result := TXPatternTileCell(T.FFieldE8.FGrids[1].Sub_0059B854(-X - HalfX - 1, Y + HalfY))
    else Result := TXPatternTileCell(T.FFieldE8.FGrids[2].Sub_0059B854(-X - HalfX - 1, Y - HalfY));
  end
  else if X < HalfX then
  begin
    if Y < -HalfY then Result := TXPatternTileCell(T.FFieldE8.FGrids[3].Sub_0059B854(-X + HalfX - 1, Y + B + HalfY))
    else if Y < HalfY then Result := TXPatternTileCell(T.FFieldC8.Sub_0082EC5C(Y + HalfY, X + HalfX))
    else Result := TXPatternTileCell(T.FFieldE8.FGrids[4].Sub_0059B854(-X + HalfX - 1, Y - HalfY));
  end
  else
  begin
    if Y < -HalfY then Result := TXPatternTileCell(T.FFieldE8.FGrids[5].Sub_0059B854(-X + B + HalfX - 1, Y + B + HalfY))
    else if Y < HalfY then Result := TXPatternTileCell(T.FFieldE8.FGrids[6].Sub_0059B854(-X + B + HalfX - 1, Y + HalfY))
    else Result := TXPatternTileCell(T.FFieldE8.FGrids[7].Sub_0059B854(-X + B + HalfX - 1, Y - HalfY));
  end;
  if (X < -HalfX) or (X >= HalfX) or (Y < -HalfY) or (Y >= HalfY) then
  begin
    Temp := Result.Tiles[0, 0];
    Result.Tiles[0, 0] := Result.Tiles[1, 0];
    Result.Tiles[1, 0] := Result.Tiles[1, 1];
    Result.Tiles[1, 1] := Result.Tiles[0, 1];
    Result.Tiles[0, 1] := Temp;
  end;
end;

function TXPattern.Sub_00755B88(X, Y: Integer): Boolean;
begin
  if (X > -1) and (X <= High(FMask)) and (Y > -1) and (Y <= High(FMask[X])) then
    Result := FMask[X][Y]
  else
    Result := True;
end;

function TXPattern.Sub_00755BC8(Value: TXPatternTileCell; Angle: Single): TXPatternTileCell;
var
  I: Integer;
begin
  Result := Value;
  if Angle < 0 then
    Angle := 2 * Pi + Angle;
  for I := 1 to Sub_004A6A5C(Sub_004A6520(Angle) / 90) do
  begin
    Result.Tiles[0, 0] := Value.Tiles[0, 1];
    Result.Tiles[1, 0] := Value.Tiles[0, 0];
    Result.Tiles[1, 1] := Value.Tiles[1, 0];
    Result.Tiles[0, 1] := Value.Tiles[1, 1];
    Value := Result;
  end;
end;

function TXPattern.Sub_00755C6C(Value: TXPatternCliffCell; Angle: Single): TXPatternCliffCell;
var
  I: Integer;
begin
  Result := Value;
  if Angle < 0 then
    Angle := 2 * Pi + Angle;
  for I := 1 to Sub_004A6A5C(Sub_004A6520(Angle) / 90) do
  begin
    Result.Corners[0, 0] := Value.Corners[0, 1];
    Result.Corners[1, 0] := Value.Corners[0, 0];
    Result.Corners[1, 1] := Value.Corners[1, 0];
    Result.Corners[0, 1] := Value.Corners[1, 1];
    Result.Edges[0, 0] := Value.Edges[0, 1];
    Result.Edges[1, 0] := Value.Edges[0, 0];
    Result.Edges[1, 1] := Value.Edges[1, 0];
    Result.Edges[0, 1] := Value.Edges[1, 1];
    Value := Result;
  end;
end;

function TXPattern.Sub_00755D1C(Value: TXPatternHeightCell; Angle: Single): TXPatternHeightCell;
var
  I: Integer;
begin
  Result := Value;
  if Angle < 0 then
    Angle := 2 * Pi + Angle;
  for I := 1 to Sub_004A6A5C(Sub_004A6520(Angle) / 90) do
  begin
    Result[0, 0] := Value[1, 0];
    Result[0, 1] := Value[0, 0];
    Result[1, 1] := Value[0, 1];
    Result[1, 0] := Value[1, 1];
    Value := Result;
  end;
end;

procedure TXPattern.Sub_00755DB4(CenterY, CenterX, Radius, Unused: Single);
var
  MinX, MaxX, MinY, MaxY, X, Y: Integer;
  A, B, C, D: Single;
begin
  MinX := Sub_004A6A5C(CenterX - Radius);
  MaxX := Sub_004A6A5C(CenterX + Radius);
  MinY := Sub_004A6A5C(CenterY - Radius);
  MaxY := Sub_004A6A5C(CenterY + Radius);
  for X := MinX to MaxX do
    for Y := MinY to MaxY do
      if Sqr(X - CenterX) + Sqr(Y - CenterY) < Sqr(Radius) then
      begin
        A := Sub_007553A0(X - 1, Y);
        B := Sub_007553A0(X + 1, Y);
        C := Sub_007553A0(X, Y - 1);
        D := Sub_007553A0(X, Y + 1);
        Sub_007551A8(X, Y, (A + B + C + D) / 4);
      end;
end;

procedure TXPattern.Sub_00755F30(P1: TXPlayer; P18, P14, A, P4, P5: Single; P2: Boolean);
var
  L10: Single;
  J, W, H: Integer;
  L20: Single;
  L24, L28: Integer;
  L29, L2A: Boolean;
  L30, L34: Single;
  L38: Integer;
  L39: Boolean;
  L40: Single;
  M: array of array of Boolean;
  L48: TXGameObject;
  L4C, L50: Integer;
  L54, L58, L5C, L60, L64, L68, L6C, L70: Single;
  L94: TXPatternTileCell;
  LA1: TXPatternCliffCell;
  LB4: TXPatternHeightCell;
  LC0, LCC: TAffineVector;
  LD8: TXPatternTileCell;
  LF0, LFC, L108, L114, L120, L12C, L138, L144: TAffineVector;
  I, X0, Y0, K: Integer;
  PR: TXPatternObject;
  PR2: TXPatternDecal;
  PR3: TXPatternWater;
  G: TXTerrainData;
  O2: TXDecal;
  O3: TXWaterField;
begin
  if not FLoaded then Sub_0075CA34;
  if not FObjectsLoaded then Sub_0075CF6C;
  if not FDecalsLoaded then Sub_0075CFB8;
  if not FWatersLoaded then Sub_0075D004;
  if Abs(A - Sub_004A6A5C(A / (Pi / 2)) * (Pi / 2)) < cXMathEpsilon then begin
    L144 := Sub_004A2170(FOffsetX, 0, FOffsetZ);
    Sub_004A3B9C(L144, -A);
    L30 := P18 + L144[0];
    L34 := P14 + L144[2];
  end else begin
    L30 := P18 + FOffsetX;
    L34 := P14 + FOffsetZ;
  end;
  L4C := (FWidth - 1) div 2;
  L50 := (FHeight - 1) div 2;
  X0 := Sub_004A6AA0(L30 - L4C);
  Y0 := Sub_004A6AA0(L34 - L50);
  W := FWidth + X0 - 1;
  H := FHeight + Y0 - 1;
  L54 := Sub_004A6AA0((W + X0) / 2) + 0.5;
  L5C := (W + X0) / 2 - L54;
  L58 := Sub_004A6AA0((H + Y0) / 2) + 0.5;
  L60 := (H + Y0) / 2 - L58;
  L138 := Sub_004A2188(L5C, 0, L60);
  Sub_004A3B9C(L138, 2 * Pi - A);
  L5C := L138[0] + L54;
  L60 := L138[2] + L58;
  SetLength(M, H - Y0 + 1, W - X0 + 1);
  for J := 0 to H - Y0 do
    M[J, W - X0] := True;
  for I := 0 to W - X0 do
    M[H - Y0, I] := True;
  for J := Y0 to H - 1 do
    for I := X0 to W - 1 do begin
      L39 := FMask[J - Y0, I - X0];
      L24 := Sub_004A6A5C(Sub_004A6A5C(Cos(A)) * (KeepExt(J) - L58 + 0.5) + Sub_004A6A5C(Sin(A)) * (I - L54 + 0.5) + L58 - 0.5);
      L28 := Sub_004A6A5C(Sub_004A6A5C(Cos(A)) * (KeepExt(I) - L54 + 0.5) - Sub_004A6A5C(Sin(A)) * (J - L58 + 0.5) + L54 - 0.5);
      if FPatternMaskStand and L39 then
        Sub_00755168(L24, L28, L39);
      if FPatternMaskReverceStand and not L39 then
        Sub_00755168(L24, L28, not L39);
      M[J - Y0, I - X0] := L39;
    end;
  if FHeightFieldUseRndScale then
    L20 := Sub_004A2B6C(FHeightFieldMinScale, FHeightFieldMaxScale, Random)
  else
    L20 := FHeightFieldScale;
  L10 := TXTerrain(TXPatternCollection(FOwner).FTerrain).Sub_00810498(L30, -L34);
  if FHeightFieldStand then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L40 := FHeights[J - Y0, I - X0];
        if not FHeightFieldReplaceForWater then
          L40 := (L40 - FHeightFieldMin) * L20 + FHeightFieldMin
        else
          L40 := L40 * L20;
        if not M[J - Y0, I - X0] then
          if FHeightFieldReplaceForWater then
            Sub_007551A8(L24, L28, L40 + FHeightFieldOffset)
          else if FHeightFieldReplace then
            Sub_007551A8(L24, L28, L10 + L40 + FHeightFieldOffset)
          else
            Sub_007551A8(L24, L28, (KeepExt(L10) - Sub_007553A0(L24, L28)) * FTerrainScale + L40 + FHeightFieldOffset + Sub_007553A0(L24, L28));
      end;
  if FTilesStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Sub_004A6A5C(Cos(A))) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sub_004A6A5C(Sin(A))) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Sub_004A6A5C(Cos(A))) * (I - (W + X0) / 2) - Sub_004A6A5C(Sub_004A6A5C(Sin(A))) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := FTiles[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          Sub_00755664(L24, L28, Sub_00755BC8(L94, A), True);
      end;
  if FCollisionStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LB4 := FCellHeights[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then begin
          LB4 := Sub_00755D1C(LB4, A);
          if Sub_007550F8(L24 * 2, L28 * 2) = 0 then
            Sub_0075505C(L24 * 2, L28 * 2, LB4[0, 0]);
          if Sub_007550F8(L24 * 2, L28 * 2 + 1) = 0 then
            Sub_0075505C(L24 * 2, L28 * 2 + 1, LB4[0, 1]);
          if Sub_007550F8(L24 * 2 + 1, L28 * 2) = 0 then
            Sub_0075505C(L24 * 2 + 1, L28 * 2, LB4[1, 0]);
          if Sub_007550F8(L24 * 2 + 1, L28 * 2 + 1) = 0 then
            Sub_0075505C(L24 * 2 + 1, L28 * 2 + 1, LB4[1, 1]);
        end;
      end;
  L2A := False;
  if FHasCliffs then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LA1 := FCliffs[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          Sub_00755010(L24, L28, Sub_00755C6C(LA1, A));
        if LA1.Level > -1 then
          L2A := True;
      end;
  if FHeightFieldStand and FHeightFieldSmooth then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        if not M[J - Y0, I - X0] then
          if (J = Y0) or (J = H) or (I = X0) or (W = I) or M[J - Y0 + 1, I - X0] or M[J - Y0 - 1, I - X0]
            or M[J - Y0, I - X0 + 1] or M[J - Y0, I - X0 + 1] or M[J - Y0 + 1, I - X0 + 1] or M[J - Y0 + 1, I - X0 - 1]
            or M[J - Y0 - 1, I - X0 - 1] or M[J - Y0 - 1, I - X0 + 1] then
            for K := 0 to FHeightFieldSmoothFactor - 1 do
              Sub_00755DB4(Sub_004A6A5C((L28 - L30) * (FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L28),
                Sub_004A6A5C((L24 - L34) * ((FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) * 0.8) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L24), FHeightFieldSmoothRadius, 0);
      end;
  if L2A then begin
    TXTerrain(TXPatternCollection(FOwner).FTerrain).Sub_0080F848(Sub_004A6A5C(L30), -Sub_004A6A5C(L34), True, Sub_004A6A5C(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
    TXTerrain(TXPatternCollection(FOwner).FTerrain).Sub_0080F848(Sub_004A6A5C(L30), -Sub_004A6A5C(L34), True, Sub_004A6A5C(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
  end;
  if FTilesStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do
        if M[J - Y0, I - X0] then begin
          if (J <> Y0) and not M[J - Y0 - 1, I - X0] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 0];
            L94.Tiles[1, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 0];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (J <> H) and not M[J - Y0 + 1, I - X0] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 1];
            L94.Tiles[1, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (I <> X0) and not M[J - Y0, I - X0 - 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 0];
            L94.Tiles[1, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 1];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (W <> I) and not M[J - Y0, I - X0 + 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 0];
            L94.Tiles[0, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (J <> Y0) and (I <> X0) and not M[J - Y0 - 1, I - X0 - 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 0];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (J <> Y0) and (W <> I) and not M[J - Y0 - 1, I - X0 + 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 0];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (J <> H) and (I <> X0) and not M[J - Y0 + 1, I - X0 - 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 1];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
          if (J <> W) and (W <> I) and not M[J - Y0 + 1, I - X0 + 1] then begin
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
          end;
        end;
  if FTilesStand then
    for I := X0 to W - 1 do begin
      J := Y0;
      if not M[J - Y0, I - X0] then begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 1];
        L94.Tiles[1, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 1];
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
      end;
      J := H - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 0];
        L94.Tiles[1, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 0];
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
      end;
    end;
  if FTilesStand then
    for J := Y0 to H - 1 do begin
      I := X0;
      if not M[J - Y0, I - X0] then begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 0];
        L94.Tiles[0, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[1, 1];
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
      end;
      I := W - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := Sub_00755BC8(Sub_00755920(L24, L28), -A);
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[1, 0] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 0];
        L94.Tiles[1, 1] := Sub_00755BC8(Sub_00755920(L24, L28), -A).Tiles[0, 1];
        L24 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + Sub_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := Sub_004A6AA0(Sub_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - Sub_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        Sub_00755664(L24, L28, Sub_00755BC8(L94, A), False);
      end;
    end;
  if P2 and FHeightFieldStand then
    TXTerrain(TXPatternCollection(FOwner).FTerrain).Sub_0080D024;
  if (P1 <> nil) and FGameObjectsStand then
    for J := 0 to Sub_0075C370 - 1 do begin
      PR := Sub_00754E88(J);
      LC0 := Sub_004A2188(PR.FPosition[0], 0, PR.FPosition[2]);
      LCC := Sub_004A3C7C(LC0, 2 * Pi - A);
      Sub_004A35D4(LCC, FObjectsScale);
      if FObjectsOffset then
        LFC := Sub_004A2188(L30 + LCC[0], 0, L34 + LCC[2])
      else
        LFC := Sub_004A2188(L5C + LCC[0], 0, L60 + LCC[2]);
      if FObjectsHeightOffset then
        LFC[1] := PR.FPosition[1] * FObjectsScale * L20;
      L29 := False;
      if ((P4 > 0) or (P5 < 90)) and Sub_004A6B30(LFC[0], -TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD4 div 2, TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD4 div 2)
        and Sub_004A6B30(LFC[2], -TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD8 div 2, TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD8 div 2) then begin
        G := TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldC8;
        LF0 := Sub_004A2188(TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD4 div 2 + LFC[0], 0, -LFC[2] + TXTerrain(TXPatternCollection(FOwner).FTerrain).FFieldD8 div 2);
        L24 := Sub_004A6AA0(LF0[0]);
        L28 := Sub_004A6AA0(LF0[2]);
        L108 := Sub_004A2144(L24, G.Sub_0082EDCC(L24, L28), L28);
        L114 := Sub_004A2144(L24 + 1, G.Sub_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := Sub_004A2144(L24, G.Sub_0082EDCC(L24, L28 + 1), L28 + 1);
        LC0 := Sub_004A3308(Sub_004A2504(L120, L108));
        LCC := Sub_004A3308(Sub_004A2504(L120, L114));
        L12C := Sub_004A3308(Sub_004A2A60(LCC, LC0));
        L64 := Sub_004A31FC(Sub_004A2A60(L12C, YVector));
        L68 := Sub_004A29D0(L12C, YVector);
        L6C := Sub_004A6520(Sub_0050DBF0(L64, L68));
        if L6C > 90 then
          L6C := 180 - L6C;
        L108 := Sub_004A2144(L24, G.Sub_0082EDCC(L24, L28), L28);
        L114 := Sub_004A2144(L24 + 1, G.Sub_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := Sub_004A2144(L24 + 1, G.Sub_0082EDCC(L24 + 1, L28), L28);
        LC0 := Sub_004A3308(Sub_004A2504(L120, L108));
        LCC := Sub_004A3308(Sub_004A2504(L120, L114));
        L12C := Sub_004A3308(Sub_004A2A60(LCC, LC0));
        L64 := Sub_004A31FC(Sub_004A2A60(L12C, YVector));
        L68 := Sub_004A29D0(L12C, YVector);
        L70 := Sub_004A6520(Sub_0050DBF0(L64, L68));
        if L70 > 90 then
          L70 := 180 - L70;
        if (L6C < P5) and (L70 < P5) and (L6C > P4) and (L70 > P4) then
          L29 := True;
      end else
        L29 := True;
      if L29 then begin
        L48 := P1.Sub_0078EC3C(PR.FRaceName, PR.FBaseName, LFC, 0, 0, 0, 0, 0, 0, 0);
        if L48 <> nil then begin
          if FObjAutoOffset and not L48.Sub_007CA824 then begin
            L10 := TXTerrain(TXPatternCollection(FOwner).FTerrain).Sub_00810498(LFC[0], -LFC[2]);
            LFC[1] := LFC[1] + L10;
            L48.FPosition.Sub_00890D00(LFC);
          end;
          if FObjectsHeightOffset then begin
            L48.Sub_007CA724(False);
            L48.FPosition.Sub_00890D00(LFC);
          end;
          if not FIgnoreMatrix then begin
            L48.FDirection.Sub_00890CD0(PR.FDirection);
            L48.FScaling.Sub_00890CD0(Sub_004A36CC(PR.FScaling, FObjectsScale));
            L48.FUp.Sub_00890CD0(PR.FUp);
            L48.Sub_007CCA74(Sub_004A6520(A));
            LFC[1] := L48.FPosition.Sub_00890D28[1];
            L48.FPosition.Sub_00890D00(LFC);
          end;
        end else
          Sub_008CECB0('TXPattern.Stand()-pattern: ' + FName + ', failed to create gameobject: ' + PR.FRaceName + ' ' + PR.FBaseName);
      end;
    end;
  if FDecalsStand then
    for J := 0 to Sub_0075C378 - 1 do begin
      PR2 := Sub_00754E9C(J);
      LC0 := Sub_004A2188(PR2.FPosition[0], 0, PR2.FPosition[2]);
      LCC := Sub_004A3C7C(LC0, 2 * Pi - A);
      Sub_004A35D4(LCC, FObjectsScale);
      if FObjectsOffset then
        LFC := Sub_004A2188(L30 + LCC[0], 0, L34 + LCC[2])
      else
        LFC := Sub_004A2188(L5C + LCC[0], 0, L60 + LCC[2]);
      O2 := TXProject(TXMap(TXPatternCollection(FOwner).FMap).FField0657).GetDecalManager.Sub_0080C5D0;
      if O2 <> nil then begin
        O2.SetWidth(PR2.FWidth);
        O2.SetHeight(PR2.FHeight);
        O2.FPosition.Sub_00890D00(LFC);
        O2.FFieldB8 := PR2.FTexOffset[0];
        O2.FFieldBC := PR2.FTexOffset[1];
        O2.FFieldC0 := PR2.FTexOffset[2];
        O2.Sub_0080B208(Sub_004A368C(PR2.FScaleFactor, FObjectsScale));
        O2.FFieldD0 := PR2.FTexScale[0];
        O2.FFieldD4 := PR2.FTexScale[1];
        O2.FFieldD8 := PR2.FTexScale[2];
        O2.SetTexRollAngle(PR2.FTexRollAngle);
        O2.SetEpsilon(PR2.FEpsilon);
        O2.FField110 := PR2.FTexRotateEnable;
        O2.FField111 := PR2.FTexScaleEnable;
        O2.FField112 := PR2.FTexOffsetEnable;
        O2.FField113 := PR2.FTexOffsetByRotate;
        O2.FFieldA0.SetLibMaterialName(PR2.FLibMaterialName);
        O2.FFieldA8 := PR2.FName;
        O2.FField13C := PR2.FSummerLibMaterialName;
        O2.FField140 := PR2.FAutumnLibMaterialName;
        O2.FField144 := PR2.FWinterLibMaterialName;
        O2.FField148 := PR2.FSpringLibMaterialName;
        O2.Sub_004CB434(Sub_004A6520(A));
        O2.Sub_0080B0CC;
      end;
    end;
  for J := 0 to Sub_0075C380 - 1 do begin
    PR3 := Sub_00754EB0(J);
    LC0 := Sub_004A2188(PR3.FPosition[0], PR3.FPosition[1], PR3.FPosition[2]);
    if not FHeightFieldReplaceForWater then
      LC0[1] := LC0[1] + L10;
    LCC := Sub_004A3C7C(LC0, 2 * Pi - A);
    Sub_004A35D4(LCC, FObjectsScale);
    if FObjectsOffset then
      LFC := Sub_004A2188(L30 + LCC[0], LCC[1], L34 + LCC[2])
    else
      LFC := Sub_004A2188(L5C + LCC[0], LCC[1], L60 + LCC[2]);
    O3 := TXWaterFields(TXMap(TXPatternCollection(FOwner).FMap).FWaterFields).Sub_0073B8E4;
    if O3 <> nil then begin
      O3.FFieldA0 := PR3.FName;
      O3.Sub_0073AB0C(PR3.FWidth);
      O3.Sub_0073AAC8(PR3.FHeight);
      O3.FPosition.Sub_00890D00(LFC);
    end;
  end;
end;

procedure TXPattern.Sub_0075C228(Player: TXPlayer; X, Z, Angle: Single; UpdateTerrain: Boolean);
begin
  Sub_00755F30(Player, X, Z, Angle, 0, 90, UpdateTerrain);
end;

procedure TXPattern.Sub_0075C24C(Player: TXPlayer; X, Z, Angle, MinSlope, MaxSlope: Single;
  UpdateTerrain: Boolean);
var
  N, I: Integer;
  G: TXGroup;
begin
  N := Player.Sub_0078EDEC;
  Sub_00755F30(Player, X, Z, Angle, MinSlope, MaxSlope, UpdateTerrain);
  G := Player.Sub_0078EE04;
  G.FName := 'group.' + IntToStr(Player.FGroups.Count);
  for I := Player.Sub_0078EDEC - 1 downto N do
    G.Sub_007B1D74(Player.Sub_0078E3E8(I));
end;

procedure TXPattern.Sub_0075C31C(Player: TXPlayer; X, Z, Angle: Single; UpdateTerrain: Boolean);
begin
  Sub_0075C24C(Player, X, Z, Angle, 0, 90, UpdateTerrain);
end;

function TXPattern.Sub_0075C340: AnsiString;
begin
  Result := TXPatternCollection(FOwner).FRootDir;
end;

function TXPattern.Sub_0075C358: AnsiString;
begin
  Result := TXPatternCollection(FOwner).FRootExt;
end;

function TXPattern.Sub_0075C370: Integer;
begin
  Result := FObjects.FCount;
end;

function TXPattern.Sub_0075C378: Integer;
begin
  Result := FDecals.FCount;
end;

function TXPattern.Sub_0075C380: Integer;
begin
  Result := FWaters.FCount;
end;

function TXPattern.Sub_0075C388(S: TOSWParserStruct): Boolean;
begin
  Sub_00754F54;
  if S <> nil then
  begin
    FName := S.Sub_00896BAC('Name', '');
    FWidth := S.Sub_00896A8C('Width', 0);
    FHeight := S.Sub_00896A8C('Height', 0);
    FTilesStand := S.Sub_008967B4('TilesStand', True);
    FGameObjectsStand := S.Sub_008967B4('GameObjectsStand', True);
    FDecalsStand := S.Sub_008967B4('DecalsStand', True);
    FHeightFieldStand := S.Sub_008967B4('HeightFieldStand', True);
    FHeightFieldReplace := S.Sub_008967B4('HeightFieldReplace', False);
    FHeightFieldReplaceForWater := S.Sub_008967B4('HeightFieldReplaceForWater', False);
    FHeightFieldUseRndScale := S.Sub_008967B4('HeightFieldUseRndScale', False);
    FHeightFieldMinScale := S.Sub_00896B1C('HeightFieldMinScale', 1.0);
    FHeightFieldMaxScale := S.Sub_00896B1C('HeightFieldMaxScale', 1.0);
    FHeightFieldScale := S.Sub_00896B1C('HeightFieldScale', 1.0);
    FTerrainScale := S.Sub_00896B1C('TerrainScale', 1.0);
    FObjectsScale := S.Sub_00896B1C('ObjectsScale', 1.0);
    FRotationAngle := S.Sub_00896B1C('RotationAngle', 1.0);
    FHeightFieldSmooth := S.Sub_008967B4('HeightFieldSmooth', False);
    FHeightFieldSmoothRadius := S.Sub_00896A8C('HeightFieldSmoothRadius', 0);
    FHeightFieldSmoothFactor := S.Sub_00896A8C('HeightFieldSmoothFactor', 0);
    FHeightFieldSmoothOffset := S.Sub_00896A8C('HeightFieldSmoothOffset', 2);
    FPatternMaskStand := S.Sub_008967B4('PatternMaskStand', False);
    FPatternMaskReverceStand := S.Sub_008967B4('PatternMaskReverceStand', False);
    FCollisionStand := S.Sub_008967B4('CollisionStand', True);
    FOffsetX := S.Sub_00896B1C('OffsetX', 0.0);
    FOffsetZ := S.Sub_00896B1C('OffsetZ', 0.0);
    FObjectsOffset := S.Sub_008967B4('ObjectsOffset', False);
    FObjectsHeightOffset := S.Sub_008967B4('ObjectsHeightOffset', False);
    FIgnoreMatrix := S.Sub_008967B4('IgnoreMatrix', False);
    FObjAutoOffset := S.Sub_008967B4('ObjAutoOffset', False);
    FHeightFieldMin := S.Sub_00896B1C('HeightFieldMin', 1.0);
    FHeightFieldMax := S.Sub_00896B1C('HeightFieldMax', 1.0);
    FHeightFieldOffset := S.Sub_00896B1C('HeightFieldOffset', 0.0);
    FNativeSeason := GameUnit158.Sub_00576914(S.Sub_00896BAC('NativeSeason', 'Summer'));
    FSummer := S.Sub_008967B4('Summer', True);
    FAutumn := S.Sub_008967B4('Autumn', True);
    FWinter := S.Sub_008967B4('Winter', True);
    FSpring := S.Sub_008967B4('Spring', True);
    Result := True;
  end
  else
    Result := False;
end;

procedure TXPattern.Sub_0075CA34;
var
  St: TStream;
  S: AnsiString;
  I, J, Sz: Integer;
  R: TXPatternTileCellOld;
  B: Boolean;
  { PORT: the original reads the file in pieces of 1 to 24 bytes, one call of the system each: 5 seconds of the start of
    a game. Here the file comes into Data in one piece and the pieces are taken from there, in the same order; at the
    end of a cut file a piece gets the bytes that are left, as from the file. When the one read does not bring all of
    the file (a damaged archive), the pieces are read as before. }
  Data: array of Byte;
  Pos, Size: Int64;
  Whole: Boolean;

  procedure ReadWhole;
  begin
    Pos := St.Position;
    Size := St.Size;
    Whole := (Pos = 0) and (Size > 0) and (Size <= cPatternInMemory);
    if not Whole then
      Exit;
    SetLength(Data, Size);
    if St.Read(Data[0], Size) <> Size then
    begin
      Whole := False;
      St.Position := 0;
    end;
  end;

  procedure Get(var Buffer; Count: Integer);
  begin
    if not Whole then
    begin
      St.Read(Buffer, Count);
      Exit;
    end;
    if Count > Size - Pos then
      Count := Size - Pos;
    if Count > 0 then
    begin
      Move(Data[Pos], Buffer, Count);
      Inc(Pos, Count);
    end;
  end;

  function Place: Int64;
  begin
    if Whole then
      Result := Pos
    else
      Result := St.Position;
  end;

begin
  if not FLoaded then
  begin
    S := Sub_0075C340 + FName + Sub_0075C358;
    if Sub_004C3618(S) then
    begin
      St := Sub_004C32FC(S, $20, False);
      { PORT: the original leaves R as it lies on the stack: tiles of a file cut before the first of them would differ
        from one player to the next }
      FillChar(R, SizeOf(R), 0);
      ReadWhole;
      Get(FWidth, 4);
      Get(FHeight, 4);
      Dec(FWidth);
      Dec(FHeight);
      FMask := nil;
      FHeights := nil;
      FTiles := nil;
      FCellHeights := nil;
      FCliffs := nil;
      SetLength(FMask, FHeight, FWidth);
      SetLength(FHeights, FHeight + 1, FWidth + 1);
      SetLength(FTiles, FHeight, FWidth);
      SetLength(FCellHeights, FHeight, FWidth);
      SetLength(FCliffs, FHeight, FWidth);
      for I := 0 to FHeight - 1 do
        for J := 0 to FWidth - 1 do
          Get(FMask[I][J], 1);
      for I := 0 to FHeight do
        for J := 0 to FWidth do
          Get(FHeights[I][J], 4);
      Sz := St.Size;
      B := Place + FWidth * 24 * FHeight + FWidth * 16 * FHeight + FWidth * 13 * FHeight > St.Size;
      if B then
      begin
        for I := 0 to FHeight - 1 do
          for J := 0 to FWidth - 1 do
          begin
            Get(R, 5);
            Move(R, FTiles[I][J], 4);
            FTiles[I][J].Variant := R.Variant;
            FTiles[I][J].Color := DefaultTileColor;
          end;
      end
      else
        for I := 0 to FHeight - 1 do
          for J := 0 to FWidth - 1 do
            Get(FTiles[I][J], 24);
      for I := 0 to FHeight - 1 do
        for J := 0 to FWidth - 1 do
          Get(FCellHeights[I][J], 16);
      if Sz > Place then
      begin
        for I := 0 to FHeight - 1 do
          for J := 0 to FWidth - 1 do
            Get(FCliffs[I][J], 13);
        FHasCliffs := True;
      end;
      Inc(FWidth);
      Inc(FHeight);
      St.Free;
    end;
    FLoaded := True;
  end;
end;

procedure TXPattern.Sub_0075CF18;
begin
  FMask := nil;
  FHeights := nil;
  FTiles := nil;
  FCellHeights := nil;
  FCliffs := nil;
  FLoaded := False;
end;

procedure TXPattern.Sub_0075CF6C;
begin
  if FObjectsLoaded then
    Exit;
  TXPatternCollection(FOwner).Sub_0075D340(Self);
  FObjectsLoaded := True;
end;

procedure TXPattern.Sub_0075CF8C;
var
  I: Integer;
begin
  for I := FObjects.FCount - 1 downto 0 do
    Sub_00754EC4(I);
  FObjectsLoaded := False;
end;

procedure TXPattern.Sub_0075CFB8;
begin
  if FDecalsLoaded then
    Exit;
  TXPatternCollection(FOwner).Sub_0075D4C0(Self);
  FDecalsLoaded := True;
end;

procedure TXPattern.Sub_0075CFD8;
var
  I: Integer;
begin
  for I := FDecals.FCount - 1 downto 0 do
    Sub_00754EF4(I);
  FDecalsLoaded := False;
end;

procedure TXPattern.Sub_0075D004;
begin
  if FWatersLoaded then
    Exit;
  TXPatternCollection(FOwner).Sub_0075D640(Self);
  FWatersLoaded := True;
end;

procedure TXPattern.Sub_0075D024;
var
  I: Integer;
begin
  for I := FWaters.FCount - 1 downto 0 do
    Sub_00754F24(I);
  FWatersLoaded := False;
end;

{ TXPatternCollection }

constructor TXPatternCollection.Create;
begin
  inherited Create;
  FPatterns := TPersistentObjectList.Create;
  FRootDir := PatternDirectory;
  FRootExt := PatternFileExt;
end;

destructor TXPatternCollection.Destroy;
begin
  Sub_0075D1A0;
  FPatterns.Free;
  inherited Destroy;
end;

function TXPatternCollection.Sub_0075D0E4: TXPattern;
begin
  Result := TXPattern.Create;
  FPatterns.Sub_0089DD90(Result);
  Result.FOwner := Self;
end;

function TXPatternCollection.Sub_0075D108(Index: Integer): TXPattern;
begin
  Result := TXPattern(FPatterns.Sub_0089DF30(Index));
end;

function TXPatternCollection.Sub_0075D11C(const Name: AnsiString): TXPattern;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FPatterns.FCount - 1 do
    if D7SameText(Name, Sub_0075D108(I).FName) then
    begin
      Result := Sub_0075D108(I);
      Break;
    end;
end;

procedure TXPatternCollection.Sub_0075D16C(Index: Integer);
begin
  if (Index >= 0) and (Index < Sub_0075D1C8) then
  begin
    FPatterns.Sub_0089DF30(Index).Free;
    FPatterns.Sub_0089DE54(Index);
  end;
end;

procedure TXPatternCollection.Sub_0075D1A0;
var
  N, I: Integer;
begin
  N := Sub_0075D1C8;
  for I := N - 1 downto 0 do
    Sub_0075D16C(I);
end;

function TXPatternCollection.Sub_0075D1C8: Integer;
begin
  Result := FPatterns.FCount;
end;

procedure TXPatternCollection.Sub_0075D1D0(const Value: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(Value) then
  begin
    Stream := Sub_004C32FC(Value, $20, False);
    try
      Sub_0075D23C(Stream);
      FFileName := Value;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPatternCollection.Sub_0075D23C(Stream: TStream);
var
  Parser: TOSWParserEx;
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
    Sub_0075D0E4.Sub_0075C388(Parser.Sub_008990A4(I));
  Parser.Free;
end;

function TXPatternCollection.Sub_0075D298(Parser: TOSWParserEx; const Name: AnsiString): TOSWParserStruct;
var
  N, I: Integer;
  S: TOSWParserStruct;
begin
  Result := nil;
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    S := Parser.Sub_008990A4(I);
    if D7SameText(Name, S.Sub_00896BAC('Name', '')) then
    begin
      Result := S;
      Break;
    end;
  end;
end;

function TXPatternCollection.Sub_0075D340(P: TXPattern): Boolean;
var
  I, J: Integer;
  Strm: TStream;
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  I := FPatterns.Sub_0089DF38(P);
  if (I >= 0) and (I < FPatterns.FCount) and Sub_004C3618(FFileName) then
  begin
    Strm := Sub_004C32FC(FFileName, 0, False);
    Doc := TOSWParserEx.Create;
    Doc.Sub_0089917C(Strm);
    if I < Doc.Sub_0089909C then
    begin
      Node := Doc.Sub_008990A4(I);
      if not D7SameText(Node.Sub_00896BAC('Name', ''), P.FName) then
        Node := Sub_0075D298(Doc, P.FName);
    end
    else
      Node := Sub_0075D298(Doc, P.FName);
    if Node <> nil then
    begin
      Node := Node.Sub_008959F8('Objects');
      if Node <> nil then
      begin
        for J := 0 to Node.Sub_008959B0 - 1 do
          P.Sub_00754E1C.Sub_0075463C(Node.Sub_00895D5C(J));
        Result := True;
      end;
    end;
    Doc.Free;
    Strm.Free;
  end;
end;

function TXPatternCollection.Sub_0075D4C0(P: TXPattern): Boolean;
var
  I, J: Integer;
  Strm: TStream;
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  I := FPatterns.Sub_0089DF38(P);
  if (I >= 0) and (I < FPatterns.FCount) and Sub_004C3618(FFileName) then
  begin
    Strm := Sub_004C32FC(FFileName, 0, False);
    Doc := TOSWParserEx.Create;
    Doc.Sub_0089917C(Strm);
    if I < Doc.Sub_0089909C then
    begin
      Node := Doc.Sub_008990A4(I);
      if not D7SameText(Node.Sub_00896BAC('Name', ''), P.FName) then
        Node := Sub_0075D298(Doc, P.FName);
    end
    else
      Node := Sub_0075D298(Doc, P.FName);
    if Node <> nil then
    begin
      Node := Node.Sub_008959F8('Decals');
      if Node <> nil then
      begin
        for J := 0 to Node.Sub_008959B0 - 1 do
          P.Sub_00754E40.Sub_007547CC(Node.Sub_00895D5C(J));
        Result := True;
      end;
    end;
    Doc.Free;
    Strm.Free;
  end;
end;

function TXPatternCollection.Sub_0075D640(P: TXPattern): Boolean;
var
  I, J: Integer;
  Strm: TStream;
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  I := FPatterns.Sub_0089DF38(P);
  if (I >= 0) and (I < FPatterns.FCount) and Sub_004C3618(FFileName) then
  begin
    Strm := Sub_004C32FC(FFileName, 0, False);
    Doc := TOSWParserEx.Create;
    Doc.Sub_0089917C(Strm);
    if I < Doc.Sub_0089909C then
    begin
      Node := Doc.Sub_008990A4(I);
      if not D7SameText(Node.Sub_00896BAC('Name', ''), P.FName) then
        Node := Sub_0075D298(Doc, P.FName);
    end
    else
      Node := Sub_0075D298(Doc, P.FName);
    if Node <> nil then
    begin
      Node := Node.Sub_008959F8('Waters');
      if Node <> nil then
      begin
        for J := 0 to Node.Sub_008959B0 - 1 do
          P.Sub_00754E64.Sub_00754BB0(Node.Sub_00895D5C(J));
        Result := True;
      end;
    end;
    Doc.Free;
    Strm.Free;
  end;
end;

procedure TXPatternCollection.Sub_0075D81C(LoadBin, LoadLists: Boolean);
var
  N: TStream;
  L: TOSWParserEx;
  X, Lst: TOSWParserStruct;
  I, J: Integer;
  E: TXPattern;

  { 0x75D7C0 (LoadPatterns.LoadStreamToParser) }
  procedure Sub_0075D7C0;
  begin
    if LoadLists then
      if Sub_004C3618(FFileName) then
      begin
        N := Sub_004C32FC(FFileName, 0, False);
        L := TOSWParserEx.Create;
        L.Sub_0089917C(N);
      end;
  end;

  function FindStruct: TOSWParserStruct;
  begin
    if I < L.Sub_0089909C then
    begin
      Result := L.Sub_008990A4(I);
      if not D7SameText(E.FName, Result.Sub_00896BAC('Name', '')) then
        Result := Sub_0075D298(L, E.FName);
    end
    else
      Result := Sub_0075D298(L, E.FName);
  end;

begin
  N := nil;
  L := nil;
  for I := 0 to FPatterns.FCount - 1 do
  begin
    E := TXPattern(FPatterns.FList^[I]);
    if LoadBin and not E.FLoaded then
      E.Sub_0075CA34;
    if LoadLists and not E.FObjectsLoaded then
    begin
      if L = nil then
        Sub_0075D7C0;
      if L <> nil then
      begin
        X := FindStruct;
        if X <> nil then
        begin
          Lst := X.Sub_008959F8('Objects');
          if Lst <> nil then
            for J := 0 to Lst.Sub_008959B0 - 1 do
              E.Sub_00754E1C.Sub_0075463C(Lst.Sub_00895D5C(J));
        end;
      end;
      E.FObjectsLoaded := True;
    end;
    if LoadLists and not E.FDecalsLoaded then
    begin
      if L = nil then
        Sub_0075D7C0;
      if L <> nil then
      begin
        X := FindStruct;
        if X <> nil then
        begin
          Lst := X.Sub_008959F8('Decals');
          if Lst <> nil then
            for J := 0 to Lst.Sub_008959B0 - 1 do
              E.Sub_00754E40.Sub_007547CC(Lst.Sub_00895D5C(J));
        end;
      end;
      E.FDecalsLoaded := True;
    end;
    if LoadLists and not E.FWatersLoaded then
    begin
      if L = nil then
        Sub_0075D7C0;
      if L <> nil then
      begin
        X := FindStruct;
        if X <> nil then
        begin
          Lst := X.Sub_008959F8('Waters');
          if Lst <> nil then
            for J := 0 to Lst.Sub_008959B0 - 1 do
              E.Sub_00754E64.Sub_00754BB0(Lst.Sub_00895D5C(J));
        end;
      end;
      E.FWatersLoaded := True;
    end;
  end;
  L.Free;
  N.Free;
end;

procedure TXPatternCollection.Sub_0075DBC4(UnloadBin, UnloadLists: Boolean);
var
  I: Integer;
  O: TXPattern;
begin
  for I := 0 to FPatterns.FCount - 1 do
  begin
    O := TXPattern(FPatterns.FList^[I]);
    if UnloadBin and O.FLoaded then
      O.Sub_0075CF18;
    if UnloadLists and O.FObjectsLoaded then
      O.Sub_0075CF8C;
    if UnloadLists and O.FDecalsLoaded then
      O.Sub_0075CFD8;
    if UnloadLists and O.FWatersLoaded then
      O.Sub_0075D024;
  end;
end;

end.
