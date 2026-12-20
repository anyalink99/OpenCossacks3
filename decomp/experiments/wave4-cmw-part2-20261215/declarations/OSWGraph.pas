unit OSWGraph;

interface

uses OSWBase;

type
  TOSWSamplingScale = class(TOSWUpdateAbleObject);

  TDeclType1218 = record
    S, T: Single;
  end;

  THeightFieldGetHeightEvent = procedure(const x, y: Single; var z: Single;
    var color: TVector4f; var texPoint: TDeclType1218) of object;
  THeightFieldGetHeight2Event = procedure(Sender: TObject; const x, y: Single; var z: Single;
    var color: TVector4f; var texPoint: TDeclType1218) of object;

  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);

  TOSWHeightField = class(TOSWSceneObject)
  private
    FOnGetHeight: THeightFieldGetHeightEvent;
    FOnGetHeight2: THeightFieldGetHeight2Event;
  public
    Member1270: TOSWSamplingScale;
    Member1273: TOSWSamplingScale;
    Member1271: TOSWSamplingScale;
    Member1274: TOSWSamplingScale;
  private
    FOptions: THeightFieldOptions;
    FTriangleCount: Integer;
    FColorMode: THeightFieldColorMode;
  end;

implementation

end.
