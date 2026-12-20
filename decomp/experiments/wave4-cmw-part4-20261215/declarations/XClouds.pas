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
    Member1048: Double;
    MaterialLibraryFile: AnsiString;
    Member1268: array[0..3, 0..99] of array of Word;
    Member0054: array[0..9] of Word;
    Member1193: array[0..9] of Single;
    FField0698: Cardinal;
  end;

implementation

end.
