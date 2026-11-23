unit GB005091C0;
interface
type
TP005091C0 = class(TObject) constructor Create; end;
TV005091C0 = class(TP005091C0) Pad0: array[0..11] of Byte; F10: Integer;  constructor Create; end;
implementation
constructor TP005091C0.Create;
begin end;
constructor TV005091C0.Create;
begin inherited Create; F10 := 1; end;
end.
