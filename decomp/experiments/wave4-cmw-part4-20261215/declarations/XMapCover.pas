unit XMapCover;

interface

uses Classes, Wave4Part4Base;

type
  TXClimaticZoneItem = class(TCollectionItem)
  public
    FName: AnsiString;
    HeightTileZones: TObject;
    AngleTileZones: TObject;
    PatternCovers: TObject;
    LocalPresets: TObject;
    FArmyPatterns: TObject;
    LightPatterns: array[TXSeasonType] of TObject;
  end;

implementation

end.
