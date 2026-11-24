unit GB004EA1E8;
interface
type
TV004EA1E8 = class;
TP004EA1E8 = class(TObject) constructor Create; end;
TV004EA1E8 = class(TP004EA1E8)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  constructor Create;
end;
implementation
constructor TP004EA1E8.Create;
begin end;
constructor TV004EA1E8.Create;
begin
  F28 := 0;
  inherited Create;
end;
end.
