unit GB00571114;
interface
type
TW00571114_0 = ^TW00571114_0R;
TW00571114_1 = ^TW00571114_1R;
TW00571114_0R = record
  F0: Single;
  F4: Integer;
  F8: Integer;
end;
TW00571114_1R = record
  F0: Single;
  F4: Integer;
  F8: Integer;
end;
procedure sub_00571114(A: TW00571114_1; B: TW00571114_0);
implementation
procedure sub_00571114(A: TW00571114_1; B: TW00571114_0);
begin
  B.F0 := (-A.F0);
  B.F4 := A.F4;
  B.F8 := A.F8;
end;
end.
