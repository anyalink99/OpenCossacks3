unit GB0053C0E0;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TL = class(TObject)
  F4, F8: Integer;
  function dep_004AA26C: TV4;
end;
function sub_0053C0E0(const A: TV4): TV4;
var dep_0090302C: TL;
implementation
function TL.dep_004AA26C: TV4; begin end;
function sub_0053C0E0(const A: TV4): TV4;
begin
  if dep_0090302C.F8 > 0 then Result := dep_0090302C.dep_004AA26C
  else Result := A;
end;
end.
