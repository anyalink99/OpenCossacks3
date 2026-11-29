unit GB004A2F68_P0;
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
procedure VectorArrayLerp_3DNow(const Src1, Src2: PVectorArray; T: Single; N: Integer; Dest: PVectorArray); stdcall;
implementation
{ 3DNow! kernel: Dest[i] := Src1[i] + (Src2[i] - Src1[i]) * T for i in 0..N-1
  (homogeneous vectors, N > 0), with software prefetch of the next lines. }
procedure VectorArrayLerp_3DNow(const Src1, Src2: PVectorArray; T: Single; N: Integer; Dest: PVectorArray); stdcall;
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
        MOV     EBX, Dest
        MOV     EDI, PT
        FEMMS
        MOVD    MM7, [EDI]          { MM7 = (T, T) }
        PUNPCKLDQ MM7, MM7
@@Loop:
        MOVQ    MM0, [EAX]
        MOVQ    MM2, [EAX+8]
        MOVQ    MM1, MM0
        MOVQ    MM3, MM2
        PFSUBR  MM0, [EDX]          { Src2 - Src1 }
        PFSUBR  MM2, [EDX+8]
        PREFETCHW [EBX+32]
        PFMUL   MM0, MM7
        PFMUL   MM2, MM7
        ADD     EAX, 16
        ADD     EDX, 16
        PREFETCH [EAX+32]
        PFADD   MM0, MM1            { + Src1 }
        PFADD   MM2, MM3
        PREFETCH [EDX+32]
        MOVQ    [EBX], MM0
        MOVQ    [EBX+8], MM2
        ADD     EBX, 16
        DEC     ECX
        JNZ     @@Loop
        FEMMS
        POP     EDI
        POP     EBX
  end;
end;

end.
