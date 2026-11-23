unit GB00730EE4;
interface
type
TP00730EE4 = class(TObject) constructor Create; end;
TV00730EE4 = class(TP00730EE4) F4: AnsiString; F8: Integer;  constructor Create; end;
implementation
constructor TP00730EE4.Create;
begin end;
constructor TV00730EE4.Create;
begin inherited Create; F4 := ''; F8 := 0; end;
end.
