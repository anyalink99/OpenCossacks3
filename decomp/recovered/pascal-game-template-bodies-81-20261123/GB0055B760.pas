unit GB0055B760;
//sym TX.Create
//binds {"GB0055B760.TP.Create": 4212036}
interface
type
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TF) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD004D2C0C = class(TObject) constructor dep_004D2C0C(A: TObject); end;
TD004D2C0CC = class of TD004D2C0C;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  F4: TF;
  F8: TObject;
  FC: TObject;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC; dep_004C9270: TD004D2C0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004D2C0C.dep_004D2C0C(A: TObject); begin end;
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  F8 := dep_004C9270.dep_004D2C0C(nil);
  FC := dep_0089D1DC.dep_0089DD0C;
end;
end.
