unit OSWGeometry;

{ XDecal revision companion: the OSW fork of GLScene's VectorGeometry (the PACKAGEINFO unit list names it
  OSWGeometry; IDR calls its code segment _Unit87; the base Pascal layer's unit of this name holds its accepted
  routines) as far as this layer needs it:
  * GLScene's PMatrix and its frustum and clipping-info records (VectorGeometry declares them), types of the
    render context's modelViewMatrix and rcci fields (OSWTexture);
  * GLScene's typed constant YVector (the native constant 0x8F4A74 in DATA, (0, 1, 0) = 00000000 0000803F 00000000,
    read by XDecal through its imported-data cell 0x8FC6BC);
  * three routines as placeholders bound to the native bodies (owner decision V1): GLScene's Floor of a Single
    0x4A6AA0 (FRNDINT under the truncating control word, then one down for a negative fraction), AffineVectorMake
    0x4A2144 (accepted in the base layer) and NormalizeVector of an affine vector 0x4A328C (accepted in the base
    layer as NormalizeVector3). }

interface

uses OSWVectorTypes;

type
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

const
  YVector: TAffineVector = (0, 1, 0);

function dep_004A6AA0(v: Single): Integer;                   { Floor }
function dep_004A2144(const x, y, z: Single): TAffineVector;  { AffineVectorMake }
procedure dep_004A328C(var v: TAffineVector);                { NormalizeVector }

implementation

function dep_004A6AA0(v: Single): Integer; begin Result := 0; end;
function dep_004A2144(const x, y, z: Single): TAffineVector; begin end;
procedure dep_004A328C(var v: TAffineVector); begin end;

end.
