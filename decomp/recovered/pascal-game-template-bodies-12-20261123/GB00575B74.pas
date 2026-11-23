unit GB00575B74;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00575B74 = class(TObject) constructor Create; end;
TV00575B74 = class(TP00575B74) F4: TD0089DD0C; F8: Integer; FC: Integer; F10: Integer;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00575B74.Create;
begin end;
constructor TV00575B74.Create;
begin inherited Create; F4 := dep_0089D1DC.dep_0089DD0C; F8 := 0; FC := 0; F10 := 0; end;
end.
