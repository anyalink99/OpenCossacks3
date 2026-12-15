unit XArmiesViewer;

interface

uses
  Wave4Base, XPlayer;

type
  TXArmiesViewer = class(TOSWBaseSceneObject)
  public
    FTerrain: TXTerrain;
    FOffset: Single;
    FPlayers: TXPlayers;
    FReservedAC: Cardinal;
  end;

implementation

end.
