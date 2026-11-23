unit GB004A2208;
interface
type
TW004A2208_0 = ^TW004A2208_0R;
TW004A2208_0R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
procedure sub_004A2208(A: Integer; B: Integer; C: Integer; S0: Integer; S1: TW004A2208_0);
implementation
procedure sub_004A2208(A: Integer; B: Integer; C: Integer; S0: Integer; S1: TW004A2208_0);
begin
  S1.F0 := A;
  S1.F4 := B;
  S1.F8 := C;
  S1.FC := S0;
end;
end.
