unit GB0072A3EC;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0072A3EC = class;
TP0072A3EC = class(TObject) constructor Create; end;
TV0072A3EC = class(TP0072A3EC)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TD0089DD0C;
  constructor Create;
end;
var dep_0057744C: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0072A3EC.Create;
begin end;
constructor TV0072A3EC.Create;
begin
  inherited Create;
  FC := '';
  F10 := dep_0057744C.dep_0089DD0C;
end;
end.
