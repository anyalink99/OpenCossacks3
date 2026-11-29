unit GB004A64E4_P0;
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
  dep_008F4BE0: Single;
function DegToRad(const Degrees: Single): Single;
implementation
var
  cPIdiv180: Single absolute dep_008F4BE0; { Pi/180 }
{ Result := Degrees * Pi/180 }
function DegToRad(const Degrees: Single): Single;
asm
        FLD     Degrees
        FMUL    cPIdiv180
end;

end.
