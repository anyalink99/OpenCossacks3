unit GB004A2694_P0;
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
procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var F: Single);
implementation
{ VR := VR + V * factor (XYZ only).  EAX = @VR, EDX = @V, ECX = address of the factor }
procedure CombineVector(var VR: TAffineVector; const V: TAffineVector; var F: Single);
asm
        FLD     DWORD PTR [EDX]
        FMUL    DWORD PTR [ECX]
        FADD    DWORD PTR [EAX]
        FSTP    DWORD PTR [EAX]
        FLD     DWORD PTR [EDX+4]
        FMUL    DWORD PTR [ECX]
        FADD    DWORD PTR [EAX+4]
        FSTP    DWORD PTR [EAX+4]
        FLD     DWORD PTR [EDX+8]
        FMUL    DWORD PTR [ECX]
        FADD    DWORD PTR [EAX+8]
        FSTP    DWORD PTR [EAX+8]
end;

end.
