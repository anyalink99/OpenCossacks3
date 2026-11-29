unit GB004A389C_P0;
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
function AffineVectorEquals(const V1, V2: TVector): Boolean;
implementation
{ Bitwise equality of the XYZ parts of two homogeneous vectors (W ignored).
  EAX = @V1, EDX = @V2 }
function AffineVectorEquals(const V1, V2: TVector): Boolean;
asm
        MOV     ECX, [EDX]
        CMP     ECX, [EAX]
        JNE     @@Diff
        MOV     ECX, [EDX+4]
        CMP     ECX, [EAX+4]
        JNE     @@Diff
        MOV     ECX, [EDX+8]
        CMP     ECX, [EAX+8]
        JNE     @@Diff
        MOV     EAX, 1
        RET
@@Diff:
        XOR     EAX, EAX
end;

end.
