unit GB008CC9F4;
interface
type
TV008CC9F4 = class;
TV008CC9F4 = class(TObject)
  Pad0: array[0..919] of Byte;
  F39C: Integer;
  Pad1: array[0..24] of Byte;
  F3B9: Byte;
  procedure sub_008CC9F4;
end;
implementation
procedure TV008CC9F4.sub_008CC9F4;
begin
  F39C := (F39C + 1);
  if F39C <> 1 then Exit;
  F3B9 := 1;
end;
end.
