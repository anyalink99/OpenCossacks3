unit GB004CCBA4;
interface
type
TP004CCBA4 = class(TObject) constructor Create; end;
TV004CCBA4 = class(TP004CCBA4) Pad0: array[0..11] of Byte; F10: Integer; F14: Single;  constructor Create; end;
implementation
constructor TP004CCBA4.Create;
begin end;
constructor TV004CCBA4.Create;
begin F10 := 0; F14 := 1.0; inherited Create; end;
end.
