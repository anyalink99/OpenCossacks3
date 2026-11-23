unit GB004CEB94;
interface
type
TP004CEB94 = class(TObject) constructor Create; end;
TV004CEB94 = class(TP004CEB94) Pad0: array[0..163] of Byte; FA8: Byte;  constructor Create; end;
implementation
constructor TP004CEB94.Create;
begin end;
constructor TV004CEB94.Create;
begin inherited Create; FA8 := 0; end;
end.
