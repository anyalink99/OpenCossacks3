unit GB004A28D4_P0;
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
var
  dep_008F4C08: Byte;
procedure VectorCombine(const V1, V2: TVector; const F1, F2: Single; var VR: TVector);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ VR := V1 * F1 + V2 * F2 (homogeneous).
  EAX = @V1, EDX = @V2, ECX = @VR, F1 at [EBP+12], F2 at [EBP+8] }
procedure VectorCombine(const V1, V2: TVector; const F1, F2: Single; var VR: TVector);
asm
        TEST    vSIMD, 1
        JZ      @@FPU
        { 3DNow!: broadcast F1 into MM1 and F2 into MM2 }
        MOVD    MM1, F1
        PUNPCKLDQ MM1, MM1
        MOVD    MM2, F2
        PUNPCKLDQ MM2, MM2
        { XY }
        MOVQ    MM3, [EAX]
        PFMUL   MM3, MM1
        MOVQ    MM4, [EDX]
        PFMUL   MM4, MM2
        PFADD   MM3, MM4
        MOVQ    [ECX], MM3
        { ZW }
        MOVQ    MM5, [EAX+8]
        PFMUL   MM5, MM1
        MOVQ    MM6, [EDX+8]
        PFMUL   MM6, MM2
        PFADD   MM5, MM6
        MOVQ    [ECX+8], MM5
        FEMMS
        POP     EBP
        RET     8
@@FPU:  { x87, one component at a time }
        FLD     DWORD PTR [EAX]
        FMUL    F1
        FLD     DWORD PTR [EDX]
        FMUL    F2
        FADDP   ST(1), ST(0)
        FSTP    DWORD PTR [ECX]
        FLD     DWORD PTR [EAX+4]
        FMUL    F1
        FLD     DWORD PTR [EDX+4]
        FMUL    F2
        FADDP   ST(1), ST(0)
        FSTP    DWORD PTR [ECX+4]
        FLD     DWORD PTR [EAX+8]
        FMUL    F1
        FLD     DWORD PTR [EDX+8]
        FMUL    F2
        FADDP   ST(1), ST(0)
        FSTP    DWORD PTR [ECX+8]
        FLD     DWORD PTR [EAX+12]
        FMUL    F1
        FLD     DWORD PTR [EDX+12]
        FMUL    F2
        FADDP   ST(1), ST(0)
        FSTP    DWORD PTR [ECX+12]
end;

end.
