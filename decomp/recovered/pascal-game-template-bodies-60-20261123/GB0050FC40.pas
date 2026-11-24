unit GB0050FC40;
interface
type
TW0050FC40_0 = ^TW0050FC40_0R;
TW0050FC40_1 = ^TW0050FC40_1R;
TW0050FC40_0R = record
  F0: Single;
  F4: Single;
end;
TW0050FC40_1R = record
  F0: Single;
  F4: Single;
end;
procedure sub_0050FC40(A: TW0050FC40_0; B: TW0050FC40_1);
implementation
procedure sub_0050FC40(A: TW0050FC40_0; B: TW0050FC40_1);
begin
  A.F0 := (A.F0 + B.F0);
  A.F4 := (A.F4 + B.F4);
end;
end.
