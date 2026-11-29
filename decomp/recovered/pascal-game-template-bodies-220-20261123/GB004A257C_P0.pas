unit GB004A257C_P0;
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
function VectorSubtract(const V1, V2: TVector): TVector;
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Result := V1 - V2 (homogeneous).  EAX = @V1, EDX = @V2, ECX = @Result }
function VectorSubtract(const V1, V2: TVector): TVector;
asm
        TEST    vSIMD, 1
        JZ      @@FPU
        { 3DNow! }
        MOVQ    MM0, [EAX]
        PFSUB   MM0, [EDX]
        MOVQ    [ECX], MM0
        MOVQ    MM1, [EAX+8]
        PFSUB   MM1, [EDX+8]
        MOVQ    [ECX+8], MM1
        FEMMS
        RET
@@FPU:  { x87 }
        FLD     DWORD PTR [EAX]
        FSUB    DWORD PTR [EDX]
        FSTP    DWORD PTR [ECX]
        FLD     DWORD PTR [EAX+4]
        FSUB    DWORD PTR [EDX+4]
        FSTP    DWORD PTR [ECX+4]
        FLD     DWORD PTR [EAX+8]
        FSUB    DWORD PTR [EDX+8]
        FSTP    DWORD PTR [ECX+8]
        FLD     DWORD PTR [EAX+12]
        FSUB    DWORD PTR [EDX+12]
        FSTP    DWORD PTR [ECX+12]
end;

end.
