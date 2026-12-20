unit XWorldViewer;

interface

uses Wave4Part4Base;

type
  TXWorldViewer = class(TOSWBaseSceneObject)
  public
    FWorld: TObject;
    FTerrain: TObject;
    FMap: TObject;
    FField1021: Single;
    FField1020: TVector4f;
    ViewFrustum: TObject;
    FField1024: Single;
    FField1023: TVector4f;
    FField1022: Boolean;
    FField1025: Boolean;
  end;

implementation

end.
