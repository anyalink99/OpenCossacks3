unit GB00551218;
interface
type
TV00551218 = class;
TP00551218 = class(TObject) constructor Create; end;
TV00551218 = class(TP00551218)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  constructor Create;
end;
implementation
constructor TP00551218.Create;
begin end;
constructor TV00551218.Create;
begin
  F18 := -1;
  inherited Create;
end;
end.
