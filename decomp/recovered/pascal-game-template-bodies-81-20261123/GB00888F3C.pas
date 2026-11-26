unit GB00888F3C;
//sym TX.Create
//binds {"GB00888F3C.TP.Create": 4383680}
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TF = class(TObject)
  F4: Integer;
  F8: TObject;
end;
TD00888DF4 = class(TF) constructor dep_00888DF4; end;
TD00888DF4C = class of TD00888DF4;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$34-5] of Byte;
  F34: Byte;
  Pad1: array[0..$3C-$35-1] of Byte;
  F3C: TF;
  Pad2: array[0..$54-$40-1] of Byte;
  F54: TObject;
  F58: AnsiString;
  procedure dep_0089072C;
  constructor Create(AOwner: TObject);
end;
var dep_00422354: TD00404544C; dep_00887470: TD00888DF4C;
implementation
constructor TD00404544.dep_00404544; begin end;
constructor TD00888DF4.dep_00888DF4; begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TX.dep_0089072C; begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F54 := dep_00422354.dep_00404544;
  F3C := dep_00887470.dep_00888DF4;
  F3C.F8 := Self;
  F34 := 2;
  F58 := '';
  dep_0089072C;
end;
end.
