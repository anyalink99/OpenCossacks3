unit OSWGeometry;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes;

type
  PMatrix = ^TMatrix;
  PIntegerVector = ^TIntegerVector;
  PVector = ^TVector;
  PByteVector = ^TByteVector;
  PAffineVector = ^TAffineVector;
  PMatrixArray = ^TMatrixArray;
  PAffineVectorArray = ^TAffineVectorArray;
  PFloatVector = ^TFloatVector;
  PTexPointArray = ^TTexPointArray;
  PVectorArray = ^TVectorArray;
  PQuaternionArray = ^TQuaternionArray;
  PFloat = ^Single;
  TFrustum = record
    pLeft: TVector;
    pTop: TVector;
    pRight: TVector;
    pBottom: TVector;
    pNear: TVector;
    pFar: TVector;
  end;
  TRenderContextClippingInfo = record
    origin: TVector;
    clippingDirection: TVector;
    viewPortRadius: Single;
    farClippingDistance: Single;
    frustum: TFrustum;
  end;
  TRectangle = record
    Left: Integer;
    Top: Integer;
    Width: Integer;
    Height: Integer;
  end;
  TTexPoint = record
    S: Single;
    T: Single;
  end;
  TIntegerVector = array[0..134217727] of Integer;
  TQuaternion = record
    Field0: TAffineVector;
    Field1: Single;
  end;
  TByteVector = array[0..134217727] of Byte;
  TXQuadrangle = array[0..11] of Single;
  TMatrixArray = array[0..268435455] of Single;
  TAffineVectorArray = array[0..402653183] of Single;
  TFloatVector = array[0..134217727] of Single;
  TTexPointArray = array[0..134217727] of TTexPoint;
  TVectorArray = array[0..268435455] of Single;
  TQuaternionArray = array[0..67108863] of TQuaternion;
  TTransformations = array[0..15] of Single;
  TEulerOrder = (eulXYZ, eulXZY, eulYXZ, eulYZX, eulZXY, eulZYX);
  TVector3f16 = array[0..2] of Word;
  TVector4f16 = array[0..3] of Word;

var
  XTexPoint: TTexPoint = (S: 1; T: 0); // @00A28BA8
  YTexPoint: TTexPoint = (S: 0; T: 1); // @00A28BB0
  XYTexPoint: TTexPoint = (S: 1; T: 1); // @00A28BB8
  NullTexPoint: TTexPoint = (S: 0; T: 0); // @00A28BC0
  XVector: TAffineVector; // @00A28BC8
  YVector: TAffineVector; // @00A28BD4
  ZVector: TAffineVector; // @00A28BE0
  XYZVector: TAffineVector; // @00A28BEC
  NullVector: TAffineVector; // @00A28BF8
  XHmgVector: TVector; // @00A28C04
  YHmgVector: TVector; // @00A28C14
  ZHmgVector: TVector; // @00A28C24
  WHmgVector: TVector; // @00A28C34
  XYZHmgVector: TVector; // @00A28C44
  XYZWHmgVector: TVector; // @00A28C54
  NullHmgVector: TVector; // @00A28C64
  ZHmgPoint: TVector; // @00A28C74
  WHmgPoint: TVector; // @00A28C84
  NullHmgPoint: TVector; // @00A28C94
  IdentityHmgMatrix: TMatrix; // @00A28CA4
  IdentityQuaternion: TQuaternion; // @00A28D24
  EPSILON: Single; // @00A28D34
  EPSILON2: Single; // @00A28D38
  cPI: Single; // @00A28D3C
  cPIdiv180: Single; // @00A28D40
  c180divPI: Single; // @00A28D44
  c2PI: Single; // @00A28D48
  cPIdiv2: Single; // @00A28D4C
  cPIdiv4: Single; // @00A28D50
  c3PIdiv4: Single; // @00A28D54
  cInv2PI: Single; // @00A28D58
  cInv360: Single; // @00A28D5C
  c180: Single; // @00A28D60
  c360: Single; // @00A28D64
  vSIMD: Byte; // @00A28D68
  cZero: Single; // @00A28D70
  cOne: Single; // @00A28D74

