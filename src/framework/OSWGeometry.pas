unit OSWGeometry;

{$IFDEF FPC}
  {$MODE DELPHI}
  {$OPTIMIZATION ON}
  {$R-}{$Q-}
{$ENDIF}

// Vector and matrix routines from the GLScene VectorGeometry lineage.
// Win32 hardware paths retain the original x87 and AMD 3DNow! operations.
interface

uses OSWVectorTypes;

type
  PFloat16 = ^Word;
  TVector2f16 = array[0..1] of Word;
  TVector3f16 = array[0..2] of Word;
  TVector4f16 = array[0..3] of Word;
  PByte = ^Byte;
  PWord = ^Word;
  PInteger = ^Integer;
  PFloat = ^Single;
  PDouble = ^Double;
  PExtended = ^Extended;
  PPointer = ^Pointer;

  PTexPoint = ^TTexPoint;
  TTexPoint = packed record // @size $08
    S: Single; // @offset $00
    T: Single; // @offset $04
  end;

  TByteVector = array[0..$07FFFFFF] of Byte;
  PByteVector = ^TByteVector;
  TWordVector = array[0..$07FFFFFF] of Word;
  PWordVector = ^TWordVector;
  TIntegerVector = array[0..$07FFFFFF] of Integer;
  PIntegerVector = ^TIntegerVector;
  TFloatVector = array[0..$07FFFFFF] of Single;
  PFloatVector = ^TFloatVector;
  PSingleArray = PFloatVector;
  TSingleArray = array of Single;
  TDoubleVector = array[0..$07FFFFFF] of Double;
  PDoubleVector = ^TDoubleVector;
  PDoubleArray = PDoubleVector;
  TExtendedVector = array[0..$07FFFFFF] of Extended;
  PExtendedVector = ^TExtendedVector;
  PExtendedArray = PExtendedVector;
  TPointerVector = array[0..$07FFFFFF] of Pointer;
  PPointerVector = ^TPointerVector;
  TCardinalVector = array[0..$07FFFFFF] of Cardinal;
  PCardinalVector = ^TCardinalVector;
  TLongWordVector = array[0..$07FFFFFF] of LongWord;
  PLongWordVector = ^TLongWordVector;

  THomogeneousByteVector = TVector4b;
  PHomogeneousByteVector = ^THomogeneousByteVector;
  THomogeneousWordVector = TVector4w;
  PHomogeneousWordVector = ^THomogeneousWordVector;
  THomogeneousIntVector = TVector4i;
  PHomogeneousIntVector = ^THomogeneousIntVector;
  THomogeneousFltVector = TVector4f;
  PHomogeneousFltVector = ^THomogeneousFltVector;
  THomogeneousDblVector = TVector4d;
  PHomogeneousDblVector = ^THomogeneousDblVector;
  THomogeneousExtVector = TVector4e;
  PHomogeneousExtVector = ^THomogeneousExtVector;
  THomogeneousPtrVector = TVector4p;
  PHomogeneousPtrVector = ^THomogeneousPtrVector;
  TAffineByteVector = TVector3b;
  PAffineByteVector = ^TAffineByteVector;
  TAffineWordVector = TVector3w;
  PAffineWordVector = ^TAffineWordVector;
  TAffineIntVector = TVector3i;
  PAffineIntVector = ^TAffineIntVector;
  PIntVector = ^TVector4i;
  TAffineFltVector = TVector3f;
  PAffineFltVector = ^TAffineFltVector;
  TAffineDblVector = TVector3d;
  PAffineDblVector = ^TAffineDblVector;
  TAffineExtVector = TVector3e;
  PAffineExtVector = ^TAffineExtVector;
  TAffinePtrVector = TVector3p;
  PAffinePtrVector = ^TAffinePtrVector;

  PVector2f = ^TVector2f;
  TVector = THomogeneousFltVector;
  PVector = ^TVector;
  PVector4f = PVector;
  THomogeneousVector = TVector;
  PHomogeneousVector = ^THomogeneousVector;
  TAffineVector = TAffineFltVector;
  PAffineVector = ^TAffineVector;
  PVector3f = PAffineVector;
  TVertex = TAffineVector;
  PVertex = ^TVertex;

  TAffineVectorArray = array[0..$07FFFFFF] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..$03FFFFFF] of TVector;
  PVectorArray = ^TVectorArray;
  TIntVectorArray = array[0..$03FFFFFF] of TVector4i;
  PIntVectorArray = ^TIntVectorArray;
  PTexPointArray = ^TTexPointArray;
  TTexPointArray = array[0..$07FFFFFF] of TTexPoint;

  THomogeneousWordMatrix = array[0..3] of THomogeneousWordVector;
  THomogeneousExtMatrix = array[0..3] of THomogeneousExtVector;
  TAffineWordMatrix = array[0..2] of TAffineWordVector;
  TAffineExtMatrix = array[0..2] of TAffineExtVector;
  TMatrix = TMatrix4f;
  PMatrix = ^TMatrix;
  TMatrixArray = array[0..$00FFFFFF] of TMatrix;
  PMatrixArray = ^TMatrixArray;
  THomogeneousMatrix = TMatrix4f;
  PHomogeneousMatrix = ^THomogeneousMatrix;
  TAffineMatrix = TMatrix3f;
  PAffineMatrix = ^TAffineMatrix;
  TDoubleMatrix = TMatrix4d;
  THmgPlane = TVector;
  TDoubleHmgPlane = TVector4d;

  PQuaternion = ^TQuaternion;
  TQuaternion = record // @size $10
    case Integer of
      0: (ImagPart: TAffineVector; { @offset $00 }
          RealPart: Single; { @offset $0C });
      1: (AsVector: TVector; { @offset $00 });
  end;
  PQuaternionArray = ^TQuaternionArray;
  TQuaternionArray = array[0..$03FFFFFF] of TQuaternion;

  TRectangle = record // @size $10
    Left: Integer; // @offset $00
    Top: Integer; // @offset $04
    Right: Integer; // @offset $08
    Bottom: Integer; // @offset $0C
  end;
  TFrustum = record // @size $60
    pLeft: TVector4f; // @offset $00
    pTop: TVector4f; // @offset $10
    pRight: TVector4f; // @offset $20
    pBottom: TVector4f; // @offset $30
    pNear: TVector4f; // @offset $40
    pFar: TVector4f; // @offset $50
  end;
  TTransType = (ttScaleX, ttScaleY, ttScaleZ, ttShearXY, ttShearXZ, ttShearYZ,
    ttRotateX, ttRotateY, ttRotateZ, ttTranslateX, ttTranslateY, ttTranslateZ,
    ttPerspectiveX, ttPerspectiveY, ttPerspectiveZ, ttPerspectiveW); // @size $01
  TTransformations = array[TTransType] of Single;
  TRenderContextClippingInfo = record // @size $88
    ViewPosition: TVector; // @offset $00
    ViewDirection: TVector; // @offset $10
    ClipDistance: Single; // @offset $20
    FarClip: Single; // @offset $24
    Planes: TFrustum; // @offset $28
  end;
  TPackedRotationMatrix = array[0..2] of SmallInt;
  TXQuadrangle = array[0..3] of TVector3f;
  TAffineQuad = TXQuadrangle;
  TEulerOrder = (eulXYZ, eulXZY, eulYXZ, eulYZX, eulZXY, eulZYX); // @size $01
  TAABB = record // @size $18
    Min: TVector3f; // @offset $00
    Max: TVector3f; // @offset $0C
  end;
  TBSphere = record // @size $10
    Center: TVector3f; // @offset $00
    Radius: Single; // @offset $0C
  end;

function VectorAngleCombine(const v1, v2 : TAffineVector; f : Single) : TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function IntVectorMake(X, Y, Z, W: Integer): TVector4i; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2208 @ida "void __userpurge $name(int X@<eax>, int Y@<edx>, int Z@<ecx>, int W@<^4>, int *Result@<^0>);"
function VectorEquals(const A, B: TVector4i): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3878 @identity VectorEquals4i
function Vector2fMake(X, Y: Single): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A211C @ida "void __userpurge $name(float *Result@<eax>, float X@<^4>, float Y@<^0>);"

procedure SetMatrix(var Dest: TDoubleMatrix; const Matrix: TMatrix); overload; // @addr $4A3D40 @identity MatrixToDouble
procedure SetVector(var V: TVector3f; X, Y, Z: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2188 @identity VectorMake
procedure SetVector(var Dest: TVector3f; const Src: TVector3f); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A21B4
procedure SetVector(var Dest: TVector3f; const Src: TVector4f); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A21A0 @identity SetVector4To3
procedure VectorTransform(var Dest: TAffineVector; const V: TAffineVector; const M: TMatrix); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4964 @identity TransformPoint
procedure NormTransform(var Dest: TAffineVector; const V: TAffineVector; const M: TMatrix); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4A04 @identity TransformNormal
procedure SetVector(var Dest: TVector4f; const Src: TVector4f); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A229C @identity SetVector4
procedure SetVector(var Dest: TVector4f; X, Y, Z, W: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A225C @identity SetPlane
function VectorSubtract(const A, B: TVector3f): TVector3f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2504 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function VectorAdd(const A, B: TVector3f): TVector3f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2338 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function VectorScale(const V: TVector3f; Scale: Single): TVector3f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A368C @ida "void __userpurge $name(const float *V@<eax>, float *Result@<edx>, float Scale@<^0>);"
function PlaneEvaluatePoint1(const Plane: TVector4f; const V: TVector3f): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A582C @identity PlaneEvaluate
procedure MatrixMultiply(const A, B: TMatrix4f; var Result: TMatrix4f); overload; // @addr $4A4438 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function Cast3PlanesIntersect(A, B, C: TVector4f; var Point: TVector3f): Boolean; overload; // @addr $4A7890 @identity IntersectThreePlanes @ida "bool __userpurge $name@<al>(float *A@<eax>, float *B@<edx>, float *C@<ecx>, float *Point@<^0>);"
function MinInteger(A, B: Integer): Integer; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6D10
function MaxInteger(A, B: Integer): Integer; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6D18
function ClampValue(Value, Minimum, Maximum: Integer): Integer; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6E54 @identity ClampInt
function Sign(Value: Single): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6AF8

function VectorCrossProduct(const A, B: TVector3f): TVector3f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2A60 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function VectorCrossProduct(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2A94 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorCrossProduct4
procedure NormalizeVector(var V: TVector3f); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A328C
procedure NormalizeVector(var V: TVector4f); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3418 @identity NormalizeVector4
function VectorTransform(const V: TVector3f; const M: TMatrix4f): TVector3f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4910 @ida "void __usercall $name(const float *V@<eax>, const float *M@<edx>, float *Result@<ecx>);"
function VectorDotProduct(const A, B: TVector3f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A29D0
function VectorAngleCosine(const A, B: TVector3f): Single; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3528
function ArcCos(Value: Single): Single; overload; // @addr $4A67B8
function RadToDeg(Value: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6520
function DegToRad(Value: Extended): Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A64B8 @identity DegToRadExtended
procedure SinCos(Angle: Extended; var Sine, Cosine: Extended); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6624 @identity SinCosExtended
function DegToRad(Value: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A64E4

function RSqrt(Value: Single): Single; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6934

function Frac(v: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A69FC @identity FracSingle
function Frac(V: TAffineVector): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6A20 @ida "void __usercall $name(const float *V@<eax>, float *Result@<edx>);" @identity FracVector3
function Trunc(Value: Single): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A698C @identity TruncSingle
function Ceil(Value: Single): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6A6C @identity CeilSingle

function MinFloat(A, B: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6B7C
function MinFloat(A, B: Extended): Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6BA4 @identity MinExtended
{$IFNDEF WIN64}
function MaxFloat(const v1, v2 : Double) : Double; overload; // @unbound
{$ENDIF}
function MaxFloat(A, B: Extended): Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6C14 @identity MaxExtended
function MaxFloat(A, B: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6BEC

procedure SetVector(var Dest: TVector4f; const Src: TVector3f; W: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A227C @identity SetVector3To4
function VectorSubtract(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A257C @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorSubtract4
function RayCastPlaneIntersect(const Start, Direction, PlanePoint, PlaneNormal: TVector4f; Intersection: PVector): Boolean; overload; // @addr $4A74DC @identity RayPlaneIntersect
function PointIsInHalfSpace(const Point, PlanePoint, PlaneNormal: TVector4f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A58DC @identity PointBehindPlane

function AffineVectorMake(X, Y, Z: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2144 @ida "void __userpurge $name(float *Result@<eax>, float X@<^8>, float Y@<^4>, float Z@<^0>);"
function VectorMake(X, Y, Z, W: Single): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A21E8 @ida "void __userpurge $name(float *Result@<eax>, float X@<^12>, float Y@<^8>, float Z@<^4>, float W@<^0>);" @identity VectorMake4
function PointMake(X, Y, Z: Single): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2224 @ida "void __userpurge $name(float *Result@<eax>, float X@<^8>, float Y@<^4>, float Z@<^0>);"
function VectorLength(X, Z: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A31C8 @identity VectorLengthXZ
function VectorLengthXZ(const V: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3214 @identity HorizontalVectorLength
procedure MakeVector(var Dest: TVector3f; X, Y, Z: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A22F4
function VectorDistance(const A, B: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3910
function VectorLerp(const A, B: TAffineVector; T: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2C00 @ida "void __userpurge $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>, float T@<^0>);"
function IsInRange(Value, Lower, Upper: Single): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6B30
function VectorNormalize(const V: TVector3f): TVector3f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3308 // @ida "void __usercall $name(const TVector3f *V@<eax>, TVector3f *Result@<edx>);"
function VectorRotateAroundY(const V: TVector3f; Angle: Single): TVector3f; overload; // @addr $4A3C30 // @ida "void __userpurge $name(const TVector3f *V@<eax>, TVector3f *Result@<edx>, float Angle);"
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TVector3f): Single; // @addr $4A5D98
procedure RotateVector(var Vector: TVector; const Axis: TAffineVector; Angle: Single); overload; // @addr $4A3A48 @identity RotateVectorAroundAffineAxis
procedure RotateVector(var V: TVector3f; const Axis: TVector3f; Angle: Single); overload; // @addr $4A3A84
function VectorCombine(const A, B: TVector3f; WeightA, WeightB: Single): TVector3f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A27D0 @ida "void __userpurge $name(const TVector3f *A@<eax>, const TVector3f *B@<edx>, TVector3f *Result@<ecx>, float WeightB, float WeightA);"
function SegmentFrustumIntersect(const Frustum: TRenderContextClippingInfo; const A, B: TAffineVector): Boolean; // @unbound
function CalcTangent(const V1, V2, V3, N1, N2, N3, UV1, UV2, UV3: TAffineVector): TAffineVector; // @unbound
procedure CalcTriangleBasis(const V1, V2, V3: TAffineVector; S1, T1, S2, T2, S3, T3: Single; var Tangent, Binormal: TAffineVector); // @unbound
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TVector3f): Single; // @addr $4A5AD4
function VectorLength(const V: TVector3f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A31FC
procedure ScaleVector(var V: TVector3f; Factor: Single); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A35D4
procedure AddVector(var Dest: TVector3f; const V: TVector3f); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A23F8
function VectorAdd(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A238C @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorAdd4
function VectorScale(const V: TVector4f; Scale: Single): TVector4f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A36CC @ida "void __userpurge $name(const float *V@<eax>, float *Result@<edx>, float Scale@<^0>);" @identity VectorScale4
function VectorDotProduct(const A, B: TVector4f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A29E8 @identity VectorDotProduct4
function VectorDotProduct(const A: TVector4f; const B: TVector3f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2A08 @identity VectorDotProduct4To3
function VectorLength(const V: TVector4f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3224 @identity VectorLength4
function VectorNormalize(const V: TVector4f): TVector4f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A34A0 @ida "void __usercall $name(const float *V@<eax>, float *Result@<edx>);" @identity NormalizeVectorResult4
function VectorRotate(const V, Axis: TAffineVector; Angle: Single): TAffineVector; overload; // @addr $4A3B34 @ida "void __userpurge $name(float *V@<eax>, float *Axis@<edx>, float *Result@<ecx>, float Angle@<^0>);"
function IntersectLinePlane(const Origin, Direction: TAffineVector; const Plane: TVector; Hit: PAffineVector): Integer; overload; // @addr $4A7C6C @identity IntersectAffineLinePlane
function VectorDistance2(const A, B: TVector4f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A396C @identity VectorDistanceSquared4
procedure RotateVector(var V: TVector4f; const Axis: TVector4f; Angle: Single); overload; // @addr $4A3AC4 @identity VectorRotate4
procedure ScaleVector(var V: TVector4f; Scale: Single); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A35F4 @identity ScaleVector4
function ClampValue(Value, Minimum, Maximum: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6E64 @identity ClampFloat
procedure VectorScale(const V: TVector; Scale: Single; var Dest: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A36F8 @ida "void __userpurge $name(const float *V@<eax>, float *Result@<edx>, float Scale@<^0>);" @identity ScaleVectorTo4
function Round(Value: Single): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6A5C
function VectorTransform(const V: TAffineVector; const M: TAffineMatrix): TAffineVector; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @identity TransformAffine @addr $4A4A50 @ida "void __usercall $name(const float *V@<eax>, const float *M@<edx>, float *Result@<ecx>);"
function Floor(Value: Single): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6AA0 @identity FloorSingle
function FastFloor(Value: Single): Integer; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6AD4 @identity FloorRoundedSingle

function VectorNorm(X, Z: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A323C @identity VectorNormXZ
function VectorNorm(const V: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3264
function VectorRotate(const V, Axis: TVector4f; Angle: Single): TVector4f; overload; // @addr $4A3B68 @ida "void __userpurge $name(const TVector4f *V@<eax>, const TVector4f *Axis@<edx>, TVector4f *Result@<ecx>, float Angle@<^0>);" @identity RotatedVector4
procedure RotateVectorAroundY(var V: TAffineVector; Angle: Single); // @addr $4A3B9C
procedure SetAffineVector(var V: TAffineVector; X, Y, Z: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2170 @identity MakeAffineVector
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; // @addr $4A5A20 @ida "void __userpurge $name(const float *Point@<eax>, const float *SegmentStart@<edx>, const float *SegmentStop@<ecx>, float *Result@<^0>);"
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Segment0Closest, Segment1Closest: TAffineVector); overload; // @addr $4A5B0C @identity ClosestSegmentPoints
function VectorEquals(const A, B: TVector): Boolean; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3830
function VectorEquals(const A, B: TVector3f): Boolean; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3858 @identity VectorEquals3
function TriangleArea(const A, B, C: TVector3f): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6D20
function VectorNegate(const V: TVector3f): TVector3f; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3564 @ida "void __usercall $name(const TVector3f *V@<eax>, TVector3f *Result@<edx>);"
function VectorDistance(const A, B: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3930 @identity VectorDistanceXYZ4
procedure InvertMatrix(var M: TMatrix); overload; // @addr $4A50B8
function LineSphereIntersect(const Origin, Direction, Center: TVector; Radius: Single; var First, Second: TVector): Boolean; overload; // @addr $4A77F8 @identity RaySphereIntersections
function Tan(Value: Extended): Extended; overload; // @addr $4A6914 @identity Tangent

function Lerp(A, B, T: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2B6C
function AngleLerp(A, B, T: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2B88
function Power(Base, Exponent: Single): Single; overload; // @addr $4A6410 @identity PowerSingle
function IntPower(Base: Extended; Exponent: Integer): Extended; // @addr $4A63E4

function MatrixLerp(const A, B: TMatrix; T: Single): TMatrix; overload; // @unbound
procedure MatrixLerp(const A, B: TMatrix; T: Single; var Dest: TMatrix); overload; // @addr $4A2C34 @ida "void __userpurge $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>, float T@<^0>);"

procedure VectorSubtract(const A, B: TVector; var Difference: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A25C4 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorSubtractAll4

function VectorScale(const A, B: TAffineVector): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3724 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorMultiply3
function MaxXYZComponent(const V: TAffineVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6D94 @identity MaxXYZComponent3
function VectorTransform(const V: TVector; const M: TMatrix): TVector; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A4814 @ida "void __usercall $name(const float *V@<eax>, const float *M@<edx>, float *Result@<ecx>);" @identity VectorTransform4

function VectorAngleLerp(const A, B: TAffineVector; T: Single): TAffineVector; // @addr $4A2E78 @ida "void __userpurge $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>, float T@<^0>);"
function RadToDeg(Value: Extended): Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A64F4 @identity RadToDegExtended
function PointLineDistance(const Point, LinePoint, LineDirection: TVector3f): Single; // @addr $4A59E8
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TVector3f): TVector3f; // @addr $4A597C @ida "void __userpurge $name(const float *Point@<eax>, const float *LinePoint@<edx>, const float *LineDirection@<ecx>, float *Result@<^0>);"
function VectorDistance2XZ(const A, B: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A399C @identity VectorDistanceSquaredXZ4
function VectorDistance2XZ(const A, B: TVector3f): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3988 @identity VectorDistanceSquaredXZ
function ExtractFrustumFromModelViewProjection(const Matrix: TMatrix): TFrustum; overload; // @addr $4A7D00 @ida "void __usercall $name(const float *Matrix@<eax>, float *Result@<edx>);" @identity ExtractFrustumPlanes
function IsPointClipped(const Position: TAffineVector; const Planes: TFrustum): Boolean; overload; // @addr $4A7F04 @identity PointInsideClipPlanes
function IsAroundPointClipped(const Position: TVector; const Planes: TFrustum; Radius: Single): Boolean; overload; // @addr $4A7FD0 @identity SphereInsidePlanes
function IsVolumeClipped1(const Min, Max: TAffineVector; const Frustum: TRenderContextClippingInfo): Boolean; overload; // @addr $4A8448 @identity BoxVisible
function IsVolumeClipped1(const Position: TVector; Radius: Single; const Frustum: TRenderContextClippingInfo): Boolean; overload; // @addr $4A7E28 @identity SphereVisible
function UnScaleMatrix(const Matrix: TMatrix; const Scale: TAffineVector): TMatrix; // @addr $4A859C @ida "void __usercall $name(const float *Matrix@<eax>, const float *Scale@<edx>, float *Result@<ecx>);"
function MatrixMultiply(const A, B: TMatrix): TMatrix; overload; // @addr $4A405C @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity MatrixMultiplyFull
function VectorLerp(const A, B: TVector; T: Single): TVector; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2DB0 @ida "void __userpurge $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>, float T);" @identity VectorLerp4

procedure AddVector(var Dest: TAffineVector; const V: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2414 @identity AddVector4To3
function VectorMake(const V: TAffineVector; W: Single): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A21C8 @ida "void __userpurge $name(const float *V@<eax>, float *Result@<edx>, float W@<^0>);" @identity AffineVectorToVector
procedure VectorSubtract(const A, B: TAffineVector; var Dest: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2520 @identity VectorSubtractTo3


function ClampVector(const V, Low, High: TVector4f): TVector4f; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6DF0 @ida "void __userpurge $name(const float *V@<eax>, const float *Low@<edx>, const float *High@<ecx>, float *Result);"
function VectorScale(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3740 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity MultiplyVector4
procedure CombineVector(var Dest: TVector4f; const Value: TVector4f; var Scale: Single); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A280C @identity AddScaledVector4

function VectorCombine(const Base, Delta: TAffineVector; Scale: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A27A4 @ida "void __userpurge $name(float *Base@<eax>, float *Delta@<edx>, float *Result@<ecx>, float Scale@<^0>);" @identity AddScaledVector

function Tan(Value: Single): Single; overload; // @addr $4A6924 @identity TanSingle

function ArcSin(Value: Single): Single; overload; // @addr $4A6810 @identity ArcSinSingle

function VectorLength(X, Y, Z: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A31E0 @identity VectorLengthXYZ

function VectorRotateAroundX(const V: TAffineVector; Angle: Single): TAffineVector; overload; // @addr $4A3BE4 @ida "void __userpurge $name(float *V@<eax>, float *Result@<edx>, float Angle@<^0>);" @identity RotateVectorX

function VectorRotateAroundZ(const V: TAffineVector; Angle: Single): TAffineVector; overload; // @addr $4A3CC8 @ida "void __userpurge $name(float *V@<eax>, float *Result@<edx>, float Angle@<^0>);" @identity RotateVectorZ

const
  X = 0;
  Y = 1;
  Z = 2;
  W = 3;
  XTexPoint: TTexPoint = (S: 1; T: 0); // @unbound
  YTexPoint: TTexPoint = (S: 0; T: 1); // @unbound
  XYTexPoint: TTexPoint = (S: 1; T: 1); // @unbound
  NullTexPoint: TTexPoint = (S: 0; T: 0); // @addr $8F4A60 @indirect $8FC3BC
  MidTexPoint: TTexPoint = (S: 0.5; T: 0.5); // @unbound
  XVector: TAffineVector = (1, 0, 0); // @addr $8F4A68 @indirect $8FC834
  YVector: TVector3f = (0, 1, 0); // @addr $8F4A74 @indirect $8FC6BC
  ZVector: TAffineVector = (0, 0, 1); // @addr $8F4A80 @indirect $8FC358
  XYZVector: TAffineVector = (1, 1, 1); // @addr $8F4A8C @indirect $8FBA84
  NullVector: TVector3f = (0, 0, 0); // @addr $8F4A98 @indirect $8FC308
  XHmgVector: TVector4f = (1, 0, 0, 0); // @addr $8F4AA4 @indirect $8FC1B8
  YHmgVector: TVector4f = (0, 1, 0, 0); // @addr $8F4AB4 @indirect $8FC030
  ZHmgVector: TVector4f = (0, 0, 1, 0); // @addr $8F4AC4 @indirect $8FBD74
  WHmgVector: TVector4f = (0, 0, 0, 1); // @addr $8F4AD4 @indirect $8FB9EC
  XYZHmgVector: TVector = (1, 1, 1, 0); // @addr $8F4AE4 @indirect $8FC880
  XYZWHmgVector: TVector4f = (1, 1, 1, 1); // @addr $8F4AF4 @indirect $8FC6C8
  NullHmgVector: TVector4f = (0, 0, 0, 0); // @addr $8F4B04 @indirect $8FBD00
  XHmgPoint: TVector = (1, 0, 0, 1); // @unbound
  YHmgPoint: TVector = (0, 1, 0, 1); // @unbound
  ZHmgPoint: TVector = (0, 0, 1, 1); // @addr $8F4B14 @indirect $8FCA04
  WHmgPoint: TVector4f = (0, 0, 0, 1); // @addr $8F4B24 @indirect $8FC6A4
  NullHmgPoint: TVector4f = (0, 0, 0, 1); // @addr $8F4B34 @indirect $8FC98C
  IdentityMatrix: TAffineMatrix = ((1, 0, 0), (0, 1, 0), (0, 0, 1)); // @unbound
  IdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)); // @addr $8F4B44 @indirect $8FC984
  IdentityHmgDblMatrix: TDoubleMatrix = ((1, 0, 0, 0), (0, 1, 0, 0),
    (0, 0, 1, 0), (0, 0, 0, 1)); // @unbound
  EmptyMatrix: TAffineMatrix = ((0, 0, 0), (0, 0, 0), (0, 0, 0)); // @unbound
  EmptyHmgMatrix: TMatrix = ((0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0)); // @addr $8F4B84
  IdentityQuaternion: TQuaternion = (ImagPart:(0,0,0); RealPart:1); // @addr $8F4BC4 @indirect $8FC384
  EPSILON: Single = 1E-40; // @addr $8F4BD4 @indirect $8FC430
  EPSILON2: Single = 1E-30; // @addr $8F4BD8
  cPI: Single = 3.141592653589793; // @addr $8F4BDC @indirect $8FCB58
  cPIdiv180: Single = 0.017453292519943295; // @addr $8F4BE0 @indirect $8FCB48
  c180divPI: Single = 57.29577951308232; // @addr $8F4BE4
  c2PI: Single = 6.283185307179586; // @addr $8F4BE8 @indirect $8FC790
  cPiDiv2: Single = 1.5707963267948966; // @addr $8F4BEC @indirect $8FC77C
  cPIdiv4: Single = 0.7853981633974483; // @addr $8F4BF0 @indirect $8FBBC0
  c3PIdiv4: Single = 2.356194490192345; // @addr $8F4BF4
  cInv2PI: Single = 0.15915494309189535; // @addr $8F4BF8 @indirect $8FC634
  cInv360: Single = 0.002777777777777778; // @addr $8F4BFC
  c180: Single = 180; // @addr $8F4C00
  c360: Single = 360; // @addr $8F4C04
var
  vSIMD: Byte = 0; // @addr $8F4C08

function TexPointMake(const s, t: Single): TTexPoint; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2130 @ida "void __userpurge $name(float s@<^4>, float t@<^0>, TTexPoint *Result@<eax>);"
function AffineVectorMake(const v: TVector): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A215C @ida "void __usercall $name(const TVector *v@<eax>, TAffineVector *Result@<edx>);" @identity AffineVectorMake4
function PointMake(const v: TAffineVector): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2244 @ida "void __usercall $name(const TAffineVector *v@<eax>, TVector *Result@<edx>);" @identity PointMake4
procedure MakePoint(var v: TVector; const x, y, z: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A22B4 @identity MakePointXYZ
procedure MakePoint(var v: TVector; const av: TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A22D8 @identity MakePointFromVector
procedure MakeVector(var v: TVector; const av: TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A230C @identity MakeDirectionFromVector
procedure RstVector(var v: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2328
procedure VectorAdd(const v1, v2: TAffineVector; var vr: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2354 @identity VectorAddTo3
procedure VectorAdd(const v1, v2: TAffineVector; vr: PAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2370 @identity VectorAddToPointer3
function VectorAdd(const v: TAffineVector; const f: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A23D4 @ida "void __userpurge $name(const TAffineVector *v@<eax>, float f@<^0>, TAffineVector *Result@<edx>);" @identity VectorAddScalar3
procedure AddVector(var v1: TVector; const v2: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2430 @identity AddVector4
procedure AddVector(var v: TAffineVector; const f: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2478 @identity AddScalarToVector3
procedure VectorArrayAdd(const src: PAffineVectorArray; const delta: TAffineVector; const nb: Integer; dest: PAffineVectorArray); // @addr $4A249C
procedure VectorSubtract(const v1, v2: TAffineVector; var result: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A253C @identity VectorSubtract3To4
procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2630 @identity SubtractVector3
procedure SubtractVector(var V1: TVector; const V2: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A264C @identity SubtractVector4
procedure CombineVector(var vr: TAffineVector; const v: TAffineVector; var f: Single); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2694
procedure CombineVector(var vr: TAffineVector; const v: TAffineVector; pf: PFloat); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2784 @identity CombineVector3Ptr
procedure CombineVector(var vr: TVector; const v: TAffineVector; var f: Single); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2868 @identity CombineVector4With3
function VectorCombine(const V1, V2: TVector; const F1, F2: Single): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2888 @ida "void __userpurge $name(const TVector *V1@<eax>, const TVector *V2@<edx>, float F1@<^4>, float F2@<^0>, TVector *Result@<ecx>);" @identity VectorCombine4
procedure VectorCombine(const V1, V2: TVector; const F1, F2: Single; var vr: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A28D4 @identity VectorCombineTo4
procedure VectorCombine(const V1, V2: TVector; const F2: Single; var vr: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2968 @identity VectorCombineScaledTo4
function PointProject(const p, origin, direction: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2A20 @identity PointProject3
function PointProject(const p, origin, direction: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2A40 @identity PointProject4
procedure VectorCrossProduct(const v1, v2: TVector; var vr: TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2ACC @identity CrossProductTo4
procedure VectorCrossProduct(const v1, v2: TVector; var vr: TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2B04 @identity CrossProduct4To3
procedure VectorCrossProduct(const v1, v2: TAffineVector; var vr: TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2B38 @identity CrossProductTo3
procedure VectorArrayLerp_3DNow(const src1, src2: PVectorArray; t: Single; n: Integer; dest: PVectorArray); overload; stdcall; // @addr $4A2F68 @identity VectorArrayLerp4_3DNow
procedure VectorArrayLerp(const src1, src2: PVectorArray; t: Single; n: Integer; dest: PVectorArray); overload; // @addr $4A2FDC
procedure VectorArrayLerp_3DNow(const src1, src2: PAffineVectorArray; t: Single; n: Integer; dest: PAffineVectorArray); overload; stdcall; // @addr $4A3084 @identity VectorArrayLerp3_3DNow
procedure VectorArrayLerp(const src1, src2: PAffineVectorArray; t: Single; n: Integer; dest: PAffineVectorArray); overload; // @addr $4A3140 @identity VectorArrayLerp3
function VectorNorm(const v: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3278 @identity VectorNorm4
procedure NormalizeVectorArray(list: PAffineVectorArray; n: Integer); // @addr $4A3384
function VectorNegate(const v: TVector): TVector; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A357C @ida "void __usercall $name(const TVector *v@<eax>, TVector *Result@<edx>);" @identity VectorNegate4
procedure NegateVector(var v: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A359C
procedure NegateVector(var v: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A35B4 @identity NegateVector4
procedure ScaleVector(var v: TAffineVector; const factor: TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3648 @identity MultiplyVectorComponents3
procedure ScaleVector(var v: TVector; const factor: TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3664 @identity MultiplyVectorComponents4
procedure VectorScale(const v: TAffineVector; factor: Single; var vr: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A36AC @identity VectorScaleTo3
function AffineVectorEquals(const V1, V2: TVector): Boolean; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A389C
function VectorIsNull(const v: TVector): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A38BC
function VectorSpacing(const v1, v2: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A38F4
function VectorDistance2(const v1, v2: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A3950
function VectorPerpendicular(const V, N: TAffineVector): TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A39D0 @ida "void __usercall $name(const TAffineVector *V@<eax>, const TAffineVector *N@<edx>, TAffineVector *Result@<ecx>);"
function VectorReflect(const V, N: TAffineVector): TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3A10 @ida "void __usercall $name(const TAffineVector *V@<eax>, const TAffineVector *N@<edx>, TAffineVector *Result@<ecx>);"
procedure VectorRotateAroundY(const v: TAffineVector; alpha: Single; var vr: TAffineVector); overload; // @addr $4A3C7C @identity VectorRotateAroundYTo3
function VectorAbs(const v: TVector): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3D14 @ida "void __usercall $name(const TVector *v@<eax>, TVector *Result@<edx>);"
procedure SetMatrix(var dest: TAffineMatrix; const src: TMatrix); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A3DB0
function MakeReflectionMatrix(const Point, Normal: TAffineVector): TMatrix; // @addr $4A84A0 @ida "void __usercall $name(const TVector3f *Point@<eax>, const TVector3f *Normal@<edx>, TMatrix *Result@<ecx>);"
function CreateScaleMatrix(const V: TAffineVector): TMatrix; overload; // @addr $4A3DE8 @ida "void __usercall $name(const TAffineVector *v@<eax>, TMatrix *Result@<edx>);"
function CreateScaleMatrix(const V: TVector): TMatrix; overload; // @unbound
function CreateTranslationMatrix(const V: TAffineVector): TMatrix; overload; // @addr $4A3E0C @ida "void __usercall $name(const TAffineVector *V@<eax>, TMatrix *Result@<edx>);"
function CreateScaleAndTranslationMatrix(const scale, offset: TVector): TMatrix; // @addr $4A3E30 @ida "void __usercall $name(const TVector *scale@<eax>, const TVector *offset@<edx>, TMatrix *Result@<ecx>);"
function CreateRotationMatrixX(const sine, cosine: Single): TMatrix; overload; // @addr $4A3E68 @ida "void __userpurge $name(float sine@<^4>, float cosine@<^0>, TMatrix *Result@<eax>);"
function CreateRotationMatrixY(const sine, cosine: Single): TMatrix; overload; // @addr $4A3EAC @ida "void __userpurge $name(float sine@<^4>, float cosine@<^0>, TMatrix *Result@<eax>);"
function CreateRotationMatrixZ(const sine, cosine: Single): TMatrix; overload; // @addr $4A3EF0 @ida "void __userpurge $name(float sine@<^4>, float cosine@<^0>, TMatrix *Result@<eax>);"
function CreateRotationMatrix(const anAxis: TAffineVector; angle: Single): TMatrix; overload; // @addr $4A3F34 @ida "void __userpurge $name(const TAffineVector *anAxis@<eax>, float angle@<^0>, TMatrix *Result@<edx>);" @identity CreateRotationMatrix3
function CreateRotationMatrix(const anAxis: TVector; angle: Single): TMatrix; overload; // @addr $4A4040 @ida "void __userpurge $name(const TVector *anAxis@<eax>, float angle@<^0>, TMatrix *Result@<edx>);" @identity CreateRotationMatrix4
function MatrixDeterminant(const M: TAffineMatrix): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4AF4 @identity MatrixDeterminant3
function MatrixDetInternal(const a1, a2, a3, b1, b2, b3, c1, c2, c3: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4B34
function MatrixDeterminant(const M: TMatrix): Single; overload; // @addr $4A4B7C
procedure AdjointMatrix(var M: TMatrix); overload; // @addr $4A4C3C
procedure ScaleMatrix(var M: TMatrix; const factor: Single); overload; // @addr $4A4F8C
procedure TranslateMatrix(var M: TMatrix; const v: TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A4FC8
procedure NormalizeMatrix(var M: TMatrix); // @addr $4A4FE8
procedure TransposeMatrix(var M: TMatrix); overload; // @addr $4A5048
procedure EulerFromMatrix(const M: TMatrix; var Angles: TAffineVector; Order: TEulerOrder); overload; // @addr $4A70FC @identity MatrixToEuler
procedure transpose_scale_m33(const src: TMatrix; var dest: TMatrix; var scale: Single); // @addr $4A5110
function AnglePreservingMatrixInvert(const mat: TMatrix): TMatrix; // @addr $4A5158 @ida "void __usercall $name(const TMatrix *mat@<eax>, TMatrix *Result@<edx>);"
function CalcPlaneNormal(const p1, p2, p3: TAffineVector): TAffineVector; overload; // @addr $4A5654 @ida "void __userpurge $name(const TAffineVector *p1@<eax>, const TAffineVector *p2@<edx>, const TAffineVector *p3@<ecx>, TAffineVector *Result@<^0>);"
procedure CalcPlaneNormal(const p1, p2, p3: TAffineVector; var vr: TAffineVector); overload; // @addr $4A569C @identity CalcPlaneNormalTo3
procedure CalcPlaneNormal(const P1, P2, P3: TVector; var Normal: TAffineVector); overload; // @addr $4A56E4 @identity CalcPlaneNormal4To3
function PlaneMake(const point, normal: TAffineVector): THmgPlane; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A572C @ida "void __usercall $name(const TAffineVector *point@<eax>, const TAffineVector *normal@<edx>, TVector *Result@<ecx>);"
function PlaneMake(const point, normal: TVector): THmgPlane; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A5758 @ida "void __usercall $name(const TVector *point@<eax>, const TVector *normal@<edx>, TVector *Result@<ecx>);" @identity PlaneMake4
function PlaneEvaluatePoint(const plane: THmgPlane; const point: TAffineVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A57F4 @identity PlaneEvaluatePoint3
function PlaneEvaluatePoint(const plane: THmgPlane; const point: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A5810
function PointIsInHalfSpace(const point, planePoint, planeNormal: TAffineVector): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A5904
function PointPlaneDistance(const point, planePoint, planeNormal: TVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A592C
function PointPlaneDistance(const point, planePoint, planeNormal: TAffineVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A5954 @identity PointPlaneDistance3
function QuaternionMake(Imaginary: array of Single; RealPart: Single): TQuaternion; // @addr $4A5DCC @ida "void __userpurge $name(const float *Imaginary@<eax>, int HighIndex@<edx>, TQuaternion *Result@<ecx>, float RealPart@<^0>);"
function QuaternionMagnitude(const q: TQuaternion): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A5DE8
procedure NormalizeQuaternion(var q: TQuaternion); // @addr $4A5E10
function QuaternionMultiply(const qL, qR: TQuaternion): TQuaternion; // @addr $4A5E6C @ida "void __usercall $name(const TQuaternion *qL@<eax>, const TQuaternion *qR@<edx>, TQuaternion *Result@<ecx>);"
function QuaternionToMatrix(quat: TQuaternion): TMatrix; // @addr $4A5F08 @ida "void __usercall $name(TQuaternion *quat@<eax>, TMatrix *Result@<edx>);"
function QuaternionFromAngleAxis(const angle: Single; const axis: TAffineVector): TQuaternion; // @addr $4A609C @ida "void __userpurge $name(float angle@<^0>, const TAffineVector *axis@<eax>, TQuaternion *Result@<edx>);"
function Log2(X: Single): Single; overload; // @addr $4A63D4
function Power(Base: Single; Exponent: Integer): Single; overload; // @addr $4A648C
function NormalizeAngle(angle: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6530
function NormalizeDegAngle(Angle: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A65BC @identity NormalizeAngleDegrees
procedure SinCos(const Theta: Single; var Sin, Cos: Single); overload; // @addr $4A6634 @identity SinCosSingle
procedure SinCos(const theta, radius: Single; var Sin, Cos: Single); overload; // @addr $4A6644 @identity SinCosRadius
function ArcCos(const x: Extended): Extended; overload; // @addr $4A677C @identity ArcCosExtended
function ArcSin(const x: Extended): Extended; overload; // @addr $4A67D4 @identity ArcSinExtended
function ArcTan2(const y, x: Extended): Extended; overload; // @addr $4A6828 @identity ArcTan2Extended
function ArcTan2(const y, x: Single): Single; overload; // @addr $4A6838 @identity ArcTan2Single
function FastArcTan2(y, x: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6848
function RLength(x, y: Single): Single; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6970
function Int(v: Extended): Extended; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A69AC @identity IntExtended
function Frac(v: Extended): Extended; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A69D8 @identity FracExtended
function MaxFloat(const v1, v2, v3: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6C5C @identity MaxFloat3
function MaxXYZComponent(const v: TVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6D7C @identity MaxXYZComponent4
procedure MaxVector(var v: TVector; const v1: TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6DAC
function ClampValue(const aValue, aMin: Single): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6EC8
procedure DivMod(dividend: Integer; divisor: Word; var result, remainder: Word); {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A6F88
function RayCastSphereIntersect(const rayStart, rayVector: TVector; const sphereCenter: TVector; const sphereRadius: Single; var i1, i2: TVector): Integer; // @addr $4A76EC
function SphereVisibleRadius(distance, radius: Single): Single; // @addr $4A7B80
function IntersectLinePlane(const point, direction: TVector; const plane: THmgPlane; intersectPoint: PVector): Integer; overload; // @addr $4A7BE0

function QuaternionSlerp(const Source, Dest: TQuaternion; T: Single): TQuaternion; overload; // @addr $4A6FA4 @ida "void __userpurge $name(const TQuaternion *Source@<eax>, const TQuaternion *Dest@<edx>, TQuaternion *Result@<ecx>, float T@<^0>);"

function VectorSubtract(const V: TAffineVector; Delta: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A260C @ida "void __userpurge $name(const TAffineVector *V@<eax>, TAffineVector *Result@<edx>, float Delta@<^0>);" @identity VectorSubtractScalar3

function NormTransform(const V: TAffineVector; const M: TMatrix): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A49B8 @ida "void __usercall $name(const TAffineVector *V@<eax>, const TMatrix *M@<edx>, TAffineVector *Result@<ecx>);" @identity TransformDirection3

type
  TPackedAffineVector = TVector3f16;
function Flt16ToFlt32(Value: Word; MinValue, MaxValue: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A8694
function Vec3f16ToVec3f(const Value: TPackedAffineVector; MinValue, MaxValue: Single): TAffineVector; overload; // @addr $4A870C @ida "void __userpurge $name(const TPackedAffineVector *Value@<eax>, TAffineVector *Result@<edx>, float MinValue@<^4>, float MaxValue@<^0>);" @identity UnpackAffineVector
function Vec3fToVec3f16(const Value: TAffineVector; MinValue, MaxValue: Single): TPackedAffineVector; overload; // @addr $4A86C8 @ida "void __userpurge $name(const TAffineVector *Value@<eax>, TPackedAffineVector *Result@<edx>, float MinValue@<^4>, float MaxValue@<^0>);" @identity PackAffineVector

procedure VectorLerp(const A, B: TAffineVector; T: Single; var Dest: TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2D38 @identity VectorLerpTo3
procedure VectorLerp(const A, B: TVector; T: Single; var Dest: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A2DF4 @identity VectorLerpTo4

procedure CombineVector3fTransformW0(var Dest: TAffineVector; const V: TAffineVector; const Matrix: TMatrix; Weight: Single); {$IFDEF FPC}inline;{$ENDIF} // @addr $4A26B4

procedure CombineVector3fTransformW1(var Dest: TAffineVector; const V: TAffineVector; const Matrix: TMatrix; Weight: Single); {$IFDEF FPC}inline;{$ENDIF} // @addr $4A2718

procedure PrepareSinCosCache(var S, C: array of Single; StartAngle, StopAngle: Single); // @addr $4A665C @ida "void __userpurge $name(float *S@<eax>, int HighS@<edx>, float *C@<ecx>, int HighC@<^8>, float StartAngle@<^4>, float StopAngle@<^0>);"

procedure VectorSubtract(const V: TVector; const Offset: TAffineVector; var Dest: TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A255C @identity VectorSubtractAffineFrom4
function RayCastTriangleIntersect(const Origin, Direction: TVector; const A, B, C: TAffineVector;
  Hit, Normal: PVector4f): Boolean; overload; // @addr $4A758C @ida "bool __userpurge $name@<al>(const TVector *Origin@<eax>, const TVector *Direction@<edx>, const TAffineVector *A@<ecx>, const TAffineVector *B@<^12>, const TAffineVector *C@<^8>, TVector *Hit@<^4>, TVector *Normal@<^0>);" @identity RayIntersectsTriangle

function MatrixEquals(const A, B: TMatrix): Boolean; // @addr $4A3768

function PlaneEvaluatePoint1(const Plane, Point: TVector4f): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A5884
function IsPointClipped(const Position: TVector; const Planes: TFrustum): Boolean; overload; // @addr $4A7E38 @identity PointInsideClipPlanes4

function VectorDistanceXZ(const A, B: TVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A39B0 @identity VectorDistanceXZ4

function MatrixDecompose(const M: TMatrix; var Tran: TTransformations): Boolean; // @addr $4A5218
function QuaternionFromEuler(const X, Y, Z: Single; EulerOrder: TEulerOrder): TQuaternion; // @addr $4A61C8
procedure NormalizePlane(var Plane: TVector); {$IFDEF FPC}inline;{$ENDIF} // @addr $4A57B4
function RoundInt(Value: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $4A69CC
function MinInt64(A, B: Int64): Int64; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A6CD0
function Cast3PlanesIntersect(A, B, C: TVector; var Point: TVector): Boolean; overload; // @addr $4A7A08 @ida "bool __userpurge $name@<al>(float *A@<eax>, float *B@<edx>, float *C@<ecx>, float *Point@<^0>);"
function Flt32ToFlt16(Value, MinValue, MaxValue: Single): Word; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $4A862C @identity PackSingle
function IsVolumeClipped1(const Position: TAffineVector; Radius: Single; const Frustum: TRenderContextClippingInfo): Boolean; overload; // @addr $4A825C @identity SphereVisible3
function PointInPolygon(const XCoords, YCoords: array of Single; X, Y: Single): Boolean; // @addr $4A6EF0
function VectorRotate(const V: TVector; const Axis: TAffineVector; Angle: Single): TVector; overload; // @addr $4A3B00 @ida "void __userpurge $name(float *V@<eax>, float *Axis@<edx>, float *Result@<ecx>, float Angle@<^0>);" @identity VectorRotate4Around3
function LnXP1(X: Extended): Extended; // @unbound
function Log2(X: Extended): Extended; overload; // @unbound
function Log10(X: Extended): Extended; // @unbound
function LogN(Base, X: Extended): Extended; // @unbound
function Cotan(X: Single): Single; overload; // @unbound
function Cotan(X: Extended): Extended; overload; // @unbound
function Sinh(X: Single): Single; overload; // @unbound
function Sinh(X: Double): Double; overload; // @unbound
function Cosh(X: Single): Single; overload; // @unbound
function Cosh(X: Double): Double; overload; // @unbound
function ILength(X, Y: Integer): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function ILength(X, Y, Z: Integer): Integer; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function Trunc64(X: Extended): Int64; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function CloseEnough(A, B, Epsilon: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxInt64(A, B: Int64): Int64; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinWord(A, B: Word): Word; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinWord(A, B: Cardinal): Cardinal; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxWord(A, B: Word): Word; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxWord(A, B: Cardinal): Cardinal; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
{$IFNDEF WIN64}
procedure SinCos(Angle: Double; var Sine, Cosine: Double); overload; // @unbound
{$ENDIF}
procedure SinCos(Angle, Radius: Double; var Sine, Cosine: Extended); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
{$IFNDEF WIN64}
procedure SinCos(Angle, Radius: Double; var Sine, Cosine: Double); overload; // @unbound
{$ENDIF}
function RoundInt(Value: Extended): Extended; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function Round64(Value: Single): Int64; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function Round64(Value: Extended): Int64; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function ScaleAndRound(Value: Integer; var Scale: Single): Integer; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound

procedure MakePoint(var v : TVector; const av : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MakeVector(var v : TVector; const x, y, z: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MakeVector(var v : TVector; const av : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure VectorCrossProduct(const v1, v2 : TAffineVector; var vr : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorAbs(const v : TAffineVector) : TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetPlane(var dest : TDoubleHmgPlane; const src : THmgPlane); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound @identity SetDoublePlane
procedure MakeVector2f(var Dest: TVector2f; X, Y: Single); {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure CombineVector4fTransform(var Dest: TVector; const V: TVector; const M: TMatrix; Factor: Single); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorLengthXZ(const V: TVector): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function VectorNormXZ(const V: TAffineVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound @identity AffineVectorNormXZ
function VectorNormXZ(const V: TVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound @identity HmgVectorNormXZ
function VectorDistanceXZ(const A, B: TAffineVector): Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure ScaleVector(var V: TAffineVector; const Factor: TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorEquals(const A, B: TAffineVector; Epsilon: Single): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function ClosestPointOnLine(const A, B, Point: TAffineVector): TAffineVector; // @unbound
function VectorOrthogonalize(const Axis, V: TAffineVector): TAffineVector; // @unbound
function Vec2fToVec2f16(const V: TVector2f; MinValue, MaxValue: Single): TVector2f16; // @unbound
function Vec2f16ToVec2f(const V: TVector2f16; MinValue, MaxValue: Single): TVector2f; // @unbound
function Vec4fToVec4f16(const V: TVector4f; MinValue, MaxValue: Single): TVector4f16; // @unbound
function Vec4f16ToVec4f(const V: TVector4f16; MinValue, MaxValue: Single): TVector4f; // @unbound
function Frac(V: TVector): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound

function Int(Value: Single): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function GeometryOptimizationMode : String; // @unbound
procedure BeginFPUOnlySection; // @unbound
procedure EndFPUOnlySection; // @unbound
procedure SetVector(var v : TAffineDblVector; const vSrc : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetVector(var v : TAffineDblVector; const vSrc : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function PointMake(const v : TVector) : TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure RstVector(var v : TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
procedure VectorAdd(const v1, v2: TVector; var vr : TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function VectorAdd(const v : TVector; const f : Single) : TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure AddVector(var v : TVector; const f : Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure TexPointArrayAdd(const src : PTexPointArray; const delta : TTexPoint; const nb : Integer; dest : PTexPointArray); // @unbound
procedure TexPointArrayScaleAndAdd(const src : PTexPointArray; const delta : TTexPoint; const nb : Integer; const scale : TTexPoint; dest : PTexPointArray); // @unbound
procedure VectorSubtract(const v1, v2 : TVector; var result : TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function VectorSubtract(const v1 : TVector; delta : Single) : TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function TexPointCombine(const t1, t2 : TTexPoint; f1, f2 : Single) : TTexPoint; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorCombine3(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single): TAffineVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure VectorCombine3(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single; var vr : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorCombine(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure VectorCombine(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single; var vr : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorCombine3(const V1, V2, V3 : TVector; const F1, F2, F3 : Single) : TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure VectorCombine3(const V1, V2, V3: TVector; const F1, F2, F3: Single; var vr : TVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function DistanceBetweenAngles(angle1, angle2 : Single) : Single; // @unbound
function TexPointLerp(const t1, t2 : TTexPoint; t : Single) : TTexPoint; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorLength(const V : array of Single) : Single; overload; // @unbound
function VectorNorm(var V: array of Single): Single; overload; // @unbound
procedure NegateVector(var V : array of Single); overload; // @unbound
procedure VectorScale(const v : TVector; factor : Single; var vr : TAffineVector); overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
procedure DivideVector(var v : TVector; const divider : TVector); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorIsNull(const v: TAffineVector): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorSpacing(const v1, v2 : TTexPoint): Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function VectorSpacing(const v1, v2 : TVector) : Single; overload; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
procedure AbsVector(var v : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure AbsVector(var v : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetMatrix(var dest : TMatrix; const src : TAffineMatrix); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetMatrixRow(var dest : TMatrix; rowNb : Integer; const aRow : TVector); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function CreateTranslationMatrix(const V: TVector): TMatrix; overload; // @unbound
function CreateRotationMatrixX(const angle : Single) : TMatrix; overload; // @unbound
function CreateRotationMatrixY(const angle : Single) : TMatrix; overload; // @unbound
function CreateRotationMatrixZ(const angle : Single) : TMatrix; overload; // @unbound
function CreateAffineRotationMatrix(const anAxis: TAffineVector; angle: Single): TAffineMatrix; // @unbound
function MatrixMultiply(const M1, M2 : TAffineMatrix) : TAffineMatrix; overload; // @unbound
function VectorTransform(const V: TVector; const M: TAffineMatrix): TVector; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure AdjointMatrix(var M : TAffineMatrix); overload; // @unbound
procedure ScaleMatrix(var M : TAffineMatrix; const factor : Single); overload; // @unbound
procedure TranslateMatrix(var M : TMatrix; const v : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure TransposeMatrix(var M: TAffineMatrix); overload; // @unbound
procedure InvertMatrix(var M : TAffineMatrix); overload; // @unbound
function PlaneMake(const p1, p2, p3 : TAffineVector) : THmgPlane; overload; // @addr $4A5784 @identity PlaneMake3Points @ida "void __userpurge $name(const TAffineVector *p1@<eax>, const TAffineVector *p2@<edx>, const TAffineVector *p3@<ecx>, TVector *Result@<^0>);"
function PlaneMake(const p1, p2, p3 : TVector) : THmgPlane; overload; // @unbound
function QuaternionConjugate(const Q : TQuaternion) : TQuaternion; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function QuaternionFromPoints(const V1, V2: TAffineVector): TQuaternion; // @unbound
function QuaternionFromMatrix(const mat : TMatrix) : TQuaternion; // @unbound
function QuaternionToAffineMatrix(quat : TQuaternion) : TAffineMatrix; // @unbound
function QuaternionFromRollPitchYaw(const r, p, y : Single) : TQuaternion; // @unbound
procedure QuaternionToPoints(const Q: TQuaternion; var ArcFrom, ArcTo: TAffineVector); // @unbound
function ISqrt(i : Integer) : Integer; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
procedure RandomPointOnSphere(var p : TAffineVector); // @unbound
function Ceil64(v : Extended) : Int64; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Floor64(v : Extended) : Int64; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function IsInRange(const x, a, b : Double) : Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function IsInCube(const p, d : TAffineVector) : Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function IsInCube(const p, d : TVector) : Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinFloat(values : PSingleArray; nbItems : Integer) : Single; overload; // @unbound
function MinFloat(values : PDoubleArray; nbItems : Integer) : Double; overload; // @unbound
function MinFloat(values : PExtendedArray; nbItems : Integer) : Extended; overload; // @unbound
function MinFloat(const v : array of Single) : Single; overload; // @unbound
{$IFNDEF WIN64}
function MinFloat(const v1, v2 : Double) : Double; overload; // @unbound
{$ENDIF}
function MinFloat(const v1, v2, v3 : Single) : Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
{$IFNDEF WIN64}
function MinFloat(const v1, v2, v3 : Double) : Double; overload; // @unbound
{$ENDIF}
function MinFloat(const v1, v2, v3 : Extended) : Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxFloat(values : PSingleArray; nbItems : Integer) : Single; overload; // @unbound
function MaxFloat(values : PDoubleArray; nbItems : Integer) : Double; overload; // @unbound
function MaxFloat(values : PExtendedArray; nbItems : Integer) : Extended; overload; // @unbound
function MaxFloat(const v : array of Single) : Single; overload; // @unbound
{$IFNDEF WIN64}
function MaxFloat(const v1, v2, v3 : Double) : Double; overload; // @unbound
{$ENDIF}
function MaxFloat(const v1, v2, v3 : Extended) : Extended; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinInteger(const v1, v2 : Cardinal) : Cardinal; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxInteger(const v1, v2 : Cardinal) : Cardinal; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function PolygonArea(const p : PAffineVectorArray; nSides : Integer) : Single; // @unbound
function TriangleSignedArea(const p1, p2, p3 : TAffineVector) : Single; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function PolygonSignedArea(const p : PAffineVectorArray; nSides : Integer) : Single; // @unbound
procedure ScaleFloatArray(values : PSingleArray; nb : Integer; var factor : Single); overload; // @unbound
procedure ScaleFloatArray(var values : TSingleArray; factor : Single); overload; // @unbound
procedure OffsetFloatArray(values : PSingleArray; nb : Integer; var delta : Single); overload; // @unbound
procedure OffsetFloatArray(var values : array of Single; delta : Single); overload; // @unbound
procedure OffsetFloatArray(valuesDest, valuesDelta : PSingleArray; nb : Integer); overload; // @unbound
function MinXYZComponent(const v : TVector) : Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinXYZComponent(const v : TAffineVector) : Single; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MaxAbsXYZComponent(v : TVector) : Single; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function MinAbsXYZComponent(v : TVector) : Single; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MaxVector(var v : TAffineVector; const v1 : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MinVector(var v : TVector; const v1 : TVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MinVector(var v : TAffineVector; const v1 : TAffineVector); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SortArrayAscending(var a : array of Extended); // @unbound
function MakeAffineDblVector(var V: array of Double): TAffineDblVector; // @unbound
function MakeDblVector(var v : array of Double) : THomogeneousDblVector; // @unbound
function ConvertRotation(const Angles: TAffineVector): TVector; // @unbound
function QuaternionSlerp(const QStart, QEnd: TQuaternion; Spin: Integer; t: Single): TQuaternion; overload; // @unbound
function VectorDblToFlt(const V: THomogeneousDblVector): THomogeneousVector; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorAffineDblToFlt(const V: TAffineDblVector): TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorAffineFltToDbl(const V: TAffineVector): TAffineDblVector; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function VectorFltToDbl(const V: TVector): THomogeneousDblVector; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @unbound
function Turn(const Matrix: TMatrix; Angle: Single): TMatrix; overload; // @unbound
function Turn(const Matrix: TMatrix; const MasterUp: TAffineVector; Angle: Single): TMatrix; overload; // @unbound
function Pitch(const Matrix: TMatrix; Angle: Single): TMatrix; overload; // @unbound
function Pitch(const Matrix: TMatrix; const MasterRight: TAffineVector; Angle: Single): TMatrix; overload; // @unbound
function Roll(const Matrix: TMatrix; Angle: Single): TMatrix; overload; // @unbound
function Roll(const Matrix: TMatrix; const MasterDirection: TAffineVector; Angle: Single): TMatrix; overload; // @unbound
function RayCastPlaneXZIntersect(const rayStart, rayVector : TVector; const planeY : Single; intersectPoint : PVector = nil) : Boolean; // @unbound
function RayCastMinDistToPoint(const rayStart, rayVector : TVector; const point : TVector) : Single; // @unbound
function RayCastIntersectsSphere(const rayStart, rayVector : TVector; const sphereCenter : TVector; const sphereRadius : Single) : Boolean; // @unbound
function MakeParallelProjectionMatrix(const plane : THmgPlane; const dir : TVector) : TMatrix; // @unbound
function MakeShadowMatrix(const planePoint, planeNormal, lightPos : TVector) : TMatrix; // @unbound
function PackRotationMatrix(const mat : TMatrix) : TPackedRotationMatrix; // @unbound
function UnPackRotationMatrix(const packedMatrix : TPackedRotationMatrix) : TMatrix; // @unbound

function FloatToHalf(Value: Single): Word; // @unbound
function HalfToFloat(Value: Word): Single; // @unbound

function IsVolumeClipped(const objPos : TVector; const objRadius : Single; const rcci : TRenderContextClippingInfo) : Boolean; overload; // @unbound
function IsVolumeClipped(const objPos : TAffineVector; const objRadius : Single; const rcci : TRenderContextClippingInfo) : Boolean; overload; // @unbound
function IsVolumeClipped(const objPos : TAffineVector; const objRadius : Single; const Frustum : TFrustum) : Boolean; overload; // @unbound
function IsVolumeClipped(const min, max : TAffineVector; const rcci : TRenderContextClippingInfo) : Boolean; overload; // @unbound

implementation

// Adapted from GLScene VectorGeometry, revision 3483 (Mozilla Public License).
var
  vOldSIMD: Byte; // @unbound
  vFPUOnlySectionCounter: Integer; // @unbound

const
{$IFNDEF CPUX86_64}
  cwChop: Word = $1F3F; // @addr $8F4C0C
{$ENDIF}
  cZero: Single = 0; // @addr $8F4C10
  cOne: Single = 1; // @addr $8F4C14
  cOneDotFive: Single = 0.5; // @unbound

function GeometryOptimizationMode : String;
begin
   case vSIMD of
      0 : Result:='FPU';
      1 : Result:='3DNow!';
      2 : Result:='SSE';
   else
      Result:='*ERR*';
   end;
end;

procedure BeginFPUOnlySection;
begin
   if vFPUOnlySectionCounter=0 then
      vOldSIMD:=vSIMD;
   Inc(vFPUOnlySectionCounter);
   vSIMD:=0;
end;

procedure EndFPUOnlySection;
begin
   Dec(vFPUOnlySectionCounter);
   Assert(vFPUOnlySectionCounter>=0);
   if vFPUOnlySectionCounter=0 then
      vSIMD:=vOldSIMD;
end;


// @unit-initialization $4A8784
// @unit-finalization $4A8754
{ @routine $4A211C Vector2fMake }
function Vector2fMake(X, Y: Single): TVector2f;
begin
  Result[0] := X;
  Result[1] := Y;
end;
{ @end $4A211C }

procedure MakeVector2f(var Dest: TVector2f; X, Y: Single);
begin
  Dest[0] := X;
  Dest[1] := Y;
end;

{ @routine $4A2130 TexPointMake }
function TexPointMake(const s, t: Single): TTexPoint;
begin
   Result.S:=s;
   Result.T:=t;
end;
{ @end $4A2130 }

{ @routine $4A2144 AffineVectorMake }
function AffineVectorMake(X, Y, Z: Single): TAffineVector;
begin
   Result[0]:=X;
   Result[1]:=Y;
   Result[2]:=Z;
end;
{ @end $4A2144 }

{ @routine $4A215C AffineVectorMake4 }
function AffineVectorMake(const v: TVector): TAffineVector; // @identity AffineVectorMake4
begin
   Result[0]:=v[0];
   Result[1]:=v[1];
   Result[2]:=v[2];
end;
{ @end $4A215C }

{ @routine $4A2170 MakeAffineVector }
procedure SetAffineVector(var V: TAffineVector; X, Y, Z: Single); // @identity MakeAffineVector
begin
   V[0]:=X;
   V[1]:=Y;
   V[2]:=Z;
end;
{ @end $4A2170 }

{ @routine $4A2188 VectorMake }
procedure SetVector(var V: TVector3f; X, Y, Z: Single); // @identity VectorMake
begin
   V[0]:=X;
   V[1]:=Y;
   V[2]:=Z;
end;
{ @end $4A2188 }

{ @routine $4A21A0 SetVector4To3 }
procedure SetVector(var Dest: TVector3f; const Src: TVector4f); // @identity SetVector4To3
begin
   Dest[0]:=Src[0];
   Dest[1]:=Src[1];
   Dest[2]:=Src[2];
end;
{ @end $4A21A0 }

{ @routine $4A21B4 SetVector }
procedure SetVector(var Dest: TVector3f; const Src: TVector3f);
begin
   Dest[0]:=Src[0];
   Dest[1]:=Src[1];
   Dest[2]:=Src[2];
end;
{ @end $4A21B4 }

procedure SetVector(var v : TAffineDblVector; const vSrc : TAffineVector);
begin
   v[0]:=vSrc[0];
   v[1]:=vSrc[1];
   v[2]:=vSrc[2];
end;

procedure SetVector(var v : TAffineDblVector; const vSrc : TVector);
begin
   v[0]:=vSrc[0];
   v[1]:=vSrc[1];
   v[2]:=vSrc[2];
end;

{ @routine $4A21C8 AffineVectorToVector }
function VectorMake(const V: TAffineVector; W: Single): TVector; // @identity AffineVectorToVector
begin
    Result[0]:=V[0];
    Result[1]:=V[1];
    Result[2]:=V[2];
    Result[3]:=W;
end;
{ @end $4A21C8 }

{ @routine $4A21E8 VectorMake4 }
function VectorMake(X, Y, Z, W: Single): TVector4f; // @identity VectorMake4
begin
    Result[0]:=X;
    Result[1]:=Y;
    Result[2]:=Z;
    Result[3]:=W;
end;
{ @end $4A21E8 }

{ @routine $4A2208 IntVectorMake }
function IntVectorMake(X, Y, Z, W: Integer): TVector4i;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;
{ @end $4A2208 }

{ @routine $4A2224 PointMake }
function PointMake(X, Y, Z: Single): TVector4f;
begin
    Result[0]:=X;
    Result[1]:=Y;
    Result[2]:=Z;
   Result[3]:=1;
end;
{ @end $4A2224 }

{ @routine $4A2244 PointMake4 }
function PointMake(const v: TAffineVector): TVector; // @identity PointMake4
begin
    Result[0]:=v[0];
    Result[1]:=v[1];
    Result[2]:=v[2];
   Result[3]:=1;
end;
{ @end $4A2244 }

function PointMake(const v : TVector) : TVector;
begin
	Result[0]:=v[0];
	Result[1]:=v[1];
	Result[2]:=v[2];
   Result[3]:=1;
end;

{ @routine $4A225C SetPlane }
procedure SetVector(var Dest: TVector4f; X, Y, Z, W: Single); // @identity SetPlane
begin
    Dest[0]:=X;
    Dest[1]:=Y;
    Dest[2]:=Z;
    Dest[3]:=W;
end;
{ @end $4A225C }

{ @routine $4A227C SetVector3To4 }
procedure SetVector(var Dest: TVector4f; const Src: TVector3f; W: Single); // @identity SetVector3To4
begin
    Dest[0]:=Src[0];
    Dest[1]:=Src[1];
    Dest[2]:=Src[2];
    Dest[3]:=W;
end;
{ @end $4A227C }

{ @routine $4A229C SetVector4 }
procedure SetVector(var Dest: TVector4f; const Src: TVector4f); // @identity SetVector4
begin

    Dest[0]:=Src[0];
    Dest[1]:=Src[1];
    Dest[2]:=Src[2];
    Dest[3]:=Src[3];
end;
{ @end $4A229C }

{ @routine $4A22B4 MakePointXYZ }
procedure MakePoint(var v: TVector; const x, y, z: Single); // @identity MakePointXYZ
begin
    v[0]:=x;
    v[1]:=y;
    v[2]:=z;
{$IFDEF CPUX86_64}
    v[3]:=1.0;
{$ELSE}
    v[3]:=cOne;
{$ENDIF}
end;
{ @end $4A22B4 }

{ @routine $4A22D8 MakePointFromVector }
procedure MakePoint(var v: TVector; const av: TAffineVector); // @identity MakePointFromVector
begin
    v[0]:=av[0];
    v[1]:=av[1];
    v[2]:=av[2];
{$IFDEF CPUX86_64}
    v[3]:=1.0;
{$ELSE}
    v[3]:=cOne;
{$ENDIF}
end;
{ @end $4A22D8 }

procedure MakePoint(var v : TVector; const av : TVector);
begin
	v[0]:=av[0];
	v[1]:=av[1];
	v[2]:=av[2];
{$IFDEF CPUX86_64}
	v[3]:=1.0;
{$ELSE}
	v[3]:=cOne;
{$ENDIF}
end;

{ @routine $4A22F4 MakeVector }
procedure MakeVector(var Dest: TVector3f; X, Y, Z: Single);
begin
    Dest[0]:=X;
    Dest[1]:=Y;
    Dest[2]:=Z;
end;
{ @end $4A22F4 }

procedure MakeVector(var v : TVector; const x, y, z: Single);
begin
	v[0]:=x;
	v[1]:=y;
	v[2]:=z;
{$IFDEF CPUX86_64}
	v[3]:=0.0;
{$ELSE}
	v[3]:=cZero;
{$ENDIF}
end;

{ @routine $4A230C MakeDirectionFromVector }
procedure MakeVector(var v: TVector; const av: TAffineVector); // @identity MakeDirectionFromVector
begin
    v[0]:=av[0];
    v[1]:=av[1];
    v[2]:=av[2];
{$IFDEF CPUX86_64}
    v[3]:=0.0;
{$ELSE}
    v[3]:=cZero;
{$ENDIF}
end;
{ @end $4A230C }

procedure MakeVector(var v : TVector; const av : TVector);
begin
	v[0]:=av[0];
	v[1]:=av[1];
	v[2]:=av[2];
{$IFDEF CPUX86_64}
	v[3]:=0.0;
{$ELSE}
	v[3]:=cZero;
{$ENDIF}
end;

procedure RstVector(var v : TAffineVector);
{$IFDEF CPUX86_64}
begin
  v[0] := 0;
  v[1] := 0;
  v[2] := 0;
end;
{$ELSE}
asm
         xor   edx, edx
         mov   [eax], edx
         mov   [eax+4], edx
         mov   [eax+8], edx

end;
{$ENDIF}

{ @routine $4A2328 RstVector }
procedure RstVector(var v: TVector);
{$IFDEF CPUX86_64}
begin
  v[0] := 0;
  v[1] := 0;
  v[2] := 0;
  v[3] := 0;
end;
{$ELSE}
asm
         xor   edx, edx
         mov   [eax], edx
         mov   [eax+4], edx
         mov   [eax+8], edx
         mov   [eax+12], edx

end;
{$ENDIF}
{ @end $4A2328 }

{ @routine $4A2338 VectorAdd }
function VectorAdd(const A, B: TVector3f): TVector3f;
{$IFDEF CPUX86_64}
begin
  Result[0] := A[0] + B[0];
  Result[1] := A[1] + B[1];
  Result[2] := A[2] + B[2];
end;
{$ELSE}
asm
         FLD  DWORD PTR [EAX]
         FADD DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FADD DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FADD DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}
{ @end $4A2338 }

{ @routine $4A2354 VectorAddTo3 }
procedure VectorAdd(const v1, v2: TAffineVector; var vr: TAffineVector); // @identity VectorAddTo3
{$IFDEF CPUX86_64}
begin
  vr[0] := v1[0] + v2[0];
  vr[1] := v1[1] + v2[1];
  vr[2] := v1[2] + v2[2];
end;
{$ELSE}
asm
         FLD  DWORD PTR [EAX]
         FADD DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FADD DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FADD DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}
{ @end $4A2354 }

{ @routine $4A2370 VectorAddToPointer3 }
procedure VectorAdd(const v1, v2: TAffineVector; vr: PAffineVector); // @identity VectorAddToPointer3
{$IFDEF CPUX86_64}
begin
  vr^[0] := v1[0] + v2[0];
  vr^[1] := v1[1] + v2[1];
  vr^[2] := v1[2] + v2[2];
end;
{$ELSE}
asm
         FLD  DWORD PTR [EAX]
         FADD DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FADD DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FADD DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}
{ @end $4A2370 }

{ @routine $4A238C VectorAdd4 }
function VectorAdd(const A, B: TVector4f): TVector4f; // @identity VectorAdd4
{$IFDEF CPUX86_64}
begin
  Result[0] := A[0] + B[0];
  Result[1] := A[1] + B[1];
  Result[2] := A[2] + B[2];
  Result[3] := A[3] + B[3];
end;
{$ELSE}
asm
         test vSIMD, 1
         jz @@FPU
@@3DNow:
         movq  mm0, [eax]
         pfadd mm0, [edx]
         movq  [ecx], mm0
         movq  mm1, [eax+8]
         pfadd mm1, [edx+8]
         movq  [ecx+8], mm1
         femms
         ret

@@FPU:
         FLD  DWORD PTR [EAX]
         FADD DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FADD DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FADD DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]
         FLD  DWORD PTR [EAX+12]
         FADD DWORD PTR [EDX+12]
         FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}
{ @end $4A238C }

procedure VectorAdd(const v1, v2: TVector; var vr : TVector);
// EAX contains address of V1
// EDX contains address of V2
// ECX contains the result

{$IFDEF CPUX86_64}
begin
  vr[0] := v1[0] + v2[0];
  vr[1] := v1[1] + v2[1];
  vr[2] := v1[2] + v2[2];
  vr[3] := v1[3] + v2[3];
end;
{$ELSE}
asm
         test vSIMD, 1
         jz @@FPU
@@3DNow:
         db $0F,$6F,$00           /// movq  mm0, [eax]
         db $0F,$0F,$02,$9E       /// pfadd mm0, [edx]
         db $0F,$7F,$01           /// movq  [ecx], mm0
         db $0F,$6F,$48,$08       /// movq  mm1, [eax+8]
         db $0F,$0F,$4A,$08,$9E   /// pfadd mm1, [edx+8]
         db $0F,$7F,$49,$08       /// movq  [ecx+8], mm1
         db $0F,$0E               /// femms
         ret

@@FPU:
         FLD  DWORD PTR [EAX]
         FADD DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FADD DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FADD DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]
         FLD  DWORD PTR [EAX+12]
         FADD DWORD PTR [EDX+12]
         FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}

{ @routine $4A23D4 VectorAddScalar3 }
function VectorAdd(const v: TAffineVector; const f: Single): TAffineVector; // @identity VectorAddScalar3
begin
   Result[0]:=v[0]+f;
   Result[1]:=v[1]+f;
   Result[2]:=v[2]+f;
end;
{ @end $4A23D4 }

function VectorAdd(const v : TVector; const f : Single) : TVector;
begin
   Result[0]:=v[0]+f;
   Result[1]:=v[1]+f;
   Result[2]:=v[2]+f;
   Result[3]:=v[3]+f;
end;

{ @routine $4A23F8 AddVector }
procedure AddVector(var Dest: TVector3f; const V: TVector3f);
{$IFDEF CPUX86_64}
begin
  Dest[0] := Dest[0] + V[0];
  Dest[1] := Dest[1] + V[1];
  Dest[2] := Dest[2] + V[2];
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FADD DWORD PTR [EDX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FADD DWORD PTR [EDX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FADD DWORD PTR [EDX+8]
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A23F8 }

{ @routine $4A2414 AddVector4To3 }
procedure AddVector(var Dest: TAffineVector; const V: TVector); // @identity AddVector4To3
{$IFDEF CPUX86_64}
begin
  Dest[0] := Dest[0] + V[0];
  Dest[1] := Dest[1] + V[1];
  Dest[2] := Dest[2] + V[2];
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FADD DWORD PTR [EDX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FADD DWORD PTR [EDX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FADD DWORD PTR [EDX+8]
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A2414 }

{ @routine $4A2430 AddVector4 }
procedure AddVector(var v1: TVector; const v2: TVector); // @identity AddVector4
{$IFDEF CPUX86_64}
begin
  v1[0] := v1[0] + v2[0];
  v1[1] := v1[1] + v2[1];
  v1[2] := v1[2] + v2[2];
  v1[3] := v1[3] + v2[3];
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      MOVQ  MM0, [EAX]
      PFADD MM0, [EDX]
      MOVQ  [EAX], MM0
      MOVQ  MM1, [EAX+8]
      PFADD MM1, [EDX+8]
      MOVQ  [EAX+8], MM1
      FEMMS
      ret
@@FPU:
      FLD  DWORD PTR [EAX]
      FADD DWORD PTR [EDX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FADD DWORD PTR [EDX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FADD DWORD PTR [EDX+8]
      FSTP DWORD PTR [EAX+8]
      FLD  DWORD PTR [EAX+12]
      FADD DWORD PTR [EDX+12]
      FSTP DWORD PTR [EAX+12]

end;
{$ENDIF}
{ @end $4A2430 }

{ @routine $4A2478 AddScalarToVector3 }
procedure AddVector(var v: TAffineVector; const f: Single); // @identity AddScalarToVector3
begin
   v[0]:=v[0]+f;
   v[1]:=v[1]+f;
   v[2]:=v[2]+f;
end;
{ @end $4A2478 }

procedure AddVector(var v : TVector; const f : Single);
begin
   v[0]:=v[0]+f;
   v[1]:=v[1]+f;
   v[2]:=v[2]+f;
   v[3]:=v[3]+f;
end;

procedure TexPointArrayAdd(const src : PTexPointArray; const delta : TTexPoint; const nb : Integer; dest : PTexPointArray);
{$IFDEF CPUX86_64}
var
  I: Integer;
  PS, PD: PTexPoint;
  DS, DT: Single;
begin
  if nb <= 0 then Exit;
  PS := @src^[0];
  PD := @dest^[0];
  DS := delta.S;
  DT := delta.T;
  for I := 0 to nb - 1 do begin
    PD^.S := PS^.S + DS;
    PD^.T := PS^.T + DT;
    Inc(PS);
    Inc(PD);
  end;
end;
{$ELSE}
asm
      or    ecx, ecx
      jz    @@End

      test  vSIMD, 1
      jnz   @@3DNow

      push edi
      mov   edi, dest

@@FPULoop:
      fld   dword ptr [eax]
      fadd  dword ptr [edx]
      fstp  dword ptr [edi]
      fld   dword ptr [eax+4]
      fadd  dword ptr [edx+4]
      fstp  dword ptr [edi+4]

      add   eax, 8
      add   edi, 8
      dec   ecx
      jnz   @@FPULoop

      pop edi
      jmp   @@End

@@3DNow:
      db $0F,$6F,$02           /// movq  mm0, [edx]
      mov   edx, dest

@@3DNowLoop:
      db $0F,$6F,$10           /// movq  mm2, [eax]
      db $0F,$0F,$D0,$9E       /// pfadd mm2, mm0
      db $0F,$7F,$12           /// movq  [edx], mm2

      add   eax, 8
      add   edx, 8
      dec   ecx
      jnz   @@3DNowLoop

      db $0F,$0E               /// femms

@@End:

end;
{$ENDIF}

procedure TexPointArrayScaleAndAdd(const src : PTexPointArray; const delta : TTexPoint; const nb : Integer; const scale : TTexPoint; dest : PTexPointArray);
{$IFDEF CPUX86_64}
var
  I: Integer;
  PS, PD: PTexPoint;
  DS, DT, SS, ST: Single;
begin
  if nb <= 0 then Exit;
  PS := @src^[0];
  PD := @dest^[0];
  DS := delta.S;
  DT := delta.T;
  SS := scale.S;
  ST := scale.T;
  for I := 0 to nb - 1 do begin
    PD^.S := PS^.S * SS + DS;
    PD^.T := PS^.T * ST + DT;
    Inc(PS);
    Inc(PD);
  end;
end;
{$ELSE}
asm
      or    ecx, ecx
      jz    @@End

      test  vSIMD, 1
      jnz   @@3DNow

      push  edi
      push  esi
      mov   edi, dest
      mov   esi, scale

@@FPULoop:
      fld   dword ptr [eax]
      fmul  dword ptr [esi]
      fadd  dword ptr [edx]
      fstp  dword ptr [edi]
      fld   dword ptr [eax+4]
      fmul  dword ptr [esi+4]
      fadd  dword ptr [edx+4]
      fstp  dword ptr [edi+4]

      add   eax, 8
      add   edi, 8
      dec   ecx
      jnz   @@FPULoop

      pop   esi
      pop   edi
      jmp   @@End

@@3DNow:
      db $0F,$6F,$02           /// movq  mm0, [edx]
      mov   edx, scale
      db $0F,$6F,$0A           /// movq  mm1, [edx]
      mov   edx, dest

@@3DNowLoop:
      db $0F,$6F,$10           /// movq  mm2, [eax]
      db $0F,$0F,$D1,$B4       /// pfmul mm2, mm1
      db $0F,$0F,$D0,$9E       /// pfadd mm2, mm0
      db $0F,$7F,$12           /// movq  [edx], mm2

      add   eax, 8
      add   edx, 8
      dec   ecx
      jnz   @@3DNowLoop

      db $0F,$0E               /// femms
@@End:

end;
{$ENDIF}

{ @routine $4A249C VectorArrayAdd }
procedure VectorArrayAdd(const src: PAffineVectorArray; const delta: TAffineVector; const nb: Integer; dest: PAffineVectorArray);
{$IFDEF CPUX86_64}
var
  I: Integer;
  PS, PD: PAffineVector;
  DX, DY, DZ: Single;
begin
  if nb <= 0 then Exit;
  PS := @src^[0];
  PD := @dest^[0];
  DX := delta[0];
  DY := delta[1];
  DZ := delta[2];
  for I := 0 to nb - 1 do begin
    PD^[0] := PS^[0] + DX;
    PD^[1] := PS^[1] + DY;
    PD^[2] := PS^[2] + DZ;
    Inc(PS);
    Inc(PD);
  end;
end;
{$ELSE}
asm
      or    ecx, ecx
      jz    @@End

      test  vSIMD, 1
      jnz   @@3DNow

      push edi
      mov   edi, dest

@@FPULoop:
      fld   dword ptr [eax]
      fadd  dword ptr [edx]
      fstp  dword ptr [edi]
      fld   dword ptr [eax+4]
      fadd  dword ptr [edx+4]
      fstp  dword ptr [edi+4]
      fld   dword ptr [eax+8]
      fadd  dword ptr [edx+8]
      fstp  dword ptr [edi+8]

      add   eax, 12
      add   edi, 12
      dec   ecx
      jnz   @@FPULoop

      pop edi
      jmp   @@End

@@3DNow:
      movq  mm0, [edx]
      movd  mm1, [edx+8]
      mov   edx, dest

@@3DNowLoop:
      movq  mm2, [eax]
      movd  mm3, [eax+8]
      pfadd mm2, mm0
      pfadd mm3, mm1
      movq  [edx], mm2
      movd  [edx+8], mm3

      add   eax, 12
      add   edx, 12
      dec   ecx
      jnz   @@3DNowLoop

      femms

@@End:

end;
{$ENDIF}
{ @end $4A249C }

{ @routine $4A2504 VectorSubtract }
function VectorSubtract(const A, B: TVector3f): TVector3f;
{$IFDEF CPUX86_64}
begin
  Result[0] := A[0] - B[0];
  Result[1] := A[1] - B[1];
  Result[2] := A[2] - B[2];
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [ECX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [ECX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}
{ @end $4A2504 }

{ @routine $4A2520 VectorSubtractTo3 }
procedure VectorSubtract(const A, B: TAffineVector; var Dest: TAffineVector); // @identity VectorSubtractTo3
{$IFDEF CPUX86_64}
begin
  Dest[0] := A[0] - B[0];
  Dest[1] := A[1] - B[1];
  Dest[2] := A[2] - B[2];
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [ECX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [ECX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}
{ @end $4A2520 }

{ @routine $4A253C VectorSubtract3To4 }
procedure VectorSubtract(const v1, v2: TAffineVector; var result: TVector); // @identity VectorSubtract3To4
{$IFDEF CPUX86_64}
begin
  result[0] := v1[0] - v2[0];
  result[1] := v1[1] - v2[1];
  result[2] := v1[2] - v2[2];
  result[3] := 0;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [ECX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [ECX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [ECX+8]
      xor   eax, eax
      mov   [ECX+12], eax

end;
{$ENDIF}
{ @end $4A253C }

{ @routine $4A255C VectorSubtractAffineFrom4 }
procedure VectorSubtract(const V: TVector; const Offset: TAffineVector; var Dest: TVector); // @identity VectorSubtractAffineFrom4
{$IFDEF CPUX86_64}
begin
  Dest[0] := V[0] - Offset[0];
  Dest[1] := V[1] - Offset[1];
  Dest[2] := V[2] - Offset[2];
  Dest[3] := V[3];
end;
{$ELSE}
asm
  fld  dword ptr [eax]
  fsub dword ptr [edx]
  fstp dword ptr [ecx]
  fld  dword ptr [eax+4]
  fsub dword ptr [edx+4]
  fstp dword ptr [ecx+4]
  fld  dword ptr [eax+8]
  fsub dword ptr [edx+8]
  fstp dword ptr [ecx+8]
  { The original routine writes the input address to the unused fourth component. }
  mov edx, [eax+12]
  mov [ecx+12], eax
end;
{$ENDIF}
{ @end $4A255C }

{ @routine $4A257C VectorSubtract4 }
function VectorSubtract(const A, B: TVector4f): TVector4f; // @identity VectorSubtract4
{$IFDEF CPUX86_64}
begin
  Result[0] := A[0] - B[0];
  Result[1] := A[1] - B[1];
  Result[2] := A[2] - B[2];
  Result[3] := A[3] - B[3];
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      MOVQ  MM0, [EAX]
      PFSUB MM0, [EDX]
      MOVQ  [ECX], MM0
      MOVQ  MM1, [EAX+8]
      PFSUB MM1, [EDX+8]
      MOVQ  [ECX+8], MM1
      FEMMS
      ret
@@FPU:
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [ECX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [ECX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [ECX+8]
      FLD  DWORD PTR [EAX+12]
      FSUB DWORD PTR [EDX+12]
      FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}
{ @end $4A257C }

{ @routine $4A25C4 VectorSubtractAll4 }
procedure VectorSubtract(const A, B: TVector; var Difference: TVector); // @identity VectorSubtractAll4
{$IFDEF CPUX86_64}
begin
  Difference[0] := A[0] - B[0];
  Difference[1] := A[1] - B[1];
  Difference[2] := A[2] - B[2];
  Difference[3] := A[3] - B[3];
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      MOVQ  MM0, [EAX]
      PFSUB MM0, [EDX]
      MOVQ  [ECX], MM0
      MOVQ  MM1, [EAX+8]
      PFSUB MM1, [EDX+8]
      MOVQ  [ECX+8], MM1
      FEMMS
      ret
@@FPU:
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [ECX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [ECX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [ECX+8]
      FLD  DWORD PTR [EAX+12]
      FSUB DWORD PTR [EDX+12]
      FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}
{ @end $4A25C4 }

procedure VectorSubtract(const v1, v2 : TVector; var result : TAffineVector);
// EAX contains address of V1
// EDX contains address of V2
// ECX contains the result

{$IFDEF CPUX86_64}
begin
  result[0] := v1[0] - v2[0];
  result[1] := v1[1] - v2[1];
  result[2] := v1[2] - v2[2];
end;
{$ELSE}
asm
         FLD  DWORD PTR [EAX]
         FSUB DWORD PTR [EDX]
         FSTP DWORD PTR [ECX]
         FLD  DWORD PTR [EAX+4]
         FSUB DWORD PTR [EDX+4]
         FSTP DWORD PTR [ECX+4]
         FLD  DWORD PTR [EAX+8]
         FSUB DWORD PTR [EDX+8]
         FSTP DWORD PTR [ECX+8]

end;
{$ENDIF}

{ @routine $4A260C VectorSubtractScalar3 }
function VectorSubtract(const V: TAffineVector; Delta: Single): TAffineVector; // @identity VectorSubtractScalar3
begin
  Result[0] := V[0] - Delta;
  Result[1] := V[1] - Delta;
  Result[2] := V[2] - Delta;
end;
{ @end $4A260C }

function VectorSubtract(const v1 : TVector; delta : Single) : TVector;
begin
   Result[0]:=v1[0]-delta;
   Result[1]:=v1[1]-delta;
   Result[2]:=v1[2]-delta;
   Result[3]:=v1[3]-delta;
end;

{ @routine $4A2630 SubtractVector3 }
procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector); // @identity SubtractVector3
{$IFDEF CPUX86_64}
begin
  V1[0] := V1[0] - V2[0];
  V1[1] := V1[1] - V2[1];
  V1[2] := V1[2] - V2[2];
end;
{$ELSE}
asm
         FLD  DWORD PTR [EAX]
         FSUB DWORD PTR [EDX]
         FSTP DWORD PTR [EAX]
         FLD  DWORD PTR [EAX+4]
         FSUB DWORD PTR [EDX+4]
         FSTP DWORD PTR [EAX+4]
         FLD  DWORD PTR [EAX+8]
         FSUB DWORD PTR [EDX+8]
         FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A2630 }

{ @routine $4A264C SubtractVector4 }
procedure SubtractVector(var V1: TVector; const V2: TVector); // @identity SubtractVector4
{$IFDEF CPUX86_64}
begin
  V1[0] := V1[0] - V2[0];
  V1[1] := V1[1] - V2[1];
  V1[2] := V1[2] - V2[2];
  V1[3] := V1[3] - V2[3];
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      MOVQ  MM0, [EAX]
      PFSUB MM0, [EDX]
      MOVQ  [EAX], MM0
      MOVQ  MM1, [EAX+8]
      PFSUB MM1, [EDX+8]
      MOVQ  [EAX+8], MM1
      FEMMS
      ret
@@FPU:
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FSTP DWORD PTR [EAX+8]
      FLD  DWORD PTR [EAX+12]
      FSUB DWORD PTR [EDX+12]
      FSTP DWORD PTR [EAX+12]

end;
{$ENDIF}
{ @end $4A264C }

{ @routine $4A2694 CombineVector }
procedure CombineVector(var vr: TAffineVector; const v: TAffineVector; var f: Single);
{$IFDEF CPUX86_64}
begin
  vr[0] := vr[0] + v[0] * f;
  vr[1] := vr[1] + v[1] * f;
  vr[2] := vr[2] + v[2] * f;
end;
{$ELSE}
asm
         FLD  DWORD PTR [EDX]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX]
         FSTP DWORD PTR [EAX]
         FLD  DWORD PTR [EDX+4]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX+4]
         FSTP DWORD PTR [EAX+4]
         FLD  DWORD PTR [EDX+8]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX+8]
         FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A2694 }

{ @routine $4A26B4 CombineVector3fTransformW0 }
procedure CombineVector3fTransformW0(var Dest: TAffineVector; const V: TAffineVector; const Matrix: TMatrix; Weight: Single);
begin
  Dest[0] := Dest[0] + (V[0] * Matrix[0, 0] + V[1] * Matrix[1, 0] +
    V[2] * Matrix[2, 0]) * Weight;
  Dest[1] := Dest[1] + (V[0] * Matrix[0, 1] + V[1] * Matrix[1, 1] +
    V[2] * Matrix[2, 1]) * Weight;
  Dest[2] := Dest[2] + (V[0] * Matrix[0, 2] + V[1] * Matrix[1, 2] +
    V[2] * Matrix[2, 2]) * Weight;
end;
{ @end $4A26B4 }

{ @routine $4A2718 CombineVector3fTransformW1 }
procedure CombineVector3fTransformW1(var Dest: TAffineVector; const V: TAffineVector; const Matrix: TMatrix; Weight: Single);
begin
  Dest[0] := Dest[0] + (V[0] * Matrix[0, 0] + V[1] * Matrix[1, 0] +
    V[2] * Matrix[2, 0] + Matrix[3, 0]) * Weight;
  Dest[1] := Dest[1] + (V[0] * Matrix[0, 1] + V[1] * Matrix[1, 1] +
    V[2] * Matrix[2, 1] + Matrix[3, 1]) * Weight;
  Dest[2] := Dest[2] + (V[0] * Matrix[0, 2] + V[1] * Matrix[1, 2] +
    V[2] * Matrix[2, 2] + Matrix[3, 2]) * Weight;
end;
{ @end $4A2718 }

procedure CombineVector4fTransform(var Dest: TVector; const V: TVector; const M: TMatrix; Factor: Single);
begin
  Dest[0] := Dest[0] + (V[0] * M[0, 0] + V[1] * M[1, 0] + V[2] * M[2, 0] + V[3] * M[3, 0]) * Factor;
  Dest[1] := Dest[1] + (V[0] * M[0, 1] + V[1] * M[1, 1] + V[2] * M[2, 1] + V[3] * M[3, 1]) * Factor;
  Dest[2] := Dest[2] + (V[0] * M[0, 2] + V[1] * M[1, 2] + V[2] * M[2, 2] + V[3] * M[3, 2]) * Factor;
  Dest[3] := Dest[3] + (V[0] * M[0, 3] + V[1] * M[1, 3] + V[2] * M[2, 3] + V[3] * M[3, 3]) * Factor;
end;

{ @routine $4A2784 CombineVector3Ptr }
procedure CombineVector(var vr: TAffineVector; const v: TAffineVector; pf: PFloat); // @identity CombineVector3Ptr
{$IFDEF CPUX86_64}
begin
  vr[0] := vr[0] + v[0] * pf^;
  vr[1] := vr[1] + v[1] * pf^;
  vr[2] := vr[2] + v[2] * pf^;
end;
{$ELSE}
asm
         FLD  DWORD PTR [EDX]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX]
         FSTP DWORD PTR [EAX]
         FLD  DWORD PTR [EDX+4]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX+4]
         FSTP DWORD PTR [EAX+4]
         FLD  DWORD PTR [EDX+8]
         FMUL DWORD PTR [ECX]
         FADD DWORD PTR [EAX+8]
         FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A2784 }

function TexPointCombine(const t1, t2 : TTexPoint; f1, f2 : Single) : TTexPoint;
begin
   Result.S:=(f1 * t1.S) + (f2 * t2.S);
   Result.T:=(f1 * t1.T) + (f2 * t2.T);
end;

{ @routine $4A27A4 AddScaledVector }
function VectorCombine(const Base, Delta: TAffineVector; Scale: Single): TAffineVector; // @identity AddScaledVector
begin
  Result[0] := Base[0] + Delta[0] * Scale;
  Result[1] := Base[1] + Delta[1] * Scale;
  Result[2] := Base[2] + Delta[2] * Scale;
end;
{ @end $4A27A4 }

{ @routine $4A27D0 VectorCombine }
function VectorCombine(const A, B: TVector3f; WeightA, WeightB: Single): TVector3f;
begin
   Result[X]:=(WeightA * A[X]) + (WeightB * B[X]);
   Result[Y]:=(WeightA * A[Y]) + (WeightB * B[Y]);
   Result[Z]:=(WeightA * A[Z]) + (WeightB * B[Z]);
end;
{ @end $4A27D0 }

function VectorCombine3(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single): TAffineVector;
begin
  Result[X]:=(F1 * V1[X]) + (F2 * V2[X]) + (F3 * V3[X]);
  Result[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]) + (F3 * V3[Y]);
  Result[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]) + (F3 * V3[Z]);
end;

procedure VectorCombine3(const V1, V2, V3: TAffineVector; const F1, F2, F3: Single; var vr : TAffineVector);
begin
   vr[X]:=(F1 * V1[X]) + (F2 * V2[X]) + (F3 * V3[X]);
   vr[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]) + (F3 * V3[Y]);
   vr[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]) + (F3 * V3[Z]);
end;

{ @routine $4A280C AddScaledVector4 }
procedure CombineVector(var Dest: TVector4f; const Value: TVector4f; var Scale: Single); // @identity AddScaledVector4
{$IFDEF CPUX86_64}
begin
  Dest[0] := Dest[0] + Value[0] * Scale;
  Dest[1] := Dest[1] + Value[1] * Scale;
  Dest[2] := Dest[2] + Value[2] * Scale;
  Dest[3] := Dest[3] + Value[3] * Scale;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      MOVD  MM2, [ECX]
      PUNPCKLDQ MM2, MM2
      MOVQ  MM0, [EDX]
      PFMUL MM0, MM2
      PFADD MM0, [EAX]
      MOVQ  [EAX], MM0
      MOVQ  MM1, [EDX+8]
      PFMUL MM1, MM2
      PFADD MM1, [EAX+8]
      MOVQ  [EAX+8], MM1
      FEMMS
      ret
@@FPU:
      FLD  DWORD PTR [EDX]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EDX+4]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EDX+8]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX+8]
      FSTP DWORD PTR [EAX+8]
      FLD  DWORD PTR [EDX+12]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX+12]
      FSTP DWORD PTR [EAX+12]

end;
{$ENDIF}
{ @end $4A280C }

{ @routine $4A2868 CombineVector4With3 }
procedure CombineVector(var vr: TVector; const v: TAffineVector; var f: Single); // @identity CombineVector4With3
{$IFDEF CPUX86_64}
begin
  vr[0] := vr[0] + v[0] * f;
  vr[1] := vr[1] + v[1] * f;
  vr[2] := vr[2] + v[2] * f;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EDX]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EDX+4]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX+4]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EDX+8]
      FMUL DWORD PTR [ECX]
      FADD DWORD PTR [EAX+8]
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A2868 }

{ @routine $4A2888 VectorCombine4 }
function VectorCombine(const V1, V2: TVector; const F1, F2: Single): TVector; // @identity VectorCombine4
begin
   Result[X]:=(F1 * V1[X]) + (F2 * V2[X]);
   Result[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]);
   Result[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]);
   Result[W]:=(F1 * V1[W]) + (F2 * V2[W]);
end;
{ @end $4A2888 }

function VectorCombine(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single): TVector;
begin
   Result[X]:=(F1 * V1[X]) + (F2 * V2[X]);
   Result[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]);
   Result[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]);
   Result[W]:=F1*V1[W];
end;

{ @routine $4A28D4 VectorCombineTo4 }
procedure VectorCombine(const V1, V2: TVector; const F1, F2: Single; var vr: TVector); // @identity VectorCombineTo4
{$IFDEF CPUX86_64}
begin
  vr[0] := V1[0] * F1 + V2[0] * F2;
  vr[1] := V1[1] * F1 + V2[1] * F2;
  vr[2] := V1[2] * F1 + V2[2] * F2;
  vr[3] := V1[3] * F1 + V2[3] * F2;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:    // 246354
      MOVD  MM1, [EBP+$0C]
      PUNPCKLDQ MM1, MM1
      MOVD  MM2, [EBP+$08]
      PUNPCKLDQ MM2, MM2

      MOVQ  MM3, [EAX]
      PFMUL MM3, MM1
      MOVQ  MM4, [EDX]
      PFMUL MM4, MM2
      PFADD MM3, MM4
      MOVQ  [ECX], MM3

      MOVQ  MM5, [EAX+8]
      PFMUL MM5, MM1
      MOVQ  MM6, [EDX+8]
      PFMUL MM6, MM2
      PFADD MM5, MM6
      MOVQ  [ECX+8], MM5

      FEMMS
      pop ebp
      ret $08

@@FPU:      // 327363
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+$0C]
      FLD  DWORD PTR [EDX]
      FMUL DWORD PTR [EBP+$08]
      FADD
      FSTP DWORD PTR [ECX]

      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+$0C]
      FLD  DWORD PTR [EDX+4]
      FMUL DWORD PTR [EBP+$08]
      FADD
      FSTP DWORD PTR [ECX+4]

      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+$0C]
      FLD  DWORD PTR [EDX+8]
      FMUL DWORD PTR [EBP+$08]
      FADD
      FSTP DWORD PTR [ECX+8]

      FLD  DWORD PTR [EAX+12]
      FMUL DWORD PTR [EBP+$0C]
      FLD  DWORD PTR [EDX+12]
      FMUL DWORD PTR [EBP+$08]
      FADD
      FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}
{ @end $4A28D4 }

{ @routine $4A2968 VectorCombineScaledTo4 }
procedure VectorCombine(const V1, V2: TVector; const F2: Single; var vr: TVector); // @identity VectorCombineScaledTo4
{$IFDEF CPUX86_64}
begin
  vr[0] := V1[0] + V2[0] * F2;
  vr[1] := V1[1] + V2[1] * F2;
  vr[2] := V1[2] + V2[2] * F2;
  vr[3] := V1[3] + V2[3] * F2;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:    // 121559
      MOVD  MM2, [EBP+$08]
      PUNPCKLDQ MM2, MM2

      MOVQ  MM4, [EDX]
      MOVQ  MM6, [EDX+8]

      PFMUL MM4, MM2
      PFMUL MM6, MM2

      PFADD MM4, [EAX]
      PFADD MM6, [EAX+8]

      MOVQ  [ECX], MM4
      MOVQ  [ECX+8], MM6

      FEMMS
      pop ebp
      ret $04

@@FPU:      // 171379
      FLD  DWORD PTR [EBP+$08]

      FLD  DWORD PTR [EDX]
      FMUL ST, ST(1)
      FADD DWORD PTR [EAX]
      FSTP DWORD PTR [ECX]

      FLD  DWORD PTR [EDX+4]
      FMUL ST, ST(1)
      FADD DWORD PTR [EAX+4]
      FSTP DWORD PTR [ECX+4]

      FLD  DWORD PTR [EDX+8]
      FMUL ST, ST(1)
      FADD DWORD PTR [EAX+8]
      FSTP DWORD PTR [ECX+8]

      FLD  DWORD PTR [EDX+12]
      FMULP
      FADD DWORD PTR [EAX+12]
      FSTP DWORD PTR [ECX+12]

end;
{$ENDIF}
{ @end $4A2968 }

procedure VectorCombine(const V1 : TVector; const V2: TAffineVector; const F1, F2: Single; var vr : TVector);
begin
   vr[X]:=(F1 * V1[X]) + (F2 * V2[X]);
   vr[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]);
   vr[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]);
   vr[W]:=F1*V1[W];
end;

function VectorCombine3(const V1, V2, V3 : TVector; const F1, F2, F3 : Single) : TVector;
begin
   Result[X]:=(F1 * V1[X]) + (F2 * V2[X]) + (F3 * V3[X]);
   Result[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]) + (F3 * V3[Y]);
   Result[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]) + (F3 * V3[Z]);
   Result[W]:=(F1 * V1[W]) + (F2 * V2[W]) + (F3 * V3[W]);
end;

procedure VectorCombine3(const V1, V2, V3: TVector; const F1, F2, F3: Single; var vr : TVector);
// EAX contains address of v1
// EDX contains address of v2
// ECX contains address of v3
// EBX contains address of vr
// ebp+$14 points to f1
// ebp+$10 points to f2
// ebp+$0c points to f3
begin
{$IFNDEF CPUX86_64}
   if vSIMD=1 then begin
   asm
      db $0F,$6E,$4D,$14       /// MOVD  MM1, [EBP+$14]
      db $0F,$62,$C9           /// PUNPCKLDQ MM1, MM1
      db $0F,$6E,$55,$10       /// MOVD  MM2, [EBP+$10]
      db $0F,$62,$D2           /// PUNPCKLDQ MM2, MM2
      db $0F,$6E,$5D,$0C       /// MOVD  MM3, [EBP+$0C]
      db $0F,$62,$DB           /// PUNPCKLDQ MM3, MM3

      db $0F,$6F,$20           /// MOVQ  MM4, [EAX]
      db $0F,$0F,$E1,$B4       /// PFMUL MM4, MM1
      db $0F,$6F,$2A           /// MOVQ  MM5, [EDX]
      db $0F,$0F,$EA,$B4       /// PFMUL MM5, MM2
      db $0F,$0F,$E5,$9E       /// PFADD MM4, MM5
      db $0F,$6F,$31           /// MOVQ  MM6, [ECX]
      db $0F,$0F,$F3,$B4       /// PFMUL MM6, MM3
      db $0F,$0F,$E6,$9E       /// PFADD MM4, MM6
      db $0F,$7F,$23           /// MOVQ  [EBX], MM4

      db $0F,$6F,$78,$08       /// MOVQ  MM7, [EAX+8]
      db $0F,$0F,$F9,$B4       /// PFMUL MM7, MM1
      db $0F,$6F,$42,$08       /// MOVQ  MM0, [EDX+8]
      db $0F,$0F,$C2,$B4       /// PFMUL MM0, MM2
      db $0F,$0F,$F8,$9E       /// PFADD MM7, MM0
      db $0F,$6F,$69,$08       /// MOVQ  MM5, [ECX+8]
      db $0F,$0F,$EB,$B4       /// PFMUL MM5, MM3
      db $0F,$0F,$FD,$9E       /// PFADD MM7, MM5
      db $0F,$7F,$7B,$08       /// MOVQ  [EBX+8], MM7

      db $0F,$0E               /// FEMMS
   end;
   end else
{$ENDIF}
  begin

   vr[X]:=(F1 * V1[X]) + (F2 * V2[X]) + (F3 * V3[X]);
   vr[Y]:=(F1 * V1[Y]) + (F2 * V2[Y]) + (F3 * V3[Y]);
   vr[Z]:=(F1 * V1[Z]) + (F2 * V2[Z]) + (F3 * V3[Z]);
   vr[W]:=(F1 * V1[W]) + (F2 * V2[W]) + (F3 * V3[W]);
   end;
end;

{ @routine $4A29D0 VectorDotProduct }
function VectorDotProduct(const A, B: TVector3f): Single;
{$IFDEF CPUX86_64}
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2];
end;
{$ELSE}
asm
       FLD DWORD PTR [eax]
       FMUL DWORD PTR [edx]
       FLD DWORD PTR [eax+4]
       FMUL DWORD PTR [edx+4]
       faddp
       FLD DWORD PTR [eax+8]
       FMUL DWORD PTR [edx+8]
       faddp
end;
{$ENDIF}
{ @end $4A29D0 }

{ @routine $4A29E8 VectorDotProduct4 }
function VectorDotProduct(const A, B: TVector4f): Single; // @identity VectorDotProduct4
{$IFDEF CPUX86_64}
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2] + A[3] * B[3];
end;
{$ELSE}
asm
         FLD DWORD PTR [EAX]
         FMUL DWORD PTR [EDX]
         FLD DWORD PTR [EAX + 4]
         FMUL DWORD PTR [EDX + 4]
         FADDP
         FLD DWORD PTR [EAX + 8]
         FMUL DWORD PTR [EDX + 8]
         FADDP
         FLD DWORD PTR [EAX + 12]
         FMUL DWORD PTR [EDX + 12]
         FADDP

end;
{$ENDIF}
{ @end $4A29E8 }

{ @routine $4A2A08 VectorDotProduct4To3 }
function VectorDotProduct(const A: TVector4f; const B: TVector3f): Single; // @identity VectorDotProduct4To3
{$IFDEF CPUX86_64}
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2];
end;
{$ELSE}
asm
         FLD DWORD PTR [EAX]
         FMUL DWORD PTR [EDX]
         FLD DWORD PTR [EAX + 4]
         FMUL DWORD PTR [EDX + 4]
         FADDP
         FLD DWORD PTR [EAX + 8]
         FMUL DWORD PTR [EDX + 8]
         FADDP

end;
{$ENDIF}
{ @end $4A2A08 }

{ @routine $4A2A20 PointProject3 }
function PointProject(const p, origin, direction: TAffineVector): Single; // @identity PointProject3
{$IFDEF CPUX86_64}
begin
  Result := (p[0] - origin[0]) * direction[0] + (p[1] - origin[1]) * direction[1] + (p[2] - origin[2]) * direction[2];
end;
{$ELSE}
asm
      fld   dword ptr [eax]
      fsub  dword ptr [edx]
      fmul  dword ptr [ecx]
      fld   dword ptr [eax+4]
      fsub  dword ptr [edx+4]
      fmul  dword ptr [ecx+4]
      fadd
      fld   dword ptr [eax+8]
      fsub  dword ptr [edx+8]
      fmul  dword ptr [ecx+8]
      fadd

end;
{$ENDIF}
{ @end $4A2A20 }

{ @routine $4A2A40 PointProject4 }
function PointProject(const p, origin, direction: TVector): Single; // @identity PointProject4
{$IFDEF CPUX86_64}
begin
  Result := (p[0] - origin[0]) * direction[0] + (p[1] - origin[1]) * direction[1] + (p[2] - origin[2]) * direction[2];
end;
{$ELSE}
asm
      fld   dword ptr [eax]
      fsub  dword ptr [edx]
      fmul  dword ptr [ecx]
      fld   dword ptr [eax+4]
      fsub  dword ptr [edx+4]
      fmul  dword ptr [ecx+4]
      fadd
      fld   dword ptr [eax+8]
      fsub  dword ptr [edx+8]
      fmul  dword ptr [ecx+8]
      fadd

end;
{$ENDIF}
{ @end $4A2A40 }

{ @routine $4A2A60 VectorCrossProduct }
function VectorCrossProduct(const A, B: TVector3f): TVector3f;
begin
   Result[X]:=A[Y]*B[Z]-A[Z]*B[Y];
   Result[Y]:=A[Z]*B[X]-A[X]*B[Z];
   Result[Z]:=A[X]*B[Y]-A[Y]*B[X];
end;
{ @end $4A2A60 }

{ @routine $4A2A94 VectorCrossProduct4 }
function VectorCrossProduct(const A, B: TVector4f): TVector4f; // @identity VectorCrossProduct4
begin
   Result[X]:=A[Y]*B[Z]-A[Z]*B[Y];
   Result[Y]:=A[Z]*B[X]-A[X]*B[Z];
   Result[Z]:=A[X]*B[Y]-A[Y]*B[X];
   Result[W]:=0;
end;
{ @end $4A2A94 }

{ @routine $4A2ACC CrossProductTo4 }
procedure VectorCrossProduct(const v1, v2: TVector; var vr: TVector); // @identity CrossProductTo4
{$IFDEF CPUX86_64}
var
  rx, ry, rz: Single;
begin
   rx:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   ry:=v1[Z]*v2[X]-v1[X]*v2[Z];
   rz:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[X]:=rx;
   vr[Y]:=ry;
   vr[Z]:=rz;
   vr[W]:=0;
end;
{$ELSE}
begin
   vr[X]:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   vr[Y]:=v1[Z]*v2[X]-v1[X]*v2[Z];
   vr[Z]:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[W]:=0;
end;
{$ENDIF}
{ @end $4A2ACC }

procedure VectorCrossProduct(const v1, v2 : TAffineVector; var vr : TVector);
{$IFDEF CPUX86_64}
var
  rx, ry, rz: Single;
begin
   rx:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   ry:=v1[Z]*v2[X]-v1[X]*v2[Z];
   rz:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[X]:=rx;
   vr[Y]:=ry;
   vr[Z]:=rz;
   vr[W]:=0;
end;
{$ELSE}
begin
   vr[X]:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   vr[Y]:=v1[Z]*v2[X]-v1[X]*v2[Z];
   vr[Z]:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[W]:=0;
end;
{$ENDIF}

{ @routine $4A2B04 CrossProduct4To3 }
procedure VectorCrossProduct(const v1, v2: TVector; var vr: TAffineVector); // @identity CrossProduct4To3
{$IFDEF CPUX86_64}
var
  rx, ry, rz: Single;
begin
   rx:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   ry:=v1[Z]*v2[X]-v1[X]*v2[Z];
   rz:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[X]:=rx;
   vr[Y]:=ry;
   vr[Z]:=rz;
end;
{$ELSE}
begin
   vr[X]:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   vr[Y]:=v1[Z]*v2[X]-v1[X]*v2[Z];
   vr[Z]:=v1[X]*v2[Y]-v1[Y]*v2[X];
end;
{$ENDIF}
{ @end $4A2B04 }

{ @routine $4A2B38 CrossProductTo3 }
procedure VectorCrossProduct(const v1, v2: TAffineVector; var vr: TAffineVector); // @identity CrossProductTo3
{$IFDEF CPUX86_64}
var
  rx, ry, rz: Single;
begin
   rx:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   ry:=v1[Z]*v2[X]-v1[X]*v2[Z];
   rz:=v1[X]*v2[Y]-v1[Y]*v2[X];
   vr[X]:=rx;
   vr[Y]:=ry;
   vr[Z]:=rz;
end;
{$ELSE}
begin
   vr[X]:=v1[Y]*v2[Z]-v1[Z]*v2[Y];
   vr[Y]:=v1[Z]*v2[X]-v1[X]*v2[Z];
   vr[Z]:=v1[X]*v2[Y]-v1[Y]*v2[X];
end;
{$ENDIF}
{ @end $4A2B38 }

{ @routine $4A2B6C Lerp }
function Lerp(A: Single; B: Single; T: Single): Single;
begin
  Result := (B - A) * T + A;
end;
{ @end $4A2B6C }

{ @routine $4A2B88 AngleLerp }
function AngleLerp(A, B, T: Single): Single;
var
  Delta: Single;
begin
  Delta := B - A;
  if Delta > Pi then Delta := -Delta - c2PI
  else if Delta < -Pi then Delta := Delta + c2PI;
  Result := Delta * T + A;
end;
{ @end $4A2B88 }

function DistanceBetweenAngles(angle1, angle2 : Single) : Single;
begin
   angle1:=NormalizeAngle(angle1);
   angle2:=NormalizeAngle(angle2);
   Result:=Abs(angle2-angle1);
   if Result>PI then
      Result:=c2PI-Result;
end;

function TexPointLerp(const t1, t2 : TTexPoint; t : Single) : TTexPoint;
begin
   Result.S:=t1.S+(t2.S-t1.S)*t;
   Result.T:=t1.T+(t2.T-t1.T)*t;
end;

{ @routine $4A2C00 VectorLerp }
function VectorLerp(const A, B: TAffineVector; T: Single): TAffineVector;
begin
  Result[0] := A[0] + (B[0] - A[0]) * T;
  Result[1] := A[1] + (B[1] - A[1]) * T;
  Result[2] := A[2] + (B[2] - A[2]) * T;
end;
{ @end $4A2C00 }

function MatrixLerp(const A, B: TMatrix; T: Single): TMatrix;
begin
  Result[0][0] := A[0][0] + (B[0][0] - A[0][0]) * T;
  Result[1][0] := A[1][0] + (B[1][0] - A[1][0]) * T;
  Result[2][0] := A[2][0] + (B[2][0] - A[2][0]) * T;
  Result[3][0] := A[3][0] + (B[3][0] - A[3][0]) * T;
  Result[0][1] := A[0][1] + (B[0][1] - A[0][1]) * T;
  Result[1][1] := A[1][1] + (B[1][1] - A[1][1]) * T;
  Result[2][1] := A[2][1] + (B[2][1] - A[2][1]) * T;
  Result[3][1] := A[3][1] + (B[3][1] - A[3][1]) * T;
  Result[0][2] := A[0][2] + (B[0][2] - A[0][2]) * T;
  Result[1][2] := A[1][2] + (B[1][2] - A[1][2]) * T;
  Result[2][2] := A[2][2] + (B[2][2] - A[2][2]) * T;
  Result[3][2] := A[3][2] + (B[3][2] - A[3][2]) * T;
  Result[0][3] := A[0][3] + (B[0][3] - A[0][3]) * T;
  Result[1][3] := A[1][3] + (B[1][3] - A[1][3]) * T;
  Result[2][3] := A[2][3] + (B[2][3] - A[2][3]) * T;
  Result[3][3] := A[3][3] + (B[3][3] - A[3][3]) * T;
end;

{ @routine $4A2C34 MatrixLerp }
procedure MatrixLerp(const A, B: TMatrix; T: Single; var Dest: TMatrix);
begin
  Dest[0][0] := A[0][0] + (B[0][0] - A[0][0]) * T;
  Dest[1][0] := A[1][0] + (B[1][0] - A[1][0]) * T;
  Dest[2][0] := A[2][0] + (B[2][0] - A[2][0]) * T;
  Dest[3][0] := A[3][0] + (B[3][0] - A[3][0]) * T;
  Dest[0][1] := A[0][1] + (B[0][1] - A[0][1]) * T;
  Dest[1][1] := A[1][1] + (B[1][1] - A[1][1]) * T;
  Dest[2][1] := A[2][1] + (B[2][1] - A[2][1]) * T;
  Dest[3][1] := A[3][1] + (B[3][1] - A[3][1]) * T;
  Dest[0][2] := A[0][2] + (B[0][2] - A[0][2]) * T;
  Dest[1][2] := A[1][2] + (B[1][2] - A[1][2]) * T;
  Dest[2][2] := A[2][2] + (B[2][2] - A[2][2]) * T;
  Dest[3][2] := A[3][2] + (B[3][2] - A[3][2]) * T;
  Dest[0][3] := A[0][3] + (B[0][3] - A[0][3]) * T;
  Dest[1][3] := A[1][3] + (B[1][3] - A[1][3]) * T;
  Dest[2][3] := A[2][3] + (B[2][3] - A[2][3]) * T;
  Dest[3][3] := A[3][3] + (B[3][3] - A[3][3]) * T;
end;
{ @end $4A2C34 }

{ @routine $4A2D38 VectorLerpTo3 }
procedure VectorLerp(const A, B: TAffineVector; T: Single; var Dest: TAffineVector); // @identity VectorLerpTo3
{$IFDEF CPUX86_64}
begin
  Dest[0] := A[0] + (B[0] - A[0]) * T;
  Dest[1] := A[1] + (B[1] - A[1]) * T;
  Dest[2] := A[2] + (B[2] - A[2]) * T;
end;
{$ELSE}
var
  Factor: PSingle;
begin
  Factor := @T;
  if vSIMD = 1 then begin
    asm
      movd mm7, [ebx]
      movq mm0, [eax]
      movq mm1, [edx]
      punpckldq mm7, mm7
      pfsub mm1, mm0
      movd mm2, [eax + 8]
      pfmul mm1, mm7
      pfadd mm0, mm1
      movq mm3, [edx + 8]
      pfsub mm3, mm2
      pfmul mm3, mm7
      movq [ecx], mm0
      pfadd mm2, mm3
      movd [ecx + 8], mm2
      femms
    end;
  end else
  begin
    Dest[0] := A[0] + (B[0] - A[0]) * Factor^;
    Dest[1] := A[1] + (B[1] - A[1]) * Factor^;
    Dest[2] := A[2] + (B[2] - A[2]) * Factor^;
  end;
end;
{$ENDIF}
{ @end $4A2D38 }

{ @routine $4A2DB0 VectorLerp4 }
function VectorLerp(const A, B: TVector; T: Single): TVector; // @identity VectorLerp4
{$IFDEF CPUX86_64}
begin
  Result[0] := A[0] + (B[0] - A[0]) * T;
  Result[1] := A[1] + (B[1] - A[1]) * T;
  Result[2] := A[2] + (B[2] - A[2]) * T;
  Result[3] := A[3] + (B[3] - A[3]) * T;
end;
{$ELSE}
var
  Factor: PSingle;
begin
  Factor := @T;
  Result[0] := A[0] + (B[0] - A[0]) * Factor^;
  Result[1] := A[1] + (B[1] - A[1]) * Factor^;
  Result[2] := A[2] + (B[2] - A[2]) * Factor^;
  Result[3] := A[3] + (B[3] - A[3]) * Factor^;
end;
{$ENDIF}
{ @end $4A2DB0 }

{ @routine $4A2DF4 VectorLerpTo4 }
procedure VectorLerp(const A, B: TVector; T: Single; var Dest: TVector); // @identity VectorLerpTo4
{$IFDEF CPUX86_64}
begin
  Dest[0] := A[0] + (B[0] - A[0]) * T;
  Dest[1] := A[1] + (B[1] - A[1]) * T;
  Dest[2] := A[2] + (B[2] - A[2]) * T;
  Dest[3] := A[3] + (B[3] - A[3]) * T;
end;
{$ELSE}
var
  Factor: PSingle;
begin
  Factor := @T;
  if vSIMD = 1 then begin
    asm
      movd mm7, [ebx]
      movq mm0, [eax]
      movq mm1, [edx]
      punpckldq mm7, mm7
      pfsub mm1, mm0
      pfmul mm1, mm7
      movq mm2, [eax + 8]
      movq mm3, [edx + 8]
      pfadd mm0, mm1
      pfsub mm3, mm2
      pfmul mm3, mm7
      movq [ecx], mm0
      pfadd mm2, mm3
      movq [ecx + 8], mm2
      femms
    end;
  end else
  begin
    Dest[0] := A[0] + (B[0] - A[0]) * Factor^;
    Dest[1] := A[1] + (B[1] - A[1]) * Factor^;
    Dest[2] := A[2] + (B[2] - A[2]) * Factor^;
    Dest[3] := A[3] + (B[3] - A[3]) * Factor^;
  end;
end;
{$ENDIF}
{ @end $4A2DF4 }

{ @routine $4A2E78 VectorAngleLerp }
function VectorAngleLerp(const A, B: TAffineVector; T: Single): TAffineVector;
var
  Q1, Q2, QR: TQuaternion;
  M: TMatrix;
  Tran: TTransformations;
begin
  if VectorEquals(A, B) then Result := A
  else
  begin
    Q1 := QuaternionFromEuler(RadToDeg(A[0]), RadToDeg(A[1]), RadToDeg(A[2]), eulZYX);
    Q2 := QuaternionFromEuler(RadToDeg(B[0]), RadToDeg(B[1]), RadToDeg(B[2]), eulZYX);
    QR := QuaternionSlerp(Q1, Q2, T);
    M := QuaternionToMatrix(QR);
    MatrixDecompose(M, Tran);
    Result[0] := Tran[ttRotateX];
    Result[1] := Tran[ttRotateY];
    Result[2] := Tran[ttRotateZ];
  end;
end;
{ @end $4A2E78 }

function VectorAngleCombine(const v1, v2 : TAffineVector; f : Single) : TAffineVector;
begin
   Result:=VectorCombine(v1, v2, 1, f);
end;

{ @routine $4A2F68 VectorArrayLerp4_3DNow }
procedure VectorArrayLerp_3DNow(const src1, src2: PVectorArray; t: Single; n: Integer; dest: PVectorArray); stdcall; // @identity VectorArrayLerp4_3DNow
{$IFDEF CPUX86_64}
var
  I: Integer;
  P1, P2, PD: PVector;
begin
  if n <= 0 then Exit;
  P1 := @src1^[0];
  P2 := @src2^[0];
  PD := @dest^[0];
  for I := 0 to n - 1 do begin
    PD^[0] := P1^[0] + (P2^[0] - P1^[0]) * t;
    PD^[1] := P1^[1] + (P2^[1] - P1^[1]) * t;
    PD^[2] := P1^[2] + (P2^[2] - P1^[2]) * t;
    PD^[3] := P1^[3] + (P2^[3] - P1^[3]) * t;
    Inc(P1);
    Inc(P2);
    Inc(PD);
  end;
end;
{$ELSE}
var
   pt : ^Single;
begin
   pt:=@t;
   asm
      push ebx
      push edi

      mov   eax, src1
      mov   edx, src2
      mov   ecx, n
      mov   ebx, dest
      mov   edi, pt

      femms

      movd     mm7, [edi]
      punpckldq mm7, mm7

@@Loop:
      movq     mm0, [eax]
      movq     mm2, [eax+8]
      movq     mm1, mm0
      movq     mm3, mm2
      pfsubr   mm0, [edx]
      pfsubr   mm2, [edx+8]
      prefetchw [ebx+32]
      pfmul    mm0, mm7
      pfmul    mm2, mm7
      add   eax, 16
      add   edx, 16
      prefetch [eax+32]
      pfadd    mm0, mm1
      pfadd    mm2, mm3
      prefetch [edx+32]
      movq     [ebx], mm0
      movq     [ebx+8], mm2

      add   ebx, 16

      dec   ecx
      jnz @@Loop

      femms

      pop edi
      pop ebx
   end;
end;
{$ENDIF}
{ @end $4A2F68 }

{ @routine $4A2FDC VectorArrayLerp }
procedure VectorArrayLerp(const src1, src2: PVectorArray; t: Single; n: Integer; dest: PVectorArray);
var
   i : Integer;
{$IFDEF CPUX86_64}
   P1, P2, PD: PVector;
begin
   if n <= 0 then Exit;
   P1 := @src1^[0];
   P2 := @src2^[0];
   PD := @dest^[0];
   for i:=0 to n-1 do begin
      PD^[0]:=P1^[0]+(P2^[0]-P1^[0])*t;
      PD^[1]:=P1^[1]+(P2^[1]-P1^[1])*t;
      PD^[2]:=P1^[2]+(P2^[2]-P1^[2])*t;
      PD^[3]:=P1^[3]+(P2^[3]-P1^[3])*t;
      Inc(P1);
      Inc(P2);
      Inc(PD);
   end;
end;
{$ELSE}
begin

   if vSIMD=1 then
      VectorArrayLerp_3DNow(src1, src2, t, n, dest)
   else  begin
      for i:=0 to n-1 do begin
         dest^[i][0]:=src1^[i][0]+(src2^[i][0]-src1^[i][0])*t;
         dest^[i][1]:=src1^[i][1]+(src2^[i][1]-src1^[i][1])*t;
         dest^[i][2]:=src1^[i][2]+(src2^[i][2]-src1^[i][2])*t;
         dest^[i][3]:=src1^[i][3]+(src2^[i][3]-src1^[i][3])*t;
      end;
   end;
end;
{$ENDIF}
{ @end $4A2FDC }

{ @routine $4A3084 VectorArrayLerp3_3DNow }
procedure VectorArrayLerp_3DNow(const src1, src2: PAffineVectorArray; t: Single; n: Integer; dest: PAffineVectorArray); stdcall; // @identity VectorArrayLerp3_3DNow
{$IFDEF CPUX86_64}
var
  I: Integer;
  P1, P2, PD: PAffineVector;
begin
  if n <= 0 then Exit;
  P1 := @src1^[0];
  P2 := @src2^[0];
  PD := @dest^[0];
  for I := 0 to n - 1 do begin
    PD^[0] := P1^[0] + (P2^[0] - P1^[0]) * t;
    PD^[1] := P1^[1] + (P2^[1] - P1^[1]) * t;
    PD^[2] := P1^[2] + (P2^[2] - P1^[2]) * t;
    Inc(P1);
    Inc(P2);
    Inc(PD);
  end;
end;
{$ELSE}
var
  pt: ^Single;
begin
  pt := @t;
  asm
    push ebx
    push edi
    mov eax, src1
    mov edx, src2
    mov ecx, n
    shr ecx, 1
    mov ebx, dest
    mov edi, pt
    femms
    movd mm7, [edi]
    punpckldq mm7, mm7
@@Loop:
    movq mm0, [eax]
    movq mm2, [eax+8]
    movq mm4, [eax+16]
    movq mm1, mm0
    movq mm3, mm2
    movq mm5, mm4
    pfsubr mm0, [edx]
    pfsubr mm2, [edx+8]
    pfsubr mm4, [edx+16]
    prefetchw [ebx+64]
    pfmul mm0, mm7
    pfmul mm2, mm7
    pfmul mm4, mm7
    prefetch [eax+64]
    add eax, 24
    add edx, 24
    pfadd mm0, mm1
    pfadd mm2, mm3
    pfadd mm4, mm5
    prefetch [edx+64]
    movq [ebx], mm0
    movq [ebx+8], mm2
    movq [ebx+16], mm4
    add ebx, 24
    dec ecx
    jnz @@Loop
    femms
    pop edi
    pop ebx
  end;
  if n and 1 = 1 then VectorLerp(src1^[n-1], src2^[n-1], t, dest^[n-1]);
end;
{$ENDIF}
{ @end $4A3084 }

{ @routine $4A3140 VectorArrayLerp3 }
procedure VectorArrayLerp(const src1, src2: PAffineVectorArray; t: Single; n: Integer; dest: PAffineVectorArray); // @identity VectorArrayLerp3
var
   i : Integer;
{$IFDEF CPUX86_64}
   P1, P2, PD: PAffineVector;
begin
   if n <= 0 then Exit;
   P1 := @src1^[0];
   P2 := @src2^[0];
   PD := @dest^[0];
   for i:=0 to n-1 do begin
      PD^[0]:=P1^[0]+(P2^[0]-P1^[0])*t;
      PD^[1]:=P1^[1]+(P2^[1]-P1^[1])*t;
      PD^[2]:=P1^[2]+(P2^[2]-P1^[2])*t;
      Inc(P1);
      Inc(P2);
      Inc(PD);
   end;
end;
{$ELSE}
begin

   if vSIMD=1 then
      VectorArrayLerp_3DNow(src1, src2, t, n, dest)
   else  begin
      for i:=0 to n-1 do begin
         dest^[i][0]:=src1^[i][0]+(src2^[i][0]-src1^[i][0])*t;
         dest^[i][1]:=src1^[i][1]+(src2^[i][1]-src1^[i][1])*t;
         dest^[i][2]:=src1^[i][2]+(src2^[i][2]-src1^[i][2])*t;
      end;
   end;
end;
{$ENDIF}
{ @end $4A3140 }

function VectorLength(const V : array of Single) : Single;
// EAX contains address of V
// EDX contains the highest index of V
// the result is returned in ST(0)

{$IFDEF CPUX86_64}
var
  I: Integer;
  Sum: Single;
begin
  Sum := 0;
  for I := 0 to High(V) do
    Sum := Sum + V[I] * V[I];
  Result := System.Sqrt(Sum);
end;
{$ELSE}
asm
         FLDZ                           // initialize sum
@@Loop:
         FLD  DWORD PTR [EAX  +  4 * EDX] // load a component
         FMUL ST, ST
         FADDP
         SUB  EDX, 1
         JNL  @@Loop
         FSQRT

end;
{$ENDIF}

{ @routine $4A31C8 VectorLengthXZ }
function VectorLength(X, Z: Single): Single; // @identity VectorLengthXZ
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(X * X + Z * Z);
end;
{$ELSE}
asm
         FLD X
         FMUL ST, ST
         FLD Z
         FMUL ST, ST
         FADD
         FSQRT

end;
{$ENDIF}
{ @end $4A31C8 }

{ @routine $4A31E0 VectorLengthXYZ }
function VectorLength(X, Y, Z: Single): Single; // @identity VectorLengthXYZ
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(X * X + Y * Y + Z * Z);
end;
{$ELSE}
asm
         FLD X
         FMUL ST, ST
         FLD Y
         FMUL ST, ST
         FADD
         FLD Z
         FMUL ST, ST
         FADD
         FSQRT

end;
{$ENDIF}
{ @end $4A31E0 }

{ @routine $4A31FC VectorLength }
function VectorLength(const V: TVector3f): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
end;
{$ELSE}
asm
       FLD  DWORD PTR [EAX]
       FMUL ST, ST
       FLD  DWORD PTR [EAX+4]
       FMUL ST, ST
       FADDP
       FLD  DWORD PTR [EAX+8]
       FMUL ST, ST
       FADDP
       FSQRT

end;
{$ENDIF}
{ @end $4A31FC }

{ @routine $4A3214 HorizontalVectorLength }
function VectorLengthXZ(const V: TAffineVector): Single; // @identity HorizontalVectorLength
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(V[0] * V[0] + V[2] * V[2]);
end;
{$ELSE}
asm
  FLD DWORD PTR [EAX]
  FMUL ST, ST
  FLD DWORD PTR [EAX+8]
  FMUL ST, ST
  FADDP
  FSQRT
end;
{$ENDIF}
{ @end $4A3214 }

{ @routine $4A3224 VectorLength4 }
function VectorLength(const V: TVector4f): Single; // @identity VectorLength4
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
end;
{$ELSE}
asm
       FLD  DWORD PTR [EAX]
       FMUL ST, ST
       FLD  DWORD PTR [EAX+4]
       FMUL ST, ST
       FADDP
       FLD  DWORD PTR [EAX+8]
       FMUL ST, ST
       FADDP
       FSQRT

end;
{$ENDIF}
{ @end $4A3224 }

function VectorLengthXZ(const V: TVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(V[0] * V[0] + V[2] * V[2]);
end;
{$ELSE}
asm
  FLD DWORD PTR [EAX]
  FMUL ST, ST
  FLD DWORD PTR [EAX + 8]
  FMUL ST, ST
  FADDP
  FSQRT
end;
{$ENDIF}

{ @routine $4A323C VectorNormXZ }
function VectorNorm(X, Z: Single): Single; // @identity VectorNormXZ
begin
   Result:=Sqr(X)+Sqr(Z);
end;
{ @end $4A323C }

{ @routine $4A3264 VectorNorm }
function VectorNorm(const V: TAffineVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := V[0] * V[0] + V[1] * V[1] + V[2] * V[2];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX];
      FMUL ST, ST
      FLD DWORD PTR [EAX+4];
      FMUL ST, ST
      FADD
      FLD DWORD PTR [EAX+8];
      FMUL ST, ST
      FADD

end;
{$ENDIF}
{ @end $4A3264 }

function VectorNormXZ(const V: TAffineVector): Single; // @identity AffineVectorNormXZ
begin
  Result := Sqr(V[0]) + Sqr(V[2]);
end;

{ @routine $4A3278 VectorNorm4 }
function VectorNorm(const v: TVector): Single; // @identity VectorNorm4
{$IFDEF CPUX86_64}
begin
  Result := v[0] * v[0] + v[1] * v[1] + v[2] * v[2];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX];
      FMUL ST, ST
      FLD DWORD PTR [EAX+4];
      FMUL ST, ST
      FADD
      FLD DWORD PTR [EAX+8];
      FMUL ST, ST
      FADD

end;
{$ENDIF}
{ @end $4A3278 }

function VectorNormXZ(const V: TVector): Single; // @identity HmgVectorNormXZ
begin
  Result := Sqr(V[0]) + Sqr(V[2]);
end;

function VectorNorm(var V: array of Single): Single;
// EAX contains address of V
// EDX contains highest index in V
// result is passed in ST(0)

{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to High(V) do
    Result := Result + V[I] * V[I];
end;
{$ELSE}
asm
      FLDZ                           // initialize sum
@@Loop:
      FLD  DWORD PTR [EAX + 4 * EDX] // load a component
      FMUL ST, ST                    // make square
      FADDP                          // add previous calculated sum
      SUB  EDX, 1
      JNL  @@Loop

end;
{$ENDIF}

{ @routine $4A328C NormalizeVector }
procedure NormalizeVector(var V: TVector3f);
{$IFDEF CPUX86_64}
var
  InvLen: Single;
begin
  InvLen := 1.0 / System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  V[0] := V[0] * InvLen;
  V[1] := V[1] * InvLen;
  V[2] := V[2] * InvLen;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      movq        mm0,[eax]
      movd        mm1,[eax+8]
      movq        mm4,mm0
      movq        mm3,mm1
      pfmul       mm0,mm0
      pfmul       mm1,mm1
      pfacc       mm0,mm0
      pfadd       mm0,mm1
      pfrsqrt     mm1,mm0
      movq        mm2,mm1

      pfmul       mm1,mm1
      pfrsqit1    mm1,mm0
      pfrcpit2    mm1,mm2
      punpckldq   mm1,mm1
      pfmul       mm3,mm1
      pfmul       mm4,mm1
      movd        [eax+8],mm3
      movq        [eax],mm4
@@norm_end:
      femms
      ret

@@FPU:
      FLD  DWORD PTR [EAX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FMUL ST, ST
      FADD
      FSQRT
      FLD1
      FDIVR
      FLD  ST
      FMUL DWORD PTR [EAX]
      FSTP DWORD PTR [EAX]
      FLD  ST
      FMUL DWORD PTR [EAX+4]
      FSTP DWORD PTR [EAX+4]
      FMUL DWORD PTR [EAX+8]
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A328C }

{ @routine $4A3308 VectorNormalize }
function VectorNormalize(const V: TVector3f): TVector3f;
{$IFDEF CPUX86_64}
var
  InvLen: Single;
begin
  InvLen := 1.0 / System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  Result[0] := V[0] * InvLen;
  Result[1] := V[1] * InvLen;
  Result[2] := V[2] * InvLen;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      movq        mm0,[eax]
      movd        mm1,[eax+8]
      movq        mm4,mm0
      movq        mm3,mm1
      pfmul       mm0,mm0
      pfmul       mm1,mm1
      pfacc       mm0,mm0
      pfadd       mm0,mm1
      pfrsqrt     mm1,mm0
      movq        mm2,mm1

      pfmul       mm1,mm1
      pfrsqit1    mm1,mm0
      pfrcpit2    mm1,mm2
      punpckldq   mm1,mm1
      pfmul       mm3,mm1
      pfmul       mm4,mm1
      movd        [edx+8],mm3
      movq        [edx],mm4
@@norm_end:
      femms
      ret

@@FPU:
      FLD  DWORD PTR [EAX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FMUL ST, ST
      FADD
      FSQRT
      FLD1
      FDIVR
      FLD  ST
      FMUL DWORD PTR [EAX]
      FSTP DWORD PTR [EDX]
      FLD  ST
      FMUL DWORD PTR [EAX+4]
      FSTP DWORD PTR [EDX+4]
      FMUL DWORD PTR [EAX+8]
      FSTP DWORD PTR [EDX+8]

end;
{$ENDIF}
{ @end $4A3308 }

{ @routine $4A3384 NormalizeVectorArray }
procedure NormalizeVectorArray(list: PAffineVectorArray; n: Integer);
{$IFDEF CPUX86_64}
var
  I: Integer;
  P: PAffineVector;
  VX, VY, VZ, InvLen: Single;
begin
  if n <= 0 then Exit;
  P := @list^[0];
  for I := 0 to n - 1 do begin
    VX := P^[0];
    VY := P^[1];
    VZ := P^[2];
    InvLen := 1.0 / System.Sqrt(VX * VX + VY * VY + VZ * VZ);
    P^[0] := VX * InvLen;
    P^[1] := VY * InvLen;
    P^[2] := VZ * InvLen;
    Inc(P);
  end;
end;
{$ELSE}
asm
      OR    EDX, EDX
      JZ    @@End
      test vSIMD, 1
      jz @@FPULoop
@@3DNowLoop:
      movq        mm0,[eax]
      movd        mm1,[eax+8]
      movq        mm4,mm0
      movq        mm3,mm1
      pfmul       mm0,mm0
      pfmul       mm1,mm1
      pfacc       mm0,mm0
      pfadd       mm0,mm1
      pfrsqrt     mm1,mm0
      movq        mm2,mm1

      pfmul       mm1,mm1
      pfrsqit1    mm1,mm0
      pfrcpit2    mm1,mm2
      punpckldq   mm1,mm1
      pfmul       mm3,mm1
      pfmul       mm4,mm1
      movd        [eax+8],mm3
      movq        [eax],mm4
@@norm_end:
      femms
      add   eax, 12
      PREFETCH    [EAX+96]
      dec   edx
      jnz   @@3DNowLOOP
      ret

@@FPULoop:
      FLD   DWORD PTR [EAX]
      FMUL  ST, ST
      FLD   DWORD PTR [EAX+4]
      FMUL  ST, ST
      FADD
      FLD   DWORD PTR [EAX+8]
      FMUL  ST, ST
      FADD
      FSQRT
      FLD1
      FDIVR
      FLD   ST
      FMUL  DWORD PTR [EAX]
      FSTP  DWORD PTR [EAX]
      FLD   ST
      FMUL  DWORD PTR [EAX+4]
      FSTP  DWORD PTR [EAX+4]
      FMUL  DWORD PTR [EAX+8]
      FSTP  DWORD PTR [EAX+8]
      ADD   EAX, 12
      DEC   EDX
      JNZ   @@FPULOOP
@@End:

end;
{$ENDIF}
{ @end $4A3384 }

{ @routine $4A3418 NormalizeVector4 }
procedure NormalizeVector(var V: TVector4f); // @identity NormalizeVector4
{$IFDEF CPUX86_64}
var
  InvLen: Single;
begin
  InvLen := 1.0 / System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  V[0] := V[0] * InvLen;
  V[1] := V[1] * InvLen;
  V[2] := V[2] * InvLen;
  V[3] := 0;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      movq        mm0,[eax]
      movd        mm1,[eax+8]
      movq        mm4,mm0
      movq        mm3,mm1
      pfmul       mm0,mm0
      pfmul       mm1,mm1
      pfacc       mm0,mm0
      pfadd       mm0,mm1
      pfrsqrt     mm1,mm0
      movq        mm2,mm1

      pfmul       mm1,mm1
      pfrsqit1    mm1,mm0
      pfrcpit2    mm1,mm2
      punpckldq   mm1,mm1
      pfmul       mm3,mm1
      pfmul       mm4,mm1
      movd        [eax+8],mm3
      movq        [eax],mm4
@@norm_end:
      femms
      xor   edx, edx
      mov   [eax+12], edx
      ret

@@FPU:
      FLD  DWORD PTR [EAX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FMUL ST, ST
      FADD
      FSQRT
      FLD1
      FDIVR
      FLD  ST
      FMUL DWORD PTR [EAX]
      FSTP DWORD PTR [EAX]
      FLD  ST
      FMUL DWORD PTR [EAX+4]
      FSTP DWORD PTR [EAX+4]
      FMUL DWORD PTR [EAX+8]
      FSTP DWORD PTR [EAX+8]
      xor   edx, edx
      mov   [eax+12], edx

end;
{$ENDIF}
{ @end $4A3418 }

{ @routine $4A34A0 NormalizeVectorResult4 }
function VectorNormalize(const V: TVector4f): TVector4f; // @identity NormalizeVectorResult4
{$IFDEF CPUX86_64}
var
  InvLen: Single;
begin
  InvLen := 1.0 / System.Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  Result[0] := V[0] * InvLen;
  Result[1] := V[1] * InvLen;
  Result[2] := V[2] * InvLen;
  Result[3] := 0;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      movq        mm0,[eax]
      movd        mm1,[eax+8]
      movq        mm4,mm0
      movq        mm3,mm1
      pfmul       mm0,mm0
      pfmul       mm1,mm1
      pfacc       mm0,mm0
      pfadd       mm0,mm1
      pfrsqrt     mm1,mm0
      movq        mm2,mm1

      pfmul       mm1,mm1
      pfrsqit1    mm1,mm0
      pfrcpit2    mm1,mm2
      punpckldq   mm1,mm1
      pfmul       mm3,mm1
      pfmul       mm4,mm1
      movd        [edx+8],mm3
      movq        [edx],mm4
@@norm_end:
      femms
      xor   eax, eax
      mov   [edx+12], eax
      ret

@@FPU:
      FLD  DWORD PTR [EAX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FMUL ST, ST
      FADD
      FSQRT
      FLD1
      FDIVR
      FLD  ST
      FMUL DWORD PTR [EAX]
      FSTP DWORD PTR [EDX]
      FLD  ST
      FMUL DWORD PTR [EAX+4]
      FSTP DWORD PTR [EDX+4]
      FMUL DWORD PTR [EAX+8]
      FSTP DWORD PTR [EDX+8]
      xor   eax, eax
      mov   [edx+12], eax

end;
{$ENDIF}
{ @end $4A34A0 }

{ @routine $4A3528 VectorAngleCosine }
function VectorAngleCosine(const A, B: TVector3f): Single;
{$IFDEF CPUX86_64}
var
  AX, AY, AZ, BX, BY, BZ: Double;
begin
  AX := A[0]; AY := A[1]; AZ := A[2];
  BX := B[0]; BY := B[1]; BZ := B[2];
  Result := (AX * BX + AY * BY + AZ * BZ) /
    System.Sqrt((AX * AX + AY * AY + AZ * AZ) *
                (BX * BX + BY * BY + BZ * BZ));
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]           // A[0]
      FLD ST                        // double A[0]
      FMUL ST, ST                   // A[0]^2 (prep. for divisor)
      FLD DWORD PTR [EDX]           // B[0]
      FMUL ST(2), ST                // ST(2):=A[0] * B[0]
      FMUL ST, ST                   // B[0]^2 (prep. for divisor)
      FLD DWORD PTR [EAX + 4]       // A[1]
      FLD ST                        // double A[1]
      FMUL ST, ST                   // ST(0):=A[1]^2
      FADDP ST(3), ST               // ST(2):=A[0]^2 + A[1] *  * 2
      FLD DWORD PTR [EDX + 4]       // B[1]
      FMUL ST(1), ST                // ST(1):=A[1] * B[1]
      FMUL ST, ST                   // ST(0):=B[1]^2
      FADDP ST(2), ST               // ST(1):=B[0]^2 + B[1]^2
      FADDP ST(3), ST               // ST(2):=A[0] * B[0] + A[1] * B[1]
      FLD DWORD PTR [EAX + 8]       // load B[1]
      FLD ST                        // same calcs go here
      FMUL ST, ST                   // (compare above)
      FADDP ST(3), ST
      FLD DWORD PTR [EDX + 8]
      FMUL ST(1), ST
      FMUL ST, ST
      FADDP ST(2), ST
      FADDP ST(3), ST
      FMULP                         // ST(0):=(A[0]^2 + A[1]^2 + A[2]) *

      FSQRT                         // sqrt(ST(0))
      FDIVP                         // ST(0):=Result:=ST(1) / ST(0)

end;
{$ENDIF}
{ @end $4A3528 }

{ @routine $4A3564 VectorNegate }
function VectorNegate(const V: TVector3f): TVector3f;
{$IFDEF CPUX86_64}
begin
  Result[0] := -V[0];
  Result[1] := -V[1];
  Result[2] := -V[2];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FCHS
      FSTP DWORD PTR [EDX]
      FLD DWORD PTR [EAX+4]
      FCHS
      FSTP DWORD PTR [EDX+4]
      FLD DWORD PTR [EAX+8]
      FCHS
      FSTP DWORD PTR [EDX+8]

end;
{$ENDIF}
{ @end $4A3564 }

{ @routine $4A357C VectorNegate4 }
function VectorNegate(const v: TVector): TVector; // @identity VectorNegate4
{$IFDEF CPUX86_64}
begin
  Result[0] := -v[0];
  Result[1] := -v[1];
  Result[2] := -v[2];
  Result[3] := -v[3];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FCHS
      FSTP DWORD PTR [EDX]
      FLD DWORD PTR [EAX+4]
      FCHS
      FSTP DWORD PTR [EDX+4]
      FLD DWORD PTR [EAX+8]
      FCHS
      FSTP DWORD PTR [EDX+8]
      FLD DWORD PTR [EAX+12]
      FCHS
      FSTP DWORD PTR [EDX+12]

end;
{$ENDIF}
{ @end $4A357C }

{ @routine $4A359C NegateVector }
procedure NegateVector(var v: TAffineVector);
{$IFDEF CPUX86_64}
begin
  v[0] := -v[0];
  v[1] := -v[1];
  v[2] := -v[2];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FCHS
      FSTP DWORD PTR [EAX]
      FLD DWORD PTR [EAX+4]
      FCHS
      FSTP DWORD PTR [EAX+4]
      FLD DWORD PTR [EAX+8]
      FCHS
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A359C }

{ @routine $4A35B4 NegateVector4 }
procedure NegateVector(var v: TVector); // @identity NegateVector4
{$IFDEF CPUX86_64}
begin
  v[0] := -v[0];
  v[1] := -v[1];
  v[2] := -v[2];
  v[3] := -v[3];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FCHS
      FSTP DWORD PTR [EAX]
      FLD DWORD PTR [EAX+4]
      FCHS
      FSTP DWORD PTR [EAX+4]
      FLD DWORD PTR [EAX+8]
      FCHS
      FSTP DWORD PTR [EAX+8]
      FLD DWORD PTR [EAX+12]
      FCHS
      FSTP DWORD PTR [EAX+12]

end;
{$ENDIF}
{ @end $4A35B4 }

procedure NegateVector(var V : array of Single);
// EAX contains address of V
// EDX contains highest index in V

{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to High(V) do
    V[I] := -V[I];
end;
{$ELSE}
asm
@@Loop:
      FLD DWORD PTR [EAX + 4 * EDX]
      FCHS
      WAIT
      FSTP DWORD PTR [EAX + 4 * EDX]
      DEC EDX
      JNS @@Loop

end;
{$ENDIF}

{ @routine $4A35D4 ScaleVector }
procedure ScaleVector(var V: TVector3f; Factor: Single);
{$IFDEF CPUX86_64}
begin
  V[0] := V[0] * Factor;
  V[1] := V[1] * Factor;
  V[2] := V[2] * Factor;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EAX+8]

end;
{$ENDIF}
{ @end $4A35D4 }

{ @routine $4A35F4 ScaleVector4 }
procedure ScaleVector(var V: TVector4f; Scale: Single); // @identity ScaleVector4
{$IFDEF CPUX86_64}
begin
  V[0] := V[0] * Scale;
  V[1] := V[1] * Scale;
  V[2] := V[2] * Scale;
  V[3] := V[3] * Scale;
end;
{$ELSE}
asm
      test     vSIMD, 1
      jz @@FPU

@@3DNow:      // 121824

      movd        mm1, [ebp+8]
      punpckldq   mm1, mm1

      movq        mm0, [eax]
      movq        mm2, [eax+8]
      pfmul       mm0, mm1
      pfmul       mm2, mm1
      movq        [eax], mm0
      movq        [eax+8], mm2

      femms

      pop   ebp
      ret   $04

@@FPU:        // 155843
      FLD  DWORD PTR [EBP+8]

      FLD  DWORD PTR [EAX]
      FMUL ST, ST(1)
      FSTP DWORD PTR [EAX]
      FLD  DWORD PTR [EAX+4]
      FMUL ST, ST(1)
      FSTP DWORD PTR [EAX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL ST, ST(1)
      FSTP DWORD PTR [EAX+8]
      FLD  DWORD PTR [EAX+12]
      FMULP
      FSTP DWORD PTR [EAX+12]

end;
{$ENDIF}
{ @end $4A35F4 }

{ @routine $4A3648 MultiplyVectorComponents3 }
procedure ScaleVector(var v: TAffineVector; const factor: TAffineVector); // @identity MultiplyVectorComponents3
begin
   v[0]:=v[0]*factor[0];
   v[1]:=v[1]*factor[1];
   v[2]:=v[2]*factor[2];
end;
{ @end $4A3648 }

{ @routine $4A3664 MultiplyVectorComponents4 }
procedure ScaleVector(var v: TVector; const factor: TVector); // @identity MultiplyVectorComponents4
begin
   v[0]:=v[0]*factor[0];
   v[1]:=v[1]*factor[1];
   v[2]:=v[2]*factor[2];
   v[3]:=v[3]*factor[3];
end;
{ @end $4A3664 }

procedure ScaleVector(var V: TAffineVector; const Factor: TVector);
begin
  V[0] := V[0] * Factor[0];
  V[1] := V[1] * Factor[1];
  V[2] := V[2] * Factor[2];
end;

{ @routine $4A368C VectorScale }
function VectorScale(const V: TVector3f; Scale: Single): TVector3f;
{$IFDEF CPUX86_64}
begin
  Result[0] := V[0] * Scale;
  Result[1] := V[1] * Scale;
  Result[2] := V[2] * Scale;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+8]

end;
{$ENDIF}
{ @end $4A368C }

{ @routine $4A36AC VectorScaleTo3 }
procedure VectorScale(const v: TAffineVector; factor: Single; var vr: TAffineVector); // @identity VectorScaleTo3
{$IFDEF CPUX86_64}
begin
  vr[0] := v[0] * factor;
  vr[1] := v[1] * factor;
  vr[2] := v[2] * factor;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+8]

end;
{$ENDIF}
{ @end $4A36AC }

{ @routine $4A36CC VectorScale4 }
function VectorScale(const V: TVector4f; Scale: Single): TVector4f; // @identity VectorScale4
{$IFDEF CPUX86_64}
begin
  Result[0] := V[0] * Scale;
  Result[1] := V[1] * Scale;
  Result[2] := V[2] * Scale;
  Result[3] := V[3] * Scale;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+8]
      FLD  DWORD PTR [EAX+12]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+12]

end;
{$ENDIF}
{ @end $4A36CC }

{ @routine $4A36F8 ScaleVectorTo4 }
procedure VectorScale(const V: TVector; Scale: Single; var Dest: TVector); // @identity ScaleVectorTo4
{$IFDEF CPUX86_64}
begin
  Dest[0] := V[0] * Scale;
  Dest[1] := V[1] * Scale;
  Dest[2] := V[2] * Scale;
  Dest[3] := V[3] * Scale;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+8]
      FLD  DWORD PTR [EAX+12]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+12]

end;
{$ENDIF}
{ @end $4A36F8 }

procedure VectorScale(const v : TVector; factor : Single; var vr : TAffineVector);
{$IFDEF CPUX86_64}
begin
  vr[0] := v[0] * factor;
  vr[1] := v[1] * factor;
  vr[2] := v[2] * factor;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX]
      FLD  DWORD PTR [EAX+4]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+4]
      FLD  DWORD PTR [EAX+8]
      FMUL DWORD PTR [EBP+8]
      FSTP DWORD PTR [EDX+8]

end;
{$ENDIF}

{ @routine $4A3724 VectorMultiply3 }
function VectorScale(const A, B: TAffineVector): TAffineVector; // @identity VectorMultiply3
begin
  Result[0] := A[0] * B[0];
  Result[1] := A[1] * B[1];
  Result[2] := A[2] * B[2];
end;
{ @end $4A3724 }

{ @routine $4A3740 MultiplyVector4 }
function VectorScale(const A, B: TVector4f): TVector4f; // @identity MultiplyVector4
begin
  Result[0] := A[0] * B[0];
  Result[1] := A[1] * B[1];
  Result[2] := A[2] * B[2];
  Result[3] := A[3] * B[3];
end;
{ @end $4A3740 }

procedure DivideVector(var v : TVector; const divider : TVector);
begin
   v[0]:=v[0]/divider[0];
   v[1]:=v[1]/divider[1];
   v[2]:=v[2]/divider[2];
   v[3]:=v[3]/divider[3];
end;

{ @routine $4A3768 MatrixEquals }
function MatrixEquals(const A, B: TMatrix): Boolean;
begin
  Result := (A[0][0] = B[0][0]) and (A[1][0] = B[1][0]) and (A[2][0] = B[2][0]) and (A[3][0] = B[3][0]) and
    (A[0][1] = B[0][1]) and (A[1][1] = B[1][1]) and (A[2][1] = B[2][1]) and (A[3][1] = B[3][1]) and
    (A[0][2] = B[0][2]) and (A[1][2] = B[1][2]) and (A[2][2] = B[2][2]) and (A[3][2] = B[3][2]) and
    (A[0][3] = B[0][3]) and (A[1][3] = B[1][3]) and (A[2][3] = B[2][3]) and (A[3][3] = B[3][3]);
end;
{ @end $4A3768 }

{ @routine $4A3830 VectorEquals }
function VectorEquals(const A, B: TVector): Boolean;
{$IFDEF CPUX86_64}
begin
  Result := (A[0] = B[0]) and (A[1] = B[1]) and (A[2] = B[2]) and (A[3] = B[3]);
end;
{$ELSE}
asm
  MOV ECX, EAX
  MOV EAX, [EDX]
  CMP EAX, [ECX]
  JNE @@Different
  MOV EAX, [EDX+4]
  CMP EAX, [ECX+4]
  JNE @@Different
  MOV EAX, [EDX+8]
  CMP EAX, [ECX+8]
  JNE @@Different
  MOV EAX, [EDX+12]
  CMP EAX, [ECX+12]
  JNE @@Different
  MOV AL, 1
  JMP @@Done
@@Different:
  XOR EAX, EAX
@@Done:
end;
{$ENDIF}
{ @end $4A3830 }

{ @routine $4A3858 VectorEquals3 }
function VectorEquals(const A, B: TVector3f): Boolean; // @identity VectorEquals3
{$IFDEF CPUX86_64}
begin
  Result := (A[0] = B[0]) and (A[1] = B[1]) and (A[2] = B[2]);
end;
{$ELSE}
asm
  MOV ECX, EAX
  MOV EAX, [EDX]
  CMP EAX, [ECX]
  JNE @@Different
  MOV EAX, [EDX+4]
  CMP EAX, [ECX+4]
  JNE @@Different
  MOV EAX, [EDX+8]
  CMP EAX, [ECX+8]
  JNE @@Different
  MOV AL, 1
  JMP @@Done
@@Different:
  XOR EAX, EAX
@@Done:
end;
{$ENDIF}
{ @end $4A3858 }

{ @routine $4A3878 VectorEquals4i }
function VectorEquals(const A, B: TVector4i): Boolean; // @identity VectorEquals4i
begin
  Result := (A[0] = B[0]) and (A[1] = B[1]) and (A[2] = B[2]) and (A[3] = B[3]);
end;
{ @end $4A3878 }

{ @routine $4A389C AffineVectorEquals }
function AffineVectorEquals(const V1, V2: TVector): Boolean;
{$IFDEF CPUX86_64}
begin
  Result := (V1[0] = V2[0]) and (V1[1] = V2[1]) and (V1[2] = V2[2]);
end;
{$ELSE}
asm
      mov ecx, [edx]
      cmp ecx, [eax]
      jne @@Diff
      mov ecx, [edx+$4]
      cmp ecx, [eax+$4]
      jne @@Diff
      mov ecx, [edx+$8]
      cmp ecx, [eax+$8]
      jne @@Diff
@@Equal:
      mov eax, 1
      ret
@@Diff:
      xor eax, eax

end;
{$ENDIF}
{ @end $4A389C }

function VectorEquals(const A, B: TAffineVector; Epsilon: Single): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < Epsilon) and (Abs(A[1] - B[1]) < Epsilon) and
    (Abs(A[2] - B[2]) < Epsilon);
end;

{ @routine $4A38BC VectorIsNull }
function VectorIsNull(const v: TVector): Boolean;
begin
   Result:=((v[0]=0) and (v[1]=0) and (v[2]=0));
end;
{ @end $4A38BC }

function VectorIsNull(const v: TAffineVector): Boolean;
begin
   Result:=((v[0]=0) and (v[1]=0) and (v[2]=0));
end;

function VectorSpacing(const v1, v2 : TTexPoint): Single;
// EAX contains address of v1
// EDX contains highest of v2
// Result  is passed on the stack

{$IFDEF CPUX86_64}
begin
  Result := System.Abs(v1.S - v2.S) + System.Abs(v1.T - v2.T);
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FABS
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FABS
      FADD

end;
{$ENDIF}

{ @routine $4A38F4 VectorSpacing }
function VectorSpacing(const v1, v2: TAffineVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Abs(v1[0] - v2[0]) + System.Abs(v1[1] - v2[1]) + System.Abs(v1[2] - v2[2]);
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FABS
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FABS
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FABS
      FADD

end;
{$ENDIF}
{ @end $4A38F4 }

function VectorSpacing(const v1, v2 : TVector) : Single;
// EAX contains address of v1
// EDX contains highest of v2
// Result  is passed on the stack

{$IFDEF CPUX86_64}
begin
  Result := System.Abs(v1[0] - v2[0]) + System.Abs(v1[1] - v2[1]) + System.Abs(v1[2] - v2[2]) + System.Abs(v1[3] - v2[3]);
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FABS
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FABS
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FABS
      FADD
      FLD  DWORD PTR [EAX+12]
      FSUB DWORD PTR [EDX+12]
      FABS
      FADD

end;
{$ENDIF}

{ @routine $4A3910 VectorDistance }
function VectorDistance(const A, B: TAffineVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FMUL ST, ST
      FADD
      FSQRT

end;
{$ENDIF}
{ @end $4A3910 }

{ @routine $4A3930 VectorDistanceXYZ4 }
function VectorDistance(const A, B: TVector): Single; // @identity VectorDistanceXYZ4
{$IFDEF CPUX86_64}
begin
  Result := System.Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FMUL ST, ST
      FADD
      FSQRT

end;
{$ENDIF}
{ @end $4A3930 }

{ @routine $4A3950 VectorDistance2 }
function VectorDistance2(const v1, v2: TAffineVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := Sqr(v1[0] - v2[0]) + Sqr(v1[1] - v2[1]) + Sqr(v1[2] - v2[2]);
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FMUL ST, ST
      FADD

end;
{$ENDIF}
{ @end $4A3950 }

{ @routine $4A396C VectorDistanceSquared4 }
function VectorDistance2(const A, B: TVector4f): Single; // @identity VectorDistanceSquared4
{$IFDEF CPUX86_64}
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;
{$ELSE}
asm
      FLD  DWORD PTR [EAX]
      FSUB DWORD PTR [EDX]
      FMUL ST, ST
      FLD  DWORD PTR [EAX+4]
      FSUB DWORD PTR [EDX+4]
      FMUL ST, ST
      FADD
      FLD  DWORD PTR [EAX+8]
      FSUB DWORD PTR [EDX+8]
      FMUL ST, ST
      FADD

end;
{$ENDIF}
{ @end $4A396C }

{ @routine $4A3988 VectorDistanceSquaredXZ }
function VectorDistance2XZ(const A, B: TVector3f): Single; // @identity VectorDistanceSquaredXZ
{$IFDEF CPUX86_64}
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]);
end;
{$ELSE}
asm
  FLD dword ptr [EAX]
  FSUB dword ptr [EDX]
  FMUL ST, ST
  FLD dword ptr [EAX+8]
  FSUB dword ptr [EDX+8]
  FMUL ST, ST
  FADD
end;
{$ENDIF}
{ @end $4A3988 }

{ @routine $4A399C VectorDistanceSquaredXZ4 }
function VectorDistance2XZ(const A, B: TVector): Single; // @identity VectorDistanceSquaredXZ4
{$IFDEF CPUX86_64}
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]);
end;
{$ELSE}
asm
  FLD dword ptr [EAX]
  FSUB dword ptr [EDX]
  FMUL ST, ST
  FLD dword ptr [EAX+8]
  FSUB dword ptr [EDX+8]
  FMUL ST, ST
  FADD
end;
{$ENDIF}
{ @end $4A399C }

function VectorDistanceXZ(const A, B: TAffineVector): Single;
begin
  Result := Sqrt(VectorDistance2XZ(A, B));
end;

{ @routine $4A39B0 VectorDistanceXZ4 }
function VectorDistanceXZ(const A, B: TVector): Single; // @identity VectorDistanceXZ4
begin
  Result := Sqrt(VectorDistance2XZ(A, B));
end;
{ @end $4A39B0 }

{ @routine $4A39D0 VectorPerpendicular }
function VectorPerpendicular(const V, N: TAffineVector): TAffineVector;
var
   dot : Single;
begin
   dot:=VectorDotProduct(V, N);
   Result[X]:=V[X]-Dot * N[X];
   Result[Y]:=V[Y]-Dot * N[Y];
   Result[Z]:=V[Z]-Dot * N[Z];
end;
{ @end $4A39D0 }

{ @routine $4A3A10 VectorReflect }
function VectorReflect(const V, N: TAffineVector): TAffineVector;
begin
   Result:=VectorCombine(V, N, 1, -2*VectorDotProduct(V, N));
end;
{ @end $4A3A10 }

{ @routine $4A3A48 RotateVectorAroundAffineAxis }
procedure RotateVector(var vector: TVector; const axis: TAffineVector; angle: Single); // @identity RotateVectorAroundAffineAxis
var
   rotMatrix : TMatrix4f;
begin
   rotMatrix:=CreateRotationMatrix(axis, Angle);
   vector:=VectorTransform(vector, rotMatrix);
end;
{ @end $4A3A48 }

{ @routine $4A3A84 RotateVector }
procedure RotateVector(var V: TVector3f; const Axis: TVector3f; Angle: Single);
var
  Rotation: TMatrix;
begin
  Rotation := CreateRotationMatrix(Axis, Angle);
  V := VectorTransform(V, Rotation);
end;
{ @end $4A3A84 }

{ @routine $4A3AC4 VectorRotate4 }
procedure RotateVector(var V: TVector4f; const Axis: TVector4f; Angle: Single); // @identity VectorRotate4
var
   rotMatrix : TMatrix4f;
begin
   rotMatrix:=CreateRotationMatrix(PAffineVector(@Axis)^, Angle);
   V:=VectorTransform(V, rotMatrix);
end;
{ @end $4A3AC4 }

{ @routine $4A3B00 VectorRotate4Around3 }
function VectorRotate(const V: TVector; const Axis: TAffineVector; Angle: Single): TVector; // @identity VectorRotate4Around3
var
  Rotation: TMatrix;
begin
  Rotation := CreateRotationMatrix(Axis, Angle);
  Result := VectorTransform(V, Rotation);
end;
{ @end $4A3B00 }

{ @routine $4A3B34 VectorRotate }
function VectorRotate(const V, Axis: TAffineVector; Angle: Single): TAffineVector;
var
  Rotation: TMatrix;
begin
  Rotation := CreateRotationMatrix(Axis, Angle);
  Result := VectorTransform(V, Rotation);
end;
{ @end $4A3B34 }

{ @routine $4A3B68 RotatedVector4 }
function VectorRotate(const V, Axis: TVector4f; Angle: Single): TVector4f; // @identity RotatedVector4
var
  Rotation: TMatrix;
begin
  Rotation := CreateRotationMatrix(PAffineVector(@Axis)^, Angle);
  Result := VectorTransform(V, Rotation);
end;
{ @end $4A3B68 }

{ @routine $4A3B9C RotateVectorAroundY }
procedure RotateVectorAroundY(var V: TAffineVector; Angle: Single);
var
   c, s, v0 : Single;
begin
   SinCos(Angle, s, c);
   v0:=V[0];
   V[0]:=c*v0+s*V[2];
   V[2]:=c*V[2]-s*v0;
end;
{ @end $4A3B9C }

{ @routine $4A3BE4 RotateVectorX }
function VectorRotateAroundX(const V: TAffineVector; Angle: Single): TAffineVector; // @identity RotateVectorX
var
   c, s : Single;
begin
   SinCos(Angle, s, c);
   Result[0]:=V[0];
   Result[1]:=c*V[1]+s*V[2];
   Result[2]:=c*V[2]-s*V[1];
end;
{ @end $4A3BE4 }

{ @routine $4A3C30 VectorRotateAroundY }
function VectorRotateAroundY(const V: TVector3f; Angle: Single): TVector3f;
var
   c, s : Single;
begin
   SinCos(Angle, s, c);
   Result[1]:=V[1];
   Result[0]:=c*V[0]+s*V[2];
   Result[2]:=c*V[2]-s*V[0];
end;
{ @end $4A3C30 }

{ @routine $4A3C7C VectorRotateAroundYTo3 }
procedure VectorRotateAroundY(const v: TAffineVector; alpha: Single; var vr: TAffineVector); // @identity VectorRotateAroundYTo3
var
   c, s : Single;
begin
   SinCos(alpha, s, c);
   vr[1]:=v[1];
   vr[0]:=c*v[0]+s*v[2];
   vr[2]:=c*v[2]-s*v[0];
end;
{ @end $4A3C7C }

{ @routine $4A3CC8 RotateVectorZ }
function VectorRotateAroundZ(const V: TAffineVector; Angle: Single): TAffineVector; // @identity RotateVectorZ
var
   c, s : Single;
begin
   SinCos(Angle, s, c);
   Result[0]:=c*V[0]+s*V[1];
   Result[1]:=c*V[1]-s*V[0];
   Result[2]:=V[2];
end;
{ @end $4A3CC8 }

procedure AbsVector(var v : TVector);
begin
  v[0]:=Abs(v[0]);
  v[1]:=Abs(v[1]);
  v[2]:=Abs(v[2]);
  v[3]:=Abs(v[3]);
end;

procedure AbsVector(var v : TAffineVector);
begin
  v[0]:=Abs(v[0]);
  v[1]:=Abs(v[1]);
  v[2]:=Abs(v[2]);
end;

{ @routine $4A3D14 VectorAbs }
function VectorAbs(const v: TVector): TVector;
begin
   Result[0]:=Abs(v[0]);
   Result[1]:=Abs(v[1]);
   Result[2]:=Abs(v[2]);
   Result[3]:=Abs(v[3]);
end;
{ @end $4A3D14 }

function VectorAbs(const v : TAffineVector) : TAffineVector;
begin
   Result[0]:=Abs(v[0]);
   Result[1]:=Abs(v[1]);
   Result[2]:=Abs(v[2]);
end;

{ @routine $4A3D40 MatrixToDouble }
procedure SetMatrix(var Dest: TDoubleMatrix; const Matrix: TMatrix); // @identity MatrixToDouble
begin
  Dest[0, 0] := Matrix[0, 0];
  Dest[0, 1] := Matrix[0, 1];
  Dest[0, 2] := Matrix[0, 2];
  Dest[0, 3] := Matrix[0, 3];
  Dest[1, 0] := Matrix[1, 0];
  Dest[1, 1] := Matrix[1, 1];
  Dest[1, 2] := Matrix[1, 2];
  Dest[1, 3] := Matrix[1, 3];
  Dest[2, 0] := Matrix[2, 0];
  Dest[2, 1] := Matrix[2, 1];
  Dest[2, 2] := Matrix[2, 2];
  Dest[2, 3] := Matrix[2, 3];
  Dest[3, 0] := Matrix[3, 0];
  Dest[3, 1] := Matrix[3, 1];
  Dest[3, 2] := Matrix[3, 2];
  Dest[3, 3] := Matrix[3, 3];
end;
{ @end $4A3D40 }

{ @routine $4A3DB0 SetMatrix }
procedure SetMatrix(var dest: TAffineMatrix; const src: TMatrix);
begin
   dest[0, 0]:=src[0, 0]; dest[0, 1]:=src[0, 1]; dest[0, 2]:=src[0, 2];
   dest[1, 0]:=src[1, 0]; dest[1, 1]:=src[1, 1]; dest[1, 2]:=src[1, 2];
   dest[2, 0]:=src[2, 0]; dest[2, 1]:=src[2, 1]; dest[2, 2]:=src[2, 2];
end;
{ @end $4A3DB0 }

procedure SetMatrix(var dest : TMatrix; const src : TAffineMatrix);
begin
   dest[0, 0]:=src[0, 0]; dest[0, 1]:=src[0, 1]; dest[0, 2]:=src[0, 2]; dest[0, 3]:=0;
   dest[1, 0]:=src[1, 0]; dest[1, 1]:=src[1, 1]; dest[1, 2]:=src[1, 2]; dest[1, 3]:=0;
   dest[2, 0]:=src[2, 0]; dest[2, 1]:=src[2, 1]; dest[2, 2]:=src[2, 2]; dest[2, 3]:=0;
   dest[3, 0]:=0;         dest[3, 1]:=0;         dest[3, 2]:=0;         dest[3, 3]:=1;
end;

procedure SetMatrixRow(var dest : TMatrix; rowNb : Integer; const aRow : TVector);
begin
   dest[0, rowNb]:=aRow[0];
   dest[1, rowNb]:=aRow[1];
   dest[2, rowNb]:=aRow[2];
   dest[3, rowNb]:=aRow[3];
end;

{ @routine $4A3DE8 CreateScaleMatrix }
function CreateScaleMatrix(const V: TAffineVector): TMatrix;
begin
  Result := IdentityHmgMatrix;
  Result[X, X] := V[X];
  Result[Y, Y] := V[Y];
  Result[Z, Z] := V[Z];
end;
{ @end $4A3DE8 }

function CreateScaleMatrix(const v: TVector): TMatrix;
begin
   Result:=IdentityHmgMatrix;
   Result[X, X]:=V[X];
   Result[Y, Y]:=V[Y];
   Result[Z, Z]:=V[Z];
end;

{ @routine $4A3E0C CreateTranslationMatrix }
function CreateTranslationMatrix(const V: TAffineVector): TMatrix;
begin
   Result:=IdentityHmgMatrix;
   Result[W, X]:=V[X];
   Result[W, Y]:=V[Y];
   Result[W, Z]:=V[Z];
end;
{ @end $4A3E0C }

function CreateTranslationMatrix(const V: TVector): TMatrix;
begin
   Result:=IdentityHmgMatrix;
   Result[W, X]:=V[X];
   Result[W, Y]:=V[Y];
   Result[W, Z]:=V[Z];
end;

{ @routine $4A3E30 CreateScaleAndTranslationMatrix }
function CreateScaleAndTranslationMatrix(const scale, offset: TVector): TMatrix;
begin
   Result:=IdentityHmgMatrix;
   Result[X, X]:=scale[X];   Result[W, X]:=offset[X];
   Result[Y, Y]:=scale[Y];   Result[W, Y]:=offset[Y];
   Result[Z, Z]:=scale[Z];   Result[W, Z]:=offset[Z];
end;
{ @end $4A3E30 }

{ @routine $4A3E68 CreateRotationMatrixX }
function CreateRotationMatrixX(const sine, cosine: Single): TMatrix;
begin
   Result:=EmptyHmgMatrix;
   Result[X, X]:=1;
   Result[Y, Y]:=cosine;
   Result[Y, Z]:=sine;
   Result[Z, Y]:=-sine;
   Result[Z, Z]:=cosine;
   Result[W, W]:=1;
end;
{ @end $4A3E68 }

function CreateRotationMatrixX(const angle : Single) : TMatrix;
var
   s, c : Single;
begin
   SinCos(angle, s, c);
   Result:=CreateRotationMatrixX(s, c);
end;

{ @routine $4A3EAC CreateRotationMatrixY }
function CreateRotationMatrixY(const sine, cosine: Single): TMatrix;
begin
   Result:=EmptyHmgMatrix;
   Result[X, X]:=cosine;
   Result[X, Z]:=-sine;
   Result[Y, Y]:=1;
   Result[Z, X]:=sine;
   Result[Z, Z]:=cosine;
   Result[W, W]:=1;
end;
{ @end $4A3EAC }

function CreateRotationMatrixY(const angle : Single) : TMatrix;
var
   s, c : Single;
begin
   SinCos(angle, s, c);
   Result:=CreateRotationMatrixY(s, c);
end;

{ @routine $4A3EF0 CreateRotationMatrixZ }
function CreateRotationMatrixZ(const sine, cosine: Single): TMatrix;
begin
   Result:=EmptyHmgMatrix;
   Result[X, X]:=cosine;
   Result[X, Y]:=sine;
   Result[Y, X]:=-sine;
   Result[Y, Y]:=cosine;
   Result[Z, Z]:=1;
   Result[W, W]:=1;
end;
{ @end $4A3EF0 }

function CreateRotationMatrixZ(const angle : Single) : TMatrix;
var
   s, c : Single;
begin
   SinCos(angle, s, c);
   Result:=CreateRotationMatrixZ(s, c);
end;

{ @routine $4A3F34 CreateRotationMatrix3 }
function CreateRotationMatrix(const anAxis: TAffineVector; angle: Single): TMatrix; // @identity CreateRotationMatrix3
var
   axis : TAffineVector;
   cosine, sine, one_minus_cosine : Single;
begin
   SinCos(angle, sine, cosine);
   one_minus_cosine:=1-cosine;
   axis:=VectorNormalize(anAxis);

   Result[X, X]:=(one_minus_cosine * axis[0] * axis[0]) + cosine;
   Result[X, Y]:=(one_minus_cosine * axis[0] * axis[1]) - (axis[2] * sine);
   Result[X, Z]:=(one_minus_cosine * axis[2] * axis[0]) + (axis[1] * sine);
   Result[X, W]:=0;

   Result[Y, X]:=(one_minus_cosine * axis[0] * axis[1]) + (axis[2] * sine);
   Result[Y, Y]:=(one_minus_cosine * axis[1] * axis[1]) + cosine;
   Result[Y, Z]:=(one_minus_cosine * axis[1] * axis[2]) - (axis[0] * sine);
   Result[Y, W]:=0;

   Result[Z, X]:=(one_minus_cosine * axis[2] * axis[0]) - (axis[1] * sine);
   Result[Z, Y]:=(one_minus_cosine * axis[1] * axis[2]) + (axis[0] * sine);
   Result[Z, Z]:=(one_minus_cosine * axis[2] * axis[2]) + cosine;
   Result[Z, W]:=0;

   Result[W, X]:=0;
   Result[W, Y]:=0;
   Result[W, Z]:=0;
   Result[W, W]:=1;
end;
{ @end $4A3F34 }

{ @routine $4A4040 CreateRotationMatrix4 }
function CreateRotationMatrix(const anAxis: TVector; angle: Single): TMatrix; // @identity CreateRotationMatrix4
begin
   Result:=CreateRotationMatrix(PAffineVector(@anAxis)^, angle);
end;
{ @end $4A4040 }

function CreateAffineRotationMatrix(const anAxis: TAffineVector; angle: Single): TAffineMatrix;
var
   axis : TAffineVector;
   cosine, sine, one_minus_cosine : Single;
begin
   SinCos(Angle, Sine, Cosine);
   one_minus_cosine:=1 - cosine;
   axis:=VectorNormalize(anAxis);

   Result[X, X]:=(one_minus_cosine * Sqr(Axis[0])) + Cosine;
   Result[X, Y]:=(one_minus_cosine * Axis[0] * Axis[1]) - (Axis[2] * Sine);
   Result[X, Z]:=(one_minus_cosine * Axis[2] * Axis[0]) + (Axis[1] * Sine);

   Result[Y, X]:=(one_minus_cosine * Axis[0] * Axis[1]) + (Axis[2] * Sine);
   Result[Y, Y]:=(one_minus_cosine * Sqr(Axis[1])) + Cosine;
   Result[Y, Z]:=(one_minus_cosine * Axis[1] * Axis[2]) - (Axis[0] * Sine);

   Result[Z, X]:=(one_minus_cosine * Axis[2] * Axis[0]) - (Axis[1] * Sine);
   Result[Z, Y]:=(one_minus_cosine * Axis[1] * Axis[2]) + (Axis[0] * Sine);
   Result[Z, Z]:=(one_minus_cosine * Sqr(Axis[2])) + Cosine;
end;

function MatrixMultiply(const M1, M2 : TAffineMatrix) : TAffineMatrix;
{$IFDEF CPUX86_64}
var
  a0, a1, a2: Single;
begin
  a0 := M1[X, X]; a1 := M1[X, Y]; a2 := M1[X, Z];
  Result[X, X] := a0*M2[X, X] + a1*M2[Y, X] + a2*M2[Z, X];
  Result[X, Y] := a0*M2[X, Y] + a1*M2[Y, Y] + a2*M2[Z, Y];
  Result[X, Z] := a0*M2[X, Z] + a1*M2[Y, Z] + a2*M2[Z, Z];
  a0 := M1[Y, X]; a1 := M1[Y, Y]; a2 := M1[Y, Z];
  Result[Y, X] := a0*M2[X, X] + a1*M2[Y, X] + a2*M2[Z, X];
  Result[Y, Y] := a0*M2[X, Y] + a1*M2[Y, Y] + a2*M2[Z, Y];
  Result[Y, Z] := a0*M2[X, Z] + a1*M2[Y, Z] + a2*M2[Z, Z];
  a0 := M1[Z, X]; a1 := M1[Z, Y]; a2 := M1[Z, Z];
  Result[Z, X] := a0*M2[X, X] + a1*M2[Y, X] + a2*M2[Z, X];
  Result[Z, Y] := a0*M2[X, Y] + a1*M2[Y, Y] + a2*M2[Z, Y];
  Result[Z, Z] := a0*M2[X, Z] + a1*M2[Y, Z] + a2*M2[Z, Z];
end;
{$ELSE}
begin
   if vSIMD=1 then begin
      asm
         db $0F,$0E               /// femms
         xchg eax, ecx

         db $0F,$6E,$7A,$08       /// movd        mm7,[edx+8]
         db $0F,$6E,$72,$20       /// movd        mm6,[edx+32]
         db $0F,$62,$7A,$14       /// punpckldq   mm7,[edx+20]
         db $0F,$6F,$01           /// movq        mm0,[ecx]
         db $0F,$6E,$59,$08       /// movd        mm3,[ecx+8]
         db $0F,$6F,$C8           /// movq        mm1,mm0
         db $0F,$0F,$C7,$B4       /// pfmul       mm0,mm7
         db $0F,$6F,$D1           /// movq        mm2,mm1
         db $0F,$62,$C9           /// punpckldq   mm1,mm1
         db $0F,$0F,$0A,$B4       /// pfmul       mm1,[edx]
         db $0F,$6A,$D2           /// punpckhdq   mm2,mm2
         db $0F,$0F,$52,$0C,$B4   /// pfmul       mm2,[edx+12]
         db $0F,$0F,$C0,$AE       /// pfacc       mm0,mm0
         db $0F,$6F,$E3           /// movq        mm4,mm3
         db $0F,$62,$DB           /// punpckldq   mm3,mm3
         db $0F,$0F,$5A,$18,$B4   /// pfmul       mm3,[edx+24]
         db $0F,$0F,$D1,$9E       /// pfadd       mm2,mm1
         db $0F,$0F,$E6,$B4       /// pfmul       mm4,mm6
         db $0F,$6F,$69,$0C       /// movq        mm5,[ecx+12]
         db $0F,$0F,$D3,$9E       /// pfadd       mm2,mm3
         db $0F,$6E,$59,$14       /// movd        mm3,[ecx+20]
         db $0F,$0F,$E0,$9E       /// pfadd       mm4,mm0
         db $0F,$6F,$CD           /// movq        mm1,mm5
         db $0F,$7F,$10           /// movq        [eax],mm2
         db $0F,$0F,$EF,$B4       /// pfmul       mm5,mm7
         db $0F,$7E,$60,$08       /// movd        [eax+8],mm4
         db $0F,$6F,$D1           /// movq        mm2,mm1
         db $0F,$62,$C9           /// punpckldq   mm1,mm1
         db $0F,$6F,$41,$18       /// movq        mm0,[ecx+24]
         db $0F,$0F,$0A,$B4       /// pfmul       mm1,[edx]
         db $0F,$6A,$D2           /// punpckhdq   mm2,mm2
         db $0F,$0F,$52,$0C,$B4   /// pfmul       mm2,[edx+12]
         db $0F,$0F,$ED,$AE       /// pfacc       mm5,mm5
         db $0F,$6F,$E3           /// movq        mm4,mm3
         db $0F,$62,$DB           /// punpckldq   mm3,mm3
         db $0F,$0F,$5A,$18,$B4   /// pfmul       mm3,[edx+24]
         db $0F,$0F,$D1,$9E       /// pfadd       mm2,mm1
         db $0F,$0F,$E6,$B4       /// pfmul       mm4,mm6
         db $0F,$6F,$C8           /// movq        mm1,mm0
         db $0F,$0F,$D3,$9E       /// pfadd       mm2,mm3
         db $0F,$6E,$59,$20       /// movd        mm3,[ecx+32]
         db $0F,$0F,$E5,$9E       /// pfadd       mm4,mm5
         db $0F,$0F,$C7,$B4       /// pfmul       mm0,mm7
         db $0F,$7F,$50,$0C       /// movq        [eax+12],mm2
         db $0F,$6F,$D1           /// movq        mm2,mm1
         db $0F,$7E,$60,$14       /// movd        [eax+20],mm4
         db $0F,$62,$C9           /// punpckldq   mm1,mm1
         db $0F,$0F,$0A,$B4       /// pfmul       mm1,[edx]
         db $0F,$6A,$D2           /// punpckhdq   mm2,mm2
         db $0F,$0F,$52,$0C,$B4   /// pfmul       mm2,[edx+12]
         db $0F,$0F,$C0,$AE       /// pfacc       mm0,mm0
         db $0F,$0F,$F3,$B4       /// pfmul       mm6,mm3
         db $0F,$62,$DB           /// punpckldq   mm3,mm3
         db $0F,$0F,$5A,$18,$B4   /// pfmul       mm3,[edx+24]
         db $0F,$0F,$D1,$9E       /// pfadd       mm2,mm1
         db $0F,$0F,$F0,$9E       /// pfadd       mm6,mm0
         db $0F,$0F,$D3,$9E       /// pfadd       mm2,mm3

         db $0F,$7E,$70,$20       /// movd        [eax+32],mm6
         db $0F,$7F,$50,$18       /// movq        [eax+24],mm2
         db $0F,$0E               /// femms
      end;
   end else
  begin
      Result[X, X]:= M1[X, X]*M2[X, X]+M1[X, Y]*M2[Y, X]+M1[X, Z]*M2[Z, X];
      Result[X, Y]:= M1[X, X]*M2[X, Y]+M1[X, Y]*M2[Y, Y]+M1[X, Z]*M2[Z, Y];
      Result[X, Z]:= M1[X, X]*M2[X, Z]+M1[X, Y]*M2[Y, Z]+M1[X, Z]*M2[Z, Z];
      Result[Y, X]:= M1[Y, X]*M2[X, X]+M1[Y, Y]*M2[Y, X]+M1[Y, Z]*M2[Z, X];
      Result[Y, Y]:= M1[Y, X]*M2[X, Y]+M1[Y, Y]*M2[Y, Y]+M1[Y, Z]*M2[Z, Y];
      Result[Y, Z]:= M1[Y, X]*M2[X, Z]+M1[Y, Y]*M2[Y, Z]+M1[Y, Z]*M2[Z, Z];
      Result[Z, X]:= M1[Z, X]*M2[X, X]+M1[Z, Y]*M2[Y, X]+M1[Z, Z]*M2[Z, X];
      Result[Z, Y]:= M1[Z, X]*M2[X, Y]+M1[Z, Y]*M2[Y, Y]+M1[Z, Z]*M2[Z, Y];
      Result[Z, Z]:= M1[Z, X]*M2[X, Z]+M1[Z, Y]*M2[Y, Z]+M1[Z, Z]*M2[Z, Z];
   end;
end;
{$ENDIF}

{ @routine $4A405C MatrixMultiplyFull }
function MatrixMultiply(const A, B: TMatrix): TMatrix; // @identity MatrixMultiplyFull
{$IFDEF CPUX86_64}
var
  a0, a1, a2, a3: Single;
begin
  a0 := A[X, X]; a1 := A[X, Y]; a2 := A[X, Z]; a3 := A[X, W];
  Result[X, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[X, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[X, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[X, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[Y, X]; a1 := A[Y, Y]; a2 := A[Y, Z]; a3 := A[Y, W];
  Result[Y, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[Y, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[Y, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[Y, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[Z, X]; a1 := A[Z, Y]; a2 := A[Z, Z]; a3 := A[Z, W];
  Result[Z, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[Z, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[Z, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[Z, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[W, X]; a1 := A[W, Y]; a2 := A[W, Z]; a3 := A[W, W];
  Result[W, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[W, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[W, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[W, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
end;
{$ELSE}
begin
   if vSIMD=1 then begin
      asm
         xchg eax, ecx
         movq        mm0,[ecx]
         movq        mm1,[ecx+8]
         movq        mm4,[edx]
         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0, [edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+16]
         pfadd       mm3,mm2
         movq        mm1,[ecx+24]
         movq        [eax],mm7
         movq        mm4,[edx]
         movq        [eax+8],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+32]
         pfadd       mm3,mm2
         movq        mm1,[ecx+40]
         movq        [eax+16],mm7
         movq        mm4,[edx]
         movq        [eax+24],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+48]
         pfadd       mm3,mm2
         movq        mm1,[ecx+56]
         movq        [eax+32],mm7
         movq        mm4,[edx]
         movq        [eax+40],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         pfadd       mm3,mm2
         movq        [eax+48],mm7
         movq        [eax+56],mm3
         femms
      end;
   end else
  begin
      Result[X,X]:=A[X,X]*B[X,X]+A[X,Y]*B[Y,X]+A[X,Z]*B[Z,X]+A[X,W]*B[W,X];
      Result[X,Y]:=A[X,X]*B[X,Y]+A[X,Y]*B[Y,Y]+A[X,Z]*B[Z,Y]+A[X,W]*B[W,Y];
      Result[X,Z]:=A[X,X]*B[X,Z]+A[X,Y]*B[Y,Z]+A[X,Z]*B[Z,Z]+A[X,W]*B[W,Z];
      Result[X,W]:=A[X,X]*B[X,W]+A[X,Y]*B[Y,W]+A[X,Z]*B[Z,W]+A[X,W]*B[W,W];
      Result[Y,X]:=A[Y,X]*B[X,X]+A[Y,Y]*B[Y,X]+A[Y,Z]*B[Z,X]+A[Y,W]*B[W,X];
      Result[Y,Y]:=A[Y,X]*B[X,Y]+A[Y,Y]*B[Y,Y]+A[Y,Z]*B[Z,Y]+A[Y,W]*B[W,Y];
      Result[Y,Z]:=A[Y,X]*B[X,Z]+A[Y,Y]*B[Y,Z]+A[Y,Z]*B[Z,Z]+A[Y,W]*B[W,Z];
      Result[Y,W]:=A[Y,X]*B[X,W]+A[Y,Y]*B[Y,W]+A[Y,Z]*B[Z,W]+A[Y,W]*B[W,W];
      Result[Z,X]:=A[Z,X]*B[X,X]+A[Z,Y]*B[Y,X]+A[Z,Z]*B[Z,X]+A[Z,W]*B[W,X];
      Result[Z,Y]:=A[Z,X]*B[X,Y]+A[Z,Y]*B[Y,Y]+A[Z,Z]*B[Z,Y]+A[Z,W]*B[W,Y];
      Result[Z,Z]:=A[Z,X]*B[X,Z]+A[Z,Y]*B[Y,Z]+A[Z,Z]*B[Z,Z]+A[Z,W]*B[W,Z];
      Result[Z,W]:=A[Z,X]*B[X,W]+A[Z,Y]*B[Y,W]+A[Z,Z]*B[Z,W]+A[Z,W]*B[W,W];
      Result[W,X]:=A[W,X]*B[X,X]+A[W,Y]*B[Y,X]+A[W,Z]*B[Z,X]+A[W,W]*B[W,X];
      Result[W,Y]:=A[W,X]*B[X,Y]+A[W,Y]*B[Y,Y]+A[W,Z]*B[Z,Y]+A[W,W]*B[W,Y];
      Result[W,Z]:=A[W,X]*B[X,Z]+A[W,Y]*B[Y,Z]+A[W,Z]*B[Z,Z]+A[W,W]*B[W,Z];
      Result[W,W]:=A[W,X]*B[X,W]+A[W,Y]*B[Y,W]+A[W,Z]*B[Z,W]+A[W,W]*B[W,W];
   end;
end;
{$ENDIF}
{ @end $4A405C }

{ @routine $4A4438 MatrixMultiply }
procedure MatrixMultiply(const A, B: TMatrix4f; var Result: TMatrix4f);
{$IFDEF CPUX86_64}
var
  a0, a1, a2, a3: Single;
begin
  a0 := A[X, X]; a1 := A[X, Y]; a2 := A[X, Z]; a3 := A[X, W];
  Result[X, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[X, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[X, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[X, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[Y, X]; a1 := A[Y, Y]; a2 := A[Y, Z]; a3 := A[Y, W];
  Result[Y, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[Y, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[Y, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[Y, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[Z, X]; a1 := A[Z, Y]; a2 := A[Z, Z]; a3 := A[Z, W];
  Result[Z, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[Z, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[Z, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[Z, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
  a0 := A[W, X]; a1 := A[W, Y]; a2 := A[W, Z]; a3 := A[W, W];
  Result[W, X] := a0*B[X, X] + a1*B[Y, X] + a2*B[Z, X] + a3*B[W, X];
  Result[W, Y] := a0*B[X, Y] + a1*B[Y, Y] + a2*B[Z, Y] + a3*B[W, Y];
  Result[W, Z] := a0*B[X, Z] + a1*B[Y, Z] + a2*B[Z, Z] + a3*B[W, Z];
  Result[W, W] := a0*B[X, W] + a1*B[Y, W] + a2*B[Z, W] + a3*B[W, W];
end;
{$ELSE}
begin
   if vSIMD=1 then begin
      asm
         xchg eax, ecx
         movq        mm0,[ecx]
         movq        mm1,[ecx+8]
         movq        mm4,[edx]
         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0, [edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+16]
         pfadd       mm3,mm2
         movq        mm1,[ecx+24]
         movq        [eax],mm7
         movq        mm4,[edx]
         movq        [eax+8],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+32]
         pfadd       mm3,mm2
         movq        mm1,[ecx+40]
         movq        [eax+16],mm7
         movq        mm4,[edx]
         movq        [eax+24],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         movq        mm0,[ecx+48]
         pfadd       mm3,mm2
         movq        mm1,[ecx+56]
         movq        [eax+32],mm7
         movq        mm4,[edx]
         movq        [eax+40],mm3

         punpckhdq   mm2,mm0
         movq        mm5,[edx+16]
         punpckhdq   mm3,mm1
         movq        mm6,[edx+32]
         punpckldq   mm0,mm0
         punpckldq   mm1,mm1
         pfmul       mm4,mm0
         punpckhdq   mm2,mm2
         pfmul       mm0,[edx+8]
         movq        mm7,[edx+48]
         pfmul       mm5,mm2
         punpckhdq   mm3,mm3
         pfmul       mm2,[edx+24]
         pfmul       mm6,mm1
         pfadd       mm5,mm4
         pfmul       mm1,[edx+40]
         pfadd       mm2,mm0
         pfmul       mm7,mm3
         pfadd       mm6,mm5
         pfmul       mm3,[edx+56]
         pfadd       mm2,mm1
         pfadd       mm7,mm6
         pfadd       mm3,mm2
         movq        [eax+48],mm7
         movq        [eax+56],mm3
         femms
      end;
   end else
  begin
      Result[X,X]:=A[X,X]*B[X,X]+A[X,Y]*B[Y,X]+A[X,Z]*B[Z,X]+A[X,W]*B[W,X];
      Result[X,Y]:=A[X,X]*B[X,Y]+A[X,Y]*B[Y,Y]+A[X,Z]*B[Z,Y]+A[X,W]*B[W,Y];
      Result[X,Z]:=A[X,X]*B[X,Z]+A[X,Y]*B[Y,Z]+A[X,Z]*B[Z,Z]+A[X,W]*B[W,Z];
      Result[X,W]:=A[X,X]*B[X,W]+A[X,Y]*B[Y,W]+A[X,Z]*B[Z,W]+A[X,W]*B[W,W];
      Result[Y,X]:=A[Y,X]*B[X,X]+A[Y,Y]*B[Y,X]+A[Y,Z]*B[Z,X]+A[Y,W]*B[W,X];
      Result[Y,Y]:=A[Y,X]*B[X,Y]+A[Y,Y]*B[Y,Y]+A[Y,Z]*B[Z,Y]+A[Y,W]*B[W,Y];
      Result[Y,Z]:=A[Y,X]*B[X,Z]+A[Y,Y]*B[Y,Z]+A[Y,Z]*B[Z,Z]+A[Y,W]*B[W,Z];
      Result[Y,W]:=A[Y,X]*B[X,W]+A[Y,Y]*B[Y,W]+A[Y,Z]*B[Z,W]+A[Y,W]*B[W,W];
      Result[Z,X]:=A[Z,X]*B[X,X]+A[Z,Y]*B[Y,X]+A[Z,Z]*B[Z,X]+A[Z,W]*B[W,X];
      Result[Z,Y]:=A[Z,X]*B[X,Y]+A[Z,Y]*B[Y,Y]+A[Z,Z]*B[Z,Y]+A[Z,W]*B[W,Y];
      Result[Z,Z]:=A[Z,X]*B[X,Z]+A[Z,Y]*B[Y,Z]+A[Z,Z]*B[Z,Z]+A[Z,W]*B[W,Z];
      Result[Z,W]:=A[Z,X]*B[X,W]+A[Z,Y]*B[Y,W]+A[Z,Z]*B[Z,W]+A[Z,W]*B[W,W];
      Result[W,X]:=A[W,X]*B[X,X]+A[W,Y]*B[Y,X]+A[W,Z]*B[Z,X]+A[W,W]*B[W,X];
      Result[W,Y]:=A[W,X]*B[X,Y]+A[W,Y]*B[Y,Y]+A[W,Z]*B[Z,Y]+A[W,W]*B[W,Y];
      Result[W,Z]:=A[W,X]*B[X,Z]+A[W,Y]*B[Y,Z]+A[W,Z]*B[Z,Z]+A[W,W]*B[W,Z];
      Result[W,W]:=A[W,X]*B[X,W]+A[W,Y]*B[Y,W]+A[W,Z]*B[Z,W]+A[W,W]*B[W,W];
   end;
end;
{$ENDIF}
{ @end $4A4438 }

{ @routine $4A4814 VectorTransform4 }
function VectorTransform(const V: TVector; const M: TMatrix): TVector; // @identity VectorTransform4
{$IFDEF CPUX86_64}
var
  vx, vy, vz, vw: Single;
begin
  vx := V[X]; vy := V[Y]; vz := V[Z]; vw := V[W];
  Result[X] := vx * M[X, X] + vy * M[Y, X] + vz * M[Z, X] + vw * M[W, X];
  Result[Y] := vx * M[X, Y] + vy * M[Y, Y] + vz * M[Z, Y] + vw * M[W, Y];
  Result[Z] := vx * M[X, Z] + vy * M[Y, Z] + vz * M[Z, Z] + vw * M[W, Z];
  Result[W] := vx * M[X, W] + vy * M[Y, W] + vz * M[Z, W] + vw * M[W, W];
end;
{$ELSE}
begin
   if vSIMD=1 then begin
      asm
        movq        mm0,[eax]
        movq        mm1,[eax+8]
        movq        mm4,[edx]
        punpckhdq   mm2,mm0
        movq        mm5,[edx+16]
        punpckldq   mm0,mm0
        movq        mm6,[edx+32]
        pfmul       mm4,mm0
        movq        mm7,[edx+48]
        punpckhdq   mm2,mm2
        punpckhdq   mm3,mm1
        pfmul       mm5,mm2
        punpckldq   mm1,mm1
        pfmul       mm0,[edx+8]
        punpckhdq   mm3,mm3
        pfmul       mm2,[edx+24]
        pfmul       mm6,mm1
        pfadd       mm5,mm4
        pfmul       mm1,[edx+40]
        pfadd       mm2,mm0
        pfmul       mm7,mm3
        pfadd       mm6,mm5
        pfmul       mm3,[edx+56]
        pfadd       mm2,mm1
        pfadd       mm7,mm6
        pfadd       mm3,mm2

        movq        [ecx],mm7
        movq        [ecx+8],mm3
        femms
      end
   end else
  begin
      Result[X]:=V[X] * M[X, X] + V[Y] * M[Y, X] + V[Z] * M[Z, X] + V[W] * M[W, X];
      Result[Y]:=V[X] * M[X, Y] + V[Y] * M[Y, Y] + V[Z] * M[Z, Y] + V[W] * M[W, Y];
      Result[Z]:=V[X] * M[X, Z] + V[Y] * M[Y, Z] + V[Z] * M[Z, Z] + V[W] * M[W, Z];
      Result[W]:=V[X] * M[X, W] + V[Y] * M[Y, W] + V[Z] * M[Z, W] + V[W] * M[W, W];
   end;
end;
{$ENDIF}
{ @end $4A4814 }

function VectorTransform(const V: TVector; const M: TAffineMatrix): TVector;
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
   vx := V[X]; vy := V[Y]; vz := V[Z];
   Result[X]:=vx * M[X, X] + vy * M[Y, X] + vz * M[Z, X];
   Result[Y]:=vx * M[X, Y] + vy * M[Y, Y] + vz * M[Z, Y];
   Result[Z]:=vx * M[X, Z] + vy * M[Y, Z] + vz * M[Z, Z];
   Result[W]:=V[W];
end;
{$ELSE}
begin
   Result[X]:=V[X] * M[X, X] + V[Y] * M[Y, X] + V[Z] * M[Z, X];
   Result[Y]:=V[X] * M[X, Y] + V[Y] * M[Y, Y] + V[Z] * M[Z, Y];
   Result[Z]:=V[X] * M[X, Z] + V[Y] * M[Y, Z] + V[Z] * M[Z, Z];
   Result[W]:=V[W];
end;
{$ENDIF}

{ @routine $4A4910 VectorTransform }
function VectorTransform(const V: TVector3f; const M: TMatrix4f): TVector3f;
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
   vx := V[X]; vy := V[Y]; vz := V[Z];
   Result[X]:=vx * M[X, X] + vy * M[Y, X] + vz * M[Z, X] + M[W, X];
   Result[Y]:=vx * M[X, Y] + vy * M[Y, Y] + vz * M[Z, Y] + M[W, Y];
   Result[Z]:=vx * M[X, Z] + vy * M[Y, Z] + vz * M[Z, Z] + M[W, Z];
end;
{$ELSE}
begin
   Result[X]:=V[X] * M[X, X] + V[Y] * M[Y, X] + V[Z] * M[Z, X] + M[W, X];
   Result[Y]:=V[X] * M[X, Y] + V[Y] * M[Y, Y] + V[Z] * M[Z, Y] + M[W, Y];
   Result[Z]:=V[X] * M[X, Z] + V[Y] * M[Y, Z] + V[Z] * M[Z, Z] + M[W, Z];
end;
{$ENDIF}
{ @end $4A4910 }

{ @routine $4A4964 TransformPoint }
procedure VectorTransform(var Dest: TAffineVector; const V: TAffineVector; const M: TMatrix); // @identity TransformPoint
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
  vx := V[0]; vy := V[1]; vz := V[2];
  Dest[0] := vx * M[0, 0] + vy * M[1, 0] + vz * M[2, 0] + M[3, 0];
  Dest[1] := vx * M[0, 1] + vy * M[1, 1] + vz * M[2, 1] + M[3, 1];
  Dest[2] := vx * M[0, 2] + vy * M[1, 2] + vz * M[2, 2] + M[3, 2];
end;
{$ELSE}
begin
  Dest[0] := V[0] * M[0, 0] + V[1] * M[1, 0] + V[2] * M[2, 0] + M[3, 0];
  Dest[1] := V[0] * M[0, 1] + V[1] * M[1, 1] + V[2] * M[2, 1] + M[3, 1];
  Dest[2] := V[0] * M[0, 2] + V[1] * M[1, 2] + V[2] * M[2, 2] + M[3, 2];
end;
{$ENDIF}
{ @end $4A4964 }

{ @routine $4A49B8 TransformDirection3 }
function NormTransform(const V: TAffineVector; const M: TMatrix): TAffineVector; // @identity TransformDirection3
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
  vx := V[0]; vy := V[1]; vz := V[2];
  Result[0] := vx * M[0, 0] + vy * M[1, 0] + vz * M[2, 0];
  Result[1] := vx * M[0, 1] + vy * M[1, 1] + vz * M[2, 1];
  Result[2] := vx * M[0, 2] + vy * M[1, 2] + vz * M[2, 2];
end;
{$ELSE}
begin
  Result[0] := V[0] * M[0, 0] + V[1] * M[1, 0] + V[2] * M[2, 0];
  Result[1] := V[0] * M[0, 1] + V[1] * M[1, 1] + V[2] * M[2, 1];
  Result[2] := V[0] * M[0, 2] + V[1] * M[1, 2] + V[2] * M[2, 2];
end;
{$ENDIF}
{ @end $4A49B8 }

{ @routine $4A4A04 TransformNormal }
procedure NormTransform(var Dest: TAffineVector; const V: TAffineVector; const M: TMatrix); // @identity TransformNormal
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
  vx := V[0]; vy := V[1]; vz := V[2];
  Dest[0] := vx * M[0, 0] + vy * M[1, 0] + vz * M[2, 0];
  Dest[1] := vx * M[0, 1] + vy * M[1, 1] + vz * M[2, 1];
  Dest[2] := vx * M[0, 2] + vy * M[1, 2] + vz * M[2, 2];
end;
{$ELSE}
begin
  Dest[0] := V[0] * M[0, 0] + V[1] * M[1, 0] + V[2] * M[2, 0];
  Dest[1] := V[0] * M[0, 1] + V[1] * M[1, 1] + V[2] * M[2, 1];
  Dest[2] := V[0] * M[0, 2] + V[1] * M[1, 2] + V[2] * M[2, 2];
end;
{$ENDIF}
{ @end $4A4A04 }

{ @routine $4A4A50 TransformAffine }
function VectorTransform(const V: TAffineVector; const M: TAffineMatrix): TAffineVector; // @identity TransformAffine
{$IFDEF CPUX86_64}
var
  vx, vy, vz: Single;
begin
  vx := V[X]; vy := V[Y]; vz := V[Z];
  Result[X] := vx * M[X, X] + vy * M[Y, X] + vz * M[Z, X];
  Result[Y] := vx * M[X, Y] + vy * M[Y, Y] + vz * M[Z, Y];
  Result[Z] := vx * M[X, Z] + vy * M[Y, Z] + vz * M[Z, Z];
end;
{$ELSE}
begin
   if vSIMD=1 then begin
      asm
        movq        mm0,[eax]
        movd        mm1,[eax+8]
        movd        mm4,[edx+8]
        movq        mm3,mm0
        movd        mm2,[edx+32]
        punpckldq   mm0,mm0
        punpckldq   mm4,[edx+20]
        pfmul       mm0,[edx]
        punpckhdq   mm3,mm3
        pfmul       mm2,mm1
        punpckldq   mm1,mm1
        pfmul       mm4,[eax]
        pfmul       mm3,[edx+12]
        pfmul       mm1,[edx+24]
        pfacc       mm4,mm4
        pfadd       mm3,mm0
        pfadd       mm4,mm2
        pfadd       mm3,mm1

        movd        [ecx+8],mm4
        movq        [ecx],mm3
        femms
      end;
   end else
  begin
      Result[X]:=V[X] * M[X, X] + V[Y] * M[Y, X] + V[Z] * M[Z, X];
      Result[Y]:=V[X] * M[X, Y] + V[Y] * M[Y, Y] + V[Z] * M[Z, Y];
      Result[Z]:=V[X] * M[X, Z] + V[Y] * M[Y, Z] + V[Z] * M[Z, Z];
   end;
end;
{$ENDIF}
{ @end $4A4A50 }

{ @routine $4A4AF4 MatrixDeterminant3 }
function MatrixDeterminant(const M: TAffineMatrix): Single; // @identity MatrixDeterminant3
begin
  Result:=  M[X, X] * (M[Y, Y] * M[Z, Z] - M[Z, Y] * M[Y, Z])
          - M[X, Y] * (M[Y, X] * M[Z, Z] - M[Z, X] * M[Y, Z])
          + M[X, Z] * (M[Y, X] * M[Z, Y] - M[Z, X] * M[Y, Y]);
end;
{ @end $4A4AF4 }

{ @routine $4A4B34 MatrixDetInternal }
function MatrixDetInternal(const a1, a2, a3, b1, b2, b3, c1, c2, c3: Single): Single;
begin
  Result:=  a1 * (b2 * c3 - b3 * c2)
          - b1 * (a2 * c3 - a3 * c2)
          + c1 * (a2 * b3 - a3 * b2);
end;
{ @end $4A4B34 }

{ @routine $4A4B7C MatrixDeterminant }
function MatrixDeterminant(const M: TMatrix): Single;
begin
  Result:= M[X, X]*MatrixDetInternal(M[Y, Y], M[Z, Y], M[W, Y], M[Y, Z], M[Z, Z], M[W, Z], M[Y, W], M[Z, W], M[W, W])
          -M[X, Y]*MatrixDetInternal(M[Y, X], M[Z, X], M[W, X], M[Y, Z], M[Z, Z], M[W, Z], M[Y, W], M[Z, W], M[W, W])
          +M[X, Z]*MatrixDetInternal(M[Y, X], M[Z, X], M[W, X], M[Y, Y], M[Z, Y], M[W, Y], M[Y, W], M[Z, W], M[W, W])
          -M[X, W]*MatrixDetInternal(M[Y, X], M[Z, X], M[W, X], M[Y, Y], M[Z, Y], M[W, Y], M[Y, Z], M[Z, Z], M[W, Z]);
end;
{ @end $4A4B7C }

{ @routine $4A4C3C AdjointMatrix }
procedure AdjointMatrix(var M: TMatrix);
var
   a1, a2, a3, a4,
   b1, b2, b3, b4,
   c1, c2, c3, c4,
   d1, d2, d3, d4: Single;
begin
    a1:= M[X, X]; b1:= M[X, Y];
    c1:= M[X, Z]; d1:= M[X, W];
    a2:= M[Y, X]; b2:= M[Y, Y];
    c2:= M[Y, Z]; d2:= M[Y, W];
    a3:= M[Z, X]; b3:= M[Z, Y];
    c3:= M[Z, Z]; d3:= M[Z, W];
    a4:= M[W, X]; b4:= M[W, Y];
    c4:= M[W, Z]; d4:= M[W, W];

    M[X, X]:= MatrixDetInternal(b2, b3, b4, c2, c3, c4, d2, d3, d4);
    M[Y, X]:=-MatrixDetInternal(a2, a3, a4, c2, c3, c4, d2, d3, d4);
    M[Z, X]:= MatrixDetInternal(a2, a3, a4, b2, b3, b4, d2, d3, d4);
    M[W, X]:=-MatrixDetInternal(a2, a3, a4, b2, b3, b4, c2, c3, c4);

    M[X, Y]:=-MatrixDetInternal(b1, b3, b4, c1, c3, c4, d1, d3, d4);
    M[Y, Y]:= MatrixDetInternal(a1, a3, a4, c1, c3, c4, d1, d3, d4);
    M[Z, Y]:=-MatrixDetInternal(a1, a3, a4, b1, b3, b4, d1, d3, d4);
    M[W, Y]:= MatrixDetInternal(a1, a3, a4, b1, b3, b4, c1, c3, c4);

    M[X, Z]:= MatrixDetInternal(b1, b2, b4, c1, c2, c4, d1, d2, d4);
    M[Y, Z]:=-MatrixDetInternal(a1, a2, a4, c1, c2, c4, d1, d2, d4);
    M[Z, Z]:= MatrixDetInternal(a1, a2, a4, b1, b2, b4, d1, d2, d4);
    M[W, Z]:=-MatrixDetInternal(a1, a2, a4, b1, b2, b4, c1, c2, c4);

    M[X, W]:=-MatrixDetInternal(b1, b2, b3, c1, c2, c3, d1, d2, d3);
    M[Y, W]:= MatrixDetInternal(a1, a2, a3, c1, c2, c3, d1, d2, d3);
    M[Z, W]:=-MatrixDetInternal(a1, a2, a3, b1, b2, b3, d1, d2, d3);
    M[W, W]:= MatrixDetInternal(a1, a2, a3, b1, b2, b3, c1, c2, c3);
end;
{ @end $4A4C3C }

procedure AdjointMatrix(var M : TAffineMatrix);
var
   a1, a2, a3,
   b1, b2, b3,
   c1, c2, c3: Single;
begin
   a1:= M[X, X]; a2:= M[X, Y]; a3:= M[X, Z];
   b1:= M[Y, X]; b2:= M[Y, Y]; b3:= M[Y, Z];
   c1:= M[Z, X]; c2:= M[Z, Y]; c3:= M[Z, Z];
   M[X, X]:= (b2*c3-c2*b3);
   M[Y, X]:=-(b1*c3-c1*b3);
   M[Z, X]:= (b1*c2-c1*b2);

   M[X, Y]:=-(a2*c3-c2*a3);
   M[Y, Y]:= (a1*c3-c1*a3);
   M[Z, Y]:=-(a1*c2-c1*a2);

   M[X, Z]:= (a2*b3-b2*a3);
   M[Y, Z]:=-(a1*b3-b1*a3);
   M[Z, Z]:= (a1*b2-b1*a2);
end;

procedure ScaleMatrix(var M : TAffineMatrix; const factor : Single);
var
   i : Integer;
begin
   for i:=0 to 2 do begin
      M[I, 0]:=M[I, 0] * Factor;
      M[I, 1]:=M[I, 1] * Factor;
      M[I, 2]:=M[I, 2] * Factor;
   end;
end;

{ @routine $4A4F8C ScaleMatrix }
procedure ScaleMatrix(var M: TMatrix; const factor: Single);
var
   i : Integer;
begin
   for i:=0 to 3 do begin
      M[I, 0]:=M[I, 0] * Factor;
      M[I, 1]:=M[I, 1] * Factor;
      M[I, 2]:=M[I, 2] * Factor;
      M[I, 3]:=M[I, 3] * Factor;
   end;
end;
{ @end $4A4F8C }

procedure TranslateMatrix(var M : TMatrix; const v : TAffineVector);
begin
   M[3][0]:=M[3][0]+v[0];
   M[3][1]:=M[3][1]+v[1];
   M[3][2]:=M[3][2]+v[2];
end;

{ @routine $4A4FC8 TranslateMatrix }
procedure TranslateMatrix(var M: TMatrix; const v: TVector);
begin
   M[3][0]:=M[3][0]+v[0];
   M[3][1]:=M[3][1]+v[1];
   M[3][2]:=M[3][2]+v[2];
end;
{ @end $4A4FC8 }

{ @routine $4A4FE8 NormalizeMatrix }
procedure NormalizeMatrix(var M: TMatrix);
begin
   M[0][3]:=0; NormalizeVector(M[0]);
   M[1][3]:=0; NormalizeVector(M[1]);
   M[2]:=VectorCrossProduct(M[0], M[1]);
   M[0]:=VectorCrossProduct(M[1], M[2]);
   M[3]:=WHmgVector;
end;
{ @end $4A4FE8 }

procedure TransposeMatrix(var M: TAffineMatrix);
var
   f : Single;
begin
   f:=M[0, 1]; M[0, 1]:=M[1, 0]; M[1, 0]:=f;
   f:=M[0, 2]; M[0, 2]:=M[2, 0]; M[2, 0]:=f;
   f:=M[1, 2]; M[1, 2]:=M[2, 1]; M[2, 1]:=f;
end;

{ @routine $4A5048 TransposeMatrix }
procedure TransposeMatrix(var M: TMatrix);
var
   f : Single;
begin
   f:=M[0, 1]; M[0, 1]:=M[1, 0]; M[1, 0]:=f;
   f:=M[0, 2]; M[0, 2]:=M[2, 0]; M[2, 0]:=f;
   f:=M[0, 3]; M[0, 3]:=M[3, 0]; M[3, 0]:=f;
   f:=M[1, 2]; M[1, 2]:=M[2, 1]; M[2, 1]:=f;
   f:=M[1, 3]; M[1, 3]:=M[3, 1]; M[3, 1]:=f;
   f:=M[2, 3]; M[2, 3]:=M[3, 2]; M[3, 2]:=f;
end;
{ @end $4A5048 }

{ @routine $4A50B8 InvertMatrix }
procedure InvertMatrix(var M: TMatrix);
var
   det : Single;
begin
   det:=MatrixDeterminant(M);
   if Abs(Det)<EPSILON then
      M:=IdentityHmgMatrix
   else begin
      AdjointMatrix(M);
      ScaleMatrix(M, 1/det);
   end;
end;
{ @end $4A50B8 }

procedure InvertMatrix(var M : TAffineMatrix);
var
   det : Single;
begin
   det:=MatrixDeterminant(M);
   if Abs(Det)<EPSILON then
      M:=IdentityMatrix
   else begin
      AdjointMatrix(M);
      ScaleMatrix(M, 1/det);
   end;
end;

{ @routine $4A5110 transpose_scale_m33 }
procedure transpose_scale_m33(const src: TMatrix; var dest: TMatrix; var scale: Single);
begin

{$IFDEF CPUX86_64}
   dest[0][0] := src[0][0] * scale;
   dest[1][0] := src[0][1] * scale;
   dest[2][0] := src[0][2] * scale;
   dest[0][1] := src[1][0] * scale;
   dest[1][1] := src[1][1] * scale;
   dest[2][1] := src[1][2] * scale;
   dest[0][2] := src[2][0] * scale;
   dest[1][2] := src[2][1] * scale;
   dest[2][2] := src[2][2] * scale;
{$ELSE}
   asm

      fld   dword ptr [ecx]
      fld   st(0)
      fmul  dword ptr [eax]
      fstp  dword ptr [edx]

      fld   st(0)
      fmul  dword ptr [eax+4]
      fstp  dword ptr [edx+16]

      fmul  dword ptr [eax+8]
      fstp  dword ptr [edx+32]

      fld   dword ptr [ecx]
      fld   st(0)
      fmul  dword ptr [eax+16]
      fstp  dword ptr [edx+4]

      fld   st(0)
      fmul  dword ptr [eax+20]
      fstp  dword ptr [edx+20]

      fmul  dword ptr [eax+24]
      fstp  dword ptr [edx+36]

      fld   dword ptr [ecx]
      fld   st(0)
      fmul  dword ptr [eax+32]
      fstp  dword ptr [edx+8]

      fld   st(0)
      fmul  dword ptr [eax+36]
      fstp  dword ptr [edx+24]

      fmul  dword ptr [eax+40]
      fstp  dword ptr [edx+40]
   end;
{$ENDIF}

end;
{ @end $4A5110 }

{ @routine $4A5158 AnglePreservingMatrixInvert }
function AnglePreservingMatrixInvert(const mat: TMatrix): TMatrix;
var
   scale : Single;
begin
   scale:=VectorNorm(mat[0]);

   if Abs(scale)<EPSILON then begin

      Result:=IdentityHmgMatrix;
      Exit;
   end else begin

      scale:=1.0/scale;
   end;

   Result[0][3]:=0.0;
   Result[1][3]:=0.0;
   Result[2][3]:=0.0;
   Result[3][3]:=1.0;

   transpose_scale_m33(mat, Result, scale);

   Result[3][0]:=-( Result[0][0]*mat[3][0]
                   +Result[1][0]*mat[3][1]
                   +Result[2][0]*mat[3][2]);
   Result[3][1]:=-( Result[0][1]*mat[3][0]
                   +Result[1][1]*mat[3][1]
                   +Result[2][1]*mat[3][2]);
   Result[3][2]:=-( Result[0][2]*mat[3][0]
                   +Result[1][2]*mat[3][1]
                   +Result[2][2]*mat[3][2]);
end;
{ @end $4A5158 }

{ @routine $4A5218 MatrixDecompose }
function MatrixDecompose(const M: TMatrix; var Tran: TTransformations): Boolean;
var
   I, J: Integer;
   LocMat, pmat, invpmat, transpmat : TMatrix;
   prhs, psol: TVector;
   row0, row1, row2 : TAffineVector;
   f : Single;
begin
  Result:=False;
  locmat:=M;

  if locmat[3, 3] = 0 then Exit;
  for I:=0 to 3 do
    for J:=0 to 3 do
      locmat[I, J]:=locmat[I, J] / locmat[3, 3];

  pmat:=locmat;
  for I:=0 to 2 do pmat[I, 3]:=0;
  pmat[3, 3]:=1;

  if MatrixDeterminant(pmat) = 0 then Exit;

  if (locmat[0, 3] <> 0) or (locmat[1, 3] <> 0) or (locmat[2, 3] <> 0) then begin

    prhs[0]:=locmat[0, 3];
    prhs[1]:=locmat[1, 3];
    prhs[2]:=locmat[2, 3];
    prhs[3]:=locmat[3, 3];

    invpmat:=pmat;
    InvertMatrix(invpmat);
    TransposeMatrix(invpmat);
    // The native perspective branch reads this separate, uninitialized matrix.
    psol:=VectorTransform(prhs, transpmat);

    Tran[ttPerspectiveX]:=psol[0];
    Tran[ttPerspectiveY]:=psol[1];
    Tran[ttPerspectiveZ]:=psol[2];
    Tran[ttPerspectiveW]:=psol[3];

    locmat[0, 3]:=0;
    locmat[1, 3]:=0;
    locmat[2, 3]:=0;
    locmat[3, 3]:=1;
  end else begin

    Tran[ttPerspectiveX]:=0;
    Tran[ttPerspectiveY]:=0;
    Tran[ttPerspectiveZ]:=0;
    Tran[ttPerspectiveW]:=0;
  end;

  for I:=0 to 2 do begin
    Tran[TTransType(Ord(ttTranslateX) + I)]:=locmat[3, I];
    locmat[3, I]:=0;
  end;

  SetVector(row0, locmat[0]);
  SetVector(row1, locmat[1]);
  SetVector(row2, locmat[2]);

  Tran[ttScaleX]:=VectorNorm(row0);
  VectorScale(row0, RSqrt(Tran[ttScaleX]));

  Tran[ttShearXY]:=VectorDotProduct(row0, row1);
  f:=-Tran[ttShearXY];
  CombineVector(row1, row0, f);

  Tran[ttScaleY]:=VectorNorm(row1);
  VectorScale(row1, RSqrt(Tran[ttScaleY]));
  Tran[ttShearXY]:=Tran[ttShearXY]/Tran[ttScaleY];

  Tran[ttShearXZ]:=VectorDotProduct(row0, row2);
  f:=-Tran[ttShearXZ];
  CombineVector(row2, row0, f);
  Tran[ttShearYZ]:=VectorDotProduct(row1, row2);
  f:=-Tran[ttShearYZ];
  CombineVector(row2, row1, f);

  Tran[ttScaleZ]:=VectorNorm(row2);
  VectorScale(row2, RSqrt(Tran[ttScaleZ]));
  Tran[ttShearXZ]:=Tran[ttShearXZ] / tran[ttScaleZ];
  Tran[ttShearYZ]:=Tran[ttShearYZ] / Tran[ttScaleZ];

  if VectorDotProduct(row0, VectorCrossProduct(row1, row2)) < 0 then begin
    for I:=0 to 2 do
      Tran[TTransType(Ord(ttScaleX) + I)]:=-Tran[TTransType(Ord(ttScaleX) + I)];
    NegateVector(row0);
    NegateVector(row1);
    NegateVector(row2);
  end;

  Tran[ttRotateY]:=ArcSin(-row0[2]);
  if cos(Tran[ttRotateY]) <> 0 then begin
    Tran[ttRotateX]:=ArcTan2(row1[2], row2[2]);
    Tran[ttRotateZ]:=ArcTan2(row0[1], row0[0]);
  end else begin
    tran[ttRotateX]:=ArcTan2(row1[0], row1[1]);
    tran[ttRotateZ]:=0;
  end;

  Result:=True;
end;
{ @end $4A5218 }

{ @routine $4A5654 CalcPlaneNormal }
function CalcPlaneNormal(const p1, p2, p3: TAffineVector): TAffineVector;
var
   v1, v2 : TAffineVector;
begin
   VectorSubtract(p2, p1, v1);
   VectorSubtract(p3, p1, v2);
   VectorCrossProduct(v1, v2, Result);
   NormalizeVector(Result);
end;
{ @end $4A5654 }

{ @routine $4A569C CalcPlaneNormalTo3 }
procedure CalcPlaneNormal(const p1, p2, p3: TAffineVector; var vr: TAffineVector); // @identity CalcPlaneNormalTo3
var
   v1, v2 : TAffineVector;
begin
   VectorSubtract(p2, p1, v1);
   VectorSubtract(p3, p1, v2);
   VectorCrossProduct(v1, v2, vr);
   NormalizeVector(vr);
end;
{ @end $4A569C }

{ @routine $4A56E4 CalcPlaneNormal4To3 }
procedure CalcPlaneNormal(const P1, P2, P3: TVector; var Normal: TAffineVector); // @identity CalcPlaneNormal4To3
var
  V1, V2: TVector;
begin
  VectorSubtract(P2, P1, V1);
  VectorSubtract(P3, P1, V2);
  VectorCrossProduct(V1, V2, Normal);
  NormalizeVector(Normal);
end;
{ @end $4A56E4 }

{ @routine $4A572C PlaneMake }
function PlaneMake(const point, normal: TAffineVector): THmgPlane;
begin
   PAffineVector(@Result)^:=normal;
   Result[3]:=-VectorDotProduct(point, normal);
end;
{ @end $4A572C }

{ @routine $4A5758 PlaneMake4 }
function PlaneMake(const point, normal: TVector): THmgPlane; // @identity PlaneMake4
begin
   PAffineVector(@Result)^:=PAffineVector(@normal)^;
   Result[3]:=-VectorDotProduct(PAffineVector(@point)^, PAffineVector(@normal)^);
end;
{ @end $4A5758 }

{ @routine $4A5784 PlaneMake3Points }
function PlaneMake(const p1, p2, p3 : TAffineVector) : THmgPlane; // @identity PlaneMake3Points
begin
   CalcPlaneNormal(p1, p2, p3, PAffineVector(@Result)^);
   Result[3]:=-VectorDotProduct(p1, PAffineVector(@Result)^);
end;
{ @end $4A5784 }

function PlaneMake(const p1, p2, p3 : TVector) : THmgPlane;
begin
   CalcPlaneNormal(p1, p2, p3, PAffineVector(@Result)^);
   Result[3]:=-VectorDotProduct(p1, PAffineVector(@Result)^);
end;

procedure SetPlane(var dest : TDoubleHmgPlane; const src : THmgPlane); // @identity SetDoublePlane
begin
   dest[0]:=src[0];
   dest[1]:=src[1];
   dest[2]:=src[2];
   dest[3]:=src[3];
end;

{ @routine $4A57B4 NormalizePlane }
procedure NormalizePlane(var Plane: TVector);
var
  Scale: Single;
begin
{$IFDEF CPUX86_64}
  Scale := 1.0 / System.Sqrt(Plane[0] * Plane[0] + Plane[1] * Plane[1] + Plane[2] * Plane[2] + Plane[3] * Plane[3]);
  Plane[0] := Plane[0] * Scale;
  Plane[1] := Plane[1] * Scale;
  Plane[2] := Plane[2] * Scale;
  Plane[3] := Plane[3] * Scale;
{$ELSE}
  Scale := RSqrt(Plane[0] * Plane[0] + Plane[1] * Plane[1] + Plane[2] * Plane[2] + Plane[3] * Plane[3]);
  ScaleVector(Plane, Scale);
{$ENDIF}
end;
{ @end $4A57B4 }

{ @routine $4A57F4 PlaneEvaluatePoint3 }
function PlaneEvaluatePoint(const plane: THmgPlane; const point: TAffineVector): Single; // @identity PlaneEvaluatePoint3
{$IFDEF CPUX86_64}
begin
  Result := plane[0] * point[0] + plane[1] * point[1] + plane[2] * point[2] + plane[3];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FMUL DWORD PTR [EDX]
      FLD DWORD PTR [EAX + 4]
      FMUL DWORD PTR [EDX + 4]
      FADDP
      FLD DWORD PTR [EAX + 8]
      FMUL DWORD PTR [EDX + 8]
      FADDP
      FLD DWORD PTR [EAX + 12]
      FADDP

end;
{$ENDIF}
{ @end $4A57F4 }

{ @routine $4A5810 PlaneEvaluatePoint }
function PlaneEvaluatePoint(const plane: THmgPlane; const point: TVector): Single;
{$IFDEF CPUX86_64}
begin
  Result := plane[0] * point[0] + plane[1] * point[1] + plane[2] * point[2] + plane[3];
end;
{$ELSE}
asm
      FLD DWORD PTR [EAX]
      FMUL DWORD PTR [EDX]
      FLD DWORD PTR [EAX + 4]
      FMUL DWORD PTR [EDX + 4]
      FADDP
      FLD DWORD PTR [EAX + 8]
      FMUL DWORD PTR [EDX + 8]
      FADDP
      FLD DWORD PTR [EAX + 12]
      FADDP

end;
{$ENDIF}
{ @end $4A5810 }

{ @routine $4A582C PlaneEvaluate }
function PlaneEvaluatePoint1(const Plane: TVector4f; const V: TVector3f): Single; // @identity PlaneEvaluate
begin
  Result := (Plane[0] * V[0] + Plane[1] * V[1] + Plane[2] * V[2] + Plane[3]) /
    Sqrt(Sqr(Plane[0]) + Sqr(Plane[1]) + Sqr(Plane[2]));
end;
{ @end $4A582C }

{ @routine $4A5884 PlaneEvaluatePoint1 }
function PlaneEvaluatePoint1(const Plane, Point: TVector4f): Single;
begin
  Result := (Plane[0] * Point[0] + Plane[1] * Point[1] + Plane[2] * Point[2] + Plane[3]) /
    Sqrt(Sqr(Plane[0]) + Sqr(Plane[1]) + Sqr(Plane[2]));
end;
{ @end $4A5884 }

{ @routine $4A58DC PointBehindPlane }
function PointIsInHalfSpace(const Point, PlanePoint, PlaneNormal: TVector4f): Boolean; // @identity PointBehindPlane
begin
{$IFDEF CPUX86_64}
  Result := ((Point[0] - PlanePoint[0]) * PlaneNormal[0] +
             (Point[1] - PlanePoint[1]) * PlaneNormal[1] +
             (Point[2] - PlanePoint[2]) * PlaneNormal[2]) > 0;
{$ELSE}
  Result := PointPlaneDistance(Point, PlanePoint, PlaneNormal) > 0;
{$ENDIF}
end;
{ @end $4A58DC }

{ @routine $4A5904 PointIsInHalfSpace }
function PointIsInHalfSpace(const point, planePoint, planeNormal: TAffineVector): Boolean;
begin
{$IFDEF CPUX86_64}
   Result := ((point[0] - planePoint[0]) * planeNormal[0] +
              (point[1] - planePoint[1]) * planeNormal[1] +
              (point[2] - planePoint[2]) * planeNormal[2]) > 0;
{$ELSE}
   Result:=(PointPlaneDistance(point, planePoint, planeNormal)>0);
{$ENDIF}
end;
{ @end $4A5904 }

{ @routine $4A592C PointPlaneDistance }
function PointPlaneDistance(const point, planePoint, planeNormal: TVector): Single;
begin
   Result:= (point[0]-planePoint[0])*planeNormal[0]
           +(point[1]-planePoint[1])*planeNormal[1]
           +(point[2]-planePoint[2])*planeNormal[2];
end;
{ @end $4A592C }

{ @routine $4A5954 PointPlaneDistance3 }
function PointPlaneDistance(const point, planePoint, planeNormal: TAffineVector): Single; // @identity PointPlaneDistance3
begin
   Result:= (point[0]-planePoint[0])*planeNormal[0]
           +(point[1]-planePoint[1])*planeNormal[1]
           +(point[2]-planePoint[2])*planeNormal[2];
end;
{ @end $4A5954 }

{ @routine $4A597C PointLineClosestPoint }
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TVector3f): TVector3f;
var
  W: TAffineVector;
  C1, C2, T: Double;
begin
  W := VectorSubtract(Point, LinePoint);
  C1 := VectorDotProduct(W, LineDirection);
  C2 := VectorDotProduct(LineDirection, LineDirection);
{$IFDEF CPUX86_64}
  if C2 = 0 then
  begin
    Result := LinePoint;
    Exit;
  end;
{$ENDIF}
  T := C1 / C2;
  Result := VectorAdd(LinePoint, VectorScale(LineDirection, T));
end;
{ @end $4A597C }

{ @routine $4A59E8 PointLineDistance }
function PointLineDistance(const Point, LinePoint, LineDirection: TVector3f): Single;
var
   pb : TAffineVector;
begin
   pb:=PointLineClosestPoint(Point, LinePoint, LineDirection);
   Result:=VectorDistance(Point, pb);
end;
{ @end $4A59E8 }

{ @routine $4A5A20 PointSegmentClosestPoint }
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector;
var
  W, V: TAffineVector;
  C1, C2, T: Double;
begin
  V := VectorSubtract(SegmentStop, SegmentStart);
  W := VectorSubtract(Point, SegmentStart);
  C1 := VectorDotProduct(W, V);
  C2 := VectorDotProduct(V, V);
{$IFDEF CPUX86_64}
  if C2 = 0 then
  begin
    Result := SegmentStart;
    Exit;
  end;
{$ENDIF}
  T := C1 / C2;
  if T > 1 then T := 1 else if T < 0 then T := 0;
  Result := VectorAdd(SegmentStart, VectorScale(V, T));
end;
{ @end $4A5A20 }

{ @routine $4A5AD4 PointSegmentDistance }
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TVector3f): Single;
var
   pb : TAffineVector;
begin
   pb:=PointSegmentClosestPoint(Point, SegmentStart, SegmentStop);
   Result:=VectorDistance(Point, pb);
end;
{ @end $4A5AD4 }

{ @routine $4A5B0C ClosestSegmentPoints }
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Segment0Closest, Segment1Closest: TAffineVector); // @identity ClosestSegmentPoints
const
  cSMALL_NUM = 0.000000001;
var
  u, v,w : TAffineVector;
  uSquared,uv,vSquared,smalld,e, largeD, sc, sn, sD, tc, tN, tD : single;
begin
  VectorSubtract(S0Stop, S0Start, u);
  VectorSubtract(S1Stop, S1Start, v);
  VectorSubtract(S0Start, S1Start, w);

  uSquared := VectorDotProduct(u,u);
  uv := VectorDotProduct(u,v);
  vSquared := VectorDotProduct(v,v);
  smalld := VectorDotProduct(u,w);
  e := VectorDotProduct(v,w);
  largeD := uSquared*vSquared - uv*uv;

  sD := largeD;
  tD := largeD;

  if LargeD<cSMALL_NUM then
  begin
    sN := 0.0;
    sD := 1.0;
    tN := e;
    tD := vSquared;
  end else
  begin
    sN := (uv*e - vSquared*smallD);
    tN := (uSquared*e - uv*smallD);
    if (sN < 0.0) then
    begin
      sN := 0.0;
      tN := e;
      tD := vSquared;
    end
    else if (sN > sD) then
    begin
      sN := sD;
      tN := e + uv;
      tD := vSquared;
    end;
  end;

  if (tN < 0.0) then
  begin
      tN := 0.0;

      if (-smalld < 0.0) then
          sN := 0.0
      else if (-smalld > uSquared) then
          sN := sD
      else
      begin
          sN := -smalld;
          sD := uSquared;
      end;
  end
  else if (tN > tD) then
  begin
      tN := tD;

      if ((-smallD + uv) < 0.0) then
          sN := 0
      else if ((-smallD + uv) > uSquared) then
          sN := sD
      else
      begin
          sN := (-smallD + uv);
          sD := uSquared;
      end;
   end;

  if abs(sN) < cSMALL_NUM then
    sc := 0
  else
    sc := sN/sD;

  if abs(tN) < cSMALL_NUM then
    tc := 0
  else
    tc := tN/tD;

  Segment0Closest := VectorAdd(S0Start, VectorScale(u, sc));
  Segment1Closest := VectorAdd(S1Start, VectorScale(v, tc));
end;
{ @end $4A5B0C }

{ @routine $4A5D98 SegmentSegmentDistance }
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TVector3f): Single;
var
  Pb0, PB1 : TAffineVector;
begin
  SegmentSegmentClosestPoint(S0Start, S0Stop, S1Start, S1Stop, PB0, PB1);
  result := VectorDistance(PB0, PB1);
end;
{ @end $4A5D98 }

{ @routine $4A5DCC QuaternionMake }
function QuaternionMake(Imaginary: array of Single; RealPart: Single): TQuaternion;
{$IFDEF CPUX86_64}
var
  I, Count: Integer;
begin
  Result.ImagPart[0] := 0;
  Result.ImagPart[1] := 0;
  Result.ImagPart[2] := 0;
  Count := High(Imaginary) + 1;
  if Count > 3 then
    Count := 3;
  for I := 0 to Count - 1 do
    Result.ImagPart[I] := Imaginary[I];
  Result.RealPart := RealPart;
end;
{$ELSE}
asm
  push edi
  push esi
  mov edi, ecx
  mov esi, eax
  mov ecx, edx
  inc ecx
  rep movsd
  mov eax, RealPart
  mov [edi], eax
  pop esi
  pop edi
end;
{$ENDIF}
{ @end $4A5DCC }

function QuaternionConjugate(const Q : TQuaternion) : TQuaternion;
begin
   Result.ImagPart[0]:=-Q.ImagPart[0];
   Result.ImagPart[1]:=-Q.ImagPart[1];
   Result.ImagPart[2]:=-Q.ImagPart[2];
   Result.RealPart:=Q.RealPart;
end;

{ @routine $4A5DE8 QuaternionMagnitude }
function QuaternionMagnitude(const q: TQuaternion): Single;
begin
   Result:=Sqrt(VectorNorm(q.ImagPart)+Sqr(q.RealPart));
end;
{ @end $4A5DE8 }

{ @routine $4A5E10 NormalizeQuaternion }
procedure NormalizeQuaternion(var q: TQuaternion);
var
   m, f : Single;
begin
   m:=QuaternionMagnitude(q);
   if m>EPSILON2 then begin
      f:=1/m;
      ScaleVector(q.ImagPart, f);
      q.RealPart:=q.RealPart*f;
   end else q:=IdentityQuaternion;
end;
{ @end $4A5E10 }

function QuaternionFromPoints(const V1, V2: TAffineVector): TQuaternion;
begin
   Result.ImagPart:=VectorCrossProduct(V1, V2);
   Result.RealPart:=Sqrt((VectorDotProduct(V1, V2) + 1)/2);
end;

function QuaternionFromMatrix(const mat : TMatrix) : TQuaternion;
// the matrix must be a rotation matrix!
var
   traceMat, s : Extended;
begin
   traceMat := 1 + mat[0,0] + mat[1,1] + mat[2,2];
   if traceMat>EPSILON2 then begin
      s:=Sqrt(traceMat)*2;
      Result.ImagPart[0]:=(mat[1,2]-mat[2,1])/s;
      Result.ImagPart[1]:=(mat[2,0]-mat[0,2])/s;
      Result.ImagPart[2]:=(mat[0,1]-mat[1,0])/s;
      Result.RealPart   :=0.25*s;
   end else if (mat[0,0]>mat[1,1]) and (mat[0,0]>mat[2,2]) then begin  // Row 0:
      s:=Sqrt(MaxFloat(EPSILON2, 1+mat[0,0]-mat[1,1]-mat[2,2]))*2;
      Result.ImagPart[0]:=0.25*s;
      Result.ImagPart[1]:=(mat[0,1]+mat[1,0])/s;
      Result.ImagPart[2]:=(mat[2,0]+mat[0,2])/s;
      Result.RealPart   :=(mat[1,2]-mat[2,1])/s;
   end else if (mat[1,1]>mat[2,2]) then begin  // Row 1:
      s:=Sqrt(MaxFloat(EPSILON2, 1+mat[1,1]-mat[0,0]-mat[2,2]))*2;
      Result.ImagPart[0]:=(mat[0,1]+mat[1,0])/s;
      Result.ImagPart[1]:=0.25*s;
      Result.ImagPart[2]:=(mat[1,2]+mat[2,1])/s;
      Result.RealPart   :=(mat[2,0]-mat[0,2])/s;
   end else begin  // Row 2:
      s:=Sqrt(MaxFloat(EPSILON2, 1+mat[2,2]-mat[0,0]-mat[1,1]))*2;
      Result.ImagPart[0]:=(mat[2,0]+mat[0,2])/s;
      Result.ImagPart[1]:=(mat[1,2]+mat[2,1])/s;
      Result.ImagPart[2]:=0.25*s;
      Result.RealPart   :=(mat[0,1]-mat[1,0])/s;
   end;
   NormalizeQuaternion(Result);
end;

{ @routine $4A5E6C QuaternionMultiply }
function QuaternionMultiply(const qL, qR: TQuaternion): TQuaternion;
var
   Temp : TQuaternion;
begin
   Temp.RealPart:=qL.RealPart * qR.RealPart - qL.ImagPart[X] * qR.ImagPart[X]
                  - qL.ImagPart[Y] * qR.ImagPart[Y] - qL.ImagPart[Z] * qR.ImagPart[Z];
   Temp.ImagPart[X]:=qL.RealPart * qR.ImagPart[X] + qL.ImagPart[X] * qR.RealPart
                     + qL.ImagPart[Y] * qR.ImagPart[Z] - qL.ImagPart[Z] * qR.ImagPart[Y];
   Temp.ImagPart[Y]:=qL.RealPart * qR.ImagPart[Y] + qL.ImagPart[Y] * qR.RealPart
                     + qL.ImagPart[Z] * qR.ImagPart[X] - qL.ImagPart[X] * qR.ImagPart[Z];
   Temp.ImagPart[Z]:=qL.RealPart * qR.ImagPart[Z] + qL.ImagPart[Z] * qR.RealPart
                     + qL.ImagPart[X] * qR.ImagPart[Y] - qL.ImagPart[Y] * qR.ImagPart[X];
   Result:=Temp;
end;
{ @end $4A5E6C }

{ @routine $4A5F08 QuaternionToMatrix }
function QuaternionToMatrix(quat: TQuaternion): TMatrix;
var
   w, x, y, z, xx, xy, xz, xw, yy, yz, yw, zz, zw: Single;
begin
   NormalizeQuaternion(quat);
   w := quat.RealPart;
   x := quat.ImagPart[0];
   y := quat.ImagPart[1];
   z := quat.ImagPart[2];
   xx := x * x;
   xy := x * y;
   xz := x * z;
   xw := x * w;
   yy := y * y;
   yz := y * z;
   yw := y * w;
   zz := z * z;
   zw := z * w;
   Result[0, 0] := 1 - 2 * ( yy + zz );
   Result[1, 0] :=     2 * ( xy - zw );
   Result[2, 0] :=     2 * ( xz + yw );
   Result[3, 0] := 0;
   Result[0, 1] :=     2 * ( xy + zw );
   Result[1, 1] := 1 - 2 * ( xx + zz );
   Result[2, 1] :=     2 * ( yz - xw );
   Result[3, 1] := 0;
   Result[0, 2] :=     2 * ( xz - yw );
   Result[1, 2] :=     2 * ( yz + xw );
   Result[2, 2] := 1 - 2 * ( xx + yy );
   Result[3, 2] := 0;
   Result[0, 3] := 0;
   Result[1, 3] := 0;
   Result[2, 3] := 0;
   Result[3, 3] := 1;
end;
{ @end $4A5F08 }

function QuaternionToAffineMatrix(quat : TQuaternion) : TAffineMatrix;
var
   w, x, y, z, xx, xy, xz, xw, yy, yz, yw, zz, zw: Single;
begin
   NormalizeQuaternion(quat);
   w := quat.RealPart;
   x := quat.ImagPart[0];
   y := quat.ImagPart[1];
   z := quat.ImagPart[2];
   xx := x * x;
   xy := x * y;
   xz := x * z;
   xw := x * w;
   yy := y * y;
   yz := y * z;
   yw := y * w;
   zz := z * z;
   zw := z * w;
   Result[0, 0] := 1 - 2 * ( yy + zz );
   Result[1, 0] :=     2 * ( xy - zw );
   Result[2, 0] :=     2 * ( xz + yw );
   Result[0, 1] :=     2 * ( xy + zw );
   Result[1, 1] := 1 - 2 * ( xx + zz );
   Result[2, 1] :=     2 * ( yz - xw );
   Result[0, 2] :=     2 * ( xz - yw );
   Result[1, 2] :=     2 * ( yz + xw );
   Result[2, 2] := 1 - 2 * ( xx + yy );
end;

{ @routine $4A609C QuaternionFromAngleAxis }
function QuaternionFromAngleAxis(const angle: Single; const axis: TAffineVector): TQuaternion;
var
   f, s, c : Single;
begin
   SinCos(DegToRad(angle*0.5), s, c);
    Result.RealPart:=c;
   f:=s/VectorLength(axis);
   Result.ImagPart[0]:=axis[0]*f;
   Result.ImagPart[1]:=axis[1]*f;
   Result.ImagPart[2]:=axis[2]*f;
end;
{ @end $4A609C }

function QuaternionFromRollPitchYaw(const r, p, y : Single) : TQuaternion;
var
   qp, qy : TQuaternion;
begin
   Result:=QuaternionFromAngleAxis(r, ZVector);
   qp:=QuaternionFromAngleAxis(p, XVector);
   qy:=QuaternionFromAngleAxis(y, YVector);

   Result:=QuaternionMultiply(qp, Result);
   Result:=QuaternionMultiply(qy, Result);
end;

{ @routine $4A61C8 QuaternionFromEuler }
function QuaternionFromEuler(const X, Y, Z: Single; EulerOrder: TEulerOrder): TQuaternion;

var
   gimbalLock: Boolean;
   quat1, quat2: TQuaternion;

   // @nested $4A610C EulerToQuat
   function EulerToQuat(const X, Y, Z: Single; EulerOrder: TEulerOrder): TQuaternion; // @addr $4A610C
   const
      cOrder : array [TEulerOrder] of array [1..3] of Byte =
         ( (1, 2, 3), (1, 3, 2), (2, 1, 3),
           (3, 1, 2), (2, 3, 1), (3, 2, 1) ); // @addr $8F4C18
   var
      q : array [1..3] of TQuaternion;
   begin
      q[cOrder[eulerOrder][1]]:=QuaternionFromAngleAxis(X, XVector);
      q[cOrder[eulerOrder][2]]:=QuaternionFromAngleAxis(Y, YVector);
      q[cOrder[eulerOrder][3]]:=QuaternionFromAngleAxis(Z, ZVector);
      Result:=QuaternionMultiply(q[2], q[3]);
      Result:=QuaternionMultiply(q[1], Result);
   end;

const
   SMALL_ANGLE = 0.001;
begin
   NormalizeDegAngle(x);
   NormalizeDegAngle(y);
   NormalizeDegAngle(z);
   case EulerOrder of
      eulXYZ, eulZYX: GimbalLock := Abs(Abs(y) - 90.0) <= EPSILON2;
      eulYXZ, eulZXY: GimbalLock := Abs(Abs(x) - 90.0) <= EPSILON2;
      eulXZY, eulYZX: GimbalLock := Abs(Abs(z) - 90.0) <= EPSILON2;
   else

      gimbalLock:=False;
   end;
   if gimbalLock then begin
      case EulerOrder of
        eulXYZ, eulZYX: quat1 := EulerToQuat(x, y - SMALL_ANGLE, z, EulerOrder);
        eulYXZ, eulZXY: quat1 := EulerToQuat(x - SMALL_ANGLE, y, z, EulerOrder);
        eulXZY, eulYZX: quat1 := EulerToQuat(x, y, z - SMALL_ANGLE, EulerOrder);
      end;
      case EulerOrder of
        eulXYZ, eulZYX: quat2 := EulerToQuat(x, y + SMALL_ANGLE, z, EulerOrder);
        eulYXZ, eulZXY: quat2 := EulerToQuat(x + SMALL_ANGLE, y, z, EulerOrder);
        eulXZY, eulYZX: quat2 := EulerToQuat(x, y, z + SMALL_ANGLE, EulerOrder);
      end;
      Result := QuaternionSlerp(quat1, quat2, 0.5);
   end else begin
      Result := EulerToQuat(x, y, z, EulerOrder);
   end;
end;
{ @end $4A61C8 }

procedure QuaternionToPoints(const Q: TQuaternion; var ArcFrom, ArcTo: TAffineVector);
var
   s : Single;
begin
   s:=Sqrt(Q.ImagPart[X]*Q.ImagPart[X]+Q.ImagPart[Y]*Q.ImagPart[Y]);
   if s=0 then
      SetAffineVector(ArcFrom, 0, 1, 0)
   else begin
      SetAffineVector(ArcFrom, -Q.ImagPart[Y]/s, Q.ImagPart[X]/s, 0);
   end;
   ArcTo[X]:=Q.RealPart*ArcFrom[X]-Q.ImagPart[Z]*ArcFrom[Y];
   ArcTo[Y]:=Q.RealPart*ArcFrom[Y]+Q.ImagPart[Z]*ArcFrom[X];
   ArcTo[Z]:=Q.ImagPart[X]*ArcFrom[Y]-Q.ImagPart[Y]*ArcFrom[X];
   if Q.RealPart<0 then
      SetAffineVector(ArcFrom, -ArcFrom[X], -ArcFrom[Y], 0);
end;

function LnXP1(X: Extended): Extended;
{$IFDEF CPUX86_64}
var
  U: Extended;
begin
  U := 1.0 + X;
  if U = 1.0 then
    Result := X
  else
    Result := System.Ln(U) * (X / (U - 1.0));
end;
{$ELSE}
asm
  FLDLN2
  MOV AX, WORD PTR [X+8]
  FLD X
  CMP AX, $3FFD
  JB @@Small
  FLD1
  FADDP ST(1), ST
  FYL2X
  JMP @@Done
@@Small:
  FYL2XP1
@@Done:
  FWAIT
end;
{$ENDIF}

function Log10(X: Extended): Extended;
{$IFDEF CPUX86_64}
begin
  Result := System.Ln(X) * 0.43429448190325182765;
end;
{$ELSE}
asm
  FLDLG2
  FLD X
  FYL2X
end;
{$ENDIF}

function Log2(X: Extended): Extended;
{$IFDEF CPUX86_64}
begin
  Result := System.Ln(X) * 1.44269504088896340736;
end;
{$ELSE}
asm
  FLD1
  FLD X
  FYL2X
end;
{$ENDIF}

{ @routine $4A63D4 Log2 }
function Log2(X: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Ln(X) * 1.44269504088896340736;
end;
{$ELSE}
asm
        FLD1
        FLD     X
        FYL2X

end;
{$ENDIF}
{ @end $4A63D4 }

function LogN(Base, X: Extended): Extended;
{$IFDEF CPUX86_64}
begin
  Result := System.Ln(X) / System.Ln(Base);
end;
{$ELSE}
asm
  FLD1
  FLD X
  FYL2X
  FLD1
  FLD Base
  FYL2X
  FDIVP ST(1), ST
end;
{$ENDIF}

{ @routine $4A63E4 IntPower }
function IntPower(Base: Extended; Exponent: Integer): Extended;
{$IFDEF CPUX86_64}
var
  Y: LongWord;
  B: Extended;
begin
  Result := 1.0;
  if Exponent = 0 then
    Exit;
  if Exponent < 0 then
    Y := LongWord(-Int64(Exponent))
  else
    Y := LongWord(Exponent);
  B := Base;
  while Y > 0 do begin
    if (Y and 1) <> 0 then
      Result := Result * B;
    Y := Y shr 1;
    if Y > 0 then
      B := B * B;
  end;
  if Exponent < 0 then
    Result := 1.0 / Result;
end;
{$ELSE}
asm
  MOV ECX, EAX
  CDQ
  FLD1
  XOR EAX, EDX
  SUB EAX, EDX
  JZ @@Done
  FLD Base
  JMP @@Test
@@Square:
  FMUL ST, ST
@@Test:
  SHR EAX, 1
  JNB @@Square
  FMUL ST(1), ST
  JNZ @@Square
  FSTP ST
  CMP ECX, 0
  JGE @@Done
  FLD1
  FDIVRP ST(1), ST
@@Done:
end;
{$ENDIF}
{ @end $4A63E4 }

{ @routine $4A6410 PowerSingle }
function Power(Base, Exponent: Single): Single; // @identity PowerSingle
begin
  if PInteger(@Exponent)^ = 0 then Result := cOne
  else if (PInteger(@Base)^ = 0) and (Exponent > cZero) then Result := cZero
  else if RoundInt(Exponent) = Exponent then Result := Power(Base, Round(Exponent))
  else Result := Exp(Exponent * Ln(Base));
end;
{ @end $4A6410 }

{ @routine $4A648C Power }
function Power(Base: Single; Exponent: Integer): Single;
{$IFDEF CPUX86_64}
var
  Y: LongWord;
  B: Single;
begin
  Result := 1.0;
  if Exponent = 0 then
    Exit;
  if Exponent < 0 then
    Y := LongWord(-Int64(Exponent))
  else
    Y := LongWord(Exponent);
  B := Base;
  while Y > 0 do begin
    if (Y and 1) <> 0 then
      Result := Result * B;
    Y := Y shr 1;
    if Y > 0 then
      B := B * B;
  end;
  if Exponent < 0 then
    Result := 1.0 / Result;
end;
{$ELSE}
asm
        mov     ecx, eax
        cdq
        fld1                      { Result:=1 }
        xor     eax, edx
        sub     eax, edx          { eax:=Abs(Exponent) }
        jz      @@3
        fld     Base
        jmp     @@2
@@1:    fmul    ST, ST            { X:=Base * Base }
@@2:    shr     eax,1
        jnc     @@1
        fmul    ST(1),ST          { Result:=Result * X }
        jnz     @@1
        fstp    st                { pop X from FPU stack }
        cmp     ecx, 0
        jge     @@3
        fld1
        fdivrp                    { Result:=1 / Result }
@@3:

end;
{$ENDIF}
{ @end $4A648C }

{ @routine $4A64B8 DegToRadExtended }
function DegToRad(Value: Extended): Extended; // @identity DegToRadExtended
begin
   Result:=Value*(PI/180);
end;
{ @end $4A64B8 }

{ @routine $4A64E4 DegToRad }
function DegToRad(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := Value * cPIdiv180;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EBP+8]
      FMUL cPIdiv180

end;
{$ENDIF}
{ @end $4A64E4 }

{ @routine $4A64F4 RadToDegExtended }
function RadToDeg(Value: Extended): Extended; // @identity RadToDegExtended
begin
   Result:=Value*(180/PI);
end;
{ @end $4A64F4 }

{ @routine $4A6520 RadToDeg }
function RadToDeg(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := Value * c180divPI;
end;
{$ELSE}
asm
      FLD  DWORD PTR [EBP+8]
      FMUL c180divPI

end;
{$ENDIF}
{ @end $4A6520 }

{ @routine $4A6530 NormalizeAngle }
function NormalizeAngle(angle: Single): Single;
begin
   Result:=angle-Int(angle*cInv2PI)*c2PI;
   if Result>PI then
      Result:=Result-2*PI
   else if Result<-PI then
      Result:=Result+2*PI;
end;
{ @end $4A6530 }

{ @routine $4A65BC NormalizeAngleDegrees }
function NormalizeDegAngle(Angle: Single): Single; // @identity NormalizeAngleDegrees
begin
  Result := Angle - Int(Angle * cInv360) * c360;
  if Result > c180 then
    Result := Result - c360
  else if Result < -c180 then
    Result := Result + c360;
end;
{ @end $4A65BC }

{ @routine $4A6624 SinCosExtended }
procedure SinCos(Angle: Extended; var Sine, Cosine: Extended); // @identity SinCosExtended
{$IFDEF CPUX86_64}
begin
  Sine := System.Sin(Angle);
  Cosine := System.Cos(Angle);
end;
{$ELSE}
asm
   FLD  Angle
   FSINCOS
   FSTP TBYTE PTR [EDX]    // cosine
   FSTP TBYTE PTR [EAX]    // sine

end;
{$ENDIF}
{ @end $4A6624 }

{$IFNDEF WIN64}
procedure SinCos(Angle: Double; var Sine, Cosine: Double);
{$IFDEF CPUX86_64}
begin
  Sine := System.Sin(Angle);
  Cosine := System.Cos(Angle);
end;
{$ELSE}
asm
  FLD Angle
  FSINCOS
  FSTP QWORD PTR [EDX]
  FSTP QWORD PTR [EAX]
end;
{$ENDIF}
{$ENDIF}

{ @routine $4A6634 SinCosSingle }
procedure SinCos(const Theta: Single; var Sin, Cos: Single); // @identity SinCosSingle
{$IFDEF CPUX86_64}
var
  D, R, R2, S, C: Double;
  K: Int64;
begin
  D := Theta;
  if System.Abs(D) < 1000000.0 then
  begin
    K := System.Round(D * 0.636619772367581343075535);
    R := (D - K * 1.57079632673412561417) - K * 6.07710050650619224932e-11;
    R2 := R * R;
    S := R * (1.0 + R2 * (-1.66666666666666324e-1 + R2 * (8.33333333332248946e-3 +
      R2 * (-1.98412698298579493e-4 + R2 * 2.75573137070700676e-6))));
    C := 1.0 + R2 * (-0.5 + R2 * (4.16666666666666019e-2 + R2 * (-1.38888888888741096e-3 +
      R2 * (2.48015872894767294e-5 - R2 * 2.75573143513906633e-7))));
    case K and 3 of
      0: begin Sin := S;  Cos := C;  end;
      1: begin Sin := C;  Cos := -S; end;
      2: begin Sin := -S; Cos := -C; end;
    else
      begin Sin := -C; Cos := S; end;
    end;
  end
  else
  begin
    Sin := System.Sin(D);
    Cos := System.Cos(D);
  end;
end;
{$ELSE}
asm
   FLD  Theta
   FSINCOS
   FSTP DWORD PTR [EDX]    // cosine
   FSTP DWORD PTR [EAX]    // sine

end;
{$ENDIF}
{ @end $4A6634 }

procedure SinCos(Angle, Radius: Double; var Sine, Cosine: Extended);
{$IFDEF CPUX86_64}
begin
  Sine := System.Sin(Angle) * Radius;
  Cosine := System.Cos(Angle) * Radius;
end;
{$ELSE}
asm
  FLD Angle
  FSINCOS
  FMUL Radius
  FSTP TBYTE PTR [EDX]
  FMUL Radius
  FSTP TBYTE PTR [EAX]
end;
{$ENDIF}

{$IFNDEF WIN64}
procedure SinCos(Angle, Radius: Double; var Sine, Cosine: Double);
{$IFDEF CPUX86_64}
begin
  Sine := System.Sin(Angle) * Radius;
  Cosine := System.Cos(Angle) * Radius;
end;
{$ELSE}
asm
  FLD Angle
  FSINCOS
  FMUL Radius
  FSTP QWORD PTR [EDX]
  FMUL Radius
  FSTP QWORD PTR [EAX]
end;
{$ENDIF}
{$ENDIF}

{ @routine $4A6644 SinCosRadius }
procedure SinCos(const theta, radius: Single; var Sin, Cos: Single); // @identity SinCosRadius
{$IFDEF CPUX86_64}
var
  S, C: Single;
begin
  SinCos(theta, S, C);
  Sin := S * radius;
  Cos := C * radius;
end;
{$ELSE}
asm
   FLD  theta
   FSINCOS
   FMUL radius
   FSTP DWORD PTR [EDX]    // cosine
   FMUL radius
   FSTP DWORD PTR [EAX]    // sine

end;
{$ENDIF}
{ @end $4A6644 }


{ @routine $4A665C PrepareSinCosCache }
procedure PrepareSinCosCache(var S, C: array of Single; StartAngle, StopAngle: Single);
var
  I: Integer;
  D, Alpha, Beta: Single;
begin
  StopAngle := StopAngle + 1E-5;
  if High(S) > Low(S) then
    D := cPIdiv180 * (StopAngle - StartAngle) / (High(S) - Low(S))
  else
    D := 0;
  if High(S) - Low(S) < 1000 then
  begin
    Alpha := 2 * Sqr(Sin(D * 0.5));
    Beta := Sin(D);
    SinCos(StartAngle, S[Low(S)], C[Low(S)]);
    for I := Low(S) to High(S) - 1 do
    begin
      C[I + 1] := C[I] - Alpha * C[I] - Beta * S[I];
      S[I + 1] := S[I] - Alpha * S[I] + Beta * C[I];
    end;
  end
  else
    for I := Low(S) to High(S) do
      SinCos((I - Low(S)) * D + StartAngle, S[I], C[I]);
end;
{ @end $4A665C }

{ @routine $4A677C ArcCosExtended }
function ArcCos(const x: Extended): Extended; // @identity ArcCosExtended
begin
   Result:=ArcTan2(Sqrt(1 - Sqr(X)), X);
end;
{ @end $4A677C }

{ @routine $4A67B8 ArcCos }
function ArcCos(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := ArcTan2(System.Sqrt(1.0 - Value * Value), Value);
end;
{$ELSE}
asm
      FLD   Value
      FMUL  ST, ST
      FSUBR cOne
      FSQRT
      FLD   Value
      FPATAN

end;
{$ENDIF}
{ @end $4A67B8 }

{ @routine $4A67D4 ArcSinExtended }
function ArcSin(const x: Extended): Extended; // @identity ArcSinExtended
begin
   Result:=ArcTan2(X, Sqrt(1 - Sqr(X)))
end;
{ @end $4A67D4 }

{ @routine $4A6810 ArcSinSingle }
function ArcSin(Value: Single): Single; // @identity ArcSinSingle
{$IFDEF CPUX86_64}
begin
  Result := ArcTan2(Value, System.Sqrt(1.0 - Value * Value));
end;
{$ELSE}
asm
      FLD   Value
      FLD   ST
      FMUL  ST, ST
      FSUBR cOne
      FSQRT
      FPATAN

end;
{$ENDIF}
{ @end $4A6810 }

{ @routine $4A6828 ArcTan2Extended }
function ArcTan2(const y, x: Extended): Extended; // @identity ArcTan2Extended
{$IFDEF CPUX86_64}
begin
  if x > 0 then
    Result := System.ArcTan(y / x)
  else if x < 0 then begin
    if y >= 0 then
      Result := System.ArcTan(y / x) + Pi
    else
      Result := System.ArcTan(y / x) - Pi;
  end else begin
    if y > 0 then
      Result := Pi * 0.5
    else if y < 0 then
      Result := -Pi * 0.5
    else
      Result := 0;
  end;
end;
{$ELSE}
asm
      FLD  Y
      FLD  X
      FPATAN

end;
{$ENDIF}
{ @end $4A6828 }

{ @routine $4A6838 ArcTan2Single }
function ArcTan2(const y, x: Single): Single; // @identity ArcTan2Single
{$IFDEF CPUX86_64}
var
  DX, DY: Double;
begin
  DX := x;
  DY := y;
  if DX > 0 then
    Result := System.ArcTan(DY / DX)
  else if DX < 0 then begin
    if DY >= 0 then
      Result := System.ArcTan(DY / DX) + Pi
    else
      Result := System.ArcTan(DY / DX) - Pi;
  end else begin
    if DY > 0 then
      Result := cPiDiv2
    else if DY < 0 then
      Result := -cPiDiv2
    else
      Result := 0;
  end;
end;
{$ELSE}
asm
      FLD  Y
      FLD  X
      FPATAN

end;
{$ENDIF}
{ @end $4A6838 }

{ @routine $4A6848 FastArcTan2 }
function FastArcTan2(y, x: Single): Single;
const
  cEpsilon: Single = 1e-10; // @addr $8F4C2C
var
   abs_y : Single;
begin
   abs_y:=Abs(y)+cEpsilon;      // prevent 0/0 condition
   if y<0 then begin
      if x>=0 then
         Result:=cPIdiv4*(x-abs_y)/(x+abs_y)-cPIdiv4
      else Result:=cPIdiv4*(x+abs_y)/(abs_y-x)-c3PIdiv4;
   end else begin
      if x>=0 then
         Result:=cPIdiv4-cPIdiv4*(x-abs_y)/(x+abs_y)
      else Result:=c3PIdiv4-cPIdiv4*(x+abs_y)/(abs_y-x);
   end;
end;
{ @end $4A6848 }

{ @routine $4A6914 Tangent }
function Tan(Value: Extended): Extended; // @identity Tangent
{$IFDEF CPUX86_64}
begin
  Result := System.Sin(Value) / System.Cos(Value);
end;
{$ELSE}
asm
      FLD  Value
      FPTAN
      FSTP ST(0)      // FPTAN pushes 1.0 after result

end;
{$ENDIF}
{ @end $4A6914 }

{ @routine $4A6924 TanSingle }
function Tan(Value: Single): Single; // @identity TanSingle
{$IFDEF CPUX86_64}
begin
  Result := System.Sin(Value) / System.Cos(Value);
end;
{$ELSE}
asm
      FLD  Value
      FPTAN
      FSTP ST(0)      // FPTAN pushes 1.0 after result

end;
{$ENDIF}
{ @end $4A6924 }

function Cotan(X: Extended): Extended;
{$IFDEF CPUX86_64}
begin
  Result := System.Cos(X) / System.Sin(X);
end;
{$ELSE}
asm
  FLD X
  FPTAN
  FDIVRP ST(1), ST
end;
{$ENDIF}

function Cotan(X: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := System.Cos(X) / System.Sin(X);
end;
{$ELSE}
asm
  FLD X
  FPTAN
  FDIVRP ST(1), ST
end;
{$ENDIF}

{$IFNDEF CPUX86_64}
procedure RegisterBasedExp; forward;
{$ENDIF}

function Sinh(X: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := (System.Exp(X) - System.Exp(-X)) * 0.5;
end;
{$ELSE}
asm
  FLD X
  CALL RegisterBasedExp
  FLD X
  FCHS
  CALL RegisterBasedExp
  FSUBP ST(1), ST
  FMUL cOneDotFive
end;
{$ENDIF}

function Sinh(X: Double): Double;
{$IFDEF CPUX86_64}
begin
  Result := (System.Exp(X) - System.Exp(-X)) * 0.5;
end;
{$ELSE}
asm
  FLD X
  CALL RegisterBasedExp
  FLD X
  FCHS
  CALL RegisterBasedExp
  FSUBP ST(1), ST
  FMUL cOneDotFive
end;
{$ENDIF}

function Cosh(X: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := (System.Exp(X) + System.Exp(-X)) * 0.5;
end;
{$ELSE}
asm
  FLD X
  CALL RegisterBasedExp
  FLD X
  FCHS
  CALL RegisterBasedExp
  FADDP ST(1), ST
  FMUL cOneDotFive
end;
{$ENDIF}

function Cosh(X: Double): Double;
{$IFDEF CPUX86_64}
begin
  Result := (System.Exp(X) + System.Exp(-X)) * 0.5;
end;
{$ELSE}
asm
  FLD X
  CALL RegisterBasedExp
  FLD X
  FCHS
  CALL RegisterBasedExp
  FADDP ST(1), ST
  FMUL cOneDotFive
end;
{$ENDIF}

{ @routine $4A6934 RSqrt }
function RSqrt(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := 1.0 / System.Sqrt(Value);
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU
@@3DNow:
      lea eax, [ebp+8]
      movd mm0, [eax]
      pfrsqrt  mm1, mm0

      movq     mm2, mm1
      pfmul    mm1, mm1
      pfrsqit1 mm1, mm0
      pfrcpit2 mm1, mm2

      movd [eax], mm1
      femms
      fld dword ptr [eax]
      jmp @@End

@@FPU:
      fld Value
      fsqrt
      fld1
      fdivr
@@End:

end;
{$ENDIF}
{ @end $4A6934 }

function ISqrt(i : Integer) : Integer;
{$IFDEF CPUX86_64}
begin
  Result := System.Round(System.Sqrt(i));
end;
{$ELSE}
asm
      push     eax
      test     vSIMD, 1
      jz @@FPU
@@3DNow:
      db $0F,$6E,$04,$24       /// movd     mm0, [esp]
      db $0F,$0F,$C8,$0D       /// pi2fd    mm1, mm0
      db $0F,$0F,$D1,$97       /// pfrsqrt  mm2, mm1
      db $0F,$0F,$DA,$96       /// pfrcp    mm3, mm2
      db $0F,$0F,$E3,$1D       /// pf2id    mm4, mm3
      db $0F,$7E,$24,$24       /// movd     [esp], mm4
      db $0F,$0E               /// femms
      pop      eax
      ret
@@FPU:
      fild     dword ptr [esp]
      fsqrt
      fistp    dword ptr [esp]
      pop      eax

end;
{$ENDIF}

function ILength(X, Y: Integer): Integer;
{$IFDEF CPUX86_64}
var
  DX, DY: Double;
begin
  DX := X;
  DY := Y;
  Result := System.Round(System.Sqrt(DX * DX + DY * DY));
end;
{$ELSE}
asm
  PUSH EDX
  PUSH EAX
  FILD DWORD PTR [ESP]
  FMUL ST, ST
  FILD DWORD PTR [ESP+4]
  FMUL ST, ST
  FADDP ST(1), ST
  FSQRT
  FISTP DWORD PTR [ESP+4]
  POP EDX
  POP EAX
end;
{$ENDIF}

function ILength(X, Y, Z: Integer): Integer;
{$IFDEF CPUX86_64}
var
  DX, DY, DZ: Double;
begin
  DX := X;
  DY := Y;
  DZ := Z;
  Result := System.Round(System.Sqrt(DX * DX + DY * DY + DZ * DZ));
end;
{$ELSE}
asm
  PUSH ECX
  PUSH EDX
  PUSH EAX
  FILD DWORD PTR [ESP]
  FMUL ST, ST
  FILD DWORD PTR [ESP+4]
  FMUL ST, ST
  FADDP ST(1), ST
  FILD DWORD PTR [ESP+8]
  FMUL ST, ST
  FADDP ST(1), ST
  FSQRT
  FISTP DWORD PTR [ESP+8]
  POP ECX
  POP EDX
  POP EAX
end;
{$ENDIF}

{ @routine $4A6970 RLength }
function RLength(x, y: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := 1.0 / System.Sqrt(x * x + y * y);
end;
{$ELSE}
asm
      fld  x
      fmul x
      fld  y
      fmul y
      fadd
      fsqrt
      fld1
      fdivr

end;
{$ENDIF}
{ @end $4A6970 }

{$IFNDEF CPUX86_64}
procedure RegisterBasedExp;
asm
  FLDL2E
  FMULP ST(1), ST
  FLD ST(0)
  FRNDINT
  FSUB ST(1), ST
  FXCH ST(1)
  F2XM1
  FLD1
  FADDP ST(1), ST
  FSCALE
  FSTP ST(1)
end;
{$ENDIF}

procedure RandomPointOnSphere(var p : TAffineVector);
var
   t, w : Single;
begin
   p[2]:=2*Random-1;
   t:=2*PI*Random;
   w:=Sqrt(1-p[2]*p[2]);
   SinCos(t, w, p[1], p[0]);
end;

function Trunc64(X: Extended): Int64;
{$IFDEF CPUX86_64}
begin
  Result := System.Trunc(X);
end;
{$ELSE}
asm
  SUB ESP, 12
  FSTCW [ESP]
  FLDCW cwChop
  FLD X
  FISTP QWORD PTR [ESP+4]
  FLDCW [ESP]
  POP ECX
  POP EAX
  POP EDX
end;
{$ENDIF}

{ @routine $4A698C TruncSingle }
function Trunc(Value: Single): Integer; // @identity TruncSingle
{$IFDEF CPUX86_64}
begin
  Result := System.Trunc(Value);
end;
{$ELSE}
asm
      SUB     ESP,8
      FSTCW   [ESP]
      FLDCW   cwChop
      FLD     Value
      FISTP   dword ptr [ESP+4]
      FLDCW   [ESP]
      POP     ECX
      POP     EAX
end;
{$ENDIF}
{ @end $4A698C }

{ @routine $4A69AC IntExtended }
function Int(v: Extended): Extended; // @identity IntExtended
{$IFDEF CPUX86_64}
begin
  Result := System.Int(v);
end;
{$ELSE}
asm
      SUB     ESP,4
      FSTCW   [ESP]
      FLDCW   cwChop
      FLD     v
      FRNDINT
      FLDCW   [ESP]
      ADD     ESP,4
end;
{$ENDIF}
{ @end $4A69AC }

function Int(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  if System.Abs(Value) < 8388608.0 then
    Result := System.Trunc(Value)
  else
    Result := Value;
end;
{$ELSE}
asm
  SUB ESP, 4
  FSTCW [ESP]
  FLDCW cwChop
  FLD Value
  FRNDINT
  FLDCW [ESP]
  ADD ESP, 4
end;
{$ENDIF}

{ @routine $4A69CC RoundInt }
function RoundInt(Value: Single): Single;
{$IFDEF CPUX86_64}
begin
  if System.Abs(Value) >= 8388608.0 then
    Result := Value
  else
    Result := System.Round(Value);
end;
{$ELSE}
asm
  FLD Value
  FRNDINT
end;
{$ENDIF}
{ @end $4A69CC }

function RoundInt(Value: Extended): Extended;
{$IFDEF CPUX86_64}
begin
  if System.Abs(Value) >= 4503599627370496.0 then
    Result := Value
  else
    Result := System.Round(Value);
end;
{$ELSE}
asm
  FLD Value
  FRNDINT
end;
{$ENDIF}

{ @routine $4A69D8 FracExtended }
function Frac(v: Extended): Extended; // @identity FracExtended
{$IFDEF CPUX86_64}
begin
  Result := System.Frac(v);
end;
{$ELSE}
asm
      SUB     ESP,4
      FSTCW   [ESP]
      FLDCW   cwChop
      FLD     v
      FLD     ST
      FRNDINT
      FSUB
      FLDCW   [ESP]
      ADD     ESP,4
end;
{$ENDIF}
{ @end $4A69D8 }

{ @routine $4A69FC FracSingle }
function Frac(v: Single): Single; // @identity FracSingle
{$IFDEF CPUX86_64}
begin
  if System.Abs(v) < 8388608.0 then
    Result := v - System.Trunc(v)
  else
    Result := System.Frac(v);
end;
{$ELSE}
asm
      SUB     ESP,4
      FSTCW   [ESP]
      FLDCW   cwChop
      FLD     v
      FLD     ST
      FRNDINT
      FSUB
      FLDCW   [ESP]
      ADD     ESP,4
end;
{$ENDIF}
{ @end $4A69FC }

{ @routine $4A6A20 FracVector3 }
function Frac(V: TAffineVector): TAffineVector; // @identity FracVector3
begin
  Result[0] := Frac(V[0]);
  Result[1] := Frac(V[1]);
  Result[2] := Frac(V[2]);
end;
{ @end $4A6A20 }

function Frac(V: TVector): TVector;
begin
  Result[0] := Frac(V[0]);
  Result[1] := Frac(V[1]);
  Result[2] := Frac(V[2]);
  Result[3] := Frac(V[3]);
end;

function Round64(Value: Single): Int64;
{$IFDEF CPUX86_64}
begin
  Result := System.Round(Value);
end;
{$ELSE}
asm
  SUB ESP, 8
  FLD Value
  FISTP QWORD PTR [ESP]
  POP EAX
  POP EDX
end;
{$ENDIF}

function Round64(Value: Extended): Int64;
{$IFDEF CPUX86_64}
begin
  Result := System.Round(Value);
end;
{$ELSE}
asm
  FLD Value
  FISTP QWORD PTR [Value]
  MOV EAX, DWORD PTR [Value]
  MOV EDX, DWORD PTR [Value+4]
end;
{$ENDIF}

{ @routine $4A6A5C Round }
function Round(Value: Single): Integer;
{$IFDEF CPUX86_64}
begin
  Result := System.Round(Value);
end;
{$ELSE}
asm
      FLD     Value
      FISTP   DWORD PTR [Value]     // use Value as storage to place the result
      MOV     EAX, [Value]
end;
{$ENDIF}
{ @end $4A6A5C }

function Ceil64(v : Extended) : Int64;
begin
{$IFDEF CPUX86_64}
   Result := System.Trunc(v);
   if v > Result then
      Inc(Result);
{$ELSE}
   if Frac(v)>0 then
      Result:=System.Trunc(v)+1
   else Result:=System.Trunc(v);
{$ENDIF}
end;

{ @routine $4A6A6C CeilSingle }
function Ceil(Value: Single): Integer; // @identity CeilSingle
{$IFDEF CPUX86_64}
begin
  Result := System.Trunc(Value);
  if Value > Result then
    Inc(Result);
end;
{$ELSE}
asm
  SUB ESP, 8
  FSTCW [ESP]
  FLDCW cwChop
  FLD Value
  FLD ST
  FRNDINT
  FIST dword ptr [ESP+4]
  FSUBP ST(1), ST
  FLDCW [ESP]
  POP ECX
  FCOMP cZero
  FSTSW AX
  SAHF
  POP EAX
  JNB @@Done
  INC EAX
@@Done:
end;
{$ENDIF}
{ @end $4A6A6C }

function Floor64(v : Extended) : Int64;
begin
{$IFDEF CPUX86_64}
   Result := System.Trunc(v);
   if v < Result then
      Dec(Result);
{$ELSE}
  if Frac(v)<0 then
      Result:=System.Trunc(v)-1
   else Result:=System.Trunc(v);
{$ENDIF}
end;

{ @routine $4A6AA0 FloorSingle }
function Floor(Value: Single): Integer; // @identity FloorSingle
{$IFDEF CPUX86_64}
begin
  Result := System.Trunc(Value);
  if Value < Result then
    Dec(Result);
end;
{$ELSE}
asm
  SUB ESP, 8
  FSTCW [ESP]
  FLDCW cwChop
  FLD Value
  FLD ST
  FRNDINT
  FIST dword ptr [ESP+4]
  FSUBP ST(1), ST
  FLDCW [ESP]
  POP ECX
  FCOMP cZero
  FSTSW AX
  SAHF
  POP EAX
  JNB @@Done
  DEC EAX
@@Done:
end;
{$ENDIF}
{ @end $4A6AA0 }

{ @routine $4A6AD4 FloorRoundedSingle }
function FastFloor(Value: Single): Integer; // @identity FloorRoundedSingle
begin
  Result := Round(Value);
  if Result > Value then Result := Result - 1;
end;
{ @end $4A6AD4 }

{ @routine $4A6AF8 Sign }
function Sign(Value: Single): Integer;
begin
   if Value<0 then
      Result:=-1
   else if Value>0 then
      Result:=1
   else Result:=0;
end;
{ @end $4A6AF8 }

function ScaleAndRound(Value: Integer; var Scale: Single): Integer;
{$IFDEF CPUX86_64}
begin
  Result := System.Round(Value * Scale);
end;
{$ELSE}
asm
  PUSH EAX
  FILD DWORD PTR [ESP]
  FMUL DWORD PTR [EDX]
  FISTP DWORD PTR [ESP]
  POP EAX
end;
{$ENDIF}

{ @routine $4A6B30 IsInRange }
function IsInRange(Value, Lower, Upper: Single): Boolean;
begin
   if Lower<Upper then
      Result:=(Lower<=Value) and (Value<=Upper)
   else Result:=(Upper<=Value) and (Value<=Lower);
end;
{ @end $4A6B30 }

function IsInRange(const x, a, b : Double) : Boolean;
begin
   if a<b then
      Result:=(a<=x) and (x<=b)
   else Result:=(b<=x) and (x<=a);
end;

function IsInCube(const p, d : TAffineVector) : Boolean;
begin
   Result:=    ((p[0]>=-d[0]) and (p[0]<=d[0]))
           and ((p[1]>=-d[1]) and (p[1]<=d[1]))
           and ((p[2]>=-d[2]) and (p[2]<=d[2]));
end;

function IsInCube(const p, d : TVector) : Boolean;
begin
   Result:=    ((p[0]>=-d[0]) and (p[0]<=d[0]))
           and ((p[1]>=-d[1]) and (p[1]<=d[1]))
           and ((p[2]>=-d[2]) and (p[2]<=d[2]));
end;

function CloseEnough(A, B, Epsilon: Single): Boolean;
begin
  Result := Abs(A - B) < Epsilon;
end;

function MinFloat(values : PSingleArray; nbItems : Integer) : Single;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]<values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

function MinFloat(values : PDoubleArray; nbItems : Integer) : Double;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]<values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

function MinFloat(values : PExtendedArray; nbItems : Integer) : Extended;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]<values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

{ @routine $4A6B7C MinFloat }
function MinFloat(A, B: Single): Single;
begin
  if A < B then Result := A else Result := B;
end;
{ @end $4A6B7C }

function MinFloat(const v : array of Single) : Single;
var
   i : Integer;
begin
   if Length(v)>0 then begin
      Result:=v[0];
      for i:=1 to High(v) do
         if v[i]<Result then Result:=v[i];
   end else Result:=0;
end;

{$IFNDEF WIN64}
function MinFloat(const v1, v2 : Double) : Double;
begin
   if v1<v2 then
      Result:=v1
   else Result:=v2;

end;
{$ENDIF}

{ @routine $4A6BA4 MinExtended }
function MinFloat(A, B: Extended): Extended; // @identity MinExtended
begin
  if A < B then Result := A
  else Result := B;
end;
{ @end $4A6BA4 }

function MinFloat(const v1, v2, v3 : Single) : Single;
begin
   if v1<=v2 then
      if v1<=v3 then
         Result:=v1
      else if v3<=v2 then
         Result:=v3
      else Result:=v2
   else if v2<=v3 then
      Result:=v2
   else if v3<=v1 then
      Result:=v3
   else result:=v1;

end;

{$IFNDEF WIN64}
function MinFloat(const v1, v2, v3 : Double) : Double;
begin
   if v1<=v2 then
      if v1<=v3 then
         Result:=v1
      else if v3<=v2 then
         Result:=v3
      else Result:=v2
   else if v2<=v3 then
      Result:=v2
   else if v3<=v1 then
      Result:=v3
   else result:=v1;

end;
{$ENDIF}

function MinFloat(const v1, v2, v3 : Extended) : Extended;
begin
   if v1<=v2 then
      if v1<=v3 then
         Result:=v1
      else if v3<=v2 then
         Result:=v3
      else Result:=v2
   else if v2<=v3 then
      Result:=v2
   else if v3<=v1 then
      Result:=v3
   else result:=v1;

end;

function MaxFloat(values : PSingleArray; nbItems : Integer) : Single;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]>values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

function MaxFloat(values : PDoubleArray; nbItems : Integer) : Double;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]>values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

function MaxFloat(values : PExtendedArray; nbItems : Integer) : Extended;
var
   i, k : Integer;
begin
   if nbItems>0 then begin
      k:=0;
      for i:=1 to nbItems-1 do
         if values^[i]>values^[k] then k:=i;
      Result:=values^[k];
   end else Result:=0;
end;

function MaxFloat(const v : array of Single) : Single;
var
   i : Integer;
begin
   if Length(v)>0 then begin
      Result:=v[0];
      for i:=1 to High(v) do
         if v[i]>Result then Result:=v[i];
   end else Result:=0;
end;

{ @routine $4A6BEC MaxFloat }
function MaxFloat(A, B: Single): Single;
begin
  if A > B then Result := A else Result := B;
end;
{ @end $4A6BEC }

{$IFNDEF WIN64}
function MaxFloat(const v1, v2 : Double) : Double;
begin
   if v1>v2 then
      Result:=v1
   else Result:=v2;

end;
{$ENDIF}

{ @routine $4A6C14 MaxExtended }
function MaxFloat(A, B: Extended): Extended; // @identity MaxExtended
begin
  if A > B then Result := A else Result := B;
end;
{ @end $4A6C14 }

{ @routine $4A6C5C MaxFloat3 }
function MaxFloat(const v1, v2, v3: Single): Single; // @identity MaxFloat3
begin
  if v1 >= v2 then
    if v1 >= v3 then Result := v1
    else if v3 >= v2 then Result := v3
    else Result := v2
  else if v2 >= v3 then Result := v2
  else if v3 >= v1 then Result := v3
  else Result := v1;
end;
{ @end $4A6C5C }

{$IFNDEF WIN64}
function MaxFloat(const v1, v2, v3 : Double) : Double;
begin
   if v1>=v2 then
      if v1>=v3 then
         Result:=v1
      else if v3>=v2 then
         Result:=v3
      else Result:=v2
   else if v2>=v3 then
      Result:=v2
   else if v3>=v1 then
      Result:=v3
   else Result:=v1;

end;
{$ENDIF}

function MaxFloat(const v1, v2, v3 : Extended) : Extended;
begin
   if v1>=v2 then
      if v1>=v3 then
         Result:=v1
      else if v3>=v2 then
         Result:=v3
      else Result:=v2
   else if v2>=v3 then
      Result:=v2
   else if v3>=v1 then
      Result:=v3
   else Result:=v1;

end;

{ @routine $4A6CD0 MinInt64 }
function MinInt64(A, B: Int64): Int64;
begin
  if A < B then Result := A else Result := B;
end;
{ @end $4A6CD0 }

function MaxInt64(A, B: Int64): Int64;
begin
  if A > B then Result := A else Result := B;
end;

{ @routine $4A6D10 MinInteger }
function MinInteger(A, B: Integer): Integer;
begin
  if A < B then Result := A else Result := B;
end;
{ @end $4A6D10 }

function MinInteger(const v1, v2 : Cardinal) : Cardinal;
begin
   if v1<v2 then
      Result:=v1
   else Result:=v2;

end;

{ @routine $4A6D18 MaxInteger }
function MaxInteger(A, B: Integer): Integer;
begin
  if A > B then Result := A else Result := B;
end;
{ @end $4A6D18 }

function MaxInteger(const v1, v2 : Cardinal) : Cardinal;
begin
   if v1>v2 then
      Result:=v1
   else Result:=v2;

end;

function MinWord(A, B: Word): Word;
begin
  if A < B then Result := A else Result := B;
end;

function MinWord(A, B: Cardinal): Cardinal;
begin
  if A < B then Result := A else Result := B;
end;

function MaxWord(A, B: Word): Word;
begin
  if A > B then Result := A else Result := B;
end;

function MaxWord(A, B: Cardinal): Cardinal;
begin
  if A > B then Result := A else Result := B;
end;

{ @routine $4A6D20 TriangleArea }
function TriangleArea(const A, B, C: TVector3f): Single;
begin
   Result:=0.5*VectorLength(VectorCrossProduct(VectorSubtract(B, A),
                                               VectorSubtract(C, A)));
end;
{ @end $4A6D20 }

function PolygonArea(const p : PAffineVectorArray; nSides : Integer) : Single;
var
   r : TAffineVector;
   i : Integer;
   p1, p2, p3 : PAffineVector;
begin
   Result:=0;
   if nSides>2 then begin
      RstVector(r);
      p1:=@p[0];
      p2:=@p[1];
      for i:=2 to nSides-1 do begin
         p3:=@p[i];
         AddVector(r, VectorCrossProduct(VectorSubtract(p2^, p1^),
                                         VectorSubtract(p3^, p1^)));
         p2:=p3;
      end;
      Result:=VectorLength(r)*0.5;
   end;
end;

function TriangleSignedArea(const p1, p2, p3 : TAffineVector) : Single;
begin
   Result:=0.5*( (p2[0]-p1[0])*(p3[1]-p1[1])
                -(p3[0]-p1[0])*(p2[1]-p1[1]));
end;

function PolygonSignedArea(const p : PAffineVectorArray; nSides : Integer) : Single;
var
   i : Integer;
   p1, p2, p3 : PAffineVector;
begin
   Result:=0;
   if nSides>2 then begin
      p1:=@(p^[0]);
      p2:=@(p^[1]);
      for i:=2 to nSides-1 do begin
         p3:=@(p^[i]);
         Result:=Result+(p2^[0]-p1^[0])*(p3^[1]-p1^[1])
                       -(p3^[0]-p1^[0])*(p2^[1]-p1^[1]);
         p2:=p3;
      end;
      Result:=Result*0.5;
   end;
end;

procedure ScaleFloatArray(values : PSingleArray; nb : Integer; var factor : Single);
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to nb - 1 do
    values^[I] := values^[I] * factor;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU

      push  edx
      shr   edx, 2
      or    edx, edx
      jz    @@FPU

      db $0F,$6E,$39           /// movd        mm7, [ecx]
      db $0F,$62,$FF           /// punpckldq   mm7, mm7

@@3DNowLoop:
      db $0F,$0D,$48,$40       /// prefetchw [eax+64]
      db $0F,$6F,$00           /// movq  mm0, [eax]
      db $0F,$6F,$48,$08       /// movq  mm1, [eax+8]
      db $0F,$0F,$C7,$B4       /// pfmul mm0, mm7
      db $0F,$0F,$CF,$B4       /// pfmul mm1, mm7
      db $0F,$7F,$00           /// movq  [eax], mm0
      db $0F,$7F,$48,$08       /// movq  [eax+8], mm1

      add   eax, 16
      dec   edx
      jnz   @@3DNowLoop

      pop   edx
      and   edx, 3
      db $0F,$0E               /// femms

@@FPU:
      push  edx
      shr   edx, 1
      or    edx, edx
      jz    @@FPULone

@@FPULoop:
      fld   dword ptr [eax]
      fmul  dword ptr [ecx]
      fstp  dword ptr [eax]
      fld   dword ptr [eax+4]
      fmul  dword ptr [ecx]
      fstp  dword ptr [eax+4]

      add   eax, 8
      dec   edx
      jnz   @@FPULoop

@@FPULone:
      pop   edx
      test  edx, 1
      jz    @@End

      fld   dword ptr [eax]
      fmul  dword ptr [ecx]
      fstp  dword ptr [eax]

@@End:

end;
{$ENDIF}

procedure ScaleFloatArray(var values : TSingleArray; factor : Single);
begin
   if Length(values)>0 then
      ScaleFloatArray(@values[0], Length(values), factor);
end;

procedure OffsetFloatArray(values : PSingleArray; nb : Integer; var delta : Single);
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to nb - 1 do
    values^[I] := values^[I] + delta;
end;
{$ELSE}
asm
      test vSIMD, 1
      jz @@FPU

      push  edx
      shr   edx, 2
      or    edx, edx
      jz    @@FPU

      db $0F,$6E,$39           /// movd  mm7, [ecx]
      db $0F,$62,$FF           /// punpckldq   mm7, mm7

@@3DNowLoop:
      db $0F,$0D,$48,$40       /// prefetchw [eax+64]
      db $0F,$6F,$00           /// movq  mm0, [eax]
      db $0F,$6F,$48,$08       /// movq  mm1, [eax+8]
      db $0F,$0F,$C7,$9E       /// pfadd mm0, mm7
      db $0F,$0F,$CF,$9E       /// pfadd mm1, mm7
      db $0F,$7F,$00           /// movq  [eax], mm0
      db $0F,$7F,$48,$08       /// movq  [eax+8], mm1

      add   eax, 16
      dec   edx
      jnz   @@3DNowLoop

      pop   edx
      and   edx, 3
      db $0F,$0E               /// femms

@@FPU:
      push  edx
      shr   edx, 1
      or    edx, edx
      jz    @@FPULone

@@FPULoop:
      fld   dword ptr [eax]
      fadd  dword ptr [ecx]
      fstp  dword ptr [eax]
      fld   dword ptr [eax+4]
      fadd  dword ptr [ecx]
      fstp  dword ptr [eax+4]

      add   eax, 8
      dec   edx
      jnz   @@FPULoop

@@FPULone:
      pop   edx
      test  edx, 1
      jz    @@End

      fld   dword ptr [eax]
      fadd  dword ptr [ecx]
      fstp  dword ptr [eax]

@@End:

end;
{$ENDIF}

procedure OffsetFloatArray(var values : array of Single; delta : Single);
begin
   if Length(values)>0 then
      ScaleFloatArray(@values[0], Length(values), delta);
end;

procedure OffsetFloatArray(valuesDest, valuesDelta : PSingleArray; nb : Integer);
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to nb - 1 do
    valuesDest^[I] := valuesDest^[I] + valuesDelta^[I];
end;
{$ELSE}
asm
      test  ecx, ecx
      jz    @@End

@@FPULoop:
      dec   ecx
      fld   dword ptr [eax+ecx*4]
      fadd  dword ptr [edx+ecx*4]
      fstp  dword ptr [eax+ecx*4]
      jnz   @@FPULoop

@@End:

end;
{$ENDIF}

{ @routine $4A6D7C MaxXYZComponent4 }
function MaxXYZComponent(const v: TVector): Single; // @identity MaxXYZComponent4
begin
   Result:=MaxFloat(v[0], v[1], v[2]);
end;
{ @end $4A6D7C }

{ @routine $4A6D94 MaxXYZComponent3 }
function MaxXYZComponent(const V: TAffineVector): Single; // @identity MaxXYZComponent3
begin
   Result:=MaxFloat(V[0], V[1], V[2]);
end;
{ @end $4A6D94 }

function MinXYZComponent(const v : TVector) : Single;
begin
   if v[0]<=v[1] then
      if v[0]<=v[2] then
         Result:=v[0]
      else if v[2]<=v[1] then
         Result:=v[2]
      else Result:=v[1]
   else if v[1]<=v[2] then
      Result:=v[1]
   else if v[2]<=v[0] then
      Result:=v[2]
   else Result:=v[0];
end;

function MinXYZComponent(const v : TAffineVector) : Single;
begin
   Result:=MinFloat(v[0], v[1], v[2]);
end;

function MaxAbsXYZComponent(v : TVector) : Single;
begin
   AbsVector(v);
   Result:=MaxXYZComponent(v);
end;

function MinAbsXYZComponent(v : TVector) : Single;
begin
   AbsVector(v);
   Result:=MinXYZComponent(v);
end;

{ @routine $4A6DAC MaxVector }
procedure MaxVector(var v: TVector; const v1: TVector);
begin
   if v1[0]>v[0] then v[0]:=v1[0];
   if v1[1]>v[1] then v[1]:=v1[1];
   if v1[2]>v[2] then v[2]:=v1[2];
   if v1[3]>v[3] then v[3]:=v1[3];
end;
{ @end $4A6DAC }

procedure MaxVector(var v : TAffineVector; const v1 : TAffineVector);
begin
   if v1[0]>v[0] then v[0]:=v1[0];
   if v1[1]>v[1] then v[1]:=v1[1];
   if v1[2]>v[2] then v[2]:=v1[2];
end;

procedure MinVector(var v : TVector; const v1 : TVector);
begin
   if v1[0]<v[0] then v[0]:=v1[0];
   if v1[1]<v[1] then v[1]:=v1[1];
   if v1[2]<v[2] then v[2]:=v1[2];
   if v1[3]<v[3] then v[3]:=v1[3];
end;

procedure MinVector(var v : TAffineVector; const v1 : TAffineVector);
begin
   if v1[0]<v[0] then v[0]:=v1[0];
   if v1[1]<v[1] then v[1]:=v1[1];
   if v1[2]<v[2] then v[2]:=v1[2];
end;

procedure SortArrayAscending(var a : array of Extended);
var
   i, j, m : Integer;
   buf : Double;
begin
   for i:=Low(a) to High(a)-1 do begin
      m:=i;
      for j:=i+1 to High(a) do
         if a[j]<a[m] then m:=j;
      if m<>i then begin
         buf:=a[m];
         a[m]:=a[i];
         a[i]:=buf;
      end;
   end;
end;

{ @routine $4A6DF0 ClampVector }
function ClampVector(const V, Low, High: TVector4f): TVector4f;
begin
  Result[0] := ClampValue(V[0], Low[0], High[0]);
  Result[1] := ClampValue(V[1], Low[1], High[1]);
  Result[2] := ClampValue(V[2], Low[2], High[2]);
  Result[3] := ClampValue(V[3], Low[3], High[3]);
end;
{ @end $4A6DF0 }

{ @routine $4A6E54 ClampInt }
function ClampValue(Value, Minimum, Maximum: Integer): Integer; // @identity ClampInt
begin
  if Value < Minimum then Result := Minimum
  else if Value > Maximum then Result := Maximum
  else Result := Value;
end;
{ @end $4A6E54 }

{ @routine $4A6E64 ClampFloat }
function ClampValue(Value, Minimum, Maximum: Single): Single; // @identity ClampFloat
begin
{$IFNDEF CPUX86_64}
  asm
    test vSIMD, 1
    jz @@Pascal
    movd mm0, Value
    movd mm1, Minimum
    movd mm2, Maximum
    pfmax mm0, mm1
    pfmin mm0, mm2
    movd Value, mm0
    femms
    pop ecx
    fld Value
    pop ebp
    ret 12
@@Pascal:
  end;
{$ENDIF}
  if Value < Minimum then Result := Minimum
  else if Value > Maximum then Result := Maximum
  else Result := Value;
end;
{ @end $4A6E64 }

{ @routine $4A6EC8 ClampValue }
function ClampValue(const aValue, aMin: Single): Single;
begin
   if aValue<aMin then
      Result:=aMin
   else Result:=aValue;
end;
{ @end $4A6EC8 }

function MakeAffineDblVector(var V: array of Double): TAffineDblVector;
{$IFDEF CPUX86_64}
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
end;
{$ELSE}
asm
   push edi
   push esi
   mov  edi, ecx
   mov  esi, eax
   mov  ecx, 6
   rep movsd
   pop  esi
   pop  edi
end;
{$ENDIF}

function MakeDblVector(var v : array of Double) : THomogeneousDblVector;
// creates a vector from given values
// EAX contains address of V
// ECX contains address to result vector
// EDX contains highest index of V

{$IFDEF CPUX86_64}
begin
  Result[0] := v[0];
  Result[1] := v[1];
  Result[2] := v[2];
  Result[3] := v[3];
end;
{$ELSE}
asm
              PUSH EDI
              PUSH ESI
              MOV EDI, ECX
              MOV ESI, EAX
              MOV ECX, 8
              REP MOVSD
              POP ESI
              POP EDI

end;
{$ENDIF}

{ @routine $4A6EF0 PointInPolygon }
function PointInPolygon(const XCoords, YCoords: array of Single; X, Y: Single): Boolean;
var
  I, J: Integer;
begin
  Result := False;
  if High(XCoords) = High(YCoords) then
  begin
    J := High(XCoords);
    for I := 0 to High(XCoords) do
    begin
      if (((YCoords[I] <= Y) and (Y < YCoords[J])) or
          ((YCoords[J] <= Y) and (Y < YCoords[I]))) and
        (X < (XCoords[J] - XCoords[I]) * (Y - YCoords[I]) /
          (YCoords[J] - YCoords[I]) + XCoords[I]) then
        Result := not Result;
      J := I;
    end;
  end;
end;
{ @end $4A6EF0 }

{ @routine $4A6F88 DivMod }
procedure DivMod(dividend: Integer; divisor: Word; var result, remainder: Word);
{$IFDEF CPUX86_64}
begin
  result := LongWord(dividend) div divisor;
  remainder := LongWord(dividend) mod divisor;
end;
{$ELSE}
asm
   push  ebx
   mov   ebx, edx
   mov   edx, eax
   shr   edx, 16
   div   bx
   mov   ebx, remainder
   mov   [ecx], ax
   mov   [ebx], dx
   pop   ebx

end;
{$ENDIF}
{ @end $4A6F88 }

function ConvertRotation(const Angles: TAffineVector): TVector;
{   Rotation of the Angle t about the axis (X, Y, Z) is given by:

     | X^2 + (1-X^2) Cos(t),    XY(1-Cos(t))  +  Z Sin(t), XZ(1-Cos(t))-Y Sin(t) |
 M = | XY(1-Cos(t))-Z Sin(t), Y^2 + (1-Y^2) Cos(t),      YZ(1-Cos(t)) + X Sin(t) |
     | XZ(1-Cos(t)) + Y Sin(t), YZ(1-Cos(t))-X Sin(t),   Z^2 + (1-Z^2) Cos(t)    |

   Rotation about the three axes (Angles a1, a2, a3) can be represented as
   the product of the individual rotation matrices:

      | 1  0       0       | | Cos(a2) 0 -Sin(a2) | |  Cos(a3) Sin(a3) 0 |
      | 0  Cos(a1) Sin(a1) | * | 0       1  0       | * | -Sin(a3) Cos(a3) 0 |
      | 0 -Sin(a1) Cos(a1) | | Sin(a2) 0  Cos(a2) | |  0       0       1 |
	     Mx                       My                     Mz

   We now want to solve for X, Y, Z, and t given 9 equations in 4 unknowns.
   Using the diagonal elements of the two matrices, we get:

      X^2 + (1-X^2) Cos(t) = M[0][0]
      Y^2 + (1-Y^2) Cos(t) = M[1][1]
      Z^2 + (1-Z^2) Cos(t) = M[2][2]

   Adding the three equations, we get:

      X^2  +  Y^2  +  Z^2 - (M[0][0]  +  M[1][1]  +  M[2][2]) =
	 - (3 - X^2 - Y^2 - Z^2) Cos(t)

   Since (X^2  +  Y^2  +  Z^2) = 1, we can rewrite as:

      Cos(t) = (1 - (M[0][0]  +  M[1][1]  +  M[2][2])) / 2

   Solving for t, we get:

      t = Acos(((M[0][0]  +  M[1][1]  +  M[2][2]) - 1) / 2)

    We can substitute t into the equations for X^2, Y^2, and Z^2 above
    to get the values for X, Y, and Z.  To find the proper signs we note
    that:

	2 X Sin(t) = M[1][2] - M[2][1]
	2 Y Sin(t) = M[2][0] - M[0][2]
	2 Z Sin(t) = M[0][1] - M[1][0]
}
var
   Axis1, Axis2: TVector3f;
   M, M1, M2: TMatrix;
   cost, cost1, sint, s1, s2, s3: Single;
   I: Integer;
begin
   // see if we are only rotating about a single Axis
   if Abs(Angles[X]) < EPSILON then begin
      if Abs(Angles[Y]) < EPSILON then begin
         SetVector(Result, 0, 0, 1, Angles[Z]);
         Exit;
      end else if Abs(Angles[Z]) < EPSILON then begin
         SetVector(Result, 0, 1, 0, Angles[Y]);
         Exit;
      end
   end else if (Abs(Angles[Y]) < EPSILON) and (Abs(Angles[Z]) < EPSILON) then begin
      SetVector(Result, 1, 0, 0, Angles[X]);
      Exit;
   end;

   // make the rotation matrix
   Axis1:=XVector;
   M:=CreateRotationMatrix(Axis1, Angles[X]);

   Axis2:=YVector;
   M2:=CreateRotationMatrix(Axis2, Angles[Y]);
   M1:=MatrixMultiply(M, M2);

   Axis2:=ZVector;
   M2:=CreateRotationMatrix(Axis2, Angles[Z]);
   M:=MatrixMultiply(M1, M2);

   cost:=((M[X, X] + M[Y, Y] + M[Z, Z])-1) / 2;
   if cost < -1 then
      cost:=-1
   else if cost > 1 - EPSILON then begin
      // Bad Angle - this would cause a crash
      SetVector(Result, XHmgVector);
      Exit;
   end;

   cost1:=1 - cost;
   SetVector(Result, sqrt((M[X, X]-cost) / cost1),
                     sqrt((M[Y, Y]-cost) / cost1),
                     sqrt((M[Z, Z]-cost) / cost1),
                     arccos(cost));

   sint:=2 * Sqrt(1 - cost * cost); // This is actually 2 Sin(t)

   // Determine the proper signs
   for I:=0 to 7 do begin
     if (I and 1) > 1 then s1:=-1 else s1:=1;
     if (I and 2) > 1 then s2:=-1 else s2:=1;
     if (I and 4) > 1 then s3:=-1 else s3:=1;
     if (Abs(s1 * Result[X] * sint-M[Y, Z] + M[Z, Y]) < EPSILON2)
        and (Abs(s2 * Result[Y] * sint-M[Z, X] + M[X, Z]) < EPSILON2)
        and (Abs(s3 * Result[Z] * sint-M[X, Y] + M[Y, X]) < EPSILON2) then begin
           // We found the right combination of signs
           Result[X]:=Result[X] * s1;
           Result[Y]:=Result[Y] * s2;
           Result[Z]:=Result[Z] * s3;
           Exit;
         end;
   end;
end;

function QuaternionSlerp(const QStart, QEnd: TQuaternion; Spin: Integer; t: Single): TQuaternion;
var
    beta,                   // complementary interp parameter
    theta,                  // Angle between A and B
    sint, cost,             // sine, cosine of theta
    phi: Single;            // theta plus spins
    bflip: Boolean;         // use negativ t?
begin
  // cosine theta
  cost:=VectorAngleCosine(QStart.ImagPart, QEnd.ImagPart);

   // if QEnd is on opposite hemisphere from QStart, use -QEnd instead
   if cost < 0 then begin
      cost:=-cost;
      bflip:=True;
   end else bflip:=False;

   // if QEnd is (within precision limits) the same as QStart,
   // just linear interpolate between QStart and QEnd.
   // Can't do spins, since we don't know what direction to spin.

   if (1 - cost) < EPSILON then
      beta:=1 - t
   else begin
      // normal case
      theta:=arccos(cost);
      phi:=theta + Spin * Pi;
      sint:=sin(theta);
      beta:=sin(theta - t * phi) / sint;
      t:=sin(t * phi) / sint;
   end;

   if bflip then t:=-t;

   // interpolate
   Result.ImagPart[X]:=beta * QStart.ImagPart[X] + t * QEnd.ImagPart[X];
   Result.ImagPart[Y]:=beta * QStart.ImagPart[Y] + t * QEnd.ImagPart[Y];
   Result.ImagPart[Z]:=beta * QStart.ImagPart[Z] + t * QEnd.ImagPart[Z];
   Result.RealPart:=beta * QStart.RealPart + t * QEnd.RealPart;
end;

{ @routine $4A6FA4 QuaternionSlerp }
function QuaternionSlerp(const Source, Dest: TQuaternion; T: Single): TQuaternion;
var
   to1: array[0..4] of Single;
   omega, cosom, sinom, scale0, scale1: Extended;

begin
   
   cosom:= source.ImagPart[0]*dest.ImagPart[0]
          +source.ImagPart[1]*dest.ImagPart[1]
          +source.ImagPart[2]*dest.ImagPart[2]
	       +source.RealPart   *dest.RealPart;
   
   if cosom<0 then begin
      cosom := -cosom;
      to1[0] := - dest.ImagPart[0];
      to1[1] := - dest.ImagPart[1];
      to1[2] := - dest.ImagPart[2];
      to1[3] := - dest.RealPart;
   end else begin
      to1[0] := dest.ImagPart[0];
      to1[1] := dest.ImagPart[1];
      to1[2] := dest.ImagPart[2];
      to1[3] := dest.RealPart;
   end;
   
   if ((1.0-cosom)>EPSILON2) then begin 
      omega:=ArcCos(cosom);
      sinom:=Sin(omega);
      scale0:=Sin((1.0-t)*omega)/sinom;
      scale1:=Sin(t*omega)/sinom;
   end else begin 
	          
      scale0:=1.0-t;
      scale1:=t;
   end;
   
   Result.ImagPart[0] := scale0 * source.ImagPart[0] + scale1 * to1[0];
   Result.ImagPart[1] := scale0 * source.ImagPart[1] + scale1 * to1[1];
   Result.ImagPart[2] := scale0 * source.ImagPart[2] + scale1 * to1[2];
   Result.RealPart := scale0 * source.RealPart + scale1 * to1[3];
   NormalizeQuaternion(Result);
end;
{ @end $4A6FA4 }

{ @routine $4A70FC MatrixToEuler }
procedure EulerFromMatrix(const M: TMatrix; var Angles: TAffineVector; Order: TEulerOrder); // @identity MatrixToEuler
var
  M11, M12, M13, M21, M22, M23, M31, M32, M33: Single;
begin
  M11 := M[0][0];
  M12 := M[0][1];
  M13 := M[0][2];
  M21 := M[1][0];
  M22 := M[1][1];
  M23 := M[1][2];
  M31 := M[2][0];
  M32 := M[2][1];
  M33 := M[2][2];
  if Order = eulXYZ then
  begin
    Angles[1] := ArcSin(ClampValue(M13, -1, 1));
    if Abs(M13) < 0.99999 then
    begin
      Angles[0] := ArcTan2(-M23, M33);
      Angles[2] := ArcTan2(-M12, M11);
    end
    else
    begin
      Angles[0] := ArcTan2(M32, M22);
      Angles[2] := 0;
    end;
  end
  else if Order = eulYXZ then
  begin
    Angles[0] := ArcSin(-ClampValue(M23, -1, 1));
    if Abs(M23) < 0.99999 then
    begin
      Angles[1] := ArcTan2(M13, M33);
      Angles[2] := ArcTan2(M21, M22);
    end
    else
    begin
      Angles[1] := ArcTan2(-M31, M11);
      Angles[2] := 0;
    end;
  end
  else if Order = eulZXY then
  begin
    Angles[0] := ArcSin(ClampValue(M32, -1, 1));
    if Abs(M32) < 0.99999 then
    begin
      Angles[1] := ArcTan2(-M31, M33);
      Angles[2] := ArcTan2(-M12, M22);
    end
    else
    begin
      Angles[1] := 0;
      Angles[2] := ArcTan2(M21, M11);
    end;
  end
  else if Order = eulZYX then
  begin
    Angles[1] := ArcSin(-ClampValue(M31, -1, 1));
    if Abs(M31) < 0.99999 then
    begin
      Angles[0] := ArcTan2(M32, M33);
      Angles[2] := ArcTan2(M21, M11);
    end
    else
    begin
      Angles[0] := 0;
      Angles[2] := ArcTan2(-M12, M22);
    end;
  end
  else if Order = eulYZX then
  begin
    Angles[2] := ArcSin(ClampValue(M21, -1, 1));
    if Abs(M21) < 0.99999 then
    begin
      Angles[0] := ArcTan2(-M23, M22);
      Angles[1] := ArcTan2(-M31, M11);
    end
    else
    begin
      Angles[0] := 0;
      Angles[1] := ArcTan2(M13, M33);
    end;
  end
  else if Order = eulXZY then
  begin
    Angles[2] := ArcSin(-ClampValue(M12, -1, 1));
    if Abs(M12) < 0.99999 then
    begin
      Angles[0] := ArcTan2(M32, M22);
      Angles[1] := ArcTan2(M13, M11);
    end
    else
    begin
      Angles[0] := ArcTan2(-M23, M33);
      Angles[1] := 0;
    end;
  end;
end;
{ @end $4A70FC }

function VectorDblToFlt(const V: THomogeneousDblVector): THomogeneousVector;
// converts a vector containing double sized values into a vector with single sized values

begin
   {$HINTS OFF}
   Result[0]:=V[0];
   Result[1]:=V[1];
   Result[2]:=V[2];
   Result[3]:=V[3];
   {$HINTS ON}

end;

function VectorAffineDblToFlt(const V: TAffineDblVector): TAffineVector;
// converts a vector containing double sized values into a vector with single sized values

begin
   {$HINTS OFF}
   Result[0]:=V[0];
   Result[1]:=V[1];
   Result[2]:=V[2];
   {$HINTS ON}

end;

function VectorAffineFltToDbl(const V: TAffineVector): TAffineDblVector;
// converts a vector containing single sized values into a vector with double sized values

{$IFDEF CPUX86_64}
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
end;
{$ELSE}
asm
              FLD  DWORD PTR [EAX]
              FSTP QWORD PTR [EDX]
              FLD  DWORD PTR [EAX + 8]
              FSTP QWORD PTR [EDX + 4]
              FLD  DWORD PTR [EAX + 16]
              FSTP QWORD PTR [EDX + 8]

end;
{$ENDIF}

function VectorFltToDbl(const V: TVector): THomogeneousDblVector;
// converts a vector containing single sized values into a vector with double sized values

{$IFDEF CPUX86_64}
begin
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
  Result[3] := V[3];
end;
{$ELSE}
asm
              FLD  DWORD PTR [EAX]
              FSTP QWORD PTR [EDX]
              FLD  DWORD PTR [EAX + 8]
              FSTP QWORD PTR [EDX + 4]
              FLD  DWORD PTR [EAX + 16]
              FSTP QWORD PTR [EDX + 8]
              FLD  DWORD PTR [EAX + 24]
              FSTP QWORD PTR [EDX + 12]

end;
{$ENDIF}

function Turn(const Matrix: TMatrix; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(AffineVectorMake(Matrix[1][0], Matrix[1][1], Matrix[1][2]), Angle));
end;

function Turn(const Matrix: TMatrix; const MasterUp: TAffineVector; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(MasterUp, Angle));
end;

function Pitch(const Matrix: TMatrix; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(AffineVectorMake(Matrix[0][0], Matrix[0][1], Matrix[0][2]), Angle));
end;

function Pitch(const Matrix: TMatrix; const MasterRight: TAffineVector; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(MasterRight, Angle));
end;

function Roll(const Matrix: TMatrix; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(AffineVectorMake(Matrix[2][0], Matrix[2][1], Matrix[2][2]), Angle));
end;

function Roll(const Matrix: TMatrix; const MasterDirection: TAffineVector; Angle: Single): TMatrix;
begin
   Result:=MatrixMultiply(Matrix, CreateRotationMatrix(MasterDirection, Angle));
end;

{ @routine $4A74DC RayPlaneIntersect }
function RayCastPlaneIntersect(const Start, Direction, PlanePoint, PlaneNormal: TVector4f; Intersection: PVector): Boolean; // @identity RayPlaneIntersect
var
  Offset: TVector;
  Factor, Distance: Single;
begin
  Distance := VectorDotProduct(Direction, PlaneNormal);
  Result := (Distance > EPSILON2) or (Distance < -EPSILON2);
  if Result and (Intersection <> nil) then
  begin
    VectorSubtract(PlanePoint, Start, Offset);
    Distance := 1 / Distance;
    Factor := VectorDotProduct(Offset, PlaneNormal) * Distance;
    if Factor > 0 then VectorCombine(Start, Direction, Factor, Intersection^)
    else Result := False;
  end;
end;
{ @end $4A74DC }

function RayCastPlaneXZIntersect(const rayStart, rayVector : TVector; const planeY : Single; intersectPoint : PVector = nil) : Boolean;
var
   t : Single;
begin
   if rayVector[1]=0 then
      Result:=False
   else begin
      t:=(rayStart[1]-planeY)/rayVector[1];
      if t<0 then begin
         if Assigned(intersectPoint) then
            VectorCombine(rayStart, rayVector, t, intersectPoint^);
         Result:=True;
      end else Result:=False;
   end;
end;

{ @routine $4A758C RayIntersectsTriangle }
function RayCastTriangleIntersect(const Origin, Direction: TVector; const A, B, C: TAffineVector;
  Hit, Normal: PVector4f): Boolean; // @identity RayIntersectsTriangle
var
  Perpendicular: TAffineVector;
  EdgeAB, EdgeAC, Q, Offset: TVector;
  Distance, U, V, Determinant, Inverse: Single;
begin
  VectorSubtract(B, A, EdgeAB);
  VectorSubtract(C, A, EdgeAC);
  VectorCrossProduct(Direction, EdgeAC, Perpendicular);
  Determinant := VectorDotProduct(EdgeAB, Perpendicular);
  if (Determinant < EPSILON2) and (-EPSILON2 < Determinant) then
  begin
    Result := False;
    Exit;
  end;
  Inverse := cOne / Determinant;
  VectorSubtract(Origin, A, Offset);
  U := VectorDotProduct(Offset, Perpendicular) * Inverse;
  if (U < 0) or (U > 1) then
  begin
    Result := False;
    Exit;
  end;
  Q := VectorCrossProduct(Offset, EdgeAB);
  V := VectorDotProduct(Direction, Q) * Inverse;
  Result := (V >= 0) and (U + V <= 1);
  if Result then
  begin
    Distance := VectorDotProduct(EdgeAC, Q) * Inverse;
    if Distance > 0 then
    begin
      if Hit <> nil then VectorCombine(Origin, Direction, Distance, Hit^);
      if Normal <> nil then VectorCrossProduct(EdgeAB, EdgeAC, Normal^);
    end
    else Result := False;
  end;
end;
{ @end $4A758C }

function RayCastMinDistToPoint(const rayStart, rayVector : TVector; const point : TVector) : Single;
var
   proj : Single;
begin
   proj:=PointProject(point, rayStart, rayVector);
   if proj<=0 then proj:=0; // rays don't go backward!
   Result:=VectorDistance(point, VectorCombine(rayStart, rayVector, 1, proj));
end;

function RayCastIntersectsSphere(const rayStart, rayVector : TVector; const sphereCenter : TVector; const sphereRadius : Single) : Boolean;
var
   proj : Single;
begin
   proj:=PointProject(sphereCenter, rayStart, rayVector);
   if proj<=0 then proj:=0; // rays don't go backward!
   Result:=(VectorDistance2(sphereCenter, VectorCombine(rayStart, rayVector, 1, proj))<=Sqr(sphereRadius));
end;

{ @routine $4A76EC RayCastSphereIntersect }
function RayCastSphereIntersect(const rayStart, rayVector: TVector; const sphereCenter: TVector; const sphereRadius: Single; var i1, i2: TVector): Integer;
var
   proj, d2 : Single;
   id2 : Integer;
   projPoint : TVector;
begin
   proj:=PointProject(sphereCenter, rayStart, rayVector);
   VectorCombine(rayStart, rayVector, proj, projPoint);
   d2:=sphereRadius*sphereRadius-VectorDistance2(sphereCenter, projPoint);
   id2:=PInteger(@d2)^;
   if id2>=0 then begin
      if id2=0 then begin
         if PInteger(@proj)^>0 then begin
            VectorCombine(rayStart, rayVector, proj, i1);
            Result:=1;
            Exit;
         end;
      end else if id2>0 then begin
         d2:=Sqrt(d2);
         if proj>=d2 then begin
            VectorCombine(rayStart, rayVector, proj-d2, i1);
            VectorCombine(rayStart, rayVector, proj+d2, i2);
            Result:=2;
            Exit;
         end else if proj+d2>=0 then begin
            VectorCombine(rayStart, rayVector, proj+d2, i1);
            Result:=1;
            Exit;
         end;
      end;
   end;
   Result:=0;
end;
{ @end $4A76EC }

{ @routine $4A77F8 RaySphereIntersections }
function LineSphereIntersect(const Origin, Direction, Center: TVector; Radius: Single; var First, Second: TVector): Boolean; // @identity RaySphereIntersections
var
  Projection, Distance: Single;
  P: TVector;
begin
  Projection := PointProject(Center, Origin, Direction);
  VectorCombine(Origin, Direction, Projection, P);
  Distance := Radius * Radius - VectorDistance2(Center, P);
  if PInteger(@Distance)^ >= 0 then
  begin
    Distance := Sqrt(Distance);
    VectorCombine(Origin, Direction, Projection - Distance, First);
    VectorCombine(Origin, Direction, Projection + Distance, Second);
    Result := True;
  end
  else Result := False;
end;
{ @end $4A77F8 }

{ @routine $4A7890 IntersectThreePlanes }
function Cast3PlanesIntersect(A, B, C: TVector4f; var Point: TVector3f): Boolean; // @identity IntersectThreePlanes
var
  M, N: TAffineMatrix;
  Det, DX, DY, DZ, D1, D2, D3: Single;
begin
  SetVector(Point, NullVector);
  D1 := -A[3]; D2 := -B[3]; D3 := -C[3];
  M[0][0] := A[0];
  M[0][1] := A[1];
  M[0][2] := A[2];
  M[1][0] := B[0];
  M[1][1] := B[1];
  M[1][2] := B[2];
  M[2][0] := C[0];
  M[2][1] := C[1];
  M[2][2] := C[2];
  Det := MatrixDeterminant(M);
  if Det = 0 then
    Result := False
  else
  begin
    N := M;
    N[0][0] := D1; N[1][0] := D2; N[2][0] := D3;
    DX := MatrixDeterminant(N);
    N := M;
    N[0][1] := D1; N[1][1] := D2; N[2][1] := D3;
    DY := MatrixDeterminant(N);
    N := M;
    N[0][2] := D1; N[1][2] := D2; N[2][2] := D3;
    DZ := MatrixDeterminant(N);
    Result := True;
    Point[0] := DX / Det; Point[1] := DY / Det; Point[2] := DZ / Det;
  end;
end;
{ @end $4A7890 }

{ @routine $4A7A08 Cast3PlanesIntersect }
function Cast3PlanesIntersect(A, B, C: TVector; var Point: TVector): Boolean;
var
  M, N: TAffineMatrix;
  Det, DX, DY, DZ, D1, D2, D3: Single;
begin
  SetVector(Point, NullHmgVector);
  D1 := -A[3]; D2 := -B[3]; D3 := -C[3];
  M[0][0] := A[0];
  M[0][1] := A[1];
  M[0][2] := A[2];
  M[1][0] := B[0];
  M[1][1] := B[1];
  M[1][2] := B[2];
  M[2][0] := C[0];
  M[2][1] := C[1];
  M[2][2] := C[2];
  Det := MatrixDeterminant(M);
  if Det = 0 then
    Result := False
  else
  begin
    N := M;
    N[0][0] := D1; N[1][0] := D2; N[2][0] := D3;
    DX := MatrixDeterminant(N);
    N := M;
    N[0][1] := D1; N[1][1] := D2; N[2][1] := D3;
    DY := MatrixDeterminant(N);
    N := M;
    N[0][2] := D1; N[1][2] := D2; N[2][2] := D3;
    DZ := MatrixDeterminant(N);
    Result := True;
    Point[0] := DX / Det; Point[1] := DY / Det; Point[2] := DZ / Det;
  end;
end;
{ @end $4A7A08 }

{ @routine $4A7B80 SphereVisibleRadius }
function SphereVisibleRadius(distance, radius: Single): Single;
var
   d2, r2, ir, tr : Single;
begin
   {  ir^2 + r^2 = d^2
      r^2 + tr^2 = vr^2
      vr^2 + d^2 = (ir+tr)^2 = ir^2 + 2.ir.tr + tr^2

      ir^2 + 2.ir.tr + tr^2 = d^2 + r^2 + tr^2
      2.ir.tr = d^2 + r^2 - ir^2  }
   d2:=distance*distance;
   r2:=radius*radius;
   ir:=Sqrt(d2-r2);
   tr:=(d2+r2-Sqr(ir))/(2*ir);

   Result:=Sqrt(r2+Sqr(tr));
end;
{ @end $4A7B80 }

{ @routine $4A7BE0 IntersectLinePlane }
function IntersectLinePlane(const point, direction: TVector; const plane: THmgPlane; intersectPoint: PVector): Integer;
var
   a, b : Extended;
   t : Single;
begin
   a:=VectorDotProduct(plane, direction);    // direction projected to plane normal
   b:=PlaneEvaluatePoint(plane, point);      // distance to plane
   if a=0 then begin          // direction is parallel to plane
      if b=0 then
         Result:=-1           // line is inside plane
      else Result:=0;         // line is outside plane
   end else begin
      if Assigned(intersectPoint) then begin
         t:=-b/a;                               // parameter of intersection
         intersectPoint^:=point;

         CombineVector(intersectPoint^, direction, t);
      end;
      Result:=1;
   end;
end;
{ @end $4A7BE0 }

{ @routine $4A7C6C IntersectAffineLinePlane }
function IntersectLinePlane(const Origin, Direction: TAffineVector; const Plane: TVector; Hit: PAffineVector): Integer; // @identity IntersectAffineLinePlane
var
  A, B: Extended;
  T: Single;
begin
  A := VectorDotProduct(Plane, Direction);
  B := PlaneEvaluatePoint(Plane, Origin);
  if A = 0 then
  begin
    if B = 0 then Result := -1 else Result := 0;
  end
  else
  begin
    if Hit <> nil then
    begin
      T := -B / A;
      Hit^ := Origin;
      CombineVector(Hit^, Direction, T);
    end;
    Result := 1;
  end;
end;
{ @end $4A7C6C }

{ @routine $4A7D00 ExtractFrustumPlanes }
function ExtractFrustumFromModelViewProjection(const Matrix: TMatrix): TFrustum; // @identity ExtractFrustumPlanes
begin
  Result.pLeft[0] := Matrix[0][3] + Matrix[0][0];
  Result.pLeft[1] := Matrix[1][3] + Matrix[1][0];
  Result.pLeft[2] := Matrix[2][3] + Matrix[2][0];
  Result.pLeft[3] := Matrix[3][3] + Matrix[3][0];
  NormalizePlane(Result.pLeft);
  Result.pTop[0] := Matrix[0][3] - Matrix[0][1];
  Result.pTop[1] := Matrix[1][3] - Matrix[1][1];
  Result.pTop[2] := Matrix[2][3] - Matrix[2][1];
  Result.pTop[3] := Matrix[3][3] - Matrix[3][1];
  NormalizePlane(Result.pTop);
  Result.pRight[0] := Matrix[0][3] - Matrix[0][0];
  Result.pRight[1] := Matrix[1][3] - Matrix[1][0];
  Result.pRight[2] := Matrix[2][3] - Matrix[2][0];
  Result.pRight[3] := Matrix[3][3] - Matrix[3][0];
  NormalizePlane(Result.pRight);
  Result.pBottom[0] := Matrix[0][3] + Matrix[0][1];
  Result.pBottom[1] := Matrix[1][3] + Matrix[1][1];
  Result.pBottom[2] := Matrix[2][3] + Matrix[2][1];
  Result.pBottom[3] := Matrix[3][3] + Matrix[3][1];
  NormalizePlane(Result.pBottom);
  Result.pFar[0] := Matrix[0][3] - Matrix[0][2];
  Result.pFar[1] := Matrix[1][3] - Matrix[1][2];
  Result.pFar[2] := Matrix[2][3] - Matrix[2][2];
  Result.pFar[3] := Matrix[3][3] - Matrix[3][2];
  NormalizePlane(Result.pFar);
  Result.pNear[0] := Matrix[0][3] + Matrix[0][2];
  Result.pNear[1] := Matrix[1][3] + Matrix[1][2];
  Result.pNear[2] := Matrix[2][3] + Matrix[2][2];
  Result.pNear[3] := Matrix[3][3] + Matrix[3][2];
  NormalizePlane(Result.pNear);
end;
{ @end $4A7D00 }

function IsVolumeClipped(const objPos : TVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
begin
   Result:=IsVolumeClipped(PAffineVector(@objPos)^, objRadius, rcci);
end;

function IsVolumeClipped(const objPos : TAffineVector; const objRadius : Single;
                         const rcci : TRenderContextClippingInfo) : Boolean;
var
   negRadius : Single;
begin
   negRadius:=-objRadius;
   Result:=   (PlaneEvaluatePoint(rcci.Planes.pLeft, objPos)<negRadius)
           or (PlaneEvaluatePoint(rcci.Planes.pTop, objPos)<negRadius)
           or (PlaneEvaluatePoint(rcci.Planes.pRight, objPos)<negRadius)
           or (PlaneEvaluatePoint(rcci.Planes.pBottom, objPos)<negRadius)
           or (PlaneEvaluatePoint(rcci.Planes.pNear, objPos)<negRadius)
           or (PlaneEvaluatePoint(rcci.Planes.pFar, objPos)<negRadius);
end;

function IsVolumeClipped(const objPos : TAffineVector; const objRadius : Single;
                         const Frustum : TFrustum) : Boolean;
var
   negRadius : Single;
begin
   negRadius:=-objRadius;
   Result:=   (PlaneEvaluatePoint(frustum.pLeft, objPos)<negRadius)
           or (PlaneEvaluatePoint(frustum.pTop, objPos)<negRadius)
           or (PlaneEvaluatePoint(frustum.pRight, objPos)<negRadius)
           or (PlaneEvaluatePoint(frustum.pBottom, objPos)<negRadius)
           or (PlaneEvaluatePoint(frustum.pNear, objPos)<negRadius)
           or (PlaneEvaluatePoint(frustum.pFar, objPos)<negRadius);
end;

function IsVolumeClipped(const min, max : TAffineVector;
                         const rcci : TRenderContextClippingInfo) : Boolean;
begin
   // change box to sphere
   Result:=IsVolumeClipped(VectorScale(VectorAdd(min, max), 0.5),
                           VectorDistance(min, max)*0.5, rcci);
end;

{ @routine $4A7E28 SphereVisible }
function IsVolumeClipped1(const Position: TVector; Radius: Single; const Frustum: TRenderContextClippingInfo): Boolean; // @identity SphereVisible
begin
  Result := IsVolumeClipped1(PAffineVector(@Position)^, Radius, Frustum);
end;
{ @end $4A7E28 }

{ @routine $4A7E38 PointInsideClipPlanes4 }
function IsPointClipped(const Position: TVector; const Planes: TFrustum): Boolean; // @identity PointInsideClipPlanes4
{$IFDEF CPUX86_64}
begin
  Result := (PlaneEvaluatePoint1(Planes.pLeft, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pRight, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pTop, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pBottom, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pNear, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pFar, Position) > 0);
end;
{$ELSE}
var
  Left, Right, Top, Bottom, Far, Near: Single;
begin
  Left := PlaneEvaluatePoint1(Planes.pLeft, Position);
  Right := PlaneEvaluatePoint1(Planes.pRight, Position);
  Top := PlaneEvaluatePoint1(Planes.pTop, Position);
  Bottom := PlaneEvaluatePoint1(Planes.pBottom, Position);
  Near := PlaneEvaluatePoint1(Planes.pNear, Position);
  Far := PlaneEvaluatePoint1(Planes.pFar, Position);
  Result := (Left > 0) and (Right > 0) and (Top > 0) and (Bottom > 0) and (Near > 0) and (Far > 0);
end;
{$ENDIF}
{ @end $4A7E38 }

{ @routine $4A7F04 PointInsideClipPlanes }
function IsPointClipped(const Position: TAffineVector; const Planes: TFrustum): Boolean; // @identity PointInsideClipPlanes
{$IFDEF CPUX86_64}
begin
  Result := (PlaneEvaluatePoint1(Planes.pLeft, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pRight, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pTop, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pBottom, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pNear, Position) > 0) and
    (PlaneEvaluatePoint1(Planes.pFar, Position) > 0);
end;
{$ELSE}
var
  Left, Right, Top, Bottom, Far, Near: Single;
begin
  Left := PlaneEvaluatePoint1(Planes.pLeft, Position);
  Right := PlaneEvaluatePoint1(Planes.pRight, Position);
  Top := PlaneEvaluatePoint1(Planes.pTop, Position);
  Bottom := PlaneEvaluatePoint1(Planes.pBottom, Position);
  Near := PlaneEvaluatePoint1(Planes.pNear, Position);
  Far := PlaneEvaluatePoint1(Planes.pFar, Position);
  Result := (Left > 0) and (Right > 0) and (Top > 0) and (Bottom > 0) and (Near > 0) and (Far > 0);
end;
{$ENDIF}
{ @end $4A7F04 }

{ @routine $4A7FD0 SphereInsidePlanes }
function IsAroundPointClipped(const Position: TVector; const Planes: TFrustum; Radius: Single): Boolean; // @identity SphereInsidePlanes
begin
  Result := (PlaneEvaluatePoint1(Planes.pLeft, Position) + Radius > 0)
    and (PlaneEvaluatePoint1(Planes.pRight, Position) + Radius > 0)
    and (PlaneEvaluatePoint1(Planes.pTop, Position) + Radius > 0)
    and (PlaneEvaluatePoint1(Planes.pBottom, Position) + Radius > 0)
    and (PlaneEvaluatePoint1(Planes.pNear, Position) + Radius > 0)
    and (PlaneEvaluatePoint1(Planes.pFar, Position) + Radius > 0);
end;
{ @end $4A7FD0 }

{ @routine $4A825C SphereVisible3 }
function IsVolumeClipped1(const Position: TAffineVector; Radius: Single; const Frustum: TRenderContextClippingInfo): Boolean; // @identity SphereVisible3
var
  Left, Right, Top, Bottom, FarPlane, NearPlane, NegativeRadius: Single;
  NearCorners, FarCorners: TXQuadrangle;
  DistanceCount: Integer;
  Visible: Boolean;
{$W+}
  // @nested $4A8078 DistanceToFrustumAxis
  function DistanceToFrustumAxis(const Point: TAffineVector; const NearCorners, FarCorners: TXQuadrangle): Single; // @addr $4A8078
  var
    Distance{$IFDEF CPUX86_64}, D{$ENDIF}: Single;
  begin
    Distance := 3.4e38;
{$IFDEF CPUX86_64}
    D := PointSegmentDistance(Point, NearCorners[0], NearCorners[1]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[1], NearCorners[2]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[2], NearCorners[3]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[3], NearCorners[0]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, FarCorners[0], FarCorners[1]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, FarCorners[1], FarCorners[2]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, FarCorners[2], FarCorners[3]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, FarCorners[3], FarCorners[0]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[0], FarCorners[0]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[1], FarCorners[1]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[2], FarCorners[2]); if D < Distance then Distance := D;
    D := PointSegmentDistance(Point, NearCorners[3], FarCorners[3]); if D < Distance then Distance := D;
{$ELSE}
    if PointSegmentDistance(Point, NearCorners[0], NearCorners[1]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[0], NearCorners[1]);
    if PointSegmentDistance(Point, NearCorners[1], NearCorners[2]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[1], NearCorners[2]);
    if PointSegmentDistance(Point, NearCorners[2], NearCorners[2]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[2], NearCorners[3]);
    if PointSegmentDistance(Point, NearCorners[3], NearCorners[0]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[3], NearCorners[0]);
    if PointSegmentDistance(Point, FarCorners[0], FarCorners[1]) < Distance then
      Distance := PointSegmentDistance(Point, FarCorners[0], FarCorners[1]);
    if PointSegmentDistance(Point, FarCorners[1], FarCorners[2]) < Distance then
      Distance := PointSegmentDistance(Point, FarCorners[1], FarCorners[2]);
    if PointSegmentDistance(Point, FarCorners[2], FarCorners[3]) < Distance then
      Distance := PointSegmentDistance(Point, FarCorners[2], FarCorners[3]);
    if PointSegmentDistance(Point, FarCorners[3], FarCorners[0]) < Distance then
      Distance := PointSegmentDistance(Point, FarCorners[3], FarCorners[0]);
    if PointSegmentDistance(Point, NearCorners[0], FarCorners[0]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[0], FarCorners[0]);
    if PointSegmentDistance(Point, NearCorners[1], FarCorners[1]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[1], FarCorners[1]);
    if PointSegmentDistance(Point, NearCorners[2], FarCorners[2]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[2], FarCorners[2]);
    if PointSegmentDistance(Point, NearCorners[3], FarCorners[3]) < Distance then
      Distance := PointSegmentDistance(Point, NearCorners[3], FarCorners[3]);
{$ENDIF}
    Result := Distance;
  end;
begin
  NegativeRadius := -Radius;
{$IFDEF CPUX86_64}
  Left := PlaneEvaluatePoint1(Frustum.Planes.pLeft, Position);
  if not (Left > NegativeRadius) then begin Result := False; Exit; end;
  Right := PlaneEvaluatePoint1(Frustum.Planes.pRight, Position);
  if not (Right > NegativeRadius) then begin Result := False; Exit; end;
  Top := PlaneEvaluatePoint1(Frustum.Planes.pTop, Position);
  if not (Top > NegativeRadius) then begin Result := False; Exit; end;
  Bottom := PlaneEvaluatePoint1(Frustum.Planes.pBottom, Position);
  if not (Bottom > NegativeRadius) then begin Result := False; Exit; end;
  NearPlane := PlaneEvaluatePoint1(Frustum.Planes.pNear, Position);
  if not (NearPlane > NegativeRadius) then begin Result := False; Exit; end;
  FarPlane := PlaneEvaluatePoint1(Frustum.Planes.pFar, Position);
  if not (FarPlane > NegativeRadius) then begin Result := False; Exit; end;
  Visible := True;
  DistanceCount := Ord(Left < 0) + Ord(Right < 0) + Ord(Top < 0) +
    Ord(Bottom < 0) + Ord(NearPlane < 0) + Ord(FarPlane < 0);
  if DistanceCount > 1 then
  begin
    Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pLeft, NearCorners[0]);
    Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pLeft, NearCorners[1]);
    Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pRight, NearCorners[2]);
    Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pRight, NearCorners[3]);
    Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pLeft, FarCorners[0]);
    Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pLeft, FarCorners[1]);
    Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pRight, FarCorners[2]);
    Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pRight, FarCorners[3]);
    if DistanceToFrustumAxis(Position, NearCorners, FarCorners) > Radius then
      Visible := False;
  end;
  Result := Visible;
{$ELSE}
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pLeft, NearCorners[0]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pLeft, NearCorners[1]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pRight, NearCorners[2]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pRight, NearCorners[3]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pLeft, FarCorners[0]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pLeft, FarCorners[1]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pRight, FarCorners[2]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pRight, FarCorners[3]);
  Left := PlaneEvaluatePoint1(Frustum.Planes.pLeft, Position);
  Right := PlaneEvaluatePoint1(Frustum.Planes.pRight, Position);
  Top := PlaneEvaluatePoint1(Frustum.Planes.pTop, Position);
  Bottom := PlaneEvaluatePoint1(Frustum.Planes.pBottom, Position);
  NearPlane := PlaneEvaluatePoint1(Frustum.Planes.pNear, Position);
  FarPlane := PlaneEvaluatePoint1(Frustum.Planes.pFar, Position);
  Visible := (Left > NegativeRadius) and (Right > NegativeRadius) and
    (Top > NegativeRadius) and (Bottom > NegativeRadius) and
    (NearPlane > NegativeRadius) and (FarPlane > NegativeRadius);
  if not Visible then
  begin
    Result := False;
    Exit;
  end;
  DistanceCount := Ord(Left < 0) + Ord(Right < 0) + Ord(Top < 0) +
    Ord(Bottom < 0) + Ord(NearPlane < 0) + Ord(FarPlane < 0);
  if DistanceCount > 1 then
    if DistanceToFrustumAxis(Position, NearCorners, FarCorners) > Radius then
      Visible := False;
  Result := Visible;
{$ENDIF}
end;
{ @end $4A825C }
{$W-}

{ @routine $4A8448 BoxVisible }
function IsVolumeClipped1(const Min, Max: TAffineVector; const Frustum: TRenderContextClippingInfo): Boolean; // @identity BoxVisible
begin
  Result := IsVolumeClipped1(VectorScale(VectorAdd(Min, Max), 0.5), VectorDistance(Min, Max) * 0.5, Frustum);
end;
{ @end $4A8448 }

function MakeParallelProjectionMatrix(const plane : THmgPlane; const dir : TVector) : TMatrix;
// Based on material from a course by William D. Shoaff (www.cs.fit.edu)
var
   dot, invDot : Single;
begin
   dot:=plane[0]*dir[0]+plane[1]*dir[1]+plane[2]*dir[2];
   if Abs(dot)<1e-5 then begin
      Result:=IdentityHmgMatrix;
      Exit;
   end;
   invDot:=1/dot;

   Result[0][0]:=(plane[1]*dir[1]+plane[2]*dir[2])*invDot;
   Result[1][0]:=(-plane[1]*dir[0])*invDot;
   Result[2][0]:=(-plane[2]*dir[0])*invDot;
   Result[3][0]:=(-plane[3]*dir[0])*invDot;

   Result[0][1]:=(-plane[0]*dir[1])*invDot;
   Result[1][1]:=(plane[0]*dir[0]+plane[2]*dir[2])*invDot;
   Result[2][1]:=(-plane[2]*dir[1])*invDot;
   Result[3][1]:=(-plane[3]*dir[1])*invDot;

   Result[0][2]:=(-plane[0]*dir[2])*invDot;
   Result[1][2]:=(-plane[1]*dir[2])*invDot;
   Result[2][2]:=(plane[0]*dir[0]+plane[1]*dir[1])*invDot;
   Result[3][2]:=(-plane[3]*dir[2])*invDot;

   Result[0][3]:=0;
   Result[1][3]:=0;
   Result[2][3]:=0;
   Result[3][3]:=1;
end;

function MakeShadowMatrix(const planePoint, planeNormal, lightPos : TVector) : TMatrix;
var
   planeNormal3, dot : Single;
begin
	// Find the last coefficient by back substitutions
	planeNormal3:=-( planeNormal[0]*planePoint[0]
                   +planeNormal[1]*planePoint[1]
                   +planeNormal[2]*planePoint[2]);
	// Dot product of plane and light position
	dot:= planeNormal[0]*lightPos[0]
        +planeNormal[1]*lightPos[1]
        +planeNormal[2]*lightPos[2]
        +planeNormal3  *lightPos[3];
	// Now do the projection
	// First column
   Result[0][0]:= dot - lightPos[0] * planeNormal[0];
   Result[1][0]:=     - lightPos[0] * planeNormal[1];
   Result[2][0]:=     - lightPos[0] * planeNormal[2];
   Result[3][0]:=     - lightPos[0] * planeNormal3;
	// Second column
	Result[0][1]:=     - lightPos[1] * planeNormal[0];
	Result[1][1]:= dot - lightPos[1] * planeNormal[1];
	Result[2][1]:=     - lightPos[1] * planeNormal[2];
	Result[3][1]:=     - lightPos[1] * planeNormal3;
	// Third Column
	Result[0][2]:=     - lightPos[2] * planeNormal[0];
	Result[1][2]:=     - lightPos[2] * planeNormal[1];
	Result[2][2]:= dot - lightPos[2] * planeNormal[2];
	Result[3][2]:=     - lightPos[2] * planeNormal3;
	// Fourth Column
	Result[0][3]:=     - lightPos[3] * planeNormal[0];
	Result[1][3]:=     - lightPos[3] * planeNormal[1];
	Result[2][3]:=     - lightPos[3] * planeNormal[2];
	Result[3][3]:= dot - lightPos[3] * planeNormal3;
end;

{ @routine $4A84A0 MakeReflectionMatrix }
function MakeReflectionMatrix(const Point, Normal: TAffineVector): TMatrix;
var
  Offset: Single;
begin
  Offset := 2 * VectorDotProduct(Point, Normal);
  Result[0][0] := 1 - Sqr(Normal[0]) * 2;
  Result[0][1] := -2 * Normal[0] * Normal[1];
  Result[0][2] := -2 * Normal[0] * Normal[2];
  Result[0][3] := 0;
  Result[1][0] := -2 * Normal[1] * Normal[0];
  Result[1][1] := 1 - Sqr(Normal[1]) * 2;
  Result[1][2] := -2 * Normal[1] * Normal[2];
  Result[1][3] := 0;
  Result[2][0] := -2 * Normal[2] * Normal[0];
  Result[2][1] := -2 * Normal[2] * Normal[1];
  Result[2][2] := 1 - Sqr(Normal[2]) * 2;
  Result[2][3] := 0;
  Result[3][0] := Offset * Normal[0];
  Result[3][1] := Offset * Normal[1];
  Result[3][2] := Offset * Normal[2];
  Result[3][3] := 1;
end;
{ @end $4A84A0 }

function PackRotationMatrix(const mat : TMatrix) : TPackedRotationMatrix;
var
   q : TQuaternion;
const
   cFact : Single = 32767;
begin
   q:=QuaternionFromMatrix(mat);
   NormalizeQuaternion(q);
   {$HINTS OFF}
   if q.RealPart<0 then begin
      Result[0]:=Round(-q.ImagPart[0]*cFact);
      Result[1]:=Round(-q.ImagPart[1]*cFact);
      Result[2]:=Round(-q.ImagPart[2]*cFact);
   end else begin
      Result[0]:=Round(q.ImagPart[0]*cFact);
      Result[1]:=Round(q.ImagPart[1]*cFact);
      Result[2]:=Round(q.ImagPart[2]*cFact);
   end;
   {$HINTS ON}
end;

function UnPackRotationMatrix(const packedMatrix : TPackedRotationMatrix) : TMatrix;
var
   q : TQuaternion;
const
   cFact : Single = 1/32767;
begin
   q.ImagPart[0]:=packedMatrix[0]*cFact;
   q.ImagPart[1]:=packedMatrix[1]*cFact;
   q.ImagPart[2]:=packedMatrix[2]*cFact;
   q.RealPart:=1-VectorNorm(q.ImagPart);
   if q.RealPart<0 then
      q.RealPart:=0
   else q.RealPart:=Sqrt(q.RealPart);
   Result:=QuaternionToMatrix(q);
end;

{ @routine $4A859C UnScaleMatrix }
function UnScaleMatrix(const Matrix: TMatrix; const Scale: TAffineVector): TMatrix;
var
  InverseScale: TAffineVector;
begin
  if (Abs(Scale[0]) > EPSILON) and (Abs(Scale[1]) > EPSILON)
      and (Abs(Scale[2]) > EPSILON) then
  begin
    InverseScale[0] := 1 / Scale[0];
    InverseScale[1] := 1 / Scale[1];
    InverseScale[2] := 1 / Scale[2];
    Result := MatrixMultiply(CreateScaleMatrix(InverseScale), Matrix);
  end
  else
    Result := Matrix;
end;
{ @end $4A859C }

function SegmentFrustumIntersect(const Frustum: TRenderContextClippingInfo; const A, B: TAffineVector): Boolean;
var
  NearCorners, FarCorners: TXQuadrangle;
  UnusedVector: TVector; { The native frame reserves a vector here. }
  StartPoint, EndPoint, Direction, Hit, Normal: TVector;
  I: Integer;
begin
  SetVector(StartPoint, A, 0);
  SetVector(EndPoint, B, 0);
  SetVector(Direction, VectorSubtract(EndPoint, StartPoint));
  Result := False;
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pLeft, NearCorners[0]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pLeft, NearCorners[1]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pTop, Frustum.Planes.pRight, NearCorners[2]);
  Cast3PlanesIntersect(Frustum.Planes.pNear, Frustum.Planes.pBottom, Frustum.Planes.pRight, NearCorners[3]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pLeft, FarCorners[0]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pLeft, FarCorners[1]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pTop, Frustum.Planes.pRight, FarCorners[2]);
  Cast3PlanesIntersect(Frustum.Planes.pFar, Frustum.Planes.pBottom, Frustum.Planes.pRight, FarCorners[3]);
  if RayCastTriangleIntersect(StartPoint, Direction, NearCorners[0], NearCorners[1], NearCorners[2], @Hit, @Normal) then
    if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
      Result := True;
  if RayCastTriangleIntersect(StartPoint, Direction, NearCorners[0], NearCorners[1], NearCorners[3], @Hit, @Normal) then
    if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
      Result := True;
  if RayCastTriangleIntersect(StartPoint, Direction, FarCorners[0], FarCorners[1], FarCorners[2], @Hit, @Normal) then
    if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
      Result := True;
  { The original repeats this far-face triangle. }
  if RayCastTriangleIntersect(StartPoint, Direction, FarCorners[0], FarCorners[1], FarCorners[2], @Hit, @Normal) then
    if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
      Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      if RayCastTriangleIntersect(StartPoint, Direction, NearCorners[I], NearCorners[(I + 1) mod 4],
        FarCorners[(I + 1) mod 4], @Hit, @Normal) then
        if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
        begin
          Result := True;
          Break;
        end;
      if RayCastTriangleIntersect(StartPoint, Direction, FarCorners[I], FarCorners[(I + 1) mod 4],
        NearCorners[I], @Hit, @Normal) then
        if VectorDotProduct(VectorSubtract(StartPoint, Hit), VectorSubtract(EndPoint, Hit)) < 0 then
        begin
          Result := True;
          Break;
        end;
    end;
end;

function CalcTangent(const V1, V2, V3, N1, N2, N3, UV1, UV2, UV3: TAffineVector): TAffineVector;
var
  Edge1, Edge2, Normal, Projected1, Projected2: TAffineVector;
  DU1, DU2, DY1, DY2: Single;
begin
  Edge1 := VectorSubtract(V2, V1);
  Edge2 := VectorSubtract(V3, V1);
  SetVector(Normal, N1);
  Projected1 := VectorSubtract(Edge1, VectorScale(Normal, VectorDotProduct(Normal, Edge1)));
  Projected2 := VectorSubtract(Edge2, VectorScale(Normal, VectorDotProduct(Normal, Edge2)));
  DU1 := UV2[0] - UV1[0];
  DU2 := UV3[0] - UV1[0];
  DY1 := V2[1] - V1[1];
  DY2 := V3[1] - V1[1];
  if DY2 * DU1 > DY1 * DU2 then
  begin
    DY2 := -DY2;
    DY1 := -DY1;
  end;
  Result := VectorSubtract(VectorScale(Projected2, DY1), VectorScale(Projected1, DY2));
  Result := VectorNormalize(Result);
end;

function ClosestPointOnLine(const A, B, Point: TAffineVector): TAffineVector;
var
  Delta, Direction: TAffineVector;
  Length, Projection: Single;
begin
  Delta := VectorSubtract(Point, A);
  Direction := VectorSubtract(B, A);
  Length := VectorLength(Direction);
  Direction := VectorNormalize(Direction);
  Projection := VectorDotProduct(Direction, Delta);
  if Projection < 0 then
    Result := A
  else if Projection > Length then
    Result := B
  else begin
    Direction := VectorScale(Direction, Projection);
    Result := VectorAdd(A, Direction);
  end;
end;

function VectorOrthogonalize(const Axis, V: TAffineVector): TAffineVector;
var
  Projected: TAffineVector;
begin
  Projected := ClosestPointOnLine(Axis, VectorNegate(Axis), V);
  Result := VectorSubtract(V, Projected);
  Result := VectorNormalize(Result);
end;

procedure CalcTriangleBasis(const V1, V2, V3: TAffineVector; S1, T1, S2, T2, S3, T3: Single; var Tangent, Binormal: TAffineVector);
var
  Edge1, Edge2: TAffineVector;
  DS1, DT1, DS2, DT2: Single;
  Edges, InverseUV, Basis: TMatrix;
  InvDet: Single;
begin
  Edge1 := VectorSubtract(V2, V1);
  Edge2 := VectorSubtract(V3, V1);
  DS1 := S2 - S1;
  DT1 := T2 - T1;
  DS2 := S3 - S1;
  DT2 := T3 - T1;
  Edges[0][0] := Edge1[0];
  Edges[0][1] := Edge1[1];
  Edges[0][2] := Edge1[2];
  Edges[1][0] := Edge2[0];
  Edges[1][1] := Edge2[1];
  Edges[1][2] := Edge2[2];
  InvDet := 1 / (DS1 * DT2 - DS2 * DT1);
  InverseUV[0][0] := DT2 * InvDet;
  InverseUV[0][1] := -DT1 * InvDet;
  InverseUV[1][0] := -DS2 * InvDet;
  InverseUV[1][1] := DS1 * InvDet;
  Basis[0][0] := InverseUV[0][0] * Edges[0][0] + InverseUV[0][1] * Edges[1][0];
  Basis[0][1] := InverseUV[0][0] * Edges[0][1] + InverseUV[0][1] * Edges[1][1];
  Basis[0][2] := InverseUV[0][0] * Edges[0][2] + InverseUV[0][1] * Edges[1][2];
  Basis[1][0] := InverseUV[1][0] * Edges[0][0] + InverseUV[1][1] * Edges[1][0];
  Basis[1][1] := InverseUV[1][0] * Edges[0][1] + InverseUV[1][1] * Edges[1][1];
  Basis[1][2] := InverseUV[1][0] * Edges[0][2] + InverseUV[1][1] * Edges[1][2];
  SetVector(Tangent, Basis[0][0], Basis[0][1], Basis[0][2]);
  SetVector(Binormal, Basis[1][0], Basis[1][1], Basis[1][2]);
  NormalizeVector(Tangent);
  NormalizeVector(Binormal);
end;

{ @routine $4A862C PackSingle }
function Flt32ToFlt16(Value, MinValue, MaxValue: Single): Word; // @identity PackSingle
var
  F: Single;
begin
  F := (Value - MinValue) / (MaxValue - MinValue);
  if F > 1 then F := 1 else if F < 0 then F := 0;
  Result := Round(F * 65535);
end;
{ @end $4A862C }

{ @routine $4A8694 Flt16ToFlt32 }
function Flt16ToFlt32(Value: Word; MinValue, MaxValue: Single): Single;
begin
  Result := (MaxValue - MinValue) * (Value / 65535) + MinValue;
end;
{ @end $4A8694 }

function Vec2fToVec2f16(const V: TVector2f; MinValue, MaxValue: Single): TVector2f16;
begin
  Result[0] := Flt32ToFlt16(V[0], MinValue, MaxValue);
  Result[1] := Flt32ToFlt16(V[1], MinValue, MaxValue);
end;

function Vec2f16ToVec2f(const V: TVector2f16; MinValue, MaxValue: Single): TVector2f;
begin
  Result[0] := Flt16ToFlt32(V[0], MinValue, MaxValue);
  Result[1] := Flt16ToFlt32(V[1], MinValue, MaxValue);
end;

{ @routine $4A86C8 PackAffineVector }
function Vec3fToVec3f16(const Value: TAffineVector; MinValue, MaxValue: Single): TPackedAffineVector; // @identity PackAffineVector
begin
  Result[0] := Flt32ToFlt16(Value[0], MinValue, MaxValue);
  Result[1] := Flt32ToFlt16(Value[1], MinValue, MaxValue);
  Result[2] := Flt32ToFlt16(Value[2], MinValue, MaxValue);
end;
{ @end $4A86C8 }

{ @routine $4A870C UnpackAffineVector }
function Vec3f16ToVec3f(const Value: TPackedAffineVector; MinValue, MaxValue: Single): TAffineVector; // @identity UnpackAffineVector
begin
  Result[0] := Flt16ToFlt32(Value[0], MinValue, MaxValue);
  Result[1] := Flt16ToFlt32(Value[1], MinValue, MaxValue);
  Result[2] := Flt16ToFlt32(Value[2], MinValue, MaxValue);
end;
{ @end $4A870C }

function Vec4fToVec4f16(const V: TVector4f; MinValue, MaxValue: Single): TVector4f16;
begin
  Result[0] := Flt32ToFlt16(V[0], MinValue, MaxValue);
  Result[1] := Flt32ToFlt16(V[1], MinValue, MaxValue);
  Result[2] := Flt32ToFlt16(V[2], MinValue, MaxValue);
end;

function Vec4f16ToVec4f(const V: TVector4f16; MinValue, MaxValue: Single): TVector4f;
begin
  Result[0] := Flt16ToFlt32(V[0], MinValue, MaxValue);
  Result[1] := Flt16ToFlt32(V[1], MinValue, MaxValue);
  Result[2] := Flt16ToFlt32(V[2], MinValue, MaxValue);
end;

function FloatToHalf(Value: Single): Word;
var
  Bits, SignBit, Exponent, Mantissa: Integer;
begin
  Bits := PInteger(@Value)^;
  SignBit := Bits shr 31;
  Exponent := ((Bits and $7F800000) shr 23) - 127 + 15;
  Mantissa := Bits and $007FFFFF;
  if (Exponent > 0) and (Exponent < 30) then
    Result := (SignBit shl 15) or (Exponent shl 10) or ((Mantissa + $1000) shr 13)
  else if Bits = 0 then
    Result := 0
  else if Exponent <= 0 then begin
    if Exponent < -10 then
      Result := 0
    else begin
      Mantissa := (Mantissa or $00800000) shr (1 - Exponent);
      if (Mantissa and $1000) > 0 then Mantissa := Mantissa + $2000;
      Result := (SignBit shl 15) or (Mantissa shr 13);
    end;
  end else if Exponent = 143 then begin
    if Mantissa = 0 then
      Result := (SignBit shl 15) or $7C00
    else
      Result := (SignBit shl 15) or $7C00 or (Mantissa shr 13);
  end else begin
    if (Mantissa and $1000) > 0 then begin
      Mantissa := Mantissa + $2000;
      if (Mantissa and $00800000) > 0 then begin
        Mantissa := 0;
        Exponent := Exponent + 1;
      end;
    end;
    if Exponent > 30 then
      Result := (SignBit shl 15) or $7C00
    else
      Result := (SignBit shl 15) or (Exponent shl 10) or (Mantissa shr 13);
  end;
end;

function HalfToFloat(Value: Word): Single;
var
  SignBit, Exponent, Mantissa, Bits: Integer;
begin
  SignBit := Value shr 15;
  Exponent := (Value and $7C00) shr 10;
  Mantissa := Value and $03FF;
  if (Exponent > 0) and (Exponent < 31) then begin
    Exponent := Exponent + 112;
    Mantissa := Mantissa shl 13;
    Bits := (SignBit shl 31) or (Exponent shl 23) or Mantissa;
  end else if (Exponent = 0) and (Mantissa = 0) then
    Bits := SignBit shl 31
  else if (Exponent = 0) and (Mantissa <> 0) then begin
    while (Mantissa and $0400) = 0 do begin
      Mantissa := Mantissa shl 1;
      Dec(Exponent);
    end;
    Inc(Exponent);
    Mantissa := Mantissa and not $0400;
    Exponent := Exponent + 112;
    Mantissa := Mantissa shl 13;
    Bits := (SignBit shl 31) or (Exponent shl 23) or Mantissa;
  end else if (Exponent = 31) and (Mantissa = 0) then
    Bits := (SignBit shl 31) or $7F800000
  else
    Bits := (SignBit shl 31) or $7F800000 or (Mantissa shl 13);
  Result := PSingle(@Bits)^;
end;

initialization
{$IFDEF CPUX86_64}
  vSIMD := 0;
{$ELSE}
  try
    asm
      pusha
      mov eax, $80000000
      cpuid
      cmp eax, $80000000
      jbe @@Done
      mov eax, $80000001
      cpuid
      test edx, $80000000
      jz @@Done
      mov vSIMD, 1
@@Done:
      popa
    end;
  except
    vSIMD := 0;
  end;
{$ENDIF}
finalization
end.
