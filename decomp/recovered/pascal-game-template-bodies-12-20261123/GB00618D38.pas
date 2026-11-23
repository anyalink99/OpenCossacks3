unit GB00618D38;
interface
type
TP00618D38 = class(TObject) constructor Create; end;
TV00618D38 = class(TP00618D38) Pad0: array[0..7] of Byte; FC: Integer; F10: Integer; F14: Integer; F18: Integer; F1C: Byte; F1D: Byte;  constructor Create; end;
implementation
constructor TP00618D38.Create;
begin end;
constructor TV00618D38.Create;
begin inherited Create; FC := 0; F10 := -1; F14 := 1000; F18 := 0; F1C := 1; F1D := 1; end;
end.
