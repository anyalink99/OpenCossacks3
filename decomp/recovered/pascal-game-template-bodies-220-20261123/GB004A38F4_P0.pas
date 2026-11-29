unit GB004A38F4_P0;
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
function VectorSpacing(const V1, V2: TAffineVector): Single;
implementation
{ Manhattan distance |X1-X2| + |Y1-Y2| + |Z1-Z2|, left in ST(0).  EAX = @V1, EDX = @V2 }
function VectorSpacing(const V1, V2: TAffineVector): Single;
asm
        FLD     DWORD PTR [EAX]
        FSUB    DWORD PTR [EDX]
        FABS
        FLD     DWORD PTR [EAX+4]
        FSUB    DWORD PTR [EDX+4]
        FABS
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+8]
        FSUB    DWORD PTR [EDX+8]
        FABS
        FADDP   ST(1), ST(0)
end;

end.
