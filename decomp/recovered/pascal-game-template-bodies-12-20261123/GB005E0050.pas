unit GB005E0050;
interface
type
TP005E0050 = class(TObject) constructor Create; end;
TV005E0050 = class(TP005E0050) F4: AnsiString; F8: AnsiString; FC: Integer; F10: Integer; F14: Integer;  constructor Create; end;
implementation
constructor TP005E0050.Create;
begin end;
constructor TV005E0050.Create;
begin inherited Create; F4 := ''; F8 := ''; FC := 0; F10 := 0; F14 := 0; end;
end.
