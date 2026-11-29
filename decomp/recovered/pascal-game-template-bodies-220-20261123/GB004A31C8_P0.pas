unit GB004A31C8_P0;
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
function VectorLength(const X, Y: Single): Single;
implementation
{ Result := Sqrt(X*X + Y*Y), left in ST(0).  X and Y on the stack. }
function VectorLength(const X, Y: Single): Single;
asm
        FLD     X
        FMUL    ST(0), ST(0)
        FLD     Y
        FMUL    ST(0), ST(0)
        FADDP   ST(1), ST(0)
        FSQRT
end;

end.
