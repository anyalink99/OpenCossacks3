unit GB0075E52C;
interface
type
TP0075E52C = class(TObject) constructor Create; end;
TV0075E52C = class(TP0075E52C) Pad0: array[0..11] of Byte; F10: Byte;  constructor Create; end;
implementation
constructor TP0075E52C.Create;
begin end;
constructor TV0075E52C.Create;
begin inherited Create; F10 := 1; end;
end.
