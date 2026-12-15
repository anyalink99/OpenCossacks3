unit OSWGraph;

interface

uses OSWBase;

type
  TOSWSamplingScale = class(TOSWUpdateAbleObject);

  THeightFieldTexCoord = record
    S, T: Single;
  end;

  THeightFieldGetHeightEvent = procedure(const x, y: Single; var z: Single;
    var color: TVector4f; var texPoint: THeightFieldTexCoord) of object;
  THeightFieldGetHeight2Event = procedure(Sender: TObject; const x, y: Single; var z: Single;
    var color: TVector4f; var texPoint: THeightFieldTexCoord) of object;

  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);

  TOSWHeightField = class(TOSWSceneObject)
  private
    FOnGetHeight: THeightFieldGetHeightEvent;
    FOnGetHeight2: THeightFieldGetHeight2Event;
  public
    XSampling: TOSWSamplingScale;
    YSampling: TOSWSamplingScale;
    XSamplingUnbounded: TOSWSamplingScale;
    YSamplingUnbounded: TOSWSamplingScale;
  private
    FOptions: THeightFieldOptions;
    FTriangleCount: Integer;
    FColorMode: THeightFieldColorMode;
  end;

implementation

end.
