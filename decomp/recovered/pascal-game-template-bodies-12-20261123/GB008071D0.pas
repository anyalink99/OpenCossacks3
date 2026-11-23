unit GB008071D0;
interface
type
TD008070D8 = class(TObject) constructor dep_008070D8; end;
TD008070D8C = class of TD008070D8;
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP008071D0 = class(TObject) constructor Create; end;
TV008071D0 = class(TP008071D0) F4: AnsiString; F8: Integer; FC: Integer; F10: Integer; F14: Single; F18: Single; F1C: Integer; F20: Integer; F24: TD008070D8; F28: Integer; F2C: TD008070D8; F30: Integer; F34: TD008070D8; F38: TD0089DD0C;  constructor Create; end;
var dep_00805B40: TD008070D8C;
var dep_00577594: TD0089DD0CC;
implementation
constructor TD008070D8.dep_008070D8;
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP008071D0.Create;
begin end;
constructor TV008071D0.Create;
begin inherited Create; F4 := ''; F8 := 0; FC := 0; F10 := 0; F14 := 1.0; F18 := 180.0; F1C := 0; F20 := -1; F24 := dep_00805B40.dep_008070D8; F28 := -1; F2C := dep_00805B40.dep_008070D8; F30 := -1; F34 := dep_00805B40.dep_008070D8; F38 := dep_00577594.dep_0089DD0C; end;
end.
