unit GB0050DAEC;
interface
const
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    Row I = I with bit pairs 0/1 and 2/3 swapped; column 1 adds 16. }
  PairSwapTable: array[0..15, 0..1] of Byte = (
    ($00, $10), ($02, $12), ($01, $11), ($03, $13), ($08, $18), ($0A, $1A), ($09, $19), ($0B, $1B),
    ($04, $14), ($06, $16), ($05, $15), ($07, $17), ($0C, $1C), ($0E, $1E), ($0D, $1D), ($0F, $1F));
function sub_0050DAEC(A, B: Byte): Byte;
implementation
function sub_0050DAEC(A, B: Byte): Byte;
begin
  Result := PairSwapTable[A, B mod 2];
end;
end.
