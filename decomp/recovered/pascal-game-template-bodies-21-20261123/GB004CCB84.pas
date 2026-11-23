unit GB004CCB84;
interface
type
TV004CCB84 = class;
TW004CCB84_1 = class;
TV004CCB84 = class(TObject)
  F4: TW004CCB84_1;
  procedure sub_004CCB84(A: Integer; B: Integer; S0: Integer);
end;
TW004CCB84_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
implementation
procedure TV004CCB84.sub_004CCB84(A: Integer; B: Integer; S0: Integer);
begin
  if F4 = nil then Exit;
  F4.F14 := S0;
end;
end.
