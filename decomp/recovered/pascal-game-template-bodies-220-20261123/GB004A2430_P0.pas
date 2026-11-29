unit GB004A2430_P0;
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
procedure AddVector(var V1: TVector; const V2: TVector);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ V1 := V1 + V2 (homogeneous).  EAX = @V1, EDX = @V2 }
procedure AddVector(var V1: TVector; const V2: TVector);
asm
        TEST    vSIMD, 1
        JZ      @@FPU
        { 3DNow!: XY and ZW pairs }
        MOVQ    MM0, [EAX]
        PFADD   MM0, [EDX]
        MOVQ    [EAX], MM0
        MOVQ    MM1, [EAX+8]
        PFADD   MM1, [EDX+8]
        MOVQ    [EAX+8], MM1
        FEMMS
        RET
@@FPU:  { x87 }
        FLD     DWORD PTR [EAX]
        FADD    DWORD PTR [EDX]
        FSTP    DWORD PTR [EAX]
        FLD     DWORD PTR [EAX+4]
        FADD    DWORD PTR [EDX+4]
        FSTP    DWORD PTR [EAX+4]
        FLD     DWORD PTR [EAX+8]
        FADD    DWORD PTR [EDX+8]
        FSTP    DWORD PTR [EAX+8]
        FLD     DWORD PTR [EAX+12]
        FADD    DWORD PTR [EDX+12]
        FSTP    DWORD PTR [EAX+12]
end;

end.
