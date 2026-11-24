unit GB005A1C6C;
interface
type
TV005A1C6C = class;
TP005A1C6C = class(TObject) constructor Create; end;
TV005A1C6C = class(TP005A1C6C)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  constructor Create;
end;
implementation
constructor TP005A1C6C.Create;
begin end;
constructor TV005A1C6C.Create;
begin
  inherited Create;
  F3C := 0;
end;
end.
