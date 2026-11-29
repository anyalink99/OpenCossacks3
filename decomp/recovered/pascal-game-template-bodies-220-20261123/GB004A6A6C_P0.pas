unit GB004A6A6C_P0;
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
  dep_008F4C0C: Word;
  dep_008F4C10: Single;
function Ceil(V: Single): Integer;
implementation
var
  cwChop: Word absolute dep_008F4C0C; { FPU control word with round-toward-zero }
var
  cZero: Single absolute dep_008F4C10; { 0.0 }
{ Trunc(V), plus one when the fractional part is negative (as in the native code;
  for positive fractions this differs from the mathematical ceiling) }
function Ceil(V: Single): Integer;
asm
        SUB     ESP, 8
        FSTCW   WORD PTR [ESP]
        FLDCW   cwChop
        FLD     V
        FLD     ST
        FRNDINT
        FIST    DWORD PTR [ESP+4]   { truncated value }
        FSUBP   ST(1), ST           { fractional part }
        FLDCW   WORD PTR [ESP]
        POP     ECX
        FCOMP   cZero
        FSTSW   AX
        SAHF
        POP     EAX
        JAE     @@Done
        INC     EAX
@@Done:
end;

end.
