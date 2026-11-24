unit GB005A8D60;
interface
type
TV005A8D60 = class;
TP005A8D60 = class(TObject) constructor Create; end;
TV005A8D60 = class(TP005A8D60)
  Pad0: array[0..651] of Byte;
  F290: Byte;
  constructor Create;
end;
implementation
constructor TP005A8D60.Create;
begin end;
constructor TV005A8D60.Create;
begin
  F290 := 1;
  inherited Create;
end;
end.
