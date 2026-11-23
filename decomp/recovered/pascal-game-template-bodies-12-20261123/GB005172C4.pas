unit GB005172C4;
interface
type
TP005172C4 = class(TObject) constructor Create; end;
TV005172C4 = class(TP005172C4) Pad0: array[0..19] of Byte; F18: Byte;  constructor Create; end;
implementation
constructor TP005172C4.Create;
begin end;
constructor TV005172C4.Create;
begin inherited Create; F18 := 0; end;
end.
