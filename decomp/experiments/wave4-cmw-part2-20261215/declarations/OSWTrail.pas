unit OSWTrail;

interface

uses OSWBase;

type
  TMarkStyle = (msUp, msDirection, msFaceCamera);

  TOSWTrail = class(TOSWMesh)
  public
    FVertLimit: Integer;
    FTimeLimit: Single;
    FMinDistance: Single;
    FAlpha: Single;
    FAlphaFade: Boolean;
    FUVScale: Single;
    FPositions: array[1..2000] of TAffineVector;
    FTexCoords: array[1..2000] of TTexPoint;
    FTimeStamps: array[1..2000] of Double;
    FField0999: Integer;
    FField0994: Integer;
    FField0993: Integer;
    FField0406: TAffineVector;
    FLastPos: TAffineVector;
    FField0409: TAffineVector;
    FField0419: TAffineVector;
    FField0421: Single;
    FField0413: TAffineVector;
    FField0414: TAffineVector;
    FTarget: TOSWBaseSceneObject;
    FMarkStyle: TMarkStyle;
    FMarkWidth: Single;
    FEnabled: Boolean;
    FZWrite: Boolean;
    FZTest: Boolean;
    FUVRepeat: Boolean;
    FFinish: Boolean;
    FUseDiff: Boolean;
    FDiffuse: TVector;
    FUseTLF: Boolean;
    FUseAnim: Boolean;
    FAnimIgnoreBlend: Boolean;
    FAnimNameOnly: AnsiString;
    FAnimIndOnly: Integer;
    FAnimStartFrame: Integer;
    FAnimEndFrame: Integer;
    FField0103: Single;
  end;

implementation

end.
