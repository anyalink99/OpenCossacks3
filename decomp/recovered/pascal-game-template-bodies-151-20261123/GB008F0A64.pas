unit GB008F0A64;
interface
type
TY = class(TObject)
  procedure dep_008D23C0;
end;
TX = class(TObject)
  Pad0: array[0..783] of Byte;
  F314: TY;
  procedure sub_008F0A64;
end;
implementation
procedure TY.dep_008D23C0; begin end;
procedure TX.sub_008F0A64;
begin
  if F314 <> nil then F314.dep_008D23C0;
end;
end.
