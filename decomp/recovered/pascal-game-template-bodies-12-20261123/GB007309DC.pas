unit GB007309DC;
interface
type
TP007309DC = class(TObject) constructor Create; end;
TV007309DC = class(TP007309DC) F4: AnsiString; F8: Integer; FC: Integer; F10: Integer; F14: Byte; F15: Byte;  constructor Create; end;
implementation
constructor TP007309DC.Create;
begin end;
constructor TV007309DC.Create;
begin inherited Create; F4 := ''; F8 := 0; FC := 0; F10 := 0; F14 := 1; F15 := 1; end;
end.
