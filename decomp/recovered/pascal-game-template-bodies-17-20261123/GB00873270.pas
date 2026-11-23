unit GB00873270;
interface
type
TV00873270 = class;
TV00873270 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  procedure sub_00873270(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV00873270.sub_00873270(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  F8 := S1;
  FC := S0;
end;
end.
