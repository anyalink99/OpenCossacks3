unit GB0052E6B8;
interface
type
TD005172C4 = class(TObject) constructor dep_005172C4; end;
TD005172C4C = class of TD005172C4;
TP0052E6B8 = class(TObject) constructor Create; end;
TV0052E6B8 = class(TP0052E6B8) F4: TD005172C4; F8: Integer;  constructor Create; end;
var dep_00517114: TD005172C4C;
implementation
constructor TD005172C4.dep_005172C4;
begin end;
constructor TP0052E6B8.Create;
begin end;
constructor TV0052E6B8.Create;
begin F4 := dep_00517114.dep_005172C4; F8 := 0; inherited Create; end;
end.
