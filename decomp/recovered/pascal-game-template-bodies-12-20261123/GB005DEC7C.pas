unit GB005DEC7C;
interface
type
TD005DE91C = class(TObject) constructor dep_005DE91C; end;
TD005DE91CC = class of TD005DE91C;
TP005DEC7C = class(TObject) constructor Create; end;
TV005DEC7C = class(TP005DEC7C) F4: TD005DE91C; F8: Integer; FC: Integer; F10: AnsiString; F14: AnsiString;  constructor Create; end;
var dep_005DE770: TD005DE91CC;
implementation
constructor TD005DE91C.dep_005DE91C;
begin end;
constructor TP005DEC7C.Create;
begin end;
constructor TV005DEC7C.Create;
begin inherited Create; F4 := dep_005DE770.dep_005DE91C; F8 := 0; FC := 255; F10 := ''; F14 := ''; end;
end.
