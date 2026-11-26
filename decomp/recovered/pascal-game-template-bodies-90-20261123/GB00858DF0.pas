unit GB00858DF0;
interface
type
TV = record X, Y, Z: Single; end;
PV = ^TV;
TX = class(TObject)
  Pad0: Integer;
  F8: TV;
  procedure M(var V: TV);
end;
implementation
procedure TX.M(var V: TV);
var P: PV;
begin
  P := @F8;
  V := P^;
end;
end.
