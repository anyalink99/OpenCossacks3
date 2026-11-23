unit GB005DFC1C;
interface
type
TP005DFC1C = class(TObject) constructor Create; end;
TV005DFC1C = class(TP005DFC1C) F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: Integer;  constructor Create; end;
implementation
constructor TP005DFC1C.Create;
begin end;
constructor TV005DFC1C.Create;
begin inherited Create; F8 := 0; FC := 0; F10 := 0; F14 := 0; F4 := 0; end;
end.
