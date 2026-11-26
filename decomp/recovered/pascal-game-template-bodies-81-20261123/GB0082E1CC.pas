unit GB0082E1CC;
//SYM TX.Create
//BINDS {"GB0082E1CC.TP.Create": 4212036}
interface
type
TP = class(TObject) constructor Create; end;
TB = class(TObject) Pad0: array[0..$18-5] of Byte; F18: Boolean; end;
TDB = class(TB) constructor dep_0089DD0C; end;
TDBC = class of TDB;
TX = class(TP)
  F4: AnsiString;
  F8: Integer;
  Pad0: array[0..3] of Byte;
  F10: TB;
  F14: TB;
  F18: Integer;
  F1C: Integer;
  constructor Create;
end;
var
  dep_0089D1DC: TDBC;
implementation
constructor TP.Create; begin end;
constructor TDB.dep_0089DD0C; begin end;
constructor TX.Create;
begin
  F4 := '';
  F8 := 0;
  F18 := 0;
  F1C := 0;
  F10 := dep_0089D1DC.dep_0089DD0C;
  F10.F18 := False;
  F14 := dep_0089D1DC.dep_0089DD0C;
  F14.F18 := False;
  inherited Create;
end;
end.
