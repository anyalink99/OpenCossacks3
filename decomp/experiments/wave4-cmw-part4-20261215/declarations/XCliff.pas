unit XCliff;

interface

uses Wave4Part4Base;

type
  TXCliffProxy = class(TOSWProxyObject)
  end;

  TXWaterProxy = class(TOSWBaseSceneObject)
  public
    FTerrain: TObject;
    HeightsCached: Boolean;
    Heights: array[0..3] of Single;
  end;

implementation

end.
