unit GB004A6644_P0;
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
procedure SinCos(const Theta, Radius: Single; var Sin, Cos: Single);
implementation
{ Sin := Radius*sin(Theta), Cos := Radius*cos(Theta).  EAX = @Sin, EDX = @Cos }
procedure SinCos(const Theta, Radius: Single; var Sin, Cos: Single);
asm
        FLD     Theta
        FSINCOS
        FMUL    Radius
        FSTP    DWORD PTR [EDX]     { cosine }
        FMUL    Radius
        FSTP    DWORD PTR [EAX]     { sine }
end;

end.
