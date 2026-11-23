unit GB00807D74;
interface
type
TP00807D74 = class(TObject) constructor Create; end;
TV00807D74 = class(TP00807D74) Pad0: array[0..59] of Byte; F40: Single; F44: Integer; F48: Integer;  constructor Create; end;
implementation
constructor TP00807D74.Create;
begin end;
constructor TV00807D74.Create;
begin inherited Create; F40 := 1.0; F44 := 0; F48 := 0; end;
end.
