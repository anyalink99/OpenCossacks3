unit GB00844C8C;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV00844C8C = class;
TP00844C8C = class(TObject) constructor Create(P0: Integer); end;
TV00844C8C = class(TP00844C8C)
  Pad0: array[0..19] of Byte;
  F18: TD00404544;
  constructor Create(A: Integer);
end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP00844C8C.Create(P0: Integer);
begin end;
constructor TV00844C8C.Create(A: Integer);
begin
  F18 := dep_004229D8.dep_00404544;
  inherited Create(A);
end;
end.
