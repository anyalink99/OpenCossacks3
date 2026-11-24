unit GB00560C00;
interface
type
TV00560C00 = class;
TV00560C00 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Single;
  F5C: Single;
  procedure sub_00560C00(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00560C00.sub_00560C00(A: Integer; B: Integer; S0: Single);
begin
  if F58 = S0 then Exit;
  F58 := S0;
  F5C := Sqr(S0);
end;
end.
