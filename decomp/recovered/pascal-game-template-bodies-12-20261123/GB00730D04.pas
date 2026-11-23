unit GB00730D04;
interface
type
TP00730D04 = class(TObject) constructor Create; end;
TV00730D04 = class(TP00730D04) Pad0: array[0..23] of Byte; F1C: Integer;  constructor Create; end;
implementation
constructor TP00730D04.Create;
begin end;
constructor TV00730D04.Create;
begin inherited Create; F1C := -1; end;
end.
