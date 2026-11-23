unit GB00569C54;
interface
type
TV00569C54 = class;
TV00569C54 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  procedure sub_00569C54(A: Integer; B: Byte);
end;
implementation
procedure TV00569C54.sub_00569C54(A: Integer; B: Byte);
begin
  if B <> 1 then Exit;
  if A <> FA0 then Exit;
  FA0 := 0;
end;
end.
