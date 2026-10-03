unit OSWGeometry;
// Binary-derived vector primitives used by the bounding-volume routines.
// Some native primitives are hand-written x87 assembly (no compiler FWAIT).
interface
uses OSWVectorTypes;
var
  vSIMD: Byte = 0; // @addr $008F4C08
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
implementation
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
