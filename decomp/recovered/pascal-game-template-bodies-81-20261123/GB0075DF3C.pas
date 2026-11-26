unit GB0075DF3C;
//SYM TX.Create
interface
type
TB = class(TObject) Pad0: array[0..$18-5] of Byte; F18: Boolean; end;
TDB = class(TB) constructor dep_0089DD0C; end;
TDBC = class of TDB;
TX = class(TObject)
  F4: Integer;
  F8: TB;
  FC: TB;
  F10: Boolean;
  F11: Boolean;
  F12: Boolean;
  F13: Boolean;
  constructor Create(A: Integer);
end;
var
  dep_0089D1DC: TDBC;
implementation
constructor TDB.dep_0089DD0C; begin end;
constructor TX.Create(A: Integer);
begin
  F4 := A;
  F8 := dep_0089D1DC.dep_0089DD0C;
  F8.F18 := False;
  FC := dep_0089D1DC.dep_0089DD0C;
  FC.F18 := False;
  F10 := False;
  F11 := True;
  F12 := True;
  F13 := False;
end;
end.
