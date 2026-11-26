unit GB008D225C;
//SYM TX.Create
interface
type
TNE = procedure(Sender: TObject) of object;
TA = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TNE;
end;
TDA = class(TA) constructor dep_008D1D20; end;
TDAC = class of TDA;
TB = class(TObject) end;
TDB = class(TB) constructor dep_008986C0; end;
TDBC = class of TDB;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  F38: Integer;
  procedure dep_008D2424(Sender: TObject);
  constructor Create;
end;
var
  dep_008D1990: TDAC;
  dep_00894E68: TDBC;
implementation
constructor TDA.dep_008D1D20; begin end;
constructor TDB.dep_008986C0; begin end;
procedure TX.dep_008D2424(Sender: TObject); begin end;
constructor TX.Create;
begin
  F30 := dep_008D1990.dep_008D1D20;
  F34 := dep_00894E68.dep_008986C0;
  F38 := -1;
  F30.F60 := dep_008D2424;
end;
end.
