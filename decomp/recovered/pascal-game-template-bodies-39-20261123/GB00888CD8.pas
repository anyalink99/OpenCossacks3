unit GB00888CD8;
interface
type
TV00888CD8 = class;
TP00888CD8 = class(TObject) constructor Create; end;
TV00888CD8 = class(TP00888CD8)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  constructor Create;
end;
implementation
constructor TP00888CD8.Create;
begin end;
constructor TV00888CD8.Create;
begin
  F38 := 1065353216;
  inherited Create;
end;
end.
