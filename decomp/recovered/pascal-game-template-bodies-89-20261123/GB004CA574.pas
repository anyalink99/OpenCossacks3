unit GB004CA574;
//SYM TX.sub_004CA574
interface
type
TV = record X, Y, Z: Single; end;
TA = class(TObject) Pad0: array[0..$1C-5] of Byte; F1C: TV; end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TA;
  F4C: TA;
  function sub_004CA574: TV;
end;
function dep_004A2A94(const A, B: TV): TV;
implementation
function dep_004A2A94(const A, B: TV): TV; begin end;
function TX.sub_004CA574: TV;
begin
  Result := dep_004A2A94(F4C.F1C, F48.F1C);
end;
end.
