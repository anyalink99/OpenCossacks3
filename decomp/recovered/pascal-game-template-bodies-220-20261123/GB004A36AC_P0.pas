unit GB004A36AC_P0;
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
procedure VectorScale(const V: TAffineVector; Factor: Single; var VR: TAffineVector);
implementation
{ VR := V * Factor (affine).  EAX = @V, EDX = @VR, Factor on the stack }
procedure VectorScale(const V: TAffineVector; Factor: Single; var VR: TAffineVector);
asm
        FLD     DWORD PTR [EAX]
        FMUL    Factor
        FSTP    DWORD PTR [EDX]
        FLD     DWORD PTR [EAX+4]
        FMUL    Factor
        FSTP    DWORD PTR [EDX+4]
        FLD     DWORD PTR [EAX+8]
        FMUL    Factor
        FSTP    DWORD PTR [EDX+8]
end;

end.
