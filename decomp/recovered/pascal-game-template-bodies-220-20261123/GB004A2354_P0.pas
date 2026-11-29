unit GB004A2354_P0;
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
procedure VectorAdd(const V1, V2: TAffineVector; var VR: TAffineVector);
implementation
{ VR := V1 + V2 (affine).  EAX = @V1, EDX = @V2, ECX = @VR }
procedure VectorAdd(const V1, V2: TAffineVector; var VR: TAffineVector);
asm
        FLD     DWORD PTR [EAX]
        FADD    DWORD PTR [EDX]
        FSTP    DWORD PTR [ECX]
        FLD     DWORD PTR [EAX+4]
        FADD    DWORD PTR [EDX+4]
        FSTP    DWORD PTR [ECX+4]
        FLD     DWORD PTR [EAX+8]
        FADD    DWORD PTR [EDX+8]
        FSTP    DWORD PTR [ECX+8]
end;

end.
