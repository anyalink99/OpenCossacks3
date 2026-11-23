unit GB0079ABF4;
interface
type
TP0079ABF4 = class(TObject) constructor Create; end;
TV0079ABF4 = class(TP0079ABF4) Pad0: array[0..19] of Byte; F18: Byte;  constructor Create; end;
implementation
constructor TP0079ABF4.Create;
begin end;
constructor TV0079ABF4.Create;
begin inherited Create; F18 := 0; end;
end.
