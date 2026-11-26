unit GB00858DC0;
interface
type
TV = record X, Y, Z: Single; end;
PV = ^TV;
TX = class(TObject)
  Pad0: Integer;
  F8: TV;
  procedure M(const V: TV);
end;
implementation
procedure TX.M(const V: TV);
var P: PV;
begin
  P := @F8;
  P^ := V;
end;
end.
