unit OSWGeometry;
// Binary-derived vector primitives used by the bounding-volume routines.
// Some native primitives are hand-written x87 assembly (no compiler FWAIT).
interface
uses OSWVectorTypes;
var
  vSIMD: Byte = 0; // @addr $008F4C08
const
  EPSILON: Single = 1E-40; // @addr $008F4BD4
  EPSILON2: Single = 1E-30; // @addr $008F4BD8
  cOne: Single = 1; // @addr $008F4C14
  WHmgVector: TVector = (0, 0, 0, 1); // @addr $008F4AD4
  IdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)); // @addr $008F4B44
  IdentityQuaternion: TQuaternion = (ImagPart:(0, 0, 0); RealPart:1); // @addr $008F4BC4
function AffineVectorFromVector(const Source: TVector): TAffineVector; // @addr $004A215C @ida "void __usercall $name(void *Source@<eax>, void *Dest@<edx>);"
function VectorMake(const Source: TAffineVector; W: Single = 0): TVector; // @addr $004A21C8 @ida "void __usercall $name(void *Source@<eax>, float W, void *Dest@<edx>);"
function VectorSubtract3(const A, B: TAffineVector): TAffineVector; // @addr $004A2504 @ida "void __usercall $name(void *A@<eax>, void *B@<edx>, void *Dest@<ecx>);"
procedure VectorSubtractAffine(const A, B: TAffineVector; var Dest: TVector); // @addr $004A253C
procedure VectorSubtractMixed(const A: TVector; const B: TAffineVector; var Dest: TVector); // @addr $004A255C
procedure VectorCombine(const A, B: TVector; const Factor: Single; var Dest: TVector); // @addr $004A2968
function VectorDot4(const A, B: TVector): Single; // @addr $004A29E8
function VectorDotMixed(const A: TVector; const B: TAffineVector): Single; // @addr $004A2A08
function VectorCross4(const A, B: TVector): TVector; // @addr $004A2A94 @ida "void __usercall $name(void *A@<eax>, void *B@<edx>, void *Dest@<ecx>);"
procedure VectorCross4Into(const A, B: TVector; var Dest: TVector); // @addr $004A2ACC
procedure VectorCrossMixed(const A, B: TVector; var Dest: TAffineVector); // @addr $004A2B04
procedure NormalizeVector3(var Vector: TAffineVector); // @addr $004A328C
function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector; IntersectPoint: PVector = nil; IntersectNormal: PVector = nil): Boolean; // @addr $004A758C
function AffineVectorMake(X, Y, Z: Single): TAffineVector; // @addr $004A2144 @ida "void __usercall $name(float X, float Y, float Z, void *Dest@<eax>);"
procedure SetVector3(var Dest: TAffineVector; const Source: TVector); // @addr $004A21A0
procedure SetVectorXYZ(var Dest: TAffineVector; X, Y, Z: Single); // @addr $004A22F4
function VectorAddScalar(const Vector: TVector; Value: Single): TAffineVector; // @addr $004A23D4 @ida "void __usercall $name(void *Vector@<eax>, float Value, void *Dest@<edx>);"
procedure AddVector3(var Dest: TAffineVector; const Delta: TAffineVector); // @addr $004A23F8
procedure AddVector4(var Dest: TAffineVector; const Delta: TVector); // @addr $004A2414
function VectorSubtractScalar(const Vector: TVector; Value: Single): TAffineVector; // @addr $004A260C @ida "void __usercall $name(void *Vector@<eax>, float Value, void *Dest@<edx>);"
procedure ScaleVector(var Vector: TAffineVector; const Scale: TAffineVector); // @addr $004A3648
function VectorDistance2(const A, B: TAffineVector): Single; // @addr $004A3950
function VectorTransform4(const Vector: TVector; const Matrix: TMatrix): TVector; // @addr $004A4814 @ida "void __usercall $name(void *Vector@<eax>, void *Matrix@<edx>, void *Dest@<ecx>);"
function VectorTransform3(const Vector: TAffineVector; const Matrix: TMatrix): TAffineVector; // @addr $004A4910 @ida "void __usercall $name(void *Vector@<eax>, void *Matrix@<edx>, void *Dest@<ecx>);"
function VectorTransformDirection(const Vector: TAffineVector; const Matrix: TMatrix): TAffineVector; // @addr $004A49B8 @ida "void __usercall $name(void *Vector@<eax>, void *Matrix@<edx>, void *Dest@<ecx>);"
procedure SetAffineMatrix(var Dest: TAffineMatrix; const Source: TMatrix); // @addr $004A3DB0
function AffineMatrixDeterminant(const Matrix: TAffineMatrix): Single; // @addr $004A4AF4
function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single; // @addr $004A4B34
procedure ScaleMatrix(var Matrix: TMatrix; const Factor: Single); // @addr $004A4F8C
procedure TranslateMatrix(var Matrix: TMatrix; const Delta: TAffineVector); // @addr $004A4FC8
procedure TransposeMatrix(var Matrix: TMatrix); // @addr $004A5048
procedure TransposeScaleMatrix3(const Source: TMatrix; var Dest: TMatrix; var Scale: Single); // @addr $004A5110
function QuaternionMultiply(const Left, Right: TQuaternion): TQuaternion; // @addr $004A5E6C @ida "void __usercall $name(void *Left@<eax>, void *Right@<edx>, void *Dest@<ecx>);"
function MatrixDeterminant(const Matrix: TMatrix): Single; // @addr $004A4B7C
procedure AdjointMatrix(var Matrix: TMatrix); // @addr $004A4C3C
procedure InvertMatrix(var Matrix: TMatrix); // @addr $004A50B8
function VectorNorm4(const Vector: TVector): Single; // @addr $004A3278
procedure NormalizeVector4(var Vector: TVector); // @addr $004A3418
procedure NormalizeMatrix(var Matrix: TMatrix); // @addr $004A4FE8
function AnglePreservingMatrixInvert(const Matrix: TMatrix): TMatrix; // @addr $004A5158 @ida "void __usercall $name(void *Matrix@<eax>, void *Dest@<edx>);"
function QuaternionMagnitude(const Quaternion: TQuaternion): Single; // @addr $004A5DE8
procedure NormalizeQuaternion(var Quaternion: TQuaternion); // @addr $004A5E10
function QuaternionToMatrix(Quaternion: TQuaternion): TMatrix; // @addr $004A5F08 @ida "void __usercall $name(void *Quaternion@<eax>, void *Dest@<edx>);"
function VectorNorm3(const Vector: TAffineVector): Single; // @addr $004A3264
procedure ScaleVectorScalar(var Vector: TAffineVector; const Factor: Single); // @addr $004A35D4
procedure VectorSubtract3Into(const A, B: TAffineVector; var Dest: TAffineVector); // @addr $004A2520
function VectorDot3(const A, B: TAffineVector): Single; // @addr $004A29D0
function VectorScale3(const Vector: TAffineVector; Factor: Single): TAffineVector; // @addr $004A368C @ida "void __usercall $name(void *Vector@<eax>, float Factor, void *Dest@<edx>);"
function VectorAdd3(const A, B: TAffineVector): TAffineVector; // @addr $004A2338 @ida "void __usercall $name(void *A@<eax>, void *B@<edx>, void *Dest@<ecx>);"
function VectorDistance3(const A, B: TAffineVector): Single; // @addr $004A3910
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector); // @addr $004A5B0C
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single; // @addr $004A5D98
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector; // @addr $004A597C @ida "void __usercall $name(void *Point@<eax>, void *LinePoint@<edx>, void *LineDirection@<ecx>, void *Dest);"
function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single; // @addr $004A59E8
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector; // @addr $004A5A20 @ida "void __usercall $name(void *Point@<eax>, void *SegmentStart@<edx>, void *SegmentStop@<ecx>, void *Dest);"
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single; // @addr $004A5AD4
procedure VectorSubtract4Into(const A, B: TVector; var Dest: TVector); // @addr $004A25C4
function PointProject(const Point, Origin, Direction: TVector): Single; // @addr $004A2A40
function VectorDistanceSquared4(const A, B: TVector): Single; // @addr $004A396C
function PlaneEvaluatePoint(const Plane, Point: TVector): Single; // @addr $004A5810
procedure CombineVector4(var Dest: TVector; const Vector: TVector; var Factor: Single); // @addr $004A280C
function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector; IntersectPoint: PVector = nil): Boolean; // @addr $004A74DC
function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single; var Intersect1, Intersect2: TVector): Integer; // @addr $004A76EC
function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector = nil): Integer; // @addr $004A7BE0
implementation
{ @routine $004A25C4 VectorSubtract4Into }
procedure VectorSubtract4Into(const A, B: TVector; var Dest: TVector);
asm
  TEST vSIMD, 1
  JZ @@FPU
  MOVQ MM0, [EAX]
  DB $0F,$0F,$02,$9A // PFSUB MM0, [EDX]
  MOVQ [ECX], MM0
  MOVQ MM1, [EAX+8]
  DB $0F,$0F,$4A,$08,$9A // PFSUB MM1, [EDX+8]
  MOVQ [ECX+8], MM1
  DB $0F,$0E // FEMMS
  RET
