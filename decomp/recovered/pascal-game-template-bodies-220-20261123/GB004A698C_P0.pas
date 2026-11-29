unit GB004A698C_P0;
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
function Trunc(V: Single): Integer;
implementation
var
  cwChop: Word absolute dep_008F4C0C; { FPU control word with round-toward-zero }
{ Result := V rounded toward zero (FPU chop mode, control word restored) }
function Trunc(V: Single): Integer;
asm
        SUB     ESP, 8
        FSTCW   WORD PTR [ESP]      { save the control word }
        FLDCW   cwChop
        FLD     V
        FISTP   DWORD PTR [ESP+4]
        FLDCW   WORD PTR [ESP]
        POP     ECX
        POP     EAX
end;

end.
