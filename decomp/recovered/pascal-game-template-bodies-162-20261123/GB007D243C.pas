unit GB007D243C;
interface
type
TY = class(TObject)
  procedure dep_007CA310(const P: AnsiString);
end;
TX = class(TObject)
  Pad4: array[0..3] of Byte;
  F8: TY;
  PadC: array[0..$98-$C-1] of Byte;
  F98: AnsiString;
  procedure M;
end;
implementation
procedure TY.dep_007CA310(const P: AnsiString); begin end;
procedure TX.M;
begin
  if F98 <> '' then F8.dep_007CA310(F98);
end;
end.