@@FPU:
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
  FLD DWORD PTR [EAX+12]
  FSUB DWORD PTR [EDX+12]
  FSTP DWORD PTR [ECX+12]
end;
{ @end $004A25C4 }
{ @routine $004A2A40 PointProject }
function PointProject(const Point, Origin, Direction: TVector): Single;
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FMUL DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FMUL DWORD PTR [ECX+4]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FMUL DWORD PTR [ECX+8]
  FADDP ST(1), ST(0)
end;
{ @end $004A2A40 }
{ @routine $004A396C VectorDistanceSquared4 }
function VectorDistanceSquared4(const A, B: TVector): Single;
asm
  // The native homogeneous overload intentionally ignores W.
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
end;
{ @end $004A396C }
{ @routine $004A5810 PlaneEvaluatePoint }
function PlaneEvaluatePoint(const Plane, Point: TVector): Single;
asm
  FLD DWORD PTR [EAX]
  FMUL DWORD PTR [EDX]
  FLD DWORD PTR [EAX+4]
  FMUL DWORD PTR [EDX+4]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL DWORD PTR [EDX+8]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+12]
  FADDP ST(1), ST(0)
end;
{ @end $004A5810 }
{ @routine $004A280C CombineVector4 }
procedure CombineVector4(var Dest: TVector; const Vector: TVector; var Factor: Single);
asm
  TEST vSIMD, 1
  JZ @@FPU
  MOVD MM2, [ECX]
  PUNPCKLDQ MM2, MM2
  MOVQ MM0, [EDX]
  DB $0F,$0F,$C2,$B4 // PFMUL MM0, MM2
  DB $0F,$0F,$00,$9E // PFADD MM0, [EAX]
  MOVQ [EAX], MM0
  MOVQ MM1, [EDX+8]
  DB $0F,$0F,$CA,$B4 // PFMUL MM1, MM2
  DB $0F,$0F,$48,$08,$9E // PFADD MM1, [EAX+8]
  MOVQ [EAX+8], MM1
  DB $0F,$0E // FEMMS
  RET
@@FPU:
  FLD DWORD PTR [EDX]
  FMUL DWORD PTR [ECX]
  FADD DWORD PTR [EAX]
  FSTP DWORD PTR [EAX]
  FLD DWORD PTR [EDX+4]
  FMUL DWORD PTR [ECX]
  FADD DWORD PTR [EAX+4]
  FSTP DWORD PTR [EAX+4]
  FLD DWORD PTR [EDX+8]
  FMUL DWORD PTR [ECX]
  FADD DWORD PTR [EAX+8]
  FSTP DWORD PTR [EAX+8]
  FLD DWORD PTR [EDX+12]
  FMUL DWORD PTR [ECX]
  FADD DWORD PTR [EAX+12]
  FSTP DWORD PTR [EAX+12]
end;
{ @end $004A280C }
{ @routine $004A74DC RayCastPlaneIntersect }
function RayCastPlaneIntersect(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector; IntersectPoint: PVector): Boolean;
var Offset: TVector;
    T, D: Single;
begin
  D := VectorDot4(RayVector, PlaneNormal);
  Result := (D > EPSILON2) or (D < -EPSILON2);
  if Result and Assigned(IntersectPoint) then begin
    VectorSubtract4Into(PlanePoint, RayStart, Offset);
    D := 1/D;
    T := VectorDot4(Offset, PlaneNormal)*D;
    if T > 0 then
      VectorCombine(RayStart, RayVector, T, IntersectPoint^)
    else
      Result := False;
  end;
end;
{ @end $004A74DC }
{ @routine $004A76EC RayCastSphereIntersect }
function RayCastSphereIntersect(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single; var Intersect1, Intersect2: TVector): Integer;
var Projection, D2: Single;
    Bits: Integer;
    ProjectedPoint: TVector;
begin
  Projection := PointProject(SphereCenter, RayStart, RayVector);
  VectorCombine(RayStart, RayVector, Projection, ProjectedPoint);
  D2 := SphereRadius*SphereRadius - VectorDistanceSquared4(SphereCenter, ProjectedPoint);
  // Preserve the native signed bit-pattern tests, including their behaviour
  // for negative zero and non-finite values; do not replace with D2 >= 0.
  Bits := PInteger(@D2)^;
  if Bits >= 0 then begin
    if Bits = 0 then begin
      if PInteger(@Projection)^ > 0 then begin
        VectorCombine(RayStart, RayVector, Projection, Intersect1);
        Result := 1;
        Exit;
      end;
    end else if Bits > 0 then begin
      D2 := Sqrt(D2);
      if Projection >= D2 then begin
        VectorCombine(RayStart, RayVector, Projection-D2, Intersect1);
        VectorCombine(RayStart, RayVector, Projection+D2, Intersect2);
        Result := 2;
        Exit;
      end else if Projection+D2 >= 0 then begin
        VectorCombine(RayStart, RayVector, Projection+D2, Intersect1);
        Result := 1;
        Exit;
      end;
    end;
  end;
  Result := 0;
