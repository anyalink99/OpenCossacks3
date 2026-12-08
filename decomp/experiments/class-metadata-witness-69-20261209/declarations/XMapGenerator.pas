unit XMapGenerator;

{ TXGlobalParams of the native unit XMapGenerator (unit name from its own class TypeInfo 0x71C198, owner decisions Q-META10-1 and
  Q-META11-1), declared by the fourteenth class witness route (class-metadata-witness-14): the global parameters of the random map generator. Every own
  field is published in that record; the fields carry the property names with the F prefix and their
  PropTypes. The class is $M- (vmtTypeInfo = nil): the properties themselves and the methods are outside
  this description. }

interface

uses Classes;

type
  TXGlobalParams = class(TObject)
  private
    FParent: TObject;                          { 04 }
    FSize: Integer;                            { 08 }
    FStartRange: Single;                       { 0C }
    FSharpness: Single;                        { 10 }
    FTileChangeFactor: Single;                 { 14 }
    FFrequencyFactor: Single;                  { 18 }
    FCellsResolution: Integer;                 { 1C }
    FFailStandCount: Integer;                  { 20 }
    FDefaultMapSize: Integer;                  { 24 }
    FTileSmoothPasses: Integer;                { 28 }
    FTileSmoothListFileName: String;           { 2C }
    FCastlesFileName: String;                  { 30 }
    FPatternPlayerName: String;                { 34 }
    FPatternPlayerRace: String;                { 38 }
    FCastlePlayerName: String;                 { 3C }
    FCastlePlayerRace: String;                 { 40 }
    FCastlePatternsPlayerName: String;         { 44 }
    FCastlePatternsPlayerRace: String;         { 48 }
    FIsAddCastles: Boolean;                    { 4C }
    FCastlePlateauFactor: Single;              { 50 }
    FCastleTypeName: String;                   { 54 }
    FAllCellsResolution: Integer;              { 58 }
    FMinCellIndex: Integer;                    { 5C }
    FMaxCellIndex: Integer;                    { 60 }
  end;

type
  { type stub; layout declared elsewhere or pending (detached TypeInfo unit XMapGenerator): the accepted XMapGenerator revision declares it, but its unit needs XTileSmooth / XMapCover, which are not in this group. }
  TXMapGenerator = class(TObject);


implementation

end.
