unit GB00621724;
interface
type
TP00621724 = class(TObject) constructor Create; end;
TV00621724 = class(TP00621724) Pad0: array[0..7] of Byte; FC: Single; F10: Integer; F14: Single; F18: Byte;  constructor Create; end;
implementation
constructor TP00621724.Create;
begin end;
constructor TV00621724.Create;
begin inherited Create; FC := 90.0; F10 := 0; F14 := 1.0; F18 := 1; end;
end.
