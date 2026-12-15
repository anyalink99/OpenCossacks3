unit XAIRegionViewer;

interface

uses
  Wave4Base, XAIRegion;

type
  TXAIRegionViewer = class(TOSWBaseSceneObject)
  public
    Regions: TXAIRegions;
    FTerrain: TXTerrain;
    FRed: Single;
    FGreen: Single;
    FBlue: Single;
    FAlpha: Single;
    FHeightOffset: Single;
  end;

implementation

end.
