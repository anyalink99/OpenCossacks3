unit GB008652A4;
interface
type
TP008652A4 = class(TObject) constructor Create; end;
TV008652A4 = class(TP008652A4) Pad0: array[0..3] of Byte; F8: Integer;  constructor Create; end;
implementation
constructor TP008652A4.Create;
begin end;
constructor TV008652A4.Create;
begin F8 := 0; inherited Create; end;
end.
