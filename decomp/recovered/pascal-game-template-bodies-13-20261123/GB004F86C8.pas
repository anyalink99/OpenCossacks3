unit GB004F86C8;
interface
type
TP004F86C8 = class(TObject) constructor Create; end;
TV004F86C8 = class(TP004F86C8) Pad0: array[0..103] of Byte; F6C: Integer;  constructor Create; end;
implementation
constructor TP004F86C8.Create;
begin end;
constructor TV004F86C8.Create;
begin F6C := -1; inherited Create; end;
end.
