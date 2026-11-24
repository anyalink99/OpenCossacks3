unit GB0051058C;
interface
type
TW0051058C_0 = ^TW0051058C_0R;
TW0051058C_1 = ^TW0051058C_1R;
TW0051058C_2 = ^TW0051058C_2R;
TW0051058C_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW0051058C_1R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW0051058C_2R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
function dep_004A6934(P0: Single): Single; stdcall;
procedure sub_0051058C(A: TW0051058C_1; B: TW0051058C_2; C: TW0051058C_0);
implementation
function dep_004A6934(P0: Single): Single; stdcall;
begin Result := 0; end;
procedure sub_0051058C(A: TW0051058C_1; B: TW0051058C_2; C: TW0051058C_0);
var S0: Single;
begin
  C.F0 := (A.F0 - B.F0);
  C.F4 := (A.F4 - B.F4);
  C.F8 := (A.F8 - B.F8);
  S0 := dep_004A6934((((C.F0 * C.F0) + (C.F4 * C.F4)) + (C.F8 * C.F8)));
  C.F0 := (C.F0 * S0);
  C.F4 := (C.F4 * S0);
  C.F8 := (C.F8 * S0);
end;
end.
