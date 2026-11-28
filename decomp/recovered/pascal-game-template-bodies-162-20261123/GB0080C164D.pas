unit GB0080C164D;
interface
type
TC0089D1DC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TC0089D1DC;
  procedure sub_0080C164;
end;
implementation
constructor TC0089D1DC.dep_0089DD0C; begin end;
procedure TX.sub_0080C164;
var O: TC0089D1DC;
begin
  if F20 <> nil then Exit;
  F20 := TC0089D1DC.dep_0089DD0C;
  F20.F18 := False;
end;
end.
