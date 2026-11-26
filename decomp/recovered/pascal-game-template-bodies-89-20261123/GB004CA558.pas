unit GB004CA558;
interface
type
TV = record X, Y, Z, W: Single; end;
PV = ^TV;
TO2 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TV;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TO2;
  F4C: TO2;
  function sub_004CA558: TV;
end;
function dep_004A2A94(const A, B: TV): TV;
implementation
function dep_004A2A94(const A, B: TV): TV; begin end;
function TX.sub_004CA558: TV;
begin
  Result := dep_004A2A94(PV(Integer(F48) + $1C)^, F4C.F1C);
end;
end.
