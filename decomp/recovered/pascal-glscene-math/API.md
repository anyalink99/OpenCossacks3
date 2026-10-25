# Установленные GLScene math routines

| Native VA | Байтов | Carrier | Прототип (конкретная перегрузка) |
| --- | ---: | --- | --- |
| `004A2224` | 31 | 2003 | `function PointMake(const x, y, z: Single) : TVector;` |
| `004A2244` | 24 | 2003 | `function PointMake(const v : TAffineVector) : TVector;` |
| `004A227C` | 29 | 2003 | `procedure SetVector(var v : TVector; const av : TAffineVector; w : Single = 0);` |
| `004A229C` | 23 | 2003 | `procedure SetVector(var v : TVector; const vSrc : TVector);` |
| `004A22B4` | 33 | 2003 | `procedure MakePoint(var v : TVector; const x, y, z: Single);` |
| `004A2478` | 35 | 2003 | `procedure AddVector(var v : TAffineVector; const f : Single);` |
| `004A2B6C` | 28 | 2003 | `function Lerp(const start, stop, t : Single) : Single;` |
| `004A2DB0` | 68 | 2003 | `function VectorLerp(const V1, V2: TVector; t: Single): TVector;` |
| `004A2E78` | 237 | 2003 | `function VectorAngleLerp(const v1, v2 : TAffineVector; t : Single) : TAffineVector;` |
| `004A2FDC` | 166 | 2003 | `procedure VectorArrayLerp(const src1, src2 : PVectorArray; t : Single; n : Integer; dest : PVectorArray);` |
| `004A3140` | 135 | 2003 | `procedure VectorArrayLerp(const src1, src2 : PAffineVectorArray; t : Single; n : Integer; dest : PAffineVectorArray);` |
| `004A323C` | 38 | 2003 | `function VectorNorm(const x, y : Single) : Single;` |
| `004A3664` | 38 | 2003 | `procedure ScaleVector(var v : TVector; const factor : TVector);` |
| `004A39D0` | 64 | 2003 | `function VectorPerpendicular(const V, N : TAffineVector) : TAffineVector;` |
| `004A3D14` | 43 | 2003 | `function VectorAbs(const v : TVector) : TVector;` |
| `004A3DE8` | 35 | 2003 | `function CreateScaleMatrix(const V: TAffineVector): TMatrix;` |
| `004A3E0C` | 36 | 2003 | `function CreateTranslationMatrix(const V: TAffineVector): TMatrix;` |
| `004A3E30` | 56 | 2003 | `function CreateScaleAndTranslationMatrix(const scale, offset : TVector): TMatrix;` |
| `004A3E68` | 65 | 2003 | `function CreateRotationMatrixX(const sine, cosine: Single) : TMatrix;` |
| `004A3EAC` | 65 | 2003 | `function CreateRotationMatrixY(const sine, cosine: Single): TMatrix;` |
| `004A3EF0` | 65 | 2003 | `function CreateRotationMatrixZ(const sine, cosine: Single): TMatrix;` |
| `004A569C` | 69 | 2003 | `procedure CalcPlaneNormal(const p1, p2, p3 : TAffineVector; var vr : TAffineVector);` |
| `004A56E4` | 69 | 2003 | `procedure CalcPlaneNormal(const p1, p2, p3 : TVector; var vr : TAffineVector);` |
| `004A5784` | 47 | 2003 | `function PlaneMake(const p1, p2, p3 : TAffineVector) : THmgPlane;` |
| `004A609C` | 107 | 2003 | `function QuaternionFromAngleAxis(const angle : Single; const axis : TAffineVector) : TQuaternion;` |
| `004A64B8` | 30 | 2003 | `function DegToRad(const Degrees: Extended): Extended;` |
| `004A6530` | 102 | 2003 | `function NormalizeAngle(angle : Single) : Single;` |
| `004A65BC` | 104 | 2003 | `function NormalizeDegAngle(angle : Single) : Single;` |
| `004A677C` | 55 | 2003 | `function ArcCos(const x : Extended): Extended;` |
| `004A67D4` | 55 | 2003 | `function ArcSin(const x : Extended) : Extended;` |
| `004A6AF8` | 49 | 2003 | `function Sign(x : Single) : Integer;` |
| `004A6C5C` | 113 | 2003 | `function MaxFloat(const v1, v2, v3 : Single) : Single;` |
| `004A6D20` | 86 | 2003 | `function TriangleArea(const p1, p2, p3 : TAffineVector) : Single;` |
| `004A6EC8` | 37 | 2003 | `function ClampValue(const aValue, aMin : Single) : Single;` |
| `004A7B80` | 89 | 2003 | `function SphereVisibleRadius(distance, radius : Single) : Single;` |
| `004A8448` | 83 | 2003 | `function IsVolumeClipped(const min, max : TAffineVector; const rcci : TRenderContextClippingInfo) : Boolean;` |
| `004A84A0` | 238 | 2003 | `function MakeReflectionMatrix(const planePoint, planeNormal : TAffineVector) : TMatrix;` |
| `004A3A10` | 51 | 2006 | `function VectorReflect(const V, N: TAffineVector): TAffineVector;` |
| `004A4040` | 27 | 2006 | `function CreateRotationMatrix(const anAxis : TVector; angle : Single) : TMatrix;` |
| `004A6848` | 198 | 2006 | `function FastArcTan2(y, x : Single) : Single;` |