function Vector2fMake(const Value, Value2: Single): TVector2f; // @004B3250
function TexPointMake(const Value, Value2: Single): TTexPoint; // @004B3264
function AffineVectorMake(Value, Value2, Value3: Single): TAffineVector; overload; // @004B3278
function AffineVectorMake(const V: TVector): TAffineVector; overload; // @004B3290
procedure SetAffineVector(out V: TAffineVector; const Value, Value2, Value3: Single); // @004B32A4
procedure SetVector(var V: TAffineVector; Value, Value2, Value3: Single); overload; // @004B32BC
procedure SetVector(var V: TAffineVector; const Src: TVector); overload; // @004B32D4
procedure SetVector(var V: TAffineVector; const V2: TAffineVector); overload; // @004B32E8
function VectorMake(const V: TAffineVector; const Value: Single): TVector; overload; // @004B32FC
function VectorMake(Value, Value2, Value3, Value4: Single): TVector; overload; // @004B331C
function IntVectorMake(const Index, Index2, Index3, Index4: Integer): TVector4i; // @004B333C
function PointMake(const Value, Value2, Value3: Single): TVector; overload; // @004B3358
function PointMake(const V: TAffineVector): TVector; overload; // @004B3378
procedure SetVector(var V: TVector; const Value, Value2, Value3, Value4: Single); overload; // @004B3390
procedure SetVector(var V: TVector; const Src: TAffineVector; const Value: Single); overload; // @004B33B0
procedure SetVector(var V: TVector; const Src: TVector); overload; // @004B33D0
procedure MakePoint(var V: TVector; const Value, Value2, Value3: Single); overload;
procedure MakePoint(var V: TVector; const Src: TAffineVector); overload;
procedure MakePoint(var V: TVector; const V2: TVector); overload;
procedure MakeVector(const V: TAffineVector; Value, Value2, Value3: Single); overload;
procedure MakeVector(var V: TVector; const Src: TAffineVector); overload;
procedure MakeVector(var V: TVector; const V2: TVector); overload;
procedure RstVector(var V: TVector); // @004B3494
function VectorAdd(const V1, V2: TAffineVector): TAffineVector; overload; // @004B34A4
procedure VectorAdd(const V1, V2: TAffineVector; var VR: TAffineVector); overload; // @004B34C0
procedure VectorAdd(const V, V2: TAffineVector; var AValue: PAffineVector); overload; // @004B34DC
function VectorAdd(const V, V2: TVector): TVector; overload; // @004B34F8
function VectorAdd(const V: TAffineVector; const Value: Single): TAffineVector; overload; // @004B3540
procedure AddVector(var V1: TAffineVector; const V2: TAffineVector); overload; // @004B3564
procedure AddVector(var V1: TAffineVector; const V2: TVector); overload; // @004B3580
procedure AddVector(var V1: TVector; const V2: TVector); overload; // @004B359C
procedure AddVector(var V: TAffineVector; const Value: Single); overload; // @004B35E4
procedure VectorArrayAdd(const Src: PAffineVectorArray; const Delta: TAffineVector; const Nb: Integer; Dest: PAffineVectorArray); // @004B3608
function VectorSubtract(const V, V2: TAffineVector): TAffineVector; overload; // @004B3670
procedure VectorSubtract(const V1, V2: TAffineVector; var VR: TAffineVector); overload; // @004B368C
procedure VectorSubtract(const V1, V2: TAffineVector; var VR: TVector); overload; // @004B36A8
procedure VectorSubtract(const V1: TVector; const V2: TAffineVector; var VR: TVector); overload; // @004B36C8
function VectorSubtract(const V, V2: TVector): TVector; overload; // @004B36E8
procedure VectorSubtract(const V1, V2: TVector; var VR: TVector); overload; // @004B3730
function VectorSubtract(const V: TAffineVector; const Value: Single): TAffineVector; overload; // @004B3778
procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector); overload; // @004B379C
procedure SubtractVector(var V1: TVector; const V2: TVector); overload; // @004B37B8
procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var Value: Single); overload; // @004B3800
procedure CombineVector3fTransformw0(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix; const Value: Single); // @004B3820
procedure CombineVector3fTransformw1(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix; const Value: Single); // @004B3884
procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var AValue: PFloat); overload; // @004B38F0
function VectorCombine(const V, V2: TAffineVector; Value: Single): TAffineVector; overload; // @004B3910
function VectorCombine(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector; overload; // @004B393C
procedure CombineVector(var VR: TVector; const V: TVector; var Value: Single); overload; // @004B3978
procedure CombineVector(var VR: TVector; const V: TAffineVector; var Value: Single); overload; // @004B39D4
function VectorCombine(const V1, V2: TVector; const F1, F2: Single): TVector; overload; // @004B39F4
procedure VectorCombine(const V1, V2: TVector; const Value: Single; var V: TVector); overload; // @004B3AD4
function VectorDotProduct(const V1, V2: TAffineVector): Single; overload; // @004B3B3C
function VectorDotProduct(const V1, V2: TVector): Single; overload; // @004B3B54
function VectorDotProduct(const V1: TVector; const V2: TAffineVector): Single; overload; // @004B3B74
function PointProject(const V, Origin, Direction: TVector): Single; // @004B3BAC
function VectorCrossProduct(const V, V2: TAffineVector): TAffineVector; overload; // @004B3BCC
function VectorCrossProduct(const V1, V2: TVector): TVector; overload; // @004B3C00
procedure VectorCrossProduct(const V1, V2: TVector; var VR: TVector); overload; // @004B3C38
procedure VectorCrossProduct(const V1, V2: TVector; var VR: TAffineVector); overload; // @004B3C70
procedure VectorCrossProduct(const V1, V2: TAffineVector; var VR: TAffineVector); overload; // @004B3CA4
function Lerp(const Start, Stop, Value: Single): Single; // @004B3CD8
function VectorLerp(const V1, V2: TAffineVector; const Value: Single): TAffineVector; overload; // @004B3D6C
procedure MatrixLerp(const AValue, AValue2: TMatrix; var Value: Single; const AValue3: TMatrix); // @004B3DA0
procedure VectorLerp(const V1, V2: TAffineVector; const Value: Single; var VR: TAffineVector); overload; // @004B3EA4
function VectorLerp(const V1, V2: TVector; const Value: Single): TVector; overload; // @004B3F1C
procedure VectorLerp(const V1, V2: TVector; Value: Single; var vr: TVector); overload; // @004B3F60
function VectorAngleLerp(const V1, V2: TAffineVector; const Value: Single): TAffineVector; // @004B3FE4
procedure VectorArrayLerp_3dNow(const Src1, Src2: PVectorArray; const Value: Single; const Index: Integer; Dest: PVectorArray); overload; // @004B40D4 ?
procedure VectorArrayLerp(const Src1, Src2: PVectorArray; const Value: Single; const Index: Integer; Dest: PVectorArray); overload; // @004B4148
procedure VectorArrayLerp_3dNow(const Src1, Src2: Pointer; const AValue: Single; const AValue2: Integer; Dest: Pointer); overload; // @004B41F0 ?
procedure VectorArrayLerp(const Src1, Src2: Pointer; const AValue: Single; const AValue2: Integer; Dest: Pointer); overload; // @004B42AC
function VectorLength(const Value, Value2: Single): Single; overload; // @004B4334
function VectorLength(const V: TAffineVector): Single; overload; // @004B4368
function VectorLengthxz(const V: TAffineVector): Single; // @004B4380
function VectorLength(const V: TVector): Single; overload; // @004B4390
function VectorNorm(const Value, Value2: Single): Single; overload; // @004B43A8
function VectorNorm(const V: TAffineVector): Single; overload; // @004B43D0
function VectorNorm(const V: TVector): Single; overload; // @004B43E4
procedure NormalizeVector(var V: TAffineVector); overload; // @004B43F8
function VectorNormalize(const V: TAffineVector): TAffineVector; overload; // @004B4474
procedure NormalizeVectorArray(List: PAffineVectorArray; Index: Integer); // @004B44F0
procedure NormalizeVector(var V: TVector); overload; // @004B4584
function VectorNormalize(const V: TVector): TVector; overload; // @004B460C
function VectorAngleCosine(const V1, V2: TAffineVector): Single; // @004B4694
function VectorNegate(const V: TAffineVector): TAffineVector; overload; // @004B46D0
function VectorNegate(const V: TVector): TVector; overload; // @004B46E8
procedure NegateVector(var V: TAffineVector); overload; // @004B4708
procedure NegateVector(var V: TVector); overload; // @004B4720
procedure ScaleVector(var V: TAffineVector; const Factor: Single); overload; // @004B4740
procedure ScaleVector(var V: TVector; const Factor: Single); overload; // @004B4760
procedure ScaleVector(var V: TAffineVector; const Factor: TAffineVector); overload; // @004B47B4
procedure ScaleVector(var V: TVector; const Factor: TVector); overload; // @004B47D0
function VectorScale(const V: TAffineVector; Value: Single): TAffineVector; overload; // @004B47F8
procedure VectorScale(const V: TAffineVector; const Factor: Single; var VR: TAffineVector); overload; // @004B4818
function VectorScale(const V: TVector; const Factor: Single): TVector; overload; // @004B4838
procedure VectorScale(const V: TVector; Value: Single; var V2: TVector); overload; // @004B4864
function VectorScale(const V1, V2: TVector): TVector; overload; // @004B48AC
function MatrixEquals(const M1, M2: TMatrix): Boolean; // @004B48D4
function VectorEquals(const V1, V2: TVector): Boolean; overload; // @004B499C
function VectorEquals(const V1, V2: TAffineVector): Boolean; overload; // @004B49C4
function AffineVectorEquals(const V, V2: TVector): Boolean; // @004B4A08
function VectorIsNull(var P0: TVector): Boolean; // @004B4A28
function VectorSpacing(const V1, V2: TAffineVector): Single; // @004B4A60
function VectorDistance(const V1, V2: TAffineVector): Single; overload; // @004B4A7C
function VectorDistance(const V1, V2: TVector): Single; overload; // @004B4A9C
function VectorDistance2(const V1, V2: TAffineVector): Single; overload; // @004B4ABC
function VectorDistance2(const V1, V2: TVector): Single; overload; // @004B4AD8
function VectorDistance2xz(const V1, V2: TAffineVector): Single; overload; // @004B4AF4
function VectorDistance2xz(const V1, V2: TVector): Single; overload; // @004B4B08
function VectorDistancexz(const V1, V2: TVector): Single; // @004B4B1C
function VectorPerpendicular(const V, V2: TAffineVector): TAffineVector; // @004B4B3C
function VectorReflect(const V, V2: TAffineVector): TAffineVector; // @004B4B7C
procedure RotateVector(var V: TVector; const Axis: TAffineVector; const Angle: Single); overload; // @004B4BB4
procedure RotateVector(var V: TAffineVector; const Axis: TAffineVector; const Angle: Single); overload; // @004B4BF0
procedure RotateVector(var V, V2: TVector; const Angle: Single); overload; // @004B4C30
function VectorRotate(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector; overload; // @004B4C6C
function VectorRotate(const V, Axis: TAffineVector; const Angle: Single): TAffineVector; overload; // @004B4CA0
function VectorRotate(const V, Axis: TVector; const Angle: Single): TVector; overload; // @004B4CD4
procedure RotateVectorAroundY(var V: TAffineVector; const Alpha: Single); // @004B4D08
function VectorRotateAroundx(const V: TAffineVector; const Alpha: Single): TAffineVector; // @004B4D50
function VectorRotateAroundY(const V: TAffineVector; const Alpha: Single): TAffineVector; overload; // @004B4D9C
procedure VectorRotateAroundY(const V: TAffineVector; Value: Single; const V2: TAffineVector); overload; // @004B4DE8
function VectorRotateAroundz(const V: TAffineVector; const Alpha: Single): TAffineVector; // @004B4E34
function VectorAbs(const V: TVector): TVector; // @004B4E80
procedure SetMatrix(var AValue: TMatrix4d; const Src: TMatrix); overload; // @004B4EAC
procedure SetMatrix(var Dest: TAffineMatrix; const Src: TMatrix); overload; // @004B4F1C
function CreateScaleMatrix(const V: TAffineVector): TMatrix; // @004B4F54
function CreateScaleAndTranslationMatrix(const Scale, Offset: TVector): TMatrix; // @004B4F9C
function CreateRotationMatrixx(const Sine, Cosine: Single): TMatrix; // @004B4FD4
function CreateRotationMatrixy(const Sine, Cosine: Single): TMatrix; // @004B5018
function CreateRotationMatrixz(const Sine, Cosine: Single): TMatrix; // @004B505C
function CreateRotationMatrix(const Axis: TAffineVector; const Angle: Single): TMatrix; overload; // @004B50A0
function CreateRotationMatrix(const Axis: TVector; const Angle: Single): TMatrix; overload; // @004B51AC
function MatrixMultiply(const AValue, AValue2: TMatrix): TMatrix; overload; // @004B51C8
procedure MatrixMultiply(const M1, M2: TMatrix; var MR: TMatrix); overload; // @004B55A4
function VectorTransform(const V: TVector; const AValue: TMatrix): TVector; overload; // @004B5980
function VectorTransform(const V: TAffineVector; const AValue: TMatrix): TAffineVector; overload; // @004B5A7C
procedure VectorTransform(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix); overload; // @004B5AD0
function NormTransform(const V: TAffineVector; const AValue: TMatrix): TAffineVector; overload; // @004B5B24
procedure NormTransform(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix); overload; // @004B5B70
function VectorTransform(const V: TAffineVector; const AValue: TAffineMatrix): TAffineVector; overload; // @004B5BBC
function MatrixDeterminant(const AValue: TAffineMatrix): Single; overload; // @004B5C60
function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single; // @004B5CA0
function MatrixDeterminant(const AValue: TMatrix): Single; overload; // @004B5CE8
procedure AdjointMatrix(var AValue: TMatrix); // @004B5DA8
procedure ScaleMatrix(var AValue: TMatrix; const Factor: Single); // @004B60F8
procedure TranslateMatrix(var AValue: TMatrix; const V: TVector); // @004B6134
procedure NormalizeMatrix(var AValue: TMatrix); // @004B6154
procedure TransposeMatrix(var AValue: TMatrix); // @004B61B4
procedure InvertMatrix(var AValue: TMatrix); // @004B6224
procedure Transpose_Scale_m33(const Src: TMatrix; var Dest: TMatrix; var Scale: Single); // @004B627C
function AnglePreservingMatrixInvert(const AValue: TMatrix): TMatrix; // @004B62C4
function MatrixDecompose(const AValue: TMatrix; var Tran: TTransformations): Boolean; // @004B6384
function CalcPlaneNormal(const P1, P2, P3: TAffineVector): TAffineVector; overload; // @004B67C0
procedure CalcPlaneNormal(const P1, P2, P3: TAffineVector; var VR: TAffineVector); overload; // @004B6808
procedure CalcPlaneNormal(const P1, P2, P3: TVector; var VR: TAffineVector); overload; // @004B6850
function PlaneMake(const Point, Normal: TAffineVector): TVector; overload; // @004B6898
function PlaneMake(const Point, Normal: TVector): TVector; overload; // @004B68C4
function PlaneMake(const P1, P2, P3: TAffineVector): TVector; overload; // @004B68F0
procedure NormalizePlane(var Plane: TVector); // @004B6920
function PlaneEvaluatePoint(const Plane: TVector; const Point: TAffineVector): Single; overload; // @004B6960
function PlaneEvaluatePoint(const Plane, Point: TVector): Single; overload; // @004B697C
function PlaneEvaluatePoint1(const Plane: TVector; const Point: TAffineVector): Single; overload; // @004B6998
function PlaneEvaluatePoint1(const Plane, V: TVector): Single; overload; // @004B69F0
function PointiSinHalfSpace(const V, V2, V3: TVector): Boolean; overload; // @004B6A48
function PointiSinHalfSpace(const V, V2, V3: TAffineVector): Boolean; overload; // @004B6A70
function PointPlaneDistance(const Point, PlanePoint, PlaneNormal: TVector): Single; overload; // @004B6A98
function PointPlaneDistance(const V, V2, V3: TAffineVector): Single; overload; // @004B6AC0
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector; // @004B6AE8
function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single; // @004B6B54
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; // @004B6B8C
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single; // @004B6C40
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector); // @004B6C78
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single; // @004B6F04
function QuaternionMake(const AValue: array of Single; const Real: Single): TQuaternion; // @004B6F38
function QuaternionMagnitude(const AValue: TQuaternion): Single; // @004B6F54
procedure NormalizeQuaternion(var AValue: TQuaternion); // @004B6F7C
function QuaternionMultiply(const QL, QR: TQuaternion): TQuaternion; // @004B6FD8
function QuaternionToMatrix(AValue: TQuaternion): TMatrix; // @004B7074
function QuaternionFromAngleAxis(const Angle: Single; const Axis: TAffineVector): TQuaternion; // @004B7208
function QuaternionFromRollPitchyaw(const Value, Value2, Value3: Single): TQuaternion; // @004B7278
function QuaternionFromEuler(const Value, Value2, Value3: Single; Order: TEulerOrder): TQuaternion; // @004B7334
function Log2(const Value: Single): Single; // @004B7540
function Power(const Base, Exponent: Single): Single; overload; // @004B757C
function Power(const Base: Single; const Exponent: Integer): Single; overload; // @004B75F8
function DegToRad(const Degrees: Single): Single; // @004B7650
function RadToDeg(const Radians: Single): Single; // @004B768C
function NormalizeAngle(const Angle: Single): Single; // @004B769C
function NormalizeDegAngle(const Angle: Single): Single; // @004B7728
procedure SinCos(const Theta: Extended; var Sine, Cosine: Extended); overload; // @004B7790
procedure SinCos(const Theta: Single; var Sine, Cosine: Single); overload; // @004B77A0
procedure SinCos(const Theta, Radius: Single; var Sine, Cosine: Single); overload; // @004B77B0
procedure PrepareSinCosCache(const AValue, AValue2: array of Single; StartAngle, StopAngle: Single); // @004B77C8
function ArcCos(const AValue: Extended): Extended; overload; // @004B78E8
function ArcCos(const Value: Single): Single; overload; // @004B7924
function ArcSin(const Value: Single): Single; // @004B7940 ?
function ArcTan2(const AValue, AValue2: Extended): Extended; overload; // @004B7994
function ArcTan2(const Value, Value2: Single): Single; overload; // @004B79A4
function FastArcTan2(const Value, Value2: Single): Single; // @004B79B4
function Tan(const Value: Single): Single; // @004B7A80 ?
function RSqrt(const Value: Single): Single; // @004B7AA0
function RLength(const Value, Value2: Single): Single; // @004B7ADC
function Trunc(const Value: Single): Integer; // @004B7AF8
function Int(const Value: Single): Single; // @004B7B18 ?
function RoundInt(const Value: Single): Single; // @004B7B38
function Frac(const AValue: Extended): Extended; overload; // @004B7B44
function Frac(const Value: Single): Single; overload; // @004B7B68
function Frac(const V: TAffineVector): TAffineVector; overload; // @004B7B8C
function Round(const Value: Single): Integer; // @004B7BC8
function Ceil(const Value: Single): Integer; // @004B7BD8
function Floor(const Value: Single): Integer; // @004B7C0C
function FastFloor(const Value: Single): Integer; // @004B7C40
function Sign(const Value: Single): Integer; // @004B7C64
function IsInRange(const Value, Value2, Value3: Single): Boolean; // @004B7C9C
function MinFloat(const Value, Value2: Single): Single; // @004B7CE8
function MaxFloat(const Value, Value2: Single): Single; overload;
function MaxFloat(const AValue, AValue2: Double): Double; overload;
function MaxFloat(const AValue, AValue2, AValue3: Extended): Extended; overload;
function MaxFloat(const AValue, AValue2: Extended): Extended; overload;
function MaxFloat(const Value, Value2, Value3: Single): Single; overload;
function MinInt64(const AValue, AValue2: Int64): Int64; // @004B7F48
function MinInteger(const Index, Index2: Integer): Integer; // @004B7F88
function MaxInteger(const Index, Index2: Integer): Integer; // @004B7F90
function TriangleArea(const P1, P2, P3: TAffineVector): Single; // @004B7F98
procedure OffsetFloatArray(const AValue: array of Single; var Value: Single); // @004B7FF4
function MaxXYZComponent(const V: TAffineVector): Single; // @004B800C
procedure MaxVector(var V: TVector; const V1: TVector); // @004B8024
function ClampVector(const V, VMin, VMax: TVector): TVector; // @004B8068
function ClampValue(const AValue, AMin, AMax: Integer): Integer; overload; // @004B80CC
function ClampValue(const AValue, AMin, AMax: Single): Single; overload; // @004B80DC
function ClampValue(const AValue, AMin: Single): Single; overload; // @004B8140
procedure DivMod(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word); // @004B8200
function QuaternionsLerp(const QStart, QEnd: TQuaternion; const Value: Single): TQuaternion; // @004B821C
procedure EulerFromMatrix(const AValue: TMatrix; var V: TAffineVector; Order: TEulerOrder); // @004B8374
function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector; IntersectPoint: PVector): Boolean; // @004B8754
function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector; out V1, V2: TVector): Boolean; // @004B8804
function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single; var Intersect1, Intersect2: TVector): Integer; // @004B8964
function LineSphereIntersect(const V, V2, V3: TVector; Value: Single; const V4, V5: TVector): Boolean; // @004B8A70
function Cast3PlanesIntersect(P1, P2, P3: TVector; var Point: TAffineVector): Boolean; overload; // @004B8B08
function Cast3PlanesIntersect(P1, P2, P3: TVector; var Point: TVector): Boolean; overload; // @004B8C80
function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer; overload; // @004B8E58
function IntersectLinePlane(const Point, Direction: TAffineVector; const Plane: TVector; IntersectPoint: PAffineVector): Integer; overload; // @004B8EE4
function ExtractFrustumFromModelviewProjection(const MVP: TMatrix): TFrustum; // @004B8F78
function IsVolumeClipped1(const Point: TVector; const RCCI: Single; const Radius: TRenderContextClippingInfo): Boolean; overload; // @004B90A0
function IsPointClipped(const V: TVector; const Frustum: TFrustum): Boolean; overload; // @004B90B0
function IsPointClipped(const Point: TAffineVector; const Frustum: TFrustum): Boolean; overload; // @004B917C
function IsAroundPointClipped(const Point: TVector; const Frustum: TFrustum; const Radius: Single): Boolean; // @004B9248
function IsVolumeClipped1(const Point: TAffineVector; const RCCI: Single; const Radius: TRenderContextClippingInfo): Boolean; overload; // @004B94D4
function IsVolumeClipped1(const AMin, AMax: TAffineVector; const RCCI: TRenderContextClippingInfo): Boolean; overload; // @004B96C0
function MakeReflectionMatrix(const PlanePoint, PlaneNormal: TAffineVector): TMatrix; // @004B9718
function UnscaleMatrix(const AValue: TMatrix; const V: TAffineVector): TMatrix; // @004B9814
function Flt32ToFlt16(const Value, AMin, AMax: Single): Word; // @004B98A4
function VEC3fToVEC3f16(const V: TAffineVector; var Value: Single; const AMin: Single): TVector3f16; // @004B9940 ?
function VEC4fToVEC4f16(const V: TVector; var Value: Single; const AMin: Single): TVector4f16; // @004B9984 ?

