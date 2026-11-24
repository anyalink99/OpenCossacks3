unit GB004A230C;
interface
type
TW004A230C_0 = ^TW004A230C_0R;
TW004A230C_1 = ^TW004A230C_1R;
TW004A230C_0R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TW004A230C_1R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
end;
var dep_008F4C10: Integer;
procedure sub_004A230C(A: TW004A230C_0; B: TW004A230C_1);
implementation
procedure sub_004A230C(A: TW004A230C_0; B: TW004A230C_1);
begin
  A.F0 := B.F0;
  A.F4 := B.F4;
  A.F8 := B.F8;
  A.FC := dep_008F4C10;
end;
end.
