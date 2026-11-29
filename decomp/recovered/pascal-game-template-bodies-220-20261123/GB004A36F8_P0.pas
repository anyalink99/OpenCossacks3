unit GB004A36F8_P0;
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
procedure VectorScale(const V: TVector; Factor: Single; var VR: TVector);
implementation
{ VR := V * Factor (all four components).  EAX = @V, EDX = @VR, Factor on the stack }
procedure VectorScale(const V: TVector; Factor: Single; var VR: TVector);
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
        FLD     DWORD PTR [EAX+12]
        FMUL    Factor
        FSTP    DWORD PTR [EDX+12]
end;

end.