implementation


function Vector2fMake(const Value, Value2: Single): TVector2f; {@004B3250}
begin
end;

function TexPointMake(const Value, Value2: Single): TTexPoint; {@004B3264}
begin
end;

function AffineVectorMake(Value, Value2, Value3: Single): TAffineVector; {@004B3278}
begin
end;

function AffineVectorMake(const V: TVector): TAffineVector; {@004B3290}
begin
end;

procedure SetAffineVector(out V: TAffineVector; const Value, Value2, Value3: Single); {@004B32A4}
begin
end;

procedure SetVector(var V: TAffineVector; Value, Value2, Value3: Single); {@004B32BC}
begin
end;

procedure SetVector(var V: TAffineVector; const Src: TVector); {@004B32D4}
begin
end;

procedure SetVector(var V: TAffineVector; const V2: TAffineVector); {@004B32E8}
begin
end;

function VectorMake(const V: TAffineVector; const Value: Single): TVector; {@004B32FC}
begin
end;

function VectorMake(Value, Value2, Value3, Value4: Single): TVector; {@004B331C}
begin
end;

function IntVectorMake(const Index, Index2, Index3, Index4: Integer): TVector4i; {@004B333C}
begin
end;

function PointMake(const Value, Value2, Value3: Single): TVector; {@004B3358}
begin
end;

