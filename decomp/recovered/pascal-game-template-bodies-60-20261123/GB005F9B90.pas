unit GB005F9B90;
interface
type
TW005F9B90_0 = ^TW005F9B90_0R;
TW005F9B90_0R = record
  F0: Byte;
end;
procedure sub_005F9B90(A: TW005F9B90_0; B: Byte);
implementation
procedure sub_005F9B90(A: TW005F9B90_0; B: Byte);
begin
  A.F0 := (A.F0 or B);
end;
end.
