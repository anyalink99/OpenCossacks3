unit GB004A27A4;
interface
type
TW004A27A4_0 = ^TW004A27A4_0R;
TW004A27A4_1 = ^TW004A27A4_1R;
TW004A27A4_2 = ^TW004A27A4_2R;
TW004A27A4_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW004A27A4_1R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW004A27A4_2R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
procedure sub_004A27A4(A: TW004A27A4_2; B: TW004A27A4_1; C: TW004A27A4_0; S0: Single);
implementation
procedure sub_004A27A4(A: TW004A27A4_2; B: TW004A27A4_1; C: TW004A27A4_0; S0: Single);
begin
  C.F0 := ((B.F0 * S0) + A.F0);
  C.F4 := ((B.F4 * S0) + A.F4);
  C.F8 := ((B.F8 * S0) + A.F8);
end;
end.
