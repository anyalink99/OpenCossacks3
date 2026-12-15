unit OSWFireFX;

interface

uses OSWBase, OSWState;

type
  TOSWFireFXManager = class(TOSWCadenceAbleComponent);

  TOSWBFireFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWFireFXManager;
    FUnscale: Boolean;
    FUnrotate: Boolean;
    FUnposition: Boolean;
    FPreviousCullFace: Boolean;
    FPreviousLighting: Boolean;
    FPreviousBlend: Boolean;
    FPreviousTexture2D: Boolean;
    FPreviousDepthWrite: Boolean;
    FPreviousBlendSource: TBlendFunction;
    FPreviousBlendDestination: TDstBlendFunction;
    FPreviousDepthFunc: TComparisonFunction;
    FPreviousColor: TVector;
  end;

implementation

end.