function PointMake(const V: TAffineVector): TVector; {@004B3378}
begin
end;

procedure SetVector(var V: TVector; const Value, Value2, Value3, Value4: Single); {@004B3390}
begin
end;

procedure SetVector(var V: TVector; const Src: TAffineVector; const Value: Single); {@004B33B0}
begin
end;

procedure SetVector(var V: TVector; const Src: TVector); {@004B33D0}
begin
end;

procedure MakePoint(var V: TVector; const Value, Value2, Value3: Single);
begin
end;

procedure MakePoint(var V: TVector; const Src: TAffineVector);
begin
end;

procedure MakePoint(var V: TVector; const V2: TVector);
begin
  V[0] := V2[0];
  V[1] := V2[1];
  V[2] := V2[2];
  V[3] := cOne;
end;

procedure MakeVector(const V: TAffineVector; Value, Value2, Value3: Single);
begin
end;

procedure MakeVector(var V: TVector; const Src: TAffineVector);
begin
end;

procedure MakeVector(var V: TVector; const V2: TVector);
begin
  V[0] := V2[0];
  V[1] := V2[1];
  V[2] := V2[2];
  V[3] := cZero;
end;

procedure RstVector(var V: TVector); {@004B3494}
begin
end;

function VectorAdd(const V1, V2: TAffineVector): TAffineVector; {@004B34A4}
begin
end;

