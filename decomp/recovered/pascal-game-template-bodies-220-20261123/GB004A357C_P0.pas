unit GB004A357C_P0;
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
function VectorNegate(const V: TVector): TVector;
implementation
{ Result := -V (all four components).  EAX = @V, EDX = @Result }
function VectorNegate(const V: TVector): TVector;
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
        FLD     DWORD PTR [EAX+12]
        FCHS
        FSTP    DWORD PTR [EDX+12]
end;

end.
