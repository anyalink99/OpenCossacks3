unit GB004A2630_P0;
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
procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector);
implementation
{ V1 := V1 - V2 (affine).  EAX = @V1, EDX = @V2 }
procedure SubtractVector(var V1: TAffineVector; const V2: TAffineVector);
asm
        FLD     DWORD PTR [EAX]
        FSUB    DWORD PTR [EDX]
        FSTP    DWORD PTR [EAX]
        FLD     DWORD PTR [EAX+4]
        FSUB    DWORD PTR [EDX+4]
        FSTP    DWORD PTR [EAX+4]
        FLD     DWORD PTR [EAX+8]
        FSUB    DWORD PTR [EDX+8]
        FSTP    DWORD PTR [EAX+8]
end;

end.
