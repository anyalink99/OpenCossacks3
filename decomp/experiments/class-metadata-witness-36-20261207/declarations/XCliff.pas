unit XCliff;

{ Classes of the native unit XCliff declared by the thirty-third class witness route
  (class-metadata-witness-33, CORE14): the cliff block set library (the PropType of
  TXTerrainSetLibrary.CliffBlockSetLibrary). Names of the accepted XCliff revision
  (pascal-game-template-bodies-XCliff2-20261205); FVersion's identifier is not evidenced.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWScene, XMaterialLibraryInterface;

type
  TXCliffBlockSetLibrary = class(TList)
  private
    FVersion: Integer;                           { 10 }
    FFileName: String;                           { 14 }
    FOwnerObject: TOSWBaseSceneObject;           { 18 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { 1C }
    FSeasonSetLibrary: TObject;                  { 20 }
    FNULLCliffBlockSet: TObject;                 { 24 TXCliffBlockSet }
  end;

implementation

end.
