unit GB004A4A50_P0;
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
  dep_008F4C08: Byte;
const
  X = 0;
  Y = 1;
  Z = 2;
  W = 3;
function VectorTransform(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Result := V * M (affine vector by 3x3 matrix).  EAX = @V, EDX = @M, ECX = @Result }
function VectorTransform(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
begin
  if vSIMD = 1 then begin
    asm
        { MM3 = (x*M[X,X] + y*M[Y,X] + z*M[Z,X], ... Y column), MM4 = Z column }
        MOVQ     MM0, [EAX]
        MOVD     MM1, [EAX+8]
        MOVD     MM4, [EDX+8]
        MOVQ     MM3, MM0
        MOVD     MM2, [EDX+32]
        PUNPCKLDQ MM0, MM0
        PUNPCKLDQ MM4, [EDX+20]
        PFMUL    MM0, [EDX]
        PUNPCKHDQ MM3, MM3
        PFMUL    MM2, MM1
        PUNPCKLDQ MM1, MM1
        PFMUL    MM4, [EAX]
        PFMUL    MM3, [EDX+12]
        PFMUL    MM1, [EDX+24]
        PFACC    MM4, MM4
        PFADD    MM3, MM0
        PFADD    MM4, MM2
        PFADD    MM3, MM1
        MOVD     [ECX+8], MM4
        MOVQ     [ECX], MM3
        FEMMS
    end;
  end else begin
    Result[X] := V[X] * M[X, X] + V[Y] * M[Y, X] + V[Z] * M[Z, X];
    Result[Y] := V[X] * M[X, Y] + V[Y] * M[Y, Y] + V[Z] * M[Z, Y];
    Result[Z] := V[X] * M[X, Z] + V[Y] * M[Y, Z] + V[Z] * M[Z, Z];
  end;
end;

end.
