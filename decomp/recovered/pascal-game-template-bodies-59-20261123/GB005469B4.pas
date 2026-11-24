unit GB005469B4;
interface
type
TV005469B4 = class;
TV005469B4 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Single;
  F30: Single;
  procedure sub_005469B4(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV005469B4.sub_005469B4(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F2C then Exit;
  F2C := S0;
  F30 := Sqr(S0);
end;
end.
