unit GB004A35F4_P0;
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
procedure ScaleVector(var V: TVector; Factor: Single);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ V := V * Factor (all four components).  EAX = @V, Factor on the stack }
procedure ScaleVector(var V: TVector; Factor: Single);
asm
        TEST    vSIMD, 1
        JZ      @@FPU
        { 3DNow!: MM1 = (Factor, Factor) }
        MOVD    MM1, Factor
        PUNPCKLDQ MM1, MM1
        MOVQ    MM0, [EAX]
        MOVQ    MM2, [EAX+8]
        PFMUL   MM0, MM1
        PFMUL   MM2, MM1
        MOVQ    [EAX], MM0
        MOVQ    [EAX+8], MM2
        FEMMS
        POP     EBP
        RET     4
@@FPU:  { x87: Factor stays in ST(1) }
        FLD     Factor
        FLD     DWORD PTR [EAX]
        FMUL    ST(0), ST(1)
        FSTP    DWORD PTR [EAX]
        FLD     DWORD PTR [EAX+4]
        FMUL    ST(0), ST(1)
        FSTP    DWORD PTR [EAX+4]
        FLD     DWORD PTR [EAX+8]
        FMUL    ST(0), ST(1)
        FSTP    DWORD PTR [EAX+8]
        FLD     DWORD PTR [EAX+12]
        FMULP   ST(1), ST(0)
        FSTP    DWORD PTR [EAX+12]
end;

end.
