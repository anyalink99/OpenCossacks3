unit GB008820C8;
//SYM TX.sub_008820C8
interface
type
TV = record X, Y, Z: Single; end;
PV = ^TV;
TP = class(TObject) F4: Integer; F8: TV; end;
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Single;
  F30: TV;
  procedure sub_008820C8(P: TP);
end;
function dep_004A3910(const A, B: TV): Single;
implementation
function dep_004A3910(const A, B: TV): Single; begin Result := 0; end;
procedure TX.sub_008820C8(P: TP);
begin
  F2C := dep_004A3910(F30, PV(@P.F8)^);
end;
end.
