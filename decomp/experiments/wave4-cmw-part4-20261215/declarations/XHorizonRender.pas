unit XHorizonRender;

interface

uses Wave4Part4Base;

type
  TXHorizonRender = class(TOSWBaseSceneObject)
  public
    FVisibleQuad: TQuad;
    FFarQuad: TQuad;
    FRenderTree: TOSWBaseSceneObject;
    FEnabled: Boolean;
    FFogCorrecting: Boolean;
    FGroundProxy: TObject;
    FObjectProxy: TObject;
    FStretchBrushProxy: TObject;
    FGroupOverlayProxy: TObject;
    FPlayers: TObject;
    FBorders: TObject;
  end;

implementation

end.
