unit GB00808158;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD004AA4E4 = class(TObject) constructor dep_004AA4E4; end;
TD004AA4E4C = class of TD004AA4E4;
TD00806C74 = class(TObject) constructor dep_00806C74; end;
TD00806C74C = class of TD00806C74;
TD008078D4 = class(TObject) constructor dep_008078D4; end;
TD008078D4C = class of TD008078D4;
TV00808158 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  F10: TD0089DD0C;
  F14: TD0089DD0C;
  F18: TD0089DD0C;
  F1C: TD004AA4E4;
  F20: TD00806C74;
  F24: TD008078D4;
  F28: Integer;
  F2C: Boolean;
  F30: Integer;
  F38: Int64;
  constructor Create;
end;
var
  dep_0089D1DC: TD0089DD0CC;
  dep_004A8D5C: TD004AA4E4C;
  dep_00805968: TD00806C74C;
  dep_00805DD0: TD008078D4C;
function dep_00403A0C(R: Integer): Integer;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004AA4E4.dep_004AA4E4; begin end;
constructor TD00806C74.dep_00806C74; begin end;
constructor TD008078D4.dep_008078D4; begin end;
function dep_00403A0C(R: Integer): Integer; begin Result := 0; end;
constructor TV00808158.Create;
begin
  F4 := 0;
  F8 := 0;
  FC := False;
  F10 := dep_0089D1DC.dep_0089DD0C;
  F14 := dep_0089D1DC.dep_0089DD0C;
  F18 := dep_0089D1DC.dep_0089DD0C;
  F1C := dep_004A8D5C.dep_004AA4E4;
  F20 := dep_00805968.dep_00806C74;
  F24 := dep_00805DD0.dep_008078D4;
  F28 := 0;
  F2C := False;
  F30 := 0;
  F38 := dep_00403A0C($7FFFFFFF);
end;
end.
