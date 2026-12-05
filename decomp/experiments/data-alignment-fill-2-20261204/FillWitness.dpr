library FillWitness;
const
  A1: Byte = 1;
  B1: Integer = 2;
  A2: Word = 3;
  B2: Integer = 4;
  A3: array[0..2] of Byte = (5, 6, 7);
  B3: Integer = 8;
var
  Keep: array[0..5] of Pointer;
begin
  Keep[0] := @A1; Keep[1] := @B1; Keep[2] := @A2; Keep[3] := @B2; Keep[4] := @A3; Keep[5] := @B3;
end.
