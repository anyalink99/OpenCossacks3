unit OSWThorFX;

interface

uses OSWBase;

type
  TOSWThorFXManager = class(TOSWCadenceAbleComponent);
  TCalcPointEvent = procedure(Sender: TObject; PointNo: Integer; var x, y, z: Single) of object;

  TOSWBThorFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWThorFXManager;
    FTarget: TOSWCoordinates;
    FTargetObject: TOSWBaseSceneObject;
    FOffset: TOSWCoordinates;
    FGlowSize: Single;
    FCoreSize: Single;
    FVibrate: Single;
    FWildness: Single;
    FInnerColor: TOSWColor;
    FOuterColor: TOSWColor;
    FCoreColor: TOSWColor;
    FCore: Boolean;
    FGlow: Boolean;
    FZWrite: Boolean;
    FZTest: Boolean;
    FOnCalcPoint: TCalcPointEvent;
    FCoreBlendingMode: TBlendingMode;
    FGlowBlendingMode: TBlendingMode;
    FOnCalcPointState: AnsiString;
  end;

implementation

end.
