unit GB005465B8;
interface
type
TV005465B8 = class;
TV005465B8 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Single;
  F30: Single;
  procedure sub_005465B8(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV005465B8.sub_005465B8(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F2C then Exit;
  F2C := S0;
  F30 := Sqr(S0);
end;
end.
