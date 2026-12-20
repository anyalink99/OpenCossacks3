unit OSWGeometry;
{$I oc3.inc}

{ The unit OSWGeometry (the OSW fork of GLScene VectorGeometry) declared by the thirty-third class witness
  route (class-metadata-witness-33, CORE14): only the record TRectangle, the type of the viewport parameter of
  OSWScene.TOnCustomPerspective (native method TypeInfo 0x4C82FC), as the accepted XCameraTrack revision declares it
  (pascal-game-template-bodies-XCameraTrack-20261204/OSWGeometry.pas). }

interface

uses OSWVectorTypes;

type
  TRectangle = record
    Left, Top, Width, Height: Integer;
  end;

  { Thirty-seventh route (class-metadata-witness-37, CORE14): GLScene VectorGeometry's matrix pointer, plane,
    frustum and clipping-info record, the types of OSWTexture.TRenderContextInfo's modelViewMatrix (+$38) and
    rcci (+$68: origin +$68 and clippingDirection +$78 copied by the render routine 0x4CE23C (lea [ebp-$AC] /
    [ebp-$9C]), viewPortRadius +$88 (0x4CE49D), farClippingDistance +$8C (fstp 0x4CE4AF; read by 0x889614),
    frustum +$90..+$EF (six planes, lea 0x4CE4E2; lea 0x5D87E3)), as the accepted XDecal revision declares
    them (pascal-game-template-bodies-XDecal-20261204/OSWGeometry.pas). }
  PMatrix = ^TMatrix;
  THmgPlane = TVector;

  TFrustum = record
    pLeft, pTop, pRight, pBottom, pNear, pFar: THmgPlane;
  end;

  TRenderContextClippingInfo = record
    origin: TVector;
    clippingDirection: TVector;
    viewPortRadius: Single;
    farClippingDistance: Single;
    frustum: TFrustum;
  end;

implementation

end.
