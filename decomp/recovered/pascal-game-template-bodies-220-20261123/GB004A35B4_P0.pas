unit GB004A35B4_P0;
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
procedure NegateVector(var V: TVector);
implementation
{ V := -V (all four components).  EAX = @V }
procedure NegateVector(var V: TVector);
asm
        FLD     DWORD PTR [EAX]
        FCHS
        FSTP    DWORD PTR [EAX]
        FLD     DWORD PTR [EAX+4]
        FCHS
        FSTP    DWORD PTR [EAX+4]
        FLD     DWORD PTR [EAX+8]
        FCHS
        FSTP    DWORD PTR [EAX+8]
        FLD     DWORD PTR [EAX+12]
        FCHS
        FSTP    DWORD PTR [EAX+12]
end;

end.
