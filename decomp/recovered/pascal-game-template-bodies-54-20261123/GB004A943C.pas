unit GB004A943C;
interface
type
TV004A943C = class;
TP004A943C = class(TObject) constructor Create; end;
TV004A943C = class(TP004A943C)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  F19: Byte;
  constructor Create;
end;
const dep_004A9480: Byte = 2;
implementation
constructor TP004A943C.Create;
begin end;
constructor TV004A943C.Create;
begin
  F19 := 1;
  inherited Create;
  F18 := dep_004A9480;
end;
end.
