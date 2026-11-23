unit GB00889294;
interface
type
TP00889294 = class(TObject) constructor Create; end;
TV00889294 = class(TP00889294) Pad0: array[0..15] of Byte; F14: Single;  constructor Create; end;
implementation
constructor TP00889294.Create;
begin end;
constructor TV00889294.Create;
begin F14 := 1.0; inherited Create; end;
end.
