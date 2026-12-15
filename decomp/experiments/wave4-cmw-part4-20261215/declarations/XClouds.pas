unit XClouds;

interface

uses Wave4Part4Base;

type
  TXCloudsBlock = class(TOSWBaseSceneObject)
  public
    FActive: Boolean;
    Horizon: Single;
    FHeight: Single;
    FFogDensity: Single;
    FSpeedFactor: Single;
    FMaterialLibraryInterface: TObject;
    FCloudsCollection: TObject;
    FAir: TObject;
    FDateTimeManager: TObject;
    FColorTableInterface: TObject;
    FFileName: AnsiString;
    FRenderedClouds: Integer;
    FogColor: TVector;
    LastSpawnTime: Double;
    MaterialLibraryFile: AnsiString;
    WeatherTable: array[0..3, 0..99] of array of Word;
    CloudCounts: array[0..9] of Word;
    SpawnIntervals: array[0..9] of Single;
    FReserved768: Cardinal;
  end;

implementation

end.
