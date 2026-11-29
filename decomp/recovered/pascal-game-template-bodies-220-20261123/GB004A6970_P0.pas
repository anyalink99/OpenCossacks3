unit GB004A6970_P0;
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
function RLength(X, Y: Single): Single;
implementation
{ Result := 1 / Sqrt(X*X + Y*Y) }
function RLength(X, Y: Single): Single;
asm
        FLD     X
        FMUL    X
        FLD     Y
        FMUL    Y
        FADDP   ST(1), ST
        FSQRT
        FLD1
        FDIVRP  ST(1), ST
end;

end.
