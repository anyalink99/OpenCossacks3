unit GB008F0A08;
interface
type
TY = class(TObject)
  procedure dep_00478FCC;
end;
TX = class(TObject)
  Pad0: array[0..775] of Byte;
  F30C: TY;
  procedure sub_008F0A08;
end;
implementation
procedure TY.dep_00478FCC; begin end;
procedure TX.sub_008F0A08;
begin
  if F30C <> nil then F30C.dep_00478FCC;
end;
end.
