unit GB004A3740;
interface
type
TW004A3740_0 = ^TW004A3740_0R;
TW004A3740_1 = ^TW004A3740_1R;
TW004A3740_2 = ^TW004A3740_2R;
TW004A3740_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
  FC: Single;
end;
TW004A3740_1R = record
  F0: Single;
  F4: Single;
  F8: Single;
  FC: Single;
end;
TW004A3740_2R = record
  F0: Single;
  F4: Single;
  F8: Single;
  FC: Single;
end;
procedure sub_004A3740(A: TW004A3740_1; B: TW004A3740_2; C: TW004A3740_0);
implementation
procedure sub_004A3740(A: TW004A3740_1; B: TW004A3740_2; C: TW004A3740_0);
begin
  C.F0 := (A.F0 * B.F0);
  C.F4 := (A.F4 * B.F4);
  C.F8 := (A.F8 * B.F8);
  C.FC := (A.FC * B.FC);
end;
end.
