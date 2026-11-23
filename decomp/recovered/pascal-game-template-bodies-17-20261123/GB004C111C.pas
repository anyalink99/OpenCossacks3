unit GB004C111C;
interface
type
TV004C111C = class;
TV004C111C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  F19: Byte;
  procedure sub_004C111C(A: Byte);
end;
implementation
procedure TV004C111C.sub_004C111C(A: Byte);
begin
  if A = F19 then Exit;
  F19 := A;
  F18 := 0;
end;
end.