procedure VectorAdd(const V1, V2: TAffineVector; var VR: TAffineVector); {@004B34C0}
begin
end;

procedure VectorAdd(const V, V2: TAffineVector; var AValue: PAffineVector); {@004B34DC}
begin
end;

function VectorAdd(const V, V2: TVector): TVector; {@004B34F8}
begin
end;

function VectorAdd(const V: TAffineVector; const Value: Single): TAffineVector; {@004B3540}
begin
end;

procedure AddVector(var V1: TAffineVector; const V2: TAffineVector); {@004B3564}
begin
end;

procedure AddVector(var V1: TAffineVector; const V2: TVector); {@004B3580}
begin
end;

procedure AddVector(var V1: TVector; const V2: TVector); {@004B359C}
begin
end;

procedure AddVector(var V: TAffineVector; const Value: Single); {@004B35E4}
begin
end;

procedure VectorArrayAdd(const Src: PAffineVectorArray; const Delta: TAffineVector; const Nb: Integer; Dest: PAffineVectorArray); {@004B3608}
begin
end;

function VectorSubtract(const V, V2: TAffineVector): TAffineVector; {@004B3670}
begin
end;

procedure VectorSubtract(const V1, V2: TAffineVector; var VR: TAffineVector); {@004B368C}
begin
end;

procedure VectorSubtract(const V1, V2: TAffineVector; var VR: TVector); {@004B36A8}
begin
end;

procedure VectorSubtract(const V1: TVector; const V2: TAffineVector; var VR: TVector); {@004B36C8}
begin
end;

function VectorSubtract(const V, V2: TVector): TVector; {@004B36E8}
begin
end;

procedure VectorSubtract(const V1, V2: TVector; var VR: TVector); {@004B3730}
begin
end;

function VectorSubtract(const V: TAffineVector; const Value: Single): TAffineVector; {@004B3778}
begin
end;

procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector); {@004B379C}
begin
end;

procedure SubtractVector(var V1: TVector; const V2: TVector); {@004B37B8}
begin
end;

procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var Value: Single); {@004B3800}
begin
end;

procedure CombineVector3fTransformw0(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix; const Value: Single); {@004B3820}
begin
end;

procedure CombineVector3fTransformw1(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix; const Value: Single); {@004B3884}
begin
end;

procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var AValue: PFloat); {@004B38F0}
begin
end;

function VectorCombine(const V, V2: TAffineVector; Value: Single): TAffineVector; {@004B3910}
begin
end;

function VectorCombine(const V1, V2: TAffineVector; const F1, F2: Single): TAffineVector; {@004B393C}
begin
end;

procedure CombineVector(var VR: TVector; const V: TVector; var Value: Single); {@004B3978}
begin
end;

procedure CombineVector(var VR: TVector; const V: TAffineVector; var Value: Single); {@004B39D4}
begin
end;

function VectorCombine(const V1, V2: TVector; const F1, F2: Single): TVector; {@004B39F4}
begin
end;

procedure VectorCombine(const V1, V2: TVector; const Value: Single; var V: TVector); {@004B3AD4}
begin
end;

function VectorDotProduct(const V1, V2: TAffineVector): Single; {@004B3B3C}
begin
end;

function VectorDotProduct(const V1, V2: TVector): Single; {@004B3B54}
begin
end;

function VectorDotProduct(const V1: TVector; const V2: TAffineVector): Single; {@004B3B74}
begin
end;

function PointProject(const V, Origin, Direction: TVector): Single; {@004B3BAC}
begin
end;

function VectorCrossProduct(const V, V2: TAffineVector): TAffineVector; {@004B3BCC}
begin
end;

function VectorCrossProduct(const V1, V2: TVector): TVector; {@004B3C00}
begin
end;

procedure VectorCrossProduct(const V1, V2: TVector; var VR: TVector); {@004B3C38}
begin
end;

procedure VectorCrossProduct(const V1, V2: TVector; var VR: TAffineVector); {@004B3C70}
begin
end;

procedure VectorCrossProduct(const V1, V2: TAffineVector; var VR: TAffineVector); {@004B3CA4}
begin
end;

function Lerp(const Start, Stop, Value: Single): Single; {@004B3CD8}
begin
end;

function VectorLerp(const V1, V2: TAffineVector; const Value: Single): TAffineVector; {@004B3D6C}
begin
end;

