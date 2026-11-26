unit GB008933D8;
interface
type
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class;
TG = class(TObject)
  procedure dep_0089DD90(X: TX);
end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Boolean;
  F11: Boolean;
  Pad1: array[0..$20-$12-1] of Byte;
  F20: AnsiString;
  F24: TD0089DD0C;
  procedure dep_00893300(const S: AnsiString);
  procedure dep_00893914;
  procedure dep_00893ED8(const S: AnsiString);
  constructor Create(S1, S2: AnsiString);
end;
var
  dep_0089D1DC: TD0089DD0CC;
  dep_008FB2F4: TX;
  dep_008FB2F8: TG;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TG.dep_0089DD90(X: TX); begin end;
procedure TX.dep_00893300(const S: AnsiString); begin end;
procedure TX.dep_00893914; begin end;
procedure TX.dep_00893ED8(const S: AnsiString); begin end;
constructor TX.Create(S1, S2: AnsiString);
begin
  F10 := False;
  F11 := False;
  dep_008FB2F4 := Self;
  if dep_008FB2F8 <> nil then dep_008FB2F8.dep_0089DD90(Self);
  F20 := 'mod.ini';
  F24 := dep_0089D1DC.dep_0089DD0C;
  dep_00893300(S1);
  dep_00893914;
  dep_00893ED8(S2);
end;
end.
