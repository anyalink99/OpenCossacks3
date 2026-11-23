unit GB00719E4C;
interface
type
TP00719E4C = class(TObject) constructor Create; end;
TV00719E4C = class(TP00719E4C) F4: Integer; F8: Integer; FC: Integer;  constructor Create; end;
implementation
constructor TP00719E4C.Create;
begin end;
constructor TV00719E4C.Create;
begin inherited Create; F4 := -1; F8 := -1; FC := 0; end;
end.
