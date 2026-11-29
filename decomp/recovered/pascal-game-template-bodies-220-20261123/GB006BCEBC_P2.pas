unit GB006BCEBC_P2;
{ SYM RotateLeft }
interface

{ 32-bit rotate left, used by the hash rounds of this unit (Delphi has no rotate operator). }
function RotateLeft(Value: LongWord; Count: Byte): LongWord;

implementation

function RotateLeft(Value: LongWord; Count: Byte): LongWord;
asm
  { EAX = Value, DL = Count }
  mov cl, dl           { the shift count of ROL must be in CL }
  rol eax, cl          { Result (EAX) := Value rotated left by Count bits }
end;

end.
