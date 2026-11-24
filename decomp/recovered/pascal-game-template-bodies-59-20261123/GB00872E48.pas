unit GB00872E48;
interface
type
TV00872E48 = class;
TV00872E48 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  procedure sub_00872E48(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00872E48.sub_00872E48(A: Integer; B: Integer; S0: Single);
begin
  if S0 = 0.0 then Exit;
  F18 := S0;
end;
end.