end;
{ @end $004A76EC }
{ @routine $004A7BE0 IntersectLinePlane }
function IntersectLinePlane(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer;
var A, B: Extended;
    T: Single;
begin
  A := VectorDot4(Plane, Direction);
  B := PlaneEvaluatePoint(Plane, Point);
  if A = 0 then begin
    if B = 0 then
      Result := -1
    else
      Result := 0;
  end else begin
    if Assigned(IntersectPoint) then begin
      T := -B/A;
      IntersectPoint^ := Point;
      CombineVector4(IntersectPoint^, Direction, T);
    end;
    Result := 1;
  end;
end;
{ @end $004A7BE0 }
{ @routine $004A2520 VectorSubtract3Into }
procedure VectorSubtract3Into(const A, B: TAffineVector; var Dest: TAffineVector);
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
end;
{ @end $004A2520 }
{ @routine $004A29D0 VectorDot3 }
function VectorDot3(const A, B: TAffineVector): Single;
asm
  FLD DWORD PTR [EAX]
  FMUL DWORD PTR [EDX]
  FLD DWORD PTR [EAX+4]
  FMUL DWORD PTR [EDX+4]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL DWORD PTR [EDX+8]
  FADDP ST(1), ST(0)
end;
{ @end $004A29D0 }
{ @routine $004A368C VectorScale3 }
function VectorScale3(const Vector: TAffineVector; Factor: Single): TAffineVector;
asm
  FLD DWORD PTR [EAX]
  FMUL Factor
  FSTP DWORD PTR [EDX]
  FLD DWORD PTR [EAX+4]
  FMUL Factor
  FSTP DWORD PTR [EDX+4]
  FLD DWORD PTR [EAX+8]
  FMUL Factor
  FSTP DWORD PTR [EDX+8]
end;
{ @end $004A368C }
{ @routine $004A2338 VectorAdd3 }
function VectorAdd3(const A, B: TAffineVector): TAffineVector;
asm
  FLD DWORD PTR [EAX]
  FADD DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FADD DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FADD DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
end;
{ @end $004A2338 }
{ @routine $004A3910 VectorDistance3 }
function VectorDistance3(const A, B: TAffineVector): Single;
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FSQRT
end;
{ @end $004A3910 }
{ @routine $004A5B0C SegmentSegmentClosestPoint }
procedure SegmentSegmentClosestPoint(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector);
const SmallNumber = 0.000000001;
var
  U, V, W: TAffineVector;
  A, B, C, D, E, Denominator, SC, SN, SD, TC, TN, TD: Single;
begin
  VectorSubtract3Into(S0Stop, S0Start, U);
  VectorSubtract3Into(S1Stop, S1Start, V);
  VectorSubtract3Into(S0Start, S1Start, W);
  A := VectorDot3(U, U);
  B := VectorDot3(U, V);
  C := VectorDot3(V, V);
  D := VectorDot3(U, W);
  E := VectorDot3(V, W);
  Denominator := A*C - B*B;
  SD := Denominator;
  TD := Denominator;
  if Denominator < SmallNumber then begin
    SN := 0;
    SD := 1;
    TN := E;
    TD := C;
  end else begin
    SN := B*E - C*D;
    TN := A*E - B*D;
    if SN < 0 then begin
      SN := 0;
      TN := E;
      TD := C;
    end else if SN > SD then begin
      SN := SD;
      TN := E + B;
      TD := C;
    end;
  end;
  if TN < 0 then begin
    TN := 0;
    if -D < 0 then
      SN := 0
    else if -D > A then
      SN := SD
    else begin
      SN := -D;
      SD := A;
    end;
  end else if TN > TD then begin
    TN := TD;
    if -D + B < 0 then
      SN := 0
    else if -D + B > A then
      SN := SD
    else begin
      SN := -D + B;
      SD := A;
    end;
  end;
  if Abs(SN) < SmallNumber then
    SC := 0
  else
    SC := SN/SD;
  if Abs(TN) < SmallNumber then
    TC := 0
  else
    TC := TN/TD;
  Closest0 := VectorAdd3(S0Start, VectorScale3(U, SC));
  Closest1 := VectorAdd3(S1Start, VectorScale3(V, TC));
end;
{ @end $004A5B0C }
{ @routine $004A5D98 SegmentSegmentDistance }
function SegmentSegmentDistance(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector): Single;
var Closest0, Closest1: TAffineVector;
begin
  SegmentSegmentClosestPoint(S0Start, S0Stop, S1Start, S1Stop, Closest0, Closest1);
  Result := VectorDistance3(Closest0, Closest1);
end;
{ @end $004A5D98 }
{ @routine $004A597C PointLineClosestPoint }
function PointLineClosestPoint(const Point, LinePoint, LineDirection: TAffineVector): TAffineVector;
var Offset: TAffineVector;
    Numerator, Denominator, Factor: Double;
begin
  Offset := VectorSubtract3(Point, LinePoint);
  Numerator := VectorDot3(Offset, LineDirection);
  Denominator := VectorDot3(LineDirection, LineDirection);
  Factor := Numerator/Denominator;
  Result := VectorAdd3(LinePoint, VectorScale3(LineDirection, Factor));
end;
{ @end $004A597C }
{ @routine $004A59E8 PointLineDistance }
function PointLineDistance(const Point, LinePoint, LineDirection: TAffineVector): Single;
var Closest: TAffineVector;
begin
  Closest := PointLineClosestPoint(Point, LinePoint, LineDirection);
  Result := VectorDistance3(Point, Closest);
end;
{ @end $004A59E8 }
{ @routine $004A5A20 PointSegmentClosestPoint }
function PointSegmentClosestPoint(const Point, SegmentStart, SegmentStop: TAffineVector): TAffineVector;
var Offset, Direction: TAffineVector;
    Numerator, Denominator, Factor: Double;
begin
  Direction := VectorSubtract3(SegmentStop, SegmentStart);
  Offset := VectorSubtract3(Point, SegmentStart);
  Numerator := VectorDot3(Offset, Direction);
  Denominator := VectorDot3(Direction, Direction);
  Factor := Numerator/Denominator;
  // The game uses Double intermediates and an inline clamp, unlike the
  // inspected library revision's Single intermediates and ClampValue call.
  if Factor > 1 then
    Factor := 1
  else if Factor < 0 then
    Factor := 0;
  Result := VectorAdd3(SegmentStart, VectorScale3(Direction, Factor));
end;
{ @end $004A5A20 }
{ @routine $004A5AD4 PointSegmentDistance }
function PointSegmentDistance(const Point, SegmentStart, SegmentStop: TAffineVector): Single;
var Closest: TAffineVector;
begin
  Closest := PointSegmentClosestPoint(Point, SegmentStart, SegmentStop);
  Result := VectorDistance3(Point, Closest);
end;
{ @end $004A5AD4 }
{ @routine $004A3264 VectorNorm3 }
function VectorNorm3(const Vector: TAffineVector): Single;
asm
  FLD DWORD PTR [EAX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
end;
{ @end $004A3264 }
{ @routine $004A35D4 ScaleVectorScalar }
procedure ScaleVectorScalar(var Vector: TAffineVector; const Factor: Single);
asm
  FLD DWORD PTR [EAX]
  FMUL Factor
  FSTP DWORD PTR [EAX]
  FLD DWORD PTR [EAX+4]
  FMUL Factor
  FSTP DWORD PTR [EAX+4]
  FLD DWORD PTR [EAX+8]
  FMUL Factor
  FSTP DWORD PTR [EAX+8]
end;
{ @end $004A35D4 }
{ @routine $004A5DE8 QuaternionMagnitude }
function QuaternionMagnitude(const Quaternion: TQuaternion): Single;
begin
  Result := Sqrt(VectorNorm3(Quaternion.ImagPart) + Sqr(Quaternion.RealPart));
end;
{ @end $004A5DE8 }
{ @routine $004A5E10 NormalizeQuaternion }
procedure NormalizeQuaternion(var Quaternion: TQuaternion);
var Magnitude, Factor: Single;
begin
  Magnitude := QuaternionMagnitude(Quaternion);
  if Magnitude > EPSILON2 then begin
    Factor := 1/Magnitude;
    ScaleVectorScalar(Quaternion.ImagPart, Factor);
    Quaternion.RealPart := Quaternion.RealPart*Factor;
  end else
    Quaternion := IdentityQuaternion;
end;
{ @end $004A5E10 }
{ @routine $004A5F08 QuaternionToMatrix }
function QuaternionToMatrix(Quaternion: TQuaternion): TMatrix;
var W, X, Y, Z, XX, XY, XZ, XW, YY, YZ, YW, ZZ, ZW: Single;
begin
  NormalizeQuaternion(Quaternion);
  W := Quaternion.RealPart;
  X := Quaternion.ImagPart[0];
  Y := Quaternion.ImagPart[1];
  Z := Quaternion.ImagPart[2];
  XX := X*X;
  XY := X*Y;
  XZ := X*Z;
  XW := X*W;
  YY := Y*Y;
  YZ := Y*Z;
  YW := Y*W;
  ZZ := Z*Z;
  ZW := Z*W;
  Result[0,0] := 1 - 2*(YY + ZZ);
  Result[1,0] := 2*(XY - ZW);
  Result[2,0] := 2*(XZ + YW);
  Result[3,0] := 0;
  Result[0,1] := 2*(XY + ZW);
  Result[1,1] := 1 - 2*(XX + ZZ);
  Result[2,1] := 2*(YZ - XW);
  Result[3,1] := 0;
  Result[0,2] := 2*(XZ - YW);
  Result[1,2] := 2*(YZ + XW);
  Result[2,2] := 1 - 2*(XX + YY);
  Result[3,2] := 0;
  Result[0,3] := 0;
  Result[1,3] := 0;
  Result[2,3] := 0;
  Result[3,3] := 1;
end;
{ @end $004A5F08 }
{ @routine $004A4B7C MatrixDeterminant }
function MatrixDeterminant(const Matrix: TMatrix): Single;
begin
  Result := Matrix[0,0]*MatrixDetInternal(Matrix[1,1], Matrix[2,1], Matrix[3,1], Matrix[1,2], Matrix[2,2], Matrix[3,2], Matrix[1,3], Matrix[2,3], Matrix[3,3])
    - Matrix[0,1]*MatrixDetInternal(Matrix[1,0], Matrix[2,0], Matrix[3,0], Matrix[1,2], Matrix[2,2], Matrix[3,2], Matrix[1,3], Matrix[2,3], Matrix[3,3])
    + Matrix[0,2]*MatrixDetInternal(Matrix[1,0], Matrix[2,0], Matrix[3,0], Matrix[1,1], Matrix[2,1], Matrix[3,1], Matrix[1,3], Matrix[2,3], Matrix[3,3])
    - Matrix[0,3]*MatrixDetInternal(Matrix[1,0], Matrix[2,0], Matrix[3,0], Matrix[1,1], Matrix[2,1], Matrix[3,1], Matrix[1,2], Matrix[2,2], Matrix[3,2]);
end;
{ @end $004A4B7C }
{ @routine $004A4C3C AdjointMatrix }
procedure AdjointMatrix(var Matrix: TMatrix);
var
  A1, A2, A3, A4, B1, B2, B3, B4,
  C1, C2, C3, C4, D1, D2, D3, D4: Single;
begin
  A1 := Matrix[0,0]; B1 := Matrix[0,1]; C1 := Matrix[0,2]; D1 := Matrix[0,3];
  A2 := Matrix[1,0]; B2 := Matrix[1,1]; C2 := Matrix[1,2]; D2 := Matrix[1,3];
  A3 := Matrix[2,0]; B3 := Matrix[2,1]; C3 := Matrix[2,2]; D3 := Matrix[2,3];
  A4 := Matrix[3,0]; B4 := Matrix[3,1]; C4 := Matrix[3,2]; D4 := Matrix[3,3];
  Matrix[0,0] := MatrixDetInternal(B2, B3, B4, C2, C3, C4, D2, D3, D4);
  Matrix[1,0] := -MatrixDetInternal(A2, A3, A4, C2, C3, C4, D2, D3, D4);
  Matrix[2,0] := MatrixDetInternal(A2, A3, A4, B2, B3, B4, D2, D3, D4);
  Matrix[3,0] := -MatrixDetInternal(A2, A3, A4, B2, B3, B4, C2, C3, C4);
  Matrix[0,1] := -MatrixDetInternal(B1, B3, B4, C1, C3, C4, D1, D3, D4);
  Matrix[1,1] := MatrixDetInternal(A1, A3, A4, C1, C3, C4, D1, D3, D4);
  Matrix[2,1] := -MatrixDetInternal(A1, A3, A4, B1, B3, B4, D1, D3, D4);
  Matrix[3,1] := MatrixDetInternal(A1, A3, A4, B1, B3, B4, C1, C3, C4);
  Matrix[0,2] := MatrixDetInternal(B1, B2, B4, C1, C2, C4, D1, D2, D4);
  Matrix[1,2] := -MatrixDetInternal(A1, A2, A4, C1, C2, C4, D1, D2, D4);
  Matrix[2,2] := MatrixDetInternal(A1, A2, A4, B1, B2, B4, D1, D2, D4);
  Matrix[3,2] := -MatrixDetInternal(A1, A2, A4, B1, B2, B4, C1, C2, C4);
  Matrix[0,3] := -MatrixDetInternal(B1, B2, B3, C1, C2, C3, D1, D2, D3);
  Matrix[1,3] := MatrixDetInternal(A1, A2, A3, C1, C2, C3, D1, D2, D3);
  Matrix[2,3] := -MatrixDetInternal(A1, A2, A3, B1, B2, B3, D1, D2, D3);
  Matrix[3,3] := MatrixDetInternal(A1, A2, A3, B1, B2, B3, C1, C2, C3);
end;
{ @end $004A4C3C }
{ @routine $004A50B8 InvertMatrix }
procedure InvertMatrix(var Matrix: TMatrix);
var Det: Single;
begin
  Det := MatrixDeterminant(Matrix);
  if Abs(Det) < EPSILON then
    Matrix := IdentityHmgMatrix
  else begin
    AdjointMatrix(Matrix);
    ScaleMatrix(Matrix, 1/Det);
  end;
end;
{ @end $004A50B8 }
{ @routine $004A3278 VectorNorm4 }
function VectorNorm4(const Vector: TVector): Single;
asm
  // Like the native implementation, ignore W when computing the norm.
  FLD DWORD PTR [EAX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
end;
{ @end $004A3278 }
{ @routine $004A3418 NormalizeVector4 }
procedure NormalizeVector4(var Vector: TVector);
asm
  TEST vSIMD, 1
  JZ @@FPU
  MOVQ MM0, [EAX]
  MOVD MM1, [EAX+8]
  MOVQ MM4, MM0
  MOVQ MM3, MM1
  DB $0F,$0F,$C0,$B4 // PFMUL MM0, MM0
  DB $0F,$0F,$C9,$B4 // PFMUL MM1, MM1
  DB $0F,$0F,$C0,$AE // PFACC MM0, MM0
  DB $0F,$0F,$C1,$9E // PFADD MM0, MM1
  DB $0F,$0F,$C8,$97 // PFRSQRT MM1, MM0
  MOVQ MM2, MM1
  DB $0F,$0F,$C9,$B4 // PFMUL MM1, MM1
  DB $0F,$0F,$C8,$A7 // PFRSQIT1 MM1, MM0
  DB $0F,$0F,$CA,$B6 // PFRCPIT2 MM1, MM2
  PUNPCKLDQ MM1, MM1
  DB $0F,$0F,$D9,$B4 // PFMUL MM3, MM1
  DB $0F,$0F,$E1,$B4 // PFMUL MM4, MM1
  MOVD [EAX+8], MM3
  MOVQ [EAX], MM4
  DB $0F,$0E // FEMMS
  XOR EDX, EDX
  MOV [EAX+12], EDX
  RET
@@FPU:
  FLD DWORD PTR [EAX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FSQRT
  FLD1
  FDIVRP ST(1), ST(0)
  FLD ST(0)
  FMUL DWORD PTR [EAX]
  FSTP DWORD PTR [EAX]
  FLD ST(0)
  FMUL DWORD PTR [EAX+4]
  FSTP DWORD PTR [EAX+4]
  FMUL DWORD PTR [EAX+8]
  FSTP DWORD PTR [EAX+8]
  XOR EDX, EDX
  MOV [EAX+12], EDX
end;
{ @end $004A3418 }
{ @routine $004A4FE8 NormalizeMatrix }
procedure NormalizeMatrix(var Matrix: TMatrix);
begin
  Matrix[0,3] := 0;
  NormalizeVector4(Matrix[0]);
  Matrix[1,3] := 0;
  NormalizeVector4(Matrix[1]);
  Matrix[2] := VectorCross4(Matrix[0], Matrix[1]);
  Matrix[0] := VectorCross4(Matrix[1], Matrix[2]);
  Matrix[3] := WHmgVector;
end;
{ @end $004A4FE8 }
{ @routine $004A5158 AnglePreservingMatrixInvert }
function AnglePreservingMatrixInvert(const Matrix: TMatrix): TMatrix;
var Scale: Single;
begin
  Scale := VectorNorm4(Matrix[0]);
  if Abs(Scale) < EPSILON then begin
    Result := IdentityHmgMatrix;
    Exit;
  end else
    Scale := 1.0/Scale;
  Result[0,3] := 0;
  Result[1,3] := 0;
  Result[2,3] := 0;
  Result[3,3] := 1;
  TransposeScaleMatrix3(Matrix, Result, Scale);
  Result[3,0] := -(Result[0,0]*Matrix[3,0] + Result[1,0]*Matrix[3,1] + Result[2,0]*Matrix[3,2]);
  Result[3,1] := -(Result[0,1]*Matrix[3,0] + Result[1,1]*Matrix[3,1] + Result[2,1]*Matrix[3,2]);
  Result[3,2] := -(Result[0,2]*Matrix[3,0] + Result[1,2]*Matrix[3,1] + Result[2,2]*Matrix[3,2]);
end;
{ @end $004A5158 }
{ @routine $004A3DB0 SetAffineMatrix }
procedure SetAffineMatrix(var Dest: TAffineMatrix; const Source: TMatrix);
begin
  Dest[0,0] := Source[0,0];
  Dest[0,1] := Source[0,1];
  Dest[0,2] := Source[0,2];
  Dest[1,0] := Source[1,0];
  Dest[1,1] := Source[1,1];
  Dest[1,2] := Source[1,2];
  Dest[2,0] := Source[2,0];
  Dest[2,1] := Source[2,1];
  Dest[2,2] := Source[2,2];
end;
{ @end $004A3DB0 }
{ @routine $004A4AF4 AffineMatrixDeterminant }
function AffineMatrixDeterminant(const Matrix: TAffineMatrix): Single;
begin
  Result := Matrix[0,0]*(Matrix[1,1]*Matrix[2,2] - Matrix[2,1]*Matrix[1,2])
          - Matrix[0,1]*(Matrix[1,0]*Matrix[2,2] - Matrix[2,0]*Matrix[1,2])
          + Matrix[0,2]*(Matrix[1,0]*Matrix[2,1] - Matrix[2,0]*Matrix[1,1]);
end;
{ @end $004A4AF4 }
{ @routine $004A4B34 MatrixDetInternal }
function MatrixDetInternal(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single;
begin
  Result := A1*(B2*C3 - B3*C2) - B1*(A2*C3 - A3*C2) + C1*(A2*B3 - A3*B2);
end;
{ @end $004A4B34 }
{ @routine $004A4F8C ScaleMatrix }
procedure ScaleMatrix(var Matrix: TMatrix; const Factor: Single);
var I: Integer;
begin
  for I := 0 to 3 do begin
    Matrix[I,0] := Matrix[I,0]*Factor;
    Matrix[I,1] := Matrix[I,1]*Factor;
    Matrix[I,2] := Matrix[I,2]*Factor;
    Matrix[I,3] := Matrix[I,3]*Factor;
  end;
end;
{ @end $004A4F8C }
{ @routine $004A4FC8 TranslateMatrix }
procedure TranslateMatrix(var Matrix: TMatrix; const Delta: TAffineVector);
begin
  Matrix[3,0] := Matrix[3,0] + Delta[0];
  Matrix[3,1] := Matrix[3,1] + Delta[1];
  Matrix[3,2] := Matrix[3,2] + Delta[2];
end;
{ @end $004A4FC8 }
{ @routine $004A5048 TransposeMatrix }
procedure TransposeMatrix(var Matrix: TMatrix);
var Temp: Single;
begin
  Temp := Matrix[0,1]; Matrix[0,1] := Matrix[1,0]; Matrix[1,0] := Temp;
  Temp := Matrix[0,2]; Matrix[0,2] := Matrix[2,0]; Matrix[2,0] := Temp;
  Temp := Matrix[0,3]; Matrix[0,3] := Matrix[3,0]; Matrix[3,0] := Temp;
  Temp := Matrix[1,2]; Matrix[1,2] := Matrix[2,1]; Matrix[2,1] := Temp;
  Temp := Matrix[1,3]; Matrix[1,3] := Matrix[3,1]; Matrix[3,1] := Temp;
  Temp := Matrix[2,3]; Matrix[2,3] := Matrix[3,2]; Matrix[3,2] := Temp;
end;
{ @end $004A5048 }
{ @routine $004A5110 TransposeScaleMatrix3 }
procedure TransposeScaleMatrix3(const Source: TMatrix; var Dest: TMatrix; var Scale: Single);
asm
  FLD DWORD PTR [ECX]
  FLD ST(0)
  FMUL DWORD PTR [EAX]
  FSTP DWORD PTR [EDX]
  FLD ST(0)
  FMUL DWORD PTR [EAX+4]
  FSTP DWORD PTR [EDX+16]
  FMUL DWORD PTR [EAX+8]
  FSTP DWORD PTR [EDX+32]
  FLD DWORD PTR [ECX]
  FLD ST(0)
  FMUL DWORD PTR [EAX+16]
  FSTP DWORD PTR [EDX+4]
  FLD ST(0)
  FMUL DWORD PTR [EAX+20]
  FSTP DWORD PTR [EDX+20]
  FMUL DWORD PTR [EAX+24]
  FSTP DWORD PTR [EDX+36]
  FLD DWORD PTR [ECX]
  FLD ST(0)
  FMUL DWORD PTR [EAX+32]
  FSTP DWORD PTR [EDX+8]
  FLD ST(0)
  FMUL DWORD PTR [EAX+36]
  FSTP DWORD PTR [EDX+24]
  FMUL DWORD PTR [EAX+40]
  FSTP DWORD PTR [EDX+40]
end;
{ @end $004A5110 }
{ @routine $004A5E6C QuaternionMultiply }
function QuaternionMultiply(const Left, Right: TQuaternion): TQuaternion;
var Temp: TQuaternion;
begin
  Temp.RealPart := Left.RealPart*Right.RealPart
    - Left.ImagPart[0]*Right.ImagPart[0] - Left.ImagPart[1]*Right.ImagPart[1]
    - Left.ImagPart[2]*Right.ImagPart[2];
  Temp.ImagPart[0] := Left.RealPart*Right.ImagPart[0] + Left.ImagPart[0]*Right.RealPart
    + Left.ImagPart[1]*Right.ImagPart[2] - Left.ImagPart[2]*Right.ImagPart[1];
  Temp.ImagPart[1] := Left.RealPart*Right.ImagPart[1] + Left.ImagPart[1]*Right.RealPart
    + Left.ImagPart[2]*Right.ImagPart[0] - Left.ImagPart[0]*Right.ImagPart[2];
  Temp.ImagPart[2] := Left.RealPart*Right.ImagPart[2] + Left.ImagPart[2]*Right.RealPart
    + Left.ImagPart[0]*Right.ImagPart[1] - Left.ImagPart[1]*Right.ImagPart[0];
  Result := Temp;
end;
{ @end $004A5E6C }
{ @routine $004A215C AffineVectorFromVector }
function AffineVectorFromVector(const Source: TVector): TAffineVector;
begin
  Result[0] := Source[0];
  Result[1] := Source[1];
  Result[2] := Source[2];
end;
{ @end $004A215C }
{ @routine $004A21C8 VectorMake }
function VectorMake(const Source: TAffineVector; W: Single): TVector;
begin
  Result[0] := Source[0];
  Result[1] := Source[1];
  Result[2] := Source[2];
  Result[3] := W;
end;
{ @end $004A21C8 }
{ @routine $004A2504 VectorSubtract3 }
function VectorSubtract3(const A, B: TAffineVector): TAffineVector;
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
end;
{ @end $004A2504 }
{ @routine $004A253C VectorSubtractAffine }
procedure VectorSubtractAffine(const A, B: TAffineVector; var Dest: TVector);
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
  XOR EAX, EAX
  MOV [ECX+12], EAX
end;
{ @end $004A253C }
{ @routine $004A255C VectorSubtractMixed }
procedure VectorSubtractMixed(const A: TVector; const B: TAffineVector; var Dest: TVector);
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FSTP DWORD PTR [ECX+8]
  MOV EDX, [EAX+12]
  // The native instruction really stores EAX, not the just-loaded EDX.
  // Preserve this anomaly; do not silently repair the original implementation.
  MOV [ECX+12], EAX
end;
{ @end $004A255C }
{ @routine $004A2968 VectorCombine }
procedure VectorCombine(const A, B: TVector; const Factor: Single; var Dest: TVector);
asm
  TEST vSIMD, 1
  JZ @@FPU
  MOVD MM2, Factor
  PUNPCKLDQ MM2, MM2
  MOVQ MM4, [EDX]
  MOVQ MM6, [EDX+8]
  DB $0F,$0F,$E2,$B4       // PFMUL MM4, MM2
  DB $0F,$0F,$F2,$B4       // PFMUL MM6, MM2
  DB $0F,$0F,$20,$9E       // PFADD MM4, [EAX]
  DB $0F,$0F,$70,$08,$9E   // PFADD MM6, [EAX+8]
  MOVQ [ECX], MM4
  MOVQ [ECX+8], MM6
  DB $0F,$0E              // FEMMS
  POP EBP
  RET 4
@@FPU:
  FLD Factor
  FLD DWORD PTR [EDX]
  FMUL ST(0), ST(1)
  FADD DWORD PTR [EAX]
  FSTP DWORD PTR [ECX]
  FLD DWORD PTR [EDX+4]
  FMUL ST(0), ST(1)
  FADD DWORD PTR [EAX+4]
  FSTP DWORD PTR [ECX+4]
  FLD DWORD PTR [EDX+8]
  FMUL ST(0), ST(1)
  FADD DWORD PTR [EAX+8]
  FSTP DWORD PTR [ECX+8]
  FLD DWORD PTR [EDX+12]
  FMULP ST(1), ST(0)
  FADD DWORD PTR [EAX+12]
  FSTP DWORD PTR [ECX+12]
end;
{ @end $004A2968 }
{ @routine $004A29E8 VectorDot4 }
function VectorDot4(const A, B: TVector): Single;
asm
  FLD DWORD PTR [EAX]
  FMUL DWORD PTR [EDX]
  FLD DWORD PTR [EAX+4]
  FMUL DWORD PTR [EDX+4]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL DWORD PTR [EDX+8]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+12]
  FMUL DWORD PTR [EDX+12]
  FADDP ST(1), ST(0)
end;
{ @end $004A29E8 }
{ @routine $004A2A08 VectorDotMixed }
function VectorDotMixed(const A: TVector; const B: TAffineVector): Single;
asm
  FLD DWORD PTR [EAX]
  FMUL DWORD PTR [EDX]
  FLD DWORD PTR [EAX+4]
  FMUL DWORD PTR [EDX+4]
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL DWORD PTR [EDX+8]
  FADDP ST(1), ST(0)
end;
{ @end $004A2A08 }
{ @routine $004A2A94 VectorCross4 }
function VectorCross4(const A, B: TVector): TVector;
begin
  Result[0] := A[1]*B[2] - A[2]*B[1];
  Result[1] := A[2]*B[0] - A[0]*B[2];
  Result[2] := A[0]*B[1] - A[1]*B[0];
  Result[3] := 0;
end;
{ @end $004A2A94 }
{ @routine $004A2ACC VectorCross4Into }
procedure VectorCross4Into(const A, B: TVector; var Dest: TVector);
begin
  Dest[0] := A[1]*B[2] - A[2]*B[1];
  Dest[1] := A[2]*B[0] - A[0]*B[2];
  Dest[2] := A[0]*B[1] - A[1]*B[0];
  Dest[3] := 0;
end;
{ @end $004A2ACC }
{ @routine $004A2B04 VectorCrossMixed }
procedure VectorCrossMixed(const A, B: TVector; var Dest: TAffineVector);
begin
  Dest[0] := A[1]*B[2] - A[2]*B[1];
  Dest[1] := A[2]*B[0] - A[0]*B[2];
  Dest[2] := A[0]*B[1] - A[1]*B[0];
end;
{ @end $004A2B04 }
{ @routine $004A328C NormalizeVector3 }
procedure NormalizeVector3(var Vector: TAffineVector);
asm
  TEST vSIMD, 1
  JZ @@FPU
  MOVQ MM0, [EAX]
  MOVD MM1, [EAX+8]
  MOVQ MM4, MM0
  MOVQ MM3, MM1
  DB $0F,$0F,$C0,$B4       // PFMUL MM0, MM0
  DB $0F,$0F,$C9,$B4       // PFMUL MM1, MM1
  DB $0F,$0F,$C0,$AE       // PFACC MM0, MM0
  DB $0F,$0F,$C1,$9E       // PFADD MM0, MM1
  DB $0F,$0F,$C8,$97       // PFRSQRT MM1, MM0
  MOVQ MM2, MM1
  DB $0F,$0F,$C9,$B4       // PFMUL MM1, MM1
  DB $0F,$0F,$C8,$A7       // PFRSQIT1 MM1, MM0
  DB $0F,$0F,$CA,$B6       // PFRCPIT2 MM1, MM2
  PUNPCKLDQ MM1, MM1
  DB $0F,$0F,$D9,$B4       // PFMUL MM3, MM1
  DB $0F,$0F,$E1,$B4       // PFMUL MM4, MM1
  MOVD [EAX+8], MM3
  MOVQ [EAX], MM4
  DB $0F,$0E              // FEMMS
  RET
@@FPU:
  FLD DWORD PTR [EAX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FSQRT
  FLD1
  FDIVRP ST(1), ST(0)
  FLD ST(0)
  FMUL DWORD PTR [EAX]
  FSTP DWORD PTR [EAX]
  FLD ST(0)
  FMUL DWORD PTR [EAX+4]
  FSTP DWORD PTR [EAX+4]
  FMUL DWORD PTR [EAX+8]
  FSTP DWORD PTR [EAX+8]
end;
{ @end $004A328C }
{ @routine $004A758C RayCastTriangleIntersect }
function RayCastTriangleIntersect(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector; IntersectPoint: PVector; IntersectNormal: PVector): Boolean;
var PVec: TAffineVector;
    V1, V2, QVec, TVec: TVector;
    T, U, V, Det, InvDet: Single;
begin
  VectorSubtractAffine(P2, P1, V1);
  VectorSubtractAffine(P3, P1, V2);
  VectorCrossMixed(RayVector, V2, PVec);
  Det := VectorDotMixed(V1, PVec);
  if (Det < EPSILON2) and (Det > -EPSILON2) then
  begin
    Result := False;
    Exit;
  end;
  InvDet := cOne / Det;
  VectorSubtractMixed(RayStart, P1, TVec);
  U := VectorDotMixed(TVec, PVec) * InvDet;
  if (U < 0) or (U > 1) then Result := False
  else
  begin
    QVec := VectorCross4(TVec, V1);
    V := VectorDot4(RayVector, QVec) * InvDet;
    Result := (V >= 0) and (U + V <= 1);
    if Result then
    begin
      T := VectorDot4(V2, QVec) * InvDet;
      if T > 0 then
      begin
        if IntersectPoint <> nil then VectorCombine(RayStart, RayVector, T, IntersectPoint^);
        if IntersectNormal <> nil then VectorCross4Into(V1, V2, IntersectNormal^);
      end
      else Result := False;
    end;
  end;
end;
{ @end $004A758C }
{ @routine $004A2144 AffineVectorMake }
function AffineVectorMake(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;
{ @end $004A2144 }
{ @routine $004A21A0 SetVector3 }
procedure SetVector3(var Dest: TAffineVector; const Source: TVector);
begin
  Dest[0] := Source[0];
  Dest[1] := Source[1];
  Dest[2] := Source[2];
end;
{ @end $004A21A0 }
{ @routine $004A22F4 SetVectorXYZ }
procedure SetVectorXYZ(var Dest: TAffineVector; X, Y, Z: Single);
begin
  Dest[0] := X;
  Dest[1] := Y;
  Dest[2] := Z;
end;
{ @end $004A22F4 }
{ @routine $004A23D4 VectorAddScalar }
function VectorAddScalar(const Vector: TVector; Value: Single): TAffineVector;
begin
  Result[0] := Vector[0] + Value;
  Result[1] := Vector[1] + Value;
  Result[2] := Vector[2] + Value;
end;
{ @end $004A23D4 }
{ @routine $004A23F8 AddVector3 }
procedure AddVector3(var Dest: TAffineVector; const Delta: TAffineVector);
asm
  FLD DWORD PTR [EAX]
  FADD DWORD PTR [EDX]
  FSTP DWORD PTR [EAX]
  FLD DWORD PTR [EAX+4]
  FADD DWORD PTR [EDX+4]
  FSTP DWORD PTR [EAX+4]
  FLD DWORD PTR [EAX+8]
  FADD DWORD PTR [EDX+8]
  FSTP DWORD PTR [EAX+8]
end;
{ @end $004A23F8 }
{ @routine $004A2414 AddVector4 }
procedure AddVector4(var Dest: TAffineVector; const Delta: TVector);
asm
  FLD DWORD PTR [EAX]
  FADD DWORD PTR [EDX]
  FSTP DWORD PTR [EAX]
  FLD DWORD PTR [EAX+4]
  FADD DWORD PTR [EDX+4]
  FSTP DWORD PTR [EAX+4]
  FLD DWORD PTR [EAX+8]
  FADD DWORD PTR [EDX+8]
  FSTP DWORD PTR [EAX+8]
end;
{ @end $004A2414 }
{ @routine $004A260C VectorSubtractScalar }
function VectorSubtractScalar(const Vector: TVector; Value: Single): TAffineVector;
begin
  Result[0] := Vector[0] - Value;
  Result[1] := Vector[1] - Value;
  Result[2] := Vector[2] - Value;
end;
{ @end $004A260C }
{ @routine $004A3648 ScaleVector }
procedure ScaleVector(var Vector: TAffineVector; const Scale: TAffineVector);
begin
  Vector[0] := Vector[0] * Scale[0];
  Vector[1] := Vector[1] * Scale[1];
  Vector[2] := Vector[2] * Scale[2];
end;
{ @end $004A3648 }
{ @routine $004A3950 VectorDistance2 }
function VectorDistance2(const A, B: TAffineVector): Single;
asm
  FLD DWORD PTR [EAX]
  FSUB DWORD PTR [EDX]
  FMUL ST(0), ST(0)
  FLD DWORD PTR [EAX+4]
  FSUB DWORD PTR [EDX+4]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
  FLD DWORD PTR [EAX+8]
  FSUB DWORD PTR [EDX+8]
  FMUL ST(0), ST(0)
  FADDP ST(1), ST(0)
end;
{ @end $004A3950 }
{ @routine $004A4814 VectorTransform4 }
function VectorTransform4(const Vector: TVector; const Matrix: TMatrix): TVector;
begin
  if vSIMD = 1 then
  begin
    // D7 has no 3DNow mnemonics. Individual encodings describe the native
    // instruction path; there are no original addresses or linked code blobs.
    asm
      MOVQ MM0, [EAX]
      MOVQ MM1, [EAX+8]
      MOVQ MM4, [EDX]
      PUNPCKHDQ MM2, MM0
      MOVQ MM5, [EDX+16]
      PUNPCKLDQ MM0, MM0
      MOVQ MM6, [EDX+32]
      DB $0F,$0F,$E0,$B4       // PFMUL MM4, MM0
      MOVQ MM7, [EDX+48]
      PUNPCKHDQ MM2, MM2
      PUNPCKHDQ MM3, MM1
      DB $0F,$0F,$EA,$B4       // PFMUL MM5, MM2
      PUNPCKLDQ MM1, MM1
      DB $0F,$0F,$42,$08,$B4   // PFMUL MM0, [EDX+8]
      PUNPCKHDQ MM3, MM3
      DB $0F,$0F,$52,$18,$B4   // PFMUL MM2, [EDX+24]
      DB $0F,$0F,$F1,$B4       // PFMUL MM6, MM1
      DB $0F,$0F,$EC,$9E       // PFADD MM5, MM4
      DB $0F,$0F,$4A,$28,$B4   // PFMUL MM1, [EDX+40]
      DB $0F,$0F,$D0,$9E       // PFADD MM2, MM0
      DB $0F,$0F,$FB,$B4       // PFMUL MM7, MM3
      DB $0F,$0F,$F5,$9E       // PFADD MM6, MM5
      DB $0F,$0F,$5A,$38,$B4   // PFMUL MM3, [EDX+56]
      DB $0F,$0F,$D1,$9E       // PFADD MM2, MM1
      DB $0F,$0F,$FE,$9E       // PFADD MM7, MM6
      DB $0F,$0F,$DA,$9E       // PFADD MM3, MM2
      MOVQ [ECX], MM7
      MOVQ [ECX+8], MM3
      DB $0F,$0E              // FEMMS
    end;
  end
  else
  begin
    Result[0] := Vector[0]*Matrix[0,0] + Vector[1]*Matrix[1,0] + Vector[2]*Matrix[2,0] + Vector[3]*Matrix[3,0];
    Result[1] := Vector[0]*Matrix[0,1] + Vector[1]*Matrix[1,1] + Vector[2]*Matrix[2,1] + Vector[3]*Matrix[3,1];
    Result[2] := Vector[0]*Matrix[0,2] + Vector[1]*Matrix[1,2] + Vector[2]*Matrix[2,2] + Vector[3]*Matrix[3,2];
    Result[3] := Vector[0]*Matrix[0,3] + Vector[1]*Matrix[1,3] + Vector[2]*Matrix[2,3] + Vector[3]*Matrix[3,3];
  end;
end;
{ @end $004A4814 }
{ @routine $004A4910 VectorTransform3 }
function VectorTransform3(const Vector: TAffineVector; const Matrix: TMatrix): TAffineVector;
begin
  Result[0] := Vector[0]*Matrix[0,0] + Vector[1]*Matrix[1,0] + Vector[2]*Matrix[2,0] + Matrix[3,0];
  Result[1] := Vector[0]*Matrix[0,1] + Vector[1]*Matrix[1,1] + Vector[2]*Matrix[2,1] + Matrix[3,1];
  Result[2] := Vector[0]*Matrix[0,2] + Vector[1]*Matrix[1,2] + Vector[2]*Matrix[2,2] + Matrix[3,2];
end;
{ @end $004A4910 }
{ @routine $004A49B8 VectorTransformDirection }
function VectorTransformDirection(const Vector: TAffineVector; const Matrix: TMatrix): TAffineVector;
begin
  Result[0] := Vector[0]*Matrix[0,0] + Vector[1]*Matrix[1,0] + Vector[2]*Matrix[2,0];
  Result[1] := Vector[0]*Matrix[0,1] + Vector[1]*Matrix[1,1] + Vector[2]*Matrix[2,1];
  Result[2] := Vector[0]*Matrix[0,2] + Vector[1]*Matrix[1,2] + Vector[2]*Matrix[2,2];
end;
{ @end $004A49B8 }
end.
