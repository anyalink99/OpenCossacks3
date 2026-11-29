unit GB004A3224_P0;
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
function VectorLength(const V: TVector): Single;
implementation
{ Length of the XYZ part of a homogeneous vector (W ignored), left in ST(0).  EAX = @V }
function VectorLength(const V: TVector): Single;
asm
        FLD     DWORD PTR [EAX]
        FMUL    ST(0), ST(0)
        FLD     DWORD PTR [EAX+4]
        FMUL    ST(0), ST(0)
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+8]
        FMUL    ST(0), ST(0)
        FADDP   ST(1), ST(0)
        FSQRT
end;

end.
