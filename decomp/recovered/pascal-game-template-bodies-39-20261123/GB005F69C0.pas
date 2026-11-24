unit GB005F69C0;
interface
type
TV005F69C0 = class;
TP005F69C0 = class(TObject) constructor Create; end;
TV005F69C0 = class(TP005F69C0)
  Pad0: array[0..611] of Byte;
  F268: AnsiString;
  constructor Create;
end;
implementation
constructor TP005F69C0.Create;
begin end;
constructor TV005F69C0.Create;
begin
  inherited Create;
  F268 := '';
end;
end.
