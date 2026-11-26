unit GB004A9F20;
interface
type
TV3 = record X, Y, Z: Single; end;
TV3Arr = array[0..0] of TV3;
PV3Arr = ^TV3Arr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PV3Arr;
  procedure sub_004A9F20(P: Pointer);
end;
function dep_004A4910(const V: TV3; P: Pointer): TV3;
implementation
function dep_004A4910(const V: TV3; P: Pointer): TV3; begin end;
procedure TX.sub_004A9F20(P: Pointer);
var I: Integer;
begin
  for I := 0 to F8 - 1 do
    F24^[I] := dep_004A4910(F24^[I], P);
end;
end.
