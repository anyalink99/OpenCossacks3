unit GB0086FF88;
//SYM TX.Create
//BINDS {"GB0086FF88.TP.Create": 4212036}
interface
type
TP = class(TObject) constructor Create; end;
TA = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TObject; end;
TDA = class(TA) constructor dep_0086E860; end;
TDAC = class of TDA;
TB = class(TObject) end;
TDB = class(TB) constructor dep_0089DD0C; end;
TDBC = class of TDB;
TX = class(TP)
  F4: TB;
  F8: Integer;
  FC: TA;
  constructor Create;
end;
var
  dep_0086DCD8: TDAC;
  dep_0089D1DC: TDBC;
implementation
constructor TP.Create; begin end;
constructor TDA.dep_0086E860; begin end;
constructor TDB.dep_0089DD0C; begin end;
constructor TX.Create;
var A: TA;
begin
  FC := dep_0086DCD8.dep_0086E860;
  FC.F18 := Self;
  F4 := dep_0089D1DC.dep_0089DD0C;
  inherited Create;
end;
end.
