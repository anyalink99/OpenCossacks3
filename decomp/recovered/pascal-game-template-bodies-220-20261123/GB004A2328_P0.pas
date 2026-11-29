unit GB004A2328_P0;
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
procedure RstVector(var V: TVector);
implementation
{ Clears all four components of a homogeneous vector.  EAX = @V }
procedure RstVector(var V: TVector);
asm
        XOR     EDX, EDX
        MOV     [EAX], EDX
        MOV     [EAX+4], EDX
        MOV     [EAX+8], EDX
        MOV     [EAX+12], EDX
end;

end.
