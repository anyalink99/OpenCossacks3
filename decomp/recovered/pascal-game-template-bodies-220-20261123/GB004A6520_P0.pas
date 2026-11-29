unit GB004A6520_P0;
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
  dep_008F4BE4: Single;
function RadToDeg(const Radians: Single): Single;
implementation
var
  c180divPI: Single absolute dep_008F4BE4; { 180/Pi }
{ Result := Radians * 180/Pi }
function RadToDeg(const Radians: Single): Single;
asm
        FLD     Radians
        FMUL    c180divPI
end;

end.
