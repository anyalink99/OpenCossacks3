unit GB004CA590;
interface
type
TV = record X, Y, Z, W: Single; end;
PV = ^TV;
TX = class(TObject)
  function dep_004CA480: PV;
  procedure sub_004CA590(var R: TV);
end;
implementation
function TX.dep_004CA480: PV; begin Result := nil; end;
procedure TX.sub_004CA590(var R: TV);
begin
  R := dep_004CA480^;
end;
end.
