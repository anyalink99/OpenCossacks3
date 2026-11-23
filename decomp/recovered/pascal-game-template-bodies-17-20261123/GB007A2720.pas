unit GB007A2720;
interface
type
TV007A2720 = class;
TV007A2720 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  procedure sub_007A2720(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV007A2720.sub_007A2720(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  F8 := S1;
  FC := S0;
end;
end.
