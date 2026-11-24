unit GB0050FC70;
interface
type
TW0050FC70_0 = ^TW0050FC70_0R;
TW0050FC70_1 = ^TW0050FC70_1R;
TW0050FC70_0R = record
  F0: Single;
  F4: Single;
end;
TW0050FC70_1R = record
  F0: Single;
  F4: Single;
end;
procedure sub_0050FC70(A: TW0050FC70_0; B: TW0050FC70_1);
implementation
procedure sub_0050FC70(A: TW0050FC70_0; B: TW0050FC70_1);
begin
  A.F0 := (A.F0 - B.F0);
  A.F4 := (A.F4 - B.F4);
end;
end.
