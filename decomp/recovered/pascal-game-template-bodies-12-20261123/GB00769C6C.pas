unit GB00769C6C;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00769C6C = class(TObject) constructor Create; end;
TV00769C6C = class(TP00769C6C) Pad0: array[0..635] of Byte; F280: TD0089DD0C; F284: Integer; F288: Integer; F28C: Byte; F28D: Byte;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00769C6C.Create;
begin end;
constructor TV00769C6C.Create;
begin inherited Create; F280 := dep_0089D1DC.dep_0089DD0C; F284 := -1; F288 := 0; F28C := 0; F28D := 0; end;
end.
