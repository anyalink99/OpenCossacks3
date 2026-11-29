unit GB004A6934_P0;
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
function RSqrt(V: Single): Single;
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Result := 1 / Sqrt(V); the 3DNow! path uses PFRSQRT with one refinement step }
function RSqrt(V: Single): Single;
asm
        TEST    vSIMD, 1
        JZ      @@FPU
        LEA     EAX, V
        MOVD    MM0, [EAX]
        PFRSQRT MM1, MM0
        MOVQ    MM2, MM1
        PFMUL   MM1, MM1
        PFRSQIT1 MM1, MM0
        PFRCPIT2 MM1, MM2
        MOVD    [EAX], MM1
        FEMMS
        FLD     DWORD PTR [EAX]
        JMP     @@End
@@FPU:
        FLD     V
        FSQRT
        FLD1
        FDIVRP  ST(1), ST
@@End:
end;

end.
