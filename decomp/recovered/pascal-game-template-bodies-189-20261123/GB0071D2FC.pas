unit GB0071D2FC;
interface
uses Classes;
type
TAffineVector = array[0..2] of Single;
TXTerrainLocalParamsItem = class(TCollectionItem)
private
  FName: string;
  FHillPointsDensity, FMaxHillsHeight, FHillsHeightFactor, FGlobalMixFactor, FLocalMixFactor, FOffsetRadius, FSmoothLevel: Single;
  FSmoothPasses: Integer;
  FSmoothFactor, FMinHeight, FMaxHeight, FCriticalPointsDist: Single;
published
  property Name: string read FName write FName;
  property HillPointsDensity: Single read FHillPointsDensity write FHillPointsDensity;
  property MaxHillsHeight: Single read FMaxHillsHeight write FMaxHillsHeight;
  property HillsHeightFactor: Single read FHillsHeightFactor write FHillsHeightFactor;
  property GlobalMixFactor: Single read FGlobalMixFactor write FGlobalMixFactor;
  property LocalMixFactor: Single read FLocalMixFactor write FLocalMixFactor;
  property OffsetRadius: Single read FOffsetRadius write FOffsetRadius;
  property SmoothLevel: Single read FSmoothLevel write FSmoothLevel;
  property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
  property SmoothFactor: Single read FSmoothFactor write FSmoothFactor;
  property MinHeight: Single read FMinHeight write FMinHeight;
  property MaxHeight: Single read FMaxHeight write FMaxHeight;
  property CriticalPointsDist: Single read FCriticalPointsDist write FCriticalPointsDist;
end;
TXHeightMap = array of array of Single;
TXTileMap = array of array of Byte;
TXGlobalParams = class(TObject)
  FOwner: TObject;
  FMapSize: Integer;
  Pad0C: array[$0C..$1B] of Byte;
  FLocalCount: Integer;
  constructor dep_0071CD00;
end;
TXGlobalParamsClass = class of TXGlobalParams;
TXTerrainLocalParamsCollection = class(TObject)
  Pad04: array[$04..$17] of Byte;
  FOwner: TObject;
  constructor dep_0072F7B8;
end;
TXTerrainLocalParamsCollectionClass = class of TXTerrainLocalParamsCollection;
TAffineVectorList = class(TObject)
  constructor dep_004A9B84;
  function dep_004A9C10(const Item: TAffineVector): Integer;
end;
TAffineVectorListClass = class of TAffineVectorList;
TXClimaticZonesCollection = class(TObject)
  constructor dep_00731314;
end;
TXClimaticZonesCollectionClass = class of TXClimaticZonesCollection;
TXClimaticZoneParamsList = class(TObject)
  constructor dep_00731AE0;
end;
TXClimaticZoneParamsListClass = class of TXClimaticZoneParamsList;
TXTileSmoothList = class(TObject)
  constructor dep_0072D91C;
end;
TXTileSmoothListClass = class of TXTileSmoothList;
TXPatternCoverList = class(TObject)
  constructor dep_007308E0;
end;
TXPatternCoverListClass = class of TXPatternCoverList;
TXCastleGenerator = class(TObject)
  constructor dep_0072AB24;
end;
TXCastleGeneratorClass = class of TXCastleGenerator;
TIntegerList = class(TObject)
  constructor dep_004AA4E4;
end;
TIntegerListClass = class of TIntegerList;
TXMapGenerator = class(TObject)
  FGlobalParams: TXGlobalParams;
  FLocalParams: TXTerrainLocalParamsCollection;
  FVectors: TAffineVectorList;
  Pad10: array[$10..$17] of Byte;
  FSeed: Int64;
  F20, F24, F28: Integer;
  F2C: Boolean;
  F30, F34, F38: Integer;
  Pad3C: Integer;
  F40, F44: Single;
  FClimaticZones: TXClimaticZonesCollection;
  FClimaticZoneParams: TXClimaticZoneParamsList;
  FTileSmooth: TXTileSmoothList;
  FPatternCover: TXPatternCoverList;
  FPoints: TAffineVectorList;
  FCastleGenerator: TXCastleGenerator;
  F60: Integer;
  Pad64: Integer;
  F68: Double;
  F70, F74, F78: Integer;
  FHeight1, FHeight2, FHeight3, FHeight4: TXHeightMap;
  FLocalMap: array of array of TXTerrainLocalParamsItem;
  FCurve1: array of Single;
  FCurve2: array of Single;
  FMap1, FMap2, FMap3: TXHeightMap;
  FTiles1, FTiles2: TXTileMap;
  FMap4: TXHeightMap;
  FMask1: array of array of Boolean;
  FMask2: array of array of Boolean;
  FMask3: array of array of Boolean;
  FList1, FList2: TIntegerList;
  constructor Create;
