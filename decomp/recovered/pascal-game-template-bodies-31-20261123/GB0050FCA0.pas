unit GB0050FCA0;
interface
type
TW0050FCA0_0 = ^TW0050FCA0_0R;
TW0050FCA0_0R = record
  F0: Single;
  F4: Single;
end;
procedure sub_0050FCA0(A: TW0050FCA0_0; S0: Single);
implementation
procedure sub_0050FCA0(A: TW0050FCA0_0; S0: Single);
begin
  A.F0 := (A.F0 * S0);
  A.F4 := (A.F4 * S0);
end;
end.
