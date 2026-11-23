unit GB00541234;
interface
type
TP00541234 = class(TObject) constructor Create; end;
TV00541234 = class(TP00541234) Pad0: array[0..227] of Byte; FE8: Byte;  constructor Create; end;
implementation
constructor TP00541234.Create;
begin end;
constructor TV00541234.Create;
begin inherited Create; FE8 := 1; end;
end.
