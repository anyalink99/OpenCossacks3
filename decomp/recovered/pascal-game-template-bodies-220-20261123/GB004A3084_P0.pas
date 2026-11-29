unit GB004A3084_P0;
interface
type
  TAffineVector = array[0..2] of Single;
  PAffineVector = ^TAffineVector;
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TAffineMatrix = array[0..2] of TAffineVector;
  TMatrix = array[0..3] of TVector;
  TQuaternion = record
    ImagPart: TAffineVector;
    RealPart: Single;
  end;
  PFloat = ^Single;
  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;
procedure dep_004A2D38(const V1, V2: TAffineVector; T: Single; var VR: TAffineVector);
procedure VectorArrayLerp_3DNow(const Src1, Src2: PAffineVectorArray; T: Single; N: Integer; Dest: PAffineVectorArray); stdcall;
implementation
{ VectorLerp (affine) }
procedure dep_004A2D38(const V1, V2: TAffineVector; T: Single; var VR: TAffineVector);
begin
end;

{ 3DNow! kernel: Dest[i] := Src1[i] + (Src2[i] - Src1[i]) * T for i in 0..N-1
  (affine vectors).  The loop handles two vectors (24 bytes) per pass; an odd
  last vector is finished by VectorLerp. }
procedure VectorArrayLerp_3DNow(const Src1, Src2: PAffineVectorArray; T: Single; N: Integer; Dest: PAffineVectorArray); stdcall;
var
  PT: ^Single;
begin
  PT := @T;
  asm
        PUSH    EBX
        PUSH    EDI
        MOV     EAX, Src1
        MOV     EDX, Src2
        MOV     ECX, N
        SHR     ECX, 1              { pairs of vectors }
        MOV     EBX, Dest
        MOV     EDI, PT
        FEMMS
        MOVD    MM7, [EDI]          { MM7 = (T, T) }
        PUNPCKLDQ MM7, MM7
@@Loop:
        MOVQ    MM0, [EAX]
        MOVQ    MM2, [EAX+8]
        MOVQ    MM4, [EAX+16]
        MOVQ    MM1, MM0
        MOVQ    MM3, MM2
        MOVQ    MM5, MM4
        PFSUBR  MM0, [EDX]          { Src2 - Src1 }
        PFSUBR  MM2, [EDX+8]
        PFSUBR  MM4, [EDX+16]
        PREFETCHW [EBX+64]
        PFMUL   MM0, MM7
        PFMUL   MM2, MM7
        PFMUL   MM4, MM7
        PREFETCH [EAX+64]
        ADD     EAX, 24
        ADD     EDX, 24
        PFADD   MM0, MM1            { + Src1 }
        PFADD   MM2, MM3
        PFADD   MM4, MM5
        PREFETCH [EDX+64]
        MOVQ    [EBX], MM0
        MOVQ    [EBX+8], MM2
        MOVQ    [EBX+16], MM4
        ADD     EBX, 24
        DEC     ECX
        JNZ     @@Loop
        FEMMS
        POP     EDI
        POP     EBX
  end;
  if (N and 1) = 1 then
    dep_004A2D38(Src1[N - 1], Src2[N - 1], T, Dest[N - 1]);
end;

end.
