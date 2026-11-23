unit GB004C1184;
interface
type
TP004C1184 = class(TObject) constructor Create; end;
TV004C1184 = class(TP004C1184) Pad0: array[0..7] of Byte; FC: Integer; F10: Integer; F14: Integer; F18: Byte; F19: Byte;  constructor Create; end;
implementation
constructor TP004C1184.Create;
begin end;
constructor TV004C1184.Create;
begin FC := 33190; F10 := 512; F14 := 512; F18 := 0; F19 := 1; inherited Create; end;
end.
