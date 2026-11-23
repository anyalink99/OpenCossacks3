unit GB005DFAB4;
interface
type
TP005DFAB4 = class(TObject) constructor Create; end;
TV005DFAB4 = class(TP005DFAB4) F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: Integer; F18: Integer; F1C: Integer;  constructor Create; end;
implementation
constructor TP005DFAB4.Create;
begin end;
constructor TV005DFAB4.Create;
begin inherited Create; F4 := 0; F8 := 0; FC := 0; F10 := 0; F14 := 0; F18 := 0; F1C := 0; end;
end.
