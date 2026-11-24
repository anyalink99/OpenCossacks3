unit GB004A3724;
interface
type
TW004A3724_0 = ^TW004A3724_0R;
TW004A3724_1 = ^TW004A3724_1R;
TW004A3724_2 = ^TW004A3724_2R;
TW004A3724_0R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW004A3724_1R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
TW004A3724_2R = record
  F0: Single;
  F4: Single;
  F8: Single;
end;
procedure sub_004A3724(A: TW004A3724_1; B: TW004A3724_2; C: TW004A3724_0);
implementation
procedure sub_004A3724(A: TW004A3724_1; B: TW004A3724_2; C: TW004A3724_0);
begin
  C.F0 := (A.F0 * B.F0);
  C.F4 := (A.F4 * B.F4);
  C.F8 := (A.F8 * B.F8);
end;
end.
