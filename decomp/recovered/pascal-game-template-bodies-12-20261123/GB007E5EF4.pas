unit GB007E5EF4;
interface
type
TP007E5EF4 = class(TObject) constructor Create; end;
TV007E5EF4 = class(TP007E5EF4) Pad0: array[0..23] of Byte; F1C: Integer;  constructor Create; end;
implementation
constructor TP007E5EF4.Create;
begin end;
constructor TV007E5EF4.Create;
begin inherited Create; F1C := -1; end;
end.
