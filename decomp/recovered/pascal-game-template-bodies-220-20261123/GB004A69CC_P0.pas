unit GB004A69CC_P0;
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
function Int(V: Single): Single;
implementation
{ Result := V rounded by FRNDINT in the current FPU rounding mode
  (round-to-nearest by default; no chop-mode switch in this overload) }
function Int(V: Single): Single;
asm
        FLD     V
        FRNDINT
end;

end.
