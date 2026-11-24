unit GB00872E6C;
interface
type
TV00872E6C = class;
TV00872E6C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  procedure sub_00872E6C(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00872E6C.sub_00872E6C(A: Integer; B: Integer; S0: Single);
begin
  if S0 = 0.0 then Exit;
  F14 := S0;
end;
end.
