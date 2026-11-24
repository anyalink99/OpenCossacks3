unit GB005A4818;
interface
type
TV005A4818 = class;
TW005A4818_1 = class;
TV005A4818 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A4860(P0: Integer): TW005A4818_1;
  function sub_005A4818(A: Integer): Integer;
end;
TW005A4818_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV005A4818.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005A4818.dep_005A4860(P0: Integer): TW005A4818_1;
begin Result := nil; end;
function TV005A4818.sub_005A4818(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if A = dep_005A4860(I1).FC then begin
Result := Integer(dep_005A4860(I1));
Break;
end;
end;
end;
end.
