unit GB008F0A50;
interface
type
TV = class(TObject)
  procedure dep_008D23C0;
end;
TX = class(TObject)
  Pad0: array[0..$314-5] of Byte;
  F314: TV;
  procedure sub_008F0A50;
end;
implementation
procedure TV.dep_008D23C0; begin end;
procedure TX.sub_008F0A50;
begin
  if F314 <> nil then F314.dep_008D23C0;
end;
end.
