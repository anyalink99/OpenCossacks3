unit XTerrain;

interface

uses Wave4Part4Base;

type
  TXTerrainBordersClass = class of TObject;

  TXTerrain = class(TOSWDummyCube)
  public
    FTerrainData: TObject;
    FHeightField: TObject;
    FTerrainSet: TObject;
    FWidth: Integer;
    FHeight: Integer;
    SpacePartition: TOSWBaseSceneObject;
    FWaterManager: TObject;
    Member1176: TObject;
    Borders: TXTerrainBordersClass;
    FField0676: Single;
  end;

implementation

end.
