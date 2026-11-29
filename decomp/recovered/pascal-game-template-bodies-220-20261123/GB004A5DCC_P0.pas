unit GB004A5DCC_P0;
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
function QuaternionMake(Imag: array of Single; Real: Single): TQuaternion; assembler;
implementation
{ Result.ImagPart := Imag (High(Imag)+1 values), then Real.
  EAX = @Imag, EDX = High(Imag), ECX = @Result, Real on the stack }
function QuaternionMake(Imag: array of Single; Real: Single): TQuaternion; assembler;
asm
        PUSH    EDI
        PUSH    ESI
        MOV     EDI, ECX
        MOV     ESI, EAX
        MOV     ECX, EDX
        INC     ECX
        REP     MOVSD
        MOV     EAX, Real
        MOV     [EDI], EAX
        POP     ESI
        POP     EDI
end;

end.
