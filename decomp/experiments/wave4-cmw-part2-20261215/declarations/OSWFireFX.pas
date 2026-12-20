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
    FField0623: Boolean;
    FField0626: Boolean;
    FField0617: Boolean;
    FField0636: Boolean;
    FField0625: Boolean;
    FField0619: TBlendFunction;
    FField0618: TDstBlendFunction;
    FField0624: TComparisonFunction;
    FField0622: TVector;
  end;

implementation

end.
