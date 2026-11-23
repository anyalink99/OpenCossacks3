unit GB0056A790;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP0056A790 = class(TObject) constructor Create; end;
TV0056A790 = class(TP0056A790) F4: TD0089DD0C; F8: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0056A790.Create;
begin end;
constructor TV0056A790.Create;
begin inherited Create; F4 := dep_0089D1DC.dep_0089DD0C; F8 := dep_0089D1DC.dep_0089DD0C; end;
end.
