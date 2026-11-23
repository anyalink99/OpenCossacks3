unit GB00576EE4;
interface
type
TP00576EE4 = class(TObject) constructor Create; end;
TV00576EE4 = class(TP00576EE4) Pad0: array[0..11] of Byte; F10: Integer; F14: Integer; F18: Integer;  constructor Create; end;
implementation
constructor TP00576EE4.Create;
begin end;
constructor TV00576EE4.Create;
begin inherited Create; F10 := 0; F14 := 0; F18 := 0; end;
end.
