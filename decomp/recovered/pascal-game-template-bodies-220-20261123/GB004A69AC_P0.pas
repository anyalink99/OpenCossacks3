unit GB004A69AC_P0;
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
function Int(V: Extended): Extended;
implementation
var
  cwChop: Word absolute dep_008F4C0C; { FPU control word with round-toward-zero }
{ Result := integer part of V (FRNDINT in chop mode) }
function Int(V: Extended): Extended;
asm
        SUB     ESP, 4
        FSTCW   WORD PTR [ESP]
        FLDCW   cwChop
        FLD     V
        FRNDINT
        FLDCW   WORD PTR [ESP]
        ADD     ESP, 4
end;

end.
