unit GB0071749C;
interface
type
TZ = class(TObject)
  procedure dep_004CFF0C;
end;
TY = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TZ;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TY;
  procedure M;
end;
implementation
procedure TZ.dep_004CFF0C; begin end;
procedure TX.M;
begin
  if (F58 <> nil) and (F58.F30 <> nil) then F58.F30.dep_004CFF0C;
end;
end.
