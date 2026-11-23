unit GB00572EB4;
interface
type
TV00572EB4 = class;
TV00572EB4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure sub_00572EB4(A: Integer);
end;
implementation
procedure TV00572EB4.sub_00572EB4(A: Integer);
begin
  if A = F18 then Exit;
  F18 := A;
end;
end.
