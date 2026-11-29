unit GB004A57F4_P0;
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
function PlaneEvaluatePoint(const Plane: TVector; const Point: TAffineVector): Single;
implementation
{ Signed plane value A*x + B*y + C*z + D, left in ST(0).  EAX = @Plane, EDX = @Point }
function PlaneEvaluatePoint(const Plane: TVector; const Point: TAffineVector): Single;
asm
        FLD     DWORD PTR [EAX]
        FMUL    DWORD PTR [EDX]
        FLD     DWORD PTR [EAX+4]
        FMUL    DWORD PTR [EDX+4]
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+8]
        FMUL    DWORD PTR [EDX+8]
        FADDP   ST(1), ST(0)
        FLD     DWORD PTR [EAX+12]
        FADDP   ST(1), ST(0)
end;

end.
