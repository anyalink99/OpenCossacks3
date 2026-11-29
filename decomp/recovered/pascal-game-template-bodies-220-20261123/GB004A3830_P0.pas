unit GB004A3830_P0;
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
function VectorEquals(const V1, V2: TVector): Boolean;
implementation
{ Bitwise equality of all four components.  EAX = @V1, EDX = @V2 }
function VectorEquals(const V1, V2: TVector): Boolean;
asm
        MOV     ECX, EAX
        MOV     EAX, [EDX]
        CMP     EAX, [ECX]
        JNE     @@Diff
        MOV     EAX, [EDX+4]
        CMP     EAX, [ECX+4]
        JNE     @@Diff
        MOV     EAX, [EDX+8]
        CMP     EAX, [ECX+8]
        JNE     @@Diff
        MOV     EAX, [EDX+12]
        CMP     EAX, [ECX+12]
        JNE     @@Diff
        MOV     AL, 1
        RET
@@Diff:
        XOR     EAX, EAX
end;

end.
