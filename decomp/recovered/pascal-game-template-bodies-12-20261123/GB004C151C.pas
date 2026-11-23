unit GB004C151C;
interface
type
TP004C151C = class(TObject) constructor Create; end;
TV004C151C = class(TP004C151C) Pad0: array[0..7] of Byte; FC: Byte; Pad1: array[0..2] of Byte; F10: Integer; F14: Byte; F15: Byte;  constructor Create; end;
implementation
constructor TP004C151C.Create;
begin end;
constructor TV004C151C.Create;
begin FC := 0; F10 := 0; F14 := 0; F15 := 0; inherited Create; end;
end.
