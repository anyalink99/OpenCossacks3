unit GB005A8D9C;
interface
type
TP005A8D9C = class(TObject) constructor Create; end;
TV005A8D9C = class(TP005A8D9C) Pad0: array[0..651] of Byte; F290: Byte;  constructor Create; end;
implementation
constructor TP005A8D9C.Create;
begin end;
constructor TV005A8D9C.Create;
begin F290 := 0; inherited Create; end;
end.
