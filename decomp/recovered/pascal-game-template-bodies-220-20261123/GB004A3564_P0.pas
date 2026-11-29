unit GB004A3564_P0;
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
function VectorNegate(const V: TAffineVector): TAffineVector;
implementation
{ Result := -V (affine).  EAX = @V, EDX = @Result }
function VectorNegate(const V: TAffineVector): TAffineVector;
asm
        FLD     DWORD PTR [EAX]
        FCHS
        FSTP    DWORD PTR [EDX]
        FLD     DWORD PTR [EAX+4]
        FCHS
        FSTP    DWORD PTR [EDX+4]
        FLD     DWORD PTR [EAX+8]
        FCHS
        FSTP    DWORD PTR [EDX+8]
end;

end.
