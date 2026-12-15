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
    FVertStart: Integer;
    FVertEnd: Integer;
    FVertCount: Integer;
    FLastCenter: TAffineVector;
    FLastPos: TAffineVector;
    FLastDir: TAffineVector;
    FLastUp: TAffineVector;
    FLastUV: Single;
    FLastP1: TAffineVector;
    FLastP2: TAffineVector;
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
    FAlphaFactor: Single;
  end;

implementation

end.
