unit GB005F0A9C;
interface
type
TV005F0A9C = class;
TV005F0A9C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  procedure sub_005F0A9C;
end;
procedure dep_00891630(var P0);
implementation
procedure dep_00891630(var P0);
begin end;
procedure TV005F0A9C.sub_005F0A9C;
begin
  F10 := (F10 + 1);
  if F10 <> 1 then Exit;
  dep_00891630(F8);
end;
end.
