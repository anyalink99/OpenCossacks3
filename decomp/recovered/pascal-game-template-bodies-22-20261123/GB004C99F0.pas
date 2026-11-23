unit GB004C99F0;
interface
type
TV004C99F0 = class;
TV004C99F0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  procedure sub_004C99F0;
end;
implementation
procedure TV004C99F0.sub_004C99F0;
begin
  F68 := (F68 + 1);
end;
end.
