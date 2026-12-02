unit XMapGenerator;

{ Source revision of GB0071D67C_OUT3 (game-template-bodies-315-20261123): TXMapGenerator.Destroy in the real unit
  XMapGenerator with its types in their native order: the height map TXHeightMap (TypeInfo 0x71C0B4; its inner level
  is the unit's anonymous type `.1`, 0x71C08C), the generator's global parameters TXGlobalParams (VMT 0x71C130, size
  0x64, parent TObject: `.2`) and the generator TXMapGenerator (VMT 0x71C78C, size 0xC4, parent TObject: `.3`), whose
  dynamic-array fields are `.4`..`.13` (0x71C5B0..0x71C718): the local parameter map (inner and outer level), the two
  curves, and the three masks (inner and outer levels).
  TXGlobalParams: the field names are the XML keys that its loader (0x71CE94) reads; Create (0x71CD00) sets the
  Single at 0x0C and the Integers at 0x58..0x60; the owner at 0x04 is the generator (the loader reads its tile smooth
  list and castle generator through it).
  TXMapGenerator: the layout of rounds 189 (Create) and 315 (Destroy); SetProject (0x71D8B0) writes the project at
  0x10. The class needs the default alignment 8: the seed (Int64) sits at 0x18 and the Double at 0x68. The objects of other
  units are typed as their nearest declarable ancestors (owner decision B2, 2026-12-02): the local parameter and
  climatic zone collections (XMapCover, TCollection descendants) as TCollection, the climatic zone parameter, tile
  smooth and pattern cover lists (the OSW fork's TPersistentObjectList descendants) and the vector and integer lists
  (OSWVectorLists) as TPersistent, the castle generator as TObject and the project (XProject.TXProject) as TComponent.
  The dword at 0x3C is layout-only (V5): no routine of the unit addresses it in a TXMapGenerator.
  The two curves (one weight per local parameter item) are public: XMapCover's local parameter collection resizes them
  when its items change (0x72F808). }

interface

uses Classes, XTileSmooth, XMapCover;

type
  TXHeightMap = array of array of Single;

  TXMapGenerator = class;

  TXGlobalParams = class(TObject)
  private
    FOwner: TXMapGenerator;                   { 04 }
    FSize: Integer;                           { 08 }
    F0C: Single;                              { 0C }
    FSharpness: Single;                       { 10 }
    FTileChangeFactor: Single;                { 14 }
    FFrequencyFactor: Single;                 { 18 }
    FCellsResolution: Integer;                { 1C }
    FFailStandCount: Integer;                 { 20 }
    FDefaultMapSize: Integer;                 { 24 }
    FTileSmoothPasses: Integer;               { 28 }
    FTileSmoothListFileName: AnsiString;      { 2C }
    FCastlesFileName: AnsiString;             { 30 }
    FPatternPlayerName: AnsiString;           { 34 }
    FPatternPlayerRace: AnsiString;           { 38 }
    FCastlePlayerName: AnsiString;            { 3C }
    FCastlePlayerRace: AnsiString;            { 40 }
    FCastlePatternsPlayerName: AnsiString;    { 44 }
    FCastlePatternsPlayerRace: AnsiString;    { 48 }
    FAddCastles: Boolean;                     { 4C }
    FCastlePlateauFactor: Single;             { 50 }
    FCastleType: AnsiString;                  { 54 }
    F58: Integer;                             { 58 }
    F5C: Integer;                             { 5C }
    F60: Integer;                             { 60 }
  end;

  TXMapGenerator = class(TObject)
  private
    FGlobalParams: TXGlobalParams;            { 04 }
    FLocalParams: TCollection;                { 08 }
    FVectors: TPersistent;                    { 0C }
    FProject: TComponent;                     { 10 }
    FSeed: Int64;                             { 18 }
    F20, F24, F28: Integer;                   { 20 }
    F2C: Boolean;                             { 2C }
    F30, F34, F38: Integer;                   { 30 }
    F3C: Integer;                             { 3C }
    F40, F44: Single;                         { 40 }
    FClimaticZones: TCollection;              { 48 }
    FClimaticZoneParams: TPersistent;         { 4C }
    FTileSmooth: TPersistent;                 { 50 }
    FPatternCover: TPersistent;               { 54 }
    FPoints: TPersistent;                     { 58 }
    FCastleGenerator: TObject;                { 5C }
    F60: Integer;                             { 60 }
    F68: Double;                              { 68 }
    F70, F74, F78: Integer;                   { 70 }
    FHeight1, FHeight2, FHeight3, FHeight4: TXHeightMap;  { 7C }
    FLocalMap: array of array of TXTerrainLocalParamsItem;  { 8C }
  public
    FCurve1: array of Single;                 { 90 }
    FCurve2: array of Single;                 { 94 }
  private
    FMap1, FMap2, FMap3: TXHeightMap;         { 98 }
    FTiles1, FTiles2: TXTileMap;              { A4 }
    FMap4: TXHeightMap;                       { AC }
    FMask1: array of array of Boolean;        { B0 }
    FMask2: array of array of Boolean;        { B4 }
    FMask3: array of array of Boolean;        { B8 }
    FList1, FList2: TPersistent;              { BC }
  public
    destructor Destroy; override;
  end;

implementation

{ releases the maps and the owned objects (the native destructor does not call the inherited one) }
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
  FClimaticZones.Destroy;
  FClimaticZoneParams.Destroy;
  FTileSmooth.Destroy;
  FPatternCover.Destroy;
  FPoints.Destroy;
  FCastleGenerator.Destroy;
  FList1.Destroy;
  FList2.Destroy;
end;

end.
