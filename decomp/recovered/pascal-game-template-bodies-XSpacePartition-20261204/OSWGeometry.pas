unit OSWGeometry;

{ XSpacePartition revision companion: the OSW fork of GLScene's VectorGeometry (the PACKAGEINFO unit list names it
  OSWGeometry; IDR calls its code segment _Unit87; the base Pascal layer's unit of this name holds its accepted
  routines) as far as this layer needs it:
  * GLScene's PMatrix and its frustum and clipping-info records (VectorGeometry declares them), types of the
    render context's modelViewMatrix and rcci fields (OSWTexture);
  * GLScene's Ceil of a Single 0x4A6A6C as a placeholder bound to the native body (owner decision V1). }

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

function dep_004A6A6C(v: Single): Integer;                   { Ceil }

implementation

function dep_004A6A6C(v: Single): Integer; begin Result := 0; end;

end.
