unit GB006144D0;
//SYM TX.Create
//BINDS {"GB006144D0.TP.Create": 4212036}
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject) constructor Create; end;
TX = class(TP)
  F4: Integer;
  F8: TVec3;
  F14: TObject;
  F18: TObject;
  constructor Create(A: Integer);
end;
var
  dep_008FC358: PVec3;
  dep_00611CD0: TClass;
implementation
constructor TP.Create; begin end;
constructor TX.Create(A: Integer);
begin
  inherited Create;
  F4 := A;
  F8 := dep_008FC358^;
  F14 := dep_00611CD0.Create;
  F18 := dep_00611CD0.Create;
end;
end.