procedure MatrixLerp(const AValue, AValue2: TMatrix; var Value: Single; const AValue3: TMatrix); {@004B3DA0}
begin
end;

procedure VectorLerp(const V1, V2: TAffineVector; const Value: Single; var VR: TAffineVector); {@004B3EA4}
begin
end;

function VectorLerp(const V1, V2: TVector; const Value: Single): TVector; {@004B3F1C}
begin
end;

procedure VectorLerp(const V1, V2: TVector; Value: Single; var vr: TVector); {@004B3F60}
begin
end;

function VectorAngleLerp(const V1, V2: TAffineVector; const Value: Single): TAffineVector; {@004B3FE4}
begin
end;

procedure VectorArrayLerp_3dNow(const Src1, Src2: PVectorArray; const Value: Single; const Index: Integer; Dest: PVectorArray); {@004B40D4}
begin
end;

procedure VectorArrayLerp(const Src1, Src2: PVectorArray; const Value: Single; const Index: Integer; Dest: PVectorArray); {@004B4148}
begin
end;

procedure VectorArrayLerp_3dNow(const Src1, Src2: Pointer; const AValue: Single; const AValue2: Integer; Dest: Pointer); {@004B41F0}
begin
end;

procedure VectorArrayLerp(const Src1, Src2: Pointer; const AValue: Single; const AValue2: Integer; Dest: Pointer); {@004B42AC}
begin
end;

function VectorLength(const Value, Value2: Single): Single; {@004B4334}
begin
end;

function VectorLength(const V: TAffineVector): Single; {@004B4368}
begin
end;

function VectorLengthxz(const V: TAffineVector): Single; {@004B4380}
begin
end;

function VectorLength(const V: TVector): Single; {@004B4390}
begin
end;

function VectorNorm(const Value, Value2: Single): Single; {@004B43A8}
begin
end;

function VectorNorm(const V: TAffineVector): Single; {@004B43D0}
begin
end;

function VectorNorm(const V: TVector): Single; {@004B43E4}
begin
end;

procedure NormalizeVector(var V: TAffineVector); {@004B43F8}
begin
end;

function VectorNormalize(const V: TAffineVector): TAffineVector; {@004B4474}
begin
end;

procedure NormalizeVectorArray(List: PAffineVectorArray; Index: Integer); {@004B44F0}
begin
end;

procedure NormalizeVector(var V: TVector); {@004B4584}
begin
end;

function VectorNormalize(const V: TVector): TVector; {@004B460C}
begin
end;

function VectorAngleCosine(const V1, V2: TAffineVector): Single; {@004B4694}
begin
end;

function VectorNegate(const V: TAffineVector): TAffineVector; {@004B46D0}
begin
end;

function VectorNegate(const V: TVector): TVector; {@004B46E8}
begin
end;

procedure NegateVector(var V: TAffineVector); {@004B4708}
begin
end;

procedure NegateVector(var V: TVector); {@004B4720}
begin
end;

procedure ScaleVector(var V: TAffineVector; const Factor: Single); {@004B4740}
begin
end;

procedure ScaleVector(var V: TVector; const Factor: Single); {@004B4760}
begin
end;

procedure ScaleVector(var V: TAffineVector; const Factor: TAffineVector); {@004B47B4}
begin
end;

procedure ScaleVector(var V: TVector; const Factor: TVector); {@004B47D0}
begin
end;

function VectorScale(const V: TAffineVector; Value: Single): TAffineVector; {@004B47F8}
begin
end;

procedure VectorScale(const V: TAffineVector; const Factor: Single; var VR: TAffineVector); {@004B4818}
begin
end;

function VectorScale(const V: TVector; const Factor: Single): TVector; {@004B4838}
begin
end;

procedure VectorScale(const V: TVector; Value: Single; var V2: TVector); {@004B4864}
begin
end;

function VectorScale(const V1, V2: TVector): TVector; {@004B48AC}
begin
end;

function MatrixEquals(const M1, M2: TMatrix): Boolean; {@004B48D4}
begin
end;

function VectorEquals(const V1, V2: TVector): Boolean; {@004B499C}
begin
end;

function VectorEquals(const V1, V2: TAffineVector): Boolean; {@004B49C4}
begin
end;

function AffineVectorEquals(const V, V2: TVector): Boolean; {@004B4A08}
begin
end;

function VectorIsNull(var P0: TVector): Boolean; {@004B4A28}
begin
end;

function VectorSpacing(const V1, V2: TAffineVector): Single; {@004B4A60}
begin
end;

function VectorDistance(const V1, V2: TAffineVector): Single; {@004B4A7C}
begin
end;

function VectorDistance(const V1, V2: TVector): Single; {@004B4A9C}
begin
end;

function VectorDistance2(const V1, V2: TAffineVector): Single; {@004B4ABC}
begin
end;

function VectorDistance2(const V1, V2: TVector): Single; {@004B4AD8}
begin
end;

function VectorDistance2xz(const V1, V2: TAffineVector): Single; {@004B4AF4}
begin
end;

function VectorDistance2xz(const V1, V2: TVector): Single; {@004B4B08}
begin
end;

function VectorDistancexz(const V1, V2: TVector): Single; {@004B4B1C}
begin
end;

function VectorPerpendicular(const V, V2: TAffineVector): TAffineVector; {@004B4B3C}
begin
end;

function VectorReflect(const V, V2: TAffineVector): TAffineVector; {@004B4B7C}
begin
end;

procedure RotateVector(var V: TVector; const Axis: TAffineVector; const Angle: Single); {@004B4BB4}
begin
end;

procedure RotateVector(var V: TAffineVector; const Axis: TAffineVector; const Angle: Single); {@004B4BF0}
begin
end;

procedure RotateVector(var V, V2: TVector; const Angle: Single); {@004B4C30}
begin
end;