end;
function dep_004A2144(X, Y, Z: Single): TAffineVector;
var
dep_0071C0E4: TXGlobalParamsClass;
dep_0072E1E4: TXTerrainLocalParamsCollectionClass;
dep_004A89AC: TAffineVectorListClass;
dep_0072F1CC: TXClimaticZonesCollectionClass;
dep_0072F2DC: TXClimaticZoneParamsListClass;
dep_0072D708: TXTileSmoothListClass;
dep_0072EAAC: TXPatternCoverListClass;
dep_007291D0: TXCastleGeneratorClass;
dep_004A8D5C: TIntegerListClass;
implementation
constructor TXGlobalParams.dep_0071CD00; begin end;
constructor TXTerrainLocalParamsCollection.dep_0072F7B8; begin end;
constructor TAffineVectorList.dep_004A9B84; begin end;
constructor TXClimaticZonesCollection.dep_00731314; begin end;
constructor TXClimaticZoneParamsList.dep_00731AE0; begin end;
constructor TXTileSmoothList.dep_0072D91C; begin end;
constructor TXPatternCoverList.dep_007308E0; begin end;
constructor TXCastleGenerator.dep_0072AB24; begin end;
constructor TIntegerList.dep_004AA4E4; begin end;
function TAffineVectorList.dep_004A9C10(const Item: TAffineVector): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TAffineVector; begin end;
constructor TXMapGenerator.Create;
begin
  FGlobalParams := dep_0071C0E4.dep_0071CD00;
  FGlobalParams.FOwner := Self;
  FLocalParams := dep_0072E1E4.dep_0072F7B8;
  FLocalParams.FOwner := Self;
  FSeed := Random(MaxInt);
  with FGlobalParams do
  begin
    SetLength(FLocalMap, FLocalCount * 3, FLocalCount * 3);
    SetLength(FHeight1, FMapSize + 1, FMapSize + 1);
    SetLength(FHeight2, FMapSize + 1, FMapSize + 1);
    SetLength(FHeight3, FMapSize + 1, FMapSize + 1);
    SetLength(FHeight4, FMapSize + 1, FMapSize + 1);
    SetLength(FMap1, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMap2, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMap3, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FTiles1, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FTiles2, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMap4, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMask1, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMask2, FMapSize * 3 + 3, FMapSize * 3 + 3);
    SetLength(FMask3, FMapSize * 3 + 3, FMapSize * 3 + 3);
  end;
  FVectors := dep_004A89AC.dep_004A9B84;
  SetLength(FCurve1, 0);
  SetLength(FCurve2, 0);
  F2C := True;
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F30 := 0;
  F34 := 0;
  F38 := 0;
  F40 := 1;
  F44 := 1;
  FClimaticZones := dep_0072F1CC.dep_00731314;
  FClimaticZoneParams := dep_0072F2DC.dep_00731AE0;
  FTileSmooth := dep_0072D708.dep_0072D91C;
  FPatternCover := dep_0072EAAC.dep_007308E0;
  FPoints := dep_004A89AC.dep_004A9B84;
  FPoints.dep_004A9C10(dep_004A2144(0, 0, 0));
  FCastleGenerator := dep_007291D0.dep_0072AB24;
  FList1 := dep_004A8D5C.dep_004AA4E4;
  FList2 := dep_004A8D5C.dep_004AA4E4;
  F60 := 0;
  F68 := 0;
  F70 := 0;
  F74 := 0;
  F78 := 0;
end;
end.
