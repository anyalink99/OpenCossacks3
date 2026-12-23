unit OSWGeometry;
{$I oc3.inc}

{ OSWGeometry: vector, matrix, quaternion, plane and scalar maths of the game (an OSW fork of a VectorGeometry
  unit). Translated from the game binary (image 0x400000, routines 0x4A211C..0x4A870C) and this repository's
  decomp/ recovery. Every native routine is exported as Sub_<VA8>; routines with a verified decomp/source name
  are also exported under that name.
  PORT notes:
  - x87 paths only. The original detects 3DNow! in its initialization (cpuid, 0x4A8784) and then sets vSIMD := 1;
    the port keeps vSIMD = 0 (modern CPUs have no 3DNow!, so the original also takes the x87 paths there).
  - Routines written in assembler in the original return the unrounded x87 result: they return Extended here.
  - Original quirks are kept on purpose (see the comments at MatrixDecompose 0x4A5218, Ceil 0x4A6A6C,
    0x4A8078, PrepareSinCosCache 0x4A665C, 0x4A255C). }

interface

uses
  OSWVectorTypes;

type
  TRectangle = record
    Left, Top, Width, Height: Integer;
  end;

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

  PAffineVector = ^TAffineVector;
  TVector4i = array[0..3] of Integer;
  TVector3w = array[0..2] of Word;
  THomogeneousDblMatrix = array[0..3, 0..3] of Double;
  { ttScaleX, ttScaleY, ttScaleZ, ttShearXY, ttShearXZ, ttShearYZ, ttRotateX, ttRotateY, ttRotateZ,
    ttTranslateX, ttTranslateY, ttTranslateZ, ttPerspectiveX, ttPerspectiveY, ttPerspectiveZ, ttPerspectiveW }
  TTransformations = array[0..15] of Single;
  TEulerOrder = (eulXYZ, eulXZY, eulYXZ, eulYZX, eulZXY, eulZYX);
  TQuad3 = array[0..3] of TAffineVector;
  PLongWordArray4 = ^TLongWordArray4;
  TLongWordArray4 = array[0..3] of LongWord;
  PSingleArray4 = ^TSingleArray4;
  TSingleArray4 = array[0..3] of Single;

var
  { Data of the original unit (0x8F4A68..0x8F4C2C), same values. }
  XVector: TAffineVector = (1, 0, 0);               // 0x8F4A68
  YVector: TAffineVector = (0, 1, 0);               // 0x8F4A74
  ZVector: TAffineVector = (0, 0, 1);               // 0x8F4A80
  XYZVector: TAffineVector = (1, 1, 1);             // 0x8F4A8C
  NullVector: TAffineVector = (0, 0, 0);            // 0x8F4A98
  XHmgVector: TVector = (1, 0, 0, 0);               // 0x8F4AA4
  YHmgVector: TVector = (0, 1, 0, 0);               // 0x8F4AB4
  ZHmgVector: TVector = (0, 0, 1, 0);               // 0x8F4AC4
  WHmgVector: TVector = (0, 0, 0, 1);               // 0x8F4AD4
  XYZHmgVector: TVector = (1, 1, 1, 0);             // 0x8F4AE4
  XYZWHmgVector: TVector = (1, 1, 1, 1);            // 0x8F4AF4
  NullHmgVector: TVector = (0, 0, 0, 0);            // 0x8F4B04
  ZHmgPoint: TVector = (0, 0, 1, 1);                // 0x8F4B14
  WHmgPoint: TVector = (0, 0, 0, 1);                // 0x8F4B24
  NullHmgPoint: TVector = (0, 0, 0, 1);             // 0x8F4B34
  IdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)); // 0x8F4B44
  EmptyHmgMatrix: TMatrix = ((0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0));    // 0x8F4B84
  IdentityQuaternion: TQuaternion = (ImagPart: (0, 0, 0); RealPart: 1);                // 0x8F4BC4
  EPSILON: Single = 1E-40;                          // 0x8F4BD4
  EPSILON2: Single = 1E-30;                         // 0x8F4BD8
  cPI: Single = 3.141592654;                        // 0x8F4BDC
  cPIdiv180: Single = 0.017453292;                  // 0x8F4BE0
  c180divPI: Single = 57.29577951;                  // 0x8F4BE4
  c2PI: Single = 6.283185307;                       // 0x8F4BE8
  cPIdiv2: Single = 1.570796326;                    // 0x8F4BEC
  cPIdiv4: Single = 0.785398163;                    // 0x8F4BF0
  c3PIdiv4: Single = 2.35619449;                    // 0x8F4BF4
  cInv2PI: Single = 1 / 6.283185307;                // 0x8F4BF8
  cInv360: Single = 1 / 360;                        // 0x8F4BFC
  c180: Single = 180;                               // 0x8F4C00
  c360: Single = 360;                               // 0x8F4C04
  vSIMD: Byte = 0;                                  // 0x8F4C08
  cwChop: Word = $1F3F;                             // 0x8F4C0C
  cZero: Single = 0;                                // 0x8F4C10
  cOne: Single = 1;                                 // 0x8F4C14
  cEulerOrderRef: array[0..5, 0..2] of Byte = ((1, 2, 3), (1, 3, 2), (2, 1, 3), (3, 1, 2), (2, 3, 1), (3, 2, 1)); // 0x8F4C18
  cFastArcTan2Eps: Single = 1E-10;                  // 0x8F4C2C
  { Native names of the data used by other units. }
  G008F4BD4: Single absolute EPSILON;
  G008F4BE4: Single absolute c180divPI;

function Sub_004A211C(const S, T: Single): TTexPoint; overload;
function Sub_004A2130(const S, T: Single): TTexPoint; overload;
function Sub_004A2144(const X, Y, Z: Single): TAffineVector; overload;
procedure Sub_004A2144(out V: TAffineVector; const X, Y, Z: Single); overload;
function Sub_004A215C(const V: TVector): TAffineVector; overload;
procedure Sub_004A215C(const V: TVector; out R: TAffineVector); overload;
procedure Sub_004A2170(out V: TAffineVector; const X, Y, Z: Single); overload;
function Sub_004A2170(const X, Y, Z: Single): TAffineVector; overload;
procedure Sub_004A2188(out V: TAffineVector; const X, Y, Z: Single); overload;
function Sub_004A2188(const X, Y, Z: Single): TAffineVector; overload;
procedure Sub_004A21A0(var V: TAffineVector; const Src: TVector); overload;
procedure Sub_004A21B4(var V: TAffineVector; const Src: TAffineVector); overload;
procedure Sub_004A21B4(var V: TAffineVector; const Src: TVector); overload;
function Sub_004A21C8(const V: TAffineVector; const W: Single = 0): TVector; overload;
function Sub_004A21E8(const X, Y, Z: Single; const W: Single = 0): TVector; overload;
procedure Sub_004A21E8(out V: TVector; const X, Y, Z, W: Single); overload;
function Sub_004A2208(const X, Y, Z, W: Integer): TVector4i; overload;
function Sub_004A2224(const X, Y, Z: Single): TVector; overload;
function Sub_004A2244(const V: TAffineVector): TVector; overload;
procedure Sub_004A225C(var V: TVector; const X, Y, Z: Single; const W: Single = 0); overload;
procedure Sub_004A227C(var V: TVector; const Src: TAffineVector; const W: Single = 0); overload;
procedure Sub_004A229C(var V: TVector; const Src: TVector); overload;
procedure Sub_004A22B4(var V: TVector; const X, Y, Z: Single); overload;
procedure Sub_004A22D8(var V: TVector; const Src: TAffineVector); overload;
procedure Sub_004A22F4(var V: TAffineVector; const X, Y, Z: Single); overload;
procedure Sub_004A230C(var V: TVector; const Src: TAffineVector); overload;
procedure Sub_004A2328(var V: TVector); overload;
function Sub_004A2338(const V1, V2: TAffineVector): TAffineVector; overload;
procedure Sub_004A2354(const V1, V2: TAffineVector; var VR: TAffineVector); overload;
procedure Sub_004A2370(const V1, V2: TAffineVector; VR: PAffineVector); overload;
procedure Sub_004A2370(const V1, V2: TAffineVector; var VR: TAffineVector); overload;
function Sub_004A238C(const V1, V2: TVector): TVector; overload;
procedure Sub_004A238C(const V1, V2: TVector; var VR: TVector); overload;
function Sub_004A23D4(const V: TVector; const Value: Single): TAffineVector; overload;
procedure Sub_004A23F8(var V1: TAffineVector; const V2: TAffineVector); overload;
procedure Sub_004A2414(var V1: TAffineVector; const V2: TVector); overload;
procedure Sub_004A2430(var V1: TVector; const V2: TVector); overload;
procedure Sub_004A2478(var V: TAffineVector; const F: Single); overload;
procedure Sub_004A249C(const Src: Pointer; const Delta: TAffineVector; const Nb: Integer;
  Dest: Pointer); overload;
