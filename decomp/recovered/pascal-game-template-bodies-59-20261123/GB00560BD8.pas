unit GB00560BD8;
interface
type
TV00560BD8 = class;
TV00560BD8 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Single;
  F54: Single;
  procedure sub_00560BD8(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00560BD8.sub_00560BD8(A: Integer; B: Integer; S0: Single);
begin
  if F50 = S0 then Exit;
  F50 := S0;
  F54 := Sqr(S0);
end;
end.
