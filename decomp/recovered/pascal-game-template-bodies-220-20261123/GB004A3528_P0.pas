unit GB004A3528_P0;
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
function VectorAngleCosine(const V1, V2: TAffineVector): Single;
implementation
{ Result := (V1 . V2) / Sqrt(|V1|^2 * |V2|^2), left in ST(0).  EAX = @V1, EDX = @V2.
  Running stack below the current component: |V2|^2, |V1|^2, dot. }
function VectorAngleCosine(const V1, V2: TAffineVector): Single;
asm
        { X }
        FLD     DWORD PTR [EAX]
        FLD     ST(0)
        FMUL    ST(0), ST(0)
        FLD     DWORD PTR [EDX]
        FMUL    ST(2), ST(0)
        FMUL    ST(0), ST(0)
        { Y }
        FLD     DWORD PTR [EAX+4]
        FLD     ST(0)
        FMUL    ST(0), ST(0)
        FADDP   ST(3), ST(0)
        FLD     DWORD PTR [EDX+4]
        FMUL    ST(1), ST(0)
        FMUL    ST(0), ST(0)
        FADDP   ST(2), ST(0)
        FADDP   ST(3), ST(0)
        { Z }
        FLD     DWORD PTR [EAX+8]
        FLD     ST(0)
        FMUL    ST(0), ST(0)
        FADDP   ST(3), ST(0)
        FLD     DWORD PTR [EDX+8]
        FMUL    ST(1), ST(0)
        FMUL    ST(0), ST(0)
        FADDP   ST(2), ST(0)
        FADDP   ST(3), ST(0)
        { dot / Sqrt(|V1|^2 * |V2|^2) }
        FMULP   ST(1), ST(0)
        FSQRT
        FDIVP   ST(1), ST(0)
end;

end.
