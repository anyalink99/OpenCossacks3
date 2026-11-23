unit GB00797998;
interface
type
TP00797998 = class(TObject) constructor Create; end;
TV00797998 = class(TP00797998) Pad0: array[0..67] of Byte; F48: Single; F4C: Integer; F50: Single;  constructor Create; end;
implementation
constructor TP00797998.Create;
begin end;
constructor TV00797998.Create;
begin inherited Create; F4C := 0; F48 := 3.0; F50 := 10.0; end;
end.
