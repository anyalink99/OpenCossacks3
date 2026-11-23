unit GB0084A20C;
interface
type
TV0084A20C = class;
TV0084A20C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  procedure sub_0084A20C(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV0084A20C.sub_0084A20C(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  F18 := S1;
  F1C := S0;
end;
end.
