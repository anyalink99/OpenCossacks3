unit XCliff;
{$I oc3.inc}

{ Classes of the native unit XCliff declared by the thirty-third class witness route
  (class-metadata-witness-33, CORE14): the cliff block set library (the PropType of
  TXTerrainSetLibrary.CliffBlockSetLibrary). Names of the accepted XCliff revision
  (pascal-game-template-bodies-XCliff2-20261205); FVersion's identifier is not evidenced.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWVectorTypes, OSWScene, OSWTexture, OSWVectorFileObjects, XMaterialLibraryInterface;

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

  { Batch 3 (Niotid): cliff block (RTTI unit XCliff); published properties bound to installed bodies. }
  TXCliffBlock = class(TOSWBaseSceneObject)
  private
    FLoaded: Boolean;                             { A0 }
    FMesh: TOSWBaseMesh;                          { A4 }
    FMeshScale: TVector;                          { A8 }
    FMeshOffset: TVector;                         { B8 }
    FCornerHeights: TVector;                      { C8 }
    FHeightDelta: TVector;                        { D8 }
    FLibMatName: String;                          { E8 }
    FMaterialLibrary: TOSWMaterialLibrary;        { EC }
    FIDString: String;                            { F0 }
    FSceneOwner: TComponent;                      { F4 }
    FPath: String;                                { F8 }
    FCountOfClients: Integer;                     { FC }
    FMarginX: Single;                             { 100 }
    FMarginY: Single;                             { 104 }
    FMarginZ: Single;                             { 108 }
    procedure dep_0084F628(const Value: String);
    procedure dep_0084F710(const Value: String);
    procedure dep_0084F740(Value: TOSWMaterialLibrary);
    function dep_0084F774: Single;
  published
    property Mesh: TOSWBaseMesh read FMesh;
    property LibMatName: String read FLibMatName write dep_0084F710;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_0084F740;
    property IDString: String read FIDString write FIDString;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Path: String read FPath write dep_0084F628;
    property Height: Single read dep_0084F774;
    property CountOfClients: Integer read FCountOfClients write FCountOfClients;
  end;

implementation

procedure TXCliffBlock.dep_0084F628(const Value: String); begin end;
procedure TXCliffBlock.dep_0084F710(const Value: String); begin end;
procedure TXCliffBlock.dep_0084F740(Value: TOSWMaterialLibrary); begin end;
function TXCliffBlock.dep_0084F774: Single; begin Result := 0; end;

end.
