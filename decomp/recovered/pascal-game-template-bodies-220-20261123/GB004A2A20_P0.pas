unit GB004A2A20_P0;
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
function PointProject(const P, Origin, Direction: TAffineVector): Single;
implementation
{ Result := (P - Origin) . Direction, left in ST(0).
  EAX = @P, EDX = @Origin, ECX = @Direction }
function PointProject(const P, Origin, Direction: TAffineVector): Single;
asm
        FLD     DWORD PTR [EAX]
        FSUB    DWORD PTR [EDX]
        FMUL    DWORD PTR [ECX]
        FLD     DWORD PTR [EAX+4]
        FSUB    DWORD PTR [EDX+4]
        FMUL    DWORD PTR [ECX+4]
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+8]
        FSUB    DWORD PTR [EDX+8]
        FMUL    DWORD PTR [ECX+8]
        FADDP   ST(1), ST(0)
end;

end.