function VectorRotate(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector; {@004B4C6C}
begin
end;

function VectorRotate(const V, Axis: TAffineVector; const Angle: Single): TAffineVector; {@004B4CA0}
begin
end;

function VectorRotate(const V, Axis: TVector; const Angle: Single): TVector; {@004B4CD4}
begin
end;

procedure RotateVectorAroundY(var V: TAffineVector; const Alpha: Single); {@004B4D08}
begin
end;

function VectorRotateAroundx(const V: TAffineVector; const Alpha: Single): TAffineVector; {@004B4D50}
begin
end;

function VectorRotateAroundY(const V: TAffineVector; const Alpha: Single): TAffineVector; {@004B4D9C}
begin
end;

procedure VectorRotateAroundY(const V: TAffineVector; Value: Single; const V2: TAffineVector); {@004B4DE8}
begin
end;

function VectorRotateAroundz(const V: TAffineVector; const Alpha: Single): TAffineVector; {@004B4E34}
begin
end;

function VectorAbs(const V: TVector): TVector; {@004B4E80}
begin
end;

procedure SetMatrix(var AValue: TMatrix4d; const Src: TMatrix); {@004B4EAC}
begin
end;

procedure SetMatrix(var Dest: TAffineMatrix; const Src: TMatrix); {@004B4F1C}
begin
end;

function CreateScaleMatrix(const V: TAffineVector): TMatrix; {@004B4F54}
begin
end;

function CreateScaleAndTranslationMatrix(const Scale, Offset: TVector): TMatrix; {@004B4F9C}
begin
end;

function CreateRotationMatrixx(const Sine, Cosine: Single): TMatrix; {@004B4FD4}
begin
end;

function CreateRotationMatrixy(const Sine, Cosine: Single): TMatrix; {@004B5018}
begin
end;

function CreateRotationMatrixz(const Sine, Cosine: Single): TMatrix; {@004B505C}
begin
end;

function CreateRotationMatrix(const Axis: TAffineVector; const Angle: Single): TMatrix; {@004B50A0}
begin
end;

function CreateRotationMatrix(const Axis: TVector; const Angle: Single): TMatrix; {@004B51AC}
begin
end;

function MatrixMultiply(const AValue, AValue2: TMatrix): TMatrix; {@004B51C8}
begin
end;

procedure MatrixMultiply(const M1, M2: TMatrix; var MR: TMatrix); {@004B55A4}
begin
end;

function VectorTransform(const V: TVector; const AValue: TMatrix): TVector; {@004B5980}
begin
end;

function VectorTransform(const V: TAffineVector; const AValue: TMatrix): TAffineVector; {@004B5A7C}
begin
end;

procedure VectorTransform(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix); {@004B5AD0}
begin
end;

function NormTransform(const V: TAffineVector; const AValue: TMatrix): TAffineVector; {@004B5B24}
begin
end;

procedure NormTransform(var VR: TAffineVector; const V: TAffineVector; const AValue: TMatrix); {@004B5B70}
begin
end;

function VectorTransform(const V: TAffineVector; const AValue: TAffineMatrix): TAffineVector; {@004B5BBC}
begin
end;

function MatrixDeterminant(const AValue: TAffineMatrix): Single; {@004B5C60}
begin
end;

function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single; {@004B5CA0}
begin
end;

function MatrixDeterminant(const AValue: TMatrix): Single; {@004B5CE8}
begin
end;

procedure AdjointMatrix(var AValue: TMatrix); {@004B5DA8}
begin
end;

procedure ScaleMatrix(var AValue: TMatrix; const Factor: Single); {@004B60F8}
begin
end;

procedure TranslateMatrix(var AValue: TMatrix; const V: TVector); {@004B6134}
begin
end;

procedure NormalizeMatrix(var AValue: TMatrix); {@004B6154}
begin
end;

procedure TransposeMatrix(var AValue: TMatrix); {@004B61B4}
begin
end;

procedure InvertMatrix(var AValue: TMatrix); {@004B6224}
begin
end;

procedure Transpose_Scale_m33(const Src: TMatrix; var Dest: TMatrix; var Scale: Single); {@004B627C}
begin
end;

function AnglePreservingMatrixInvert(const AValue: TMatrix): TMatrix; {@004B62C4}
begin
end;

function MatrixDecompose(const AValue: TMatrix; var Tran: TTransformations): Boolean; {@004B6384}
begin
end;

function CalcPlaneNormal(const P1, P2, P3: TAffineVector): TAffineVector; {@004B67C0}
begin
end;

procedure CalcPlaneNormal(const P1, P2, P3: TAffineVector; var VR: TAffineVector); {@004B6808}
begin
end;

procedure CalcPlaneNormal(const P1, P2, P3: TVector; var VR: TAffineVector); {@004B6850}
begin
end;

function PlaneMake(const Point, Normal: TAffineVector): TVector; {@004B6898}
begin
end;

function PlaneMake(const Point, Normal: TVector): TVector; {@004B68C4}
begin
end;

function PlaneMake(const P1, P2, P3: TAffineVector): TVector; {@004B68F0}
begin
end;

procedure NormalizePlane(var Plane: TVector); {@004B6920}
begin
end;

function PlaneEvaluatePoint(const Plane: TVector; const Point: TAffineVector): Single; {@004B6960}
begin
end;

function PlaneEvaluatePoint(const Plane, Point: TVector): Single; {@004B697C}
begin
end;

function PlaneEvaluatePoint1(const Plane: TVector; const Point: TAffineVector): Single; {@004B6998}
begin
end;

function PlaneEvaluatePoint1(const Plane, V: TVector): Single; {@004B69F0}
begin
end;

function PointiSinHalfSpace(const V, V2, V3: TVector): Boolean; {@004B6A48}
begin
end;

function PointiSinHalfSpace(const V, V2, V3: TAffineVector): Boolean; {@004B6A70}
begin
end;

function PointPlaneDistance(const Point, PlanePoint, PlaneNormal: TVector): Single; {@004B6A98}
begin
end;

function PointPlaneDistance(const V, V2, V3: TAffineVector): Single; {@004B6AC0}
begin
end;

function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector; {@004B6AE8}
begin
end;

function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single; {@004B6B54}
begin
end;

function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; {@004B6B8C}
begin
end;

function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single; {@004B6C40}
begin
end;

procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector); {@004B6C78}
begin
end;

function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single; {@004B6F04}
begin
end;

function QuaternionMake(const AValue: array of Single; const Real: Single): TQuaternion; {@004B6F38}
begin
end;

function QuaternionMagnitude(const AValue: TQuaternion): Single; {@004B6F54}
begin
end;

procedure NormalizeQuaternion(var AValue: TQuaternion); {@004B6F7C}
begin
end;

function QuaternionMultiply(const QL, QR: TQuaternion): TQuaternion; {@004B6FD8}
begin
end;

function QuaternionToMatrix(AValue: TQuaternion): TMatrix; {@004B7074}
begin
end;

function QuaternionFromAngleAxis(const Angle: Single; const Axis: TAffineVector): TQuaternion; {@004B7208}
begin
end;

function QuaternionFromRollPitchyaw(const Value, Value2, Value3: Single): TQuaternion; {@004B7278}
begin
end;

function QuaternionFromEuler(const Value, Value2, Value3: Single; Order: TEulerOrder): TQuaternion; {@004B7334}
begin
end;

function Log2(const Value: Single): Single; {@004B7540}
begin
end;

function Power(const Base, Exponent: Single): Single; {@004B757C}
begin
end;

function Power(const Base: Single; const Exponent: Integer): Single; {@004B75F8}
begin
end;

function DegToRad(const Degrees: Single): Single; {@004B7650}
begin
end;

function RadToDeg(const Radians: Single): Single; {@004B768C}
begin
end;

function NormalizeAngle(const Angle: Single): Single; {@004B769C}
begin
end;

function NormalizeDegAngle(const Angle: Single): Single; {@004B7728}
begin
end;

procedure SinCos(const Theta: Extended; var Sine, Cosine: Extended); {@004B7790}
begin
end;

procedure SinCos(const Theta: Single; var Sine, Cosine: Single); {@004B77A0}
begin
end;

