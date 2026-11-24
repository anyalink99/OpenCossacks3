unit GB0056D890;
interface
type
TW0056D890_0 = ^TW0056D890_0R;
TW0056D890_1 = ^TW0056D890_1R;
TW0056D890_0R = record
  F0: Integer;
  F4: Integer;
  F8: Single;
end;
TW0056D890_1R = record
  F0: Integer;
  F4: Integer;
  F8: Single;
end;
procedure sub_0056D890(A: TW0056D890_1; B: TW0056D890_0);
implementation
procedure sub_0056D890(A: TW0056D890_1; B: TW0056D890_0);
begin
  B.F0 := A.F0;
  B.F4 := A.F4;
  B.F8 := (-A.F8);
end;
end.
