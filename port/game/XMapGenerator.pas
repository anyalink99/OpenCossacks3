unit XMapGenerator;
{$I oc3.inc}

{ The random map generator of the game (native unit XMapGenerator, 0x71CD00..0x7282A4): the global parameters
  (TXGlobalParams, VMT 0x71C130, size $64) and the generator (TXMapGenerator, VMT 0x71C78C, size $C4). The generator
  builds the height map (diamond-square plus hill points, local parameter mixing, offset noise, erosion), the tile
  map (height, angle and smoothing passes), the climatic zone patterns, the light pattern and, if enabled, the
  castle (towers, walls, roads and terrain smoothing). All random choices go through the generator's own LCG
  (Sub_007281BC on FSeed) except the seed itself (System.Random -> OC3Random): map generation must stay bit-exact.
  Translated from this repository's decomp/ recovery and checked against the disassembly of the game binary. }

interface

uses
  Classes, SysUtils, Graphics, OC3Random, OSWVectorTypes, OSWVectorLists, OSWPersistentClasses, XTileSmooth,
  XMapCover, XPattern, XPlayer, XPatternFreqs, XCastleGenerator;

type
  TXHeightMap = array of array of Single;                   { TypeInfo 0x71C0B4 }
  TXBoolMap = array of array of Boolean;
  TXLocalParamsMap = array of array of TXTerrainLocalParamsItem;

  TXMapGenerator = class;

  { ------------------------------------------------------------------ TXGlobalParams (VMT 0x71C130) }
  TXGlobalParams = class(TObject)
  public
    FParent: TObject;                          { 04 the generator }
    FSize: Integer;                            { 08 }
    FStartRange: Single;                       { 0C }
    FSharpness: Single;                        { 10 }
    FTileChangeFactor: Single;                 { 14 }
    FFrequencyFactor: Single;                  { 18 }
    FCellsResolution: Integer;                 { 1C }
    FFailStandCount: Integer;                  { 20 }
    FDefaultMapSize: Integer;                  { 24 }
    FTileSmoothPasses: Integer;                { 28 }
    FTileSmoothListFileName: AnsiString;       { 2C }
    FCastlesFileName: AnsiString;              { 30 }
    FPatternPlayerName: AnsiString;            { 34 }
    FPatternPlayerRace: AnsiString;            { 38 }
    FCastlePlayerName: AnsiString;             { 3C }
    FCastlePlayerRace: AnsiString;             { 40 }
    FCastlePatternsPlayerName: AnsiString;     { 44 }
    FCastlePatternsPlayerRace: AnsiString;     { 48 }
    FIsAddCastles: Boolean;                    { 4C }
    FCastlePlateauFactor: Single;              { 50 }
    FCastleTypeName: AnsiString;               { 54 }
    FAllCellsResolution: Integer;              { 58 }
    FMinCellIndex: Integer;                    { 5C }
    FMaxCellIndex: Integer;                    { 60 }
    constructor Create;                                                  { 0x71CD00 }
    destructor Destroy; override;                                        { 0x71CDD4 }
    procedure Sub_0071CDFC(const FileName: AnsiString);                  { load from file }
    procedure Sub_0071CE94(Stream: TStream);                             { load from stream }
    { names used by other ported units (offsets) }
    property FField1C: Integer read FCellsResolution write FCellsResolution;
    property FField34: AnsiString read FPatternPlayerName write FPatternPlayerName;
    property FField38: AnsiString read FPatternPlayerRace write FPatternPlayerRace;
    property FField4C: Boolean read FIsAddCastles write FIsAddCastles;
  end;

  { ------------------------------------------------------------------ TXMapGenerator (VMT 0x71C78C) }
  TXMapGenerator = class(TObject)
  public
    FGlobalParams: TXGlobalParams;             { 04 }
    FLocalParams: TXTerrainLocalParamsCollection; { 08 }
    FVectors: TAffineVectorList;               { 0C hill points }
    FProject: TComponent;                      { 10 TXProject }
    FSeed: Int64;                              { 18 }
    FWidth: Integer;                           { 20 }
    FHeight: Integer;                          { 24 }
    FBorder: Integer;                          { 28 }
    FHasBorders: Boolean;                      { 2C }
    FMinHeight: Single;                        { 30 }
    FMapCount: Integer;                        { 34 patterns placed on the map }
    FBorderCount: Integer;                     { 38 patterns placed on the border }
    FTotalCount: Integer;                      { 3C }
    FMapFactor: Single;                        { 40 }
    FBorderFactor: Single;                     { 44 }
    FMapCoverCollection: TXClimaticZonesCollection; { 48 }
    FClimaticZoneParams: TXClimaticZoneParamsList;  { 4C }
    FTileSmooth: TXTileSmoothList;             { 50 }
    FPatternCover: TXPatternCoverList;         { 54 }
    FPoints: TAffineVectorList;                { 58 castle centre }
    FCastleGenerator: TXCastleGenerator;       { 5C }
    FProgress: Integer;                        { 60 }
    FOnProgress: TNotifyEvent;                 { 68 }
    FPatternPlayer: TXPlayer;                  { 70 }
    FCastlePlayer: TXPlayer;                   { 74 }
    FCastlePatternsPlayer: TXPlayer;           { 78 }
    FHeight1: TXHeightMap;                     { 7C }
    FHeight2: TXHeightMap;                     { 80 }
    FHeight3: TXHeightMap;                     { 84 }
    FHeight4: TXHeightMap;                     { 88 }
    FLocalMap: TXLocalParamsMap;               { 8C }
    FField0090: array of Single;               { 90 per local item minimum (XMapCover resizes it) }
    FField0094: array of Single;               { 94 per local item maximum }
    FMap1: TXHeightMap;                        { 98 the height map }
    FMap2: TXHeightMap;                        { 9C x offsets / castle distances }
    FMap3: TXHeightMap;                        { A0 y offsets }
    FTiles1: TXTileMap;                        { A4 }
    FTiles2: TXTileMap;                        { A8 }
    FMap4: TXHeightMap;                        { AC slope angles }
    FMask1: TXBoolMap;                         { B0 }
    FMask2: TXBoolMap;                         { B4 }
    FMask3: TXBoolMap;                         { B8 }
    FList1: TIntegerList;                      { BC }
    FList2: TIntegerList;                      { C0 }
    constructor Create;                                                  { 0x71D2FC }
    destructor Destroy; override;                                        { 0x71D67C }
    function GetTerrain: TObject;                                        { 0x71D89C TXTerrain }
    procedure SetProject(Value: TComponent);                             { 0x71D8B0 }
    function GetDecalSetManager: TObject;                                { 0x71D8C0 TXDecalSetManager }
    procedure Sub_0071D8D4(const A: TXHeightMap);                        { clear a height map }
    procedure Sub_0071D910(const A: TXTileMap);                          { clear a tile map }
    procedure Sub_0071D94C;                                              { reset the masks }
    procedure Sub_0071DA24;                                              { resize the maps }
    procedure Sub_0071DCC4;                                              { reset the local map }
    procedure Sub_0071DD24;                                              { read the terrain size }
    procedure Sub_0071DE84;                                              { init from the project }
    procedure Sub_0071DEC0;                                              { prepare players and castle }
    procedure Sub_0071E06C;                                              { release the maps }
    procedure Sub_0071E200(X, Y: Integer; var OX, OY: Integer);          { map point -> local cell }
    procedure Sub_0071E438(W, H: Integer);                               { hill points }
    procedure Sub_0071E930(W, H: Integer);                               { hill height map }
    procedure Sub_0071EA5C;                                              { diamond-square }
    procedure Sub_0071EE14(W, H: Integer);                               { mix the two height maps }
    procedure Sub_0071EF40(const Map: TXHeightMap; W, H: Integer);       { local height ranges }
    procedure Sub_0071F420(W, H: Integer);                               { normalise the hill map }
    procedure Sub_0071F968(const Map: TXHeightMap; W, H: Integer);       { erosion }
    procedure Sub_0071FCE0(W, H: Integer);                               { offset noise }
    procedure Sub_0071FDC4(const Map: TXHeightMap; W, H: Integer);       { apply the offsets }
    procedure Sub_00720010;                                              { copy the height map }
    procedure Sub_00720054;                                              { write the heights to the terrain }
    procedure Sub_007203E4;                                              { write the tiles to the terrain }
    procedure Sub_00720DA0;                                              { read the tiles from the terrain }
    procedure Sub_007211D8(W, H: Integer);                               { minimum height }
    procedure Sub_00721230(W, H: Integer);                               { empty }
    procedure Sub_00721234;                                              { slope angles }
    procedure Sub_007215EC;                                              { fill the local map from the preset }
    procedure Sub_00721800(W, H: Integer);                               { height generation }
    procedure Sub_00721850(const LightName: AnsiString; UpdateHorizon: Boolean); { generate }
    procedure Sub_00721BD8(const Map: TXTileMap; BS: Integer);           { height tile zones }
    procedure Sub_00721FE8(const Dst, Src: TXTileMap; N, Limit: Integer; Factor: Single); { tile refinement }
    procedure Sub_007224BC;                                              { angle tile zones }
    procedure Sub_00722610;                                              { tile smoothing }
    procedure Sub_00722670;                                              { snapshot the tiles }
    function Sub_007226C8(X1, X2, Y1, Y2: Integer; A, B: Single): Boolean; { slope range test }
    function Sub_007227EC(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean; { free }
    procedure Sub_007229AC(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single); { occupy }
    function Sub_00722B48(X, Y: Integer): Boolean;                       { point on the map }
    function Sub_00722C5C(A, B: Integer): Boolean;                       { cell on the map }
    function Sub_00722D04(Cover: TXPatternCover; X, Y: Integer): Boolean; { cover fits the cell }
    function Sub_007231B8(Row, Col: Integer; Cover: TXPatternCover): Boolean; { slope rejected }
    function Sub_007233B8(MinRow, MaxRow, MinCol, MaxCol: Integer): Single; { minimum height }
    procedure Sub_00723748(List: TXPatternCoverList);                    { place patterns }
    procedure Sub_00723E48;                                              { add patterns }
    procedure Sub_0072479C;                                              { random light pattern }
    procedure Sub_0072489C(A, B: Single);                                { occupy a point }
    procedure Sub_007249AC(R: Integer; X0, Z0, X1, Z1: Single);          { occupy a road }
    function Sub_00724E48(B: TBitmap; X, Y: Integer): Integer;           { scheme pixel }
    function Sub_00724F30(L: TXPatternFreqs): TXPattern;                 { random pattern }
    procedure Sub_00724FEC;                                              { castle patterns }
    procedure Sub_007254AC;                                              { castle roads }
    procedure Sub_00725A68;                                              { occupy the towers }
    procedure Sub_00725C60;                                              { castle plateau heights }
    procedure Sub_00725F28;                                              { tower heights }
    procedure Sub_00726108;                                              { tower heights from the terrain }
    procedure Sub_007261B0;                                              { flatten the gates }
    procedure Sub_00726218;                                              { wall roads }
    procedure Sub_00726310;                                              { occupy the gates }
    procedure Sub_00726488;                                              { castle }
    procedure Sub_00726AE8(PX, PY, N: Integer; R: Single);               { smooth a disc }
    procedure Sub_00726D2C(X, Z, R, V: Single);                          { set a disc height }
    procedure Sub_00726F04(A, B, C: Single);                             { set a 2x2 height }
    procedure Sub_00726FF8(X, Y: Integer; R, V: Single);                 { nearest tower disc }
    procedure Sub_007272C4(V: Boolean; X, Z, R: Single);                 { mark a disc }
    procedure Sub_00727504;                                              { smooth the castle terrain }
    procedure Sub_007281AC;                                              { load the castles }
    function Sub_007281BC: Single;                                       { random [0, 1) }
    function Sub_00728200(N: Integer): Integer;                          { random [0, N) }
    function Sub_00728228(A: Single): Single;                            { random [-A, A] }
    { names used by other ported units (offsets) }
    property FField04: TXGlobalParams read FGlobalParams write FGlobalParams;
    property FField0008: TXTerrainLocalParamsCollection read FLocalParams write FLocalParams;
    property FField18: Int64 read FSeed write FSeed;
    property Field18: Int64 read FSeed write FSeed;
    property FField48: TXClimaticZonesCollection read FMapCoverCollection write FMapCoverCollection;
    property FField0048: TXClimaticZonesCollection read FMapCoverCollection write FMapCoverCollection;
    property Field4C: TXClimaticZoneParamsList read FClimaticZoneParams write FClimaticZoneParams;
    property FField5C: TXCastleGenerator read FCastleGenerator write FCastleGenerator;
  end;

function Sub_0072497C(X: Single): Single;                               { sign }

implementation

uses
  D7Compare, Math, D7Math, OSWGeometry, OSWSerializer, OSWApplicationFileIO, OSWMisc, XMath, XProject, XTerrain, XTerrainData,
  XTerrainDataLite, XTerrainBorders, XRace, XResource, XLightPatterns, XWallConstructor, XCastleCollection,
  XCastleScheme, XSchemeObject, XDecal, XDecalSet, XTrackNode, XGameObject, XRenderer, XHorizonRender,
  XPatternMask, XWorld, XMap, XSeason, debug;

const
  { the default cell of XTerrainData (0x8FAB6C, implementation-only there): levels 0, flags 0, material 0,
    thresholds -1 / 0 }
  MapGenDefaultCell: TCell = (A: 0; B: 0; C: $00FF0000; Dirty: False);

type
  TCornerTypes = array[0..1, 0..1] of Byte;
  PCornerTypes = ^TCornerTypes;

{ PORT: the castle routines (0x72489C, 0x7249AC, 0x725A68) mark cells of the masks FMask2 / FMask3 around a castle
  point without testing the index: a point near the edge of the map, or a radius past it, reaches cells before the
  first or behind the last row or column. The original writes there past its arrays (unnoticed in its heap, in the
  port it overwrites other memory); the port writes only cells that exist. }
function PortInMask(const M: TXBoolMap; I, J: Integer): Boolean;
begin
  Result := (I >= 0) and (I < Length(M)) and (J >= 0) and (J < Length(M[I]));
end;

procedure PortMarkMask(const M: TXBoolMap; I, J: Integer);
begin
  if PortInMask(M, I, J) then
    M[I][J] := True;
end;

function Proj(G: TXMapGenerator): TXProject; inline;
begin
  Result := TXProject(G.FProject);
end;

function Terr(G: TXMapGenerator): TXTerrain; inline;
begin
  Result := TXTerrain(G.GetTerrain);
end;

{ the season index of the project's map (Project.Map.SeasonSet +18) }
function SeasonOf(G: TXMapGenerator): Byte;
begin
  Result := Proj(G).FMap.FSeasonSet.FSeasonIndex;
end;

{ PORT: TXPatternCover +54 is a Single in the game (XMapCover declares it Integer, see needs.json) }
function CoverF54(C: TXPatternCover): PSingle; inline;
begin
  Result := PSingle(@C.FField54);
end;

{ ============================================================ TXGlobalParams }

{ 0x71CD00 }
constructor TXGlobalParams.Create;
begin
  inherited Create;
  FSize := 128;
  FStartRange := 5;
  FSharpness := 0.7;                         { $3F333333 }
  FTileChangeFactor := 0.3;                  { $3E99999A }
  FFrequencyFactor := 1;
  FCellsResolution := 5;
  FFailStandCount := 20;
  FDefaultMapSize := 256;
  FTileSmoothPasses := 0;
  FTileSmoothListFileName := '';
  FCastlesFileName := '';
  FPatternPlayerName := '';
  FPatternPlayerRace := '';
  FCastlePlayerName := '';
  FCastlePlayerRace := '';
  FCastlePatternsPlayerName := '';
  FCastlePatternsPlayerRace := '';
  FIsAddCastles := False;
  FCastlePlateauFactor := 1;
  FCastleTypeName := '';
  FAllCellsResolution := 0;
  FMinCellIndex := 0;
  FMaxCellIndex := 0;
end;

{ 0x71CDD4 }
destructor TXGlobalParams.Destroy;
begin
  inherited Destroy;
end;

{ 0x71CDFC }
procedure TXGlobalParams.Sub_0071CDFC(const FileName: AnsiString);
var
  S: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    S := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_0071CE94(S);
    finally
      S.Free;
    end;
  end;
end;

{ 0x71CE94 }
procedure TXGlobalParams.Sub_0071CE94(Stream: TStream);
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
  I: Integer;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  for I := 0 to Doc.Sub_0089909C - 1 do
  begin
    N := Doc.Sub_008990A4(I);
    if N <> nil then
    begin
      FSize := N.Sub_00896A8C('Size', 0);
      FSharpness := N.Sub_00896B1C('Sharpness', 0);
      FTileChangeFactor := N.Sub_00896B1C('TileChangeFactor', 0);
      FFrequencyFactor := N.Sub_00896B1C('FrequencyFactor', 0);
      FCellsResolution := N.Sub_00896A8C('CellsResolution', 0);
      FFailStandCount := N.Sub_00896A8C('FailStandCount', 0);
      FDefaultMapSize := N.Sub_00896A8C('DefaultMapSize', 0);
      FTileSmoothPasses := N.Sub_00896A8C('TileSmoothPasses', 0);
      FTileSmoothListFileName := N.Sub_00896BAC('TileSmoothListFileName', '');
      FCastlesFileName := N.Sub_00896BAC('CastlesFileName', '');
      FPatternPlayerName := N.Sub_00896BAC('PatternPlayerName', '');
      FPatternPlayerRace := N.Sub_00896BAC('PatternPlayerRace', '');
      FCastlePlayerName := N.Sub_00896BAC('CastlePlayerName', '');
      FCastlePlayerRace := N.Sub_00896BAC('CastlePlayerRace', '');
      FCastlePatternsPlayerName := N.Sub_00896BAC('CastlePatternsPlayerName', '');
      FCastlePatternsPlayerRace := N.Sub_00896BAC('CastlePatternsPlayerRace', '');
      FIsAddCastles := N.Sub_008967B4('AddCastles', False);
      FCastlePlateauFactor := N.Sub_00896B1C('CastlePlateauFactor', 0);
      FCastleTypeName := N.Sub_00896BAC('CastleType', '');
      TXMapGenerator(FParent).FTileSmooth.Sub_0072D9C8(FTileSmoothListFileName);
      TXMapGenerator(FParent).FCastleGenerator.Sub_0072B0B0(FCastlesFileName);
    end;
  end;
  Doc.Free;
end;

{ ============================================================ TXMapGenerator }

{ 0x71D2FC }
constructor TXMapGenerator.Create;
var
  N: Integer;
begin
  inherited Create;
  FGlobalParams := TXGlobalParams.Create;
  FGlobalParams.FParent := Self;
  FLocalParams := TXTerrainLocalParamsCollection.Create;
  FLocalParams.FOwnerObject := Self;
  FSeed := Random($7FFFFFFF);
  N := FGlobalParams.FCellsResolution * 3;
  SetLength(FLocalMap, N, N);
  N := FGlobalParams.FSize + 1;
  SetLength(FHeight1, N, N);
  SetLength(FHeight2, N, N);
  SetLength(FHeight3, N, N);
  SetLength(FHeight4, N, N);
  N := FGlobalParams.FSize * 3 + 3;
  SetLength(FMap1, N, N);
  SetLength(FMap2, N, N);
  SetLength(FMap3, N, N);
  SetLength(FTiles1, N, N);
  SetLength(FTiles2, N, N);
  SetLength(FMap4, N, N);
  SetLength(FMask1, N, N);
  SetLength(FMask2, N, N);
  SetLength(FMask3, N, N);
  FVectors := TAffineVectorList.Create;
  SetLength(FField0090, 0);
  SetLength(FField0094, 0);
  FHasBorders := True;
  FWidth := 0;
  FHeight := 0;
  FBorder := 0;
  FMinHeight := 0;                           { stored as the dword 0 }
  FMapCount := 0;
  FBorderCount := 0;
  FMapFactor := 1;
  FBorderFactor := 1;
  FMapCoverCollection := TXClimaticZonesCollection.Create;
  FClimaticZoneParams := TXClimaticZoneParamsList.Create;
  FTileSmooth := TXTileSmoothList.Create;
  FPatternCover := TXPatternCoverList.Create;
  FPoints := TAffineVectorList.Create;
  FPoints.Sub_004A9C10(Sub_004A2144(0, 0, 0));
  FCastleGenerator := TXCastleGenerator.Create;
  FList1 := TIntegerList.Create;
  FList2 := TIntegerList.Create;
  FProgress := 0;
  FOnProgress := nil;
  FPatternPlayer := nil;
  FCastlePlayer := nil;
  FCastlePatternsPlayer := nil;
end;

{ 0x71D67C: the native destructor does not call the inherited one }
destructor TXMapGenerator.Destroy;
begin
  SetLength(FLocalMap, 0, 0);
  SetLength(FHeight1, 0, 0);
  SetLength(FHeight2, 0, 0);
  SetLength(FHeight3, 0, 0);
  SetLength(FHeight4, 0, 0);
  SetLength(FMap1, 0, 0);
  SetLength(FMap2, 0, 0);
  SetLength(FMap3, 0, 0);
  SetLength(FTiles1, 0, 0);
  SetLength(FTiles2, 0, 0);
  SetLength(FMap4, 0, 0);
  SetLength(FMask1, 0, 0);
  SetLength(FMask2, 0, 0);
  SetLength(FMask3, 0, 0);
  FVectors.Destroy;
  FLocalParams.Destroy;
  FGlobalParams.Destroy;
  FMapCoverCollection.Destroy;
  FClimaticZoneParams.Destroy;
  FTileSmooth.Destroy;
  FPatternCover.Destroy;
  FPoints.Destroy;
  FCastleGenerator.Destroy;
  FList1.Destroy;
  FList2.Destroy;
end;

{ 0x71D89C }
function TXMapGenerator.GetTerrain: TObject;
begin
  if FProject <> nil then
    Result := TXProject(FProject).GetTerrain
  else
    Result := nil;
end;

{ 0x71D8B0 }
procedure TXMapGenerator.SetProject(Value: TComponent);
begin
  FProject := Value;
  FTileSmooth.Project := Value;
  FCastleGenerator.FField04 := Value;
end;

{ 0x71D8C0 }
function TXMapGenerator.GetDecalSetManager: TObject;
begin
  if FProject <> nil then
    Result := TXProject(FProject).FDecalSetManager
  else
    Result := nil;
end;

{ 0x71D8D4 }
procedure TXMapGenerator.Sub_0071D8D4(const A: TXHeightMap);
var
  I, J: Integer;
begin
  for I := High(A) - 1 downto 0 do
    for J := High(A[0]) - 1 downto 0 do
      A[I][J] := 0;
end;

{ 0x71D910 }
procedure TXMapGenerator.Sub_0071D910(const A: TXTileMap);
var
  I, J: Integer;
begin
  for I := High(A) - 1 downto 0 do
    for J := High(A[0]) - 1 downto 0 do
      A[I][J] := 0;
end;

{ 0x71D94C }
procedure TXMapGenerator.Sub_0071D94C;
var
  I, J: Integer;
begin
  SetLength(FMask2, FGlobalParams.FSize * 3 + 3, FGlobalParams.FSize * 3 + 3);
  for I := 0 to FGlobalParams.FSize * 3 + 2 do
    for J := 0 to FGlobalParams.FSize * 3 + 2 do
      FMask2[I][J] := False;
  SetLength(FMask3, FGlobalParams.FSize * 3 + 3, FGlobalParams.FSize * 3 + 3);
  for I := 0 to FGlobalParams.FSize * 3 + 2 do
    for J := 0 to FGlobalParams.FSize * 3 + 2 do
      FMask3[I][J] := False;
end;

{ 0x71DA24 }
procedure TXMapGenerator.Sub_0071DA24;
var
  P: TXGlobalParams;
  I, J: Integer;
begin
  P := FGlobalParams;
  SetLength(FHeight1, P.FSize + 1, P.FSize + 1);
  Sub_0071D8D4(FHeight1);
  SetLength(FHeight2, P.FSize + 1, P.FSize + 1);
  Sub_0071D8D4(FHeight2);
  SetLength(FHeight3, P.FSize + 1, P.FSize + 1);
  Sub_0071D8D4(FHeight3);
  SetLength(FHeight4, P.FSize + 1, P.FSize + 1);
  Sub_0071D8D4(FHeight4);
  SetLength(FMap1, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D8D4(FMap1);
  SetLength(FMap2, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D8D4(FMap2);
  SetLength(FMap3, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D8D4(FMap3);
  SetLength(FTiles1, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D910(FTiles1);
  SetLength(FTiles2, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D910(FTiles2);
  SetLength(FMap4, P.FSize * 3 + 3, P.FSize * 3 + 3);
  Sub_0071D8D4(FMap4);
  SetLength(FMask1, P.FSize * 3 + 3, P.FSize * 3 + 3);
  for I := 0 to High(FMask1) do
    for J := 0 to High(FMask1[0]) do
      FMask1[I][J] := True;
  Sub_0071D94C;
  SetLength(FLocalMap, P.FCellsResolution * 3, P.FCellsResolution * 3);
  for I := 0 to FLocalParams.Count - 1 do
  begin
    FField0090[I] := 3.4e38;                 { $7F7FC99E }
    FField0094[I] := -3.4e38;
  end;
end;

{ 0x71DCC4 }
procedure TXMapGenerator.Sub_0071DCC4;
var
  I, J: Integer;
begin
  if FLocalParams.Count > 0 then
    for I := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
      for J := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
        FLocalMap[I][J] := FLocalParams.Sub_0072F7F4(0);
end;

{ 0x71DD24 }
procedure TXMapGenerator.Sub_0071DD24;
var
  K: Integer;
begin
  if FProject <> nil then
  begin
    FHasBorders := Terr(Self).FE8.FEnabled;
    if FHasBorders then
    begin
      with FGlobalParams do
      begin
        FAllCellsResolution := FCellsResolution * 3;
        FMinCellIndex := 0;
        FMaxCellIndex := FCellsResolution * 3 - 1;
      end;
      K := Floor(Terr(Self).FE8.FBorderSize);
      FWidth := Terr(Self).FD4 + K * 2;
      FHeight := Terr(Self).FD8 + K * 2;
      FBorder := 3;
    end
    else
    begin
      with FGlobalParams do
      begin
        FAllCellsResolution := FCellsResolution;
        FMinCellIndex := FCellsResolution;
        FMaxCellIndex := FCellsResolution * 2 - 1;
      end;
      K := 0;
      FWidth := Terr(Self).FD4;
      FHeight := Terr(Self).FD8;
      FBorder := 1;
    end;
    with TXProject(FProject).GetTerrain do
      K := Sub_004A6D18(K * 2 + FD4, K * 2 + FD8);
    K := Ceil(Log2(K));
    FGlobalParams.FSize := Sub_004A6A5C(D7Power(2, K));
    Sub_0071DA24;
  end;
end;

{ 0x71DE84 }
procedure TXMapGenerator.Sub_0071DE84;
begin
  FMapCoverCollection.FProject := FProject;
  FClimaticZoneParams.FProject := FProject;
  Sub_0071DD24;
  FMapCoverCollection.Sub_00731818;
  FClimaticZoneParams.Sub_00731C30;
  Sub_0071DA24;
  Sub_0071DCC4;
end;

{ 0x71DEC0 }
procedure TXMapGenerator.Sub_0071DEC0;
var
  D: TXGlobalParams;
  G: TXPlayers;
  P: TXPlayer;
  CG: TXCastleGenerator;
  S: TXCastleScheme;
begin
  D := FGlobalParams;
  FPatternPlayer := Proj(Self).FPlayers.Sub_0078F90C(D.FPatternPlayerName);
  if FPatternPlayer = nil then
  begin
    G := Proj(Self).FPlayers;
    P := G.Sub_0078FE38;
    FPatternPlayer := P;
    { the game reaches the races through Players.Project.Players here }
    P.Sub_0078E320(TXRaces(TXProject(G.FProject).FPlayers.Sub_0078F8BC).Sub_00572DF0(D.FPatternPlayerRace));
    FPatternPlayer.FName := D.FPatternPlayerName;
    FPatternPlayer.Sub_0078E444(0);
  end
  else
    FPatternPlayer.Sub_0078EDBC;
  if D.FIsAddCastles then
  begin
    FCastlePlayer := Proj(Self).FPlayers.Sub_0078F90C(D.FCastlePlayerName);
    if FCastlePlayer = nil then
    begin
      FCastlePlayer := Proj(Self).FPlayers.Sub_0078FE38;
      FCastlePlayer.FName := D.FCastlePlayerName;
      FCastlePlayer.Sub_0078E320(TXRaces(Proj(Self).FPlayers.Sub_0078F8BC).Sub_00572DF0(D.FCastlePlayerRace));
      FCastlePlayer.Sub_0078E444(0);
    end
    else
      FCastlePlayer.Sub_0078EDBC;
    FCastlePatternsPlayer := Proj(Self).FPlayers.Sub_0078F90C(D.FCastlePatternsPlayerName);
    if FCastlePatternsPlayer = nil then
    begin
      FCastlePatternsPlayer := Proj(Self).FPlayers.Sub_0078FE38;
      FCastlePatternsPlayer.FName := D.FCastlePatternsPlayerName;
      FCastlePatternsPlayer.Sub_0078E320(TXRaces(Proj(Self).FPlayers.Sub_0078F8BC).Sub_00572DF0(
        D.FCastlePatternsPlayerRace));
      FCastlePatternsPlayer.Sub_0078E444(0);
    end
    else
      FCastlePatternsPlayer.Sub_0078EDBC;
  end;
  CG := FCastleGenerator;
  if CG.FFieldB0 = '' then
    CG.FFieldB0 := FGlobalParams.FCastleTypeName;
  FCastleGenerator.Sub_0072B70C;
  Proj(Self).FWallConstructor.Sub_0074753C;
  Proj(Self).FWallConstructor.Member0006 := False;
  CG := FCastleGenerator;
  CG.FField60 := TBitmap.Create;
  S := CG.FFieldB8;
  if S <> nil then
    CG.FField60.LoadFromFile(S.FFileName);   { TBitmap VMT +4C }
end;

{ 0x71E06C }
procedure TXMapGenerator.Sub_0071E06C;
begin
  FCastleGenerator.Sub_0072B780;
  SetLength(FHeight1, 0, 0);
  SetLength(FHeight2, 0, 0);
  SetLength(FHeight3, 0, 0);
  SetLength(FHeight4, 0, 0);
  SetLength(FMap1, 0, 0);
  SetLength(FMap2, 0, 0);
  SetLength(FMap3, 0, 0);
  SetLength(FTiles1, 0, 0);
  SetLength(FTiles2, 0, 0);
  SetLength(FMap4, 0, 0);
  SetLength(FMask1, 0, 0);
  SetLength(FMask2, 0, 0);
  SetLength(FMask3, 0, 0);
  with FCastleGenerator do
  begin
    FField60.Free;
    FField60 := nil;
  end;
end;

{ 0x71E200 }
procedure TXMapGenerator.Sub_0071E200(X, Y: Integer; var OX, OY: Integer);
var
  W, H, B: Integer;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  B := Floor(Terr(Self).FE8.FBorderSize);
  if not FHasBorders then
  begin
    OX := FGlobalParams.FMinCellIndex + Floor(X / (W / FGlobalParams.FCellsResolution));
    OY := FGlobalParams.FMinCellIndex + Floor(Y / (H / FGlobalParams.FCellsResolution));
    OX := Sub_004A6E54(OX, FGlobalParams.FMinCellIndex, FGlobalParams.FMaxCellIndex);
    OY := Sub_004A6E54(OY, FGlobalParams.FMinCellIndex, FGlobalParams.FMaxCellIndex);
  end
  else
  begin
    if X <= B then
      OX := Floor(X / (B / FGlobalParams.FCellsResolution))
    else if W + B < X then
      OX := Floor((X - B - W) / (B / FGlobalParams.FCellsResolution)) + FGlobalParams.FCellsResolution * 2
    else
      OX := Floor((X - B) / (W / FGlobalParams.FCellsResolution)) + FGlobalParams.FCellsResolution;
    if Y <= B then
      OY := Floor(Y / (B / FGlobalParams.FCellsResolution))
    else if H + B < Y then
      OY := Floor((Y - B - H) / (B / FGlobalParams.FCellsResolution)) + FGlobalParams.FCellsResolution * 2
    else
      OY := Floor((Y - B) / (H / FGlobalParams.FCellsResolution)) + FGlobalParams.FCellsResolution;
    OX := Sub_004A6E54(OX, FGlobalParams.FMinCellIndex, FGlobalParams.FMaxCellIndex);
    OY := Sub_004A6E54(OY, FGlobalParams.FMinCellIndex, FGlobalParams.FMaxCellIndex);
  end;
end;

{ 0x71E438 }
procedure TXMapGenerator.Sub_0071E438(W, H: Integer);
var
  I, J, L10, X, K, M, Q: Integer;
  L14, L18, L1C, L20, L24, L28, L2C: Single;
  G: TXGlobalParams;
begin
  G := FGlobalParams;
  FVectors.Sub_004A96C4;
  L2C := 0;
  for I := G.FMinCellIndex to G.FMaxCellIndex do
    for J := G.FMinCellIndex to G.FMaxCellIndex do
    begin
      L24 := (I - G.FMinCellIndex) * W / G.FAllCellsResolution;
      L28 := (J - G.FMinCellIndex) * H / G.FAllCellsResolution;
      X := FLocalParams.Sub_0072F8C4(FLocalMap[I][J]);
      if X > -1 then
      begin
        K := Floor(W * FLocalMap[I][J].FHillPointsDensity * H / Sqr(G.FAllCellsResolution) + L2C);
        L2C := Sub_004A69D8(W * FLocalMap[I][J].FHillPointsDensity * H / Sqr(G.FAllCellsResolution) + L2C);
        for M := 0 to K - 1 do
        begin
          L14 := Sub_00728200(W) / G.FAllCellsResolution + L24;
          L18 := Sub_00728200(H) / G.FAllCellsResolution + L28;
          L1C := 0;
          FVectors.Sub_004A9C10(Sub_004A2144(L14, L18, L1C));
        end;
      end;
    end;
  for K := 0 to FLocalParams.Count - 1 do
    FField0090[K] := -1;
  for Q := FVectors.FCount - 1 downto 0 do
    for L10 := FVectors.FCount - 1 downto Q + 1 do
    begin
      Sub_0071E200(Floor(FVectors.Sub_004A9D98(Q)[0]), Floor(FVectors.Sub_004A9D98(Q)[1]), I, J);
      X := FLocalParams.Sub_0072F8C4(FLocalMap[I][J]);
      Sub_0071E200(Floor(FVectors.Sub_004A9D98(L10)[0]), Floor(FVectors.Sub_004A9D98(L10)[1]), I, J);
      if FLocalParams.Sub_0072F8C4(FLocalMap[I][J]) = X then
        if Sub_004A3910(FVectors.Sub_004A9D98(Q), FVectors.Sub_004A9D98(L10)) <
          FLocalParams.Sub_0072F7F4(X).FCriticalPointsDist then
        begin
          FVectors.Sub_004A9E64(Q, Sub_004A27D0(FVectors.Sub_004A9D98(Q), FVectors.Sub_004A9D98(L10), 0.5, 0.5));
          FVectors.Sub_004A96E8(L10);
          Break;
        end;
    end;
  for Q := 0 to FVectors.FCount - 1 do
  begin
    Sub_0071E200(Floor(FVectors.Sub_004A9D98(Q)[0]), Floor(FVectors.Sub_004A9D98(Q)[1]), I, J);
    X := FLocalParams.Sub_0072F8C4(FLocalMap[I][J]);
    if FField0090[X] < 0 then
    begin
      L1C := 1;
      FField0090[X] := 1;
    end
    else
    begin
      L20 := Sub_007281BC;
      L1C := D7Power(L20, FLocalMap[I][J].FHillsHeightFactor);
    end;
    FVectors.Sub_004A9E64(Q, Sub_004A2144(FVectors.Sub_004A9D98(Q)[0], FVectors.Sub_004A9D98(Q)[1], L1C));
  end;
end;

{ 0x71E930 }
procedure TXMapGenerator.Sub_0071E930(W, H: Integer);
var
  I, J, K: Integer;
  D, Min1, Min2, Val: Single;
begin
  Val := 0;
  for I := 0 to W do
    for J := 0 to H do
    begin
      Min1 := 2147483648.0;
      Min2 := 2147483648.0;
      for K := FVectors.FCount - 1 downto 0 do
      begin
        D := Sqr(KeepExt(FVectors.Sub_004A9D98(K)[0]) - I) + Sqr(FVectors.Sub_004A9D98(K)[1] - J);
        if D < Min1 then
        begin
          Min2 := Min1;
          Min1 := D;
          Val := FVectors.Sub_004A9D98(K)[2];
        end
        else if D < Min2 then
          Min2 := D;
      end;
      FHeight2[I][J] := (Min2 - Min1) * Val;
    end;
end;

{ 0x71EA5C }
procedure TXMapGenerator.Sub_0071EA5C;
var
  I, J, N, Cnt, S, X, Y: Integer;
  R: Single;
begin
  for I := 0 to FGlobalParams.FSize do
    for J := 0 to FGlobalParams.FSize do
      FHeight1[I][J] := 0;
  R := FGlobalParams.FStartRange;
  S := FGlobalParams.FSize;
  FHeight1[0][0] := Sub_00728228(R);
  FHeight1[0][S] := Sub_00728228(R);
  FHeight1[S][0] := Sub_00728228(R);
  FHeight1[S][S] := Sub_00728228(R);
  while S > 1 do
  begin
    N := FGlobalParams.FSize div S;
    for I := 0 to N - 1 do
      for J := 0 to N - 1 do
      begin
        X := S div 2 + I * S;
        Y := S div 2 + J * S;
        FHeight1[X][Y] := (FHeight1[X - S div 2][Y - S div 2] + FHeight1[X + S div 2][Y - S div 2] +
          FHeight1[X - S div 2][Y + S div 2] + FHeight1[X + S div 2][Y + S div 2]) / 4;
        FHeight1[X][Y] := Sub_00728228(R) + FHeight1[X][Y];
      end;
    for I := 0 to N * 2 do
      for J := 0 to N * 2 do
        if (I + J) mod 2 <> 0 then
        begin
          X := I * S div 2;
          Y := J * S div 2;
          Cnt := 0;
          if X - S div 2 >= 0 then
          begin
            FHeight1[X][Y] := FHeight1[X][Y] + FHeight1[X - S div 2][Y];
            Inc(Cnt);
          end;
          if X + S div 2 <= FGlobalParams.FSize then
          begin
            FHeight1[X][Y] := FHeight1[X][Y] + FHeight1[X + S div 2][Y];
            Inc(Cnt);
          end;
          if Y - S div 2 >= 0 then
          begin
            FHeight1[X][Y] := FHeight1[X][Y] + FHeight1[X][Y - S div 2];
            Inc(Cnt);
          end;
          if Y + S div 2 <= FGlobalParams.FSize then
          begin
            FHeight1[X][Y] := FHeight1[X][Y] + FHeight1[X][Y + S div 2];
            Inc(Cnt);
          end;
          FHeight1[X][Y] := Sub_00728228(R) + FHeight1[X][Y] / Cnt;
        end;
    S := S div 2;
    R := R * FGlobalParams.FSharpness;
  end;
end;

{ 0x71EE14 }
procedure TXMapGenerator.Sub_0071EE14(W, H: Integer);
var
  I, J, A, B: Integer;
  C1, C2: Single;
begin
  for I := 0 to W do
    for J := 0 to H do
      if (I <= FWidth + FBorder) and (J <= FHeight + FBorder) then
      begin
        A := Floor(I / (W / FGlobalParams.FAllCellsResolution)) + FGlobalParams.FMinCellIndex;
        B := Floor(J / (H / FGlobalParams.FAllCellsResolution)) + FGlobalParams.FMinCellIndex;
        if FGlobalParams.FMaxCellIndex < A then
          A := FGlobalParams.FMaxCellIndex;
        if B > FGlobalParams.FMaxCellIndex then
          B := FGlobalParams.FMaxCellIndex;
        C1 := FLocalMap[A][B].FGlobalMixFactor;
        C2 := FLocalMap[A][B].FLocalMixFactor;
        FHeight1[I][J] := C1 * FHeight1[I][J] + C2 * FHeight2[I][J];
      end;
end;

{ 0x71EF40 }
procedure TXMapGenerator.Sub_0071EF40(const Map: TXHeightMap; W, H: Integer);
var
  Hi, Lo, T, SX, SY: Single;
  I, J, K, Q, R, L34, X, S, M: Integer;
  G: TXGlobalParams;
begin
  G := FGlobalParams;
  for K := 0 to FLocalParams.Count - 1 do
  begin
    FField0090[K] := 3.4e38;
    FField0094[K] := -3.4e38;
  end;
  SX := W / G.FAllCellsResolution;
  SY := H / G.FAllCellsResolution;
  for I := G.FMinCellIndex div G.FCellsResolution to G.FMaxCellIndex div G.FCellsResolution do
    for J := G.FMinCellIndex div G.FCellsResolution to G.FMaxCellIndex div G.FCellsResolution do
    begin
      for K := 0 to FLocalParams.Count - 1 do
      begin
        FField0090[K] := 3.4e38;
        FField0094[K] := -3.4e38;
      end;
      for Q := G.FMinCellIndex mod G.FCellsResolution to G.FMaxCellIndex mod G.FCellsResolution do
        for R := G.FMinCellIndex mod G.FCellsResolution to G.FMaxCellIndex mod G.FCellsResolution do
        begin
          X := G.FCellsResolution * I + Q;
          L34 := G.FCellsResolution * J + R;
          S := FLocalParams.Sub_0072F8C4(FLocalMap[X][L34]);
          if S > -1 then
            for K := Floor((X - G.FMinCellIndex) * SX) to Floor((X - G.FMinCellIndex + 1) * SX) - 1 do
              for M := Floor((L34 - G.FMinCellIndex) * SY) to Floor((L34 - G.FMinCellIndex + 1) * SY) - 1 do
              begin
                if NotTrue(Map[K][M] >= FField0090[S]) then      { 0x71F19C jae: a NaN height too }
                  FField0090[S] := Map[K][M];
                if Map[K][M] > FField0094[S] then
                  FField0094[S] := Map[K][M];
              end;
        end;
      for Q := G.FMinCellIndex mod G.FCellsResolution to G.FMaxCellIndex mod G.FCellsResolution do
        for R := G.FMinCellIndex mod G.FCellsResolution to G.FMaxCellIndex mod G.FCellsResolution do
        begin
          X := G.FCellsResolution * I + Q;
          L34 := G.FCellsResolution * J + R;
          S := FLocalParams.Sub_0072F8C4(FLocalMap[X][L34]);
          if S > -1 then
          begin
            Hi := FLocalMap[X][L34].FMaxHeight;
            Lo := FLocalMap[X][L34].FMinHeight;
            if Hi - Lo > 1e-6 then
              for K := Floor((X - G.FMinCellIndex) * SX) to Floor((X - G.FMinCellIndex + 1) * SX) - 1 do
                for M := Floor((L34 - G.FMinCellIndex) * SY) to Floor((L34 - G.FMinCellIndex + 1) * SY) - 1 do
                begin
                  T := (Map[K][M] - FField0090[S]) / (FField0094[S] - FField0090[S]);
                  Map[K][M] := (Hi - Lo) * T + Lo;
                end;
          end;
        end;
    end;
end;

{ 0x71F420 }
procedure TXMapGenerator.Sub_0071F420(W, H: Integer);
var
  Lo, Hi, MinV, MaxV, T: Single;
  Idx, X0, Z0, X1, Z1, A, B, C, D, X, Z, I, J: Integer;
  M: TXGlobalParams;
begin
  M := FGlobalParams;
  for A := M.FMinCellIndex div M.FCellsResolution to M.FMaxCellIndex div M.FCellsResolution do
    for B := M.FMinCellIndex div M.FCellsResolution to M.FMaxCellIndex div M.FCellsResolution do
    begin
      for X := 0 to FLocalParams.Count - 1 do
      begin
        FField0090[X] := 3.4e38;
        FField0094[X] := -3.4e38;
      end;
      for C := M.FMinCellIndex mod M.FCellsResolution to M.FMaxCellIndex mod M.FCellsResolution do
        for D := M.FMinCellIndex mod M.FCellsResolution to M.FMaxCellIndex mod M.FCellsResolution do
        begin
          X := M.FCellsResolution * A + C;
          Z := M.FCellsResolution * B + D;
          Idx := FLocalParams.Sub_0072F8C4(FLocalMap[X][Z]);
          if Idx > -1 then
          begin
            X0 := Floor((X - FGlobalParams.FMinCellIndex) * W / FGlobalParams.FAllCellsResolution);
            Z0 := Floor((Z - FGlobalParams.FMinCellIndex) * H / FGlobalParams.FAllCellsResolution);
            if X < FGlobalParams.FAllCellsResolution - 1 then
              X1 := Floor((X - FGlobalParams.FMinCellIndex + 1) * W / FGlobalParams.FAllCellsResolution - 1)
            else
              X1 := W;
            if Z < FGlobalParams.FAllCellsResolution - 1 then
              Z1 := Floor((Z - FGlobalParams.FMinCellIndex + 1) * H / FGlobalParams.FAllCellsResolution - 1)
            else
              Z1 := H;
            for I := X0 to X1 do
              for J := Z0 to Z1 do
              begin
                if NotTrue(FHeight2[I][J] >= FField0090[Idx]) then      { 0x71F68F jae: a NaN height too }
                  FField0090[Idx] := FHeight2[I][J];
                if FHeight2[I][J] > FField0094[Idx] then
                  FField0094[Idx] := FHeight2[I][J];
              end;
          end;
        end;
      Lo := 0;
      for C := M.FMinCellIndex mod M.FCellsResolution to M.FMaxCellIndex mod M.FCellsResolution do
        for D := M.FMinCellIndex mod M.FCellsResolution to M.FMaxCellIndex mod M.FCellsResolution do
        begin
          X := M.FCellsResolution * A + C;
          Z := M.FCellsResolution * B + D;
          Idx := FLocalParams.Sub_0072F8C4(FLocalMap[X][Z]);
          if Idx > -1 then
          begin
            Hi := FLocalMap[X][Z].FMaxHillsHeight;
            X0 := Floor((X - FGlobalParams.FMinCellIndex) * W / FGlobalParams.FAllCellsResolution);
            Z0 := Floor((Z - FGlobalParams.FMinCellIndex) * H / FGlobalParams.FAllCellsResolution);
            MinV := FField0090[Idx];
            MaxV := FField0094[Idx];
            if X <= FGlobalParams.FMaxCellIndex then
              X1 := Floor((X - FGlobalParams.FMinCellIndex + 1) * W / FGlobalParams.FAllCellsResolution - 1)
            else
              X1 := W;
            if Z <= FGlobalParams.FMaxCellIndex then
              Z1 := Floor((Z - FGlobalParams.FMinCellIndex + 1) * H / FGlobalParams.FAllCellsResolution - 1)
            else
              Z1 := H;
            for I := X0 to X1 do
              for J := Z0 to Z1 do
              begin
                T := (FHeight2[I][J] - MinV) / (MaxV - MinV);
                FHeight2[I][J] := (Hi - Lo) * T + Lo;
              end;
          end;
        end;
    end;
end;

{ 0x71F968 }
procedure TXMapGenerator.Sub_0071F968(const Map: TXHeightMap; W, H: Integer);
var
  I, J, K, Idx, X1, Y1, DX, DY, Max: Integer;
  D, Sum, Mx, V, V2, Q: Single;
  Last: TXTerrainLocalParamsItem;
begin
  for I := 0 to FLocalParams.Count - 1 do
    FField0094[I] := FLocalParams.Sub_0072F7F4(I).FSmoothPasses;
  Max := 0;
  for I := FGlobalParams.FMinCellIndex to FGlobalParams.FMaxCellIndex do
    for J := FGlobalParams.FMinCellIndex to FGlobalParams.FMaxCellIndex do
      if Max < FLocalMap[I][J].FSmoothPasses then
        Max := FLocalMap[I][J].FSmoothPasses;
  Last := nil;
  Idx := -1;
  for K := Max - 1 downto 0 do
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do
      begin
        Sub_0071E200(I, J, X1, Y1);
        if FLocalMap[X1][Y1] <> Last then
        begin
          Last := FLocalMap[X1][Y1];
          Idx := FLocalParams.Sub_0072F8C4(Last);
        end;
        if K < FField0094[Idx] then
        begin
          V := Map[I][J];
          Mx := -3.4e38;
          Sum := 0;
          for DX := -1 to 1 do
            for DY := -1 to 1 do
              if (DX <> 0) or (DY <> 0) then
                if (I + DX >= 0) and (DX + I < W) and (J + DY >= 0) and (J + DY < H) then
                begin
                  V2 := Map[DX + I][J + DY];
                  D := V - V2;
                  if D > FLocalMap[X1][Y1].FSmoothLevel then
                  begin
                    Sum := Sum + D;
                    if D > Mx then
                      Mx := D;
                  end;
                end;
          if Mx <= FLocalMap[X1][Y1].FSmoothLevel then
            Q := 0
          else
          begin
            Q := (Mx - FLocalMap[X1][Y1].FSmoothLevel) * FLocalMap[X1][Y1].FSmoothFactor;
            for DX := -1 to 1 do
              for DY := -1 to 1 do
                if (DX <> 0) or (DY <> 0) then
                  if (I + DX >= 0) and (DX + I < W) and (J + DY >= 0) and (J + DY < H) then
                  begin
                    V2 := Map[DX + I][J + DY];
                    D := V - V2;
                    if D > FLocalMap[X1][Y1].FSmoothLevel then
                    begin
                      V2 := Q * D / Sum + V2;
                      Map[DX + I][J + DY] := V2;
                    end;
                  end;
          end;
          Map[I][J] := Map[I][J] - Q;
        end;
      end;
end;

{ 0x71FCE0 }
procedure TXMapGenerator.Sub_0071FCE0(W, H: Integer);
var
  A, B, NJ, NI, I, J: Integer;
begin
  NI := Sub_004A6D10(High(FMap2), W);
  NJ := Sub_004A6D10(High(FMap2[0]), H);
  for I := 0 to NI - 1 do
    for J := 0 to NJ - 1 do
    begin
      Sub_0071E200(I, J, A, B);
      FMap2[I][J] := (Sub_007281BC - 0.5) * FLocalMap[A][B].FOffsetRadius;
      FMap3[I][J] := (Sub_007281BC - 0.5) * FLocalMap[A][B].FOffsetRadius;
    end;
end;

{ 0x71FDC4 }
procedure TXMapGenerator.Sub_0071FDC4(const Map: TXHeightMap; W, H: Integer);
var
  IX, IY, IX1, IY1, I, J: Integer;
  FX, FY, X, Y, A, B, DX, DY: Single;
  Tmp: TXHeightMap;
begin
  SetLength(Tmp, High(Map), High(Map[0]));
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      Tmp[I][J] := Map[I][J];
  for J := 0 to H - 1 do
    for I := 0 to W - 1 do
    begin
      FX := I;
      FY := J;
      X := FX + FMap2[I][J];
      Y := FY + FMap3[I][J];
      if (X >= 0) and (Y >= 0) and (W - 1 > X) and (H - 1 > Y) then
      begin
        IX := Floor(X);
        IY := Floor(Y);
        IX1 := IX + 1;
        IY1 := IY + 1;
        DX := X - IX;
        DY := Y - IY;
        A := Sub_004A2B6C(Tmp[IX][IY], Tmp[IX1][IY], DX);
        B := Sub_004A2B6C(Tmp[IX][IY], Tmp[IX][IY1], DY);
        Map[I][J] := Sub_004A2B6C(A, B, 0.5);
      end;
    end;
  Tmp := nil;
end;

{ 0x720010 }
procedure TXMapGenerator.Sub_00720010;
var
  I, J: Integer;
begin
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
      FMap1[I][J] := FHeight1[I][J];
end;

{ 0x720054 }
procedure TXMapGenerator.Sub_00720054;
var
  W, H, I, J, N: Integer;
  G: TXTerrain;
  E: TXTerrainBorders;
begin
  G := Terr(Self);
  W := G.FD4;
  H := G.FD8;
  N := Floor(Terr(Self).FE8.FBorderSize);
  if FHasBorders then
  begin
    E := G.FE8;
    for I := 0 to W do
      for J := 0 to H do
        G.FC8.Sub_0082EE04(I, H - J, FMap1[N + 1 + I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FGrids[0].Sub_0059B934(J, I, FMap1[I][J]);
    for I := 0 to W do
      for J := 0 to N do
        E.FGrids[1].Sub_0059B934(J, I, FMap1[N + 1 + I][J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FGrids[2].Sub_0059B934(J, I, FMap1[W + N + 2 + I][J]);
    for I := 0 to N do
      for J := 0 to H do
        E.FGrids[3].Sub_0059B934(J, I, FMap1[I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to H do
        E.FGrids[4].Sub_0059B934(J, I, FMap1[W + N + 2 + I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FGrids[5].Sub_0059B934(J, I, FMap1[I][H + N + 2 + J]);
    for I := 0 to W do
      for J := 0 to N do
        E.FGrids[6].Sub_0059B934(J, I, FMap1[N + 1 + I][H + N + 2 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FGrids[7].Sub_0059B934(J, I, FMap1[W + N + 2 + I][H + N + 2 + J]);
  end
  else
    for I := 0 to W do
      for J := 0 to H do
        G.FC8.Sub_0082EE04(I, H - J, FMap1[I][J]);
end;

{ 0x7203E4: tiles -> terrain (corner types of each terrain / border cell) }
procedure TXMapGenerator.Sub_007203E4;
var
  W, H, R, I, J: Integer;
  Obj: TXTerrainBorders;
  T: TTile;
  C: TXTerrainDataLiteCell;
  TD: TXTerrainData;

  procedure Lite(Grid: TXTerrainDataLite; X, Y: Integer);
  begin
    C := Grid.Sub_0059B854(X, Y);
    PCornerTypes(@C)^[(J + 1) mod 2, I mod 2] := FTiles1[(I + 1) div 2][(J + 1) div 2];
    Grid.Sub_0059B8A4(X, Y, C);
  end;

begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  R := Floor(Terr(Self).FE8.FBorderSize);
  if FHasBorders then
  begin
    Obj := Terr(Self).FE8;
    TD := TXTerrain(Obj.FTerrain).FC8;
    for I := 0 to W * 2 - 1 do
      for J := 0 to H * 2 - 1 do
      begin
        TD.Sub_0082EC5C(I div 2, J div 2, T);
        T.Types[I mod 2, J mod 2] := FTiles1[(I + 1) div 2 + R][(J + 1) div 2 + R];
        TD.Sub_0082ECAC(I div 2, J div 2, T);
      end;
    for I := 0 to R * 2 - 1 do
      for J := 0 to R * 2 - 1 do
        Lite(Obj.FGrids[0], R - 1 - J div 2, I div 2);
    for I := R * 2 to (W + R) * 2 - 1 do
      for J := 0 to R * 2 - 1 do
        Lite(Obj.FGrids[1], R - 1 - J div 2, I div 2 - R);
    for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
      for J := 0 to R * 2 - 1 do
        Lite(Obj.FGrids[2], R - 1 - J div 2, I div 2 - R - W);
    for I := 0 to R * 2 - 1 do
      for J := R * 2 to (H + R) * 2 - 1 do
        Lite(Obj.FGrids[3], H + R - 1 - J div 2, I div 2);
    for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
      for J := R * 2 to (H + R) * 2 - 1 do
        Lite(Obj.FGrids[4], H + R - 1 - J div 2, I div 2 - R - W);
    for I := 0 to R * 2 - 1 do
      for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do
        Lite(Obj.FGrids[5], R * 2 + H - 1 - J div 2, I div 2);
    for I := R * 2 to (W + R) * 2 - 1 do
      for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do
        Lite(Obj.FGrids[6], R * 2 + H - 1 - J div 2, I div 2 - R);
    for I := (W + R) * 2 to (R * 2 + W) * 2 - 1 do
      for J := (H + R) * 2 to (R * 2 + H) * 2 - 1 do
        Lite(Obj.FGrids[7], R * 2 + H - 1 - J div 2, I div 2 - R - W);
  end
  else
    for I := 0 to W * 2 - 1 do
      for J := 0 to H * 2 - 1 do
      begin
        Terr(Self).FC8.Sub_0082EC5C(I div 2, J div 2, T);
        T.Types[I mod 2, J mod 2] := FTiles1[(I + 1) div 2][(J + 1) div 2];
        Terr(Self).FC8.Sub_0082ECAC(I div 2, J div 2, T);
      end;
end;

{ 0x720DA0: terrain -> tiles (first corner type of each cell) }
procedure TXMapGenerator.Sub_00720DA0;
var
  W, H, B, I, J: Integer;
  M: TXTerrainBorders;
  T: TTile;
  C: TXTerrainDataLiteCell;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  B := Floor(Terr(Self).FE8.FBorderSize);
  if FHasBorders then
  begin
    M := Terr(Self).FE8;
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do
      begin
        TXTerrain(M.FTerrain).FC8.Sub_0082EC5C(I, J, T);
        FTiles1[B + I][B + J] := T.Types[0, 0];
      end;
    for I := 0 to B - 1 do
      for J := 0 to B - 1 do
      begin
        C := M.FGrids[0].Sub_0059B854(B - 1 - J, I);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := B to W + B - 1 do
      for J := 0 to B - 1 do
      begin
        C := M.FGrids[1].Sub_0059B854(B - 1 - J, I - B);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := 0 to B - 1 do
      begin
        C := M.FGrids[2].Sub_0059B854(B - 1 - J, I - B - W);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := 0 to B - 1 do
      for J := B to H + B - 1 do
      begin
        C := M.FGrids[3].Sub_0059B854(H + B - 1 - J, I);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := B to H + B - 1 do
      begin
        C := M.FGrids[4].Sub_0059B854(H + B - 1 - J, I - B - W);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := 0 to B - 1 do
      for J := H + B to B * 2 + H - 1 do
      begin
        C := M.FGrids[5].Sub_0059B854(B * 2 + H - 1 - J, I);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := B to W + B - 1 do
      for J := H + B to B * 2 + H - 1 do
      begin
        C := M.FGrids[6].Sub_0059B854(B * 2 + H - 1 - J, I - B);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
    for I := W + B to B * 2 + W - 1 do
      for J := H + B to B * 2 + H - 1 do
      begin
        C := M.FGrids[7].Sub_0059B854(B * 2 + H - 1 - J, I - B - W);
        FTiles1[I][J] := PCornerTypes(@C)^[0, 0];
      end;
  end
  else
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do
      begin
        Terr(Self).FC8.Sub_0082EC5C(I, J, T);
        FTiles1[I][J] := T.Types[0, 0];
      end;
end;

{ 0x7211D8 }
procedure TXMapGenerator.Sub_007211D8(W, H: Integer);
var
  I, J: Integer;
begin
  FMinHeight := 3.4e38;
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      if FMap1[I][J] < FMinHeight then
        FMinHeight := FMap1[I][J];
end;

{ 0x721230 }
procedure TXMapGenerator.Sub_00721230(W, H: Integer);
begin
end;

{ 0x721234 }
procedure TXMapGenerator.Sub_00721234;
var
  A, B, Ang1, Ang2: Single;
  V14, V20, V2C, V38, V44, V50: TAffineVector;
  I, J: Integer;
begin
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      V14 := Sub_004A2144(I, FMap1[I][J], J);
      V20 := Sub_004A2144(I + 1, FMap1[I + 1][J + 1], J + 1);
      V2C := Sub_004A2144(I, FMap1[I][J + 1], J + 1);
      V44 := Sub_004A3308(Sub_004A2504(V2C, V14));
      V50 := Sub_004A3308(Sub_004A2504(V2C, V20));
      V38 := Sub_004A3308(Sub_004A2A60(V50, V44));
      A := Sub_004A31FC(Sub_004A2A60(V38, YVector));
      B := Sub_004A29D0(V38, YVector);
      Ang1 := RadToDeg(Sub_0050DBF0(A, B));
      if Ang1 > 90 then
        Ang1 := 180 - Ang1;
      V14 := Sub_004A2144(I, FMap1[I][J], J);
      V20 := Sub_004A2144(I + 1, FMap1[I + 1][J + 1], J + 1);
      V2C := Sub_004A2144(I + 1, FMap1[I + 1][J], J);
      V44 := Sub_004A3308(Sub_004A2504(V2C, V14));
      V50 := Sub_004A3308(Sub_004A2504(V2C, V20));
      V38 := Sub_004A3308(Sub_004A2A60(V50, V44));
      A := Sub_004A31FC(Sub_004A2A60(V38, YVector));
      B := Sub_004A29D0(V38, YVector);
      Ang2 := RadToDeg(Sub_0050DBF0(A, B));
      if Ang2 > 90 then
        Ang2 := 180 - Ang2;
      FMap4[I][J] := Sub_004A6BEC(Ang1, Ang2);
      if FMap4[I][J] < 0 then
        FMap4[I][J] := -FMap4[I][J];
    end;
end;

{ 0x7215EC (with the local 0x7215B0: cell inside the map part of the local grid) }
procedure TXMapGenerator.Sub_007215EC;
var
  V, SA, SB: Single;
  I, J, K: Integer;
  L: TXTerrainLocalPreset;

  function InMap(X, Y: Integer): Boolean;              { 0x7215B0 }
  var
    W: Integer;
  begin
    W := FGlobalParams.FCellsResolution;
    Result := (X >= W) and (X < W + W) and (W <= Y) and (Y < W + W);
  end;

begin
  if FMapCoverCollection.Sub_007313E8.FTerrainLocalPresetList.Sub_00730E7C <> nil then
  begin
    L := FMapCoverCollection.Sub_007313E8.FTerrainLocalPresetList.Sub_00730E7C;
    if L.FCount > 0 then
      for I := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
        for J := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
        begin
          SA := 0;
          SB := 0;
          for K := 0 to L.FCount - 1 do
          begin
            if L.Sub_00730B70(K).FOnMap then
              SA := L.Sub_00730B70(K).FMapFrequency + SA;
            if L.Sub_00730B70(K).FOnBorder then
              SB := L.Sub_00730B70(K).FBorderFrequency + SB;
          end;
          V := Sub_007281BC;
          if InMap(I, J) then
          begin
            if SA > 0 then
              for K := 0 to L.FCount - 1 do
                if L.Sub_00730B70(K).FOnMap then
                begin
                  V := V - L.Sub_00730B70(K).FMapFrequency / SA;
                  if V < 0 then
                  begin
                    FLocalMap[I][J] := L.Sub_00730B70(K).FItem;
                    Break;
                  end;
                end;
          end
          else if SB > 0 then
            for K := 0 to L.FCount - 1 do
              if L.Sub_00730B70(K).FOnBorder then
              begin
                V := V - L.Sub_00730B70(K).FBorderFrequency / SB;
                if V < 0 then
                begin
                  FLocalMap[I][J] := L.Sub_00730B70(K).FItem;
                  Break;
                end;
              end;
        end;
  end;
end;

{ 0x721800 }
procedure TXMapGenerator.Sub_00721800(W, H: Integer);
begin
  Sub_0071EA5C;
  Sub_0071E438(W, H);
  Sub_0071E930(W, H);
  Sub_0071EF40(FHeight1, W, H);
  Sub_0071F420(W, H);
  Sub_0071EE14(W, H);
end;

{ 0x721850 }
procedure TXMapGenerator.Sub_00721850(const LightName: AnsiString; UpdateHorizon: Boolean);
var
  I, J: Integer;
  Q: TXTerrainData;
  LP: TXLightPatterns;
begin
  Proj(Self).FResource.FPatternCollection.Sub_0075D81C(True, True);
  Sub_007281AC;
  Sub_0071DEC0;
  FProgress := 0;
  Proj(Self).GetDecalManager.Sub_0080C5C4;
  Sub_0071DD24;
  FMapCoverCollection.Sub_00731498;
  TXPatternMask(Proj(Self).GetRenderTree.FPatternMask).Sub_00764D9C;
  Proj(Self).FMap.FWorld.Sub_007D76CC;
  Q := Terr(Self).FC8;
  for I := 0 to Q.FWidth - 1 do
    for J := 0 to Q.FHeight - 1 do
      Q.Sub_0082ED4C(I, J, MapGenDefaultCell);
  Sub_0071D8D4(FMap1);
  Sub_00721800(FWidth, FHeight);
  Sub_00720010;
  Sub_0071FCE0(FWidth + FBorder, FHeight + FBorder);
  Sub_0071FDC4(FMap1, FWidth + FBorder, FHeight + FBorder);
  Sub_0071F968(FMap1, FWidth + FBorder, FHeight + FBorder);
  Sub_007211D8(FWidth + FBorder, FHeight + FBorder);
  Sub_00721230(FWidth + FBorder, FHeight + FBorder);
  Sub_00721234;
  Sub_00721BD8(FTiles2, 8);
  Sub_00721FE8(FTiles1, FTiles2, 4, 8, FGlobalParams.FTileChangeFactor);
  Sub_00722670;
  Sub_00721FE8(FTiles1, FTiles2, 2, 4, FGlobalParams.FTileChangeFactor);
  Sub_00722670;
  Sub_00721FE8(FTiles1, FTiles2, 1, 2, FGlobalParams.FTileChangeFactor);
  Sub_007224BC;
  Sub_00720054;
  Sub_007203E4;
  if FGlobalParams.FIsAddCastles then
    Sub_00726488;
  Sub_00723E48;
  if FGlobalParams.FIsAddCastles then
    Sub_00727504;
  Sub_00722610;
  LP := Proj(Self).FResource.FLightPatternsLibrary;
  I := LP.Sub_007EAB10(LightName);
  if (I >= 0) and (I < Proj(Self).FResource.FLightPatternsLibrary.Count) then
    Proj(Self).FResource.FLightPatternsLibrary.Sub_007E9F78(LightName)
  else
    Sub_0072479C;
  if FHasBorders then
    Terr(Self).FE8.FlattenGrids;
  debug.Sub_008CE498('Updating horizon texture');
  Sub_0071E06C;
  Terr(Self).Sub_0080D024;
  if Proj(Self).GetRenderTree.FHorizonRender.FEnabled then
    if UpdateHorizon then
      Proj(Self).GetRenderTree.FHorizonRender.Sub_00778268;
  Proj(Self).FResource.FPatternCollection.Sub_0075DBC4(True, True);
  debug.Sub_008CE498('Generation finished');
end;

{ 0x721BD8 }
procedure TXMapGenerator.Sub_00721BD8(const Map: TXTileMap; BS: Integer);
var
  I, J, K, BX, BY, T: Integer;
  Sum, Thr, Acc, Avg: Single;
  Layer: Byte;
  Z: TXHeightTileZonesCollection;
begin
  if BS = 0 then
    Exit;
  Layer := SeasonOf(Self);
  for BX := 0 to FWidth div BS do
    for BY := 0 to FHeight div BS do
      if FMapCoverCollection.Count > 0 then
      begin
        Avg := 0;
        for I := 0 to BS - 1 do
          for J := 0 to BS - 1 do
            if Sub_004A6B30(BX * BS + I, 0, FWidth) and Sub_004A6B30(BY * BS + J, 0, FHeight) then
              Avg := Avg + FMap1[BX * BS + I][BY * BS + J];
        Avg := Avg / Sqr(BS);
        Z := FMapCoverCollection.Sub_007313E8.FHeightTileZonesCollection;
        for T := 0 to Z.Count - 1 do
          if (Z.Sub_0072FE5C(T).FMinHeight < Avg - FMinHeight) and (Z.Sub_0072FE5C(T).FMaxHeight > Avg - FMinHeight) then
          begin
            Sum := 0;
            for K := 0 to Z.Sub_0072FE5C(T).FTileCovers.Count - 1 do
              if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FCovers[Layer].Tile > -1 then
                Sum := Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FFrequency + Sum;
            Thr := Sub_007281BC * Sum;
            Acc := 0;
            K := 0;
            while (Acc < Thr) and (Z.Sub_0072FE5C(T).FTileCovers.Count > K) do
            begin
              if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FCovers[Layer].Tile > -1 then
                Acc := Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FFrequency + Acc;
              Inc(K);
            end;
            K := Sub_004A6D18(0, K - 1);
            if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FCovers[Layer].Tile >= 0 then
              for I := 0 to BS - 1 do
                for J := 0 to BS - 1 do
                  if Sub_004A6B30(BX * BS + I, 0, FWidth) and Sub_004A6B30(BY * BS + J, 0, FHeight) then
                    Map[BX * BS + I][BY * BS + J] := Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(K).FCovers[Layer].Tile;
          end;
      end;
end;

{ 0x721FE8 }
procedure TXMapGenerator.Sub_00721FE8(const Dst, Src: TXTileMap; N, Limit: Integer; Factor: Single);
var
  K, Q, I, J, T, M: Integer;
  W, V, X, S: Single;
  B: Byte;
  Z: TXHeightTileZonesCollection;
begin
  if (N = 0) or (N >= Limit) then
    Exit;
  B := SeasonOf(Self);
  for I := 0 to FWidth div N do
    for J := 0 to FHeight div N do
      if FMapCoverCollection.Count > 0 then
        if Sub_007281BC > Factor then
        begin
          for K := 0 to N - 1 do
            for M := 0 to N - 1 do
              if Sub_004A6B30(I * N + K, 0, FWidth) and Sub_004A6B30(J * N + M, 0, FHeight) then
                Dst[I * N + K][J * N + M] := Src[I * N + K][J * N + M];
        end
        else
        begin
          S := 0;
          for K := 0 to N - 1 do
            for M := 0 to N - 1 do
              if Sub_004A6B30(I * N + K, 0, FWidth) and Sub_004A6B30(J * N + M, 0, FHeight) then
                S := S + FMap1[I * N + K][J * N + M];
          S := S / Sqr(N);
          Z := FMapCoverCollection.Sub_007313E8.FHeightTileZonesCollection;
          for T := 0 to Z.Count - 1 do
            if (Z.Sub_0072FE5C(T).FMinHeight < S - FMinHeight) and (Z.Sub_0072FE5C(T).FMaxHeight > S - FMinHeight) then
            begin
              W := 0;
              for Q := 0 to Z.Sub_0072FE5C(T).FTileCovers.Count - 1 do
                if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FCovers[B].Tile > -1 then
                  W := W + Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FFrequency;
              V := Sub_007281BC * W;
              X := 0;
              Q := 0;
              while (X < V) and (Z.Sub_0072FE5C(T).FTileCovers.Count > Q) do
              begin
                if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FCovers[B].Tile > -1 then
                  X := X + Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FFrequency;
                Inc(Q);
              end;
              Q := Sub_004A6D18(0, Q - 1);
              if Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FCovers[B].Tile >= 0 then
                for K := 0 to N - 1 do
                  for M := 0 to N - 1 do
                    if Sub_004A6B30(I * N + K, 0, FWidth) and Sub_004A6B30(J * N + M, 0, FHeight) then
                      Dst[I * N + K][J * N + M] := Z.Sub_0072FE5C(T).FTileCovers.Sub_0072FBD8(Q).FCovers[B].Tile;
            end;
        end;
end;

{ 0x7224BC }
procedure TXMapGenerator.Sub_007224BC;
var
  I, J, N: Integer;
  H: Single;
  K: Byte;
  L: TXAngleTileZonesCollection;
begin
  K := SeasonOf(Self);
  for I := 0 to FWidth + FBorder - 2 do
    for J := 0 to FHeight + FBorder - 2 do
    begin
      H := FMap4[I][J];
      L := FMapCoverCollection.Sub_007313E8.FAngleTileZonesCollection;
      for N := 0 to L.Count - 1 do
        if L.Sub_00730090(N).FCovers[K].Tile > -1 then
          if L.Sub_00730090(N).FMinAngle < H then
            if (L.Sub_00730090(N).FMaxAngle > H) and (L.Sub_00730090(N).FProbability > Sub_007281BC) then
              FTiles1[I][J] := Byte(L.Sub_00730090(N).FCovers[K].Tile);
    end;
end;

{ 0x722610 }
procedure TXMapGenerator.Sub_00722610;
var
  B: Boolean;
begin
  if FGlobalParams.FTileSmoothPasses > 0 then
  begin
    B := FHasBorders;
    FHasBorders := False;
    Sub_00720DA0;
    FTileSmooth.Sub_0072DD94(0, 0, Terr(Self).FD4, Terr(Self).FD8, FTiles1, FGlobalParams.FTileSmoothPasses);
    Sub_007203E4;
    FHasBorders := B;
  end;
end;

{ 0x722670 }
procedure TXMapGenerator.Sub_00722670;
var
  I, J: Integer;
begin
  for I := 0 to High(FTiles1) do
    for J := 0 to High(FTiles1) do
      FTiles2[I][J] := FTiles1[I][J];
end;

{ 0x7226C8 }
function TXMapGenerator.Sub_007226C8(X1, X2, Y1, Y2: Integer; A, B: Single): Boolean;
var
  W, H, MaxX, MaxY, I, J: Integer;
begin
  if (1e-6 > A) or (1e-6 > 90 - B) then
  begin
    Result := True;
    Exit;
  end;
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  J := Floor(Terr(Self).FE8.FBorderSize) * 2;
  Inc(W, J);
  MaxX := W;
  Inc(J, H);
  MaxY := J;
  Result := True;
  if (X1 < 0) or (X2 > MaxX) or (Y1 < 0) or (Y2 > MaxY) then
  begin
    Result := False;
    Exit;
  end;
  for I := X1 to X2 - 1 do
    for J := Y1 to Y2 - 1 do
      if (I > 0) and (J > 0) and (I < MaxX) and (J < MaxY) then
        if (FMap4[I][J] < A) or (FMap4[I][J] > B) then
        begin
          Result := False;
          Exit;
        end;
end;

{ 0x7227EC }
function TXMapGenerator.Sub_007227EC(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean;
var
  I, A, B, J: Integer;
  V: TAffineVector;
begin
  Result := True;
  if Pattern <> nil then
    for I := X - Pattern.FWidth div 2 to X + Pattern.FWidth div 2 do
      for J := Y - Pattern.FHeight div 2 to Y + Pattern.FHeight div 2 do
      begin
        V := Sub_004A2188(I - X, 0, J - Y);
        Sub_004A3B9C(V, -Angle);
        A := Sub_004A6A5C(X + V[0]);
        B := Sub_004A6A5C(Y + V[2]);
        if Sub_004A6B30(A, 0, FWidth - 1) and Sub_004A6B30(B, 0, FHeight - 1) then
          if not Pattern.Sub_00755B88(J - Y + Pattern.FHeight div 2, I - X + Pattern.FWidth div 2) then
            if Castle then
            begin
              if FMask3[A][B] then
              begin
                Result := False;
                Exit;
              end;
            end
            else if FMask2[A][B] then
            begin
              Result := False;
              Exit;
            end;
      end;
end;

{ 0x7229AC }
procedure TXMapGenerator.Sub_007229AC(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single);
var
  CX, CY, I, J: Integer;
  V: TAffineVector;
begin
  for CX := X - Pattern.FWidth div 2 to X + Pattern.FWidth div 2 do
    for CY := Y - Pattern.FHeight div 2 to Y + Pattern.FHeight div 2 do
    begin
      V := Sub_004A2188(CX - X, 0, CY - Y);
      Sub_004A3B9C(V, -Angle);
      I := Sub_004A6A5C(X + V[0]);
      J := Sub_004A6A5C(Y + V[2]);
      if Sub_004A6B30(I, 0, FWidth - 1) and Sub_004A6B30(J, 0, FHeight - 1) then
        if not Pattern.Sub_00755B88(CY - Y + Pattern.FHeight div 2, CX - X + Pattern.FWidth div 2) then
        begin
          FMask3[I][J] := True;
          if Castle then
            FMask2[I][J] := True;
        end;
    end;
end;

{ 0x722B48 }
function TXMapGenerator.Sub_00722B48(X, Y: Integer): Boolean;
var
  M: Integer;
begin
  Result := False;
  if not FHasBorders then
  begin
    if Sub_004A6B30(X, 0, FWidth) and Sub_004A6B30(Y, 0, FHeight) then
      Result := True;
  end
  else
  begin
    M := Sub_004A6A5C(Terr(Self).FE8.FBorderSize);
    if Sub_004A6B30(X, M, Terr(Self).FD4 + M) and Sub_004A6B30(Y, M, M + Terr(Self).FD8) then
      Result := True;
  end;
end;

{ 0x722C5C }
function TXMapGenerator.Sub_00722C5C(A, B: Integer): Boolean;
begin
  if not FHasBorders then
    Result := True
  else
    Result := Sub_004A6B30(A, FGlobalParams.FCellsResolution, FGlobalParams.FCellsResolution * 2 - 1) and
      Sub_004A6B30(B, FGlobalParams.FCellsResolution, FGlobalParams.FCellsResolution * 2 - 1);
end;

{ 0x722D04 }
function TXMapGenerator.Sub_00722D04(Cover: TXPatternCover; X, Y: Integer): Boolean;
var
  W, H: Integer;
  R1, R2: TXFloatRect;
  G: TXGlobalParams;
begin
  G := FGlobalParams;
  Result := False;
  W := Cover.FPattern.FWidth;
  H := Cover.FPattern.FHeight;
  R1.Left := W div 2;
  R1.Top := H div 2;
  R1.Right := FWidth - W div 2;
  R1.Bottom := FHeight - H div 2;
  if (R1.Left > R1.Right) or (R1.Top > R1.Bottom) then
    Exit;
  R2.Left := Floor((X - G.FMinCellIndex) * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1));
  R2.Right := Floor((X + 1 - G.FMinCellIndex) * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1));
  R2.Top := Floor((Y - G.FMinCellIndex) * FHeight / (G.FMaxCellIndex - G.FMinCellIndex + 1));
  R2.Bottom := Floor((Y + 1 - G.FMinCellIndex) * FHeight / (G.FMaxCellIndex - G.FMinCellIndex + 1));
  if not Sub_0050FF30(R2, R1) then
    Exit;
  if not FHasBorders then
  begin
    if Cover.FOnMap then
    begin
      R1.Left := 0;
      R1.Top := 0;
      R1.Right := FWidth;
      R1.Bottom := FHeight;
      Result := Sub_0050FF30(R2, R1);
    end;
  end
  else if Cover.FOnMap and Cover.FOnBorder then
  begin
    R1.Left := 0;
    R1.Top := 0;
    R1.Right := FWidth;
    R1.Bottom := FHeight;
    Result := Sub_0050FF30(R2, R1);
  end
  else if Cover.FOnMap then
  begin
    R1.Left := G.FCellsResolution * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1);
    R1.Top := FHeight * G.FCellsResolution / (G.FMaxCellIndex - G.FMinCellIndex + 1);
    R1.Right := G.FCellsResolution * 2 * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1);
    R1.Bottom := FHeight * (G.FCellsResolution * 2) / (G.FMaxCellIndex - G.FMinCellIndex + 1);
    if not Cover.FBorderIntersect then
    begin
      R1.Left := R1.Left + W div 2;
      R1.Top := R1.Top + H div 2;
      R1.Right := R1.Right - W div 2;
      R1.Bottom := R1.Bottom - H div 2;
    end;
    Result := Sub_0050FF30(R2, R1);
  end
  else if Cover.FOnBorder then
  begin
    if (Terr(Self).FE8.FBorderSize < Cover.FPattern.FWidth div 2) or
      (Terr(Self).FE8.FBorderSize < Cover.FPattern.FHeight div 2) then
      Exit;
    R1.Left := G.FCellsResolution * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1) - W div 2;
    R1.Top := FHeight * G.FCellsResolution / (G.FMaxCellIndex - G.FMinCellIndex + 1) - H div 2;
    R1.Right := G.FCellsResolution * 2 * FWidth / (G.FMaxCellIndex - G.FMinCellIndex + 1) + W div 2;
    R1.Bottom := FHeight * (G.FCellsResolution * 2) / (G.FMaxCellIndex - G.FMinCellIndex + 1) + H div 2;
    Result := (R2.Left <= R1.Left) or (R2.Right >= R1.Right) or (R2.Top <= R1.Top) or (R2.Bottom >= R1.Bottom);
  end;
end;

{ 0x7231B8 }
function TXMapGenerator.Sub_007231B8(Row, Col: Integer; Cover: TXPatternCover): Boolean;
var
  HW, HH: Integer;
begin
  HW := Cover.FPattern.FWidth div 2;
  HH := Cover.FPattern.FHeight div 2;
  if not Sub_004A6B30(Row, HW, FWidth - HW - 1) or not Sub_004A6B30(Col, HH, FHeight - HH - 1) then
  begin
    Result := True;
    Exit;
  end;
  if (FMap1[Row][Col] - FMap1[Row - HW][Col] > Cover.FMaxDeltaHeight) or
    (FMap1[Row][Col] - FMap1[Row - HW][Col] < Cover.FMinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (FMap1[Row][Col] - FMap1[HW + Row][Col] > Cover.FMaxDeltaHeight) or
    (FMap1[Row][Col] - FMap1[HW + Row][Col] < Cover.FMinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (FMap1[Row][Col] - FMap1[Row][Col - HH] > Cover.FMaxDeltaHeight) or
    (FMap1[Row][Col] - FMap1[Row][Col - HH] < Cover.FMinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (FMap1[Row][Col] - FMap1[Row][HH + Col] > Cover.FMaxDeltaHeight) or
    (FMap1[Row][Col] - FMap1[Row][Col + HH] < Cover.FMinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
end;

{ 0x7233B8 }
function TXMapGenerator.Sub_007233B8(MinRow, MaxRow, MinCol, MaxCol: Integer): Single;
var
  R0, R1, C0, C1, R, C: Integer;
begin
  Result := 3.4e38;
  R0 := Sub_004A6D18(MinRow, 0);
  R1 := Sub_004A6D10(MaxRow, FWidth - 1);
  C0 := Sub_004A6D18(MinCol, 0);
  C1 := Sub_004A6D10(MaxCol, FHeight - 1);
  for R := R0 to R1 do
    for C := C0 to C1 do
      if FMap1[R][C] < Result then
        Result := FMap1[R][C];
end;

{ 0x723748 (with the local 0x72344C: the pattern fits at the point) }
procedure TXMapGenerator.Sub_00723748(List: TXPatternCoverList);
var
  Ofs, PW, PH: Integer;
  L14: TXPlayer;
  L18, L1C, Cnt, L24, L28, X, Y, I: Integer;
  Found, Done, Saved: Boolean;
  L34, L38, L3C, L40, L44, L48: Single;
  It: TXPatternCover;
  T: TXPatternLocalZone;

  function Fits(W, H, PX, PY: Integer; Q: TXPatternCover): Boolean;   { 0x72344C }
  var
    X0, X1, Y0, Y1: Single;
  begin
    Result := False;
    if (W > FWidth) or (H > FHeight) then
      Exit;
    X0 := W div 2;
    Y0 := H div 2;
    X1 := FWidth - W div 2;
    Y1 := FHeight - H div 2;
    if X0 > X1 then
      Exit;
    if Y0 > Y1 then
      Exit;
    if not Sub_004A6B30(PX, X0, X1) then
      Exit;
    if not Sub_004A6B30(PY, Y0, Y1) then
      Exit;
    if Q.FOnMap and Q.FOnBorder then
    begin
      Result := True;
      Exit;
    end;
    if Q.FOnMap then
    begin
      if Q.FBorderIntersect then
        Result := Sub_004A6B30(PX, Ofs, Ofs + PW) and Sub_004A6B30(PY, Ofs, Ofs + PH)
      else
        Result := Sub_004A6B30(PX, Ofs + Q.FPattern.FWidth div 2, Ofs + PW - Q.FPattern.FWidth div 2) and
          Sub_004A6B30(PY, Ofs + Q.FPattern.FHeight div 2, Ofs + PH - Q.FPattern.FHeight div 2);
      Exit;
    end;
    if Q.FOnBorder then
      if not (Sub_004A6B30(PX, Ofs - W div 2, Ofs + PW + W div 2) and
        Sub_004A6B30(PY, Ofs - H div 2, Ofs + PH + H div 2)) then
        Result := True;
  end;

begin
  PW := Terr(Self).FD4;
  PH := Terr(Self).FD8;
  if FHasBorders then
    Ofs := Floor(Terr(Self).FE8.FBorderSize)
  else
    Ofs := 0;
  L14 := Proj(Self).FPlayers.Sub_0078F90C(FGlobalParams.FPatternPlayerName);
  while True do
  begin
    FProgress := Sub_004A6A5C((FBorderCount + FMapCount) / FTotalCount * 75) + 25;
    if Assigned(FOnProgress) then
      FOnProgress(Self);
    X := Sub_00728200(List.FCount);
    Found := False;
    if (List.Sub_00730944(X).FField4C < List.Sub_00730944(X).FField44) or
      (List.Sub_00730944(X).FField50 < List.Sub_00730944(X).FField48) then
      Found := True
    else
      for I := X to List.FCount + X - 1 do
        if (List.Sub_00730944(I mod List.FCount).FField4C < List.Sub_00730944(I mod List.FCount).FField44) or
          (List.Sub_00730944(I mod List.FCount).FField50 < List.Sub_00730944(I mod List.FCount).FField48) then
        begin
          Found := True;
          X := I mod List.FCount;
          Break;
        end;
    if not Found then
      Exit;
    It := List.Sub_00730944(X);
    if (It.FField4C >= It.FField44) and (It.FField50 >= It.FField48) then
      Continue;
    Done := False;
    Cnt := 0;
    Inc(It.FField4C);
    Inc(It.FField50);
    while not Done do
    begin
      X := Sub_00728200(FWidth);
      Y := Sub_00728200(FHeight);
      if It.FPattern.FObjectsOffset then
      begin
        L44 := Sub_007281BC;
        L48 := Sub_007281BC;
      end
      else
      begin
        L44 := 0;
        L48 := 0;
      end;
      if not ((Sub_00722B48(X, Y) and (It.FField4C <= It.FField44)) or
        (not Sub_00722B48(X, Y) and (It.FField50 <= It.FField48))) then
        Continue;
      if It.FRandomAngle then
        L34 := Sub_00728200(4) * Pi / 2
      else
        L34 := 0;
      if Sub_004A6A5C(2 * L34 / Pi) mod 2 = 0 then
      begin
        L24 := It.FPattern.FWidth;
        L28 := It.FPattern.FHeight;
      end
      else
      begin
        L24 := It.FPattern.FHeight;
        L28 := It.FPattern.FWidth;
      end;
      if not Fits(L24, L28, X, Y, It) then
        Continue;
      Sub_0071E200(X, Y, L18, L1C);
      if It.FLocalZones.FCount = 0 then
        L38 := It.FFrequency
      else
      begin
        T := It.FLocalZones.Sub_00730294(FLocalMap[L18][L1C].FName);
        if T <> nil then
          L38 := T.FFrequency
        else
          L38 := It.FFrequency;
      end;
      if L38 / CoverF54(It)^ <= Sub_007281BC then
        Continue;
      if FGlobalParams.FFailStandCount < Cnt then
        Break;
      Inc(Cnt);
      L3C := FMap1[X][Y] - FMinHeight;
      if It.FMinHeight >= L3C then
        Continue;
      if It.FMaxHeight <= L3C then
        Continue;
      if Sub_007231B8(X, Y, It) then
        Continue;
      if not Sub_007226C8(X - It.FPattern.FWidth div 2, X + It.FPattern.FWidth div 2,
        Y - It.FPattern.FHeight div 2, Y + It.FPattern.FHeight div 2, It.FMinAngle, It.FMaxAngle) then
        Continue;
      if not Sub_007227EC(X, Y, It.FPattern, It.FNoIntersect, L34) then
        Continue;
      if It.FNoObjectsOnBorder and not Sub_00722B48(X, Y) then
      begin
        Saved := It.FPattern.FGameObjectsStand;
        It.FPattern.FGameObjectsStand := False;
        if It.FObjectAngleEnabled then
          It.FPattern.Sub_00755F30(L14, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34,
            It.FMinObjectAngle, It.FMaxObjectAngle, False)
        else
          It.FPattern.Sub_0075C228(L14, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34, False);
        It.FPattern.FGameObjectsStand := Saved;
      end
      else
      begin
        if It.FObjectAngleEnabled then
          It.FPattern.Sub_00755F30(L14, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34,
            It.FMinObjectAngle, It.FMaxObjectAngle, False)
        else
          It.FPattern.Sub_0075C228(L14, X - Ofs - 1 - PW div 2 + L44, Y - Ofs - 1 - PH div 2 + L48, L34, False);
        L40 := Sub_007233B8(X - It.FPattern.FWidth div 2, X + It.FPattern.FWidth div 2,
          Y - It.FPattern.FHeight div 2, Y + It.FPattern.FHeight div 2);
        if not Sub_00722B48(X, Y) and It.FPattern.FGameObjectsStand and (It.FPattern.Sub_0075C370 = 1) then
          L14.Sub_0078E3E8(L14.Sub_0078EDEC - 1).Position.Sub_00890D34(1, L40);
      end;
      if Sub_00722B48(X, Y) then
        It.FField50 := Sub_004A6D18(It.FField50 - 1, 0)
      else
        It.FField4C := Sub_004A6D18(It.FField4C - 1, 0);
      Sub_007229AC(X, Y, It.FPattern, It.FNoIntersect, L34);
      Done := True;
      if Sub_00722B48(X, Y) then
        Inc(FMapCount)
      else
        Inc(FBorderCount);
    end;
  end;
end;

{ 0x723E48 }
procedure TXMapGenerator.Sub_00723E48;
var
  Z, J, K, I, A, B: Integer;
  G: TXTerrainLocalParamsItem;
  W, SumA, SumB, Q: Single;
  Mode: Byte;
  C: TXPatternCover;
  T: TXPatternLocalZone;
  L: TXPatternCoverList;
begin
  debug.Sub_008CE498('Adding patterns');
  if (FMapCoverCollection.Sub_007313E8 <> nil) and
    (FMapCoverCollection.Sub_007313E8.FPatternCoverList.FCount <> 0) then
  begin
    Mode := SeasonOf(Self);
    A := Terr(Self).FD4;
    B := Terr(Self).FD8;
    if FHasBorders then
      Z := Floor(Terr(Self).FE8.FBorderSize)
    else
      Z := 0;
    if FGlobalParams.FDefaultMapSize > 0 then
    begin
      FMapFactor := A * B / Sqr(FGlobalParams.FDefaultMapSize);
      FBorderFactor := ((2 * Z + A) * (2 * Z + B) - A * B) / (Sqr(FGlobalParams.FDefaultMapSize) * 8);
    end
    else
    begin
      FMapFactor := 1;
      FBorderFactor := 1;
    end;
    L := FMapCoverCollection.Sub_007313E8.FPatternCoverList;
    for K := 0 to FMapCoverCollection.Sub_007313E8.FPatternCoverList.FCount - 1 do
    begin
      FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K).FField4C := 0;
      FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K).FField50 := 0;
    end;
    for K := 0 to FMapCoverCollection.Sub_007313E8.FPatternCoverList.FCount - 1 do
    begin
      C := FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K);
      FProgress := Sub_004A6A5C(K / FMapCoverCollection.Sub_007313E8.FPatternCoverList.FCount * 25);
      if Assigned(FOnProgress) then
        FOnProgress(Self);
      C.FField4C := 0;
      C.FField50 := 0;
      C.FField44 := 0;
      C.FField48 := 0;
      if C.FPattern <> nil then
        if (((Mode = 0) and C.FPattern.FSummer) or ((Mode = 1) and C.FPattern.FAutumn) or
          ((Mode = 2) and C.FPattern.FWinter) or ((Mode = 3) and C.FPattern.FSpring)) and
          (not C.FOnBorder or C.FOnMap or (Z <> 0)) then
        begin
          SumA := 0;
          SumB := 0;
          CoverF54(C)^ := 0;
          Q := FGlobalParams.FFrequencyFactor / FMapCoverCollection.Sub_007313E8.FPatternCoverList.FCount;
          if C.FOnMap and C.FOnBorder then
          begin
            if FHasBorders then
            begin
              for I := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
                for J := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
                begin
                  G := FLocalMap[I][J];
                  T := C.FLocalZones.Sub_00730294(G.FName);
                  if T <> nil then
                    W := T.FFrequency
                  else
                    W := C.FFrequency;
                  if (W > 0) and Sub_00722D04(FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K), I, J) then
                  begin
                    if Sub_00722C5C(I, J) then
                      SumA := SumA + Q * W * FWidth * FHeight / Sqr(FGlobalParams.FCellsResolution * 3)
                    else
                      SumB := SumB + Q * W * FWidth * FHeight / Sqr(FGlobalParams.FCellsResolution * 3);
                    if W > CoverF54(C)^ then
                      CoverF54(C)^ := W;
                  end;
                end;
            end
            else
            begin
              for I := FGlobalParams.FCellsResolution to FGlobalParams.FCellsResolution * 2 - 1 do
                for J := FGlobalParams.FCellsResolution to FGlobalParams.FCellsResolution * 2 - 1 do
                begin
                  G := FLocalMap[I][J];
                  T := C.FLocalZones.Sub_00730294(G.FName);
                  if T <> nil then
                    W := T.FFrequency
                  else
                    W := C.FFrequency;
                  if (W > 0) and Sub_00722D04(FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K), I, J) then
                  begin
                    SumA := KeepExt(SumA) + KeepExt(Terr(Self).FD4) * (Q * W) * Terr(Self).FD8 / Sqr(FGlobalParams.FCellsResolution);
                    if W > CoverF54(C)^ then
                      CoverF54(C)^ := W;
                  end;
                end;
            end;
          end
          else if C.FOnMap and not C.FOnBorder then
          begin
            for I := FGlobalParams.FCellsResolution to FGlobalParams.FCellsResolution * 2 - 1 do
              for J := FGlobalParams.FCellsResolution to FGlobalParams.FCellsResolution * 2 - 1 do
              begin
                if C.FLocalZones.FCount = 0 then
                  W := C.FFrequency
                else
                begin
                  G := FLocalMap[I][J];
                  T := C.FLocalZones.Sub_00730294(G.FName);
                  if T <> nil then
                    W := T.FFrequency
                  else
                    W := C.FFrequency;
                end;
                if (W > 0) and Sub_00722D04(FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K), I, J) then
                begin
                  SumA := KeepExt(SumA) + KeepExt(Terr(Self).FD4) * (Q * W) * Terr(Self).FD8 / Sqr(FGlobalParams.FCellsResolution);
                  if W > CoverF54(C)^ then
                    CoverF54(C)^ := W;
                end;
              end;
          end
          else if not C.FOnMap and C.FOnBorder and (Z > 0) then
          begin
            for I := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
              for J := 0 to FGlobalParams.FCellsResolution * 3 - 1 do
                if not Sub_004A6B30(I, FGlobalParams.FCellsResolution, FGlobalParams.FCellsResolution * 2 - 1) or
                  not Sub_004A6B30(J, FGlobalParams.FCellsResolution, FGlobalParams.FCellsResolution * 2 - 1) then
                begin
                  if C.FLocalZones.FCount = 0 then
                    W := C.FFrequency
                  else
                  begin
                    G := FLocalMap[I][J];
                    T := C.FLocalZones.Sub_00730294(G.FName);
                    if T <> nil then
                      W := T.FFrequency
                    else
                      W := C.FFrequency;
                  end;
                  if (W > 0) and Sub_00722D04(FMapCoverCollection.Sub_007313E8.FPatternCoverList.Sub_00730944(K), I, J) then
                  begin
                    SumB := SumB + Q * W * FWidth * FHeight / Sqr(FGlobalParams.FCellsResolution * 3);
                    if W > CoverF54(C)^ then
                      CoverF54(C)^ := W;
                  end;
                end;
          end;
          if C.FMaxMapCount * FMapFactor < SumA then
            SumA := C.FMaxMapCount * FMapFactor;
          if C.FMaxBorderCount * FBorderFactor < SumB then
            SumB := C.FMaxBorderCount * FBorderFactor;
          C.FField44 := Floor(SumA);
          if Sub_004A69FC(SumA) > Sub_007281BC then
            Inc(C.FField44);
          C.FField48 := Floor(SumB);
          if Sub_004A69FC(SumB) > Sub_007281BC then
            Inc(C.FField48);
        end;
    end;
    FMapCount := 0;
    FBorderCount := 0;
    FTotalCount := 0;
    FPatternCover.Clear;
    with FMapCoverCollection.Sub_007313E8.FPatternCoverList do
      for I := 0 to FCount - 1 do
      begin
        if not Sub_00730944(I).FLastStand then
          FPatternCover.Sub_0089DD90(Sub_00730944(I));
        FTotalCount := FTotalCount + Sub_00730944(I).FField44 + Sub_00730944(I).FField48;
      end;
    if FPatternCover.FCount > 0 then
      Sub_00723748(FPatternCover);
    FPatternCover.Clear;
    with FMapCoverCollection.Sub_007313E8.FPatternCoverList do
      for I := 0 to FCount - 1 do
        if Sub_00730944(I).FLastStand then
          FPatternCover.Sub_0089DD90(Sub_00730944(I));
    if FPatternCover.FCount > 0 then
      Sub_00723748(FPatternCover);
    FPatternCover.Clear;
    FProgress := 100;
    if Assigned(FOnProgress) then
      FOnProgress(Self);
  end;
end;

{ 0x72479C }
procedure TXMapGenerator.Sub_0072479C;
var
  Limit, Acc, Sum: Single;
  B: Byte;
  I, N: Integer;
  Z: TXClimaticZoneItem;
begin
  Z := FMapCoverCollection.Sub_007313E8;
  B := SeasonOf(Self);
  N := Z.FLightPatterns[B].FCount;
  if N = 0 then
    Exit;
  Sum := 0;
  for I := 0 to N - 1 do
    Sum := Z.FLightPatterns[B].Sub_00730FE4(I).FFrequency + Sum;
  Limit := Sub_007281BC * Sum;
  Acc := 0;
  { the loop index is read after the loop: Count when no item reached the limit }
  N := Z.FLightPatterns[B].FCount;
  I := 0;
  while I < N do
  begin
    Acc := Z.FLightPatterns[B].Sub_00730FE4(I).FFrequency + Acc;
    if Acc >= Limit then
      Break;
    Inc(I);
  end;
  if (I > -1) and (I < Z.FLightPatterns[B].FCount) then
    Proj(Self).FResource.FLightPatternsLibrary.Sub_007E9F78(Z.FLightPatterns[B].Sub_00730FE4(I).FID);
end;

{ 0x72489C }
procedure TXMapGenerator.Sub_0072489C(A, B: Single);
var
  W, H, R: Integer;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  R := Floor(Terr(Self).FE8.FBorderSize);
  PortMarkMask(FMask3, Floor(A) + R + W div 2, Floor(B) + R + H div 2);  { PORT: see PortInMask }
  PortMarkMask(FMask2, Floor(A) + R + W div 2, Floor(B) + R + H div 2);
end;

{ 0x72497C }
function Sub_0072497C(X: Single): Single;
begin
  if X < 0 then
    Result := -1
  else
    Result := 1;
end;

{ 0x7249AC }
procedure TXMapGenerator.Sub_007249AC(R: Integer; X0, Z0, X1, Z1: Single);
var
  O1, O2, O3, C1, C2, C3: record X, Z: Single; end;
  S, SX, SZ: Single;
  CX, CZ, W, H, K, I, J: Integer;
  P, Best, Cur, Step, Dir, Start, Goal: TAffineVector;
  B: Boolean;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  K := Floor(Terr(Self).FE8.FBorderSize);
  Sub_004A2144(Start, X0, 0, Z0);
  Sub_004A2144(Goal, X1, 0, Z1);
  Dir := Sub_004A3308(Sub_004A2504(Goal, Start));
  Cur := Start;
  Best := Start;
  Step := Sub_004A368C(Dir, 0.05);
  SX := Sub_0072497C(Dir[0]);
  SZ := Sub_0072497C(Dir[2]);
  O1.X := -SX * 0.5;
  O1.Z := 0.5 * SZ;
  O2.X := 0.5 * SX;
  O2.Z := 0.5 * SZ;
  O3.X := 0.5 * SX;
  O3.Z := -SZ * 0.5;
  while Sub_004A3910(Best, Start) < Sub_004A3910(Goal, Start) do
  begin
    P := Cur;
    S := Cur[0];
    if Abs(Sub_004A6A5C(S) - S) < 1e-6 then
      if Dir[0] < 0 then
        P[0] := P[0] - 0.05
      else
        P[0] := P[0] + 0.05;
    S := Cur[2];
    if Abs(Sub_004A6A5C(S) - S) < 1e-6 then
      if Dir[2] < 0 then
        P[2] := P[2] - 0.05
      else
        P[2] := P[2] + 0.05;
    C1.X := P[0] + O1.X;
    C1.Z := P[2] + O1.Z;
    C2.X := P[0] + O2.X;
    C2.Z := P[2] + O2.Z;
    C3.X := P[0] + O3.X;
    C3.Z := P[2] + O3.Z;
    B := not Sub_0050E43C(Best[0], Best[2], C1.X, C1.Z, C2.X, C2.Z, Start[0], Start[2], Goal[0], Goal[2]);
    if Sub_0050E43C(P[0], P[2], C2.X, C2.Z, C3.X, C3.Z, Start[0], Start[2], Goal[0], Goal[2]) then
      if B or (Sub_004A3988(P, Start) < Sub_004A3988(Best, Start)) then
        Best := P;
    Cur := Sub_004A2338(Best, Step);
    CX := Floor(Cur[0]) + W div 2;
    CZ := Floor(Cur[2]) + H div 2;
    for I := CX - R to CX + R do
      for J := CZ - R to CZ + R do
        if Sqr(I - CX) + Sqr(J - CZ) <= Sqr(R) then
        begin
          PortMarkMask(FMask3, K + I, K + J);  { PORT: see PortInMask }
          PortMarkMask(FMask2, K + I, K + J);
        end;
  end;
end;

{ 0x724E48 }
function TXMapGenerator.Sub_00724E48(B: TBitmap; X, Y: Integer): Integer;
var
  XI, YI: Integer;
begin
  XI := Floor(B.Width div 2 + X / FCastleGenerator.FField30);
  YI := Floor(B.Height div 2 + Y / FCastleGenerator.FField30);
  if Sub_004A6B30(XI, 0, B.Width - 1) and Sub_004A6B30(YI, 0, B.Height - 1) then
    Result := B.Canvas.Pixels[XI, YI]
  else
    Result := $FFFFFF;
end;

{ 0x724F30 }
function TXMapGenerator.Sub_00724F30(L: TXPatternFreqs): TXPattern;
var
  R, S: Single;
  I, N: Integer;
begin
  if L.FCount = 0 then
  begin
    Result := nil;
    Exit;
  end;
  S := 0;
  for I := 0 to L.FCount - 1 do
    S := S + L.Sub_005777D0(I).FField0C;
  if S = 0 then
  begin
    Result := TXPattern(L.Sub_005777D0(0).FField08);
    Exit;
  end;
  R := Sub_007281BC * S;
  S := 0;
  { the loop index is read after the loop: Count when the sum never passed R }
  N := L.FCount;
  I := 0;
  while I < N do
  begin
    S := S + L.Sub_005777D0(I).FField0C;
    if S > R then
      Break;
    Inc(I);
  end;
  Result := TXPattern(L.Sub_005777D0(I).FField08);
end;

{ 0x724FEC }
procedure TXMapGenerator.Sub_00724FEC;
var
  I, J, X, Z, W, H, OX, OZ, K, X0, Z0, X1, Z1: Integer;
  Scale, Angle: Single;
  Obj: TXPattern;
  CG: TXCastleGenerator;
begin
  debug.Sub_008CE498('Adding castle patterns');
  OX := Floor(FPoints.Sub_004A9D98(0)[0]);
  OZ := Floor(FPoints.Sub_004A9D98(0)[2]);
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  if FHasBorders then
    K := Floor(Terr(Self).FE8.FBorderSize)
  else
    K := 0;
  CG := FCastleGenerator;
  Scale := CG.FField30;
  for I := 0 to CG.FField74.FCount - 1 do
    if CG.FField74.Sub_005DFC98(I).FField04.FCount > 0 then
    begin
      Obj := Sub_00724F30(CG.FField74.Sub_005DFC98(I).FField04);
      if Obj <> nil then
      begin
        X := Sub_004A6A5C(CG.FField74.Sub_005DFC98(I).FField08 * Scale) + OX;
        Z := Sub_004A6A5C(CG.FField74.Sub_005DFC98(I).FField0C * Scale) + OZ;
        Angle := Sub_00728200(4) * Pi / 2;
        if Sub_007227EC(X + K + W div 2, K + Z + H div 2, Obj, True, Angle) then
        begin
          Obj.Sub_0075C228(FCastlePatternsPlayer, X, Z, Angle, False);
          Sub_007229AC(X + K + W div 2, K + Z + H div 2, Obj, True, Angle);
        end;
      end;
    end;
  for I := 0 to CG.FField6C - 1 do
    for J := 0 to CG.FField70 - 1 do
      if CG.Sub_0072AD84(I, J) then
      begin
        Obj := Sub_00724F30(CG.FFieldB4.FPatternList.FPatternFreqs);
        if Obj <> nil then
        begin
          Angle := CG.Sub_0072D314(4) * Pi / 2;
          X0 := Sub_004A6A5C((I - (CG.FField6C + 1) / 2) * Scale) + OX;
          Z0 := Sub_004A6A5C((J - (CG.FField70 + 1) / 2) * Scale) + OZ;
          X1 := Sub_004A6A5C((I + 1 - (CG.FField6C + 1) / 2) * Scale) + OX;
          Z1 := Sub_004A6A5C((J + 1 - (CG.FField70 + 1) / 2) * Scale) + OZ;
          for X := X0 to X1 do
            for Z := Z0 to Z1 do
              if Sub_007227EC(X + K + W div 2, K + Z + H div 2, Obj, True, Angle) then
              begin
                Obj.Sub_0075C228(FCastlePatternsPlayer, X, Z, Angle, False);
                Sub_007229AC(X + K + W div 2, K + Z + H div 2, Obj, True, Angle);
              end;
        end;
      end;
end;

{ 0x7254AC }
procedure TXMapGenerator.Sub_007254AC;
var
  J, StartIdx, L10, W, H, I, K, N, MW, MH: Integer;
  Obj: TAffineVectorList;
  List: TXDecalTrackNodeList;
  V, VA, VB: TAffineVector;
  DM: TXDecalSetManager;
begin
  debug.Sub_008CE498('Adding castle roads');
  if FCastleGenerator.FField94 <> nil then
  begin
    W := Floor(FPoints.Sub_004A9D98(0)[0]);
    H := Floor(FPoints.Sub_004A9D98(0)[2]);
    Obj := TAffineVectorList.Create;
    StartIdx := Proj(Self).GetDecalManager.GetCount;
    List := FCastleGenerator.FField98;
    for I := 0 to List.FCount - 1 do
    begin
      List.Sub_007E60FC(I).F68 := 0;
      List.Sub_007E60FC(I).F6C := 0;
    end;
    List := FCastleGenerator.FField98;
    for I := 0 to List.FCount - 1 do
      for K := I + 1 to List.FCount - 1 do
        if List.Sub_007E60FC(I).FNeighbours.IndexOf(List.Sub_007E60FC(K)) > -1 then
        begin
          Obj.Sub_004A96C4;
          VA := Sub_004A2338(List.Sub_007E60FC(I).FPosition, Sub_004A2144(W, 0, H));
          VB := Sub_004A2338(List.Sub_007E60FC(K).FPosition, Sub_004A2144(W, 0, H));
          Obj.Sub_004A9C10(VA);
          Obj.Sub_004A9C10(VB);
          DM := TXDecalSetManager(GetDecalSetManager);
          DM.Sub_00808580(FCastleGenerator.FField94.FField04, Obj, nil, nil, False, False);
          for J := 0 to TXDecalSetManager(GetDecalSetManager).FDecalList.FCount - 1 do
          begin
            if (List.Sub_007E60FC(I).F68 = 0) or (List.Sub_007E60FC(I).F6C = 0) then
              if Sub_004A3910(VA, Obj.Sub_004A9D98(J)) < 1e-6 then
              begin
                DM := TXDecalSetManager(GetDecalSetManager);
                List.Sub_007E60FC(I).F70 := DM.FSwitchedList.Sub_004AA618(J) <> 0;
                { PORT: F68/F6C hold objects in the game (XTrackNode declares Integer, see needs.json) }
                List.Sub_007E60FC(I).F68 := LongInt(PtrInt(DM.FDecalList.Sub_0089DF30(J)));
                List.Sub_007E60FC(I).F6C := LongInt(PtrInt(DM.FDecalInfoList.Sub_0089DF30(J)));
              end;
            if (List.Sub_007E60FC(K).F68 = 0) or (List.Sub_007E60FC(K).F6C = 0) then
              if Sub_004A3910(VB, Obj.Sub_004A9D98(J)) < 1e-6 then
              begin
                DM := TXDecalSetManager(GetDecalSetManager);
                List.Sub_007E60FC(K).F70 := DM.FSwitchedList.Sub_004AA618(J) <> 0;
                if J = 0 then
                  List.Sub_007E60FC(K).F70 := not List.Sub_007E60FC(K).F70;
                List.Sub_007E60FC(K).F68 := LongInt(PtrInt(DM.FDecalList.Sub_0089DF30(J)));
                List.Sub_007E60FC(K).F6C := LongInt(PtrInt(DM.FDecalInfoList.Sub_0089DF30(J)));
              end;
          end;
        end;
    N := Proj(Self).GetDecalManager.GetCount;
    MW := Terr(Self).FD4;
    MH := Terr(Self).FD8;
    if FHasBorders then
      L10 := Floor(Terr(Self).FE8.FBorderSize)
    else
      L10 := 0;
    for I := StartIdx to N - 1 do
    begin
      V := Proj(Self).GetDecalManager.Sub_0080C858(I).Position.Sub_00890D28;
      if Sub_004A6B30(Floor(V[0]) + MW div 2, 0, MW - 1) then
        if Sub_004A6B30(Floor(V[2]) + MH div 2, 0, MH - 1) then
        begin
          FMask3[Floor(V[0]) + L10 + MW div 2][Floor(V[2]) + L10 + MH div 2] := True;
          FMask2[Floor(V[0]) + L10 + MW div 2][Floor(V[2]) + L10 + MH div 2] := True;
        end;
    end;
    Obj.Destroy;
  end;
end;

{ 0x725A68 }
procedure TXMapGenerator.Sub_00725A68;
var
  I, R, CX, CY, W, H, Off, X, Y: Integer;
  S: AnsiString;
  L: TXCastleItem;
  Obj: TXCastleBlock;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  if FHasBorders then
    Off := Floor(Terr(Self).FE8.FBorderSize)
  else
    Off := 0;
  L := Proj(Self).FWallConstructor.FCurrentCastle;
  for I := 0 to L.MainWallBlocks.Count - 1 do
  begin
    S := L.Sub_0074A008(I).Name;
    Obj := FCastleGenerator.FFieldB4.FCastleColorMap.FCastleBlockSetList.Sub_00729A74(S);
    CX := Sub_004A6A5C(L.Sub_0074A008(I).FPosition[0]);
    CY := Sub_004A6A5C(L.Sub_0074A008(I).FPosition[2]);
    R := Obj.FField40;
    for X := CX - R to CX + R do
      for Y := CY - R to CY + R do
        if Sqr(X - CX) + Sqr(Y - CY) <= Sqr(R) then
        begin
          PortMarkMask(FMask3, Off + X + W div 2, Off + Y + H div 2);  { PORT: see PortInMask }
          PortMarkMask(FMask2, Off + X + W div 2, Off + Y + H div 2);
        end;
  end;
end;

{ 0x725C60 }
procedure TXMapGenerator.Sub_00725C60;
var
  PX, PY, Sum, WSum, Dist, Alpha, Base, Cur: Single;
  I, J, W, H, K: Integer;
  O: TXCastleGenerator;
begin
  O := FCastleGenerator;
  O.Sub_0072D200;
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  Base := O.FFieldB8.FPlateauHeight;
  for I := -W div 2 to W div 2 do
    for J := -H div 2 to H div 2 do
    begin
      Alpha := (255 - (Sub_00724E48(O.FField60, I, J) mod $10000) div $100) / (255 - O.FFieldB8.FGreen);
      WSum := 0;
      Sum := 0;
      for K := 0 to O.FField58.FCount - 1 do
        if O.FField58.Sub_005DFBF8(K).FField34 then
        begin
          PX := FPoints.Sub_004A9D98(0)[0] + KeepExt(O.FField58.Sub_005DFBF8(K).FBMPPosX) * O.FField30;
          PY := FPoints.Sub_004A9D98(0)[2] + KeepExt(O.FField58.Sub_005DFBF8(K).FBMPPosY) * O.FField30;
          Dist := Sqrt(Sqr(PX - I) + Sqr(PY - J));
          WSum := WSum + D7Power(1 / Dist, FGlobalParams.FCastlePlateauFactor);
          Sum := Sum + O.FField58.Sub_005DFBF8(K).FField20.FPosition[1] *
            D7Power(1 / Dist, FGlobalParams.FCastlePlateauFactor);
        end;
      if WSum > 0 then
        Sum := Sum / WSum;
      Cur := Terr(Self).FC8.Sub_0082EDCC(W div 2 + I, H div 2 - J);
      Terr(Self).FC8.Sub_0082EE04(W div 2 + I, H div 2 - J, (Sum + Base) * Alpha + (1 - Alpha) * Cur);
    end;
end;

{ 0x725F28 }
procedure TXMapGenerator.Sub_00725F28;
var
  T0, T1: TXCastleBlock;
  S4, D: Single;
  I, J: Integer;
  Done: Boolean;
  A, B: TXSchemeTower;
  G: TXWallConstructor;
  PA, PB: TXMainWallBlockItem;
begin
  Done := True;
  while Done do
  begin
    Done := False;
    for I := 0 to FCastleGenerator.FField58.FCount - 1 do
      if not Done then
        for J := I + 1 to FCastleGenerator.FField58.FCount - 1 do
        begin
          A := FCastleGenerator.FField58.Sub_005DFBF8(I);
          B := FCastleGenerator.FField58.Sub_005DFBF8(J);
          if (A.FField38.Sub_0089DF38(B) > -1) or (B.FField38.Sub_0089DF38(A) > -1) then
          begin
            G := Proj(Self).FWallConstructor;
            PA := G.FCurrentCastle.Sub_0074A008(I);
            PB := G.FCurrentCastle.Sub_0074A008(J);
            if (PA <> nil) and (PB <> nil) then
            begin
              T0 := FCastleGenerator.FFieldB4.FCastleColorMap.FCastleBlockSetList.Sub_00729A74(PA.Name);
              T1 := FCastleGenerator.FFieldB4.FCastleColorMap.FCastleBlockSetList.Sub_00729A74(PB.Name);
              D := Sub_004A6B7C(T0.FField1C, T1.FField1C);
              if Abs(PA.FPosition[1] - PB.FPosition[1]) > 1e-6 + D then
              begin
                if PA.FPosition[1] > PB.FPosition[1] then
                begin
                  S4 := PB.FPosition[1] + D;
                  PA.FPosition := Sub_004A2144(PA.FPosition[0], S4, PA.FPosition[2]);
                end
                else
                begin
                  S4 := PA.FPosition[1] + D;
                  PB.FPosition := Sub_004A2144(PB.FPosition[0], S4, PB.FPosition[2]);
                end;
                Done := True;
                Break;
              end;
            end;
          end;
        end;
  end;
end;

{ 0x726108 }
procedure TXMapGenerator.Sub_00726108;
var
  L: TXCastleItem;
  I: Integer;
  H: Single;
begin
  L := Proj(Self).FWallConstructor.FCurrentCastle;
  for I := 0 to L.MainWallBlocks.Count - 1 do
  begin
    H := Terr(Self).Sub_0080FFE0(L.Sub_0074A008(I).FPosition[0], -L.Sub_0074A008(I).FPosition[2]);
    L.Sub_0074A008(I).FPosition := Sub_004A2144(L.Sub_0074A008(I).FPosition[0], H, L.Sub_0074A008(I).FPosition[2]);
  end;
end;

{ 0x7261B0 }
procedure TXMapGenerator.Sub_007261B0;
var
  L: TXCastleItem;
  N, I: Integer;
begin
  L := Proj(Self).FWallConstructor.FCurrentCastle;
  N := L.MainWallBlocks.Count;
  for I := 0 to N - 1 do
    if Ord(L.Sub_0074A008(I).BlockType) <> 0 then
      Sub_00726F04(L.Sub_0074A008(I).FPosition[0], L.Sub_0074A008(I).FPosition[2], L.Sub_0074A008(I).FPosition[1]);
end;

{ 0x726218 }
procedure TXMapGenerator.Sub_00726218;
var
  A, B: TXSchemeTower;
  V1, V2: TAffineVector;
  I, J: Integer;
begin
  for I := 0 to FCastleGenerator.FField58.FCount - 1 do
    for J := I + 1 to FCastleGenerator.FField58.FCount - 1 do
    begin
      A := FCastleGenerator.FField58.Sub_005DFBF8(I);
      B := FCastleGenerator.FField58.Sub_005DFBF8(J);
      if FCastleGenerator.Sub_0072C250(A, B) then
      begin
        with Proj(Self).FWallConstructor do
        begin
          V1 := FCurrentCastle.Sub_0074A008(I).FPosition;
          V2 := FCurrentCastle.Sub_0074A008(J).FPosition;
        end;
        Sub_007249AC(FCastleGenerator.FField34, V1[0], V1[2], V2[0], V2[2]);
      end;
    end;
end;

{ 0x726310 }
procedure TXMapGenerator.Sub_00726310;
var
  I, X, Y, R: Integer;
  O: TXWallConstructor;
  P: TAffineVector;
  Blk: TXMainWallBlockItem;
begin
  R := FCastleGenerator.FField38;
  O := Proj(Self).FWallConstructor;
  for I := 0 to O.FCurrentCastle.MainWallBlocks.Count - 1 do
  begin
    Blk := O.FCurrentCastle.Sub_0074A008(I);
    P := Blk.FPosition;
    if Ord(Blk.BlockType) = 2 then
      for X := Floor(P[0] - R) to Floor(P[0] + R) do
        for Y := Floor(P[2] - R) to Floor(P[2] + R) do
          if Sqr(X - P[0]) + Sqr(Y - P[2]) <= Sqr(R) then
            Sub_0072489C(X, Y);
  end;
end;

{ 0x726488 }
procedure TXMapGenerator.Sub_00726488;
var
  I, K, W, H: Integer;
  L4, Tw: TXSchemeTower;
  L8, LC: TXMainWallBlockItem;
  L10: TXBlockVariationItem;
  L14: TXBlockVariationItem;
  L18: AnsiString;
  L20, L24: Single;
  L30: TXGameObject;
  L31: Boolean;
  O: TXWallConstructor;
  C: TXCastleItem;
  V48: TAffineVector;
  CG: TXCastleGenerator;
begin
  if FPoints.FCount <> 0 then
  begin
    CG := FCastleGenerator;
    if CG.FFieldB4 = nil then
    begin
      debug.Sub_008CE498('Unknown castle type');
      Exit;
    end;
    if CG.FFieldB8 = nil then
    begin
      debug.Sub_008CE498('Unknown castle scheme');
      Exit;
    end;
    W := Floor(FPoints.Sub_004A9D98(0)[0]);
    H := Floor(FPoints.Sub_004A9D98(0)[2]);
    debug.Sub_008CE498('castle type: ' + CG.FFieldB4.FName);
    debug.Sub_008CE498('castle scheme: ' + CG.FFieldB8.FFileName);
    debug.Sub_008CE498('Recognizing castle scheme');
    CG.Sub_0072C0C4;
    O := Proj(Self).FWallConstructor;
    L18 := CG.FField9C;
    C := O.Sub_007452D0(L18);
    C.playername := 'castle';
    O := Proj(Self).FWallConstructor;
    for I := 0 to CG.FField58.FCount - 1 do
    begin
      L8 := CG.FField58.Sub_005DFBF8(I).FField20;
      L10 := CG.FField58.Sub_005DFBF8(I).FField24;
      O.Member1198 := L8;
      O.Member0398 := Sub_004A2144(3.4e38, 3.4e38, 3.4e38);
      O.Member1047 := Sub_004A2144(3.4e38, 3.4e38, 3.4e38);
      L20 := CG.FField58.Sub_005DFBF8(I).FBMPPosX * CG.FField30;
      L24 := CG.FField58.Sub_005DFBF8(I).FBMPPosY * CG.FField30;
      O.Sub_007464A4(L10, False, W + L20, H + L24);
      CG.FField58.Sub_005DFBF8(I).FField20 := O.FCurrentCastle.Sub_0074A008(O.FCurrentCastle.MainWallBlocks.Count - 1);
      Sub_0072489C(W + L20, H + L24);
    end;
    debug.Sub_008CE498('Modify tower positions');
    Sub_00725F28;
    Sub_00725C60;
    Sub_00726218;
    Sub_00726310;
    Sub_00724FEC;
    Sub_00726108;
    Sub_00725F28;
    Sub_007261B0;
    debug.Sub_008CE498('Adding walls');
    for I := 0 to CG.FField58.FCount - 1 do
      for K := I + 1 to CG.FField58.FCount - 1 do
      begin
        Tw := CG.FField58.Sub_005DFBF8(I);
        L4 := CG.FField58.Sub_005DFBF8(K);
        if CG.Sub_0072C250(Tw, L4) then
        begin
          O := Proj(Self).FWallConstructor;
          L8 := O.FCurrentCastle.Sub_0074A008(I);
          LC := O.FCurrentCastle.Sub_0074A008(K);
          O.Member1047 := L8.FPosition;
          O.Member1265 := CG.FField5C.FField20;
          L14 := CG.FField5C.FField24;
          O.Sub_007464E0(L8, LC, O.Member1265);
          O.Sub_007468C4(O.FCurrentCastle.Sub_0074A214, L14);
          L30 := O.Sub_00745584(O.FCurrentCastle.Sub_0074A214);
          V48 := Sub_004A215C(L30.Sub_004CA3B8);
          Sub_004A359C(V48);
          L31 := False;
          if Sub_004A29D0(V48, CG.FField5C.FField28) < 0 then
          begin
            O.Sub_00746994(O.FCurrentCastle.Sub_0074A214);
            L31 := True;
          end;
          if Ord(L8.BlockType) = 2 then
          begin
            L30 := O.Sub_00745584(L8);
            V48 := Sub_004A2504(L8.FPosition, LC.FPosition);
            V48[1] := 0;
            Sub_004A328C(V48);
            Sub_004A3B9C(V48, Pi / 2);
            if L31 then
              Sub_004A3B9C(V48, Pi);
            L30.Sub_004CA3D4(Sub_004A21C8(V48, 0));
          end;
          if Ord(LC.BlockType) = 2 then
          begin
            L30 := O.Sub_00745584(LC);
            V48 := Sub_004A2504(LC.FPosition, L8.FPosition);
            Sub_004A328C(V48);
            Sub_004A3B9C(V48, Pi / 2);
            if L31 then
              Sub_004A3B9C(V48, Pi);
            L30.Sub_004CA3D4(Sub_004A21C8(V48, 0));
          end;
        end;
      end;
    Sub_007254AC;
    Sub_00725A68;
  end;
end;

{ 0x726AE8 }
procedure TXMapGenerator.Sub_00726AE8(PX, PY, N: Integer; R: Single);
var
  I, Off, W, H, CX, CY, K, J: Integer;
  V: Single;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  Off := Floor(Terr(Self).FE8.FBorderSize);
  CX := PX + W div 2;
  CY := -PY + H div 2;
  for K := 0 to N - 1 do
    for I := CX - Floor(R) to Floor(R) + CX do
      for J := CY - Floor(R) to CY + Floor(R) do
        { PORT: the original (0x726AE8) reads FMask1 before it tests the cell against the terrain, also for cells
          before or behind the mask; such a cell fails the test anyway, so the port skips the read. }
        if PortInMask(FMask1, Off + I, Off + J) and FMask1[Off + I][Off + J] and
          (Sqr(I - CX) + Sqr(J - CY) < Sqr(R)) then
          if Sub_004A6B30(I, 1, W - 1) then
            if Sub_004A6B30(J, 1, H - 1) then
              with Terr(Self).FC8 do
              begin
                V := (KeepExt(Sub_0082EDCC(I, J)) + Sub_0082EDCC(I - 1, J) + Sub_0082EDCC(I + 1, J) + Sub_0082EDCC(I, J - 1) +
                  Sub_0082EDCC(I, J + 1)) / 5;
                Sub_0082EE04(I, J, V);
              end;
end;

{ 0x726D2C }
procedure TXMapGenerator.Sub_00726D2C(X, Z, R, V: Single);
var
  W, H, X0, Y0, X1, Y1, I, J: Integer;
  A, B, C, D: Single;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  A := X - R + W div 2;
  B := X + R + W div 2;
  C := -Z - R + H div 2;
  D := -Z + R + H div 2;
  X0 := Floor(A);
  Y0 := Floor(C);
  X1 := Ceil(B);
  Y1 := Ceil(D);
  for I := X0 to X1 do
    for J := Y0 to Y1 do
      if Sub_004A6B30(I, 0, W) and Sub_004A6B30(J, 0, H) then
        if Sqr(I - X - W div 2) + Sqr(J + Z - H div 2) <= Sqr(R) then
          Terr(Self).FC8.Sub_0082EE04(I, J, V);
end;

{ 0x726F04 }
procedure TXMapGenerator.Sub_00726F04(A, B, C: Single);
var
  W, H, X0, Y0, I, J: Integer;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  X0 := Floor(W div 2 + A);
  Y0 := Floor(-B + H div 2);
  for I := 0 to 1 do
    for J := 0 to 1 do
      if Sub_004A6B30(I, 0, W) and Sub_004A6B30(J, 0, H) then
        Terr(Self).FC8.Sub_0082EE04(X0 + I, Y0 + J, C);
end;

{ 0x726FF8 }
procedure TXMapGenerator.Sub_00726FF8(X, Y: Integer; R, V: Single);
var
  W, H, X0, Y0, X1, Y1, K, I, J: Integer;
  A, B, C, D: Single;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  K := Floor(Terr(Self).FE8.FBorderSize);
  A := X - R + W div 2;
  B := X + R + W div 2;
  C := -Y - R + H div 2;
  D := -Y + R + H div 2;
  X0 := Floor(A);
  Y0 := Floor(C);
  X1 := Ceil(B);
  Y1 := Ceil(D);
  for I := X0 to X1 do
    for J := Y0 to Y1 do
      if Sub_004A6B30(I, 0, W) and Sub_004A6B30(J, 0, H) then
        if Sqr(R) >= Sqr(I - X - W div 2) + Sqr(Y + J - H div 2) then
          if Sqr(I - X - W div 2) + Sqr(Y + J - H div 2) < FMap2[K + I][K + J] then
          begin
            Terr(Self).FC8.Sub_0082EE04(I, J, V);
            FMap2[K + I][K + J] := Sqr(I - X - W div 2) + Sqr(Y + J - H div 2);
          end
          else
            Terr(Self).FC8.Sub_0082EE04(I, J, Terr(Self).FC8.Sub_0082EDCC(I, J));
end;

{ 0x7272C4 }
procedure TXMapGenerator.Sub_007272C4(V: Boolean; X, Z, R: Single);
var
  W, H, B, X0, Y0, X1, Y1, I, J: Integer;
  A1, A2, A3, A4: Single;
begin
  W := Terr(Self).FD4;
  H := Terr(Self).FD8;
  B := Floor(Terr(Self).FE8.FBorderSize);
  A1 := X - R + B + W div 2;
  A2 := X + R + B + W div 2;
  A3 := -Z - R + B + H div 2;
  A4 := -Z + R + B + H div 2;
  X0 := Floor(A1);
  Y0 := Floor(A3);
  X1 := Ceil(A2);
  Y1 := Ceil(A4);
  for I := X0 to X1 do
    for J := Y0 to Y1 do
      if Sub_004A6B30(I, 0, B * 2 + W) and Sub_004A6B30(J, 0, B * 2 + H) then
        if Sqr(I - X - B - W div 2) + Sqr(J + Z - B - H div 2) <= Sqr(R) then
          FMask1[I][J] := V;
end;

{ 0x727504 }
procedure TXMapGenerator.Sub_00727504;
var
  L4, L8, LC, L10, L14, L18, I, K, M: Integer;
  L1C, L20, L24, L28, L2C, L30: Single;
  L34: AnsiString;
  L38: TXCastleBlock;
  L3C: TXWallConstructor;
  B: TXMainWallBlockItem;
  SetList: TXCastleBlockSetList;
begin
  debug.Sub_008CE498('Smoothing castle terrain');
  if Proj(Self).FWallConstructor.FCurrentCastle <> nil then
  begin
    L10 := Terr(Self).FD4;
    L14 := Terr(Self).FD8;
    if FHasBorders then
      LC := Floor(Terr(Self).FE8.FBorderSize)
    else
      LC := 0;
    L34 := '';
    L38 := nil;
    L3C := Proj(Self).FWallConstructor;
    SetList := FCastleGenerator.FFieldB4.FCastleColorMap.FCastleBlockSetList;
    { pass 1: blocks of type 0 (an empty test loop kept from the game), other blocks clear FMask1 }
    for I := 0 to L3C.FCurrentCastle.MainWallBlocks.Count - 1 do
      if Ord(L3C.FCurrentCastle.Sub_0074A008(I).BlockType) = 0 then
      begin
        if L34 <> L3C.FCurrentCastle.Sub_0074A008(I).Name then
        begin
          L38 := SetList.Sub_00729A74(L3C.FCurrentCastle.Sub_0074A008(I).Name);
          if L38 <> nil then
            L34 := L38.FField08;
        end;
        if L38 <> nil then
        begin
          L20 := L3C.FCurrentCastle.Sub_0074A008(I).FPosition[1];
          L24 := Terr(Self).Sub_0080FFE0(L3C.FCurrentCastle.Sub_0074A008(I).FPosition[0],
            -L3C.FCurrentCastle.Sub_0074A008(I).FPosition[2]);
          if (L20 + L38.FField14 > L24) or (L20 + L38.FField18 < L24) then
          begin
            L4 := Sub_004A6A5C(L3C.FCurrentCastle.Sub_0074A008(I).FPosition[0]);
            L8 := Sub_004A6A5C(L3C.FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            L4 := L4 + L10 div 2;
            L8 := -L8 + L14 div 2;
            for L18 := 0 to 0 do
              for K := 0 to 0 do
                if Sub_004A6B30(L4 + L18, 0, Terr(Self).FD4) then
                  Sub_004A6B30(L8 + K, 0, Terr(Self).FD8);
          end;
        end;
      end
      else
      begin
        L4 := Floor(L3C.FCurrentCastle.Sub_0074A008(I).FPosition[0] + L10 div 2);
        L8 := Floor(L14 div 2 - L3C.FCurrentCastle.Sub_0074A008(I).FPosition[2]);
        for L18 := 0 to 1 do
          for K := 0 to 1 do
            if Sub_004A6B30(L4 + L18, 0, Terr(Self).FD4) and Sub_004A6B30(L8 + K, 0, Terr(Self).FD8) then
              FMask1[LC + L4 + L18][LC + L8 + K] := False;
      end;
    { pass 2: type-0 blocks out of their height range }
    with Proj(Self).FWallConstructor do
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
      begin
        B := FCurrentCastle.Sub_0074A008(I);
        if Ord(B.BlockType) = 0 then
        begin
          if L34 <> B.Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            L20 := FCurrentCastle.Sub_0074A008(I).FPosition[1];
            L24 := Terr(Self).Sub_0080FFE0(FCurrentCastle.Sub_0074A008(I).FPosition[0],
              -FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            if (L20 + L38.FField14 > L24) or (L20 + L38.FField18 < L24) then
            begin
              L1C := Sub_004A6BA4(Sub_004A6C14(L24, L20 + L38.FField14), L20 + L38.FField18);
              L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
              L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
              L4 := L4 + L10 div 2;
              L8 := -L8 + L14 div 2;
              if Sub_004A6B30(L4, 0, Terr(Self).FD4) and Sub_004A6B30(L8, 0, Terr(Self).FD8) then
              begin
                L30 := Abs(Terr(Self).FC8.Sub_0082EDCC(L4, L8) - L1C);
                L28 := L30 * L38.FField2C;
                Terr(Self).FC8.Sub_0082EE04(L4, L8, L1C);
                with FCurrentCastle.Sub_0074A008(I) do
                begin
                  L2C := L30 * L38.FField24;
                  Sub_00726D2C(FPosition[0], FPosition[2], L2C, FPosition[1]);
                end;
                L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
                L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
                Sub_00726AE8(L4, L8, L38.FField30, L28);
              end;
            end;
          end;
        end;
      end;
    for I := 0 to High(FMap2) - 1 do
      for M := 0 to High(FMap2[0]) - 1 do
        FMap2[I][M] := 3.4e38;
    { pass 3: type-0 block discs (nearest block wins) }
    with Proj(Self).FWallConstructor do
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
        if Ord(FCurrentCastle.Sub_0074A008(I).BlockType) = 0 then
        begin
          if L34 <> FCurrentCastle.Sub_0074A008(I).Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
            L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            L4 := L4 + L10 div 2;
            L8 := -L8 + L14 div 2;
            if Sub_004A6B30(L4, 0, Terr(Self).FD4) and Sub_004A6B30(L8, 0, Terr(Self).FD8) then
              with FCurrentCastle.Sub_0074A008(I) do
                Sub_00726FF8(Sub_004A6A5C(FPosition[0]), Sub_004A6A5C(FPosition[2]), L38.FField20, FPosition[1]);
          end;
        end;
    { pass 4 and 5: type-0 block masks and smoothing }
    with Proj(Self).FWallConstructor do
    begin
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
        if Ord(FCurrentCastle.Sub_0074A008(I).BlockType) = 0 then
        begin
          if L34 <> FCurrentCastle.Sub_0074A008(I).Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
            L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            L4 := L4 + L10 div 2;
            L8 := L8 + L14 div 2;
            if Sub_004A6B30(L4, 0, Terr(Self).FD4) and Sub_004A6B30(L8, 0, Terr(Self).FD8) then
              with FCurrentCastle.Sub_0074A008(I) do
                Sub_007272C4(False, FPosition[0], FPosition[2], L38.FField34);
          end;
        end;
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
        if Ord(FCurrentCastle.Sub_0074A008(I).BlockType) = 0 then
        begin
          if L34 <> FCurrentCastle.Sub_0074A008(I).Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
            L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            if Sub_004A6B30(L4, (-L10) div 2, L10 div 2) and Sub_004A6B30(L8, (-L14) div 2, L14 div 2) then
            begin
              FCurrentCastle.Sub_0074A008(I);
              Sub_00726AE8(L4, L8, L38.FField3C, L38.FField38);
            end;
          end;
        end;
    end;
    { pass 6 and 7: blocks of other types }
    with Proj(Self).FWallConstructor do
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
        if Ord(FCurrentCastle.Sub_0074A008(I).BlockType) <> 0 then
        begin
          if L34 <> FCurrentCastle.Sub_0074A008(I).Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            Sub_00726D2C(FCurrentCastle.Sub_0074A008(I).FPosition[0], FCurrentCastle.Sub_0074A008(I).FPosition[2],
              L38.FField20, FCurrentCastle.Sub_0074A008(I).FPosition[1]);
            Sub_007272C4(True, FCurrentCastle.Sub_0074A008(I).FPosition[0], FCurrentCastle.Sub_0074A008(I).FPosition[2],
              L38.FField28);
          end;
        end;
    with Proj(Self).FWallConstructor do
      for I := 0 to FCurrentCastle.MainWallBlocks.Count - 1 do
        if Ord(FCurrentCastle.Sub_0074A008(I).BlockType) <> 0 then
        begin
          if L34 <> FCurrentCastle.Sub_0074A008(I).Name then
          begin
            L38 := SetList.Sub_00729A74(FCurrentCastle.Sub_0074A008(I).Name);
            if L38 <> nil then
              L34 := L38.FField08;
          end;
          if L38 <> nil then
          begin
            L4 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[0]);
            L8 := Sub_004A6A5C(FCurrentCastle.Sub_0074A008(I).FPosition[2]);
            Sub_00726AE8(L4, L8, L38.FField30, L38.FField28);
          end;
        end;
  end;
end;

{ 0x7281AC }
procedure TXMapGenerator.Sub_007281AC;
begin
  FCastleGenerator.Sub_0072B0B0(FGlobalParams.FCastlesFileName);
end;

{ 0x7281BC: the generator's LCG (Int64 arithmetic like the game) }
function TXMapGenerator.Sub_007281BC: Single;
begin
  FSeed := (FSeed * $FC0D + $3C6EF35F) mod $100000000;
  Result := FSeed / 4294967296.0;
end;

{ 0x728200 }
function TXMapGenerator.Sub_00728200(N: Integer): Integer;
begin
  Result := Sub_004A698C(Sub_007281BC * N);
end;

{ 0x728228 }
function TXMapGenerator.Sub_00728228(A: Single): Single;
begin
  Result := Sub_00728200(Sub_004A6A5C(2000 * A)) / 1000 - A;
end;

{ 0x728274 / 0x7282A4: unit init/finalization counter only }

end.
