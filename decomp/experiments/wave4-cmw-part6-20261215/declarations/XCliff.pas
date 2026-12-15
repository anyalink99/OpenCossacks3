unit XCliff;

interface

uses OSWParents;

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