function Sub_004A2504(const V1, V2: TAffineVector): TAffineVector; overload;
procedure Sub_004A2504(const V1, V2: TAffineVector; var R: TAffineVector); overload;
procedure Sub_004A2520(const V1, V2: TAffineVector; var VR: TAffineVector); overload;
procedure Sub_004A253C(const V1, V2: TAffineVector; var VR: TVector); overload;
procedure Sub_004A255C(const V1: TVector; const V2: TAffineVector; var VR: TVector); overload;
function Sub_004A257C(const V1, V2: TVector): TVector; overload;
procedure Sub_004A257C(const V1, V2: TVector; var VR: TVector); overload;
procedure Sub_004A25C4(const V1, V2: TVector; var VR: TVector); overload;
function Sub_004A260C(const V: TVector; const Value: Single): TAffineVector; overload;
procedure Sub_004A2630(var V1: TAffineVector; const V2: TAffineVector); overload;
procedure Sub_004A264C(var V1: TVector; const V2: TVector); overload;
procedure Sub_004A2694(var VR: TAffineVector; const V: TAffineVector; var F: Single); overload;
procedure Sub_004A26B4(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix; const F: Single); overload;
procedure Sub_004A2718(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix; const F: Single); overload;
procedure Sub_004A2784(var VR: TAffineVector; const V: TAffineVector; var F: Single); overload;
procedure Sub_004A27A4(const V1, V2: TAffineVector; var VR: TAffineVector; const F: Single); overload;
function Sub_004A27A4(const V1, V2: TAffineVector; const F: Single): TAffineVector; overload;
function Sub_004A27D0(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector; overload;
procedure Sub_004A280C(var VR: TVector; const V: TVector; var F: Single); overload;
procedure Sub_004A2868(var VR: TAffineVector; const V: TAffineVector; var F: Single); overload;
function Sub_004A2888(const V1, V2: TVector; const F1, F2: Single): TVector; overload;
procedure Sub_004A28D4(const V1, V2: TVector; const F1, F2: Single; var VR: TVector); overload;
procedure Sub_004A2968(const V1, V2: TVector; const F: Single; var VR: TVector); overload;
function Sub_004A2968(const V1, V2: TVector; const F: Single): TVector; overload; { function form of 0x4A2968 (VR = Result) }
function Sub_004A29D0(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A29E8(const V1, V2: TVector): Extended; overload;
function Sub_004A2A08(const V1: TVector; const V2: TAffineVector): Extended; overload;
function Sub_004A2A20(const P, Origin, Direction: TAffineVector): Extended; overload;
function Sub_004A2A40(const P, Origin, Direction: TVector): Extended; overload;
function Sub_004A2A60(const V1, V2: TAffineVector): TAffineVector; overload;
procedure Sub_004A2A60(const V1, V2: TAffineVector; var VR: TAffineVector); overload;
function Sub_004A2A94(const V1, V2: TVector): TVector; overload;
procedure Sub_004A2ACC(const V1, V2: TVector; var VR: TVector); overload;
procedure Sub_004A2B04(const V1, V2: TVector; var VR: TAffineVector); overload;
procedure Sub_004A2B38(const V1, V2: TVector; var VR: TVector); overload;
function Sub_004A2B6C(const Start, Stop, T: Single): Single; overload;
function Sub_004A2B88(const Start, Stop, T: Single): Single; overload;
function Sub_004A2C00(const V1, V2: TAffineVector; const T: Single): TAffineVector; overload;
function Sub_004A2C34(const M1, M2: TMatrix; const T: Single): TMatrix; overload;
procedure Sub_004A2D38(const V1, V2: TAffineVector; const T: Single; var VR: TAffineVector); overload;
function Sub_004A2D38(const V1, V2: TAffineVector; const T: Single): TAffineVector; overload;
function Sub_004A2DB0(const V1, V2: TVector; const T: Single): TVector; overload;
procedure Sub_004A2DF4(const V1, V2: TVector; var VR: TVector; const T: Single); overload;
function Sub_004A2DF4(const V1, V2: TVector; const T: Single): TVector; overload;
function Sub_004A2E78(const V1, V2: TAffineVector; const T: Single): TAffineVector; overload;
procedure Sub_004A2F68(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer); overload;
procedure Sub_004A2FDC(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer); overload;
procedure Sub_004A3084(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer); overload;
procedure Sub_004A3140(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer); overload;
function Sub_004A31C8(const X, Y: Single): Extended; overload;
function Sub_004A31E0(const X, Y, Z: Single): Extended; overload;
function Sub_004A31FC(const V: TAffineVector): Extended; overload;
function Sub_004A3214(const V: TAffineVector): Extended; overload;
function Sub_004A3224(const V: TVector): Extended; overload;
function Sub_004A323C(const X, Y: Single): Single; overload;
function Sub_004A3264(const V: TAffineVector): Extended; overload;
function Sub_004A3278(const V: TVector): Extended; overload;
procedure Sub_004A328C(var V: TAffineVector); overload;
function Sub_004A3308(const V: TAffineVector): TAffineVector; overload;
procedure Sub_004A3384(List: Pointer; N: Integer); overload;
procedure Sub_004A3418(var V: TVector); overload;
function Sub_004A34A0(const V: TVector): TVector; overload;
function Sub_004A3528(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A3564(const V: TAffineVector): TAffineVector; overload;
function Sub_004A357C(const V: TVector): TVector; overload;
procedure Sub_004A359C(var V: TAffineVector); overload;
procedure Sub_004A35B4(var V: TVector); overload;
procedure Sub_004A35D4(var V: TAffineVector; const Factor: Single); overload;
procedure Sub_004A35F4(var V: TVector; const Factor: Single); overload;
procedure Sub_004A3648(var V: TAffineVector; const Factor: TAffineVector); overload;
procedure Sub_004A3664(var V: TVector; const Factor: TVector); overload;
function Sub_004A368C(const V: TAffineVector; const Factor: Single): TAffineVector; overload;
procedure Sub_004A368C(const V: TAffineVector; const Factor: Single; var VR: TAffineVector); overload;
procedure Sub_004A36AC(const V: TAffineVector; const Factor: Single; var VR: TAffineVector); overload;
function Sub_004A36CC(const V: TVector; const Factor: Single): TVector; overload;
procedure Sub_004A36F8(const V: TVector; const Factor: Single; var VR: TVector); overload;
function Sub_004A36F8(const V: TVector; const Factor: Single): TVector; overload;
function Sub_004A3724(const V1, V2: TAffineVector): TAffineVector; overload;
function Sub_004A3740(const V1, V2: TVector): TVector; overload;
function Sub_004A3768(const M1, M2: TMatrix): Boolean; overload;
function Sub_004A3830(const V1, V2: TVector): Boolean; overload;
function Sub_004A3858(const V1, V2: TAffineVector): Boolean; overload;
function Sub_004A3878(const V1, V2: TVector): Boolean; overload;
function Sub_004A389C(const V1, V2: TAffineVector): Boolean; overload;
function Sub_004A38BC(const V: TAffineVector): Boolean; overload;
function Sub_004A38F4(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A3910(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A3930(const V1, V2: TVector): Extended; overload;
function Sub_004A3950(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A396C(const V1, V2: TVector): Extended; overload;
function Sub_004A3988(const V1, V2: TAffineVector): Extended; overload;
function Sub_004A399C(const V1, V2: TVector): Extended; overload;
function Sub_004A39B0(const V1, V2: TVector): Single; overload;
function Sub_004A39D0(const V, N: TAffineVector): TAffineVector; overload;
function Sub_004A3A10(const V, N: TAffineVector): TAffineVector; overload;
procedure Sub_004A3A48(var V: TVector; const Axis: TAffineVector; const Angle: Single); overload;
procedure Sub_004A3A84(var V: TAffineVector; const Axis: TAffineVector; const Angle: Single); overload;
procedure Sub_004A3AC4(var V: TVector; const Axis: TAffineVector; const Angle: Single); overload;
function Sub_004A3B00(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector; overload;
function Sub_004A3B34(const V: TAffineVector; const Axis: TAffineVector; const Angle: Single): TAffineVector; overload;
function Sub_004A3B68(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector; overload;
procedure Sub_004A3B9C(var V: TAffineVector; const Alpha: Single); overload;
function Sub_004A3BE4(const V: TAffineVector; const Alpha: Single): TAffineVector; overload;
function Sub_004A3C30(const V: TAffineVector; const Alpha: Single): TAffineVector; overload;
function Sub_004A3C7C(const V: TAffineVector; const Alpha: Single): TAffineVector; overload;
function Sub_004A3CC8(const V: TAffineVector; const Alpha: Single): TAffineVector; overload;
function Sub_004A3D14(const V: TVector): TVector; overload;
procedure Sub_004A3D40(var Dest: THomogeneousDblMatrix; const Src: TMatrix); overload;
procedure Sub_004A3DB0(var Dest: TAffineMatrix; const Src: TMatrix); overload;
function Sub_004A3DE8(const V: TAffineVector): TMatrix; overload;
function Sub_004A3E0C(const V: TAffineVector): TMatrix; overload;
function Sub_004A3E30(const Scale, Offset: TVector): TMatrix; overload;
function Sub_004A3E68(const Sine, Cosine: Single): TMatrix; overload;
function Sub_004A3EAC(const Sine, Cosine: Single): TMatrix; overload;
function Sub_004A3EF0(const Sine, Cosine: Single): TMatrix; overload;
function Sub_004A3F34(const Axis: TAffineVector; const Angle: Single): TMatrix; overload;
function Sub_004A4040(const Axis: TVector; const Angle: Single): TMatrix; overload;
function Sub_004A405C(const M1, M2: TMatrix): TMatrix; overload;
procedure Sub_004A405C(const M1, M2: TMatrix; var MR: TMatrix); overload;
procedure Sub_004A4438(const M1, M2: TMatrix; var MR: TMatrix); overload;
function Sub_004A4814(const V: TVector; const M: TMatrix): TVector; overload;
function Sub_004A4910(const V: TAffineVector; const M: TMatrix): TAffineVector; overload;
procedure Sub_004A4964(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix); overload;
function Sub_004A49B8(const V: TAffineVector; const M: TMatrix): TAffineVector; overload;
procedure Sub_004A4A04(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix); overload;
function Sub_004A4A50(const V: TAffineVector; const M: TAffineMatrix): TAffineVector; overload;
function Sub_004A4AF4(const M: TAffineMatrix): Single; overload;
function Sub_004A4B34(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single; overload;
function Sub_004A4B7C(const M: TMatrix): Single; overload;
procedure Sub_004A4C3C(var M: TMatrix); overload;
procedure Sub_004A4F8C(var M: TMatrix; const Factor: Single); overload;
procedure Sub_004A4FC8(var M: TMatrix; const V: TAffineVector); overload;
procedure Sub_004A4FE8(var M: TMatrix); overload;
procedure Sub_004A5048(var M: TMatrix); overload;
procedure Sub_004A50B8(var M: TMatrix); overload;
procedure Sub_004A5110(const Src: TMatrix; var Dest: TMatrix; var Scale: Single); overload;
function Sub_004A5158(const M: TMatrix): TMatrix; overload;
function Sub_004A5218(const M: TMatrix; var Tran: TTransformations): Boolean; overload;
procedure Sub_004A5654(const P1, P2, P3: TAffineVector; var VR: TAffineVector); overload;
procedure Sub_004A569C(const P1, P2, P3: TAffineVector; var VR: TAffineVector); overload;
procedure Sub_004A56E4(const P1, P2, P3: TVector; var VR: TAffineVector); overload;
function Sub_004A572C(const Point, Normal: TAffineVector): THmgPlane; overload;
function Sub_004A5758(const Point, Normal: TVector): THmgPlane; overload;
function Sub_004A5784(const P1, P2, P3: TAffineVector): THmgPlane; overload;
procedure Sub_004A57B4(var Plane: THmgPlane); overload;
function Sub_004A57F4(const Plane: THmgPlane; const Point: TAffineVector): Extended; overload;
function Sub_004A5810(const Plane: THmgPlane; const Point: TVector): Extended; overload;
function Sub_004A582C(const Plane: THmgPlane; const Point: TAffineVector): Single; overload;
function Sub_004A5884(const Plane: THmgPlane; const Point: TAffineVector): Single; overload;
function Sub_004A592C(const Point, PlanePoint, PlaneNormal: TAffineVector): Single; overload;
function Sub_004A5954(const Point, PlanePoint, PlaneNormal: TVector): Single; overload;
function Sub_004A58DC(const Point, PlanePoint, PlaneNormal: TAffineVector): Boolean; overload;
function Sub_004A5904(const Point, PlanePoint, PlaneNormal: TVector): Boolean; overload;
function Sub_004A597C(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector; overload;
function Sub_004A59E8(const Point, LinePoint, LineDirection: TAffineVector): Single; overload;
function Sub_004A5A20(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; overload;
function Sub_004A5AD4(const Point, SegmentStart, SegmentStop: TAffineVector): Single; overload;
procedure Sub_004A5B0C(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector); overload;
function Sub_004A5D98(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single; overload;
function Sub_004A5DCC(const Imag: array of Single; const Real: Single): TQuaternion; overload;
function Sub_004A5DE8(const Q: TQuaternion): Single; overload;
procedure Sub_004A5E10(var Q: TQuaternion); overload;
function Sub_004A5E6C(const QL, QR: TQuaternion): TQuaternion; overload;
function Sub_004A5F08(Q: TQuaternion): TMatrix; overload;
function Sub_004A609C(const Angle: Single; const Axis: TAffineVector): TQuaternion; overload;
function Sub_004A610C(const X, Y, Z: Single; Order: TEulerOrder): TQuaternion; overload;
function Sub_004A61C8(const X, Y, Z: Single; Order: TEulerOrder): TQuaternion; overload;
function Sub_004A63D4(const X: Single): Extended; overload;
function Sub_004A63E4(const Base: Extended; const Exponent: Integer): Extended; overload;
function Sub_004A648C(const Base: Single; const Exponent: Integer): Extended; overload;
function Sub_004A6410(const Base, Exponent: Single): Single; overload;
function Sub_004A64B8(const Degrees: Extended): Extended; overload;
function Sub_004A64E4(const Degrees: Single): Extended; overload;
function Sub_004A64F4(const Radians: Extended): Extended; overload;
function Sub_004A6520(const Radians: Single): Extended; overload;
function Sub_004A6530(const Angle: Single): Single; overload;
function Sub_004A65BC(const Angle: Single): Single; overload;
procedure Sub_004A6624(const Theta: Extended; var Sine, Cosine: Extended); overload;
procedure Sub_004A6634(const Theta: Single; var Sine, Cosine: Single); overload;
procedure Sub_004A6644(const Theta, Radius: Single; var Sine, Cosine: Single); overload;
procedure Sub_004A665C(var S, C: array of Single; StartAngle, StopAngle: Single); overload;
function Sub_004A677C(const X: Extended): Extended; overload;
function Sub_004A67B8(const X: Single): Extended; overload;
function Sub_004A67D4(const X: Extended): Extended; overload;
function Sub_004A6810(const X: Single): Extended; overload;
function Sub_004A6828(const Y, X: Extended): Extended; overload;
function Sub_004A6838(const Y, X: Single): Extended; overload;
function Sub_004A6848(const Y, X: Single): Single; overload;
function Sub_004A6914(const X: Extended): Extended; overload;
function Sub_004A6924(const X: Single): Extended; overload;
function Sub_004A6934(const V: Single): Extended; overload;
function Sub_004A6970(const X, Y: Single): Extended; overload;
function Sub_004A698C(const V: Single): Integer; overload;
function Sub_004A69AC(const V: Extended): Extended; overload;
function Sub_004A69CC(const V: Single): Extended; overload;
function Sub_004A69D8(const V: Extended): Extended; overload;
function Sub_004A69FC(const V: Single): Extended; overload;
function Sub_004A6A20(const V: TAffineVector): TAffineVector; overload;
function Sub_004A6A5C(const V: Single): Integer; overload;
function Sub_004A6A6C(const V: Single): Integer; overload;
function Sub_004A6AA0(const V: Single): Integer; overload;
function Sub_004A6AD4(const V: Single): Integer; overload;
function Sub_004A6AF8(const V: Single): Integer; overload;
function Sub_004A6B30(const X, A, B: Single): Boolean; overload;
function Sub_004A6B7C(const A, B: Single): Single; overload;
function Sub_004A6BA4(const A, B: Extended): Extended; overload;
function Sub_004A6BEC(const A, B: Single): Single; overload;
function Sub_004A6C14(const A, B: Extended): Extended; overload;
function Sub_004A6C5C(const A, B, C: Single): Single; overload;
function Sub_004A6CD0(const A, B: Int64): Int64; overload;
function Sub_004A6D10(const A, B: Integer): Integer; overload;
function Sub_004A6D18(const A, B: Integer): Integer; overload;
function Sub_004A6D20(const P1, P2, P3: TAffineVector): Single; overload;
function Sub_004A6D7C(const V: TAffineVector): Single; overload;
function Sub_004A6D94(const V: TVector): Single; overload;
procedure Sub_004A6DAC(var V: TVector; const V1: TVector); overload;
function Sub_004A6DF0(const V, VMin, VMax: TVector): TVector; overload;
function Sub_004A6E54(const AValue, AMin, AMax: Integer): Integer; overload;
function Sub_004A6E64(const AValue, AMin, AMax: Single): Single; overload;
function Sub_004A6EC8(const AValue, AMin: Single): Single; overload;
function Sub_004A6EF0(const XP, YP: array of Single; const X, Y: Single): Boolean; overload;
procedure Sub_004A6F88(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word); overload;
function Sub_004A6FA4(const QStart, QEnd: TQuaternion; const T: Single): TQuaternion; overload;
procedure Sub_004A70FC(const M: TMatrix; var R: TAffineVector; Order: TEulerOrder); overload;
function Sub_004A74DC(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector;
  IntersectPoint: PVector = nil): Boolean; overload;
function Sub_004A758C(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector;
  IntersectPoint: PVector = nil; IntersectNormal: PVector = nil): Boolean; overload;
function Sub_004A76EC(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Integer; overload;
function Sub_004A77F8(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Boolean; overload;
function Sub_004A7890(P1, P2, P3: THmgPlane; var Point: TAffineVector): Boolean; overload;
function Sub_004A7A08(P1, P2, P3: THmgPlane; var Point: TVector): Boolean; overload;
function Sub_004A7B80(const Distance, Radius: Single): Single; overload;
function Sub_004A7BE0(const Point, Direction, Plane: TVector; IntersectPoint: PVector = nil): Integer; overload;
function Sub_004A7C6C(const Point, Direction: TAffineVector; const Plane: THmgPlane;
  IntersectPoint: PAffineVector = nil): Integer; overload;
function Sub_004A7D00(const MVP: TMatrix): TFrustum; overload;
function Sub_004A7E28(const Point: TAffineVector; const RCCI: TRenderContextClippingInfo;
  const Radius: Single): Boolean; overload;
function Sub_004A7E38(const Point: TAffineVector; const Frustum: TFrustum): Boolean; overload;
function Sub_004A7F04(const Point: TAffineVector; const Frustum: TFrustum): Boolean; overload;
function Sub_004A7FD0(const Point: TAffineVector; const Frustum: TFrustum; const Radius: Single): Boolean; overload;
function Sub_004A8078(const Point: TAffineVector; const A, B: TQuad3): Single; overload;
function Sub_004A825C(const Point: TAffineVector; const RCCI: TRenderContextClippingInfo;
  const Radius: Single): Boolean; overload;
function Sub_004A8448(const AMin, AMax: TAffineVector; const RCCI: TRenderContextClippingInfo): Boolean; overload;
function Sub_004A84A0(const PlanePoint, PlaneNormal: TAffineVector): TMatrix; overload;
function Sub_004A859C(const M: TMatrix; const V: TAffineVector): TMatrix; overload;
function Sub_004A862C(const V, AMin, AMax: Single): Word; overload;
function Sub_004A8694(const W: Word; const AMin, AMax: Single): Single; overload;
procedure Sub_004A86C8(const V: TAffineVector; var R: TVector3w; const AMin, AMax: Single); overload;
procedure Sub_004A870C(const W: TVector3w; var R: TAffineVector; const AMin, AMax: Single); overload;
function Sub_004A6D7C(const V: TVector): Single; overload;
function Sub_004A6D94(const V: TAffineVector): Single; overload;

{ Names of the routines in this repository's decomp/source recovery. }
function AffineVectorFromVector(const V: TVector): TAffineVector; overload;
function VectorMake(const V: TAffineVector; const W: Single = 0): TVector; overload;
function VectorSubtract3(const V1, V2: TAffineVector): TAffineVector; overload;
procedure VectorSubtractAffine(const V1, V2: TAffineVector; var VR: TVector); overload;
procedure VectorSubtractMixed(const V1: TVector; const V2: TAffineVector; var VR: TVector); overload;
procedure VectorCombine(const V1, V2: TVector; const F: Single; var VR: TVector); overload;
function VectorDot4(const V1, V2: TVector): Extended; overload;
function VectorDotMixed(const V1: TVector; const V2: TAffineVector): Extended; overload;
function VectorCross4(const V1, V2: TVector): TVector; overload;
procedure VectorCross4Into(const V1, V2: TVector; var VR: TVector); overload;
procedure VectorCrossMixed(const V1, V2: TVector; var VR: TAffineVector); overload;
procedure NormalizeVector3(var V: TAffineVector); overload;
function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector;
  IntersectPoint: PVector = nil; IntersectNormal: PVector = nil): Boolean; overload;
function AffineVectorMake(const X, Y, Z: Single): TAffineVector; overload;
procedure SetVector3(var V: TAffineVector; const Src: TVector); overload;
procedure SetVectorXYZ(var V: TAffineVector; const X, Y, Z: Single); overload;
function VectorAddScalar(const V: TVector; const Value: Single): TAffineVector; overload;
procedure AddVector3(var V1: TAffineVector; const V2: TAffineVector); overload;
procedure AddVector4(var V1: TAffineVector; const V2: TVector); overload;
function VectorSubtractScalar(const V: TVector; const Value: Single): TAffineVector; overload;
procedure ScaleVector(var V: TAffineVector; const Factor: TAffineVector); overload;
function VectorDistance2(const V1, V2: TAffineVector): Extended; overload;
function VectorTransform4(const V: TVector; const M: TMatrix): TVector; overload;
function VectorTransform3(const V: TAffineVector; const M: TMatrix): TAffineVector; overload;
function VectorTransformDirection(const V: TAffineVector; const M: TMatrix): TAffineVector; overload;
procedure SetAffineMatrix(var Dest: TAffineMatrix; const Src: TMatrix); overload;
function AffineMatrixDeterminant(const M: TAffineMatrix): Single; overload;
function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single; overload;
procedure ScaleMatrix(var M: TMatrix; const Factor: Single); overload;
procedure TranslateMatrix(var M: TMatrix; const V: TAffineVector); overload;
procedure TransposeMatrix(var M: TMatrix); overload;
procedure TransposeScaleMatrix3(const Src: TMatrix; var Dest: TMatrix; var Scale: Single); overload;
function QuaternionMultiply(const QL, QR: TQuaternion): TQuaternion; overload;
function MatrixDeterminant(const M: TMatrix): Single; overload;
procedure AdjointMatrix(var M: TMatrix); overload;
procedure InvertMatrix(var M: TMatrix); overload;
function VectorNorm4(const V: TVector): Extended; overload;
procedure NormalizeVector4(var V: TVector); overload;
procedure NormalizeMatrix(var M: TMatrix); overload;
function AnglePreservingMatrixInvert(const M: TMatrix): TMatrix; overload;
function QuaternionMagnitude(const Q: TQuaternion): Single; overload;
procedure NormalizeQuaternion(var Q: TQuaternion); overload;
function QuaternionToMatrix(Q: TQuaternion): TMatrix; overload;
function VectorNorm3(const V: TAffineVector): Extended; overload;
procedure ScaleVectorScalar(var V: TAffineVector; const Factor: Single); overload;
procedure VectorSubtract3Into(const V1, V2: TAffineVector; var VR: TAffineVector); overload;
function VectorDot3(const V1, V2: TAffineVector): Extended; overload;
function VectorScale3(const V: TAffineVector; const Factor: Single): TAffineVector; overload;
function VectorAdd3(const V1, V2: TAffineVector): TAffineVector; overload;
function VectorDistance3(const V1, V2: TAffineVector): Extended; overload;
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector); overload;
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single; overload;
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector; overload;
function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single; overload;
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; overload;
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single; overload;
procedure VectorSubtract4Into(const V1, V2: TVector; var VR: TVector); overload;
function PointProject(const P, Origin, Direction: TVector): Extended; overload;
function VectorDistanceSquared4(const V1, V2: TVector): Extended; overload;
function PlaneEvaluatePoint(const Plane: THmgPlane; const Point: TVector): Extended; overload;
procedure CombineVector4(var VR: TVector; const V: TVector; var F: Single); overload;
function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector;
  IntersectPoint: PVector = nil): Boolean; overload;
function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Integer; overload;
function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector = nil): Integer; overload;

implementation

uses
  D7Compare, Math, D7Math;

{ ---- x87 behaviour helpers (Pascal; same results as the original instructions) ---- }

type
  TExtBytes = array[0..9] of Byte;
  { Array views of the vector-list routines (the public array types belong to OSWVectorLists). }
  TAffineVectorArray = array[0..MaxInt shr 5] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;

var
  cXPi, cX2Pi, cXPIdiv180, cX180divPI, cXSmallAngle, cX1e5, cX099999: Extended;

const
  cOneSingle: Single = 1;
  cHalf: Single = 0.5;
  cTwo: Single = 2;
  cMinusTwo: Single = -2;
  c90: Single = 90;
  c65535: Single = 65535;

procedure SetExt(var X: Extended; const B: TExtBytes; const Fallback: Double);
begin
{$ifdef CPU386}
  Move(B[0], X, 10);
{$else}
  X := Fallback;
{$endif}
end;

{ fistp dword with the chop control word $1F3F (all exceptions masked): out of range or NaN gives the integer
  indefinite value and leaves the invalid-operation flag set; the caller's control word is reloaded after it, so
  the next x87 instruction raises it under the game's control word (0x4A698C: fnstcw / fldcw cwChop / fistp /
  fldcw). }
{$IFDEF CPUI386}
{$asmmode intel}
function X87TruncToIntAsm(X: Extended): Integer; assembler;
asm
  sub esp, 8
  fnstcw word ptr [esp]
  fldcw word ptr [cwChop]
  fld tbyte ptr [X]
  fistp dword ptr [esp + 4]
  fldcw word ptr [esp]
  pop ecx
  pop eax
end;

function X87TruncToInt(const X: Extended): Integer;
begin
  Result := X87TruncToIntAsm(X);
end;
{$ELSE}
function X87TruncToInt(const X: Extended): Integer;
begin
  if (X > -2147483649.0) and (X < 2147483648.0) then
    Result := Trunc(X)
  else
    Result := Low(Integer);
end;
{$ENDIF}

{ fistp dword in the current (round-to-nearest-even) mode (0x4A6A5C). Out of range: the invalid-operation
  exception under the game's control word, the integer indefinite $80000000 when it is masked }
{$IFDEF CPUI386}
{$asmmode intel}
function X87RoundToInt(X: Extended): Integer; assembler;
asm
  push eax
  fld tbyte ptr [X]
  fistp dword ptr [esp]
  pop eax
end;
{$ELSE}
function X87RoundToInt(const X: Extended): Integer;
begin
  if (X >= -2147483648.5) and (X < 2147483647.5) then
    Result := Round(X)
  else
    Result := Low(Integer);
end;
{$ENDIF}

{ frndint in the current (round-to-nearest-even) mode: keeps the sign of a zero result (-0.3 -> -0) and NaN /
  INF as they are, as the instruction does (Round gave +0 and raised on NaN) }
{$IFDEF CPUI386}
{$asmmode intel}
function X87RndInt(X: Extended): Extended; assembler;
asm
  fld tbyte ptr [X]
  frndint
end;
{$ELSE}
function X87RndInt(const X: Extended): Extended;
begin
  if Abs(X) < 4503599627370496.0 then
    Result := Round(X)
  else
    Result := X;
end;
{$ENDIF}

{ System Sin/Cos of the original (@SIN 0x40342C / @COS 0x403404): fsin/fcos, 0 when the argument is out of the
  x87 range; INF / NaN raise as the instruction does (D7Math) }
function X87Sin(const X: Extended): Extended;
begin
  Result := D7Sin(X);
end;

function X87Cos(const X: Extended): Extended;
begin
  Result := D7Cos(X);
end;

{ ---- 0x4A211C .. 0x4A29D0: constructors, add, subtract, combine ---- }

function Sub_004A211C(const S, T: Single): TTexPoint;
begin
  Result.S := S;
  Result.T := T;
end;

function Sub_004A2130(const S, T: Single): TTexPoint;
begin
  Result.S := S;
  Result.T := T;
end;

function Sub_004A2144(const X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;

procedure Sub_004A2144(out V: TAffineVector; const X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
end;

function Sub_004A215C(const V: TVector): TAffineVector;
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
end;

procedure Sub_004A215C(const V: TVector; out R: TAffineVector);
begin
  R[0] := V[0];
  R[1] := V[1];
  R[2] := V[2];
end;

procedure Sub_004A2170(out V: TAffineVector; const X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
end;

function Sub_004A2170(const X, Y, Z: Single): TAffineVector;
begin
  Sub_004A2170(Result, X, Y, Z);
end;

procedure Sub_004A2188(out V: TAffineVector; const X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
end;

function Sub_004A2188(const X, Y, Z: Single): TAffineVector;
begin
  Sub_004A2188(Result, X, Y, Z);
end;

procedure Sub_004A21A0(var V: TAffineVector; const Src: TVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
end;

procedure Sub_004A21B4(var V: TAffineVector; const Src: TAffineVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
end;

procedure Sub_004A21B4(var V: TAffineVector; const Src: TVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
end;

function Sub_004A21C8(const V: TAffineVector; const W: Single): TVector;
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
  Result[3] := W;
end;

function Sub_004A21E8(const X, Y, Z: Single; const W: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;

procedure Sub_004A21E8(out V: TVector; const X, Y, Z, W: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
  V[3] := W;
end;

function Sub_004A2208(const X, Y, Z, W: Integer): TVector4i;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;

function Sub_004A2224(const X, Y, Z: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := 1;
end;

function Sub_004A2244(const V: TAffineVector): TVector;
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
  Result[3] := 1;
end;

procedure Sub_004A225C(var V: TVector; const X, Y, Z: Single; const W: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
  V[3] := W;
end;

procedure Sub_004A227C(var V: TVector; const Src: TAffineVector; const W: Single);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
  V[3] := W;
end;

procedure Sub_004A229C(var V: TVector; const Src: TVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
  V[3] := Src[3];
end;

procedure Sub_004A22B4(var V: TVector; const X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
  V[3] := cOne;
end;

procedure Sub_004A22D8(var V: TVector; const Src: TAffineVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
  V[3] := cOne;
end;

procedure Sub_004A22F4(var V: TAffineVector; const X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
end;

procedure Sub_004A230C(var V: TVector; const Src: TAffineVector);
begin
  V[0] := Src[0];
  V[1] := Src[1];
  V[2] := Src[2];
  V[3] := cZero;
end;

procedure Sub_004A2328(var V: TVector);
begin
  PLongWord(@V[0])^ := 0;
  PLongWord(@V[1])^ := 0;
  PLongWord(@V[2])^ := 0;
  PLongWord(@V[3])^ := 0;
end;

function Sub_004A2338(const V1, V2: TAffineVector): TAffineVector;
begin
  Result[0] := V1[0] + V2[0];
  Result[1] := V1[1] + V2[1];
  Result[2] := V1[2] + V2[2];
end;

procedure Sub_004A2354(const V1, V2: TAffineVector; var VR: TAffineVector);
begin
  VR[0] := V1[0] + V2[0];
  VR[1] := V1[1] + V2[1];
  VR[2] := V1[2] + V2[2];
end;

procedure Sub_004A2370(const V1, V2: TAffineVector; VR: PAffineVector);
begin
  VR^[0] := V1[0] + V2[0];
  VR^[1] := V1[1] + V2[1];
  VR^[2] := V1[2] + V2[2];
end;

procedure Sub_004A2370(const V1, V2: TAffineVector; var VR: TAffineVector);
begin
  Sub_004A2370(V1, V2, @VR);
end;

{ x87 path only (vSIMD = 0; the 3DNow! path of the original is not ported). }
function Sub_004A238C(const V1, V2: TVector): TVector;
begin
  Result[0] := V1[0] + V2[0];
  Result[1] := V1[1] + V2[1];
  Result[2] := V1[2] + V2[2];
  Result[3] := V1[3] + V2[3];
end;

procedure Sub_004A238C(const V1, V2: TVector; var VR: TVector);
begin
  VR[0] := V1[0] + V2[0];
  VR[1] := V1[1] + V2[1];
  VR[2] := V1[2] + V2[2];
  VR[3] := V1[3] + V2[3];
end;

function Sub_004A23D4(const V: TVector; const Value: Single): TAffineVector;
begin
  Result[0] := V[0] + Value;
  Result[1] := V[1] + Value;
  Result[2] := V[2] + Value;
end;

procedure Sub_004A23F8(var V1: TAffineVector; const V2: TAffineVector);
begin
  V1[0] := V1[0] + V2[0];
  V1[1] := V1[1] + V2[1];
  V1[2] := V1[2] + V2[2];
end;

procedure Sub_004A2414(var V1: TAffineVector; const V2: TVector);
begin
  V1[0] := V1[0] + V2[0];
  V1[1] := V1[1] + V2[1];
  V1[2] := V1[2] + V2[2];
end;

procedure Sub_004A2430(var V1: TVector; const V2: TVector);
begin
  V1[0] := V1[0] + V2[0];
  V1[1] := V1[1] + V2[1];
  V1[2] := V1[2] + V2[2];
  V1[3] := V1[3] + V2[3];
end;

procedure Sub_004A2478(var V: TAffineVector; const F: Single);
begin
  V[0] := V[0] + F;
  V[1] := V[1] + F;
  V[2] := V[2] + F;
end;

procedure Sub_004A249C(const Src: Pointer; const Delta: TAffineVector; const Nb: Integer;
  Dest: Pointer);
var
  Src_: PAffineVectorArray absolute Src;
  Dest_: PAffineVectorArray absolute Dest;
  S, D: PAffineVector;
  N: Integer;
begin
  N := Nb;
  if N = 0 then Exit;
  S := PAffineVector(Src_);
  D := PAffineVector(Dest_);
  repeat
    D^[0] := S^[0] + Delta[0];
    D^[1] := S^[1] + Delta[1];
    D^[2] := S^[2] + Delta[2];
    Inc(S);
    Inc(D);
    Dec(N);
  until N = 0;
end;

function Sub_004A2504(const V1, V2: TAffineVector): TAffineVector;
begin
  Result[0] := V1[0] - V2[0];
  Result[1] := V1[1] - V2[1];
  Result[2] := V1[2] - V2[2];
end;

procedure Sub_004A2504(const V1, V2: TAffineVector; var R: TAffineVector);
begin
  R[0] := V1[0] - V2[0];
  R[1] := V1[1] - V2[1];
  R[2] := V1[2] - V2[2];
end;

procedure Sub_004A2520(const V1, V2: TAffineVector; var VR: TAffineVector);
begin
  VR[0] := V1[0] - V2[0];
  VR[1] := V1[1] - V2[1];
  VR[2] := V1[2] - V2[2];
end;

procedure Sub_004A253C(const V1, V2: TAffineVector; var VR: TVector);
begin
  VR[0] := V1[0] - V2[0];
  VR[1] := V1[1] - V2[1];
  VR[2] := V1[2] - V2[2];
  PLongWord(@VR[3])^ := 0;
end;

procedure Sub_004A255C(const V1: TVector; const V2: TAffineVector; var VR: TVector);
begin
  VR[0] := V1[0] - V2[0];
  VR[1] := V1[1] - V2[1];
  VR[2] := V1[2] - V2[2];
  { Original quirk: stores the address of V1 (register EAX) into VR[3], not V1[3]. }
  PLongWord(@VR[3])^ := LongWord(PtrUInt(@V1));
end;

function Sub_004A257C(const V1, V2: TVector): TVector;
begin
  Result[0] := V1[0] - V2[0];
  Result[1] := V1[1] - V2[1];
  Result[2] := V1[2] - V2[2];
  Result[3] := V1[3] - V2[3];
end;

procedure Sub_004A257C(const V1, V2: TVector; var VR: TVector);
begin
  VR[0] := V1[0] - V2[0];
  VR[1] := V1[1] - V2[1];
  VR[2] := V1[2] - V2[2];
  VR[3] := V1[3] - V2[3];
end;

procedure Sub_004A25C4(const V1, V2: TVector; var VR: TVector);
begin
  VR[0] := V1[0] - V2[0];
  VR[1] := V1[1] - V2[1];
  VR[2] := V1[2] - V2[2];
  VR[3] := V1[3] - V2[3];
end;

function Sub_004A260C(const V: TVector; const Value: Single): TAffineVector;
begin
  Result[0] := V[0] - Value;
  Result[1] := V[1] - Value;
  Result[2] := V[2] - Value;
end;

procedure Sub_004A2630(var V1: TAffineVector; const V2: TAffineVector);
begin
  V1[0] := V1[0] - V2[0];
  V1[1] := V1[1] - V2[1];
  V1[2] := V1[2] - V2[2];
end;

procedure Sub_004A264C(var V1: TVector; const V2: TVector);
begin
  V1[0] := V1[0] - V2[0];
  V1[1] := V1[1] - V2[1];
  V1[2] := V1[2] - V2[2];
  V1[3] := V1[3] - V2[3];
end;

procedure Sub_004A2694(var VR: TAffineVector; const V: TAffineVector; var F: Single);
begin
  VR[0] := V[0] * F + VR[0];
  VR[1] := V[1] * F + VR[1];
  VR[2] := V[2] * F + VR[2];
end;

procedure Sub_004A26B4(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix; const F: Single);
begin
  VR[0] := (V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0]) * F + VR[0];
  VR[1] := (V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1]) * F + VR[1];
  VR[2] := (V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2]) * F + VR[2];
end;

procedure Sub_004A2718(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix; const F: Single);
begin
  VR[0] := (V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0] + M[3][0]) * F + VR[0];
  VR[1] := (V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1] + M[3][1]) * F + VR[1];
  VR[2] := (V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2] + M[3][2]) * F + VR[2];
end;

procedure Sub_004A2784(var VR: TAffineVector; const V: TAffineVector; var F: Single);
begin
  VR[0] := V[0] * F + VR[0];
  VR[1] := V[1] * F + VR[1];
  VR[2] := V[2] * F + VR[2];
end;

procedure Sub_004A27A4(const V1, V2: TAffineVector; var VR: TAffineVector; const F: Single);
begin
  VR[0] := V2[0] * F + V1[0];
  VR[1] := V2[1] * F + V1[1];
  VR[2] := V2[2] * F + V1[2];
end;

function Sub_004A27A4(const V1, V2: TAffineVector; const F: Single): TAffineVector;
begin
  Sub_004A27A4(V1, V2, Result, F);
end;

function Sub_004A27D0(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector;
begin
  Result[0] := F1 * V1[0] + F2 * V2[0];
  Result[1] := F1 * V1[1] + F2 * V2[1];
  Result[2] := F1 * V1[2] + F2 * V2[2];
end;

procedure Sub_004A280C(var VR: TVector; const V: TVector; var F: Single);
begin
  VR[0] := V[0] * F + VR[0];
  VR[1] := V[1] * F + VR[1];
  VR[2] := V[2] * F + VR[2];
  VR[3] := V[3] * F + VR[3];
end;

procedure Sub_004A2868(var VR: TAffineVector; const V: TAffineVector; var F: Single);
begin
  VR[0] := V[0] * F + VR[0];
  VR[1] := V[1] * F + VR[1];
  VR[2] := V[2] * F + VR[2];
end;

function Sub_004A2888(const V1, V2: TVector; const F1, F2: Single): TVector;
begin
  Result[0] := F1 * V1[0] + F2 * V2[0];
  Result[1] := F1 * V1[1] + F2 * V2[1];
  Result[2] := F1 * V1[2] + F2 * V2[2];
  Result[3] := F1 * V1[3] + F2 * V2[3];
end;

procedure Sub_004A28D4(const V1, V2: TVector; const F1, F2: Single; var VR: TVector);
begin
  VR[0] := V1[0] * F1 + V2[0] * F2;
  VR[1] := V1[1] * F1 + V2[1] * F2;
  VR[2] := V1[2] * F1 + V2[2] * F2;
  VR[3] := V1[3] * F1 + V2[3] * F2;
end;

function Sub_004A2968(const V1, V2: TVector; const F: Single): TVector;
begin
  Sub_004A2968(V1, V2, F, Result);
end;

procedure Sub_004A2968(const V1, V2: TVector; const F: Single; var VR: TVector);
begin
  VR[0] := V2[0] * F + V1[0];
  VR[1] := V2[1] * F + V1[1];
  VR[2] := V2[2] * F + V1[2];
  VR[3] := V2[3] * F + V1[3];
end;

{ ---- 0x4A29D0 .. 0x4A4A50: dot/cross, lerp, length, normalize, scale, compare, rotate, matrices ---- }

function Sub_004A29D0(const V1, V2: TAffineVector): Extended;
begin
  Result := V1[0] * V2[0] + V1[1] * V2[1] + V1[2] * V2[2];
end;

function Sub_004A29E8(const V1, V2: TVector): Extended;
begin
  Result := V1[0] * V2[0] + V1[1] * V2[1] + V1[2] * V2[2] + V1[3] * V2[3];
end;

function Sub_004A2A08(const V1: TVector; const V2: TAffineVector): Extended;
begin
  Result := V1[0] * V2[0] + V1[1] * V2[1] + V1[2] * V2[2];
end;

function Sub_004A2A20(const P, Origin, Direction: TAffineVector): Extended;
begin
  Result := (P[0] - Origin[0]) * Direction[0] + (P[1] - Origin[1]) * Direction[1] +
    (P[2] - Origin[2]) * Direction[2];
end;

function Sub_004A2A40(const P, Origin, Direction: TVector): Extended;
begin
  Result := (P[0] - Origin[0]) * Direction[0] + (P[1] - Origin[1]) * Direction[1] +
    (P[2] - Origin[2]) * Direction[2];
end;

function Sub_004A2A60(const V1, V2: TAffineVector): TAffineVector;
begin
  Result[0] := V1[1] * V2[2] - V1[2] * V2[1];
  Result[1] := V1[2] * V2[0] - V1[0] * V2[2];
  Result[2] := V1[0] * V2[1] - V1[1] * V2[0];
end;

procedure Sub_004A2A60(const V1, V2: TAffineVector; var VR: TAffineVector);
begin
  VR[0] := V1[1] * V2[2] - V1[2] * V2[1];
  VR[1] := V1[2] * V2[0] - V1[0] * V2[2];
  VR[2] := V1[0] * V2[1] - V1[1] * V2[0];
end;

function Sub_004A2A94(const V1, V2: TVector): TVector;
begin
  Result[0] := V1[1] * V2[2] - V1[2] * V2[1];
  Result[1] := V1[2] * V2[0] - V1[0] * V2[2];
  Result[2] := V1[0] * V2[1] - V1[1] * V2[0];
  Result[3] := 0;
end;

procedure Sub_004A2ACC(const V1, V2: TVector; var VR: TVector);
begin
  VR[0] := V1[1] * V2[2] - V1[2] * V2[1];
  VR[1] := V1[2] * V2[0] - V1[0] * V2[2];
  VR[2] := V1[0] * V2[1] - V1[1] * V2[0];
  VR[3] := 0;
end;

procedure Sub_004A2B04(const V1, V2: TVector; var VR: TAffineVector);
begin
  VR[0] := V1[1] * V2[2] - V1[2] * V2[1];
  VR[1] := V1[2] * V2[0] - V1[0] * V2[2];
  VR[2] := V1[0] * V2[1] - V1[1] * V2[0];
end;

procedure Sub_004A2B38(const V1, V2: TVector; var VR: TVector);
begin
  VR[0] := V1[1] * V2[2] - V1[2] * V2[1];
  VR[1] := V1[2] * V2[0] - V1[0] * V2[2];
  VR[2] := V1[0] * V2[1] - V1[1] * V2[0];
end;

function Sub_004A2B6C(const Start, Stop, T: Single): Single;
begin
  Result := (Stop - Start) * T + Start;
end;

function Sub_004A2B88(const Start, Stop, T: Single): Single;
var
  D: Single;
begin
  D := Stop - Start;
  if cXPi >= D then                         { fld Pi, fcomp D, jae: NaN goes to the other branch }
  begin
    if -cXPi > D then
      D := D + c2PI;
  end
  else
    D := -D - c2PI;
  Result := D * T + Start;
end;

function Sub_004A2C00(const V1, V2: TAffineVector; const T: Single): TAffineVector;
begin
  Result[0] := (V2[0] - V1[0]) * T + V1[0];
  Result[1] := (V2[1] - V1[1]) * T + V1[1];
  Result[2] := (V2[2] - V1[2]) * T + V1[2];
end;

function Sub_004A2C34(const M1, M2: TMatrix; const T: Single): TMatrix;
var
  I, J: Integer;
begin
  for J := 0 to 3 do
    for I := 0 to 3 do
      Result[I][J] := (M2[I][J] - M1[I][J]) * T + M1[I][J];
end;

procedure Sub_004A2D38(const V1, V2: TAffineVector; const T: Single; var VR: TAffineVector);
begin
  VR[0] := (V2[0] - V1[0]) * T + V1[0];
  VR[1] := (V2[1] - V1[1]) * T + V1[1];
  VR[2] := (V2[2] - V1[2]) * T + V1[2];
end;

function Sub_004A2D38(const V1, V2: TAffineVector; const T: Single): TAffineVector;
begin
  Sub_004A2D38(V1, V2, T, Result);
end;

function Sub_004A2DB0(const V1, V2: TVector; const T: Single): TVector;
begin
  Result[0] := (V2[0] - V1[0]) * T + V1[0];
  Result[1] := (V2[1] - V1[1]) * T + V1[1];
  Result[2] := (V2[2] - V1[2]) * T + V1[2];
  Result[3] := (V2[3] - V1[3]) * T + V1[3];
end;

procedure Sub_004A2DF4(const V1, V2: TVector; var VR: TVector; const T: Single);
begin
  VR[0] := (V2[0] - V1[0]) * T + V1[0];
  VR[1] := (V2[1] - V1[1]) * T + V1[1];
  VR[2] := (V2[2] - V1[2]) * T + V1[2];
  VR[3] := (V2[3] - V1[3]) * T + V1[3];
end;

function Sub_004A2DF4(const V1, V2: TVector; const T: Single): TVector;
begin
  Sub_004A2DF4(V1, V2, Result, T);
end;

function Sub_004A2E78(const V1, V2: TAffineVector; const T: Single): TAffineVector;
var
  Q1, Q2, QR: TQuaternion;
  M: TMatrix;
  Tran: TTransformations;
begin
  if Sub_004A3858(V1, V2) then
  begin
    Result[0] := V1[0];
    Result[1] := V1[1];
    Result[2] := V1[2];
  end
  else
  begin
    Q1 := Sub_004A61C8(Sub_004A6520(V1[0]), Sub_004A6520(V1[1]), Sub_004A6520(V1[2]), eulZYX);
    Q2 := Sub_004A61C8(Sub_004A6520(V2[0]), Sub_004A6520(V2[1]), Sub_004A6520(V2[2]), eulZYX);
    QR := Sub_004A6FA4(Q1, Q2, T);
    M := Sub_004A5F08(QR);
    Sub_004A5218(M, Tran);
    Result[0] := Tran[6];
    Result[1] := Tran[7];
    Result[2] := Tran[8];
  end;
end;

{ 3DNow!-only helpers of the original; vSIMD is always 0 in the port, the math is kept for completeness. }
procedure Sub_004A2F68(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer);
var
  S1: PVectorArray absolute Src1;
  S2: PVectorArray absolute Src2;
  D: PVectorArray absolute Dest;
  I: Integer;
begin
  for I := 0 to N - 1 do
  begin
    D^[I][0] := (S2^[I][0] - S1^[I][0]) * T + S1^[I][0];
    D^[I][1] := (S2^[I][1] - S1^[I][1]) * T + S1^[I][1];
    D^[I][2] := (S2^[I][2] - S1^[I][2]) * T + S1^[I][2];
    D^[I][3] := (S2^[I][3] - S1^[I][3]) * T + S1^[I][3];
  end;
end;

procedure Sub_004A2FDC(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer);
var
  S1: PVectorArray absolute Src1;
  S2: PVectorArray absolute Src2;
  D: PVectorArray absolute Dest;
  I: Integer;
begin
  if vSIMD = 1 then
  begin
    Sub_004A2F68(Src1, Src2, T, N, Dest);
    Exit;
  end;
  for I := 0 to N - 1 do
  begin
    D^[I][0] := (S2^[I][0] - S1^[I][0]) * T + S1^[I][0];
    D^[I][1] := (S2^[I][1] - S1^[I][1]) * T + S1^[I][1];
    D^[I][2] := (S2^[I][2] - S1^[I][2]) * T + S1^[I][2];
    D^[I][3] := (S2^[I][3] - S1^[I][3]) * T + S1^[I][3];
  end;
end;

procedure Sub_004A3084(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer);
var
  S1: PAffineVectorArray absolute Src1;
  S2: PAffineVectorArray absolute Src2;
  D: PAffineVectorArray absolute Dest;
  I: Integer;
begin
  for I := 0 to N - 1 do
    Sub_004A2D38(S1^[I], S2^[I], T, D^[I]);
end;

procedure Sub_004A3140(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer);
var
  S1: PAffineVectorArray absolute Src1;
  S2: PAffineVectorArray absolute Src2;
  D: PAffineVectorArray absolute Dest;
  I: Integer;
begin
  if vSIMD = 1 then
  begin
    Sub_004A3084(Src1, Src2, T, N, Dest);
    Exit;
  end;
  for I := 0 to N - 1 do
  begin
    D^[I][0] := (S2^[I][0] - S1^[I][0]) * T + S1^[I][0];
    D^[I][1] := (S2^[I][1] - S1^[I][1]) * T + S1^[I][1];
    D^[I][2] := (S2^[I][2] - S1^[I][2]) * T + S1^[I][2];
  end;
end;
function Sub_004A31C8(const X, Y: Single): Extended;
begin
  Result := Sqrt(X * X + Y * Y);
end;

function Sub_004A31E0(const X, Y, Z: Single): Extended;
begin
  Result := Sqrt(X * X + Y * Y + Z * Z);
end;

function Sub_004A31FC(const V: TAffineVector): Extended;
begin
  Result := Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
end;

function Sub_004A3214(const V: TAffineVector): Extended;
begin
  Result := Sqrt(V[0] * V[0] + V[2] * V[2]);
end;

function Sub_004A3224(const V: TVector): Extended;
begin
  Result := Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
end;

function Sub_004A323C(const X, Y: Single): Single;
var
  T: Extended;
begin
  T := X * X;
  Result := Y * Y + T;
end;

function Sub_004A3264(const V: TAffineVector): Extended;
begin
  Result := V[0] * V[0] + V[1] * V[1] + V[2] * V[2];
end;

function Sub_004A3278(const V: TVector): Extended;
begin
  Result := V[0] * V[0] + V[1] * V[1] + V[2] * V[2];
end;

procedure Sub_004A328C(var V: TAffineVector);
var
  L: Extended;
begin
  L := 1 / Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  V[0] := L * V[0];
  V[1] := L * V[1];
  V[2] := L * V[2];
end;

function Sub_004A3308(const V: TAffineVector): TAffineVector;
var
  L: Extended;
begin
  L := 1 / Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  Result[0] := L * V[0];
  Result[1] := L * V[1];
  Result[2] := L * V[2];
end;

procedure Sub_004A3384(List: Pointer; N: Integer);
var
  P: PAffineVector;
begin
  if N = 0 then Exit;
  P := PAffineVector(List);
  repeat
    Sub_004A328C(P^);
    Inc(P);
    Dec(N);
  until N = 0;
end;

procedure Sub_004A3418(var V: TVector);
var
  L: Extended;
begin
  L := 1 / Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  V[0] := L * V[0];
  V[1] := L * V[1];
  V[2] := L * V[2];
  PLongWord(@V[3])^ := 0;
end;

function Sub_004A34A0(const V: TVector): TVector;
var
  L: Extended;
begin
  L := 1 / Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  Result[0] := L * V[0];
  Result[1] := L * V[1];
  Result[2] := L * V[2];
  PLongWord(@Result[3])^ := 0;
end;

function Sub_004A3528(const V1, V2: TAffineVector): Extended;
var
  A, B, D: Extended;
begin
  A := V1[0] * V1[0];
  D := V1[0] * V2[0];
  B := V2[0] * V2[0];
  A := A + V1[1] * V1[1];
  D := D + V1[1] * V2[1];
  B := B + V2[1] * V2[1];
  A := A + V1[2] * V1[2];
  D := D + V1[2] * V2[2];
  B := B + V2[2] * V2[2];
  Result := D / Sqrt(A * B);
end;

function Sub_004A3564(const V: TAffineVector): TAffineVector;
begin
  Result[0] := -V[0];
  Result[1] := -V[1];
  Result[2] := -V[2];
end;

function Sub_004A357C(const V: TVector): TVector;
begin
  Result[0] := -V[0];
  Result[1] := -V[1];
  Result[2] := -V[2];
  Result[3] := -V[3];
end;

procedure Sub_004A359C(var V: TAffineVector);
begin
  V[0] := -V[0];
  V[1] := -V[1];
  V[2] := -V[2];
end;

procedure Sub_004A35B4(var V: TVector);
begin
  V[0] := -V[0];
  V[1] := -V[1];
  V[2] := -V[2];
  V[3] := -V[3];
end;

procedure Sub_004A35D4(var V: TAffineVector; const Factor: Single);
begin
  V[0] := V[0] * Factor;
  V[1] := V[1] * Factor;
  V[2] := V[2] * Factor;
end;

procedure Sub_004A35F4(var V: TVector; const Factor: Single);
begin
  V[0] := V[0] * Factor;
  V[1] := V[1] * Factor;
  V[2] := V[2] * Factor;
  V[3] := V[3] * Factor;
end;

procedure Sub_004A3648(var V: TAffineVector; const Factor: TAffineVector);
begin
  V[0] := V[0] * Factor[0];
  V[1] := V[1] * Factor[1];
  V[2] := V[2] * Factor[2];
end;

procedure Sub_004A3664(var V: TVector; const Factor: TVector);
begin
  V[0] := V[0] * Factor[0];
  V[1] := V[1] * Factor[1];
  V[2] := V[2] * Factor[2];
  V[3] := V[3] * Factor[3];
end;

function Sub_004A368C(const V: TAffineVector; const Factor: Single): TAffineVector;
begin
  Result[0] := V[0] * Factor;
  Result[1] := V[1] * Factor;
  Result[2] := V[2] * Factor;
end;

procedure Sub_004A368C(const V: TAffineVector; const Factor: Single; var VR: TAffineVector);
begin
  VR[0] := V[0] * Factor;
  VR[1] := V[1] * Factor;
  VR[2] := V[2] * Factor;
end;

procedure Sub_004A36AC(const V: TAffineVector; const Factor: Single; var VR: TAffineVector);
begin
  VR[0] := V[0] * Factor;
  VR[1] := V[1] * Factor;
  VR[2] := V[2] * Factor;
end;

function Sub_004A36CC(const V: TVector; const Factor: Single): TVector;
begin
  Result[0] := V[0] * Factor;
  Result[1] := V[1] * Factor;
  Result[2] := V[2] * Factor;
  Result[3] := V[3] * Factor;
end;

procedure Sub_004A36F8(const V: TVector; const Factor: Single; var VR: TVector);
begin
  VR[0] := V[0] * Factor;
  VR[1] := V[1] * Factor;
  VR[2] := V[2] * Factor;
  VR[3] := V[3] * Factor;
end;

function Sub_004A36F8(const V: TVector; const Factor: Single): TVector;
begin
  Sub_004A36F8(V, Factor, Result);
end;

function Sub_004A3724(const V1, V2: TAffineVector): TAffineVector;
begin
  Result[0] := V1[0] * V2[0];
  Result[1] := V1[1] * V2[1];
  Result[2] := V1[2] * V2[2];
end;

function Sub_004A3740(const V1, V2: TVector): TVector;
begin
  Result[0] := V1[0] * V2[0];
  Result[1] := V1[1] * V2[1];
  Result[2] := V1[2] * V2[2];
  Result[3] := V1[3] * V2[3];
end;

function Sub_004A3768(const M1, M2: TMatrix): Boolean;
var
  I, J: Integer;
begin
  Result := False;
  for J := 0 to 3 do
    for I := 0 to 3 do
      if (M1[I][J] < M2[I][J]) or (M1[I][J] > M2[I][J]) then Exit;      { jne: NaN counts as equal }
  Result := True;
end;

function Sub_004A3830(const V1, V2: TVector): Boolean;
var
  A, B: PLongWordArray4;
begin
  A := PLongWordArray4(@V1);
  B := PLongWordArray4(@V2);
  Result := (A^[0] = B^[0]) and (A^[1] = B^[1]) and (A^[2] = B^[2]) and (A^[3] = B^[3]);
end;

function Sub_004A3858(const V1, V2: TAffineVector): Boolean;
var
  A, B: PLongWordArray4;
begin
  A := PLongWordArray4(@V1);
  B := PLongWordArray4(@V2);
  Result := (A^[0] = B^[0]) and (A^[1] = B^[1]) and (A^[2] = B^[2]);
end;

function Sub_004A3878(const V1, V2: TVector): Boolean;
begin
  Result := Sub_004A3830(V1, V2);
end;

function Sub_004A389C(const V1, V2: TAffineVector): Boolean;
begin
  Result := Sub_004A3858(V1, V2);
end;

function Sub_004A38BC(const V: TAffineVector): Boolean;
begin
  { 4A38C9, 4A38D7, 4A38E5 }
  Result := not ((V[0] < 0) or (V[0] > 0)) and not ((V[1] < 0) or (V[1] > 0)) and not ((V[2] < 0) or (V[2] > 0));
end;

function Sub_004A38F4(const V1, V2: TAffineVector): Extended;
begin
  Result := Abs(V1[0] - V2[0]) + Abs(V1[1] - V2[1]) + Abs(V1[2] - V2[2]);
end;

function Sub_004A3910(const V1, V2: TAffineVector): Extended;
begin
  Result := Sqrt(Sqr(V1[0] - V2[0]) + Sqr(V1[1] - V2[1]) + Sqr(V1[2] - V2[2]));
end;

function Sub_004A3930(const V1, V2: TVector): Extended;
begin
  Result := Sqrt(Sqr(V1[0] - V2[0]) + Sqr(V1[1] - V2[1]) + Sqr(V1[2] - V2[2]));
end;

function Sub_004A3950(const V1, V2: TAffineVector): Extended;
begin
  Result := Sqr(V1[0] - V2[0]) + Sqr(V1[1] - V2[1]) + Sqr(V1[2] - V2[2]);
end;

function Sub_004A396C(const V1, V2: TVector): Extended;
begin
  Result := Sqr(V1[0] - V2[0]) + Sqr(V1[1] - V2[1]) + Sqr(V1[2] - V2[2]);
end;

function Sub_004A3988(const V1, V2: TAffineVector): Extended;
begin
  Result := Sqr(V1[0] - V2[0]) + Sqr(V1[2] - V2[2]);
end;

function Sub_004A399C(const V1, V2: TVector): Extended;
begin
  Result := Sqr(V1[0] - V2[0]) + Sqr(V1[2] - V2[2]);
end;

function Sub_004A39B0(const V1, V2: TVector): Single;
begin
  Result := Sqrt(Sub_004A399C(V1, V2));
end;

function Sub_004A39D0(const V, N: TAffineVector): TAffineVector;
var
  Dot: Single;
begin
  Dot := Sub_004A29D0(V, N);
  Result[0] := V[0] - Dot * N[0];
  Result[1] := V[1] - Dot * N[1];
  Result[2] := V[2] - Dot * N[2];
end;

function Sub_004A3A10(const V, N: TAffineVector): TAffineVector;
begin
  Result := Sub_004A27D0(V, N, 1, Sub_004A29D0(V, N) * cMinusTwo);
end;

procedure Sub_004A3A48(var V: TVector; const Axis: TAffineVector; const Angle: Single);
var
  M: TMatrix;
  T: TVector;
begin
  M := Sub_004A3F34(Axis, Angle);
  T := Sub_004A4814(V, M);
  V := T;
end;

procedure Sub_004A3A84(var V: TAffineVector; const Axis: TAffineVector; const Angle: Single);
var
  M: TMatrix;
  T: TAffineVector;
begin
  M := Sub_004A3F34(Axis, Angle);
  T := Sub_004A4910(V, M);
  V[0] := T[0];
  V[1] := T[1];
  V[2] := T[2];
end;

procedure Sub_004A3AC4(var V: TVector; const Axis: TAffineVector; const Angle: Single);
var
  M: TMatrix;
  T: TVector;
begin
  M := Sub_004A3F34(Axis, Angle);
  T := Sub_004A4814(V, M);
  V := T;
end;

function Sub_004A3B00(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector;
var
  M: TMatrix;
begin
  M := Sub_004A3F34(Axis, Angle);
  Result := Sub_004A4814(V, M);
end;

function Sub_004A3B34(const V: TAffineVector; const Axis: TAffineVector; const Angle: Single): TAffineVector;
var
  M: TMatrix;
begin
  M := Sub_004A3F34(Axis, Angle);
  Result := Sub_004A4910(V, M);
end;

function Sub_004A3B68(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector;
var
  M: TMatrix;
begin
  M := Sub_004A3F34(Axis, Angle);
  Result := Sub_004A4814(V, M);
end;

procedure Sub_004A3B9C(var V: TAffineVector; const Alpha: Single);
var
  S, C, V0: Single;
begin
  Sub_004A6634(Alpha, S, C);
  V0 := V[0];
  V[0] := C * V0 + S * V[2];
  V[2] := C * V[2] - S * V0;
end;

function Sub_004A3BE4(const V: TAffineVector; const Alpha: Single): TAffineVector;
var
  S, C: Single;
begin
  Sub_004A6634(Alpha, S, C);
  Result[0] := V[0];
  Result[1] := C * V[1] + S * V[2];
  Result[2] := C * V[2] - S * V[1];
end;

function Sub_004A3C30(const V: TAffineVector; const Alpha: Single): TAffineVector;
var
  S, C: Single;
begin
  Sub_004A6634(Alpha, S, C);
  Result[1] := V[1];
  Result[0] := C * V[0] + S * V[2];
  Result[2] := C * V[2] - S * V[0];
end;

function Sub_004A3C7C(const V: TAffineVector; const Alpha: Single): TAffineVector;
var
  S, C: Single;
begin
  Sub_004A6634(Alpha, S, C);
  Result[1] := V[1];
  Result[0] := C * V[0] + S * V[2];
  Result[2] := C * V[2] - S * V[0];
end;

function Sub_004A3CC8(const V: TAffineVector; const Alpha: Single): TAffineVector;
var
  S, C: Single;
begin
  Sub_004A6634(Alpha, S, C);
  Result[0] := C * V[0] + S * V[1];
  Result[1] := C * V[1] - S * V[0];
  Result[2] := V[2];
end;

function Sub_004A3D14(const V: TVector): TVector;
begin
  Result[0] := Abs(V[0]);
  Result[1] := Abs(V[1]);
  Result[2] := Abs(V[2]);
  Result[3] := Abs(V[3]);
end;

procedure Sub_004A3D40(var Dest: THomogeneousDblMatrix; const Src: TMatrix);
var
  I, J: Integer;
begin
  for I := 0 to 3 do
    for J := 0 to 3 do
      Dest[I][J] := Src[I][J];
end;

procedure Sub_004A3DB0(var Dest: TAffineMatrix; const Src: TMatrix);
begin
  Dest[0][0] := Src[0][0];
  Dest[0][1] := Src[0][1];
  Dest[0][2] := Src[0][2];
  Dest[1][0] := Src[1][0];
  Dest[1][1] := Src[1][1];
  Dest[1][2] := Src[1][2];
  Dest[2][0] := Src[2][0];
  Dest[2][1] := Src[2][1];
  Dest[2][2] := Src[2][2];
end;

function Sub_004A3DE8(const V: TAffineVector): TMatrix;
begin
  Result := IdentityHmgMatrix;
  Result[0][0] := V[0];
  Result[1][1] := V[1];
  Result[2][2] := V[2];
end;

function Sub_004A3E0C(const V: TAffineVector): TMatrix;
begin
  Result := IdentityHmgMatrix;
  Result[3][0] := V[0];
  Result[3][1] := V[1];
  Result[3][2] := V[2];
end;

function Sub_004A3E30(const Scale, Offset: TVector): TMatrix;
begin
  Result := IdentityHmgMatrix;
  Result[0][0] := Scale[0];
  Result[3][0] := Offset[0];
  Result[1][1] := Scale[1];
  Result[3][1] := Offset[1];
  Result[2][2] := Scale[2];
  Result[3][2] := Offset[2];
end;

function Sub_004A3E68(const Sine, Cosine: Single): TMatrix;
begin
  Result := EmptyHmgMatrix;
  Result[0][0] := 1;
  Result[1][1] := Cosine;
  Result[1][2] := Sine;
  Result[2][1] := -Sine;
  Result[2][2] := Cosine;
  Result[3][3] := 1;
end;

function Sub_004A3EAC(const Sine, Cosine: Single): TMatrix;
begin
  Result := EmptyHmgMatrix;
  Result[0][0] := Cosine;
  Result[0][2] := -Sine;
  Result[1][1] := 1;
  Result[2][0] := Sine;
  Result[2][2] := Cosine;
  Result[3][3] := 1;
end;

function Sub_004A3EF0(const Sine, Cosine: Single): TMatrix;
begin
  Result := EmptyHmgMatrix;
  Result[0][0] := Cosine;
  Result[0][1] := Sine;
  Result[1][0] := -Sine;
  Result[1][1] := Cosine;
  Result[2][2] := 1;
  Result[3][3] := 1;
end;

function Sub_004A3F34(const Axis: TAffineVector; const Angle: Single): TMatrix;
var
  S, C, OMC: Single;
  A: TAffineVector;
begin
  Sub_004A6634(Angle, S, C);
  OMC := cOneSingle - C;
  A := Sub_004A3308(Axis);
  Result[0][0] := OMC * A[0] * A[0] + C;
  Result[0][1] := OMC * A[0] * A[1] - A[2] * S;
  Result[0][2] := OMC * A[2] * A[0] + A[1] * S;
  PLongWord(@Result[0][3])^ := 0;
  Result[1][0] := OMC * A[0] * A[1] + A[2] * S;
  Result[1][1] := OMC * A[1] * A[1] + C;
  Result[1][2] := OMC * A[1] * A[2] - A[0] * S;
  PLongWord(@Result[1][3])^ := 0;
  Result[2][0] := OMC * A[2] * A[0] - A[1] * S;
  Result[2][1] := OMC * A[1] * A[2] + A[0] * S;
  Result[2][2] := OMC * A[2] * A[2] + C;
  PLongWord(@Result[2][3])^ := 0;
  PLongWord(@Result[3][0])^ := 0;
  PLongWord(@Result[3][1])^ := 0;
  PLongWord(@Result[3][2])^ := 0;
  Result[3][3] := 1;
end;

function Sub_004A4040(const Axis: TVector; const Angle: Single): TMatrix;
begin
  Result := Sub_004A3F34(PAffineVector(@Axis)^, Angle);
end;

function Sub_004A405C(const M1, M2: TMatrix): TMatrix;
var
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    Result[I][0] := M1[I][0] * M2[0][0] + M1[I][1] * M2[1][0] + M1[I][2] * M2[2][0] + M1[I][3] * M2[3][0];
    Result[I][1] := M1[I][0] * M2[0][1] + M1[I][1] * M2[1][1] + M1[I][2] * M2[2][1] + M1[I][3] * M2[3][1];
    Result[I][2] := M1[I][0] * M2[0][2] + M1[I][1] * M2[1][2] + M1[I][2] * M2[2][2] + M1[I][3] * M2[3][2];
    Result[I][3] := M1[I][0] * M2[0][3] + M1[I][1] * M2[1][3] + M1[I][2] * M2[2][3] + M1[I][3] * M2[3][3];
  end;
end;

procedure Sub_004A405C(const M1, M2: TMatrix; var MR: TMatrix);
begin
  MR := Sub_004A405C(M1, M2);
end;

procedure Sub_004A4438(const M1, M2: TMatrix; var MR: TMatrix);
begin
  MR := Sub_004A405C(M1, M2);
end;

function Sub_004A4814(const V: TVector; const M: TMatrix): TVector;
begin
  Result[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0] + V[3] * M[3][0];
  Result[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1] + V[3] * M[3][1];
  Result[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2] + V[3] * M[3][2];
  Result[3] := V[0] * M[0][3] + V[1] * M[1][3] + V[2] * M[2][3] + V[3] * M[3][3];
end;

function Sub_004A4910(const V: TAffineVector; const M: TMatrix): TAffineVector;
begin
  Result[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0] + M[3][0];
  Result[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1] + M[3][1];
  Result[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2] + M[3][2];
end;

procedure Sub_004A4964(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix);
begin
  VR[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0] + M[3][0];
  VR[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1] + M[3][1];
  VR[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2] + M[3][2];
end;

function Sub_004A49B8(const V: TAffineVector; const M: TMatrix): TAffineVector;
begin
  Result[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0];
  Result[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1];
  Result[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2];
end;

procedure Sub_004A4A04(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix);
begin
  VR[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0];
  VR[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1];
  VR[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2];
end;

function Sub_004A4A50(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
begin
  Result[0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0];
  Result[1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1];
  Result[2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2];
end;

{ ---- 0x4A4AF4 .. 0x4A6F88: determinants, inversion, decomposition, planes, quaternions, scalar maths ---- }

function Sub_004A4AF4(const M: TAffineMatrix): Single;
begin
  Result := M[0][0] * (M[1][1] * M[2][2] - M[2][1] * M[1][2])
          - M[0][1] * (M[1][0] * M[2][2] - M[2][0] * M[1][2])
          + M[0][2] * (M[1][0] * M[2][1] - M[2][0] * M[1][1]);
end;

function Sub_004A4B34(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single;
begin
  Result := A1 * (B2 * C3 - B3 * C2) - B1 * (A2 * C3 - A3 * C2) + C1 * (A2 * B3 - A3 * B2);
end;

function Sub_004A4B7C(const M: TMatrix): Single;
var
  E: Extended;
begin
  { the original keeps the partial sums in 80-bit temporaries (0x4A4BA4, 0x4A4BD2, 0x4A4C00); only the result is
    a Single (an expression of Singles here would spill them as Singles) }
  E := Sub_004A4B34(M[1][1], M[2][1], M[3][1], M[1][2], M[2][2], M[3][2], M[1][3], M[2][3], M[3][3]) * M[0][0];
  E := E - Sub_004A4B34(M[1][0], M[2][0], M[3][0], M[1][2], M[2][2], M[3][2], M[1][3], M[2][3], M[3][3]) * M[0][1];
  E := E + Sub_004A4B34(M[1][0], M[2][0], M[3][0], M[1][1], M[2][1], M[3][1], M[1][3], M[2][3], M[3][3]) * M[0][2];
  Result := E - Sub_004A4B34(M[1][0], M[2][0], M[3][0], M[1][1], M[2][1], M[3][1], M[1][2], M[2][2], M[3][2]) *
    M[0][3];
end;

procedure Sub_004A4C3C(var M: TMatrix);
var
  A1, A2, A3, A4, B1, B2, B3, B4, C1, C2, C3, C4, D1, D2, D3, D4: Single;
begin
  A1 := M[0][0]; B1 := M[0][1]; C1 := M[0][2]; D1 := M[0][3];
  A2 := M[1][0]; B2 := M[1][1]; C2 := M[1][2]; D2 := M[1][3];
  A3 := M[2][0]; B3 := M[2][1]; C3 := M[2][2]; D3 := M[2][3];
  A4 := M[3][0]; B4 := M[3][1]; C4 := M[3][2]; D4 := M[3][3];
  M[0][0] :=  Sub_004A4B34(B2, B3, B4, C2, C3, C4, D2, D3, D4);
  M[1][0] := -Sub_004A4B34(A2, A3, A4, C2, C3, C4, D2, D3, D4);
  M[2][0] :=  Sub_004A4B34(A2, A3, A4, B2, B3, B4, D2, D3, D4);
  M[3][0] := -Sub_004A4B34(A2, A3, A4, B2, B3, B4, C2, C3, C4);
  M[0][1] := -Sub_004A4B34(B1, B3, B4, C1, C3, C4, D1, D3, D4);
  M[1][1] :=  Sub_004A4B34(A1, A3, A4, C1, C3, C4, D1, D3, D4);
  M[2][1] := -Sub_004A4B34(A1, A3, A4, B1, B3, B4, D1, D3, D4);
  M[3][1] :=  Sub_004A4B34(A1, A3, A4, B1, B3, B4, C1, C3, C4);
  M[0][2] :=  Sub_004A4B34(B1, B2, B4, C1, C2, C4, D1, D2, D4);
  M[1][2] := -Sub_004A4B34(A1, A2, A4, C1, C2, C4, D1, D2, D4);
  M[2][2] :=  Sub_004A4B34(A1, A2, A4, B1, B2, B4, D1, D2, D4);
  M[3][2] := -Sub_004A4B34(A1, A2, A4, B1, B2, B4, C1, C2, C4);
  M[0][3] := -Sub_004A4B34(B1, B2, B3, C1, C2, C3, D1, D2, D3);
  M[1][3] :=  Sub_004A4B34(A1, A2, A3, C1, C2, C3, D1, D2, D3);
  M[2][3] := -Sub_004A4B34(A1, A2, A3, B1, B2, B3, D1, D2, D3);
  M[3][3] :=  Sub_004A4B34(A1, A2, A3, B1, B2, B3, C1, C2, C3);
end;

procedure Sub_004A4F8C(var M: TMatrix; const Factor: Single);
var
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    M[I][0] := M[I][0] * Factor;
    M[I][1] := M[I][1] * Factor;
    M[I][2] := M[I][2] * Factor;
    M[I][3] := M[I][3] * Factor;
  end;
end;

procedure Sub_004A4FC8(var M: TMatrix; const V: TAffineVector);
begin
  M[3][0] := M[3][0] + V[0];
  M[3][1] := M[3][1] + V[1];
  M[3][2] := M[3][2] + V[2];
end;

procedure Sub_004A4FE8(var M: TMatrix);
begin
  M[0][3] := 0;
  Sub_004A3418(M[0]);
  M[1][3] := 0;
  Sub_004A3418(M[1]);
  M[2] := Sub_004A2A94(M[0], M[1]);
  M[0] := Sub_004A2A94(M[1], M[2]);
  M[3] := WHmgVector;
end;

procedure Sub_004A5048(var M: TMatrix);
var
  F: Single;
begin
  F := M[0][1]; M[0][1] := M[1][0]; M[1][0] := F;
  F := M[0][2]; M[0][2] := M[2][0]; M[2][0] := F;
  F := M[0][3]; M[0][3] := M[3][0]; M[3][0] := F;
  F := M[1][2]; M[1][2] := M[2][1]; M[2][1] := F;
  F := M[1][3]; M[1][3] := M[3][1]; M[3][1] := F;
  F := M[2][3]; M[2][3] := M[3][2]; M[3][2] := F;
end;

procedure Sub_004A50B8(var M: TMatrix);
var
  Det: Single;
begin
  Det := Sub_004A4B7C(M);
  if Abs(Det) >= EPSILON then
  begin
    Sub_004A4C3C(M);
    Sub_004A4F8C(M, 1 / Det);
  end
  else                                      { NaN too }
    M := IdentityHmgMatrix;
end;

procedure Sub_004A5110(const Src: TMatrix; var Dest: TMatrix; var Scale: Single);
begin
  Dest[0][0] := Scale * Src[0][0];
  Dest[1][0] := Scale * Src[0][1];
  Dest[2][0] := Scale * Src[0][2];
  Dest[0][1] := Scale * Src[1][0];
  Dest[1][1] := Scale * Src[1][1];
  Dest[2][1] := Scale * Src[1][2];
  Dest[0][2] := Scale * Src[2][0];
  Dest[1][2] := Scale * Src[2][1];
  Dest[2][2] := Scale * Src[2][2];
end;

function Sub_004A5158(const M: TMatrix): TMatrix;
var
  Scale: Single;
begin
  Scale := Sub_004A3278(M[0]);
  if Abs(Scale) >= EPSILON then
    Scale := 1.0 / Scale
  else                                      { NaN too }
  begin
    Result := IdentityHmgMatrix;
    Exit;
  end;
  Result[0][3] := 0;
  Result[1][3] := 0;
  Result[2][3] := 0;
  Result[3][3] := 1;
  Sub_004A5110(M, Result, Scale);
  Result[3][0] := -(Result[0][0] * M[3][0] + Result[1][0] * M[3][1] + Result[2][0] * M[3][2]);
  Result[3][1] := -(Result[0][1] * M[3][0] + Result[1][1] * M[3][1] + Result[2][1] * M[3][2]);
  Result[3][2] := -(Result[0][2] * M[3][0] + Result[1][2] * M[3][1] + Result[2][2] * M[3][2]);
end;

{ MatrixDecompose. Original quirks kept: the rows are not normalised (the VectorScale results are discarded),
  the squared norm is stored as the scale, and the perspective solution is transformed with an uninitialised
  local matrix (TInvP is never written; undefined stack data in the original, zero here). }
function Sub_004A5218(const M: TMatrix; var Tran: TTransformations): Boolean;
var
  LocMat, PMat, InvPMat, TInvP: TMatrix;
  Prhs, PSol: TVector;
  Row0, Row1, Row2, PDum3: TAffineVector;
  F: Single;
  C: Extended;
  I, J: Integer;
begin
  Result := False;
  LocMat := M;
  { fcomp, je / jne: NaN counts as equal, so it is "< or >" here and not "<>" }
  if (LocMat[3][3] < 0) or (LocMat[3][3] > 0) then
  else
    Exit;
  for I := 0 to 3 do
    for J := 0 to 3 do
      LocMat[I][J] := LocMat[I][J] / LocMat[3][3];
  PMat := LocMat;
  for I := 0 to 2 do
    PLongWord(@PMat[I][3])^ := 0;
  PMat[3][3] := 1;
  F := Sub_004A4B7C(PMat);
  if (F < 0) or (F > 0) then
  else
    Exit;
  if (LocMat[0][3] < 0) or (LocMat[0][3] > 0) or (LocMat[1][3] < 0) or (LocMat[1][3] > 0) or
    (LocMat[2][3] < 0) or (LocMat[2][3] > 0) then
  begin
    Prhs[0] := LocMat[0][3];
    Prhs[1] := LocMat[1][3];
    Prhs[2] := LocMat[2][3];
    Prhs[3] := LocMat[3][3];
    InvPMat := PMat;
    Sub_004A50B8(InvPMat);
    Sub_004A5048(InvPMat);
    FillChar(TInvP, SizeOf(TInvP), 0);
    PSol := Sub_004A4814(Prhs, TInvP);
    Tran[12] := PSol[0];
    Tran[13] := PSol[1];
    Tran[14] := PSol[2];
    Tran[15] := PSol[3];
    PLongWord(@LocMat[0][3])^ := 0;
    PLongWord(@LocMat[1][3])^ := 0;
    PLongWord(@LocMat[2][3])^ := 0;
    LocMat[3][3] := 1;
  end
  else
  begin
    PLongWord(@Tran[12])^ := 0;
    PLongWord(@Tran[13])^ := 0;
    PLongWord(@Tran[14])^ := 0;
    PLongWord(@Tran[15])^ := 0;
  end;
  for I := 0 to 2 do
  begin
    Tran[9 + I] := LocMat[3][I];
    PLongWord(@LocMat[3][I])^ := 0;
  end;
  Sub_004A21A0(Row0, LocMat[0]);
  Sub_004A21A0(Row1, LocMat[1]);
  Sub_004A21A0(Row2, LocMat[2]);

  Tran[0] := Sub_004A3264(Row0);
  PDum3 := Sub_004A368C(Row0, Sub_004A6934(Tran[0]));
  Tran[3] := Sub_004A29D0(Row0, Row1);
  F := -Tran[3];
  Sub_004A2694(Row1, Row0, F);
  Tran[1] := Sub_004A3264(Row1);
  PDum3 := Sub_004A368C(Row1, Sub_004A6934(Tran[1]));
  Tran[3] := Tran[3] / Tran[1];
  Tran[4] := Sub_004A29D0(Row0, Row2);
  F := -Tran[4];
  Sub_004A2694(Row2, Row0, F);
  Tran[5] := Sub_004A29D0(Row1, Row2);
  F := -Tran[5];
  Sub_004A2694(Row2, Row1, F);
  Tran[2] := Sub_004A3264(Row2);
  PDum3 := Sub_004A368C(Row2, Sub_004A6934(Tran[2]));
  Tran[4] := Tran[4] / Tran[2];
  Tran[5] := Tran[5] / Tran[2];

  PDum3 := Sub_004A2A60(Row1, Row2);
  if Sub_004A29D0(Row0, PDum3) >= 0 then
  else                                      { NaN too }
  begin
    for I := 0 to 2 do
      Tran[I] := -Tran[I];
    Sub_004A359C(Row0);
    Sub_004A359C(Row1);
    Sub_004A359C(Row2);
  end;

  Tran[7] := Sub_004A67D4(-Row0[2]);
  C := X87Cos(Tran[7]);
  if (C < 0) or (C > 0) then
  begin
    Tran[6] := Sub_004A6838(Row1[2], Row2[2]);
    Tran[8] := Sub_004A6838(Row0[1], Row0[0]);
  end
  else
  begin
    Tran[6] := Sub_004A6838(Row1[0], Row1[1]);
    PLongWord(@Tran[8])^ := 0;
  end;
  Result := True;
end;

procedure Sub_004A5654(const P1, P2, P3: TAffineVector; var VR: TAffineVector);
var
  V1, V2: TAffineVector;
begin
  Sub_004A2520(P2, P1, V1);
  Sub_004A2520(P3, P1, V2);
  Sub_004A2B38(PVector(@V1)^, PVector(@V2)^, PVector(@VR)^);
  Sub_004A328C(VR);
end;

procedure Sub_004A569C(const P1, P2, P3: TAffineVector; var VR: TAffineVector);
var
  V1, V2: TAffineVector;
begin
  Sub_004A2520(P2, P1, V1);
  Sub_004A2520(P3, P1, V2);
  Sub_004A2B38(PVector(@V1)^, PVector(@V2)^, PVector(@VR)^);
  Sub_004A328C(VR);
end;

procedure Sub_004A56E4(const P1, P2, P3: TVector; var VR: TAffineVector);
var
  V1, V2: TVector;
begin
  Sub_004A25C4(P2, P1, V1);
  Sub_004A25C4(P3, P1, V2);
  Sub_004A2B04(V1, V2, VR);
  Sub_004A328C(VR);
end;

function Sub_004A572C(const Point, Normal: TAffineVector): THmgPlane;
begin
  Result[0] := Normal[0];
  Result[1] := Normal[1];
  Result[2] := Normal[2];
  Result[3] := -Sub_004A29D0(Point, Normal);
end;

function Sub_004A5758(const Point, Normal: TVector): THmgPlane;
begin
  Result[0] := Normal[0];
  Result[1] := Normal[1];
  Result[2] := Normal[2];
  Result[3] := -Sub_004A29D0(PAffineVector(@Point)^, PAffineVector(@Normal)^);
end;

function Sub_004A5784(const P1, P2, P3: TAffineVector): THmgPlane;
begin
  Sub_004A569C(P1, P2, P3, PAffineVector(@Result)^);
  Result[3] := -Sub_004A29D0(P1, PAffineVector(@Result)^);
end;

procedure Sub_004A57B4(var Plane: THmgPlane);
var
  N: Single;
begin
  N := Plane[0] * Plane[0] + Plane[1] * Plane[1] + Plane[2] * Plane[2] + Plane[3] * Plane[3];
  N := Sub_004A6934(N);
  Sub_004A35F4(Plane, N);
end;

function Sub_004A57F4(const Plane: THmgPlane; const Point: TAffineVector): Extended;
begin
  Result := Plane[0] * Point[0] + Plane[1] * Point[1] + Plane[2] * Point[2] + Plane[3];
end;

function Sub_004A5810(const Plane: THmgPlane; const Point: TVector): Extended;
begin
  Result := Plane[0] * Point[0] + Plane[1] * Point[1] + Plane[2] * Point[2] + Plane[3];
end;

function Sub_004A582C(const Plane: THmgPlane; const Point: TAffineVector): Single;
var
  T1, T2: Extended;
begin
  T1 := Plane[0] * Plane[0];
  T2 := Plane[1] * Plane[1] + T1;
  Result := (Plane[0] * Point[0] + Plane[1] * Point[1] + Plane[2] * Point[2] + Plane[3]) /
    Sqrt(Plane[2] * Plane[2] + T2);
end;

function Sub_004A5884(const Plane: THmgPlane; const Point: TAffineVector): Single;
var
  T1, T2: Extended;
begin
  T1 := Plane[0] * Plane[0];
  T2 := Plane[1] * Plane[1] + T1;
  Result := (Plane[0] * Point[0] + Plane[1] * Point[1] + Plane[2] * Point[2] + Plane[3]) /
    Sqrt(Plane[2] * Plane[2] + T2);
end;

function Sub_004A592C(const Point, PlanePoint, PlaneNormal: TAffineVector): Single;
begin
  Result := (Point[0] - PlanePoint[0]) * PlaneNormal[0] + (Point[1] - PlanePoint[1]) * PlaneNormal[1] +
    (Point[2] - PlanePoint[2]) * PlaneNormal[2];
end;

function Sub_004A5954(const Point, PlanePoint, PlaneNormal: TVector): Single;
begin
  Result := (Point[0] - PlanePoint[0]) * PlaneNormal[0] + (Point[1] - PlanePoint[1]) * PlaneNormal[1] +
    (Point[2] - PlanePoint[2]) * PlaneNormal[2];
end;

function Sub_004A58DC(const Point, PlanePoint, PlaneNormal: TAffineVector): Boolean;
begin
  Result := Sub_004A592C(Point, PlanePoint, PlaneNormal) > 0;
end;

function Sub_004A5904(const Point, PlanePoint, PlaneNormal: TVector): Boolean;
begin
  Result := Sub_004A5954(Point, PlanePoint, PlaneNormal) > 0;
end;

function Sub_004A597C(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector;
var
  Offset: TAffineVector;
  Numerator, Denominator, Factor: Double;
begin
  Offset := Sub_004A2504(Point, LinePoint);
  Numerator := Sub_004A29D0(Offset, LineDirection);
  Denominator := Sub_004A29D0(LineDirection, LineDirection);
  Factor := Numerator / Denominator;
  Result := Sub_004A2338(LinePoint, Sub_004A368C(LineDirection, Factor));
end;

function Sub_004A59E8(const Point, LinePoint, LineDirection: TAffineVector): Single;
var
  Closest: TAffineVector;
begin
  Closest := Sub_004A597C(Point, LinePoint, LineDirection);
  Result := Sub_004A3910(Point, Closest);
end;

function Sub_004A5A20(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector;
var
  Offset, Direction: TAffineVector;
  Numerator, Denominator, Factor: Double;
begin
  Direction := Sub_004A2504(SegmentStop, SegmentStart);
  Offset := Sub_004A2504(Point, SegmentStart);
  Numerator := Sub_004A29D0(Offset, Direction);
  Denominator := Sub_004A29D0(Direction, Direction);
  Factor := Numerator / Denominator;
  if Factor > 1 then
    Factor := 1
  else if Factor >= 0 then
  else                                      { NaN too: a segment of no length }
    Factor := 0;
  Result := Sub_004A2338(SegmentStart, Sub_004A368C(Direction, Factor));
end;

function Sub_004A5AD4(const Point, SegmentStart, SegmentStop: TAffineVector): Single;
var
  Closest: TAffineVector;
begin
  Closest := Sub_004A5A20(Point, SegmentStart, SegmentStop);
  Result := Sub_004A3910(Point, Closest);
end;

procedure Sub_004A5B0C(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector);
const
  SmallNumber = 0.000000001;
var
  U, V, W: TAffineVector;
  A, B, C, D, E, Denominator, SC, SN, SD, TC, TN, TD: Single;
begin
  Sub_004A2520(S0Stop, S0Start, U);
  Sub_004A2520(S1Stop, S1Start, V);
  Sub_004A2520(S0Start, S1Start, W);
  A := Sub_004A29D0(U, U);
  B := Sub_004A29D0(U, V);
  C := Sub_004A29D0(V, V);
  D := Sub_004A29D0(U, W);
  E := Sub_004A29D0(V, W);
  Denominator := A * C - B * B;
  SD := Denominator;
  TD := Denominator;
  if Denominator < SmallNumber then
  begin
    SN := 0;
    SD := 1;
    TN := E;
    TD := C;
  end
  else
  begin
    SN := B * E - C * D;
    TN := A * E - B * D;
    { "x >= 0 .. else" and not "x < 0": the original's jae sends NaN to the branch of the negative numbers }
    if SN >= 0 then
    begin
      if SN > SD then
      begin
        SN := SD;
        TN := E + B;
        TD := C;
      end;
    end
    else
    begin
      SN := 0;
      TN := E;
      TD := C;
    end;
  end;
  if TN >= 0 then
  begin
    if TN > TD then
    begin
      TN := TD;
      if -D + B >= 0 then
      begin
        if -D + B > A then
          SN := SD
        else
        begin
          SN := -D + B;
          SD := A;
        end;
      end
      else
        SN := 0;
    end;
  end
  else
  begin
    TN := 0;
    if -D >= 0 then
    begin
      if -D > A then
        SN := SD
      else
      begin
        SN := -D;
        SD := A;
      end;
    end
    else
      SN := 0;
  end;
  if Abs(SN) < SmallNumber then
    SC := 0
  else
    SC := SN / SD;
  if Abs(TN) < SmallNumber then
    TC := 0
  else
    TC := TN / TD;
  Closest0 := Sub_004A2338(S0Start, Sub_004A368C(U, SC));
  Closest1 := Sub_004A2338(S1Start, Sub_004A368C(V, TC));
end;

function Sub_004A5D98(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single;
var
  Closest0, Closest1: TAffineVector;
begin
  Sub_004A5B0C(S0Start, S0Stop, S1Start, S1Stop, Closest0, Closest1);
  Result := Sub_004A3910(Closest0, Closest1);
end;

function Sub_004A5DCC(const Imag: array of Single; const Real: Single): TQuaternion;
var
  P: PSingle;
begin
  P := PSingle(@Result);
  Move(Imag[0], P^, (High(Imag) + 1) * SizeOf(Single));
  Inc(P, High(Imag) + 1);
  P^ := Real;
end;

function Sub_004A5DE8(const Q: TQuaternion): Single;
var
  N: Single;
  R: Extended;
begin
  N := Sub_004A3264(Q.ImagPart);   { 0x4A5DF5: the norm of the imaginary part is stored as a Single }
  R := Q.RealPart;
  Result := Sqrt(R * R + N);
end;

procedure Sub_004A5E10(var Q: TQuaternion);
var
  Magnitude, Factor: Single;
begin
  Magnitude := Sub_004A5DE8(Q);
  if Magnitude > EPSILON2 then
  begin
    Factor := 1 / Magnitude;
    Sub_004A35D4(Q.ImagPart, Factor);
    Q.RealPart := Q.RealPart * Factor;
  end
  else
    Q := IdentityQuaternion;
end;

function Sub_004A5E6C(const QL, QR: TQuaternion): TQuaternion;
var
  Temp: TQuaternion;
begin
  Temp.RealPart := QL.RealPart * QR.RealPart - QL.ImagPart[0] * QR.ImagPart[0] -
    QL.ImagPart[1] * QR.ImagPart[1] - QL.ImagPart[2] * QR.ImagPart[2];
  Temp.ImagPart[0] := QL.RealPart * QR.ImagPart[0] + QL.ImagPart[0] * QR.RealPart +
    QL.ImagPart[1] * QR.ImagPart[2] - QL.ImagPart[2] * QR.ImagPart[1];
  Temp.ImagPart[1] := QL.RealPart * QR.ImagPart[1] + QL.ImagPart[1] * QR.RealPart +
    QL.ImagPart[2] * QR.ImagPart[0] - QL.ImagPart[0] * QR.ImagPart[2];
  Temp.ImagPart[2] := QL.RealPart * QR.ImagPart[2] + QL.ImagPart[2] * QR.RealPart +
    QL.ImagPart[0] * QR.ImagPart[1] - QL.ImagPart[1] * QR.ImagPart[0];
  Result := Temp;
end;

function Sub_004A5F08(Q: TQuaternion): TMatrix;
var
  W, X, Y, Z, XX, XY, XZ, XW, YY, YZ, YW, ZZ, ZW: Single;
begin
  Sub_004A5E10(Q);
  W := Q.RealPart;
  X := Q.ImagPart[0];
  Y := Q.ImagPart[1];
  Z := Q.ImagPart[2];
  XX := X * X;
  XY := X * Y;
  XZ := X * Z;
  XW := X * W;
  YY := Y * Y;
  YZ := Y * Z;
  YW := Y * W;
  ZZ := Z * Z;
  ZW := Z * W;
  Result[0][0] := 1 - 2 * (YY + ZZ);
  Result[1][0] := 2 * (XY - ZW);
  Result[2][0] := 2 * (XZ + YW);
  Result[3][0] := 0;
  Result[0][1] := 2 * (XY + ZW);
  Result[1][1] := 1 - 2 * (XX + ZZ);
  Result[2][1] := 2 * (YZ - XW);
  Result[3][1] := 0;
  Result[0][2] := 2 * (XZ - YW);
  Result[1][2] := 2 * (YZ + XW);
  Result[2][2] := 1 - 2 * (XX + YY);
  Result[3][2] := 0;
  Result[0][3] := 0;
  Result[1][3] := 0;
  Result[2][3] := 0;
  Result[3][3] := 1;
end;

function Sub_004A609C(const Angle: Single; const Axis: TAffineVector): TQuaternion;
var
  S, C, F: Single;
begin
  Sub_004A6634(Sub_004A64B8(Angle * cHalf), S, C);
  Result.RealPart := C;
  F := S / Sub_004A31FC(Axis);
  Result.ImagPart[0] := Axis[0] * F;
  Result.ImagPart[1] := Axis[1] * F;
  Result.ImagPart[2] := Axis[2] * F;
end;

function Sub_004A610C(const X, Y, Z: Single; Order: TEulerOrder): TQuaternion;
var
  Quats: array[0..3] of TQuaternion;
  R: TQuaternion;
begin
  Quats[0] := Sub_004A609C(X, XVector);
  Quats[cEulerOrderRef[Ord(Order)][0]] := Quats[0];
  Quats[0] := Sub_004A609C(Y, YVector);
  Quats[cEulerOrderRef[Ord(Order)][1]] := Quats[0];
  Quats[0] := Sub_004A609C(Z, ZVector);
  Quats[cEulerOrderRef[Ord(Order)][2]] := Quats[0];
  R := Sub_004A5E6C(Quats[2], Quats[3]);
  Quats[0] := Sub_004A5E6C(Quats[1], R);
  Result := Quats[0];
end;

{ QuaternionFromEuler (degrees). The original also calls NormalizeDegAngle on X, Y and Z and discards the
  results (no effect); those calls are omitted. }
function Sub_004A61C8(const X, Y, Z: Single; Order: TEulerOrder): TQuaternion;
var
  GimbalLock: Boolean;
  Angle: Single;
  Q1, Q2: TQuaternion;
begin
  { 0x4A61D4..0x4A61F0: the original normalises X, Y and Z and drops the results (fstp st(0)); the calls stay
    for their x87 side effects (a NaN angle raises EInvalidOp there) }
  Sub_004A65BC(X);
  Sub_004A65BC(Y);
  Sub_004A65BC(Z);
  case Ord(Order) of
    0, 5: Angle := Y;
    1, 3: Angle := Z;
    2, 4: Angle := X;
  else
    Angle := 0;                             { no gimbal lock }
  end;
  if Abs(Abs(Angle) - c90) > EPSILON2 then
    GimbalLock := False
  else                                      { setbe: NaN too }
    GimbalLock := True;
  if GimbalLock then
  begin
    case Ord(Order) of
      0, 5: Q1 := Sub_004A610C(X, Y - cXSmallAngle, Z, Order);
      2, 4: Q1 := Sub_004A610C(X - cXSmallAngle, Y, Z, Order);
      1, 3: Q1 := Sub_004A610C(X, Y, Z - cXSmallAngle, Order);
    end;
    case Ord(Order) of
      0, 5: Q2 := Sub_004A610C(X, Y + cXSmallAngle, Z, Order);
      2, 4: Q2 := Sub_004A610C(X + cXSmallAngle, Y, Z, Order);
      1, 3: Q2 := Sub_004A610C(X, Y, Z + cXSmallAngle, Order);
    end;
    Result := Sub_004A6FA4(Q1, Q2, 0.5);
  end
  else
    Result := Sub_004A610C(X, Y, Z, Order);
end;

function Sub_004A63D4(const X: Single): Extended;
begin
  Result := Log2(X);
end;

function Sub_004A63E4(const Base: Extended; const Exponent: Integer): Extended;
var
  Y: LongWord;
  B: Extended;
begin
  Y := LongWord(Abs(Exponent));
  Result := 1;
  if Y = 0 then Exit;
  B := Base;
  while True do
  begin
    if (Y and 1) <> 0 then
    begin
      Y := Y shr 1;
      Result := Result * B;
      if Y = 0 then Break;
    end
    else
      Y := Y shr 1;
    B := B * B;
  end;
  if Exponent < 0 then
    Result := 1 / Result;
end;

function Sub_004A648C(const Base: Single; const Exponent: Integer): Extended;
begin
  Result := Sub_004A63E4(Base, Exponent);
end;

function Sub_004A6410(const Base, Exponent: Single): Single;
var
  Whole: Extended;
begin
  if PLongWord(@Exponent)^ = 0 then
    Result := cOne
  else if (PLongWord(@Base)^ = 0) and (Exponent > 0) then
    Result := cZero
  else
  begin
    Whole := Sub_004A69CC(Exponent);
    if (Whole < Exponent) or (Whole > Exponent) then
      Result := D7Exp(Exponent * Ln(Base))  { System.@EXP 0x403414 }
    else                                    { jne: NaN counts as equal }
      Result := Sub_004A648C(Base, Sub_004A6A5C(Exponent));
  end;
end;

function Sub_004A64B8(const Degrees: Extended): Extended;
begin
  Result := Degrees * cXPIdiv180;
end;

function Sub_004A64E4(const Degrees: Single): Extended;
begin
  Result := Degrees * cPIdiv180;
end;

function Sub_004A64F4(const Radians: Extended): Extended;
begin
  Result := Radians * cX180divPI;
end;

function Sub_004A6520(const Radians: Single): Extended;
begin
  Result := Radians * c180divPI;
end;

function Sub_004A6530(const Angle: Single): Single;
begin
  Result := Angle - Sub_004A69AC(Angle * cInv2PI) * c2PI;
  if Result > cXPi then
    Result := Result - cX2Pi
  else if Result < -cXPi then
    Result := Result + cX2Pi;
end;

function Sub_004A65BC(const Angle: Single): Single;
begin
  Result := Angle - Sub_004A69AC(Angle * cInv360) * c360;
  if Result > c180 then
    Result := Result - c360
  else if Result < -c180 then
    Result := Result + c360;
end;

procedure Sub_004A6624(const Theta: Extended; var Sine, Cosine: Extended);
begin
  Math.SinCos(Theta, Sine, Cosine);
end;

procedure Sub_004A6634(const Theta: Single; var Sine, Cosine: Single);
var
  S, C: Extended;
begin
  Math.SinCos(Theta, S, C);
  Sine := S;
  Cosine := C;
end;

{$IFDEF CPUI386}
{ the instruction sequence of the original (an argument out of the FSINCOS range then gives Theta * Radius in
  Cosine and a stack fault, as there) }
procedure Sub_004A6644(const Theta, Radius: Single; var Sine, Cosine: Single); assembler;
asm
  fld dword ptr [Theta]
  fsincos
  fmul dword ptr [Radius]
  fstp dword ptr [edx]
  fmul dword ptr [Radius]
  fstp dword ptr [eax]
end;
{$ELSE}
procedure Sub_004A6644(const Theta, Radius: Single; var Sine, Cosine: Single);
var
  S, C: Extended;
begin
  Math.SinCos(Theta, S, C);
  Cosine := C * Radius;
  Sine := S * Radius;
end;
{$ENDIF}

{ PrepareSinCosCache. Original quirk kept: StartAngle is used in degrees by SinCos (not converted). }
procedure Sub_004A665C(var S, C: array of Single; StartAngle, StopAngle: Single);
var
  D, Alpha, Beta: Single;
  I, N: Integer;
begin
  StopAngle := StopAngle + cX1e5;
  N := High(S);
  if N > 0 then
    D := (StopAngle - StartAngle) * cPIdiv180 / N
  else
    D := 0;
  if N < 1000 then
  begin
    Alpha := Sqr(X87Sin(D * cHalf)) * cTwo;
    Beta := X87Sin(D);
    Sub_004A6634(StartAngle, S[0], C[0]);
    for I := 0 to N - 1 do
    begin
      C[I + 1] := C[I] - Alpha * C[I] - Beta * S[I];
      S[I + 1] := S[I] - Alpha * S[I] + Beta * C[I];
    end;
  end
  else
    for I := 0 to N do
      Sub_004A6634(I * D + StartAngle, S[I], C[I]);
end;

function Sub_004A677C(const X: Extended): Extended;
begin
  Result := Sub_004A6828(Sqrt(cOneSingle - X * X), X);
end;

function Sub_004A67B8(const X: Single): Extended;
begin
  Result := ArcTan2(Sqrt(cOne - X * X), X);
end;

function Sub_004A67D4(const X: Extended): Extended;
begin
  Result := Sub_004A6828(X, Sqrt(cOneSingle - X * X));
end;

function Sub_004A6810(const X: Single): Extended;
begin
  Result := ArcTan2(X, Sqrt(cOne - X * X));
end;

function Sub_004A6828(const Y, X: Extended): Extended;
begin
  Result := ArcTan2(Y, X);
end;

function Sub_004A6838(const Y, X: Single): Extended;
begin
  Result := ArcTan2(Y, X);
end;

function Sub_004A6848(const Y, X: Single): Single;
var
  AbsY: Single;
begin
  AbsY := Abs(Y) + cFastArcTan2Eps;
  if Y < 0 then
  begin
    if X >= 0 then
      Result := (X - AbsY) * cPIdiv4 / (X + AbsY) - cPIdiv4
    else
      Result := (X + AbsY) * cPIdiv4 / (AbsY - X) - c3PIdiv4;
  end
  else
  begin
    if X >= 0 then
      Result := cPIdiv4 - (X - AbsY) * cPIdiv4 / (X + AbsY)
    else
      Result := c3PIdiv4 - (X + AbsY) * cPIdiv4 / (AbsY - X);
  end;
end;

function Sub_004A6914(const X: Extended): Extended;
begin
  Result := Tan(X);
end;

function Sub_004A6924(const X: Single): Extended;
begin
  Result := Tan(X);
end;

{ x87 path only (vSIMD = 0). }
function Sub_004A6934(const V: Single): Extended;
begin
  Result := 1 / Sqrt(V);
end;

function Sub_004A6970(const X, Y: Single): Extended;
begin
  Result := 1 / Sqrt(X * X + Y * Y);
end;

function Sub_004A698C(const V: Single): Integer;
begin
  Result := X87TruncToInt(V);
end;

function Sub_004A69AC(const V: Extended): Extended;
begin
  Result := Int(V);
end;

{ frndint in the current (round-to-nearest) mode, not a truncation: original behaviour. }
function Sub_004A69CC(const V: Single): Extended;
begin
  Result := X87RndInt(V);
end;

function Sub_004A69D8(const V: Extended): Extended;
begin
  Result := Frac(V);
end;

function Sub_004A69FC(const V: Single): Extended;
begin
  Result := Frac(V);
end;

function Sub_004A6A20(const V: TAffineVector): TAffineVector;
var
  T: TAffineVector;
begin
  T := V;
  Result[0] := Sub_004A69FC(T[0]);
  Result[1] := Sub_004A69FC(T[1]);
  Result[2] := Sub_004A69FC(T[2]);
end;

function Sub_004A6A5C(const V: Single): Integer;
begin
  Result := X87RoundToInt(V);
end;

{ Ceil. Original quirk kept: it increments when the fractional part is NEGATIVE. }
function Sub_004A6A6C(const V: Single): Integer;
begin
  Result := X87TruncToInt(V);
  if Sub_004A69FC(V) >= 0 then              { NaN: goes on }
    Exit;
{$PUSH}{$Q-}{$R-}
  Inc(Result);
{$POP}
end;

function Sub_004A6AA0(const V: Single): Integer;
begin
  Result := X87TruncToInt(V);
  if Sub_004A69FC(V) >= 0 then              { NaN: goes on }
    Exit;
{$PUSH}{$Q-}{$R-}
  Dec(Result);                              { out of range: $80000000 becomes $7FFFFFFF }
{$POP}
end;

function Sub_004A6AD4(const V: Single): Integer;
begin
  Result := Sub_004A6A5C(V);
  if Result > V then
    Dec(Result);
end;

function Sub_004A6AF8(const V: Single): Integer;
begin
  if V >= 0 then
  begin
    if V > 0 then
      Result := 1
    else
      Result := 0;
  end
  else                                      { NaN too }
    Result := -1;
end;

function Sub_004A6B30(const X, A, B: Single): Boolean;
begin
  { fcomp, jae / ja: NaN counts as below or equal }
  if A >= B then
  begin
    if (B > X) or (X > A) then
      Result := False
    else
      Result := True;
  end
  else if (A > X) or (X > B) then
    Result := False
  else
    Result := True;
end;

function Sub_004A6B7C(const A, B: Single): Single;
begin
  if A >= B then
    Result := B
  else                                      { NaN too }
    Result := A;
end;

function Sub_004A6BA4(const A, B: Extended): Extended;
begin
  if B > A then
    Result := A
  else
    Result := B;
end;

function Sub_004A6BEC(const A, B: Single): Single;
begin
  if A > B then
    Result := A
  else
    Result := B;
end;

function Sub_004A6C14(const A, B: Extended): Extended;
begin
  if B >= A then
    Result := B
  else                                      { NaN too }
    Result := A;
end;

function Sub_004A6C5C(const A, B, C: Single): Single;
begin
  if A >= B then
  begin
    if A >= C then
      Result := A
    else if C >= B then
      Result := C
    else                                    { NaN too }
      Result := B;
  end
  else
  begin
    if B >= C then
      Result := B
    else if C >= A then
      Result := C
    else                                    { NaN too }
      Result := A;
  end;
end;

function Sub_004A6CD0(const A, B: Int64): Int64;
begin
  if A < B then
    Result := A
  else
    Result := B;
end;

function Sub_004A6D10(const A, B: Integer): Integer;
begin
  if B > A then
    Result := A
  else
    Result := B;
end;

function Sub_004A6D18(const A, B: Integer): Integer;
begin
  if B < A then
    Result := A
  else
    Result := B;
end;

function Sub_004A6D20(const P1, P2, P3: TAffineVector): Single;
var
  V1, V2, Cr: TAffineVector;
begin
  Sub_004A2504(P3, P1, V1);
  Sub_004A2504(P2, P1, V2);
  Cr := Sub_004A2A60(V2, V1);
  Result := Sub_004A31FC(Cr) * cHalf;
end;

function Sub_004A6D7C(const V: TAffineVector): Single;
begin
  Result := Sub_004A6C5C(V[0], V[1], V[2]);
end;

function Sub_004A6D94(const V: TVector): Single;
begin
  Result := Sub_004A6C5C(V[0], V[1], V[2]);
end;

procedure Sub_004A6DAC(var V: TVector; const V1: TVector);
begin
  if V1[0] > V[0] then V[0] := V1[0];
  if V1[1] > V[1] then V[1] := V1[1];
  if V1[2] > V[2] then V[2] := V1[2];
  if V1[3] > V[3] then V[3] := V1[3];
end;

function Sub_004A6DF0(const V, VMin, VMax: TVector): TVector;
begin
  Result[0] := Sub_004A6E64(V[0], VMin[0], VMax[0]);
  Result[1] := Sub_004A6E64(V[1], VMin[1], VMax[1]);
  Result[2] := Sub_004A6E64(V[2], VMin[2], VMax[2]);
  Result[3] := Sub_004A6E64(V[3], VMin[3], VMax[3]);
end;

function Sub_004A6E54(const AValue, AMin, AMax: Integer): Integer;
begin
  if AMin > AValue then
    Result := AMin
  else if AMax < AValue then
    Result := AMax
  else
    Result := AValue;
end;

{ x87 path only (vSIMD = 0). }
{ NaN gives AMin, as in the original (jae at 0x4A6E9C and 0x4A6ED5; for FPC "NaN < AMin" is False) }
function Sub_004A6E64(const AValue, AMin, AMax: Single): Single;
begin
  if AValue >= AMin then
  begin
    if AValue > AMax then
      Result := AMax
    else
      Result := AValue;
  end
  else                                      { NaN too }
    Result := AMin;
end;

function Sub_004A6EC8(const AValue, AMin: Single): Single;
begin
  if AValue >= AMin then
    Result := AValue
  else                                      { NaN too }
    Result := AMin;
end;

function Sub_004A6EF0(const XP, YP: array of Single; const X, Y: Single): Boolean;
var
  I, J: Integer;
begin
  Result := False;
  if High(XP) = High(YP) then
  begin
    J := High(XP);
    for I := 0 to High(XP) do
    begin
      if ((YP[I] <= Y) and (Y < YP[J])) or ((YP[J] <= Y) and (Y < YP[I])) then
      begin
        if (XP[J] - XP[I]) * (Y - YP[I]) / (YP[J] - YP[I]) + XP[I] > X then
          Result := not Result;
      end;
      J := I;
    end;
  end;
end;

{$IFDEF CPUI386}
{ the instruction sequence of the original: DIV BX of DX:AX, so a quotient above $FFFF faults (EIntOverflow) as
  there, instead of being truncated }
procedure Sub_004A6F88(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word); assembler;
asm
  push ebx
  mov ebx, edx
  mov edx, eax
  shr edx, 16
  div bx
  mov ebx, Remainder
  mov word ptr [ecx], ax
  mov word ptr [ebx], dx
  pop ebx
end;
{$ELSE}
procedure Sub_004A6F88(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word);
begin
  DivResult := Word(LongWord(Dividend) div Divisor);
  Remainder := Word(LongWord(Dividend) mod Divisor);
end;
{$ENDIF}

{ ---- 0x4A6FA4 .. 0x4A870C: slerp, euler extraction, ray casts, frustum and clipping, packing ---- }

function Sub_004A6FA4(const QStart, QEnd: TQuaternion; const T: Single): TQuaternion;
var
  CosOm, Omega, SinOm, Scale0, Scale1: Extended;
  To1: array[0..3] of Single;
  A, B: PSingleArray4;
  I: Integer;
begin
  A := PSingleArray4(@QStart);
  B := PSingleArray4(@QEnd);
  CosOm := A^[0] * B^[0] + A^[1] * B^[1] + A^[2] * B^[2] + A^[3] * B^[3];
  if CosOm >= 0 then
    for I := 0 to 3 do
      To1[I] := B^[I]
  else                                      { NaN too }
  begin
    CosOm := -CosOm;
    for I := 0 to 3 do
      To1[I] := -B^[I];
  end;
  if (cOneSingle - CosOm) > EPSILON2 then
  begin
    Omega := Sub_004A677C(CosOm);
    SinOm := X87Sin(Omega);
    Scale0 := X87Sin((cOneSingle - T) * Omega) / SinOm;
    Scale1 := X87Sin(Omega * T) / SinOm;
  end
  else
  begin
    Scale0 := cOneSingle - T;
    Scale1 := T;
  end;
  for I := 0 to 3 do
    PSingleArray4(@Result)^[I] := Scale0 * A^[I] + Scale1 * To1[I];
  Sub_004A5E10(Result);
end;

{ MatrixToEuler-style extraction (radians) for the six euler orders; any other order leaves R unchanged. }
procedure Sub_004A70FC(const M: TMatrix; var R: TAffineVector; Order: TEulerOrder);
var
  m00, m01, m02, m10, m11, m12, m20, m21, m22: Single;
begin
  m00 := M[0][0]; m01 := M[0][1]; m02 := M[0][2];
  m10 := M[1][0]; m11 := M[1][1]; m12 := M[1][2];
  m20 := M[2][0]; m21 := M[2][1]; m22 := M[2][2];
  case Ord(Order) of
    0:
      begin
        R[1] := Sub_004A6810(Sub_004A6E64(m02, -1, 1));
        if cX099999 > Abs(m02) then
        begin
          R[0] := Sub_004A6828(-m12, m22);
          R[2] := Sub_004A6828(-m01, m00);
        end
        else
        begin
          R[0] := Sub_004A6838(m21, m11);
          PLongWord(@R[2])^ := 0;
        end;
      end;
    2:
      begin
        R[0] := Sub_004A67D4(-Sub_004A6E64(m12, -1, 1));
        if cX099999 > Abs(m12) then
        begin
          R[1] := Sub_004A6838(m02, m22);
          R[2] := Sub_004A6838(m10, m11);
        end
        else
        begin
          R[1] := Sub_004A6828(-m20, m00);
          PLongWord(@R[2])^ := 0;
        end;
      end;
    4:
      begin
        R[0] := Sub_004A6810(Sub_004A6E64(m21, -1, 1));
        if cX099999 > Abs(m21) then
        begin
          R[1] := Sub_004A6828(-m20, m22);
          R[2] := Sub_004A6828(-m01, m11);
        end
        else
        begin
          PLongWord(@R[1])^ := 0;
          R[2] := Sub_004A6838(m10, m00);
        end;
      end;
    5:
      begin
        R[1] := Sub_004A67D4(-Sub_004A6E64(m20, -1, 1));
        if cX099999 > Abs(m20) then
        begin
          R[0] := Sub_004A6838(m21, m22);
          R[2] := Sub_004A6838(m10, m00);
        end
        else
        begin
          PLongWord(@R[0])^ := 0;
          R[2] := Sub_004A6828(-m01, m11);
        end;
      end;
    3:
      begin
        R[2] := Sub_004A6810(Sub_004A6E64(m10, -1, 1));
        if cX099999 > Abs(m10) then
        begin
          R[0] := Sub_004A6828(-m12, m11);
          R[1] := Sub_004A6828(-m20, m00);
        end
        else
        begin
          PLongWord(@R[0])^ := 0;
          R[1] := Sub_004A6838(m02, m22);
        end;
      end;
    1:
      begin
        R[2] := Sub_004A67D4(-Sub_004A6E64(m01, -1, 1));
        if cX099999 > Abs(m01) then
        begin
          R[0] := Sub_004A6838(m21, m11);
          R[1] := Sub_004A6838(m02, m00);
        end
        else
        begin
          R[0] := Sub_004A6828(-m12, m22);
          PLongWord(@R[1])^ := 0;
        end;
      end;
  end;
end;

function Sub_004A74DC(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector;
  IntersectPoint: PVector): Boolean;
var
  Offset: TVector;
  T, D: Single;
begin
  D := Sub_004A29E8(RayVector, PlaneNormal);
  Result := (D > EPSILON2) or (D < -EPSILON2);
  if Result and Assigned(IntersectPoint) then
  begin
    Sub_004A25C4(PlanePoint, RayStart, Offset);
    D := 1 / D;
    T := Sub_004A29E8(Offset, PlaneNormal) * D;
    if T > 0 then
      Sub_004A2968(RayStart, RayVector, T, IntersectPoint^)
    else
      Result := False;
  end;
end;

function Sub_004A758C(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector;
  IntersectPoint: PVector; IntersectNormal: PVector): Boolean;
var
  PVec: TAffineVector;
  V1, V2, QVec, TVec: TVector;
  T, U, V, Det, InvDet: Single;
begin
  Sub_004A253C(P2, P1, V1);
  Sub_004A253C(P3, P1, V2);
  Sub_004A2B04(RayVector, V2, PVec);
  Det := Sub_004A2A08(V1, PVec);
  if NotTrue(Det >= EPSILON2) and NotTrue(Det <= -EPSILON2) then  { 4A75DD, 4A75ED }
  begin
    Result := False;
    Exit;
  end;
  InvDet := cOne / Det;
  Sub_004A255C(RayStart, P1, TVec);
  U := Sub_004A2A08(TVec, PVec) * InvDet;
  if NotTrue(U >= 0) or (U > 1) then  { 4A762D }
    Result := False
  else
  begin
    QVec := Sub_004A2A94(TVec, V1);
    V := Sub_004A29E8(RayVector, QVec) * InvDet;
    Result := (V >= 0) and NotTrue(U + V > 1);  { 4A7680 }
    if Result then
    begin
      T := Sub_004A29E8(V2, QVec) * InvDet;
      if T > 0 then
      begin
        if IntersectPoint <> nil then Sub_004A2968(RayStart, RayVector, T, IntersectPoint^);
        if IntersectNormal <> nil then Sub_004A2ACC(V1, V2, IntersectNormal^);
      end
      else
        Result := False;
    end;
  end;
end;

function Sub_004A76EC(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Integer;
var
  Projection, D2: Single;
  Bits: LongInt;
  ProjectedPoint: TVector;
begin
  Projection := Sub_004A2A40(SphereCenter, RayStart, RayVector);
  Sub_004A2968(RayStart, RayVector, Projection, ProjectedPoint);
  D2 := SphereRadius * SphereRadius - Sub_004A396C(SphereCenter, ProjectedPoint);
  Bits := PLongInt(@D2)^;
  if Bits >= 0 then
  begin
    if Bits = 0 then
    begin
      if PLongInt(@Projection)^ > 0 then
      begin
        Sub_004A2968(RayStart, RayVector, Projection, Intersect1);
        Result := 1;
        Exit;
      end;
    end
    else
    begin
      D2 := Sqrt(D2);
      if Projection >= D2 then
      begin
        Sub_004A2968(RayStart, RayVector, Projection - D2, Intersect1);
        Sub_004A2968(RayStart, RayVector, Projection + D2, Intersect2);
        Result := 2;
        Exit;
      end
      else if Projection + D2 >= 0 then
      begin
        Sub_004A2968(RayStart, RayVector, Projection + D2, Intersect1);
        Result := 1;
        Exit;
      end;
    end;
  end;
  Result := 0;
end;

function Sub_004A77F8(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Boolean;
var
  Projection, D2: Single;
  ProjectedPoint: TVector;
begin
  Projection := Sub_004A2A40(SphereCenter, RayStart, RayVector);
  Sub_004A2968(RayStart, RayVector, Projection, ProjectedPoint);
  D2 := SphereRadius * SphereRadius - Sub_004A396C(SphereCenter, ProjectedPoint);
  if PLongInt(@D2)^ >= 0 then
  begin
    D2 := Sqrt(D2);
    Sub_004A2968(RayStart, RayVector, Projection - D2, Intersect1);
    Sub_004A2968(RayStart, RayVector, Projection + D2, Intersect2);
    Result := True;
  end
  else
    Result := False;
end;

{ IntersectThreePlanes (Cramer's rule); Point is cleared first and only written on success. }
function Sub_004A7890(P1, P2, P3: THmgPlane; var Point: TAffineVector): Boolean;
var
  D: TAffineVector;
  M, M2: TAffineMatrix;
  Det, DX, DY, DZ: Single;
begin
  Sub_004A21B4(Point, NullHmgPoint);
  D[2] := -P1[3];
  D[1] := -P2[3];
  D[0] := -P3[3];
  M[0][0] := P1[0]; M[0][1] := P1[1]; M[0][2] := P1[2];
  M[1][0] := P2[0]; M[1][1] := P2[1]; M[1][2] := P2[2];
  M[2][0] := P3[0]; M[2][1] := P3[1]; M[2][2] := P3[2];
  Det := Sub_004A4AF4(M);
  if not ((Det < 0) or (Det > 0)) then  { 4A792F }
  begin
    Result := False;
    Exit;
  end;
  M2 := M; M2[0][0] := D[2]; M2[1][0] := D[1]; M2[2][0] := D[0];
  DX := Sub_004A4AF4(M2);
  M2 := M; M2[0][1] := D[2]; M2[1][1] := D[1]; M2[2][1] := D[0];
  DY := Sub_004A4AF4(M2);
  M2 := M; M2[0][2] := D[2]; M2[1][2] := D[1]; M2[2][2] := D[0];
  DZ := Sub_004A4AF4(M2);
  Result := True;
  Point[0] := DX / Det;
  Point[1] := DY / Det;
  Point[2] := DZ / Det;
end;

function Sub_004A7A08(P1, P2, P3: THmgPlane; var Point: TVector): Boolean;
var
  D: TAffineVector;
  M, M2: TAffineMatrix;
  Det, DX, DY, DZ: Single;
begin
  Sub_004A229C(Point, NullHmgVector);
  D[2] := -P1[3];
  D[1] := -P2[3];
  D[0] := -P3[3];
  M[0][0] := P1[0]; M[0][1] := P1[1]; M[0][2] := P1[2];
  M[1][0] := P2[0]; M[1][1] := P2[1]; M[1][2] := P2[2];
  M[2][0] := P3[0]; M[2][1] := P3[1]; M[2][2] := P3[2];
  Det := Sub_004A4AF4(M);
  if not ((Det < 0) or (Det > 0)) then  { 4A7AA7 }
  begin
    Result := False;
    Exit;
  end;
  M2 := M; M2[0][0] := D[2]; M2[1][0] := D[1]; M2[2][0] := D[0];
  DX := Sub_004A4AF4(M2);
  M2 := M; M2[0][1] := D[2]; M2[1][1] := D[1]; M2[2][1] := D[0];
  DY := Sub_004A4AF4(M2);
  M2 := M; M2[0][2] := D[2]; M2[1][2] := D[1]; M2[2][2] := D[0];
  DZ := Sub_004A4AF4(M2);
  Result := True;
  Point[0] := DX / Det;
  Point[1] := DY / Det;
  Point[2] := DZ / Det;
end;

function Sub_004A7B80(const Distance, Radius: Single): Single;
var
  D2, R2, IR, H: Single;
begin
  D2 := Distance * Distance;
  R2 := Radius * Radius;
  IR := Sqrt(D2 - R2);
  H := ((D2 + R2) - IR * IR) / (cTwo * IR);
  Result := Sqrt(H * H + R2);
end;

function Sub_004A7BE0(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer;
var
  A, B: Extended;
  T: Single;
begin
  A := Sub_004A29E8(Plane, Direction);
  B := Sub_004A5810(Plane, Point);
  if not ((A < 0) or (A > 0)) then  { 4A7C15 }
  begin
    if not ((B < 0) or (B > 0)) then  { 4A7C23 }
      Result := -1
    else
      Result := 0;
  end
  else
  begin
    if Assigned(IntersectPoint) then
    begin
      T := -B / A;
      IntersectPoint^ := Point;
      Sub_004A280C(IntersectPoint^, Direction, T);
    end;
    Result := 1;
  end;
end;

function Sub_004A7C6C(const Point, Direction: TAffineVector; const Plane: THmgPlane;
  IntersectPoint: PAffineVector): Integer;
var
  A, B: Extended;
  T: Single;
begin
  A := Sub_004A2A08(Plane, Direction);
  B := Sub_004A57F4(Plane, Point);
  if not ((A < 0) or (A > 0)) then  { 4A7CA1 }
  begin
    if not ((B < 0) or (B > 0)) then  { 4A7CAF }
      Result := -1
    else
      Result := 0;
  end
  else
  begin
    if IntersectPoint <> nil then
    begin
      T := -B / A;
      IntersectPoint^[0] := Point[0];
      IntersectPoint^[1] := Point[1];
      IntersectPoint^[2] := Point[2];
      Sub_004A2694(IntersectPoint^, Direction, T);
    end;
    Result := 1;
  end;
end;

function Sub_004A7D00(const MVP: TMatrix): TFrustum;
var
  I: Integer;
begin
  for I := 0 to 3 do Result.pLeft[I] := MVP[I][3] + MVP[I][0];
  Sub_004A57B4(Result.pLeft);
  for I := 0 to 3 do Result.pTop[I] := MVP[I][3] - MVP[I][1];
  Sub_004A57B4(Result.pTop);
  for I := 0 to 3 do Result.pRight[I] := MVP[I][3] - MVP[I][0];
  Sub_004A57B4(Result.pRight);
  for I := 0 to 3 do Result.pBottom[I] := MVP[I][3] + MVP[I][1];
  Sub_004A57B4(Result.pBottom);
  for I := 0 to 3 do Result.pFar[I] := MVP[I][3] - MVP[I][2];
  Sub_004A57B4(Result.pFar);
  for I := 0 to 3 do Result.pNear[I] := MVP[I][3] + MVP[I][2];
  Sub_004A57B4(Result.pNear);
end;

function Sub_004A7E28(const Point: TAffineVector; const RCCI: TRenderContextClippingInfo;
  const Radius: Single): Boolean;
begin
  Result := Sub_004A825C(Point, RCCI, Radius);
end;

function Sub_004A7E38(const Point: TAffineVector; const Frustum: TFrustum): Boolean;
var
  L, R, T, B, N, F: Single;
begin
  L := Sub_004A5884(Frustum.pLeft, Point);
  R := Sub_004A5884(Frustum.pRight, Point);
  T := Sub_004A5884(Frustum.pTop, Point);
  B := Sub_004A5884(Frustum.pBottom, Point);
  N := Sub_004A5884(Frustum.pNear, Point);
  F := Sub_004A5884(Frustum.pFar, Point);
  Result := (L > 0) and (R > 0) and (T > 0) and (B > 0) and (N > 0) and (F > 0);
end;

function Sub_004A7F04(const Point: TAffineVector; const Frustum: TFrustum): Boolean;
var
  L, R, T, B, N, F: Single;
begin
  L := Sub_004A582C(Frustum.pLeft, Point);
  R := Sub_004A582C(Frustum.pRight, Point);
  T := Sub_004A582C(Frustum.pTop, Point);
  B := Sub_004A582C(Frustum.pBottom, Point);
  N := Sub_004A582C(Frustum.pNear, Point);
  F := Sub_004A582C(Frustum.pFar, Point);
  Result := (L > 0) and (R > 0) and (T > 0) and (B > 0) and (N > 0) and (F > 0);
end;

function Sub_004A7FD0(const Point: TAffineVector; const Frustum: TFrustum; const Radius: Single): Boolean;
begin
  Result := (Sub_004A5884(Frustum.pLeft, Point) + Radius > 0) and
            (Sub_004A5884(Frustum.pRight, Point) + Radius > 0) and
            (Sub_004A5884(Frustum.pTop, Point) + Radius > 0) and
            (Sub_004A5884(Frustum.pBottom, Point) + Radius > 0) and
            (Sub_004A5884(Frustum.pNear, Point) + Radius > 0) and
            (Sub_004A5884(Frustum.pFar, Point) + Radius > 0);
end;

{ Smallest distance from Point to the edges of two quads (near/far) and the four connecting edges.
  Original quirk kept: the third near edge is compared as (A2, A2) but stored as (A2, A3). }
function Sub_004A8078(const Point: TAffineVector; const A, B: TQuad3): Single;

  procedure Test(const S1, S2, T1, T2: TAffineVector; var M: Single);
  begin
    { 4A80A0, 4A80C5, 4A80EB, 4A8110, 4A8134, 4A8159, 4A817F, 4A81A4, 4A81C7, 4A81EB, 4A8211, 4A8237 }
    if NotTrue(Sub_004A5AD4(Point, S1, S2) >= M) then
      M := Sub_004A5AD4(Point, T1, T2);
  end;

var
  M: Single;
begin
  PLongWord(@M)^ := $7F7FC99E;
  Test(A[0], A[1], A[0], A[1], M);
  Test(A[1], A[2], A[1], A[2], M);
  Test(A[2], A[2], A[2], A[3], M);
  Test(A[3], A[0], A[3], A[0], M);
  Test(B[0], B[1], B[0], B[1], M);
  Test(B[1], B[2], B[1], B[2], M);
  Test(B[2], B[3], B[2], B[3], M);
  Test(B[3], B[0], B[3], B[0], M);
  Test(A[0], B[0], A[0], B[0], M);
  Test(A[1], B[1], A[1], B[1], M);
  Test(A[2], B[2], A[2], B[2], M);
  Test(A[3], B[3], A[3], B[3], M);
  Result := M;
end;

{ Sphere against the view frustum of a TRenderContextClippingInfo. }
function Sub_004A825C(const Point: TAffineVector; const RCCI: TRenderContextClippingInfo;
  const Radius: Single): Boolean;
var
  NearQuad, FarQuad: TQuad3;
  DL, DR, DT, DB, DN, DF, NegR: Single;
  Cnt: Integer;
begin
  NegR := -Radius;
  with RCCI.frustum do
  begin
    Sub_004A7890(pNear, pBottom, pLeft, NearQuad[0]);
    Sub_004A7890(pNear, pTop, pLeft, NearQuad[1]);
    Sub_004A7890(pNear, pTop, pRight, NearQuad[2]);
    Sub_004A7890(pNear, pBottom, pRight, NearQuad[3]);
    Sub_004A7890(pFar, pBottom, pLeft, FarQuad[0]);
    Sub_004A7890(pFar, pTop, pLeft, FarQuad[1]);
    Sub_004A7890(pFar, pTop, pRight, FarQuad[2]);
    Sub_004A7890(pFar, pBottom, pRight, FarQuad[3]);
    DL := Sub_004A582C(pLeft, Point);
    DR := Sub_004A582C(pRight, Point);
    DT := Sub_004A582C(pTop, Point);
    DB := Sub_004A582C(pBottom, Point);
    DN := Sub_004A582C(pNear, Point);
    DF := Sub_004A582C(pFar, Point);
  end;
  Result := (DL > NegR) and (DR > NegR) and (DT > NegR) and (DB > NegR) and (DN > NegR) and (DF > NegR);
  if not Result then Exit;
  Cnt := Ord(DL < 0) + Ord(DR < 0) + Ord(DT < 0) + Ord(DB < 0) + Ord(DN < 0) + Ord(DF < 0);
  if Cnt - 1 > 0 then
    if Sub_004A8078(Point, NearQuad, FarQuad) > Radius then
      Result := False;
end;

function Sub_004A8448(const AMin, AMax: TAffineVector; const RCCI: TRenderContextClippingInfo): Boolean;
var
  R: Single;
  Center: TAffineVector;
begin
  R := Sub_004A3910(AMin, AMax) * cHalf;
  Center := Sub_004A368C(Sub_004A2338(AMin, AMax), 0.5);
  Result := Sub_004A825C(Center, RCCI, R);
end;

function Sub_004A84A0(const PlanePoint, PlaneNormal: TAffineVector): TMatrix;
var
  PV2: Single;
begin
  PV2 := Sub_004A29D0(PlanePoint, PlaneNormal) * cTwo;
  Result[0][0] := cOneSingle - PlaneNormal[0] * PlaneNormal[0] * cTwo;
  Result[0][1] := cMinusTwo * PlaneNormal[0] * PlaneNormal[1];
  Result[0][2] := cMinusTwo * PlaneNormal[0] * PlaneNormal[2];
  PLongWord(@Result[0][3])^ := 0;
  Result[1][0] := cMinusTwo * PlaneNormal[1] * PlaneNormal[0];
  Result[1][1] := cOneSingle - PlaneNormal[1] * PlaneNormal[1] * cTwo;
  Result[1][2] := cMinusTwo * PlaneNormal[1] * PlaneNormal[2];
  PLongWord(@Result[1][3])^ := 0;
  Result[2][0] := cMinusTwo * PlaneNormal[2] * PlaneNormal[0];
  Result[2][1] := cMinusTwo * PlaneNormal[2] * PlaneNormal[1];
  Result[2][2] := cOneSingle - PlaneNormal[2] * PlaneNormal[2] * cTwo;
  PLongWord(@Result[2][3])^ := 0;
  Result[3][0] := PV2 * PlaneNormal[0];
  Result[3][1] := PV2 * PlaneNormal[1];
  Result[3][2] := PV2 * PlaneNormal[2];
  Result[3][3] := 1;
end;

function Sub_004A859C(const M: TMatrix; const V: TAffineVector): TMatrix;
var
  Inv: TAffineVector;
  S: TMatrix;
begin
  if (Abs(V[0]) > EPSILON) and (Abs(V[1]) > EPSILON) and (Abs(V[2]) > EPSILON) then
  begin
    Inv[0] := cOneSingle / V[0];
    Inv[1] := cOneSingle / V[1];
    Inv[2] := cOneSingle / V[2];
    S := Sub_004A3DE8(Inv);
    Result := Sub_004A405C(S, M);   { 0x4A8605: the scale matrix first (EAX = S, EDX = M) }
  end
  else
    Result := M;
end;

function Sub_004A862C(const V, AMin, AMax: Single): Word;
var
  T: Single;
begin
  T := (V - AMin) / (AMax - AMin);
  if T > 1 then
    T := 1
  else if T < 0 then
    PLongWord(@T)^ := 0;
  Result := Word(Sub_004A6A5C(T * c65535));
end;

function Sub_004A8694(const W: Word; const AMin, AMax: Single): Single;
begin
  Result := (AMax - AMin) * (W / c65535) + AMin;
end;

procedure Sub_004A86C8(const V: TAffineVector; var R: TVector3w; const AMin, AMax: Single);
begin
  R[0] := Sub_004A862C(V[0], AMin, AMax);
  R[1] := Sub_004A862C(V[1], AMin, AMax);
  R[2] := Sub_004A862C(V[2], AMin, AMax);
end;

procedure Sub_004A870C(const W: TVector3w; var R: TAffineVector; const AMin, AMax: Single);
begin
  R[0] := Sub_004A8694(W[0], AMin, AMax);
  R[1] := Sub_004A8694(W[1], AMin, AMax);
  R[2] := Sub_004A8694(W[2], AMin, AMax);
end;

{ ---- Cross-type overloads: both TVector and TAffineVector arguments reach the same 3-component code. ---- }

function Sub_004A6D7C(const V: TVector): Single;
begin
  Result := Sub_004A6C5C(V[0], V[1], V[2]);
end;

function Sub_004A6D94(const V: TAffineVector): Single;
begin
  Result := Sub_004A6C5C(V[0], V[1], V[2]);
end;


function AffineVectorFromVector(const V: TVector): TAffineVector;
begin
  Result := Sub_004A215C(V);
end;

function VectorMake(const V: TAffineVector; const W: Single): TVector;
begin
  Result := Sub_004A21C8(V, W);
end;

function VectorSubtract3(const V1, V2: TAffineVector): TAffineVector;
begin
  Result := Sub_004A2504(V1, V2);
end;

procedure VectorSubtractAffine(const V1, V2: TAffineVector; var VR: TVector);
begin
  Sub_004A253C(V1, V2, VR);
end;

procedure VectorSubtractMixed(const V1: TVector; const V2: TAffineVector; var VR: TVector);
begin
  Sub_004A255C(V1, V2, VR);
end;

procedure VectorCombine(const V1, V2: TVector; const F: Single; var VR: TVector);
begin
  Sub_004A2968(V1, V2, F, VR);
end;

function VectorDot4(const V1, V2: TVector): Extended;
begin
  Result := Sub_004A29E8(V1, V2);
end;

function VectorDotMixed(const V1: TVector; const V2: TAffineVector): Extended;
begin
  Result := Sub_004A2A08(V1, V2);
end;

function VectorCross4(const V1, V2: TVector): TVector;
begin
  Result := Sub_004A2A94(V1, V2);
end;

procedure VectorCross4Into(const V1, V2: TVector; var VR: TVector);
begin
  Sub_004A2ACC(V1, V2, VR);
end;

procedure VectorCrossMixed(const V1, V2: TVector; var VR: TAffineVector);
begin
  Sub_004A2B04(V1, V2, VR);
end;

procedure NormalizeVector3(var V: TAffineVector);
begin
  Sub_004A328C(V);
end;

function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector;
  IntersectPoint: PVector; IntersectNormal: PVector): Boolean;
begin
  Result := Sub_004A758C(RayStart, RayVector, P1, P2, P3, IntersectPoint, IntersectNormal);
end;

function AffineVectorMake(const X, Y, Z: Single): TAffineVector;
begin
  Result := Sub_004A2144(X, Y, Z);
end;

procedure SetVector3(var V: TAffineVector; const Src: TVector);
begin
  Sub_004A21A0(V, Src);
end;

procedure SetVectorXYZ(var V: TAffineVector; const X, Y, Z: Single);
begin
  Sub_004A22F4(V, X, Y, Z);
end;

function VectorAddScalar(const V: TVector; const Value: Single): TAffineVector;
begin
  Result := Sub_004A23D4(V, Value);
end;

procedure AddVector3(var V1: TAffineVector; const V2: TAffineVector);
begin
  Sub_004A23F8(V1, V2);
end;

procedure AddVector4(var V1: TAffineVector; const V2: TVector);
begin
  Sub_004A2414(V1, V2);
end;

function VectorSubtractScalar(const V: TVector; const Value: Single): TAffineVector;
begin
  Result := Sub_004A260C(V, Value);
end;

procedure ScaleVector(var V: TAffineVector; const Factor: TAffineVector);
begin
  Sub_004A3648(V, Factor);
end;

function VectorDistance2(const V1, V2: TAffineVector): Extended;
begin
  Result := Sub_004A3950(V1, V2);
end;

function VectorTransform4(const V: TVector; const M: TMatrix): TVector;
begin
  Result := Sub_004A4814(V, M);
end;

function VectorTransform3(const V: TAffineVector; const M: TMatrix): TAffineVector;
begin
  Result := Sub_004A4910(V, M);
end;

function VectorTransformDirection(const V: TAffineVector; const M: TMatrix): TAffineVector;
begin
  Result := Sub_004A49B8(V, M);
end;

procedure SetAffineMatrix(var Dest: TAffineMatrix; const Src: TMatrix);
begin
  Sub_004A3DB0(Dest, Src);
end;

function AffineMatrixDeterminant(const M: TAffineMatrix): Single;
begin
  Result := Sub_004A4AF4(M);
end;

function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single;
begin
  Result := Sub_004A4B34(A1, A2, A3, B1, B2, B3, C1, C2, C3);
end;

procedure ScaleMatrix(var M: TMatrix; const Factor: Single);
begin
  Sub_004A4F8C(M, Factor);
end;

procedure TranslateMatrix(var M: TMatrix; const V: TAffineVector);
begin
  Sub_004A4FC8(M, V);
end;

procedure TransposeMatrix(var M: TMatrix);
begin
  Sub_004A5048(M);
end;

procedure TransposeScaleMatrix3(const Src: TMatrix; var Dest: TMatrix; var Scale: Single);
begin
  Sub_004A5110(Src, Dest, Scale);
end;

function QuaternionMultiply(const QL, QR: TQuaternion): TQuaternion;
begin
  Result := Sub_004A5E6C(QL, QR);
end;

function MatrixDeterminant(const M: TMatrix): Single;
begin
  Result := Sub_004A4B7C(M);
end;

procedure AdjointMatrix(var M: TMatrix);
begin
  Sub_004A4C3C(M);
end;

procedure InvertMatrix(var M: TMatrix);
begin
  Sub_004A50B8(M);
end;

function VectorNorm4(const V: TVector): Extended;
begin
  Result := Sub_004A3278(V);
end;

procedure NormalizeVector4(var V: TVector);
begin
  Sub_004A3418(V);
end;

procedure NormalizeMatrix(var M: TMatrix);
begin
  Sub_004A4FE8(M);
end;

function AnglePreservingMatrixInvert(const M: TMatrix): TMatrix;
begin
  Result := Sub_004A5158(M);
end;

function QuaternionMagnitude(const Q: TQuaternion): Single;
begin
  Result := Sub_004A5DE8(Q);
end;

procedure NormalizeQuaternion(var Q: TQuaternion);
begin
  Sub_004A5E10(Q);
end;

function QuaternionToMatrix(Q: TQuaternion): TMatrix;
begin
  Result := Sub_004A5F08(Q);
end;

function VectorNorm3(const V: TAffineVector): Extended;
begin
  Result := Sub_004A3264(V);
end;

procedure ScaleVectorScalar(var V: TAffineVector; const Factor: Single);
begin
  Sub_004A35D4(V, Factor);
end;

procedure VectorSubtract3Into(const V1, V2: TAffineVector; var VR: TAffineVector);
begin
  Sub_004A2520(V1, V2, VR);
end;

function VectorDot3(const V1, V2: TAffineVector): Extended;
begin
  Result := Sub_004A29D0(V1, V2);
end;

function VectorScale3(const V: TAffineVector; const Factor: Single): TAffineVector;
begin
  Result := Sub_004A368C(V, Factor);
end;

function VectorAdd3(const V1, V2: TAffineVector): TAffineVector;
begin
  Result := Sub_004A2338(V1, V2);
end;

function VectorDistance3(const V1, V2: TAffineVector): Extended;
begin
  Result := Sub_004A3910(V1, V2);
end;

procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector);
begin
  Sub_004A5B0C(S0Start, S0Stop, S1Start, S1Stop, Closest0, Closest1);
end;

function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single;
begin
  Result := Sub_004A5D98(S0Start, S0Stop, S1Start, S1Stop);
end;

function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector;
begin
  Result := Sub_004A597C(Point, LinePoint, LineDirection);
end;

function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single;
begin
  Result := Sub_004A59E8(Point, LinePoint, LineDirection);
end;

function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector;
begin
  Result := Sub_004A5A20(Point, SegmentStart, SegmentStop);
end;

function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single;
begin
  Result := Sub_004A5AD4(Point, SegmentStart, SegmentStop);
end;

procedure VectorSubtract4Into(const V1, V2: TVector; var VR: TVector);
begin
  Sub_004A25C4(V1, V2, VR);
end;

function PointProject(const P, Origin, Direction: TVector): Extended;
begin
  Result := Sub_004A2A40(P, Origin, Direction);
end;

function VectorDistanceSquared4(const V1, V2: TVector): Extended;
begin
  Result := Sub_004A396C(V1, V2);
end;

function PlaneEvaluatePoint(const Plane: THmgPlane; const Point: TVector): Extended;
begin
  Result := Sub_004A5810(Plane, Point);
end;

procedure CombineVector4(var VR: TVector; const V: TVector; var F: Single);
begin
  Sub_004A280C(VR, V, F);
end;

function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector;
  IntersectPoint: PVector): Boolean;
begin
  Result := Sub_004A74DC(RayStart, RayVector, PlanePoint, PlaneNormal, IntersectPoint);
end;

function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
  var Intersect1, Intersect2: TVector): Integer;
begin
  Result := Sub_004A76EC(RayStart, RayVector, SphereCenter, SphereRadius, Intersect1, Intersect2);
end;

function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer;
begin
  Result := Sub_004A7BE0(Point, Direction, Plane, IntersectPoint);
end;

procedure InitGeometryData;
const
  SingleBits: array[0..13] of LongWord = ($000116C2, $0DA24260, $40490FDB, $3C8EFA35, $42652EE1, $40C90FDB,
    $3FC90FDB, $3F490FDB, $4016CBE4, $3E22F983, $3B360B61, $43340000, $43B40000, $2EDBE6FF);
  XPi: TExtBytes = ($35, $C2, $68, $21, $A2, $DA, $0F, $C9, $00, $40);
  X2Pi: TExtBytes = ($35, $C2, $68, $21, $A2, $DA, $0F, $C9, $01, $40);
  XPIdiv180: TExtBytes = ($AE, $C8, $E9, $94, $12, $35, $FA, $8E, $F9, $3F);
  X180divPI: TExtBytes = ($C3, $BD, $0F, $1E, $D3, $E0, $2E, $E5, $04, $40);
  XSmallAngle: TExtBytes = ($3B, $DF, $4F, $8D, $97, $6E, $12, $83, $F5, $3F);
  X1e5: TExtBytes = ($23, $84, $47, $1B, $47, $AC, $C5, $A7, $EE, $3F);
  X099999: TExtBytes = ($B8, $E4, $B8, $53, $3A, $58, $FF, $FF, $FE, $3F);
var
  P: array[0..13] of PLongWord;
  I: Integer;
begin
  P[0] := @EPSILON; P[1] := @EPSILON2; P[2] := @cPI; P[3] := @cPIdiv180; P[4] := @c180divPI;
  P[5] := @c2PI; P[6] := @cPIdiv2; P[7] := @cPIdiv4; P[8] := @c3PIdiv4; P[9] := @cInv2PI;
  P[10] := @cInv360; P[11] := @c180; P[12] := @c360; P[13] := @cFastArcTan2Eps;
  for I := 0 to 13 do
    P[I]^ := SingleBits[I];
  SetExt(cXPi, XPi, 3.141592653589793);
  SetExt(cX2Pi, X2Pi, 6.283185307179586);
  SetExt(cXPIdiv180, XPIdiv180, 0.017453292519943295);
  SetExt(cX180divPI, X180divPI, 57.29577951308232);
  SetExt(cXSmallAngle, XSmallAngle, 0.001);
  SetExt(cX1e5, X1e5, 1e-05);
  SetExt(cX099999, X099999, 0.99999);
end;

initialization
  InitGeometryData;
  { PORT: the 3DNow! detection of the original initialization (0x4A8784) is not ported; vSIMD stays 0. }

end.
