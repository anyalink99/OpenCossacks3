unit GB005104C0;
interface
type
TW005104C0_0 = ^TW005104C0_0R;
TW005104C0_1 = ^TW005104C0_1R;
TW005104C0_2 = ^TW005104C0_2R;
TW005104C0_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
  FC: Integer;
end;
TW005104C0_1R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW005104C0_2R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
function dep_004A6934(P0: Single): Single; stdcall;
procedure sub_005104C0(A: TW005104C0_2; B: TW005104C0_1; C: TW005104C0_0);
implementation
function dep_004A6934(P0: Single): Single; stdcall;
begin Result := 0; end;
procedure sub_005104C0(A: TW005104C0_2; B: TW005104C0_1; C: TW005104C0_0);
var S0: Single;
begin
  C.F0 := (B.F0 - A.F0);
  C.F4 := (B.F4 - A.F4);
  C.F8 := (B.F8 - A.F8);
  S0 := dep_004A6934((((C.F0 * C.F0) + (C.F4 * C.F4)) + (C.F8 * C.F8)));
  C.F0 := (C.F0 * S0);
  C.F4 := (C.F4 * S0);
  C.F8 := (C.F8 * S0);
  C.FC := 0;
end;
end.