procedure SinCos(const Theta, Radius: Single; var Sine, Cosine: Single); {@004B77B0}
begin
end;

procedure PrepareSinCosCache(const AValue, AValue2: array of Single; StartAngle, StopAngle: Single); {@004B77C8}
begin
end;

function ArcCos(const AValue: Extended): Extended; {@004B78E8}
begin
end;

function ArcCos(const Value: Single): Single; {@004B7924}
begin
end;

function ArcSin(const Value: Single): Single; {@004B7940}
begin
end;

function ArcTan2(const AValue, AValue2: Extended): Extended; {@004B7994}
begin
end;

function ArcTan2(const Value, Value2: Single): Single; {@004B79A4}
begin
end;

function FastArcTan2(const Value, Value2: Single): Single; {@004B79B4}
begin
end;

function Tan(const Value: Single): Single; {@004B7A80}
begin
end;

function RSqrt(const Value: Single): Single; {@004B7AA0}
begin
end;

function RLength(const Value, Value2: Single): Single; {@004B7ADC}
begin
end;

function Trunc(const Value: Single): Integer; {@004B7AF8}
begin
end;

function Int(const Value: Single): Single; {@004B7B18}
begin
end;

function RoundInt(const Value: Single): Single; {@004B7B38}
begin
end;

function Frac(const AValue: Extended): Extended; {@004B7B44}
begin
end;

function Frac(const Value: Single): Single; {@004B7B68}
begin
end;

function Frac(const V: TAffineVector): TAffineVector; {@004B7B8C}
begin
end;

function Round(const Value: Single): Integer; {@004B7BC8}
begin
end;

function Ceil(const Value: Single): Integer; {@004B7BD8}
begin
end;

function Floor(const Value: Single): Integer; {@004B7C0C}
begin
end;

function FastFloor(const Value: Single): Integer; {@004B7C40}
begin
end;

function Sign(const Value: Single): Integer; {@004B7C64}
begin
end;

function IsInRange(const Value, Value2, Value3: Single): Boolean; {@004B7C9C}
begin
end;

function MinFloat(const Value, Value2: Single): Single; {@004B7CE8}
begin
end;

function MaxFloat(const Value, Value2: Single): Single;
begin
end;

function MaxFloat(const AValue, AValue2: Double): Double;
begin
  if AValue > AValue2 then
    Result := AValue
  else
    Result := AValue2;
end;

function MaxFloat(const AValue, AValue2: Extended): Extended;
begin
end;

function MaxFloat(const Value, Value2, Value3: Single): Single;
begin
end;

function MaxFloat(const AValue, AValue2, AValue3: Extended): Extended;
begin
  if AValue >= AValue2 then
  begin
    if AValue >= AValue3 then
      Result := AValue
    else if AValue3 >= AValue2 then
      Result := AValue3
    else
      Result := AValue2;
  end
  else if AValue2 >= AValue3 then
    Result := AValue2
  else if AValue3 >= AValue then
    Result := AValue3
  else
    Result := AValue;
end;

function MinInt64(const AValue, AValue2: Int64): Int64; {@004B7F48}
begin
end;

function MinInteger(const Index, Index2: Integer): Integer; {@004B7F88}
begin
end;

function MaxInteger(const Index, Index2: Integer): Integer; {@004B7F90}
begin
end;

function TriangleArea(const P1, P2, P3: TAffineVector): Single; {@004B7F98}
begin
end;

procedure OffsetFloatArray(const AValue: array of Single; var Value: Single); {@004B7FF4}
begin
end;

function MaxXYZComponent(const V: TAffineVector): Single; {@004B800C}
begin
end;

procedure MaxVector(var V: TVector; const V1: TVector); {@004B8024}
begin
end;

function ClampVector(const V, VMin, VMax: TVector): TVector; {@004B8068}
begin
end;

function ClampValue(const AValue, AMin, AMax: Integer): Integer; {@004B80CC}
begin
end;

function ClampValue(const AValue, AMin, AMax: Single): Single; {@004B80DC}
begin
end;

function ClampValue(const AValue, AMin: Single): Single; {@004B8140}
begin
end;

procedure DivMod(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word); {@004B8200}
begin
end;

function QuaternionsLerp(const QStart, QEnd: TQuaternion; const Value: Single): TQuaternion; {@004B821C}
begin
end;

procedure EulerFromMatrix(const AValue: TMatrix; var V: TAffineVector; Order: TEulerOrder); {@004B8374}
begin
end;

function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector; IntersectPoint: PVector): Boolean; {@004B8754}
begin
end;

function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector; out V1, V2: TVector): Boolean; {@004B8804}
begin
end;

function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single; var Intersect1, Intersect2: TVector): Integer; {@004B8964}
begin
end;

function LineSphereIntersect(const V, V2, V3: TVector; Value: Single; const V4, V5: TVector): Boolean; {@004B8A70}
begin
end;

function Cast3PlanesIntersect(P1, P2, P3: TVector; var Point: TAffineVector): Boolean; {@004B8B08}
begin
end;

function Cast3PlanesIntersect(P1, P2, P3: TVector; var Point: TVector): Boolean; {@004B8C80}
begin
end;

function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer; {@004B8E58}
begin
end;

function IntersectLinePlane(const Point, Direction: TAffineVector; const Plane: TVector; IntersectPoint: PAffineVector): Integer; {@004B8EE4}
begin
end;

function ExtractFrustumFromModelviewProjection(const MVP: TMatrix): TFrustum; {@004B8F78}
begin
end;

function IsVolumeClipped1(const Point: TVector; const RCCI: Single; const Radius: TRenderContextClippingInfo): Boolean; {@004B90A0}
begin
end;

function IsPointClipped(const V: TVector; const Frustum: TFrustum): Boolean; {@004B90B0}
begin
end;

function IsPointClipped(const Point: TAffineVector; const Frustum: TFrustum): Boolean; {@004B917C}
begin
end;

function IsAroundPointClipped(const Point: TVector; const Frustum: TFrustum; const Radius: Single): Boolean; {@004B9248}
begin
end;

function IsVolumeClipped1(const Point: TAffineVector; const RCCI: Single; const Radius: TRenderContextClippingInfo): Boolean; {@004B94D4}
begin
end;

function IsVolumeClipped1(const AMin, AMax: TAffineVector; const RCCI: TRenderContextClippingInfo): Boolean; {@004B96C0}
begin
end;

function MakeReflectionMatrix(const PlanePoint, PlaneNormal: TAffineVector): TMatrix; {@004B9718}
begin
end;

function UnscaleMatrix(const AValue: TMatrix; const V: TAffineVector): TMatrix; {@004B9814}
begin
end;

function Flt32ToFlt16(const Value, AMin, AMax: Single): Word; {@004B98A4}
begin
end;

function VEC3fToVEC3f16(const V: TAffineVector; var Value: Single; const AMin: Single): TVector3f16; {@004B9940}
begin
end;

function VEC4fToVEC4f16(const V: TVector; var Value: Single; const AMin: Single): TVector4f16; {@004B9984}
begin
end;

end.
