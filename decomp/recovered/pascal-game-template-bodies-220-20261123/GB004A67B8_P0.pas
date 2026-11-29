unit GB004A67B8_P0;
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
var
  dep_008F4C14: Single;
function ArcCos(const X: Single): Single;
implementation
var
  cOne: Single absolute dep_008F4C14; { 1.0 }
{ Result := ArcTan2(Sqrt(1 - X*X), X) }
function ArcCos(const X: Single): Single;
asm
        FLD     X
        FMUL    ST, ST
        FSUBR   cOne
        FSQRT
        FLD     X
        FPATAN
end;

end.
