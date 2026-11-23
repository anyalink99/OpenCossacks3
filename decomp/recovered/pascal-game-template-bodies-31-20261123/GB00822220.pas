unit GB00822220;
interface
type
TW00822220_0 = ^TW00822220_0R;
TV00822220 = class;
TW00822220_2 = ^TW00822220_2R;
TW00822220_3 = ^TW00822220_3R;
TW00822220_4 = ^TW00822220_4R;
TW00822220_0R = record
  F0: Single;
end;
TV00822220 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
  FA8: Integer;
  function dep_00822140(P0: Integer): Single;
  procedure sub_00822220(A: TW00822220_0; B: TW00822220_3; S0: TW00822220_2; S1: TW00822220_4);
end;
TW00822220_2R = record
  F0: Single;
end;
TW00822220_3R = record
  F0: Single;
end;
TW00822220_4R = record
  F0: Single;
end;
implementation
function TV00822220.dep_00822140(P0: Integer): Single;
begin Result := 0; end;
procedure TV00822220.sub_00822220(A: TW00822220_0; B: TW00822220_3; S0: TW00822220_2; S1: TW00822220_4);
begin
  A.F0 := dep_00822140(0);
  S0.F0 := dep_00822140(FA4);
  B.F0 := dep_00822140(0);
  S1.F0 := dep_00822140(FA8);
end;
end.
