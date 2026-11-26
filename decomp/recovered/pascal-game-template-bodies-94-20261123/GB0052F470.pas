unit GB0052F470;
interface
type
TA = class(TObject) end;
TDA = class(TA) constructor dep_0052E6B8; end;
TDAC = class of TDA;
TB = class(TObject) end;
TDB = class(TB) constructor dep_005172C4; end;
TDBC = class of TDB;
TP = class(TObject)
  constructor Create(X: Integer; A, B: Integer);
end;
TX = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: TA;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: TB;
  constructor Create(X: Integer; A, B: Integer);
end;
var
  dep_0052E65C: TDAC;
  dep_00517114: TDBC;
implementation
constructor TDA.dep_0052E6B8; begin end;
constructor TDB.dep_005172C4; begin end;
constructor TP.Create(X: Integer; A, B: Integer); begin end;
constructor TX.Create(X: Integer; A, B: Integer);
begin
  inherited Create(X, A, B);
  F18 := dep_0052E65C.dep_0052E6B8;
  F24 := dep_00517114.dep_005172C4;
end;
end.
