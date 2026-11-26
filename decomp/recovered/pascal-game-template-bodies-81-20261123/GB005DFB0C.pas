unit GB005DFB0C;
//SYM TX.Create
//BINDS {"GB005DFB0C.TP.Create": 6159028}
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject) constructor Create; end;
TB = class(TObject) end;
TDB = class(TB) constructor dep_0089DD0C; end;
TDBC = class of TDB;
TX = class(TP)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  F24: Integer;
  F28: TVec3;
  F34: Boolean;
  Pad1: array[0..2] of Byte;
  F38: TB;
  constructor Create;
end;
var
  dep_008FC834: PVec3;
  dep_0089D1DC: TDBC;
implementation
constructor TP.Create; begin end;
constructor TDB.dep_0089DD0C; begin end;
constructor TX.Create;
begin
  inherited Create;
  F20 := 0;
  F24 := 0;
  F28 := dep_008FC834^;
  F34 := False;
  F38 := dep_0089D1DC.dep_0089DD0C;
end;
end.
