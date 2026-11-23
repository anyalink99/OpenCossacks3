unit GB00730114;
interface
type
TP00730114 = class(TObject) constructor Create; end;
TV00730114 = class(TP00730114) F4: AnsiString; F8: Integer; FC: Integer;  constructor Create; end;
implementation
constructor TP00730114.Create;
begin end;
constructor TV00730114.Create;
begin inherited Create; F4 := ''; F8 := 0; FC := 0; end;
end.
