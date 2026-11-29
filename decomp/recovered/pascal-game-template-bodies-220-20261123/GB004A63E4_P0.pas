unit GB004A63E4_P0;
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
function IntPower(Base: Extended; Exponent: Integer): Extended;
implementation
{ Base raised to an integer power by binary exponentiation.  EAX = Exponent, Base on the stack }
function IntPower(Base: Extended; Exponent: Integer): Extended;
asm
        MOV     ECX, EAX            { keep the sign of Exponent }
        CDQ
        FLD1                        { Result := 1 }
        XOR     EAX, EDX
        SUB     EAX, EDX            { EAX := Abs(Exponent) }
        JZ      @@Done
        FLD     Base
        JMP     @@NextBit
@@Square:
        FMUL    ST, ST              { X := X * X }
@@NextBit:
        SHR     EAX, 1
        JNC     @@Square
        FMUL    ST(1), ST           { Result := Result * X }
        JNZ     @@Square
        FSTP    ST                  { drop X }
        CMP     ECX, 0
        JGE     @@Done
        FLD1
        FDIVRP  ST(1), ST           { Result := 1 / Result }
@@Done:
end;

end.
