unit GB004A6F88_P0;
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
procedure DivMod(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
implementation
{ 32/16-bit unsigned division: Result := Dividend div Divisor, Remainder := Dividend mod Divisor.
  EAX = Dividend, DX = Divisor, ECX = @Result, Remainder on the stack }
procedure DivMod(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
asm
        PUSH    EBX
        MOV     EBX, EDX
        MOV     EDX, EAX
        SHR     EDX, 16             { DX:AX = Dividend }
        DIV     BX
        MOV     EBX, Remainder
        MOV     [ECX], AX
        MOV     [EBX], DX
        POP     EBX
end;

end.
