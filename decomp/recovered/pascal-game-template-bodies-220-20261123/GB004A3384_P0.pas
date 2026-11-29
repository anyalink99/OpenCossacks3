unit GB004A3384_P0;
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
procedure NormalizeVectorArray(List: PAffineVectorArray; N: Integer);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Normalizes List[0..N-1] in place.  EAX = List, EDX = N }
procedure NormalizeVectorArray(List: PAffineVectorArray; N: Integer);
asm
        OR      EDX, EDX
        JZ      @@End
        TEST    vSIMD, 1
        JZ      @@FPULoop
@@3DNowLoop:
        MOVQ    MM0, [EAX]
        MOVD    MM1, [EAX+8]
        MOVQ    MM4, MM0
        MOVQ    MM3, MM1
        { squared length X*X + Y*Y + Z*Z }
        PFMUL   MM0, MM0
        PFMUL   MM1, MM1
        PFACC   MM0, MM0
        PFADD   MM0, MM1
        { reciprocal square root refined by one Newton-Raphson step }
        PFRSQRT MM1, MM0
        MOVQ    MM2, MM1
        PFMUL   MM1, MM1
        PFRSQIT1 MM1, MM0
        PFRCPIT2 MM1, MM2
        PUNPCKLDQ MM1, MM1
        PFMUL   MM3, MM1
        PFMUL   MM4, MM1
        MOVD    [EAX+8], MM3
        MOVQ    [EAX], MM4
        FEMMS
        ADD     EAX, 12
        PREFETCH [EAX+96]
        DEC     EDX
        JNZ     @@3DNowLoop
        RET
@@FPULoop:
        FLD     DWORD PTR [EAX]
        FMUL    ST(0), ST(0)
        FLD     DWORD PTR [EAX+4]
        FMUL    ST(0), ST(0)
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+8]
        FMUL    ST(0), ST(0)
        FADDP   ST(1), ST(0)
        FSQRT
        FLD1
        FDIVRP  ST(1), ST(0)        { ST(0) = 1 / |v| }
        FLD     ST(0)
        FMUL    DWORD PTR [EAX]
        FSTP    DWORD PTR [EAX]
        FLD     ST(0)
        FMUL    DWORD PTR [EAX+4]
        FSTP    DWORD PTR [EAX+4]
        FMUL    DWORD PTR [EAX+8]
        FSTP    DWORD PTR [EAX+8]
        ADD     EAX, 12
        DEC     EDX
        JNZ     @@FPULoop
@@End:
end;

end.
