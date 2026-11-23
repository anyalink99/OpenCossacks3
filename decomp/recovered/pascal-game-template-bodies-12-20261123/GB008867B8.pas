unit GB008867B8;
interface
type
TP008867B8 = class(TObject) constructor Create; end;
TV008867B8 = class(TP008867B8) Pad0: array[0..15] of Byte; F14: Byte; F15: Byte; F16: Byte;  constructor Create; end;
implementation
constructor TP008867B8.Create;
begin end;
constructor TV008867B8.Create;
begin inherited Create; F14 := 1; F15 := 0; F16 := 0; end;
end.
